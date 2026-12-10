// SPDX-License-Identifier: Apache-2.0
/*
 * umi-btaudio-hal — Standalone AIDL android.hardware.bluetooth.audio
 * IBluetoothAudioProviderFactory/default (V3) HAL for Xiaomi Mi 10 (umi)
 * on Samsung OneUI 9 / Android 17.
 *
 * Bridges Samsung com.android.bluetooth (AIDL A2DP_SOFTWARE_ENCODING_DATAPATH)
 * to our companion audio.bluetooth.default.so via a shared-memory FMQ ring
 * buffer passed over a Unix domain socket. Zero patching of com.android.bt.
 */

#include "btaudio_ipc.h"

#include <aidl/android/hardware/bluetooth/audio/AudioCapabilities.h>
#include <aidl/android/hardware/bluetooth/audio/AudioConfiguration.h>
#include <aidl/android/hardware/bluetooth/audio/BluetoothAudioStatus.h>
#include <aidl/android/hardware/bluetooth/audio/BnBluetoothAudioProvider.h>
#include <aidl/android/hardware/bluetooth/audio/BnBluetoothAudioProviderFactory.h>
#include <aidl/android/hardware/bluetooth/audio/ChannelMode.h>
#include <aidl/android/hardware/bluetooth/audio/IBluetoothAudioPort.h>
#include <aidl/android/hardware/bluetooth/audio/LatencyMode.h>
#include <aidl/android/hardware/bluetooth/audio/PcmCapabilities.h>
#include <aidl/android/hardware/bluetooth/audio/PcmConfiguration.h>
#include <aidl/android/hardware/bluetooth/audio/SessionType.h>
#include <aidl/android/hardware/common/NativeHandle.h>
#include <aidl/android/hardware/common/fmq/GrantorDescriptor.h>
#include <aidl/android/hardware/common/fmq/MQDescriptor.h>
#include <aidl/android/hardware/common/fmq/SynchronizedReadWrite.h>

#include <android/binder_ibinder.h>
#include <android/binder_status.h>

#include <atomic>
#include <chrono>
#include <condition_variable>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <dlfcn.h>
#include <errno.h>
#include <fcntl.h>
#include <linux/memfd.h>
#include <memory>
#include <mutex>
#include <sys/mman.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <sys/un.h>
#include <thread>
#include <unistd.h>
#include <vector>

using aidl::android::hardware::bluetooth::audio::AudioCapabilities;
using aidl::android::hardware::bluetooth::audio::AudioConfiguration;
using aidl::android::hardware::bluetooth::audio::BluetoothAudioStatus;
using aidl::android::hardware::bluetooth::audio::BnBluetoothAudioProvider;
using aidl::android::hardware::bluetooth::audio::BnBluetoothAudioProviderFactory;
using aidl::android::hardware::bluetooth::audio::ChannelMode;
using aidl::android::hardware::bluetooth::audio::IBluetoothAudioPort;
using aidl::android::hardware::bluetooth::audio::IBluetoothAudioProvider;
using aidl::android::hardware::bluetooth::audio::LatencyMode;
using aidl::android::hardware::bluetooth::audio::PcmCapabilities;
using aidl::android::hardware::bluetooth::audio::PcmConfiguration;
using aidl::android::hardware::bluetooth::audio::SessionType;
using aidl::android::hardware::common::NativeHandle;
using aidl::android::hardware::common::fmq::GrantorDescriptor;
using aidl::android::hardware::common::fmq::MQDescriptor;
using aidl::android::hardware::common::fmq::SynchronizedReadWrite;
using ndk::ScopedAStatus;
using ndk::ScopedFileDescriptor;

namespace {

static int createShmFd(size_t size) {
    int fd = static_cast<int>(syscall(SYS_memfd_create, "umi_btaudio_fmq", MFD_CLOEXEC));
    if (fd >= 0) {
        if (ftruncate(fd, static_cast<off_t>(size)) == 0) {
            return fd;
        }
        close(fd);
    }
    return -1;
}

class SessionManager {
  public:
    static SessionManager &instance() {
        static SessionManager s;
        return s;
    }

    bool startSession(const std::shared_ptr<IBluetoothAudioPort> &hostIf,
                      const PcmConfiguration &pcm,
                      MQDescriptor<int8_t, SynchronizedReadWrite> *outDesc) {
        std::lock_guard<std::mutex> lk(mu_);
        cleanupLocked();

        shmFd_ = createShmFd(kFmqTotalShmSize);
        if (shmFd_ < 0) {
            fprintf(stderr, "umi-btaudio-hal: createShmFd failed: %s\n", strerror(errno));
            return false;
        }
        shmMap_ = mmap(nullptr, kFmqTotalShmSize, PROT_READ | PROT_WRITE, MAP_SHARED, shmFd_, 0);
        if (shmMap_ == MAP_FAILED) {
            shmMap_ = nullptr;
            close(shmFd_);
            shmFd_ = -1;
            return false;
        }
        memset(shmMap_, 0, kFmqTotalShmSize);

        hostIf_ = hostIf;
        sampleRate_ = pcm.sampleRateHz > 0 ? static_cast<uint32_t>(pcm.sampleRateHz) : 44100;
        bitsPerSample_ = pcm.bitsPerSample > 0 ? static_cast<uint32_t>(pcm.bitsPerSample) : 16;
        channelCount_ = (pcm.channelMode == ChannelMode::MONO) ? 1 : 2;
        dataIntervalUs_ = pcm.dataIntervalUs > 0 ? static_cast<uint32_t>(pcm.dataIntervalUs) : 20000;
        active_ = true;
        streamState_ = 0;

        // Build exact AOSP FMQ MQDescriptor (4 grantors: READPTR, WRITEPTR, DATA, EVFLAGWORD)
        outDesc->grantors.clear();
        outDesc->grantors.push_back(GrantorDescriptor{0, 0, kFmqReadPtrOffset, 8});
        outDesc->grantors.push_back(GrantorDescriptor{0, 0, kFmqWritePtrOffset, 8});
        outDesc->grantors.push_back(GrantorDescriptor{0, 0, kFmqDataOffset, kFmqDataSize});
        outDesc->grantors.push_back(GrantorDescriptor{0, 0, kFmqEventFlagOffset, 4});

        outDesc->handle.fds.clear();
        outDesc->handle.fds.emplace_back(dup(shmFd_));
        outDesc->handle.ints.clear();
        outDesc->quantum = 1;
        outDesc->flags = 1; // kSynchronizedReadWrite

        fprintf(stderr, "umi-btaudio-hal: session started (%u Hz, %u-bit, %u ch, %u us)\n",
                sampleRate_, bitsPerSample_, channelCount_, dataIntervalUs_);
        return true;
    }

    void endSession() {
        std::lock_guard<std::mutex> lk(mu_);
        fprintf(stderr, "umi-btaudio-hal: session ended\n");
        cleanupLocked();
        cv_.notify_all();
    }

    void onStreamStarted(BluetoothAudioStatus st) {
        std::lock_guard<std::mutex> lk(mu_);
        lastStatus_ = static_cast<int32_t>(st);
        streamState_ = (st == BluetoothAudioStatus::SUCCESS) ? 1 : 0;
        pendingAck_ = false;
        cv_.notify_all();
    }

    void onStreamSuspended(BluetoothAudioStatus st) {
        std::lock_guard<std::mutex> lk(mu_);
        lastStatus_ = static_cast<int32_t>(st);
        streamState_ = 0;
        pendingAck_ = false;
        cv_.notify_all();
    }

    void handleIpcClient(int cfd) {
        BtAudioIpcReq req{};
        ssize_t n = recv(cfd, &req, sizeof(req), 0);
        if (n != sizeof(req)) return;

        BtAudioIpcResp resp{};
        int sendFd = -1;

        if (req.cmd == BTAUDIO_CMD_GET_SESSION) {
            std::lock_guard<std::mutex> lk(mu_);
            if (active_ && shmFd_ >= 0) {
                resp.status = 0;
                resp.active = 1;
                resp.sampleRate = sampleRate_;
                resp.bitsPerSample = bitsPerSample_;
                resp.channelCount = channelCount_;
                resp.dataIntervalUs = dataIntervalUs_;
                resp.dataOffset = kFmqDataOffset;
                resp.dataSize = kFmqDataSize;
                resp.readPtrOffset = kFmqReadPtrOffset;
                resp.writePtrOffset = kFmqWritePtrOffset;
                resp.efOffset = kFmqEventFlagOffset;
                resp.shmSize = kFmqTotalShmSize;
                sendFd = dup(shmFd_);
            } else {
                resp.status = -1;
                resp.active = 0;
            }
        } else if (req.cmd == BTAUDIO_CMD_START_STREAM) {
            std::shared_ptr<IBluetoothAudioPort> port;
            {
                std::lock_guard<std::mutex> lk(mu_);
                if (!active_ || !hostIf_) {
                    resp.status = -1;
                } else if (streamState_ == 1) {
                    resp.status = 0;
                } else {
                    port = hostIf_;
                    pendingAck_ = true;
                }
            }
            if (port) {
                auto st = port->startStream(false);
                if (!st.isOk()) {
                    resp.status = -2;
                } else {
                    std::unique_lock<std::mutex> lk(mu_);
                    cv_.wait_for(lk, std::chrono::milliseconds(1500),
                                 [this]() { return !pendingAck_ || !active_; });
                    resp.status = (active_ && streamState_ == 1) ? 0 : -3;
                }
            }
        } else if (req.cmd == BTAUDIO_CMD_SUSPEND_STREAM || req.cmd == BTAUDIO_CMD_STOP_STREAM) {
            std::shared_ptr<IBluetoothAudioPort> port;
            {
                std::lock_guard<std::mutex> lk(mu_);
                port = hostIf_;
                pendingAck_ = true;
            }
            if (port) {
                if (req.cmd == BTAUDIO_CMD_STOP_STREAM) port->stopStream();
                else port->suspendStream();
                std::unique_lock<std::mutex> lk(mu_);
                cv_.wait_for(lk, std::chrono::milliseconds(500),
                             [this]() { return !pendingAck_ || !active_; });
            }
            resp.status = 0;
        } else {
            resp.status = -EINVAL;
        }

        struct msghdr msg{};
        struct iovec iov{&resp, sizeof(resp)};
        msg.msg_iov = &iov;
        msg.msg_iovlen = 1;

        char cbuf[CMSG_SPACE(sizeof(int))] = {};
        if (sendFd >= 0) {
            msg.msg_control = cbuf;
            msg.msg_controllen = sizeof(cbuf);
            struct cmsghdr *cmsg = CMSG_FIRSTHDR(&msg);
            cmsg->cmsg_level = SOL_SOCKET;
            cmsg->cmsg_type = SCM_RIGHTS;
            cmsg->cmsg_len = CMSG_LEN(sizeof(int));
            memcpy(CMSG_DATA(cmsg), &sendFd, sizeof(int));
        }
        sendmsg(cfd, &msg, MSG_NOSIGNAL);
        if (sendFd >= 0) close(sendFd);
    }

  private:
    void cleanupLocked() {
        active_ = false;
        streamState_ = 0;
        pendingAck_ = false;
        hostIf_.reset();
        if (shmMap_) {
            munmap(shmMap_, kFmqTotalShmSize);
            shmMap_ = nullptr;
        }
        if (shmFd_ >= 0) {
            close(shmFd_);
            shmFd_ = -1;
        }
    }

    std::mutex mu_;
    std::condition_variable cv_;
    bool active_ = false;
    int streamState_ = 0;
    bool pendingAck_ = false;
    int32_t lastStatus_ = 0;
    int shmFd_ = -1;
    void *shmMap_ = nullptr;
    std::shared_ptr<IBluetoothAudioPort> hostIf_;
    uint32_t sampleRate_ = 44100;
    uint32_t bitsPerSample_ = 16;
    uint32_t channelCount_ = 2;
    uint32_t dataIntervalUs_ = 20000;
};

class UmiBluetoothAudioProvider : public BnBluetoothAudioProvider {
  public:
    explicit UmiBluetoothAudioProvider(SessionType type) : type_(type) {}

    ScopedAStatus startSession(
        const std::shared_ptr<IBluetoothAudioPort> &hostIf,
        const AudioConfiguration &audioConfig,
        const std::vector<LatencyMode> & /*supportedLatencyModes*/,
        MQDescriptor<int8_t, SynchronizedReadWrite> *_aidl_return) override {
        if (!hostIf) {
            return ScopedAStatus::fromExceptionCode(EX_ILLEGAL_ARGUMENT);
        }
        PcmConfiguration pcm{};
        if (audioConfig.getTag() == AudioConfiguration::Tag::pcmConfig) {
            pcm = audioConfig.get<AudioConfiguration::Tag::pcmConfig>();
        } else {
            pcm.sampleRateHz = 44100;
            pcm.bitsPerSample = 16;
            pcm.channelMode = ChannelMode::STEREO;
            pcm.dataIntervalUs = 20000;
        }
        if (!SessionManager::instance().startSession(hostIf, pcm, _aidl_return)) {
            return ScopedAStatus::fromExceptionCode(EX_SERVICE_SPECIFIC);
        }
        return ScopedAStatus::ok();
    }

    ScopedAStatus endSession() override {
        SessionManager::instance().endSession();
        return ScopedAStatus::ok();
    }

    ScopedAStatus streamStarted(BluetoothAudioStatus status) override {
        SessionManager::instance().onStreamStarted(status);
        return ScopedAStatus::ok();
    }

    ScopedAStatus streamSuspended(BluetoothAudioStatus status) override {
        SessionManager::instance().onStreamSuspended(status);
        return ScopedAStatus::ok();
    }

    ScopedAStatus updateAudioConfiguration(const AudioConfiguration & /*audioConfig*/) override {
        return ScopedAStatus::ok();
    }

    ScopedAStatus setLowLatencyModeAllowed(bool /*allowed*/) override {
        return ScopedAStatus::ok();
    }

    ScopedAStatus parseA2dpConfiguration(
        const aidl::android::hardware::bluetooth::audio::CodecId & /*codecId*/,
        const std::vector<uint8_t> & /*configuration*/,
        aidl::android::hardware::bluetooth::audio::CodecParameters * /*_aidl_return*/) override {
        return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION);
    }

    ScopedAStatus getA2dpConfiguration(
        const std::vector<aidl::android::hardware::bluetooth::audio::IBluetoothAudioProvider::A2dpRemoteCapabilities> & /*remoteCapabilities*/,
        const aidl::android::hardware::bluetooth::audio::IBluetoothAudioProvider::A2dpConfigurationHint & /*hint*/,
        std::optional<aidl::android::hardware::bluetooth::audio::IBluetoothAudioProvider::A2dpConfiguration> * /*_aidl_return*/) override {
        return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION);
    }

    ScopedAStatus setCodecPriority(
        const aidl::android::hardware::bluetooth::audio::CodecId & /*codecId*/,
        int32_t /*priority*/) override {
        return ScopedAStatus::ok();
    }

    ScopedAStatus getLeAudioAseConfiguration(
        const std::optional<std::vector<std::optional<aidl::android::hardware::bluetooth::audio::IBluetoothAudioProvider::LeAudioDeviceCapabilities>>> & /*remoteSinkAudioCapabilities*/,
        const std::optional<std::vector<std::optional<aidl::android::hardware::bluetooth::audio::IBluetoothAudioProvider::LeAudioDeviceCapabilities>>> & /*remoteSourceAudioCapabilities*/,
        const std::vector<aidl::android::hardware::bluetooth::audio::IBluetoothAudioProvider::LeAudioConfigurationRequirement> & /*requirements*/,
        std::vector<aidl::android::hardware::bluetooth::audio::IBluetoothAudioProvider::LeAudioAseConfigurationSetting> * /*_aidl_return*/) override {
        return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION);
    }

    ScopedAStatus getLeAudioAseQosConfiguration(
        const aidl::android::hardware::bluetooth::audio::IBluetoothAudioProvider::LeAudioAseQosConfigurationRequirement & /*qosRequirement*/,
        aidl::android::hardware::bluetooth::audio::IBluetoothAudioProvider::LeAudioAseQosConfigurationPair * /*_aidl_return*/) override {
        return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION);
    }

    ScopedAStatus getLeAudioAseDatapathConfiguration(
        const std::optional<aidl::android::hardware::bluetooth::audio::IBluetoothAudioProvider::LeAudioAseConfiguration> & /*sinkConfig*/,
        const std::optional<aidl::android::hardware::bluetooth::audio::IBluetoothAudioProvider::LeAudioAseConfiguration> & /*sourceConfig*/,
        aidl::android::hardware::bluetooth::audio::IBluetoothAudioProvider::LeAudioDataPathConfigurationPair * /*_aidl_return*/) override {
        return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION);
    }

    ScopedAStatus onSinkAseMetadataChanged(
        aidl::android::hardware::bluetooth::audio::IBluetoothAudioProvider::AseState /*state*/,
        int32_t /*cigId*/, int32_t /*cisId*/,
        const std::optional<std::vector<std::optional<aidl::android::hardware::bluetooth::audio::MetadataLtv>>> & /*metadata*/) override {
        return ScopedAStatus::ok();
    }

    ScopedAStatus onSourceAseMetadataChanged(
        aidl::android::hardware::bluetooth::audio::IBluetoothAudioProvider::AseState /*state*/,
        int32_t /*cigId*/, int32_t /*cisId*/,
        const std::optional<std::vector<std::optional<aidl::android::hardware::bluetooth::audio::MetadataLtv>>> & /*metadata*/) override {
        return ScopedAStatus::ok();
    }

    ScopedAStatus getLeAudioBroadcastConfiguration(
        const std::optional<std::vector<std::optional<aidl::android::hardware::bluetooth::audio::IBluetoothAudioProvider::LeAudioDeviceCapabilities>>> & /*remoteSinkAudioCapabilities*/,
        const aidl::android::hardware::bluetooth::audio::IBluetoothAudioProvider::LeAudioBroadcastConfigurationRequirement & /*requirement*/,
        aidl::android::hardware::bluetooth::audio::IBluetoothAudioProvider::LeAudioBroadcastConfigurationSetting * /*_aidl_return*/) override {
        return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION);
    }

    ScopedAStatus getLeAudioBroadcastDatapathConfiguration(
        const aidl::android::hardware::bluetooth::audio::AudioContext & /*context*/,
        const std::vector<aidl::android::hardware::bluetooth::audio::IBluetoothAudioProvider::LeAudioBroadcastSubgroupConfiguration> & /*subgroups*/,
        aidl::android::hardware::bluetooth::audio::IBluetoothAudioProvider::LeAudioDataPathConfiguration * /*_aidl_return*/) override {
        return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION);
    }

  private:
    SessionType type_;
};

class UmiBluetoothAudioProviderFactory : public BnBluetoothAudioProviderFactory {
  public:
    ScopedAStatus getProviderCapabilities(
        SessionType sessionType,
        std::vector<AudioCapabilities> *_aidl_return) override {
        _aidl_return->clear();
        if (sessionType == SessionType::A2DP_SOFTWARE_ENCODING_DATAPATH ||
            sessionType == SessionType::HEARING_AID_SOFTWARE_ENCODING_DATAPATH) {
            PcmCapabilities pcm{};
            pcm.sampleRateHz = {44100, 48000, 88200, 96000};
            pcm.channelMode = {ChannelMode::MONO, ChannelMode::STEREO};
            pcm.bitsPerSample = {16, 24, 32};
            pcm.dataIntervalUs = {5000, 10000, 20000};
            AudioCapabilities cap;
            cap.set<AudioCapabilities::Tag::pcmCapabilities>(pcm);
            _aidl_return->push_back(cap);
        }
        return ScopedAStatus::ok();
    }

    ScopedAStatus openProvider(
        SessionType sessionType,
        std::shared_ptr<IBluetoothAudioProvider> *_aidl_return) override {
        if (sessionType == SessionType::A2DP_SOFTWARE_ENCODING_DATAPATH ||
            sessionType == SessionType::HEARING_AID_SOFTWARE_ENCODING_DATAPATH) {
            *_aidl_return = ndk::SharedRefBase::make<UmiBluetoothAudioProvider>(sessionType);
            return ScopedAStatus::ok();
        }
        return ScopedAStatus::fromExceptionCode(EX_UNSUPPORTED_OPERATION);
    }

    ScopedAStatus getProviderInfo(
        SessionType /*sessionType*/,
        std::optional<aidl::android::hardware::bluetooth::audio::IBluetoothAudioProviderFactory::ProviderInfo> *_aidl_return) override {
        *_aidl_return = std::nullopt;
        return ScopedAStatus::ok();
    }
};

static void runIpcServer() {
    unlink(kBtAudioSockPath);
    int sfd = socket(AF_UNIX, SOCK_SEQPACKET | SOCK_CLOEXEC, 0);
    if (sfd < 0) {
        fprintf(stderr, "umi-btaudio-hal: socket failed: %s\n", strerror(errno));
        return;
    }
    struct sockaddr_un addr{};
    addr.sun_family = AF_UNIX;
    strncpy(addr.sun_path, kBtAudioSockPath, sizeof(addr.sun_path) - 1);
    if (bind(sfd, reinterpret_cast<struct sockaddr *>(&addr), sizeof(addr)) < 0) {
        fprintf(stderr, "umi-btaudio-hal: bind(%s) failed: %s\n", kBtAudioSockPath, strerror(errno));
        close(sfd);
        return;
    }
    chmod(kBtAudioSockPath, 0666);
    listen(sfd, 8);
    fprintf(stderr, "umi-btaudio-hal: IPC server listening on %s\n", kBtAudioSockPath);

    while (true) {
        int cfd = accept4(sfd, nullptr, nullptr, SOCK_CLOEXEC);
        if (cfd < 0) continue;
        SessionManager::instance().handleIpcClient(cfd);
        close(cfd);
    }
}

} // namespace

int main() {
    void *lib = dlopen("libbinder_ndk.so", RTLD_NOW);
    if (!lib) {
        fprintf(stderr, "umi-btaudio-hal: dlopen(libbinder_ndk.so) failed: %s\n", dlerror());
        return 1;
    }
    using SetMaxThreadsFn = bool (*)(uint32_t);
    using StartPoolFn = void (*)();
    using JoinPoolFn = void (*)();
    using AddServiceFn = binder_status_t (*)(AIBinder *, const char *);

    auto setMaxThreads = reinterpret_cast<SetMaxThreadsFn>(
        dlsym(lib, "ABinderProcess_setThreadPoolMaxThreadCount"));
    auto startPool = reinterpret_cast<StartPoolFn>(
        dlsym(lib, "ABinderProcess_startThreadPool"));
    auto joinPool = reinterpret_cast<JoinPoolFn>(
        dlsym(lib, "ABinderProcess_joinThreadPool"));
    auto addService = reinterpret_cast<AddServiceFn>(
        dlsym(lib, "AServiceManager_addService"));

    if (!setMaxThreads || !startPool || !joinPool || !addService) {
        fprintf(stderr, "umi-btaudio-hal: missing libbinder_ndk symbols\n");
        return 1;
    }

    std::thread(runIpcServer).detach();

    setMaxThreads(4);
    startPool();

    auto factory = ndk::SharedRefBase::make<UmiBluetoothAudioProviderFactory>();
    const char *svcName = "android.hardware.bluetooth.audio.IBluetoothAudioProviderFactory/default";
    binder_status_t st = addService(factory->asBinder().get(), svcName);
    if (st != STATUS_OK) {
        fprintf(stderr, "umi-btaudio-hal: addService(%s) failed: %d\n", svcName, st);
        return 1;
    }
    fprintf(stderr, "umi-btaudio-hal: registered %s\n", svcName);
    joinPool();
    return 0;
}
