// SPDX-License-Identifier: Apache-2.0
/*
 * audio.bluetooth.default.so — Companion legacy audio HAL (32/64-bit)
 * that connects to umi-btaudio-hal over Unix socket and writes PCM frames
 * directly into the shared-memory FMQ read by com.android.bluetooth.
 */

#include "btaudio_ipc.h"

#include <android/log.h>
#include <atomic>
#include <cerrno>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <linux/futex.h>
#include <mutex>
#include <string>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/syscall.h>
#include <sys/un.h>
#include <time.h>
#include <unistd.h>

// Minimal Android hardware/audio.h ABI definitions (stable since API 21)
extern "C" {

#define HARDWARE_MODULE_TAG 0x48574D54 // 'HWMT'
#define HARDWARE_DEVICE_TAG 0x48574454 // 'HWDT'
#define AUDIO_HARDWARE_MODULE_ID "audio"
#define AUDIO_MODULE_API_VERSION_0_1 0x0001
#define AUDIO_DEVICE_API_VERSION_2_0 0x0200
#define AUDIO_FORMAT_PCM_16_BIT 0x1U
#define AUDIO_CHANNEL_OUT_MONO 0x1U
#define AUDIO_CHANNEL_OUT_STEREO 0x3U
#define AUDIO_CHANNEL_IN_MONO 0x10U
#define AUDIO_CHANNEL_IN_STEREO 0xCU

struct hw_module_t;
struct hw_device_t;

struct hw_module_methods_t {
    int (*open)(const struct hw_module_t *module, const char *id, struct hw_device_t **device);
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
    uintptr_t reserved[32 - 7];
};

struct hw_device_t {
    uint32_t tag;
    uint32_t version;
    struct hw_module_t *module;
    uintptr_t reserved[12];
    int (*close)(struct hw_device_t *device);
};

struct audio_config {
    uint32_t sample_rate;
    uint32_t channel_mask;
    uint32_t format;
    alignas(8) uint8_t offload_info[64];
    size_t frame_count;
};

struct audio_stream {
    uint32_t (*get_sample_rate)(const struct audio_stream *stream);
    int (*set_sample_rate)(struct audio_stream *stream, uint32_t rate);
    size_t (*get_buffer_size)(const struct audio_stream *stream);
    uint32_t (*get_channels)(const struct audio_stream *stream);
    uint32_t (*get_format)(const struct audio_stream *stream);
    int (*set_format)(struct audio_stream *stream, uint32_t format);
    int (*standby)(struct audio_stream *stream);
    int (*dump)(const struct audio_stream *stream, int fd);
    uint32_t (*get_device)(const struct audio_stream *stream);
    int (*set_device)(struct audio_stream *stream, uint32_t device);
    int (*set_parameters)(struct audio_stream *stream, const char *kv_pairs);
    char *(*get_parameters)(const struct audio_stream *stream, const char *keys);
    int (*add_audio_effect)(const struct audio_stream *stream, void *effect);
    int (*remove_audio_effect)(const struct audio_stream *stream, void *effect);
};

struct audio_stream_out {
    struct audio_stream common;
    uint32_t (*get_latency)(const struct audio_stream_out *stream);
    int (*set_volume)(struct audio_stream_out *stream, float left, float right);
    ssize_t (*write)(struct audio_stream_out *stream, const void *buffer, size_t bytes);
    int (*get_render_position)(const struct audio_stream_out *stream, uint32_t *dsp_frames);
    int (*get_next_write_timestamp)(const struct audio_stream_out *stream, int64_t *timestamp);
    int (*set_callback)(struct audio_stream_out *stream, void *callback, void *cookie);
    int (*pause)(struct audio_stream_out *stream);
    int (*resume)(struct audio_stream_out *stream);
    int (*drain)(struct audio_stream_out *stream, int type);
    int (*flush)(struct audio_stream_out *stream);
    int (*get_presentation_position)(const struct audio_stream_out *stream,
                                     uint64_t *frames, struct timespec *timestamp);
    int (*start)(const struct audio_stream_out *stream);
    int (*stop)(const struct audio_stream_out *stream);
    int (*create_mmap_buffer)(const struct audio_stream_out *stream, int32_t min_size_frames, void *info);
    int (*get_mmap_position)(const struct audio_stream_out *stream, void *position);
    void (*update_source_metadata)(struct audio_stream_out *stream, const void *source_metadata);
};

struct audio_hw_device {
    struct hw_device_t common;
    uint32_t (*get_supported_devices)(const struct audio_hw_device *dev);
    int (*init_check)(const struct audio_hw_device *dev);
    int (*set_voice_volume)(struct audio_hw_device *dev, float volume);
    int (*set_master_volume)(struct audio_hw_device *dev, float volume);
    int (*get_master_volume)(struct audio_hw_device *dev, float *volume);
    int (*set_mode)(struct audio_hw_device *dev, int mode);
    int (*set_mic_mute)(struct audio_hw_device *dev, bool state);
    int (*get_mic_mute)(const struct audio_hw_device *dev, bool *state);
    int (*set_parameters)(struct audio_hw_device *dev, const char *kv_pairs);
    char *(*get_parameters)(const struct audio_hw_device *dev, const char *keys);
    size_t (*get_input_buffer_size)(const struct audio_hw_device *dev, const struct audio_config *config);
    int (*open_output_stream)(struct audio_hw_device *dev, int handle, uint32_t devices,
                              uint32_t flags, struct audio_config *config,
                              struct audio_stream_out **stream_out, const char *address);
    void (*close_output_stream)(struct audio_hw_device *dev, struct audio_stream_out *stream_out);
    int (*open_input_stream)(struct audio_hw_device *dev, int handle, uint32_t devices,
                             struct audio_config *config, void **stream_in,
                             uint32_t flags, const char *address, int source);
    void (*close_input_stream)(struct audio_hw_device *dev, void *stream_in);
    int (*dump)(const struct audio_hw_device *dev, int fd);
    int (*set_master_mute)(struct audio_hw_device *dev, bool mute);
    int (*get_master_mute)(struct audio_hw_device *dev, bool *mute);
    int (*create_audio_patch)(struct audio_hw_device *dev, unsigned int num_sources,
                              const void *sources, unsigned int num_sinks,
                              const void *sinks, int *handle);
    int (*release_audio_patch)(struct audio_hw_device *dev, int handle);
    int (*get_audio_port)(struct audio_hw_device *dev, void *port);
    int (*set_audio_port_config)(struct audio_hw_device *dev, const void *config);
};

} // extern "C"

namespace {

static bool ipcCall(BtAudioIpcCmd cmd, BtAudioIpcResp *resp, int *outFd = nullptr) {
    int sfd = socket(AF_UNIX, SOCK_SEQPACKET | SOCK_CLOEXEC, 0);
    if (sfd < 0) return false;
    struct sockaddr_un addr{};
    addr.sun_family = AF_UNIX;
    strncpy(addr.sun_path, kBtAudioSockPath, sizeof(addr.sun_path) - 1);
    if (connect(sfd, reinterpret_cast<struct sockaddr *>(&addr), sizeof(addr)) < 0) {
        close(sfd);
        return false;
    }
    BtAudioIpcReq req{static_cast<uint32_t>(cmd), 0};
    if (send(sfd, &req, sizeof(req), MSG_NOSIGNAL) != sizeof(req)) {
        close(sfd);
        return false;
    }

    struct msghdr msg{};
    struct iovec iov{resp, sizeof(*resp)};
    msg.msg_iov = &iov;
    msg.msg_iovlen = 1;
    char cbuf[CMSG_SPACE(sizeof(int))] = {};
    msg.msg_control = cbuf;
    msg.msg_controllen = sizeof(cbuf);

    ssize_t n = recvmsg(sfd, &msg, 0);
    close(sfd);
    if (n != sizeof(*resp)) return false;

    if (outFd) {
        *outFd = -1;
        for (struct cmsghdr *cmsg = CMSG_FIRSTHDR(&msg); cmsg; cmsg = CMSG_NXTHDR(&msg, cmsg)) {
            if (cmsg->cmsg_level == SOL_SOCKET && cmsg->cmsg_type == SCM_RIGHTS) {
                memcpy(outFd, CMSG_DATA(cmsg), sizeof(int));
                break;
            }
        }
    }
    return true;
}

struct UmiBtStreamOut {
    struct audio_stream_out stream;
    std::mutex mu;
    uint32_t sampleRate = 44100;
    uint32_t channelMask = AUDIO_CHANNEL_OUT_STEREO;
    uint32_t format = AUDIO_FORMAT_PCM_16_BIT;
    bool streaming = false;
    int shmFd = -1;
    uint8_t *shm = nullptr;
    uint32_t shmSize = 0;
    uint32_t dataOff = kFmqDataOffset;
    uint32_t dataSize = kFmqDataSize;
    uint32_t rOff = kFmqReadPtrOffset;
    uint32_t wOff = kFmqWritePtrOffset;
    uint32_t efOff = kFmqEventFlagOffset;
    uint64_t framesWritten = 0;

    void unmapShm() {
        if (shm) {
            munmap(shm, shmSize);
            shm = nullptr;
        }
        if (shmFd >= 0) {
            close(shmFd);
            shmFd = -1;
        }
    }

    bool ensureSession() {
        if (shm && streaming) return true;
        if (!shm) {
            BtAudioIpcResp r{};
            int fd = -1;
            if (!ipcCall(BTAUDIO_CMD_GET_SESSION, &r, &fd) || r.status != 0 || fd < 0) {
                if (fd >= 0) close(fd);
                return false;
            }
            void *p = mmap(nullptr, r.shmSize, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
            if (p == MAP_FAILED) {
                close(fd);
                return false;
            }
            shmFd = fd;
            shm = static_cast<uint8_t *>(p);
            shmSize = r.shmSize;
            dataOff = r.dataOffset;
            dataSize = r.dataSize;
            rOff = r.readPtrOffset;
            wOff = r.writePtrOffset;
            efOff = r.efOffset;
            if (r.sampleRate > 0) sampleRate = r.sampleRate;
            channelMask = (r.channelCount == 1) ? AUDIO_CHANNEL_OUT_MONO : AUDIO_CHANNEL_OUT_STEREO;
        }
        if (!streaming) {
            BtAudioIpcResp r{};
            if (ipcCall(BTAUDIO_CMD_START_STREAM, &r) && r.status == 0) {
                streaming = true;
            } else {
                return false;
            }
        }
        return true;
    }
};

static uint32_t out_get_sample_rate(const struct audio_stream *s) {
    return reinterpret_cast<const UmiBtStreamOut *>(s)->sampleRate;
}
static int out_set_sample_rate(struct audio_stream *, uint32_t) { return 0; }
static size_t out_get_buffer_size(const struct audio_stream *s) {
    auto *o = reinterpret_cast<const UmiBtStreamOut *>(s);
    size_t ch = (o->channelMask == AUDIO_CHANNEL_OUT_MONO) ? 1 : 2;
    return (o->sampleRate * 20 / 1000) * ch * 2; // 20ms PCM16
}
static uint32_t out_get_channels(const struct audio_stream *s) {
    return reinterpret_cast<const UmiBtStreamOut *>(s)->channelMask;
}
static uint32_t out_get_format(const struct audio_stream *s) {
    return reinterpret_cast<const UmiBtStreamOut *>(s)->format;
}
static int out_set_format(struct audio_stream *, uint32_t) { return 0; }
static int out_standby(struct audio_stream *s) {
    auto *o = reinterpret_cast<UmiBtStreamOut *>(s);
    std::lock_guard<std::mutex> lk(o->mu);
    if (o->streaming) {
        BtAudioIpcResp r{};
        ipcCall(BTAUDIO_CMD_SUSPEND_STREAM, &r);
        o->streaming = false;
    }
    return 0;
}
static int out_dump(const struct audio_stream *, int) { return 0; }
static uint32_t out_get_device(const struct audio_stream *) { return 0x80; }
static int out_set_device(struct audio_stream *, uint32_t) { return 0; }
static int out_set_parameters(struct audio_stream *s, const char *kv) {
    if (kv && strstr(kv, "A2dpSuspended=true")) {
        out_standby(s);
    }
    return 0;
}
static char *out_get_parameters(const struct audio_stream *s, const char *keys) {
    auto *o = reinterpret_cast<const UmiBtStreamOut *>(s);
    if (!keys) return strdup("");
    std::string out;
    auto append = [&](const std::string &kv) {
        if (!out.empty()) out.push_back(';');
        out += kv;
    };
    if (strstr(keys, "sup_formats")) {
        append("sup_formats=AUDIO_FORMAT_PCM_16_BIT");
    }
    if (strstr(keys, "sup_sampling_rates")) {
        char buf[96];
        if (o->sampleRate != 44100 && o->sampleRate != 48000 && o->sampleRate > 0) {
            snprintf(buf, sizeof(buf), "sup_sampling_rates=%u|44100|48000", o->sampleRate);
        } else {
            snprintf(buf, sizeof(buf), "sup_sampling_rates=44100|48000");
        }
        append(buf);
    }
    if (strstr(keys, "sup_channels")) {
        append("sup_channels=AUDIO_CHANNEL_OUT_STEREO");
    }
    __android_log_print(ANDROID_LOG_INFO, "umi-btaudio-so",
                        "out_get_parameters(%s) -> '%s'", keys, out.c_str());
    return strdup(out.c_str());
}
static int out_add_effect(const struct audio_stream *, void *) { return 0; }
static int out_remove_effect(const struct audio_stream *, void *) { return 0; }
static uint32_t out_get_latency(const struct audio_stream_out *) { return 80; }
static int out_set_volume(struct audio_stream_out *, float, float) { return -ENOSYS; }

static ssize_t out_write(struct audio_stream_out *s, const void *buffer, size_t bytes) {
    auto *o = reinterpret_cast<UmiBtStreamOut *>(s);
    std::lock_guard<std::mutex> lk(o->mu);
    if (!o->ensureSession()) {
        static uint32_t noSessCount = 0;
        if ((noSessCount++ % 100) == 0) {
            __android_log_print(ANDROID_LOG_WARN, "umi-btaudio-so",
                                "out_write: no active BT session yet (bytes=%zu)", bytes);
        }
        // Sleep pacing time so AudioFlinger doesn't spin if BT disconnected
        size_t ch = (o->channelMask == AUDIO_CHANNEL_OUT_MONO) ? 1 : 2;
        uint32_t us = static_cast<uint32_t>((bytes * 1000000ULL) / (o->sampleRate * ch * 2));
        if (us > 0 && us < 100000) usleep(us);
        return static_cast<ssize_t>(bytes);
    }

    auto *rPtr = reinterpret_cast<std::atomic<uint64_t> *>(o->shm + o->rOff);
    auto *wPtr = reinterpret_cast<std::atomic<uint64_t> *>(o->shm + o->wOff);
    auto *efWord = reinterpret_cast<std::atomic<uint32_t> *>(o->shm + o->efOff);
    uint8_t *ring = o->shm + o->dataOff;

    const uint8_t *src = static_cast<const uint8_t *>(buffer);
    size_t remaining = bytes;
    int retries = 0;

    while (remaining > 0 && retries < 25) {
        uint64_t r = rPtr->load(std::memory_order_acquire);
        uint64_t w = wPtr->load(std::memory_order_relaxed);
        uint64_t used = w - r;
        if (used >= o->dataSize) {
            usleep(4000);
            retries++;
            continue;
        }
        size_t avail = static_cast<size_t>(o->dataSize - used);
        size_t chunk = (remaining < avail) ? remaining : avail;
        size_t pos = static_cast<size_t>(w % o->dataSize);
        size_t first = o->dataSize - pos;
        if (first > chunk) first = chunk;
        memcpy(ring + pos, src, first);
        if (chunk > first) {
            memcpy(ring, src + first, chunk - first);
        }
        wPtr->store(w + chunk, std::memory_order_release);
        efWord->fetch_or(0x1u, std::memory_order_release);
        syscall(SYS_futex, reinterpret_cast<uint32_t *>(efWord), FUTEX_WAKE, 1, nullptr, nullptr, 0);

        src += chunk;
        remaining -= chunk;
    }

    size_t ch = (o->channelMask == AUDIO_CHANNEL_OUT_MONO) ? 1 : 2;
    o->framesWritten += (bytes - remaining) / (ch * 2);
    static uint32_t okWriteCount = 0;
    if ((okWriteCount++ % 250) == 0) {
        __android_log_print(ANDROID_LOG_INFO, "umi-btaudio-so",
                            "out_write ok: bytes=%zu remaining=%zu totalFrames=%llu",
                            bytes, remaining, static_cast<unsigned long long>(o->framesWritten));
    }
    return static_cast<ssize_t>(bytes);
}

static int out_get_render_position(const struct audio_stream_out *s, uint32_t *dsp_frames) {
    auto *o = reinterpret_cast<const UmiBtStreamOut *>(s);
    if (dsp_frames) *dsp_frames = static_cast<uint32_t>(o->framesWritten);
    return 0;
}
static int out_get_presentation_position(const struct audio_stream_out *s,
                                         uint64_t *frames, struct timespec *ts) {
    auto *o = reinterpret_cast<const UmiBtStreamOut *>(s);
    if (frames) *frames = o->framesWritten;
    if (ts) clock_gettime(CLOCK_MONOTONIC, ts);
    return 0;
}

static uint32_t adev_get_supported_devices(const struct audio_hw_device *) {
    return 0x80u | 0x100u | 0x200u; // A2DP | A2DP_HEADPHONES | A2DP_SPEAKER
}
static int adev_init_check(const struct audio_hw_device *) { return 0; }
static int adev_set_voice_volume(struct audio_hw_device *, float) { return -ENOSYS; }
static int adev_set_master_volume(struct audio_hw_device *, float) { return -ENOSYS; }
static int adev_set_mode(struct audio_hw_device *, int) { return 0; }
static int adev_set_mic_mute(struct audio_hw_device *, bool) { return -ENOSYS; }
static int adev_get_mic_mute(const struct audio_hw_device *, bool *) { return -ENOSYS; }
static int adev_set_parameters(struct audio_hw_device *, const char *) { return 0; }
static char *adev_get_parameters(const struct audio_hw_device *, const char *) { return strdup(""); }
static size_t adev_get_input_buffer_size(const struct audio_hw_device *, const struct audio_config *) { return 0; }
static int adev_dump(const struct audio_hw_device *, int) { return 0; }

static int adev_open_output_stream(struct audio_hw_device *, int, uint32_t, uint32_t,
                                   struct audio_config *config,
                                   struct audio_stream_out **stream_out, const char *) {
    auto *o = new UmiBtStreamOut();
    memset(&o->stream, 0, sizeof(o->stream));
    o->stream.common.get_sample_rate = out_get_sample_rate;
    o->stream.common.set_sample_rate = out_set_sample_rate;
    o->stream.common.get_buffer_size = out_get_buffer_size;
    o->stream.common.get_channels = out_get_channels;
    o->stream.common.get_format = out_get_format;
    o->stream.common.set_format = out_set_format;
    o->stream.common.standby = out_standby;
    o->stream.common.dump = out_dump;
    o->stream.common.get_device = out_get_device;
    o->stream.common.set_device = out_set_device;
    o->stream.common.set_parameters = out_set_parameters;
    o->stream.common.get_parameters = out_get_parameters;
    o->stream.common.add_audio_effect = out_add_effect;
    o->stream.common.remove_audio_effect = out_remove_effect;
    o->stream.get_latency = out_get_latency;
    o->stream.set_volume = out_set_volume;
    o->stream.write = out_write;
    o->stream.get_render_position = out_get_render_position;
    o->stream.get_presentation_position = out_get_presentation_position;

    BtAudioIpcResp r{};
    if (ipcCall(BTAUDIO_CMD_GET_SESSION, &r) && r.status == 0 && r.sampleRate > 0) {
        o->sampleRate = r.sampleRate;
        o->channelMask = (r.channelCount == 1) ? AUDIO_CHANNEL_OUT_MONO : AUDIO_CHANNEL_OUT_STEREO;
    } else if (config && config->sample_rate > 0) {
        o->sampleRate = config->sample_rate;
        if (config->channel_mask) o->channelMask = config->channel_mask;
    }
    if (config) {
        config->sample_rate = o->sampleRate;
        config->channel_mask = o->channelMask;
        config->format = AUDIO_FORMAT_PCM_16_BIT;
    }
    __android_log_print(ANDROID_LOG_INFO, "umi-btaudio-so",
                        "open_output_stream sr=%u ch=0x%x", o->sampleRate, o->channelMask);
    *stream_out = &o->stream;
    return 0;
}

static void adev_close_output_stream(struct audio_hw_device *, struct audio_stream_out *s) {
    if (!s) return;
    auto *o = reinterpret_cast<UmiBtStreamOut *>(s);
    out_standby(&o->stream.common);
    o->unmapShm();
    delete o;
}

static int adev_open_input_stream(struct audio_hw_device *, int, uint32_t,
                                  struct audio_config *, void **, uint32_t, const char *, int) {
    return -ENOSYS;
}
static void adev_close_input_stream(struct audio_hw_device *, void *) {}

static int adev_close(struct hw_device_t *dev) {
    delete reinterpret_cast<struct audio_hw_device *>(dev);
    return 0;
}

static int adev_open(const struct hw_module_t *module, const char *, struct hw_device_t **device) {
    auto *dev = new struct audio_hw_device();
    memset(dev, 0, sizeof(*dev));
    dev->common.tag = HARDWARE_DEVICE_TAG;
    dev->common.version = AUDIO_DEVICE_API_VERSION_2_0;
    dev->common.module = const_cast<struct hw_module_t *>(module);
    dev->common.close = adev_close;
    dev->get_supported_devices = adev_get_supported_devices;
    dev->init_check = adev_init_check;
    dev->set_voice_volume = adev_set_voice_volume;
    dev->set_master_volume = adev_set_master_volume;
    dev->set_mode = adev_set_mode;
    dev->set_mic_mute = adev_set_mic_mute;
    dev->get_mic_mute = adev_get_mic_mute;
    dev->set_parameters = adev_set_parameters;
    dev->get_parameters = adev_get_parameters;
    dev->get_input_buffer_size = adev_get_input_buffer_size;
    dev->open_output_stream = adev_open_output_stream;
    dev->close_output_stream = adev_close_output_stream;
    dev->open_input_stream = adev_open_input_stream;
    dev->close_input_stream = adev_close_input_stream;
    dev->dump = adev_dump;
    __android_log_print(ANDROID_LOG_INFO, "umi-btaudio-so", "adev_open ok (sizeof hw_device_t=%zu)", sizeof(struct hw_device_t));
    *device = &dev->common;
    return 0;
}

static struct hw_module_methods_t g_methods = {
    .open = adev_open,
};

} // namespace

extern "C" {
__attribute__((visibility("default")))
struct hw_module_t HMI = {
    .tag = HARDWARE_MODULE_TAG,
    .module_api_version = AUDIO_MODULE_API_VERSION_0_1,
    .hal_api_version = 0,
    .id = AUDIO_HARDWARE_MODULE_ID,
    .name = "Umi Standalone AIDL Bluetooth Audio HAL",
    .author = "Jopvan",
    .methods = &g_methods,
    .dso = nullptr,
    .reserved = {},
};
}
