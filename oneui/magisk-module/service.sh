#!/system/bin/sh
export PATH=/system/bin:/vendor/bin:/sbin

chmod 0755 /data/vendor/display /data/vendor/display/hwc3 2>/dev/null
chmod 0666 /data/vendor/display/hwc3/btaudio.sock 2>/dev/null

# Restart ack618_fod_light after umi-fod-bridge creates the FIFO
(
  while ! /system/bin/pidof umi-fod-bridge >/dev/null 2>&1; do sleep 1; done
  sleep 2
  /system/bin/stop ack618_fod_light
  sleep 1
  /system/bin/start ack618_fod_light
) &

# Start hardware pickup -> Samsung 0x10036 sensor bridge after boot
(
  while [ "$(getprop sys.boot_completed)" != "1" ]; do sleep 1; done
  sleep 2
  /data/adb/modules/umi_btaudio_vib/umi-pickup-bridge >/dev/null 2>&1 &
) &

# Sync OneUI double_tab_to_wake_up -> /dev/xiaomi-touch extcmd(14, 1/0) & /data/local/tmp/dt2w_enabled
# Also ensure vibrate_input_devices=0 so VibratorManager routes to AW8697 linear vibrator
(
  while [ "$(getprop sys.boot_completed)" != "1" ]; do sleep 1; done
  /system/bin/cmd settings put system vibrate_input_devices 0 >/dev/null 2>&1
  LAST=""
  while true; do
    VAL=$(/system/bin/cmd settings get system double_tab_to_wake_up 2>/dev/null | tr -d '\r\n')
    [ "$VAL" = "1" ] && CUR=1 || CUR=0
    if [ "$CUR" != "$LAST" ]; then
      echo "$CUR" > /data/local/tmp/dt2w_enabled
      chmod 0644 /data/local/tmp/dt2w_enabled
      /data/adb/modules/umi_btaudio_vib/fod-touchcmd 14 "$CUR" >/dev/null 2>&1
      LAST="$CUR"
    fi
    sleep 2
  done
) &
