#!/sbin/sh

RUNTIME_STATE=/data/adb/storage-isolation/.tmp
umount "$RUNTIME_STATE" 2>/dev/null || true
rm -rf "$RUNTIME_STATE"
