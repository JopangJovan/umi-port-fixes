# umi-port-fixes

Hardware HALs, native executables, loadable libraries, RROs, and minimal ROM patches for **Xiaomi Mi 10 (`umi`)** on ACK 6.18.

Design principle: **HAL / native executable / loadable library first**. Smali patches are kept strictly minimal and only used where no HAL or RRO hook exists.

## Repository Layout

```
umi-port-fixes/
├── universal/                  # Cross-ROM HALs & native daemons (OneUI, ColorOS, AOSP)
│   ├── face-hal/               # Rust AIDL IFace V5 + ISehFace GPU-accelerated Face Unlock HAL
│   ├── fod-bridge/             # FOD HBM + active-touch AOD DT2W daemon (ColorOS + OneUI)
│   └── fod/                    # FOD overlay / lighting helpers
├── oneui/                      # OneUI 9 specific HALs, RROs & minimal patches
│   ├── vibrator-hal/           # Standalone AIDL IVibrator V2 for AW8697 LRA (OneUI 9 tuned)
│   ├── btaudio-hal/            # Standalone AIDL BT Audio + legacy audio.bluetooth.default.so
│   ├── sensors-lift-hal/       # sensors.samsung_lift.so (0x10036) + umi-pickup-bridge (0% CPU)
│   ├── rro/                    # UmiFodLayoutOverlay RRO (PIN pad, charging text, Now Bar)
│   ├── magisk-module/          # service.sh boot hooks & settings sync
│   └── smali-patches/          # Strictly minimal unavoidable smali (services.jar, secinputdev)
├── coloros/                    # ColorOS 17 specific daemons & patches
│   └── umi-raise-wake/         # Hardware ADSP pickup -> KEY_WAKEUP + anti-dizzy IMU bridge
└── out/                        # Packaged Magisk modules
    ├── umi-btaudio-vib-magisk.zip
    └── umi-face-hal-magisk.zip
```

## Build

GitHub Actions (`.github/workflows/build-hals.yml`) builds all C/C++ HALs, `.so` libraries, and native executables automatically on push. `universal/face-hal` builds with `cargo build --release --target aarch64-linux-android`.
