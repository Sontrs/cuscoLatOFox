#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/motorola/cusco

# Common platform config for this SoC family - THIS WAS MISSING. Sets
# PRODUCT_USE_DYNAMIC_PARTITIONS, TARGET_SUPPORTS_64_BIT_APPS (via
# core_64_bit_only.mk), the real boot control HAL packages (@1.2, not the
# @1.0 stopgap below), BOARD_AVB_VBMETA_SYSTEM* config, and more. Requires
# sm84xx-common placed at device/motorola/sm84xx-common in the synced source
# tree (confirmed via COMMON_PATH's derivation in twrp_cusco.mk).
-include $(COMMON_PATH)/device-common.mk

# OrangeFox-specific build flags
$(call inherit-product, $(LOCAL_PATH)/fox_cusco.mk)

# Fingerprint - confirmed against vbmeta.img's com.android.build.recovery.fingerprint
# descriptor (exact match)
PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="cusco-user 12 SUU32HV-W1-ST4.1 f5a36a release-keys"
BUILD_FINGERPRINT := motorola/cusco/cusco:12/SUU32HV-W1-ST4.1/f5a36a:user/release-keys

# A/B
AB_OTA_POSTINSTALL_CONFIG += \
    RUN_POSTINSTALL_system=true \
    POSTINSTALL_PATH_system=system/bin/otapreopt_script \
    FILESYSTEM_TYPE_system=ext4 \
    POSTINSTALL_OPTIONAL_system=true

# Touch driver modules (touchscreen_mmi, goodix_brl_mmi, goodix_fod_mmi) -
# pulled from cusco's own vendor_dlkm_a.img, packaged via prebuilt/Android.mk
PRODUCT_PACKAGES += \
    cusco_modules

# Boot control HAL is now supplied by device-common.mk (android.hardware.boot@1.2-*)
# - removed the @1.0 stopgap + PRODUCT_STATIC_BOOT_CONTROL_HAL block that was
# twrpdtgen's original guess and never actually matched garnet's real tree.

PRODUCT_PACKAGES += \
    otapreopt_script \
    cppreopts.sh \
    update_engine \
    update_verifier \
    update_engine_sideload
