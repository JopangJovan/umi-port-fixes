#!/system/bin/sh
# Mainline qcom-venus is built-in and probes at ~0.9s, before /data is mounted,
# so it fails with -ENOENT on qcom/vpu-1.0/venus.mbn. Provide the squashed
# firmware via firmware_class.path and re-bind the driver once /data is up.
MODDIR=${0%/*}
FW=/data/vendor/firmware/update/qcom/vpu-1.0
mkdir -p $FW
cp -f $MODDIR/venus.mbn $FW/venus.mbn
chmod 0644 $FW/venus.mbn
chcon -R u:object_r:vendor_fw_file:s0 /data/vendor/firmware/update 2>/dev/null

if [ ! -e /sys/bus/platform/drivers/qcom-venus/aa00000.video-codec ]; then
  echo aa00000.video-codec > /sys/bus/platform/drivers/qcom-venus/bind
fi
sleep 1
for d in /sys/class/video4linux/video*; do
  n=$(cat $d/name 2>/dev/null); dev=/dev/${d##*/}
  case "$n" in
    qcom-venus-encoder|qcom-venus-decoder)
      chown system:media $dev; chmod 0660 $dev
      chcon u:object_r:video_device:s0 $dev ;;
  esac
done
