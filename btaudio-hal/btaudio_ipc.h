// SPDX-License-Identifier: Apache-2.0
#pragma once
#include <cstdint>

constexpr const char *kBtAudioSockPath = "/data/vendor/display/hwc3/btaudio.sock";

// Shared memory FMQ layout matching android::hardware::common::fmq::MQDescriptor
constexpr uint32_t kFmqReadPtrOffset = 0;
constexpr uint32_t kFmqWritePtrOffset = 8;
constexpr uint32_t kFmqDataOffset = 16;
constexpr uint32_t kFmqDataSize = 65536; // 64 KiB PCM ring buffer (~341ms @ 48kHz 16-bit stereo)
constexpr uint32_t kFmqEventFlagOffset = kFmqDataOffset + kFmqDataSize; // 65552
constexpr uint32_t kFmqTotalShmSize = 69632; // 17 * 4096 (page-aligned)

enum BtAudioIpcCmd : uint32_t {
    BTAUDIO_CMD_GET_SESSION = 1,
    BTAUDIO_CMD_START_STREAM = 2,
    BTAUDIO_CMD_SUSPEND_STREAM = 3,
    BTAUDIO_CMD_STOP_STREAM = 4,
};

struct BtAudioIpcReq {
    uint32_t cmd;
    uint32_t arg;
};

struct BtAudioIpcResp {
    int32_t status;        // 0 = OK, <0 = error / no session
    uint32_t active;       // 1 if A2DP session active
    uint32_t sampleRate;   // e.g. 44100 or 48000
    uint32_t bitsPerSample;// e.g. 16 or 24
    uint32_t channelCount; // 1 = mono, 2 = stereo
    uint32_t dataIntervalUs;
    uint32_t dataOffset;
    uint32_t dataSize;
    uint32_t readPtrOffset;
    uint32_t writePtrOffset;
    uint32_t efOffset;
    uint32_t shmSize;
};
