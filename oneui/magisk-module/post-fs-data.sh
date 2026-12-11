#!/system/bin/sh
# Restart early_hal gatekeeper-1-0 after Magisk bind-mounts umi-gatekeeper-hal
/system/bin/stop gatekeeper-1-0
/system/bin/start gatekeeper-1-0
