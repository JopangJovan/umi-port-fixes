// SPDX-License-Identifier: Apache-2.0
/*
 * sensors.samsung_lift.so — Android Sensors 1.0 Multi-HAL sub-HAL exposing
 * Samsung's Lift-to-Wake sensor (0x10036 / 65590, ON_CHANGE + WAKE_UP).
 *
 * Receives real hardware pickup triggers over abstract AF_UNIX SOCK_DGRAM
 * ("\0umi_samsung_lift_v1") from umi-pickup-bridge (which listens to umi's
 * ADSP xiaomi.sensor.pickup / 33171036 wakeup sensor) and emits native
 * Samsung Pickup Gesture events directly to SystemUI PickupController and
 * MotionRecognitionService — zero smali patching required.
 */

#include <errno.h>
#include <poll.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/un.h>
#include <time.h>
#include <unistd.h>
#include <android/log.h>

#define LOG_TAG "sensors.samsung_lift"

#define HARDWARE_MODULE_TAG             0x48574D54 /* 'HWMT' */
#define HARDWARE_DEVICE_TAG             0x48574454 /* 'HWDT' */
#define SENSORS_MODULE_API_VERSION_0_1  0x0100
#define SENSORS_DEVICE_API_VERSION_1_3  0x01030001

#define SENSOR_FLAG_WAKE_UP             (1U << 0)
#define SENSOR_FLAG_ON_CHANGE_MODE      (1U << 1)

#define SAMSUNG_TYPE_PICK_UP_GESTURE    0x10036 /* 65590 */
#define LIFT_SOCK_NAME                  "umi_samsung_lift_v1"

struct hw_module_t;
struct hw_device_t;

struct hw_module_methods_t {
    int (*open)(const struct hw_module_t *module, const char *id,
                struct hw_device_t **device);
};

struct hw_module_t {
    uint32_t tag;
    uint16_t module_api_version;
    uint16_t hal_api_version;
    const char *id;
    const char *name;
    const char *author;
    struct hw_module_methods_t *methods;
    void *dso;
    uint64_t reserved[32 - 7];
};

struct hw_device_t {
    uint32_t tag;
    uint32_t version;
    struct hw_module_t *module;
    uint64_t reserved[12];
    int (*close)(struct hw_device_t *device);
};

struct sensor_t {
    const char *name;
    const char *vendor;
    int version;
    int handle;
    int type;
    float maxRange;
    float resolution;
    float power;
    int32_t minDelay;
    uint32_t fifoReservedEventCount;
    uint32_t fifoMaxEventCount;
    const char *stringType;
    const char *requiredPermission;
    long maxDelay;
    uint32_t flags;
    void *reserved[2];
};

struct sensors_event_t {
    int32_t version;
    int32_t sensor;
    int32_t type;
    int32_t reserved0;
    int64_t timestamp;
    union {
        float data[16];
        uint64_t u64[8];
    };
    uint32_t flags;
    uint32_t reserved1[3];
};

struct sensors_poll_device_1_t {
    struct hw_device_t common;
    int (*activate)(struct sensors_poll_device_1_t *dev, int sensor_handle, int enabled);
    int (*setDelay)(struct sensors_poll_device_1_t *dev, int sensor_handle, int64_t sampling_period_ns);
    int (*poll)(struct sensors_poll_device_1_t *dev, struct sensors_event_t *data, int count);
    int (*batch)(struct sensors_poll_device_1_t *dev, int sensor_handle, int flags,
                 int64_t sampling_period_ns, int64_t max_report_latency_ns);
    int (*flush)(struct sensors_poll_device_1_t *dev, int sensor_handle);
    int (*inject_sensor_data)(struct sensors_poll_device_1_t *dev, const struct sensors_event_t *data);
    int (*register_direct_channel)(struct sensors_poll_device_1_t *dev, const void *mem, int channel_handle);
    int (*config_direct_report)(struct sensors_poll_device_1_t *dev, int sensor_handle, int channel_handle, const void *config);
    void *reserved_procs[5];
};

struct sensors_module_t {
    struct hw_module_t common;
    int (*get_sensors_list)(struct sensors_module_t *module, struct sensor_t const **list);
    int (*set_operation_mode)(unsigned int mode);
};

struct lift_device_t {
    struct sensors_poll_device_1_t dev;
    int pipe_fd[2];
    int sock_fd;
    volatile int enabled;
};

static const struct sensor_t kSensors[] = {
    {
        .name = "Samsung Pickup Gesture (umi)",
        .vendor = "Samsung",
        .version = 1,
        .handle = 0x534C01,
        .type = SAMSUNG_TYPE_PICK_UP_GESTURE,
        .maxRange = 2.0f,
        .resolution = 1.0f,
        .power = 0.1f,
        .minDelay = 0,
        .fifoReservedEventCount = 0,
        .fifoMaxEventCount = 0,
        .stringType = "com.samsung.sensor.pickup_gesture",
        .requiredPermission = "",
        .maxDelay = 0,
        .flags = SENSOR_FLAG_WAKE_UP | SENSOR_FLAG_ON_CHANGE_MODE,
        .reserved = { NULL, NULL },
    },
};

static int64_t elapsed_realtime_ns(void) {
    struct timespec ts;
    clock_gettime(CLOCK_BOOTTIME, &ts);
    return (int64_t)ts.tv_sec * 1000000000LL + (int64_t)ts.tv_nsec;
}

static int lift_activate(struct sensors_poll_device_1_t *dev, int handle, int enabled) {
    (void)handle;
    struct lift_device_t *ld = (struct lift_device_t *)dev;
    ld->enabled = enabled ? 1 : 0;
    __android_log_print(ANDROID_LOG_INFO, LOG_TAG, "activate(%d)", ld->enabled);
    return 0;
}

static int lift_set_delay(struct sensors_poll_device_1_t *dev, int handle, int64_t ns) {
    (void)dev; (void)handle; (void)ns;
    return 0;
}

static int lift_batch(struct sensors_poll_device_1_t *dev, int handle, int flags,
                      int64_t sampling_period_ns, int64_t max_report_latency_ns) {
    (void)dev; (void)handle; (void)flags; (void)sampling_period_ns; (void)max_report_latency_ns;
    return 0;
}

static int lift_flush(struct sensors_poll_device_1_t *dev, int handle) {
    (void)dev; (void)handle;
    return 0;
}

static int lift_poll(struct sensors_poll_device_1_t *dev, struct sensors_event_t *data, int count) {
    struct lift_device_t *ld = (struct lift_device_t *)dev;
    if (count <= 0) return -EINVAL;

    struct pollfd pfds[2];
    pfds[0].fd = ld->pipe_fd[0];
    pfds[0].events = POLLIN;
    pfds[1].fd = ld->sock_fd;
    pfds[1].events = POLLIN;
    int nfds = (ld->sock_fd >= 0) ? 2 : 1;

    for (;;) {
        int rc = poll(pfds, nfds, -1);
        if (rc < 0) {
            if (errno == EINTR) continue;
            return -errno;
        }
        if (pfds[0].revents & (POLLIN | POLLHUP | POLLERR)) {
            return 0;
        }
        if (nfds == 2 && (pfds[1].revents & POLLIN)) {
            float val = 1.0f;
            ssize_t n = recv(ld->sock_fd, &val, sizeof(val), MSG_DONTWAIT);
            if (n > 0 && ld->enabled) {
                memset(&data[0], 0, sizeof(data[0]));
                data[0].version = (int32_t)sizeof(struct sensors_event_t);
                data[0].sensor = 0x534C01;
                data[0].type = SAMSUNG_TYPE_PICK_UP_GESTURE;
                data[0].timestamp = elapsed_realtime_ns();
                data[0].data[0] = val;
                __android_log_print(ANDROID_LOG_INFO, LOG_TAG, "emitting pickup event val=%.1f", val);
                return 1;
            }
        }
    }
}

static int lift_close(struct hw_device_t *device) {
    struct lift_device_t *ld = (struct lift_device_t *)device;
    if (ld) {
        if (ld->sock_fd >= 0) close(ld->sock_fd);
        if (ld->pipe_fd[1] >= 0) close(ld->pipe_fd[1]);
        if (ld->pipe_fd[0] >= 0) close(ld->pipe_fd[0]);
        free(ld);
    }
    return 0;
}

static int lift_open(const struct hw_module_t *module, const char *id, struct hw_device_t **device) {
    (void)id;
    struct lift_device_t *ld = (struct lift_device_t *)calloc(1, sizeof(*ld));
    if (!ld) return -ENOMEM;
    ld->sock_fd = -1;
    if (pipe(ld->pipe_fd) != 0) {
        free(ld);
        return -errno;
    }

    int sfd = socket(AF_UNIX, SOCK_DGRAM | SOCK_CLOEXEC, 0);
    if (sfd >= 0) {
        struct sockaddr_un addr;
        memset(&addr, 0, sizeof(addr));
        addr.sun_family = AF_UNIX;
        addr.sun_path[0] = '\0';
        size_t nlen = strlen(LIFT_SOCK_NAME);
        memcpy(addr.sun_path + 1, LIFT_SOCK_NAME, nlen);
        socklen_t alen = (socklen_t)(offsetof(struct sockaddr_un, sun_path) + 1 + nlen);
        if (bind(sfd, (struct sockaddr *)&addr, alen) == 0) {
            ld->sock_fd = sfd;
            __android_log_print(ANDROID_LOG_INFO, LOG_TAG, "bound abstract socket @%s", LIFT_SOCK_NAME);
        } else {
            __android_log_print(ANDROID_LOG_ERROR, LOG_TAG, "bind @%s failed: %s", LIFT_SOCK_NAME, strerror(errno));
            close(sfd);
        }
    }

    ld->dev.common.tag = HARDWARE_DEVICE_TAG;
    ld->dev.common.version = SENSORS_DEVICE_API_VERSION_1_3;
    ld->dev.common.module = (struct hw_module_t *)module;
    ld->dev.common.close = lift_close;
    ld->dev.activate = lift_activate;
    ld->dev.setDelay = lift_set_delay;
    ld->dev.poll = lift_poll;
    ld->dev.batch = lift_batch;
    ld->dev.flush = lift_flush;
    *device = &ld->dev.common;
    __android_log_print(ANDROID_LOG_INFO, LOG_TAG, "opened Samsung Pickup Gesture (0x10036) sub-HAL");
    return 0;
}

static int lift_get_sensors_list(struct sensors_module_t *module, struct sensor_t const **list) {
    (void)module;
    *list = kSensors;
    return 1;
}

static int lift_set_operation_mode(unsigned int mode) {
    return (mode == 0) ? 0 : -EINVAL;
}

static struct hw_module_methods_t kModuleMethods = {
    .open = lift_open,
};

struct sensors_module_t HMI __attribute__((visibility("default"))) = {
    .common = {
        .tag = HARDWARE_MODULE_TAG,
        .module_api_version = SENSORS_MODULE_API_VERSION_0_1,
        .hal_api_version = 0,
        .id = "sensors",
        .name = "Umi Samsung Lift-to-Wake Sensor Sub-HAL",
        .author = "umi-port-fixes",
        .methods = &kModuleMethods,
        .dso = NULL,
        .reserved = { 0 },
    },
    .get_sensors_list = lift_get_sensors_list,
    .set_operation_mode = lift_set_operation_mode,
};
