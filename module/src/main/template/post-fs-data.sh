#!/system/bin/sh
MODDIR=${0%/*}
FLAVOR=zygisk

log -p i -t "StorageIsolation" "post-fs-data ($FLAVOR)"

ZYGISK_NEXT_DIR=/data/adb/modules/zygisksu
ZYGISK_NEXT_ENABLED=false
if [ -f "$ZYGISK_NEXT_DIR/module.prop" ] &&
  [ ! -f "$ZYGISK_NEXT_DIR/disable" ] &&
  [ ! -f "$ZYGISK_NEXT_DIR/remove" ]; then
  ZYGISK_NEXT_ENABLED=true
fi

if [ "$ZYGISK_ENABLED" = false ] &&
  [ "$ZYGISK_NEXT_ENABLED" = false ] &&
  [ "$FLAVOR" = "zygisk" ]; then
  log -p w -t "StorageIsolation" "Zygisk is disabled, skip zygisk-flavor script"
  exit 1
fi

if [ "$ZYGISK_ENABLED" = true ] && [ "$FLAVOR" = "riru" ]; then
  log -p w -t "StorageIsolation" "Zygisk is enabled, skip riru-flavor script"
  exit 1
fi

if [ "$FLAVOR" = "riru" ]; then
  magisk --path > "$MODDIR/magisk.path"
fi

chmod 700 "$MODDIR"/starter
og -p w -t "StorageIsolation" "run $MODDIR/starter"
exec "$MODDIR/starter"

umount /data/adb/storage-isolation/.tmp
