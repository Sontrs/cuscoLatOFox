#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/motorola/cusco

# For building with minimal manifest
ALLOW_MISSING_DEPENDENCIES := true

# A/B
AB_OTA_UPDATER := true
# Confirmed from sm84xx-common/device-common.mk (the actual build config for
# this platform family) - logical partitions inside super are NOT listed
# individually; super updates as one unit via dynamic partition metadata.
AB_OTA_PARTITIONS += \
    boot \
    vendor_boot \
    recovery \
    dtbo \
    vbmeta \
    vendor_dlkm \
    super

# cusco has a standalone recovery partition (confirmed via flashfile.xml /
# servicefile.xml: boot, vendor_boot, dtbo, and recovery are all flashed as
# separate images). This is NOT a recovery-as-boot device.
BOARD_USES_RECOVERY_AS_BOOT := false

# recovery.img has KERNEL_SZ=0 (confirmed via magiskboot unpack) - it relies
# on the kernel already loaded from boot.img/vendor_boot.img rather than
# carrying its own. This matches garnet's platform config.
BOARD_EXCLUDE_KERNEL_FROM_RECOVERY_IMAGE := true

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 := 
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := kryo300

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv7-a-neon
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic
TARGET_2ND_CPU_VARIANT_RUNTIME := cortex-a75

# APEX
OVERRIDE_TARGET_FLATTEN_APEX := true

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME := cusco
TARGET_NO_BOOTLOADER := true

# Display
TARGET_SCREEN_DENSITY := 400

# default brightness
TW_DEFAULT_BRIGHTNESS := 1023

# max brightness
TW_MAX_BRIGHTNESS := 3071

# Kernel
BOARD_BOOTIMG_HEADER_VERSION := 4
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOTIMG_HEADER_VERSION)
BOARD_KERNEL_IMAGE_NAME := kernel
TARGET_KERNEL_CONFIG := cusco_defconfig
TARGET_KERNEL_SOURCE := kernel/motorola/cusco

# Kernel - prebuilt
TARGET_FORCE_PREBUILT_KERNEL := true
ifeq ($(TARGET_FORCE_PREBUILT_KERNEL),true)
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/kernel
endif

# Partitions
BOARD_BOOTIMAGE_PARTITION_SIZE := 134217728
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 134217728 # confirmed: fastboot getvar partition-size:recovery
BOARD_HAS_LARGE_FILESYSTEM := true
BOARD_SYSTEMIMAGE_PARTITION_TYPE := ext4
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs # confirmed: real userdata fs, both fstab.qcom and sm84xx-common
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_COPY_OUT_VENDOR := vendor

# Dynamic partitions - confirmed via `fastboot getvar partition-size:super`
# (matches exactly) and `lpdump super.img` on the real Android 16 super.img.
BOARD_SUPER_PARTITION_SIZE := 7381975040
# NOTE: lpdump shows the real device uses TWO explicitly-named, per-slot
# groups (mot_dp_group_a / mot_dp_group_b), not a single base name. The line
# below assumes standard AOSP tooling behavior (base name gets auto-suffixed
# per slot at build time) - this part is inferred from convention, not
# independently confirmed the way the sizes above are.
BOARD_SUPER_PARTITION_GROUPS := mot_dp_group
BOARD_MOT_DP_GROUP_PARTITION_LIST := product system system_ext vendor vendor_dlkm
BOARD_MOT_DP_GROUP_SIZE := 7377780736 # confirmed via lpdump group table (super size - 4MB metadata overhead)

# Platform
TARGET_BOARD_PLATFORM := parrot

# device-specific fstab (confirmed path convention from device/garnet, fox_12.1 -
# this is where it needs to live inside the recovery ramdisk: system/etc/recovery.fstab)
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery/root/system/etc/recovery.fstab

# Recovery
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true

# Verified Boot
BOARD_AVB_ENABLE := true
BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS += --flags 3

# Encryption - confirmed needed: cusco's userdata uses the same QCOM wrapped-key
# FBE spec as sm84xx-common's reference config (byte-identical fileencryption=
# string, including sysfs_path).
BOARD_USES_METADATA_PARTITION := true
BOARD_USES_QCOM_FBE_DECRYPTION := true

# Hack: prevent anti rollback (values match sm84xx-common's confirmed working config)
PLATFORM_SECURITY_PATCH := 2099-12-31
VENDOR_SECURITY_PATCH := 2099-12-31
PLATFORM_VERSION := 99.87.36

# TWRP Configuration
TW_THEME := portrait_hdpi
TW_EXTRA_LANGUAGES := true
TW_SCREEN_BLANK_ON_BOOT := true
TW_INPUT_BLACKLIST := "hbtp_vm"
TW_USE_TOOLBOX := true
TW_INCLUDE_REPACKTOOLS := true
TW_INCLUDE_CRYPTO := true

# Touch: touchscreen_mmi is Motorola's generic touch framework module,
# goodix_brl_mmi is the actual panel driver (Goodix BRL-series controller),
# goodix_fod_mmi is the same chip's in-display fingerprint sensor. All three
# pulled from cusco's own vendor_dlkm_a.img.
TW_LOAD_VENDOR_MODULES := "touchscreen_mmi.ko goodix_brl_mmi.ko goodix_fod_mmi.ko"

# Confirmed from sm84xx-common/BoardConfigCommon.mk - pulls the displayed
# fingerprint from the live device's own ro.vendor.build.fingerprint at
# runtime, rather than relying solely on the static BUILD_FINGERPRINT set
# at build time in device.mk.
TW_OVERRIDE_SYSTEM_PROPS := "ro.build.fingerprint=ro.vendor.build.fingerprint;ro.build.version.incremental"
