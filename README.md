# umi-port-fixes

Standalone HALs, FOD daemons, and OneUI 9 / Android 17 port fixes for Xiaomi Mi 10 (`umi`).

## Contents
- `vibrator-hal/`: Standalone C++ AIDL V2 linear vibrator HAL (`umi-vibrator-hal.cpp`) for AW8697 LRA (`/sys/bus/i2c/devices/2-005a/`), with VINTF manifest.
- `btaudio-hal/`: Standalone AIDL V4 `android.hardware.bluetooth.audio.IBluetoothAudioProviderFactory/default` HAL (`umi-btaudio-hal.cpp`) + companion 32/64-bit `audio.bluetooth.default.so` (shared-memory FMQ over Unix socket) for Samsung OneUI 9 A2DP without patching `com.android.bt`.
- `fod/`: `umi-fod-bridge.c` and `UmiFodLight.java` optical FOD HBM + dim layer daemons.
- `oneui9-smali-patches/`:
  - `Translate.smali` (`vendor/samsung/hardware/health/Translate.h2saTranslate`): populates Samsung `batteryOnline`, `batteryChargeType`, `chargingState`, and `batteryCurrentNow` from non-Samsung HIDL health HAL (fixes `⚡✕ 0` incompatible charger).
  - `VibratorController$NativeWrapper.smali`: null-safe guards for Samsung `ISehVibrator` checks + `setIntensity` → `setAmplitude` linear mapping.
  - `BluetoothManagerService.smali`: `ISehBluetooth` `waitForService` → `checkService` (fixes Bluetooth deadlock & `system_server` watchdog).
