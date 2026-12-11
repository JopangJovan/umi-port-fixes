#!/system/bin/sh
export PATH=/system/bin:/vendor/bin:/sbin

chmod 0755 /data/vendor/display /data/vendor/display/hwc3 2>/dev/null
chmod 0666 /data/vendor/display/hwc3/btaudio.sock 2>/dev/null

# Stop crash-looping / unused factory CIT & telemetry services that hammer init & logd
for svc in \
  ack618_raise_wake \
  ss_conn_daemon2_service \
  vendor.xiaomi.sensor.communicate \
  citsensor-hal-1-1 \
  cit_vendorhal_service \
  vendor.xiaomi.cit.bluetooth \
  vendor.xiaomi.cit.wifi \
  qccvndhalservice \
  vendor.qcc-trd \
  mioob-hal-1-0; do
  /system/bin/stop "$svc" >/dev/null 2>&1
done

# Restart ack618_fod_light after umi-fod-bridge creates the FIFO
(
  while ! /system/bin/pidof umi-fod-bridge >/dev/null 2>&1; do sleep 1; done
  sleep 2
  /system/bin/stop ack618_fod_light
  sleep 1
  /system/bin/start ack618_fod_light
) &

# Post-boot setup: pickup bridge, vibrator setting, QCC telemetry disable, schedutil tuning
(
  while [ "$(getprop sys.boot_completed)" != "1" ]; do sleep 2; done
  sleep 2

  # Ensure crash-looping services stay stopped after boot_completed
  for svc in ack618_raise_wake ss_conn_daemon2_service vendor.xiaomi.sensor.communicate citsensor-hal-1-1 qccvndhalservice vendor.qcc-trd; do
    /system/bin/stop "$svc" >/dev/null 2>&1
  done

  # Disable Qualcomm QCC telemetry app (spams hwservicemanager every 1s for qccsyshal@1.2)
  /system/bin/pm disable-user --user 0 com.qti.qcc >/dev/null 2>&1

  # Route vibrations to AW8697 linear vibrator
  /system/bin/cmd settings put system vibrate_input_devices 0 >/dev/null 2>&1

  # Start 0% CPU hardware pickup -> Samsung 0x10036 sensor bridge
  if ! /system/bin/pidof umi-pickup-bridge >/dev/null 2>&1; then
    /data/adb/modules/umi_btaudio_vib/umi-pickup-bridge >/dev/null 2>&1 &
  fi

  # Balanced schedutil rate limits (responsive UI + fast idle ramp-down for battery)
  echo 1000 > /sys/devices/system/cpu/cpu0/cpufreq/schedutil/rate_limit_us 2>/dev/null
  echo 1000 > /sys/devices/system/cpu/cpu4/cpufreq/schedutil/rate_limit_us 2>/dev/null
  echo 2000 > /sys/devices/system/cpu/cpu7/cpufreq/schedutil/rate_limit_us 2>/dev/null

  # Event-driven DT2W sync: only query settings when settings_system.xml mtime changes (0 forks at idle!)
  LAST_MTIME=""
  LAST_CUR=""
  SETTINGS_XML="/data/system/users/0/settings_system.xml"
  while true; do
    MTIME=$(stat -c %Y "$SETTINGS_XML" 2>/dev/null)
    if [ "$MTIME" != "$LAST_MTIME" ] || [ -z "$LAST_CUR" ]; then
      VAL=$(/system/bin/cmd settings get system double_tab_to_wake_up 2>/dev/null | tr -d '\r\n')
      [ "$VAL" = "1" ] && CUR=1 || CUR=0
      if [ "$CUR" != "$LAST_CUR" ]; then
        echo "$CUR" > /data/local/tmp/dt2w_enabled
        chmod 0644 /data/local/tmp/dt2w_enabled
        /data/adb/modules/umi_btaudio_vib/fod-touchcmd 14 "$CUR" >/dev/null 2>&1
        LAST_CUR="$CUR"
      fi
      LAST_MTIME="$MTIME"
    fi
    sleep 5
  done
) &
