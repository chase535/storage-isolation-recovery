if [ "$ARCH" = "arm64" ]; then
  ARCH_NAME="arm64-v8a"
  ARCH_NAME_SECONDARY="armeabi-v7a"
  ARCH_DIR="lib64"
  ARCH_DIR_SECONDARY="lib"
elif [ "$ARCH" = "arm" ]; then
  ARCH_NAME="armeabi-v7a"
  ARCH_DIR="lib"
elif [ "$ARCH" = "x64" ]; then
  ARCH_NAME="x86_64"
  ARCH_NAME_SECONDARY="x86"
  ARCH_DIR="lib64"
  ARCH_DIR_SECONDARY="lib"
elif [ "$ARCH" = "x86" ]; then
  ARCH_NAME="x86"
  ARCH_DIR="lib"
fi

enforce_install_from_magisk_app() {
  if [ ! "$BOOTMODE" ]; then
    ui_print "*********************************************************"
    ui_print "! Install from recovery is NOT supported"
    ui_print "! Some recovery has broken implementations, install with such recovery will finally cause Riru or Riru modules not working"
    ui_print "! Please install from Magisk app"
    abort "*********************************************************"
  fi
}

check_arch() {
  if [ -z $ARCH_NAME ]; then
    abort "! Unsupported platform: $ARCH"
  else
    ui_print "- Device platform: $ARCH"
  fi
}

check_android_version() {
  if [ "$API" -ge 23 ]; then
    ui_print "- Android SDK version: $API"
  else
    ui_print "*********************************************************"
    ui_print "! Requires Android 6.0 (API 23) or above"
    abort "*********************************************************"
  fi
}

check_magisk_version() {
  ui_print "- Magisk version: $MAGISK_VER ($MAGISK_VER_CODE)"

  if [ "$FLAVOR" == "riru" ]; then
    ui_print "- Installing Enhanced mode for Storage Isolation (Riru version)"
  elif [ "$FLAVOR" == "zygisk" ]; then
    ui_print "- Installing Enhanced mode for Storage Isolation (Zygisk version)"

    ZYGISK_NEXT_PROP=/data/adb/modules/zygisksu/module.prop
    [ -f /data/adb/modules_update/zygisksu/module.prop ] && \
      ZYGISK_NEXT_PROP=/data/adb/modules_update/zygisksu/module.prop
    if [ -f "$ZYGISK_NEXT_PROP" ]; then
      ZYGISK_NEXT_VERSION_CODE=$(sed -n 's/^versionCode=//p' "$ZYGISK_NEXT_PROP" | head -n 1)
      case "$ZYGISK_NEXT_VERSION_CODE" in
        ''|*[!0-9]*) abort "! Invalid Zygisk Next versionCode" ;;
      esac
      if [ "$ZYGISK_NEXT_VERSION_CODE" -lt 843 ]; then
        abort "! Requires Zygisk Next 1.5.0-843 or newer"
      fi
      ui_print "- Zygisk Next version code: $ZYGISK_NEXT_VERSION_CODE"
    elif [ -z "$MAGISK_VER_CODE" ] || [ "$MAGISK_VER_CODE" -lt 27000 ]; then
      ui_print "*********************************************************"
      ui_print "! Zygisk API v5 requires Magisk 27.0+"
      ui_print "! Or install Zygisk Next 1.5.0-843+"
      abort "*********************************************************"
    fi
  else
    ui_print "*********************************************************"
    ui_print "! Unsupported flavor $FLAVOR"
    abort "*********************************************************"
  fi
}
