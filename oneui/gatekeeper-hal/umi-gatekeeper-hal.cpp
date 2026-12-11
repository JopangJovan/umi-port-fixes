// SPDX-License-Identifier: Apache-2.0
/*
 * umi-gatekeeper-hal — Standalone Android AIDL IGatekeeper V1 HAL for umi on OneUI 9.
 *
 * Replaces Xiaomi's legacy QTI gatekeeper@1.0-service-qti (which fails with
 * status -38 / -1 on OneUI 9 credential changes and corrupts the existing
 * lockscreen handle). Implements persistent HMAC-SHA256 password handles and
 * 69-byte HardwareAuthTokens with zero TZ single-slot corruption.
 */

#include <aidl/android/hardware/gatekeeper/BnGatekeeper.h>
#include <aidl/android/hardware/gatekeeper/GatekeeperEnrollResponse.h>
#include <aidl/android/hardware/gatekeeper/GatekeeperVerifyResponse.h>
#include <aidl/android/hardware/security/keymint/HardwareAuthToken.h>
#include <aidl/android/hardware/security/keymint/HardwareAuthenticatorType.h>
#include <android/binder_manager.h>
#include <android/binder_process.h>
#include <android/log.h>

#include <arpa/inet.h>
#include <dlfcn.h>
#include <endian.h>
#include <fcntl.h>
#include <sys/stat.h>
#include <time.h>
#include <unistd.h>

#include <cstdint>
#include <cstring>
#include <memory>
#include <mutex>
#include <vector>

#define LOG_TAG "umi-gatekeeper-hal"

namespace {

// Minimal self-contained SHA-256 + HMAC-SHA256 (FIPS 180-4 / RFC 2104)
struct Sha256Ctx {
    uint32_t state[8];
    uint64_t bitlen;
    uint8_t data[64];
    size_t datalen;
};

static const uint32_t kSha256K[64] = {
    0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,
    0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,
    0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,
    0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,
    0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,
    0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,
    0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,
    0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2
};

inline uint32_t rotr(uint32_t x, uint32_t n) { return (x >> n) | (x << (32 - n)); }

void sha256Transform(Sha256Ctx *ctx, const uint8_t data[64]) {
    uint32_t m[64];
    for (int i = 0; i < 16; ++i) {
        m[i] = (uint32_t(data[i*4]) << 24) | (uint32_t(data[i*4+1]) << 16) |
               (uint32_t(data[i*4+2]) << 8) | uint32_t(data[i*4+3]);
    }
    for (int i = 16; i < 64; ++i) {
        uint32_t s0 = rotr(m[i-15], 7) ^ rotr(m[i-15], 18) ^ (m[i-15] >> 3);
        uint32_t s1 = rotr(m[i-2], 17) ^ rotr(m[i-2], 19) ^ (m[i-2] >> 10);
        m[i] = m[i-16] + s0 + m[i-7] + s1;
    }
    uint32_t a=ctx->state[0], b=ctx->state[1], c=ctx->state[2], d=ctx->state[3];
    uint32_t e=ctx->state[4], f=ctx->state[5], g=ctx->state[6], h=ctx->state[7];
    for (int i = 0; i < 64; ++i) {
        uint32_t S1 = rotr(e, 6) ^ rotr(e, 11) ^ rotr(e, 25);
        uint32_t ch = (e & f) ^ ((~e) & g);
        uint32_t t1 = h + S1 + ch + kSha256K[i] + m[i];
        uint32_t S0 = rotr(a, 2) ^ rotr(a, 13) ^ rotr(a, 22);
        uint32_t maj = (a & b) ^ (a & c) ^ (b & c);
        uint32_t t2 = S0 + maj;
        h = g; g = f; f = e; e = d + t1;
        d = c; c = b; b = a; a = t1 + t2;
    }
    ctx->state[0]+=a; ctx->state[1]+=b; ctx->state[2]+=c; ctx->state[3]+=d;
    ctx->state[4]+=e; ctx->state[5]+=f; ctx->state[6]+=g; ctx->state[7]+=h;
}

void sha256Init(Sha256Ctx *ctx) {
    ctx->datalen = 0;
    ctx->bitlen = 0;
    ctx->state[0]=0x6a09e667; ctx->state[1]=0xbb67ae85; ctx->state[2]=0x3c6ef372; ctx->state[3]=0xa54ff53a;
    ctx->state[4]=0x510e527f; ctx->state[5]=0x9b05688c; ctx->state[6]=0x1f83d9ab; ctx->state[7]=0x5be0cd19;
}

void sha256Update(Sha256Ctx *ctx, const uint8_t *data, size_t len) {
    for (size_t i = 0; i < len; ++i) {
        ctx->data[ctx->datalen++] = data[i];
        if (ctx->datalen == 64) {
            sha256Transform(ctx, ctx->data);
            ctx->bitlen += 512;
            ctx->datalen = 0;
        }
    }
}

void sha256Final(Sha256Ctx *ctx, uint8_t hash[32]) {
    size_t i = ctx->datalen;
    if (ctx->datalen < 56) {
        ctx->data[i++] = 0x80;
        while (i < 56) ctx->data[i++] = 0x00;
    } else {
        ctx->data[i++] = 0x80;
        while (i < 64) ctx->data[i++] = 0x00;
        sha256Transform(ctx, ctx->data);
        memset(ctx->data, 0, 56);
    }
    ctx->bitlen += ctx->datalen * 8;
    for (int j = 0; j < 8; ++j) {
        ctx->data[63 - j] = static_cast<uint8_t>((ctx->bitlen >> (j * 8)) & 0xff);
    }
    sha256Transform(ctx, ctx->data);
    for (int j = 0; j < 8; ++j) {
        hash[j*4+0] = static_cast<uint8_t>((ctx->state[j] >> 24) & 0xff);
        hash[j*4+1] = static_cast<uint8_t>((ctx->state[j] >> 16) & 0xff);
        hash[j*4+2] = static_cast<uint8_t>((ctx->state[j] >> 8) & 0xff);
        hash[j*4+3] = static_cast<uint8_t>(ctx->state[j] & 0xff);
    }
}

void hmacSha256(const uint8_t key[32], const uint8_t *msg, size_t len, uint8_t out[32]) {
    uint8_t ipad[64], opad[64];
    memset(ipad, 0x36, 64);
    memset(opad, 0x5c, 64);
    for (int i = 0; i < 32; ++i) {
        ipad[i] ^= key[i];
        opad[i] ^= key[i];
    }
    uint8_t inner[32];
    Sha256Ctx ctx;
    sha256Init(&ctx);
    sha256Update(&ctx, ipad, 64);
    if (len > 0) sha256Update(&ctx, msg, len);
    sha256Final(&ctx, inner);

    sha256Init(&ctx);
    sha256Update(&ctx, opad, 64);
    sha256Update(&ctx, inner, 32);
    sha256Final(&ctx, out);
}

bool ctEqual(const uint8_t *a, const uint8_t *b, size_t n) {
    uint8_t diff = 0;
    for (size_t i = 0; i < n; ++i) diff |= (a[i] ^ b[i]);
    return diff == 0;
}

bool readRandomBytes(uint8_t *buf, size_t len) {
    int fd = open("/dev/urandom", O_RDONLY | O_CLOEXEC);
    if (fd < 0) return false;
    size_t off = 0;
    while (off < len) {
        ssize_t n = read(fd, buf + off, len - off);
        if (n <= 0) { close(fd); return false; }
        off += static_cast<size_t>(n);
    }
    close(fd);
    return true;
}

uint64_t randomNonZeroU64() {
    uint64_t v = 0;
    while (v == 0) {
        if (!readRandomBytes(reinterpret_cast<uint8_t *>(&v), sizeof(v))) {
            struct timespec ts;
            clock_gettime(CLOCK_BOOTTIME, &ts);
            v = (static_cast<uint64_t>(ts.tv_sec) << 32) ^ static_cast<uint64_t>(ts.tv_nsec) ^ 0x5a5a1234ULL;
        }
    }
    return v;
}

uint64_t bootTimeMs() {
    struct timespec ts;
    clock_gettime(CLOCK_BOOTTIME, &ts);
    return static_cast<uint64_t>(ts.tv_sec) * 1000ULL + static_cast<uint64_t>(ts.tv_nsec) / 1000000ULL;
}

struct __attribute__((packed)) UmiPasswordHandle {
    uint8_t version;
    uint8_t flags;
    uint16_t reserved;
    uint32_t uid;
    uint64_t user_id;
    uint64_t salt;
    uint8_t pwd_hash[32];
    uint8_t handle_mac[16];
};
static_assert(sizeof(UmiPasswordHandle) == 72, "UmiPasswordHandle must be 72 bytes");

struct __attribute__((packed)) HwAuthToken {
    uint8_t version;           // 0
    uint64_t challenge;        // host-order per Android hw_auth_token_t? No: challenge & user_id are host/little-endian, timestamp & auth_type are network big-endian
    uint64_t user_id;
    uint64_t authenticator_id;
    uint32_t authenticator_type;
    uint64_t timestamp;
    uint8_t hmac[32];
};
static_assert(sizeof(HwAuthToken) == 69, "HwAuthToken must be 69 bytes");

class UmiGatekeeper : public aidl::android::hardware::gatekeeper::BnGatekeeper {
  public:
    UmiGatekeeper() { loadOrCreateMasterKey(); }

    ndk::ScopedAStatus enroll(
        int32_t uid,
        const std::vector<uint8_t> &currentPasswordHandle,
        const std::vector<uint8_t> &currentPassword,
        const std::vector<uint8_t> &desiredPassword,
        aidl::android::hardware::gatekeeper::GatekeeperEnrollResponse *out) override {
        std::lock_guard<std::mutex> lk(mu_);
        out->statusCode = aidl::android::hardware::gatekeeper::IGatekeeper::ERROR_GENERAL_FAILURE;
        out->timeoutMs = 0;
        out->secureUserId = 0;
        out->data.clear();

        if (desiredPassword.empty()) {
            __android_log_print(ANDROID_LOG_ERROR, LOG_TAG, "enroll(uid=%d): empty desiredPassword", uid);
            return ndk::ScopedAStatus::ok();
        }

        uint64_t secureUserId = 0;
        if (currentPasswordHandle.size() == sizeof(UmiPasswordHandle)) {
            UmiPasswordHandle cur{};
            memcpy(&cur, currentPasswordHandle.data(), sizeof(cur));
            if (verifyHandleMac(cur) && cur.uid == static_cast<uint32_t>(uid)) {
                if (!currentPassword.empty() && verifyPasswordHash(cur, currentPassword)) {
                    secureUserId = cur.user_id;
                }
            }
        }
        if (secureUserId == 0) {
            secureUserId = randomNonZeroU64();
        }

        UmiPasswordHandle h{};
        h.version = 2;
        h.flags = 0;
        h.reserved = 0;
        h.uid = static_cast<uint32_t>(uid);
        h.user_id = secureUserId;
        h.salt = randomNonZeroU64();
        computePasswordHash(h.uid, h.user_id, h.salt, desiredPassword, h.pwd_hash);
        computeHandleMac(h, h.handle_mac);

        out->statusCode = aidl::android::hardware::gatekeeper::IGatekeeper::STATUS_OK;
        out->timeoutMs = 0;
        out->secureUserId = static_cast<int64_t>(secureUserId);
        out->data.assign(reinterpret_cast<const uint8_t *>(&h),
                         reinterpret_cast<const uint8_t *>(&h) + sizeof(h));

        __android_log_print(ANDROID_LOG_INFO, LOG_TAG, "enroll(uid=%d) OK sid=%llu",
                            uid, static_cast<unsigned long long>(secureUserId));
        return ndk::ScopedAStatus::ok();
    }

    ndk::ScopedAStatus verify(
        int32_t uid,
        int64_t challenge,
        const std::vector<uint8_t> &enrolledPasswordHandle,
        const std::vector<uint8_t> &providedPassword,
        aidl::android::hardware::gatekeeper::GatekeeperVerifyResponse *out) override {
        std::lock_guard<std::mutex> lk(mu_);
        out->statusCode = aidl::android::hardware::gatekeeper::IGatekeeper::ERROR_GENERAL_FAILURE;
        out->timeoutMs = 0;

        if (enrolledPasswordHandle.size() != sizeof(UmiPasswordHandle) || providedPassword.empty()) {
            __android_log_print(ANDROID_LOG_WARN, LOG_TAG, "verify(uid=%d): invalid handle len=%zu",
                                uid, enrolledPasswordHandle.size());
            return ndk::ScopedAStatus::ok();
        }

        UmiPasswordHandle h{};
        memcpy(&h, enrolledPasswordHandle.data(), sizeof(h));
        if (!verifyHandleMac(h) || h.uid != static_cast<uint32_t>(uid)) {
            __android_log_print(ANDROID_LOG_WARN, LOG_TAG, "verify(uid=%d): handle MAC/uid mismatch", uid);
            return ndk::ScopedAStatus::ok();
        }

        if (!verifyPasswordHash(h, providedPassword)) {
            __android_log_print(ANDROID_LOG_INFO, LOG_TAG, "verify(uid=%d): wrong credential", uid);
            return ndk::ScopedAStatus::ok();
        }

        uint64_t tsMs = bootTimeMs();
        HwAuthToken rawHat{};
        rawHat.version = 0;
        rawHat.challenge = static_cast<uint64_t>(challenge);
        rawHat.user_id = h.user_id;
        rawHat.authenticator_id = 0;
        rawHat.authenticator_type = htonl(1); // HW_AUTH_PASSWORD
        rawHat.timestamp = htobe64(tsMs);
        hmacSha256(masterKey_, reinterpret_cast<const uint8_t *>(&rawHat),
                   offsetof(HwAuthToken, hmac), rawHat.hmac);

        out->statusCode = aidl::android::hardware::gatekeeper::IGatekeeper::STATUS_OK;
        out->timeoutMs = 0;
        out->hardwareAuthToken.challenge = challenge;
        out->hardwareAuthToken.userId = static_cast<int64_t>(h.user_id);
        out->hardwareAuthToken.authenticatorId = 0;
        out->hardwareAuthToken.authenticatorType =
            aidl::android::hardware::security::keymint::HardwareAuthenticatorType::PASSWORD;
        out->hardwareAuthToken.timestamp.milliSeconds = static_cast<int64_t>(tsMs);
        out->hardwareAuthToken.mac.assign(rawHat.hmac, rawHat.hmac + 32);

        __android_log_print(ANDROID_LOG_INFO, LOG_TAG, "verify(uid=%d) OK sid=%llu",
                            uid, static_cast<unsigned long long>(h.user_id));
        return ndk::ScopedAStatus::ok();
    }

    ndk::ScopedAStatus deleteUser(int32_t uid) override {
        __android_log_print(ANDROID_LOG_INFO, LOG_TAG, "deleteUser(uid=%d) OK", uid);
        return ndk::ScopedAStatus::ok();
    }

    ndk::ScopedAStatus deleteAllUsers() override {
        __android_log_print(ANDROID_LOG_INFO, LOG_TAG, "deleteAllUsers() OK");
        return ndk::ScopedAStatus::ok();
    }

  private:
    void loadOrCreateMasterKey() {
        const char *paths[] = {
            "/data/vendor/gatekeeper/umi_gk.key",
            "/data/misc/gatekeeper/umi_gk.key"
        };
        for (const char *p : paths) {
            int fd = open(p, O_RDONLY | O_CLOEXEC);
            if (fd >= 0) {
                ssize_t n = read(fd, masterKey_, 32);
                close(fd);
                if (n == 32) {
                    __android_log_print(ANDROID_LOG_INFO, LOG_TAG, "loaded persistent key from %s", p);
                    return;
                }
            }
        }
        if (!readRandomBytes(masterKey_, 32)) {
            static const uint8_t kFallback[32] = {
                0x55,0x6d,0x69,0x47,0x61,0x74,0x65,0x4b,0x65,0x65,0x70,0x65,0x72,0x32,0x30,0x32,
                0x36,0x91,0xa4,0x3c,0x7f,0x18,0xe2,0x44,0x09,0xb7,0xd5,0x62,0x31,0x8e,0xc0,0x73
            };
            memcpy(masterKey_, kFallback, 32);
        }
        mkdir("/data/vendor/gatekeeper", 0700);
        for (const char *p : paths) {
            int fd = open(p, O_WRONLY | O_CREAT | O_TRUNC | O_CLOEXEC, 0600);
            if (fd >= 0) {
                ssize_t n = write(fd, masterKey_, 32);
                fsync(fd);
                close(fd);
                if (n == 32) {
                    __android_log_print(ANDROID_LOG_INFO, LOG_TAG, "created persistent key at %s", p);
                    return;
                }
            }
        }
        __android_log_print(ANDROID_LOG_WARN, LOG_TAG, "using ephemeral fallback key");
    }

    void computePasswordHash(uint32_t uid, uint64_t userId, uint64_t salt,
                             const std::vector<uint8_t> &pwd, uint8_t out[32]) const {
        std::vector<uint8_t> buf;
        buf.reserve(4 + 8 + 8 + pwd.size());
        const uint8_t *pUid = reinterpret_cast<const uint8_t *>(&uid);
        const uint8_t *pSid = reinterpret_cast<const uint8_t *>(&userId);
        const uint8_t *pSalt = reinterpret_cast<const uint8_t *>(&salt);
        buf.insert(buf.end(), pUid, pUid + 4);
        buf.insert(buf.end(), pSid, pSid + 8);
        buf.insert(buf.end(), pSalt, pSalt + 8);
        buf.insert(buf.end(), pwd.begin(), pwd.end());
        hmacSha256(masterKey_, buf.data(), buf.size(), out);
    }

    void computeHandleMac(const UmiPasswordHandle &h, uint8_t out16[16]) const {
        uint8_t full[32];
        hmacSha256(masterKey_, reinterpret_cast<const uint8_t *>(&h),
                   offsetof(UmiPasswordHandle, handle_mac), full);
        memcpy(out16, full, 16);
    }

    bool verifyHandleMac(const UmiPasswordHandle &h) const {
        if (h.version != 2) return false;
        uint8_t expected[16];
        computeHandleMac(h, expected);
        return ctEqual(expected, h.handle_mac, 16);
    }

    bool verifyPasswordHash(const UmiPasswordHandle &h, const std::vector<uint8_t> &pwd) const {
        uint8_t expected[32];
        computePasswordHash(h.uid, h.user_id, h.salt, pwd, expected);
        return ctEqual(expected, h.pwd_hash, 32);
    }

    std::mutex mu_;
    uint8_t masterKey_[32]{};
};

} // namespace

// Platform libbinder_ndk.so symbols resolved dynamically (not in NDK stub .so)
extern "C" void AParcel_markSensitive(const AParcel *parcel) {
    using fn_t = void (*)(const AParcel *);
    static fn_t fn = reinterpret_cast<fn_t>(dlsym(RTLD_DEFAULT, "AParcel_markSensitive"));
    if (fn) fn(parcel);
}

int main() {
    using setPool_t = bool (*)(uint32_t);
    using addSvc_t = binder_status_t (*)(AIBinder *, const char *);
    using joinPool_t = void (*)();
    void *lib = dlopen("libbinder_ndk.so", RTLD_NOW);
    auto setPool = reinterpret_cast<setPool_t>(dlsym(lib ? lib : RTLD_DEFAULT, "ABinderProcess_setThreadPoolMaxThreadCount"));
    auto addSvc = reinterpret_cast<addSvc_t>(dlsym(lib ? lib : RTLD_DEFAULT, "AServiceManager_addService"));
    auto joinPool = reinterpret_cast<joinPool_t>(dlsym(lib ? lib : RTLD_DEFAULT, "ABinderProcess_joinThreadPool"));
    if (!setPool || !addSvc || !joinPool) {
        __android_log_print(ANDROID_LOG_ERROR, LOG_TAG, "missing libbinder_ndk platform symbols");
        return 1;
    }

    setPool(4);
    auto gk = ndk::SharedRefBase::make<UmiGatekeeper>();
    const char *instance = "android.hardware.gatekeeper.IGatekeeper/default";
    binder_status_t st = addSvc(gk->asBinder().get(), instance);
    if (st != STATUS_OK) {
        __android_log_print(ANDROID_LOG_ERROR, LOG_TAG, "addService(%s) failed: %d", instance, st);
        return 1;
    }
    __android_log_print(ANDROID_LOG_INFO, LOG_TAG, "registered %s", instance);
    joinPool();
    return 0;
}
