// SPDX-License-Identifier: Apache-2.0
/*
 * umi-pickup-bridge — Zero-CPU hardware pickup sensor bridge for umi.
 *
 * Listens to Xiaomi's ADSP wakeup sensor xiaomi.sensor.pickup (33171036)
 * via /system/lib64/libandroid.so (ASensorManager + ALooper_pollOnce) and
 * forwards pickup events to sensors.samsung_lift.so over abstract AF_UNIX
 * socket "@umi_samsung_lift_v1".
 */

#define _GNU_SOURCE
#include <dlfcn.h>
#include <errno.h>
#include <signal.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/un.h>
#include <unistd.h>
#include <android/log.h>

#define LOG_TAG "umi-pickup-bridge"
#define SENSOR_TYPE_XIAOMI_PICKUP 33171036
#define LIFT_SOCK_NAME            "umi_samsung_lift_v1"

typedef struct ASensorManager ASensorManager;
typedef struct ASensor ASensor;
typedef struct ASensorEventQueue ASensorEventQueue;
typedef struct ALooper ALooper;
typedef const ASensor *ASensorRef;
typedef const ASensorRef *ASensorList;

typedef struct ASensorEvent {
    int32_t version;
    int32_t sensor;
    int32_t type;
    int32_t reserved0;
    int64_t timestamp;
    union {
        float data[16];
        int64_t u64[8];
    };
    uint32_t flags;
    int32_t reserved1[3];
} ASensorEvent;

typedef ASensorManager *(*fn_getInstanceForPackage)(const char *);
typedef ASensorManager *(*fn_getInstance)(void);
typedef int (*fn_getSensorList)(ASensorManager *, ASensorList *);
typedef int (*fn_getType)(const ASensor *);
typedef bool (*fn_isWakeUpSensor)(const ASensor *);
typedef ASensorEventQueue *(*fn_createEventQueue)(ASensorManager *, ALooper *, int, void *, void *);
typedef int (*fn_enableSensor)(ASensorEventQueue *, const ASensor *);
typedef ssize_t (*fn_getEvents)(ASensorEventQueue *, ASensorEvent *, size_t);
typedef ALooper *(*fn_looperPrepare)(int);
typedef int (*fn_looperPollOnce)(int, int *, int *, void **);

static volatile sig_atomic_t g_running = 1;
static void on_sig(int sig) { (void)sig; g_running = 0; }

static void send_pickup_trigger(int sfd, float val) {
    struct sockaddr_un addr;
    memset(&addr, 0, sizeof(addr));
    addr.sun_family = AF_UNIX;
    addr.sun_path[0] = '\0';
    size_t nlen = strlen(LIFT_SOCK_NAME);
    memcpy(addr.sun_path + 1, LIFT_SOCK_NAME, nlen);
    socklen_t alen = (socklen_t)(offsetof(struct sockaddr_un, sun_path) + 1 + nlen);
    ssize_t n = sendto(sfd, &val, sizeof(val), MSG_DONTWAIT, (struct sockaddr *)&addr, alen);
    __android_log_print(ANDROID_LOG_INFO, LOG_TAG, "forwarded pickup val=%.1f -> @%s (rc=%zd, err=%d)",
                        val, LIFT_SOCK_NAME, n, (n < 0) ? errno : 0);
}

int main(void) {
    signal(SIGTERM, on_sig);
    signal(SIGINT, on_sig);

    void *lib = dlopen("/system/lib64/libandroid.so", RTLD_NOW);
    if (!lib) {
        __android_log_print(ANDROID_LOG_ERROR, LOG_TAG, "dlopen libandroid.so failed: %s", dlerror());
        return 1;
    }

    fn_getInstanceForPackage getMgrPkg = (fn_getInstanceForPackage)dlsym(lib, "ASensorManager_getInstanceForPackage");
    fn_getInstance getMgr = (fn_getInstance)dlsym(lib, "ASensorManager_getInstance");
    fn_getSensorList getList = (fn_getSensorList)dlsym(lib, "ASensorManager_getSensorList");
    fn_getType getType = (fn_getType)dlsym(lib, "ASensor_getType");
    fn_isWakeUpSensor isWakeUp = (fn_isWakeUpSensor)dlsym(lib, "ASensor_isWakeUpSensor");
    fn_createEventQueue createQ = (fn_createEventQueue)dlsym(lib, "ASensorManager_createEventQueue");
    fn_enableSensor enableS = (fn_enableSensor)dlsym(lib, "ASensorEventQueue_enableSensor");
    fn_getEvents getEvents = (fn_getEvents)dlsym(lib, "ASensorEventQueue_getEvents");
    fn_looperPrepare looperPrep = (fn_looperPrepare)dlsym(lib, "ALooper_prepare");
    fn_looperPollOnce looperPoll = (fn_looperPollOnce)dlsym(lib, "ALooper_pollOnce");

    if ((!getMgrPkg && !getMgr) || !getList || !getType || !createQ || !enableS || !getEvents || !looperPrep || !looperPoll) {
        __android_log_print(ANDROID_LOG_ERROR, LOG_TAG, "missing libandroid sensor symbols");
        return 1;
    }

    ASensorManager *mgr = NULL;
    const ASensor *pickup = NULL;
    for (int attempt = 0; attempt < 30 && g_running; attempt++) {
        mgr = getMgrPkg ? getMgrPkg("android") : getMgr();
        if (mgr) {
            ASensorList list = NULL;
            int count = getList(mgr, &list);
            for (int i = 0; i < count; i++) {
                if (getType(list[i]) == SENSOR_TYPE_XIAOMI_PICKUP) {
                    if (!pickup || (isWakeUp && isWakeUp(list[i]))) {
                        pickup = list[i];
                    }
                }
            }
            if (pickup) break;
        }
        sleep(1);
    }

    if (!pickup) {
        __android_log_print(ANDROID_LOG_ERROR, LOG_TAG, "xiaomi.sensor.pickup (33171036) not found");
        return 1;
    }

    ALooper *looper = looperPrep(1);
    ASensorEventQueue *q = createQ(mgr, looper, 1, NULL, NULL);
    if (!q || enableS(q, pickup) < 0) {
        __android_log_print(ANDROID_LOG_ERROR, LOG_TAG, "failed to enable xiaomi.sensor.pickup");
        return 1;
    }

    int sfd = socket(AF_UNIX, SOCK_DGRAM | SOCK_CLOEXEC, 0);
    __android_log_print(ANDROID_LOG_INFO, LOG_TAG, "listening to xiaomi.sensor.pickup (33171036, wakeup=%d)",
                        isWakeUp ? (int)isWakeUp(pickup) : -1);

    ASensorEvent evs[8];
    while (g_running) {
        int rc = looperPoll(-1, NULL, NULL, NULL);
        if (rc < 0 && errno != EINTR) break;
        ssize_t n;
        while ((n = getEvents(q, evs, 8)) > 0) {
            for (ssize_t i = 0; i < n; i++) {
                float v = evs[i].data[0];
                __android_log_print(ANDROID_LOG_INFO, LOG_TAG, "ADSP pickup event data[0]=%.2f", v);
                /* Forward 1.0f (Samsung Lift-to-Wake put-up) to sensors.samsung_lift.so */
                if (v >= 0.5f) {
                    send_pickup_trigger(sfd, 1.0f);
                }
            }
        }
    }

    if (sfd >= 0) close(sfd);
    return 0;
}
