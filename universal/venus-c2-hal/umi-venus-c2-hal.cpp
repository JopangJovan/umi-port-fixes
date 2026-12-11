/*
 * umi-venus-c2-hal — Lightweight Universal Codec2 HIDL 1.0 Hardware Encoder HAL
 * for mainline Linux qcom-venus (/dev/video* "qcom-venus-encoder") on Xiaomi Mi 10 (umi).
 *
 * Provides:
 *   - c2.v4l2.avc.encoder  (video/avc,  H.264 hardware encoder)
 *   - c2.v4l2.hevc.encoder (video/hevc, H.265/HEVC hardware encoder)
 *
 * Links against the device's /vendor/lib64/libcodec2_hidl@1.0.so & libcodec2_vndk.so
 * and registers android.hardware.media.c2@1.0::IComponentStore/default.
 */

#define LOG_TAG "UmiVenusC2"

#include <C2Buffer.h>
#include <C2Component.h>
#include <C2Config.h>
#include <C2PlatformSupport.h>
#include <android/log.h>
#include <util/C2InterfaceHelper.h>

#define ALOGI(...) __android_log_print(ANDROID_LOG_INFO, LOG_TAG, __VA_ARGS__)
#define ALOGE(...) __android_log_print(ANDROID_LOG_ERROR, LOG_TAG, __VA_ARGS__)

#include <dirent.h>
#include <errno.h>
#include <fcntl.h>
#include <linux/videodev2.h>
#include <poll.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mman.h>
#include <unistd.h>

#include <atomic>
#include <condition_variable>
#include <deque>
#include <memory>
#include <mutex>
#include <string>
#include <thread>
#include <vector>

namespace {

using android::C2PlatformAllocatorStore;
using android::GetCodec2BlockPool;

template <typename T>
static std::shared_ptr<T> AllocSharedString(const char* str) {
    size_t len = strlen(str) + 1;
    std::shared_ptr<T> ret = T::AllocShared(len);
    if (ret) memcpy(ret->m.value, str, len);
    return ret;
}

template <typename T>
struct SimpleSetter {
    static C2R NoOp(bool mayBlock, C2InterfaceHelper::C2P<T>& me) {
        (void)mayBlock;
        (void)me;
        return C2R::Ok();
    }
};

constexpr uint32_t kHalPixelFormatYCbCr420_888 = 0x23;
constexpr uint32_t kHalPixelFormatImplDefined = 0x22;
constexpr uint32_t kHalPixelFormatYV12 = 0x32315659;

static std::string findVenusEncoderDevice() {
    DIR* dir = opendir("/sys/class/video4linux");
    if (!dir) return "/dev/video2";
    std::string found = "/dev/video2";
    struct dirent* ent;
    while ((ent = readdir(dir)) != nullptr) {
        if (strncmp(ent->d_name, "video", 5) != 0) continue;
        std::string namePath = std::string("/sys/class/video4linux/") + ent->d_name + "/name";
        FILE* f = fopen(namePath.c_str(), "r");
        if (!f) continue;
        char buf[128] = {0};
        if (fgets(buf, sizeof(buf), f)) {
            if (strstr(buf, "qcom-venus-encoder")) {
                found = std::string("/dev/") + ent->d_name;
                fclose(f);
                break;
            }
        }
        fclose(f);
    }
    closedir(dir);
    return found;
}

// Extract Annex-B CSD (SPS+PPS for H.264; VPS+SPS+PPS for HEVC) prefix from first IDR frame.
static size_t findCsdLength(const uint8_t* data, size_t len, bool isHevc) {
    size_t i = 0;
    size_t lastCsdEnd = 0;
    bool inCsd = false;
    while (i + 4 < len) {
        size_t scLen = 0;
        if (data[i] == 0 && data[i + 1] == 0 && data[i + 2] == 1) {
            scLen = 3;
        } else if (data[i] == 0 && data[i + 1] == 0 && data[i + 2] == 0 && data[i + 3] == 1) {
            scLen = 4;
        }
        if (scLen > 0) {
            if (inCsd) {
                lastCsdEnd = i;
            }
            uint8_t b = data[i + scLen];
            bool isParamSet = false;
            if (isHevc) {
                uint8_t nalType = (b >> 1) & 0x3F;
                isParamSet = (nalType == 32 || nalType == 33 || nalType == 34); // VPS, SPS, PPS
            } else {
                uint8_t nalType = b & 0x1F;
                isParamSet = (nalType == 7 || nalType == 8); // SPS, PPS
            }
            if (!isParamSet) {
                if (inCsd) lastCsdEnd = i;
                break;
            }
            inCsd = true;
            i += scLen + 1;
        } else {
            i++;
        }
    }
    return lastCsdEnd;
}

// Convert C2GraphicView (NV12, NV21, or I420/YV12) into single-plane NV12 buffer for qcom-venus.
static bool copyViewToNv12(const C2GraphicView& view, uint8_t* dst, uint32_t dstStride,
                           uint32_t dstHeightAligned, uint32_t width, uint32_t height) {
    if (view.error() != C2_OK) return false;
    const C2PlanarLayout layout = view.layout();
    const uint8_t* const* data = view.data();
    if (!data || !data[0]) return false;

    uint32_t copyW = std::min(width, view.width());
    uint32_t copyH = std::min(height, view.height());

    const uint8_t* srcY = data[C2PlanarLayout::PLANE_Y];
    int32_t yRowInc = layout.planes[C2PlanarLayout::PLANE_Y].rowInc;
    int32_t yColInc = layout.planes[C2PlanarLayout::PLANE_Y].colInc;

    // Copy Y plane
    for (uint32_t r = 0; r < copyH; r++) {
        if (yColInc == 1) {
            memcpy(dst + r * dstStride, srcY + r * yRowInc, copyW);
        } else {
            uint8_t* d = dst + r * dstStride;
            const uint8_t* s = srcY + r * yRowInc;
            for (uint32_t c = 0; c < copyW; c++) d[c] = s[c * yColInc];
        }
    }

    uint8_t* dstUV = dst + dstStride * dstHeightAligned;
    const uint8_t* srcU = data[C2PlanarLayout::PLANE_U];
    const uint8_t* srcV = data[C2PlanarLayout::PLANE_V];
    int32_t uRowInc = layout.planes[C2PlanarLayout::PLANE_U].rowInc;
    int32_t uColInc = layout.planes[C2PlanarLayout::PLANE_U].colInc;
    int32_t vRowInc = layout.planes[C2PlanarLayout::PLANE_V].rowInc;
    int32_t vColInc = layout.planes[C2PlanarLayout::PLANE_V].colInc;

    uint32_t uvH = copyH / 2;
    uint32_t uvW = copyW / 2;

    if (srcU && srcV) {
        if (uColInc == 2 && vColInc == 2 && srcV == srcU + 1) {
            // Already NV12!
            for (uint32_t r = 0; r < uvH; r++) {
                memcpy(dstUV + r * dstStride, srcU + r * uRowInc, uvW * 2);
            }
        } else if (uColInc == 2 && vColInc == 2 && srcU == srcV + 1) {
            // NV21 -> swap V/U to NV12
            for (uint32_t r = 0; r < uvH; r++) {
                uint8_t* d = dstUV + r * dstStride;
                const uint8_t* su = srcU + r * uRowInc;
                const uint8_t* sv = srcV + r * vRowInc;
                for (uint32_t c = 0; c < uvW; c++) {
                    d[2 * c] = su[2 * c];
                    d[2 * c + 1] = sv[2 * c];
                }
            }
        } else {
            // Planar I420 / YV12 -> interleave into NV12
            for (uint32_t r = 0; r < uvH; r++) {
                uint8_t* d = dstUV + r * dstStride;
                const uint8_t* su = srcU + r * uRowInc;
                const uint8_t* sv = srcV + r * vRowInc;
                for (uint32_t c = 0; c < uvW; c++) {
                    d[2 * c] = su[c * uColInc];
                    d[2 * c + 1] = sv[c * vColInc];
                }
            }
        }
    } else {
        memset(dstUV, 0x80, dstStride * (dstHeightAligned / 2));
    }
    return true;
}

class VenusEncIntf : public C2InterfaceHelper {
public:
    VenusEncIntf(const std::shared_ptr<C2ReflectorHelper>& reflector,
                 const std::string& name, bool isHevc)
        : C2InterfaceHelper(reflector), mName(name), mIsHevc(isHevc) {
        setDerivedInstance(this);

        addParameter(
            DefineParam(mDomain, C2_PARAMKEY_COMPONENT_DOMAIN)
                .withConstValue(new C2ComponentDomainSetting(C2Component::DOMAIN_VIDEO))
                .build());

        addParameter(
            DefineParam(mKind, C2_PARAMKEY_COMPONENT_KIND)
                .withConstValue(new C2ComponentKindSetting(C2Component::KIND_ENCODER))
                .build());

        addParameter(
            DefineParam(mInputFormat, C2_PARAMKEY_INPUT_STREAM_BUFFER_TYPE)
                .withConstValue(new C2StreamBufferTypeSetting::input(0u, C2BufferData::GRAPHIC))
                .build());

        addParameter(
            DefineParam(mOutputFormat, C2_PARAMKEY_OUTPUT_STREAM_BUFFER_TYPE)
                .withConstValue(new C2StreamBufferTypeSetting::output(0u, C2BufferData::LINEAR))
                .build());

        addParameter(
            DefineParam(mInputMediaType, C2_PARAMKEY_INPUT_MEDIA_TYPE)
                .withConstValue(AllocSharedString<C2PortMediaTypeSetting::input>("video/raw"))
                .build());

        addParameter(
            DefineParam(mOutputMediaType, C2_PARAMKEY_OUTPUT_MEDIA_TYPE)
                .withConstValue(AllocSharedString<C2PortMediaTypeSetting::output>(
                    isHevc ? "video/hevc" : "video/avc"))
                .build());

        addParameter(
            DefineParam(mSize, C2_PARAMKEY_PICTURE_SIZE)
                .withDefault(new C2StreamPictureSizeInfo::input(0u, 1920, 1080))
                .withFields({
                    C2F(mSize, width).inRange(128, 4096, 2),
                    C2F(mSize, height).inRange(128, 4096, 2),
                })
                .withSetter(SizeSetter)
                .build());

        addParameter(
            DefineParam(mFrameRate, C2_PARAMKEY_FRAME_RATE)
                .withDefault(new C2StreamFrameRateInfo::output(0u, 30.f))
                .withFields({C2F(mFrameRate, value).inRange(1.f, 120.f)})
                .withSetter(SimpleSetter<C2StreamFrameRateInfo::output>::NoOp)
                .build());

        addParameter(
            DefineParam(mBitrate, C2_PARAMKEY_BITRATE)
                .withDefault(new C2StreamBitrateInfo::output(0u, 16000000))
                .withFields({C2F(mBitrate, value).inRange(64000, 120000000)})
                .withSetter(SimpleSetter<C2StreamBitrateInfo::output>::NoOp)
                .build());

        addParameter(
            DefineParam(mBitrateMode, C2_PARAMKEY_BITRATE_MODE)
                .withDefault(new C2StreamBitrateModeTuning::output(0u, C2Config::BITRATE_VARIABLE))
                .withFields({C2F(mBitrateMode, value).oneOf({
                    C2Config::BITRATE_CONST,
                    C2Config::BITRATE_VARIABLE,
                })})
                .withSetter(SimpleSetter<C2StreamBitrateModeTuning::output>::NoOp)
                .build());

        addParameter(
            DefineParam(mSyncFramePeriod, C2_PARAMKEY_SYNC_FRAME_INTERVAL)
                .withDefault(new C2StreamSyncFrameIntervalTuning::output(0u, 1000000))
                .withFields({C2F(mSyncFramePeriod, value).any()})
                .withSetter(SimpleSetter<C2StreamSyncFrameIntervalTuning::output>::NoOp)
                .build());

        addParameter(
            DefineParam(mRequestSync, C2_PARAMKEY_REQUEST_SYNC_FRAME)
                .withDefault(new C2StreamRequestSyncFrameTuning::output(0u, C2_FALSE))
                .withFields({C2F(mRequestSync, value).oneOf({C2_FALSE, C2_TRUE})})
                .withSetter(SimpleSetter<C2StreamRequestSyncFrameTuning::output>::NoOp)
                .build());

        if (isHevc) {
            addParameter(
                DefineParam(mProfileLevel, C2_PARAMKEY_PROFILE_LEVEL)
                    .withDefault(new C2StreamProfileLevelInfo::output(
                        0u, C2Config::PROFILE_HEVC_MAIN, C2Config::LEVEL_HEVC_MAIN_5_1))
                    .withFields({
                        C2F(mProfileLevel, profile).oneOf({
                            C2Config::PROFILE_HEVC_MAIN,
                            C2Config::PROFILE_HEVC_MAIN_STILL,
                        }),
                        C2F(mProfileLevel, level).oneOf({
                            C2Config::LEVEL_HEVC_MAIN_1,
                            C2Config::LEVEL_HEVC_MAIN_2,
                            C2Config::LEVEL_HEVC_MAIN_2_1,
                            C2Config::LEVEL_HEVC_MAIN_3,
                            C2Config::LEVEL_HEVC_MAIN_3_1,
                            C2Config::LEVEL_HEVC_MAIN_4,
                            C2Config::LEVEL_HEVC_MAIN_4_1,
                            C2Config::LEVEL_HEVC_MAIN_5,
                            C2Config::LEVEL_HEVC_MAIN_5_1,
                            C2Config::LEVEL_HEVC_MAIN_5_2,
                        }),
                    })
                    .withSetter(ProfileLevelSetter)
                    .build());
        } else {
            addParameter(
                DefineParam(mProfileLevel, C2_PARAMKEY_PROFILE_LEVEL)
                    .withDefault(new C2StreamProfileLevelInfo::output(
                        0u, C2Config::PROFILE_AVC_HIGH, C2Config::LEVEL_AVC_5_1))
                    .withFields({
                        C2F(mProfileLevel, profile).oneOf({
                            C2Config::PROFILE_AVC_BASELINE,
                            C2Config::PROFILE_AVC_CONSTRAINED_BASELINE,
                            C2Config::PROFILE_AVC_MAIN,
                            C2Config::PROFILE_AVC_HIGH,
                            C2Config::PROFILE_AVC_CONSTRAINED_HIGH,
                        }),
                        C2F(mProfileLevel, level).oneOf({
                            C2Config::LEVEL_AVC_1,   C2Config::LEVEL_AVC_1B,
                            C2Config::LEVEL_AVC_1_1, C2Config::LEVEL_AVC_1_2,
                            C2Config::LEVEL_AVC_1_3, C2Config::LEVEL_AVC_2,
                            C2Config::LEVEL_AVC_2_1, C2Config::LEVEL_AVC_2_2,
                            C2Config::LEVEL_AVC_3,   C2Config::LEVEL_AVC_3_1,
                            C2Config::LEVEL_AVC_3_2, C2Config::LEVEL_AVC_4,
                            C2Config::LEVEL_AVC_4_1, C2Config::LEVEL_AVC_4_2,
                            C2Config::LEVEL_AVC_5,   C2Config::LEVEL_AVC_5_1,
                            C2Config::LEVEL_AVC_5_2,
                        }),
                    })
                    .withSetter(ProfileLevelSetter)
                    .build());
        }

        addParameter(
            DefineParam(mUsage, C2_PARAMKEY_INPUT_STREAM_USAGE)
                .withConstValue(new C2StreamUsageTuning::input(0u, (uint64_t)C2MemoryUsage::CPU_READ))
                .build());

        addParameter(
            DefineParam(mPixelFormat, C2_PARAMKEY_PIXEL_FORMAT)
                .withDefault(new C2StreamPixelFormatInfo::input(0u, kHalPixelFormatYCbCr420_888))
                .withFields({C2F(mPixelFormat, value).oneOf({
                    kHalPixelFormatYCbCr420_888,
                    kHalPixelFormatImplDefined,
                    kHalPixelFormatYV12,
                })})
                .withSetter(SimpleSetter<C2StreamPixelFormatInfo::input>::NoOp)
                .build());

        C2Allocator::id_t inputAllocators[] = {C2PlatformAllocatorStore::GRALLOC};
        C2Allocator::id_t outputAllocators[] = {C2AllocatorStore::DEFAULT_LINEAR};
        C2BlockPool::local_id_t outputPoolIds[] = {C2BlockPool::BASIC_LINEAR};

        addParameter(
            DefineParam(mInputAllocators, C2_PARAMKEY_INPUT_ALLOCATORS)
                .withDefault(C2PortAllocatorsTuning::input::AllocShared(inputAllocators))
                .withFields({C2F(mInputAllocators, m.values[0]).any(),
                             C2F(mInputAllocators, m.values).inRange(0, 1)})
                .withSetter(SimpleSetter<C2PortAllocatorsTuning::input>::NoOp)
                .build());

        addParameter(
            DefineParam(mOutputAllocators, C2_PARAMKEY_OUTPUT_ALLOCATORS)
                .withDefault(C2PortAllocatorsTuning::output::AllocShared(outputAllocators))
                .withFields({C2F(mOutputAllocators, m.values[0]).any(),
                             C2F(mOutputAllocators, m.values).inRange(0, 1)})
                .withSetter(SimpleSetter<C2PortAllocatorsTuning::output>::NoOp)
                .build());

        addParameter(
            DefineParam(mOutputPoolIds, C2_PARAMKEY_OUTPUT_BLOCK_POOLS)
                .withDefault(C2PortBlockPoolsTuning::output::AllocShared(outputPoolIds))
                .withFields({C2F(mOutputPoolIds, m.values[0]).any(),
                             C2F(mOutputPoolIds, m.values).inRange(0, 1)})
                .withSetter(SimpleSetter<C2PortBlockPoolsTuning::output>::NoOp)
                .build());

        addParameter(
            DefineParam(mColorAspects, C2_PARAMKEY_COLOR_ASPECTS)
                .withDefault(new C2StreamColorAspectsInfo::input(
                    0u, C2Color::RANGE_LIMITED, C2Color::PRIMARIES_BT709,
                    C2Color::TRANSFER_170M, C2Color::MATRIX_BT709))
                .withFields({
                    C2F(mColorAspects, range).inRange(C2Color::RANGE_UNSPECIFIED, C2Color::RANGE_OTHER),
                    C2F(mColorAspects, primaries).inRange(C2Color::PRIMARIES_UNSPECIFIED, C2Color::PRIMARIES_OTHER),
                    C2F(mColorAspects, transfer).inRange(C2Color::TRANSFER_UNSPECIFIED, C2Color::TRANSFER_OTHER),
                    C2F(mColorAspects, matrix).inRange(C2Color::MATRIX_UNSPECIFIED, C2Color::MATRIX_OTHER),
                })
                .withSetter(ColorAspectsSetter)
                .build());

        addParameter(
            DefineParam(mCodedColorAspects, C2_PARAMKEY_VUI_COLOR_ASPECTS)
                .withDefault(new C2StreamColorAspectsInfo::output(
                    0u, C2Color::RANGE_LIMITED, C2Color::PRIMARIES_BT709,
                    C2Color::TRANSFER_170M, C2Color::MATRIX_BT709))
                .withFields({
                    C2F(mCodedColorAspects, range).inRange(C2Color::RANGE_UNSPECIFIED, C2Color::RANGE_OTHER),
                    C2F(mCodedColorAspects, primaries).inRange(C2Color::PRIMARIES_UNSPECIFIED, C2Color::PRIMARIES_OTHER),
                    C2F(mCodedColorAspects, transfer).inRange(C2Color::TRANSFER_UNSPECIFIED, C2Color::TRANSFER_OTHER),
                    C2F(mCodedColorAspects, matrix).inRange(C2Color::MATRIX_UNSPECIFIED, C2Color::MATRIX_OTHER),
                })
                .withSetter(CodedColorAspectsSetter, mColorAspects)
                .build());

        addParameter(
            DefineParam(mActualInputDelay, C2_PARAMKEY_INPUT_DELAY)
                .withConstValue(new C2PortActualDelayTuning::input(2u))
                .build());

        addParameter(
            DefineParam(mActualOutputDelay, C2_PARAMKEY_OUTPUT_DELAY)
                .withConstValue(new C2PortActualDelayTuning::output(0u))
                .build());

        addParameter(
            DefineParam(mAttrib, C2_PARAMKEY_COMPONENT_ATTRIBUTES)
                .withConstValue(new C2ComponentAttributesSetting(C2Component::ATTRIB_IS_TEMPORAL))
                .build());
    }

    static C2R SizeSetter(bool mayBlock, const C2P<C2StreamPictureSizeInfo::input>& oldMe,
                          C2P<C2StreamPictureSizeInfo::input>& me) {
        (void)mayBlock;
        (void)oldMe;
        if (!me.F(me.v.width).supportsAtAll(me.v.width)) me.set().width = 1920;
        if (!me.F(me.v.height).supportsAtAll(me.v.height)) me.set().height = 1080;
        return C2R::Ok();
    }

    static C2R ProfileLevelSetter(bool mayBlock, C2P<C2StreamProfileLevelInfo::output>& me) {
        (void)mayBlock;
        (void)me;
        return C2R::Ok();
    }

    static C2R ColorAspectsSetter(bool mayBlock, C2P<C2StreamColorAspectsInfo::input>& me) {
        (void)mayBlock;
        (void)me;
        return C2R::Ok();
    }

    static C2R CodedColorAspectsSetter(bool mayBlock, C2P<C2StreamColorAspectsInfo::output>& me,
                                       const C2P<C2StreamColorAspectsInfo::input>& coded) {
        (void)mayBlock;
        me.set().range = coded.v.range;
        me.set().primaries = coded.v.primaries;
        me.set().transfer = coded.v.transfer;
        me.set().matrix = coded.v.matrix;
        return C2R::Ok();
    }

    uint32_t getWidth() const { return mSize->width; }
    uint32_t getHeight() const { return mSize->height; }
    float getFrameRate() const { return mFrameRate->value; }
    uint32_t getBitrate() const { return mBitrate->value; }
    int64_t getSyncFramePeriodUs() const { return mSyncFramePeriod->value; }
    bool consumeRequestSync() {
        if (mRequestSync->value == C2_TRUE) {
            mRequestSync->value = C2_FALSE;
            return true;
        }
        return false;
    }
    C2BlockPool::local_id_t getOutputPoolId() const {
        return mOutputPoolIds->flexCount() > 0 ? mOutputPoolIds->m.values[0] : C2BlockPool::BASIC_LINEAR;
    }
    bool isHevc() const { return mIsHevc; }
    const std::string& name() const { return mName; }

private:
    std::string mName;
    bool mIsHevc;
    std::shared_ptr<C2ComponentDomainSetting> mDomain;
    std::shared_ptr<C2ComponentKindSetting> mKind;
    std::shared_ptr<C2StreamBufferTypeSetting::input> mInputFormat;
    std::shared_ptr<C2StreamBufferTypeSetting::output> mOutputFormat;
    std::shared_ptr<C2PortMediaTypeSetting::input> mInputMediaType;
    std::shared_ptr<C2PortMediaTypeSetting::output> mOutputMediaType;
    std::shared_ptr<C2StreamPictureSizeInfo::input> mSize;
    std::shared_ptr<C2StreamFrameRateInfo::output> mFrameRate;
    std::shared_ptr<C2StreamBitrateInfo::output> mBitrate;
    std::shared_ptr<C2StreamBitrateModeTuning::output> mBitrateMode;
    std::shared_ptr<C2StreamSyncFrameIntervalTuning::output> mSyncFramePeriod;
    std::shared_ptr<C2StreamRequestSyncFrameTuning::output> mRequestSync;
    std::shared_ptr<C2StreamProfileLevelInfo::output> mProfileLevel;
    std::shared_ptr<C2StreamUsageTuning::input> mUsage;
    std::shared_ptr<C2StreamPixelFormatInfo::input> mPixelFormat;
    std::shared_ptr<C2PortAllocatorsTuning::input> mInputAllocators;
    std::shared_ptr<C2PortAllocatorsTuning::output> mOutputAllocators;
    std::shared_ptr<C2PortBlockPoolsTuning::output> mOutputPoolIds;
    std::shared_ptr<C2StreamColorAspectsInfo::input> mColorAspects;
    std::shared_ptr<C2StreamColorAspectsInfo::output> mCodedColorAspects;
    std::shared_ptr<C2PortActualDelayTuning::input> mActualInputDelay;
    std::shared_ptr<C2PortActualDelayTuning::output> mActualOutputDelay;
    std::shared_ptr<C2ComponentAttributesSetting> mAttrib;
};

class VenusEncInterface : public C2ComponentInterface {
public:
    VenusEncInterface(const std::string& name, c2_node_id_t id,
                      const std::shared_ptr<VenusEncIntf>& impl)
        : mName(name), mId(id), mImpl(impl) {}

    C2String getName() const override { return mName; }
    c2_node_id_t getId() const override { return mId; }

    c2_status_t query_vb(const std::vector<C2Param*>& stackParams,
                         const std::vector<C2Param::Index>& heapParamIndices,
                         c2_blocking_t mayBlock,
                         std::vector<std::unique_ptr<C2Param>>* const heapParams) const override {
        return mImpl->query(stackParams, heapParamIndices, mayBlock, heapParams);
    }

    c2_status_t config_vb(const std::vector<C2Param*>& params,
                          c2_blocking_t mayBlock,
                          std::vector<std::unique_ptr<C2SettingResult>>* const failures) override {
        return mImpl->config(params, mayBlock, failures);
    }

    c2_status_t createTunnel_sm(c2_node_id_t) override { return C2_OMITTED; }
    c2_status_t releaseTunnel_sm(c2_node_id_t) override { return C2_OMITTED; }

    c2_status_t querySupportedParams_nb(
            std::vector<std::shared_ptr<C2ParamDescriptor>>* const params) const override {
        return mImpl->querySupportedParams(params);
    }

    c2_status_t querySupportedValues_vb(
            std::vector<C2FieldSupportedValuesQuery>& fields,
            c2_blocking_t mayBlock) const override {
        return mImpl->querySupportedValues(fields, mayBlock);
    }

private:
    std::string mName;
    c2_node_id_t mId;
    std::shared_ptr<VenusEncIntf> mImpl;
};

class VenusEncComponent : public C2Component,
                          public std::enable_shared_from_this<VenusEncComponent> {
public:
    VenusEncComponent(const std::string& name, c2_node_id_t id,
                      const std::shared_ptr<VenusEncIntf>& intf)
        : mName(name),
          mId(id),
          mIntfImpl(intf),
          mIntf(std::make_shared<VenusEncInterface>(name, id, intf)) {}

    ~VenusEncComponent() override { release(); }

    c2_status_t setListener_vb(const std::shared_ptr<Listener>& listener,
                               c2_blocking_t) override {
        std::lock_guard<std::mutex> lk(mMutex);
        mListener = listener;
        return C2_OK;
    }

    c2_status_t queue_nb(std::list<std::unique_ptr<C2Work>>* const items) override {
        if (!items) return C2_BAD_VALUE;
        {
            std::lock_guard<std::mutex> lk(mMutex);
            if (!mRunning) return C2_BAD_STATE;
            while (!items->empty()) {
                mWorkQueue.push_back(std::move(items->front()));
                items->pop_front();
            }
        }
        mCv.notify_one();
        return C2_OK;
    }

    c2_status_t announce_nb(const std::vector<C2WorkOutline>&) override { return C2_OMITTED; }

    c2_status_t flush_sm(flush_mode_t, std::list<std::unique_ptr<C2Work>>* const flushedWork) override {
        std::lock_guard<std::mutex> lk(mMutex);
        if (flushedWork) {
            while (!mWorkQueue.empty()) {
                flushedWork->push_back(std::move(mWorkQueue.front()));
                mWorkQueue.pop_front();
            }
        } else {
            mWorkQueue.clear();
        }
        return C2_OK;
    }

    c2_status_t drain_nb(drain_mode_t) override { return C2_OK; }

    c2_status_t start() override {
        std::lock_guard<std::mutex> lk(mMutex);
        if (mRunning) return C2_OK;
        mRunning = true;
        mStopThread = false;
        mThread = std::thread(&VenusEncComponent::workerLoop, this);
        return C2_OK;
    }

    c2_status_t stop() override {
        {
            std::lock_guard<std::mutex> lk(mMutex);
            mRunning = false;
            mStopThread = true;
        }
        mCv.notify_all();
        if (mThread.joinable()) mThread.join();
        closeVenus();
        return C2_OK;
    }

    c2_status_t reset() override { return stop(); }
    c2_status_t release() override { return stop(); }

    std::shared_ptr<C2ComponentInterface> intf() override { return mIntf; }

private:
    struct MmapBuf {
        void* ptr = nullptr;
        uint32_t len = 0;
    };

    bool initVenusLocked() {
        if (mFd >= 0) return true;

        std::string dev = findVenusEncoderDevice();
        mFd = open(dev.c_str(), O_RDWR);
        if (mFd < 0) {
            ALOGE("Failed to open %s: %s", dev.c_str(), strerror(errno));
            return false;
        }

        {
            auto lock = mIntfImpl->lock();
            mWidth = mIntfImpl->getWidth();
            mHeight = mIntfImpl->getHeight();
            mFps = std::max(1.0f, mIntfImpl->getFrameRate());
            mBitrate = mIntfImpl->getBitrate();
            mSyncPeriodUs = mIntfImpl->getSyncFramePeriodUs();
        }

        uint32_t capFourcc = mIntfImpl->isHevc() ? V4L2_PIX_FMT_HEVC : V4L2_PIX_FMT_H264;
        struct v4l2_format cfmt = {};
        cfmt.type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
        cfmt.fmt.pix_mp.width = mWidth;
        cfmt.fmt.pix_mp.height = mHeight;
        cfmt.fmt.pix_mp.pixelformat = capFourcc;
        cfmt.fmt.pix_mp.num_planes = 1;
        cfmt.fmt.pix_mp.plane_fmt[0].sizeimage = 4 * 1024 * 1024;
        if (ioctl(mFd, VIDIOC_S_FMT, &cfmt) < 0) {
            ALOGE("S_FMT CAPTURE failed (%ux%u): %s", mWidth, mHeight, strerror(errno));
            closeVenus();
            return false;
        }

        struct v4l2_format ofmt = {};
        ofmt.type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
        ofmt.fmt.pix_mp.width = mWidth;
        ofmt.fmt.pix_mp.height = mHeight;
        ofmt.fmt.pix_mp.pixelformat = V4L2_PIX_FMT_NV12;
        ofmt.fmt.pix_mp.num_planes = 1;
        if (ioctl(mFd, VIDIOC_S_FMT, &ofmt) < 0) {
            ALOGE("S_FMT OUTPUT failed: %s", strerror(errno));
            closeVenus();
            return false;
        }
        mStride = ofmt.fmt.pix_mp.plane_fmt[0].bytesperline;
        mHeightAligned = ofmt.fmt.pix_mp.height;
        mOutSizeImage = ofmt.fmt.pix_mp.plane_fmt[0].sizeimage;

        struct v4l2_streamparm sp = {};
        sp.type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
        sp.parm.output.timeperframe.numerator = 1;
        sp.parm.output.timeperframe.denominator = (uint32_t)(mFps + 0.5f);
        ioctl(mFd, VIDIOC_S_PARM, &sp);

        struct v4l2_control ctrl = {};
        ctrl.id = V4L2_CID_MPEG_VIDEO_BITRATE;
        ctrl.value = (int32_t)mBitrate;
        ioctl(mFd, VIDIOC_S_CTRL, &ctrl);

        ctrl.id = V4L2_CID_MPEG_VIDEO_HEADER_MODE;
        ctrl.value = V4L2_MPEG_VIDEO_HEADER_MODE_JOINED_WITH_1ST_FRAME;
        ioctl(mFd, VIDIOC_S_CTRL, &ctrl);

        int gop = (mSyncPeriodUs > 0) ? (int)((mSyncPeriodUs * mFps) / 1000000.0 + 0.5) : (int)mFps;
        if (gop < 1) gop = 1;
        ctrl.id = V4L2_CID_MPEG_VIDEO_GOP_SIZE;
        ctrl.value = gop;
        ioctl(mFd, VIDIOC_S_CTRL, &ctrl);

        // Request 4 OUTPUT & 4 CAPTURE MMAP buffers
        struct v4l2_requestbuffers req = {};
        req.count = 4;
        req.type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
        req.memory = V4L2_MEMORY_MMAP;
        if (ioctl(mFd, VIDIOC_REQBUFS, &req) < 0 || req.count == 0) {
            ALOGE("REQBUFS OUT failed: %s", strerror(errno));
            closeVenus();
            return false;
        }
        mOutBufs.resize(req.count);
        for (uint32_t i = 0; i < req.count; i++) {
            struct v4l2_plane pl[1] = {};
            struct v4l2_buffer b = {};
            b.type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
            b.memory = V4L2_MEMORY_MMAP;
            b.index = i;
            b.length = 1;
            b.m.planes = pl;
            if (ioctl(mFd, VIDIOC_QUERYBUF, &b) < 0) { closeVenus(); return false; }
            mOutBufs[i].len = pl[0].length;
            mOutBufs[i].ptr = mmap(nullptr, pl[0].length, PROT_READ | PROT_WRITE, MAP_SHARED,
                                   mFd, pl[0].m.mem_offset);
            if (mOutBufs[i].ptr == MAP_FAILED) { mOutBufs[i].ptr = nullptr; closeVenus(); return false; }
        }

        req = {};
        req.count = 4;
        req.type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
        req.memory = V4L2_MEMORY_MMAP;
        if (ioctl(mFd, VIDIOC_REQBUFS, &req) < 0 || req.count == 0) {
            ALOGE("REQBUFS CAP failed: %s", strerror(errno));
            closeVenus();
            return false;
        }
        mCapBufs.resize(req.count);
        for (uint32_t i = 0; i < req.count; i++) {
            struct v4l2_plane pl[1] = {};
            struct v4l2_buffer b = {};
            b.type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
            b.memory = V4L2_MEMORY_MMAP;
            b.index = i;
            b.length = 1;
            b.m.planes = pl;
            if (ioctl(mFd, VIDIOC_QUERYBUF, &b) < 0) { closeVenus(); return false; }
            mCapBufs[i].len = pl[0].length;
            mCapBufs[i].ptr = mmap(nullptr, pl[0].length, PROT_READ | PROT_WRITE, MAP_SHARED,
                                   mFd, pl[0].m.mem_offset);
            if (mCapBufs[i].ptr == MAP_FAILED) { mCapBufs[i].ptr = nullptr; closeVenus(); return false; }
            if (ioctl(mFd, VIDIOC_QBUF, &b) < 0) { closeVenus(); return false; }
        }

        uint32_t tOut = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
        uint32_t tCap = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
        if (ioctl(mFd, VIDIOC_STREAMON, &tOut) < 0 || ioctl(mFd, VIDIOC_STREAMON, &tCap) < 0) {
            ALOGE("STREAMON failed: %s", strerror(errno));
            closeVenus();
            return false;
        }

        mNextOutIdx = 0;
        mInFlightOut = 0;
        mSentCsd = false;
        ALOGI("Started qcom-venus %s encoder: %ux%u (aligned %ux%u) @ %.1ffps, %u bps",
              mIntfImpl->isHevc() ? "HEVC" : "H264", mWidth, mHeight, mStride, mHeightAligned,
              mFps, mBitrate);
        return true;
    }

    void closeVenus() {
        if (mFd >= 0) {
            uint32_t tOut = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
            uint32_t tCap = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
            ioctl(mFd, VIDIOC_STREAMOFF, &tOut);
            ioctl(mFd, VIDIOC_STREAMOFF, &tCap);
        }
        for (auto& b : mOutBufs) {
            if (b.ptr) munmap(b.ptr, b.len);
        }
        for (auto& b : mCapBufs) {
            if (b.ptr) munmap(b.ptr, b.len);
        }
        mOutBufs.clear();
        mCapBufs.clear();
        if (mFd >= 0) {
            close(mFd);
            mFd = -1;
        }
        mBlockPool.reset();
    }

    void processWork(std::unique_ptr<C2Work> work) {
        if (!work || work->worklets.empty()) return;

        // Apply any per-frame config updates
        if (!work->input.configUpdate.empty()) {
            std::vector<C2Param*> params;
            for (auto& p : work->input.configUpdate) params.push_back(p.get());
            std::vector<std::unique_ptr<C2SettingResult>> failures;
            mIntf->config_vb(params, C2_MAY_BLOCK, &failures);
        }

        bool eos = (work->input.flags & C2FrameData::FLAG_END_OF_STREAM) != 0;
        auto& worklet = work->worklets.front();
        worklet->output.ordinal = work->input.ordinal;
        worklet->output.flags = eos ? C2FrameData::FLAG_END_OF_STREAM : (C2FrameData::flags_t)0;

        if (work->input.buffers.empty()) {
            work->workletsProcessed = 1u;
            work->result = C2_OK;
            deliverWork(std::move(work));
            return;
        }

        if (!initVenusLocked()) {
            work->workletsProcessed = 1u;
            work->result = C2_CORRUPTED;
            deliverWork(std::move(work));
            return;
        }

        // Dynamic bitrate or forced keyframe
        {
            auto lock = mIntfImpl->lock();
            if (mIntfImpl->consumeRequestSync()) {
                struct v4l2_control ctrl = {};
                ctrl.id = V4L2_CID_MPEG_VIDEO_FORCE_KEY_FRAME;
                ctrl.value = 1;
                ioctl(mFd, VIDIOC_S_CTRL, &ctrl);
            }
            uint32_t newBr = mIntfImpl->getBitrate();
            if (newBr != mBitrate) {
                mBitrate = newBr;
                struct v4l2_control ctrl = {};
                ctrl.id = V4L2_CID_MPEG_VIDEO_BITRATE;
                ctrl.value = (int32_t)mBitrate;
                ioctl(mFd, VIDIOC_S_CTRL, &ctrl);
            }
        }

        if (!mBlockPool) {
            // Always use BASIC_LINEAR (0) to bypass Android 17<->11 BufferPool2 FMQ mismatch
            c2_status_t err = GetCodec2BlockPool(C2BlockPool::BASIC_LINEAR, shared_from_this(), &mBlockPool);
            if (err != C2_OK || !mBlockPool) {
                ALOGE("GetCodec2BlockPool(BASIC_LINEAR) failed: %d", err);
                work->workletsProcessed = 1u;
                work->result = C2_NO_MEMORY;
                deliverWork(std::move(work));
                return;
            }
        }

        // Get an available V4L2 OUTPUT buffer
        uint32_t outIdx = 0;
        if (mInFlightOut < mOutBufs.size()) {
            outIdx = mNextOutIdx++;
        } else {
            struct v4l2_plane pl[1] = {};
            struct v4l2_buffer b = {};
            b.type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
            b.memory = V4L2_MEMORY_MMAP;
            b.length = 1;
            b.m.planes = pl;
            if (ioctl(mFd, VIDIOC_DQBUF, &b) < 0) {
                ALOGE("DQBUF OUT failed: %s", strerror(errno));
                work->workletsProcessed = 1u;
                work->result = C2_CORRUPTED;
                deliverWork(std::move(work));
                return;
            }
            outIdx = b.index;
            mInFlightOut--;
        }

        // Map C2GraphicBlock and copy into V4L2 NV12 MMAP buffer
        auto& inBuf = work->input.buffers.front();
        const auto& gblocks = inBuf->data().graphicBlocks();
        if (gblocks.empty()) {
            work->workletsProcessed = 1u;
            work->result = C2_BAD_VALUE;
            deliverWork(std::move(work));
            return;
        }
        C2GraphicView view = gblocks.front().map().get();
        if (!copyViewToNv12(view, (uint8_t*)mOutBufs[outIdx].ptr, mStride, mHeightAligned,
                            mWidth, mHeight)) {
            ALOGE("copyViewToNv12 failed");
            work->workletsProcessed = 1u;
            work->result = C2_CORRUPTED;
            deliverWork(std::move(work));
            return;
        }

        // Release input buffer early so camera pipeline doesn't stall
        work->input.buffers.clear();

        // Queue OUTPUT buffer to qcom-venus
        uint64_t tsUs = work->input.ordinal.timestamp.peekull();
        struct v4l2_plane opl[1] = {};
        opl[0].bytesused = mOutSizeImage;
        struct v4l2_buffer ob = {};
        ob.type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
        ob.memory = V4L2_MEMORY_MMAP;
        ob.index = outIdx;
        ob.length = 1;
        ob.m.planes = opl;
        ob.timestamp.tv_sec = (time_t)(tsUs / 1000000ULL);
        ob.timestamp.tv_usec = (suseconds_t)(tsUs % 1000000ULL);
        if (ioctl(mFd, VIDIOC_QBUF, &ob) < 0) {
            ALOGE("QBUF OUT failed: %s", strerror(errno));
            work->workletsProcessed = 1u;
            work->result = C2_CORRUPTED;
            deliverWork(std::move(work));
            return;
        }
        mInFlightOut++;

        // Dequeue encoded CAPTURE buffer
        struct v4l2_plane cpl[1] = {};
        struct v4l2_buffer cb = {};
        cb.type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
        cb.memory = V4L2_MEMORY_MMAP;
        cb.length = 1;
        cb.m.planes = cpl;
        if (ioctl(mFd, VIDIOC_DQBUF, &cb) < 0) {
            ALOGE("DQBUF CAP failed: %s", strerror(errno));
            work->workletsProcessed = 1u;
            work->result = C2_CORRUPTED;
            deliverWork(std::move(work));
            return;
        }

        uint32_t encodedBytes = cpl[0].bytesused;
        bool isKey = (cb.flags & V4L2_BUF_FLAG_KEYFRAME) != 0;
        const uint8_t* encPtr = (const uint8_t*)mCapBufs[cb.index].ptr;

        if (!mSentCsd && encodedBytes > 4) {
            size_t csdLen = findCsdLength(encPtr, encodedBytes, mIntfImpl->isHevc());
            if (csdLen > 0) {
                std::unique_ptr<C2StreamInitDataInfo::output> csd =
                    C2StreamInitDataInfo::output::AllocUnique(csdLen, 0u);
                if (csd) {
                    memcpy(csd->m.value, encPtr, csdLen);
                    worklet->output.configUpdate.push_back(std::move(csd));
                    mSentCsd = true;
                    ALOGI("Attached CSD (%zu bytes) for %s", csdLen, mName.c_str());
                }
            }
        }

        if (encodedBytes > 0) {
            std::shared_ptr<C2LinearBlock> block;
            C2MemoryUsage usage = {C2MemoryUsage::CPU_READ, C2MemoryUsage::CPU_WRITE};
            c2_status_t err = mBlockPool->fetchLinearBlock(encodedBytes, usage, &block);
            if (err == C2_OK && block) {
                C2WriteView wView = block->map().get();
                if (wView.error() == C2_OK) {
                    memcpy(wView.data(), encPtr, encodedBytes);
                    std::shared_ptr<C2Buffer> outBuf =
                        C2Buffer::CreateLinearBuffer(block->share(0, encodedBytes, C2Fence()));
                    if (isKey) {
                        outBuf->setInfo(std::make_shared<C2StreamPictureTypeMaskInfo::output>(
                            0u, C2Config::SYNC_FRAME));
                    }
                    worklet->output.buffers.push_back(std::move(outBuf));
                }
            } else {
                ALOGE("fetchLinearBlock(%u) failed: %d", encodedBytes, err);
            }
        }

        // Requeue CAPTURE buffer
        ioctl(mFd, VIDIOC_QBUF, &cb);

        work->workletsProcessed = 1u;
        work->result = C2_OK;
        deliverWork(std::move(work));
    }

    void deliverWork(std::unique_ptr<C2Work> work) {
        std::shared_ptr<Listener> listener;
        {
            std::lock_guard<std::mutex> lk(mMutex);
            listener = mListener;
        }
        if (listener) {
            std::list<std::unique_ptr<C2Work>> done;
            done.push_back(std::move(work));
            listener->onWorkDone_nb(shared_from_this(), std::move(done));
        }
    }

    void workerLoop() {
        while (true) {
            std::unique_ptr<C2Work> work;
            {
                std::unique_lock<std::mutex> lk(mMutex);
                mCv.wait(lk, [this] { return mStopThread || !mWorkQueue.empty(); });
                if (mStopThread && mWorkQueue.empty()) break;
                work = std::move(mWorkQueue.front());
                mWorkQueue.pop_front();
            }
            processWork(std::move(work));
        }
    }

    std::string mName;
    c2_node_id_t mId;
    std::shared_ptr<VenusEncIntf> mIntfImpl;
    std::shared_ptr<VenusEncInterface> mIntf;

    std::mutex mMutex;
    std::condition_variable mCv;
    std::shared_ptr<Listener> mListener;
    std::deque<std::unique_ptr<C2Work>> mWorkQueue;
    bool mRunning = false;
    bool mStopThread = false;
    std::thread mThread;

    int mFd = -1;
    uint32_t mWidth = 1920, mHeight = 1080;
    uint32_t mStride = 1920, mHeightAligned = 1088, mOutSizeImage = 0;
    float mFps = 30.0f;
    uint32_t mBitrate = 16000000;
    int64_t mSyncPeriodUs = 1000000;
    std::vector<MmapBuf> mOutBufs;
    std::vector<MmapBuf> mCapBufs;
    uint32_t mNextOutIdx = 0;
    uint32_t mInFlightOut = 0;
    bool mSentCsd = false;
    std::shared_ptr<C2BlockPool> mBlockPool;
};

class VenusC2Store : public C2ComponentStore {
public:
    VenusC2Store() : mReflector(std::make_shared<C2ReflectorHelper>()) {
        addTrait("c2.v4l2.avc.encoder", "video/avc", "OMX.qcom.video.encoder.avc");
        addTrait("c2.v4l2.hevc.encoder", "video/hevc", "OMX.qcom.video.encoder.hevc");
    }

    C2String getName() const override { return "default"; }

    c2_status_t createComponent(C2String name,
                                std::shared_ptr<C2Component>* const component) override {
        bool isHevc = (name == "c2.v4l2.hevc.encoder" || name == "OMX.qcom.video.encoder.hevc");
        bool isAvc = (name == "c2.v4l2.avc.encoder" || name == "OMX.qcom.video.encoder.avc");
        if (!isAvc && !isHevc) return C2_NOT_FOUND;

        std::string canonical = isHevc ? "c2.v4l2.hevc.encoder" : "c2.v4l2.avc.encoder";
        c2_node_id_t id = mNextId.fetch_add(1);
        auto intf = std::make_shared<VenusEncIntf>(mReflector, canonical, isHevc);
        *component = std::make_shared<VenusEncComponent>(canonical, id, intf);
        return C2_OK;
    }

    c2_status_t createInterface(C2String name,
                                std::shared_ptr<C2ComponentInterface>* const interface) override {
        bool isHevc = (name == "c2.v4l2.hevc.encoder" || name == "OMX.qcom.video.encoder.hevc");
        bool isAvc = (name == "c2.v4l2.avc.encoder" || name == "OMX.qcom.video.encoder.avc");
        if (!isAvc && !isHevc) return C2_NOT_FOUND;

        std::string canonical = isHevc ? "c2.v4l2.hevc.encoder" : "c2.v4l2.avc.encoder";
        auto intf = std::make_shared<VenusEncIntf>(mReflector, canonical, isHevc);
        *interface = std::make_shared<VenusEncInterface>(canonical, 0, intf);
        return C2_OK;
    }

    std::vector<std::shared_ptr<const C2Component::Traits>> listComponents() override {
        return mTraits;
    }

    c2_status_t copyBuffer(std::shared_ptr<C2GraphicBuffer>,
                           std::shared_ptr<C2GraphicBuffer>) override {
        return C2_OMITTED;
    }

    c2_status_t query_sm(const std::vector<C2Param*>& stackParams,
                         const std::vector<C2Param::Index>& heapParamIndices,
                         std::vector<std::unique_ptr<C2Param>>* const heapParams) const override {
        if (heapParams) heapParams->clear();
        bool anyHandled = false;
        bool anyFailed = !heapParamIndices.empty();
        for (C2Param* p : stackParams) {
            if (!p) continue;
            if (p->type() == C2StoreIonUsageInfo::PARAM_TYPE) {
                auto* ion = static_cast<C2StoreIonUsageInfo*>(p);
                ion->heapMask = 1u;
                ion->allocFlags = 0u;
                ion->minAlignment = 0u;
                anyHandled = true;
            } else {
                p->invalidate();
                anyFailed = true;
            }
        }
        if (anyFailed) return anyHandled ? C2_BAD_INDEX : C2_BAD_INDEX;
        return C2_OK;
    }

    c2_status_t config_sm(const std::vector<C2Param*>& params,
                          std::vector<std::unique_ptr<C2SettingResult>>* const failures) override {
        if (failures) failures->clear();
        for (C2Param* p : params) {
            if (!p) continue;
            if (p->type() == C2StoreIonUsageInfo::PARAM_TYPE) {
                auto* ion = static_cast<C2StoreIonUsageInfo*>(p);
                ion->heapMask = 1u;
                ion->allocFlags = 0u;
                ion->minAlignment = 0u;
            } else {
                return C2_BAD_INDEX;
            }
        }
        return C2_OK;
    }

    std::shared_ptr<C2ParamReflector> getParamReflector() const override {
        return mReflector;
    }

    c2_status_t querySupportedParams_nb(
            std::vector<std::shared_ptr<C2ParamDescriptor>>* const) const override {
        return C2_OK;
    }

    c2_status_t querySupportedValues_sm(
            std::vector<C2FieldSupportedValuesQuery>&) const override {
        return C2_OK;
    }

private:
    void addTrait(const std::string& name, const std::string& mediaType,
                  const std::string& alias) {
        auto t = std::make_shared<C2Component::Traits>();
        t->name = name;
        t->domain = C2Component::DOMAIN_VIDEO;
        t->kind = C2Component::KIND_ENCODER;
        t->rank = 1; // Higher priority than c2.android.*.encoder (rank 0x200)
        t->mediaType = mediaType;
        t->aliases.push_back(alias);
        mTraits.push_back(t);
    }

    std::shared_ptr<C2ReflectorHelper> mReflector;
    std::vector<std::shared_ptr<const C2Component::Traits>> mTraits;
    std::atomic<c2_node_id_t> mNextId{1};
};

} // namespace

extern "C" {
void _ZN7android8hardware22configureRpcThreadpoolEmb(size_t maxThreads, bool callerWillJoin);
void _ZN7android8hardware17joinRpcThreadpoolEv(void);
void _ZN7android8hardware5media2c24V1_05utils14ComponentStoreC1ERKNSt3__110shared_ptrI16C2ComponentStoreEE(
    void* self, const std::shared_ptr<C2ComponentStore>& store);
int32_t _ZN7android8hardware5media2c24V1_015IComponentStore17registerAsServiceERKNSt3__112basic_stringIcNS5_11char_traitsIcEENS5_9allocatorIcEEEE(
    void* self, const std::string& serviceName);
// Android 11 vendor libc++.so predates LLVM 17's __libcpp_verbose_abort
void _ZNSt3__122__libcpp_verbose_abortEPKcz(const char* fmt, ...) {
    (void)fmt;
    abort();
}

// Interpose libion.so for Android 11 libcodec2_vndk.so on ACK 6.18 (/dev/dma_heap/system)
struct umi_dma_heap_alloc_data {
    uint64_t len;
    uint32_t fd;
    uint32_t fd_flags;
    uint64_t heap_flags;
};
#define UMI_DMA_HEAP_IOCTL_ALLOC _IOWR('H', 0x0, struct umi_dma_heap_alloc_data)

__attribute__((visibility("default")))
int ion_open(void) {
    int fd = open("/dev/dma_heap/system", O_RDONLY | O_CLOEXEC);
    if (fd < 0) ALOGE("ion_open(/dev/dma_heap/system) failed: %s", strerror(errno));
    else ALOGI("ion_open(/dev/dma_heap/system) -> fd=%d", fd);
    return fd;
}
__attribute__((visibility("default")))
int ion_close(int fd) {
    return close(fd);
}
__attribute__((visibility("default")))
int ion_is_legacy(int fd) {
    (void)fd;
    return 1; // Legacy ION path skips heap_query and calls ion_alloc/ion_share/ion_free directly
}
__attribute__((visibility("default")))
int ion_alloc(int fd, size_t len, size_t align, unsigned int heap_mask,
              unsigned int flags, int* handle) {
    (void)align; (void)heap_mask; (void)flags;
    if (!handle) return -EINVAL;
    struct umi_dma_heap_alloc_data data = {};
    data.len = (len + 4095ULL) & ~4095ULL;
    data.fd_flags = O_RDWR | O_CLOEXEC;
    if (ioctl(fd, UMI_DMA_HEAP_IOCTL_ALLOC, &data) < 0) {
        int e = errno;
        ALOGE("ion_alloc(len=%zu) DMA_HEAP_IOCTL_ALLOC failed: %s", len, strerror(e));
        return -e;
    }
    *handle = (int)data.fd;
    return 0;
}
__attribute__((visibility("default")))
int ion_share(int fd, int handle, int* share_fd) {
    (void)fd;
    if (!share_fd) return -EINVAL;
    *share_fd = dup(handle);
    return (*share_fd >= 0) ? 0 : -errno;
}
__attribute__((visibility("default")))
int ion_free(int fd, int handle) {
    (void)fd;
    if (handle >= 0) close(handle);
    return 0;
}
__attribute__((visibility("default")))
int ion_import(int fd, int share_fd, int* handle) {
    (void)fd;
    if (!handle) return -EINVAL;
    *handle = dup(share_fd);
    return (*handle >= 0) ? 0 : -errno;
}
__attribute__((visibility("default")))
int ion_map(int fd, int handle, size_t length, int prot, int flags, off_t offset,
            unsigned char** ptr, int* map_fd) {
    (void)fd;
    if (!ptr || !map_fd) return -EINVAL;
    *map_fd = dup(handle);
    if (*map_fd < 0) return -errno;
    void* p = mmap(nullptr, length, prot, flags, *map_fd, offset);
    if (p == MAP_FAILED) {
        int e = errno;
        close(*map_fd);
        *map_fd = -1;
        return -e;
    }
    *ptr = (unsigned char*)p;
    return 0;
}
__attribute__((visibility("default")))
int ion_alloc_fd(int fd, size_t len, size_t align, unsigned int heap_mask,
                 unsigned int flags, int* handle_fd) {
    (void)align; (void)heap_mask; (void)flags;
    if (!handle_fd) return -EINVAL;
    struct umi_dma_heap_alloc_data data = {};
    data.len = (len + 4095ULL) & ~4095ULL;
    data.fd_flags = O_RDWR | O_CLOEXEC;
    if (ioctl(fd, UMI_DMA_HEAP_IOCTL_ALLOC, &data) < 0) {
        int e = errno;
        ALOGE("ion_alloc_fd(len=%zu) DMA_HEAP_IOCTL_ALLOC failed: %s", len, strerror(e));
        return -e;
    }
    *handle_fd = (int)data.fd;
    return 0;
}
}

int main() {
    ALOGI("Starting UmiVenusC2 HIDL 1.0 Hardware Encoder HAL...");
    _ZN7android8hardware22configureRpcThreadpoolEmb(8, true);

    static std::shared_ptr<C2ComponentStore> store = std::make_shared<VenusC2Store>();
    android::SetPreferredCodec2ComponentStore(store);
    // Allocate ample storage for utils::ComponentStore (actual size ~300 bytes)
    void* svcMem = calloc(1, 4096);
    if (!svcMem) {
        ALOGE("OOM allocating ComponentStore");
        return 1;
    }
    _ZN7android8hardware5media2c24V1_05utils14ComponentStoreC1ERKNSt3__110shared_ptrI16C2ComponentStoreEE(
        svcMem, store);

    std::string instance("default");
    int32_t status =
        _ZN7android8hardware5media2c24V1_015IComponentStore17registerAsServiceERKNSt3__112basic_stringIcNS5_11char_traitsIcEENS5_9allocatorIcEEEE(
            svcMem, instance);
    if (status != 0) {
        ALOGE("Failed to register android.hardware.media.c2@1.0::IComponentStore/default (err=%d)",
              status);
        return 1;
    }
    ALOGI("Registered android.hardware.media.c2@1.0::IComponentStore/default (qcom-venus)");
    _ZN7android8hardware17joinRpcThreadpoolEv();
    return 0;
}
