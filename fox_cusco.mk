#
#	device/motorola/cusco/fox_cusco.mk
#	Structure and most flags mirrored from device/garnet's fox_garnet.mk (fox_12.1)
#

# screen settings - resolution confirmed via public spec sheets (GSMArena,
# multiple independent sources agree: 1080x2400). Notch/status-bar indent
# values below are garnet's (Xiaomi camera cutout position) - cosmetic only,
# not confirmed for cusco's actual punch-hole position. Safe to build with,
# worth revisiting once we can actually see the recovery UI render.
OF_SCREEN_H := 2400
OF_STATUS_H := 100
OF_HIDE_NOTCH := 1
OF_STATUS_INDENT_LEFT := 56
OF_STATUS_INDENT_RIGHT := 48
OF_ALLOW_DISABLE_NAVBAR := 0
OF_USE_GREEN_LED := 0

# other stuff
OF_QUICK_BACKUP_LIST := /boot;/data;
OF_ENABLE_LPTOOLS := 1
OF_NO_TREBLE_COMPATIBILITY_CHECK := 1

# number of list options before scrollbar creation
OF_OPTIONS_LIST_NUM := 9

# A/B with recovery partition - confirmed structural fact for cusco
# (flashfile.xml / servicefile.xml: boot, vendor_boot, dtbo, recovery all
# flashed as separate images)
OF_AB_DEVICE_WITH_RECOVERY_PARTITION := 1

# ----- data format stuff -----
# ensure that /sdcard is bind-unmounted before f2fs data repair or format
OF_UNBIND_SDCARD_F2FS := 1

# automatically wipe /metadata after data format
OF_WIPE_METADATA_AFTER_DATAFORMAT := 1

# avoid MTP issues after data format
OF_BIND_MOUNT_SDCARD_ON_FORMAT := 1

# don't spam the console with loop errors
OF_LOOP_DEVICE_ERRORS_TO_LOG := 1

# lz4 compression - confirmed: cusco's own ramdisks use fmt=[lz4_legacy]
OF_USE_LZ4_COMPRESSION := 1

# build all the partition tools
OF_ENABLE_ALL_PARTITION_TOOLS := 1

# enable the FRP addon
OF_ENABLE_FRP_ADDON := 1

# use dmctl
OF_USE_DMCTL := 1

# force casefolding
OF_FORCE_CASEFOLDING := 1

# force keymaster version to avoid getting stuck on splashscreen (hopefully)
OF_DEFAULT_KEYMASTER_VERSION=4.1

# don't keep log history - only use for Stable releases
ifeq ($(FOX_BUILD_TYPE),Stable)
   OF_DONT_KEEP_LOG_HISTORY := 1
endif
#
