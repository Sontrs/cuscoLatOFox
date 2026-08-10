LOCAL_PATH := $(call my-dir)

# Packages the touch driver modules (touchscreen_mmi, goodix_brl_mmi,
# goodix_fod_mmi - all pulled from cusco's own vendor_dlkm_a.img, not
# borrowed from garnet) into the recovery ramdisk, then regenerates
# modules.dep/modules.alias for them via depmod.
#
# Mechanism copied verbatim from device/garnet's real prebuilt/Android.mk
# (fox_12.1), only renamed garnet_modules -> cusco_modules. Earlier version
# of this file was reconstructed from memory rather than the real content,
# and used BUILD_PREBUILT (which requires LOCAL_SRC_FILES - a single named
# file to install) instead of BUILD_PHONY_PACKAGE (correct for a
# no-source-file module whose only job is the POST_INSTALL_CMD side effect).

include $(CLEAR_VARS)
    LOCAL_MODULE := cusco_modules
    LOCAL_MODULE_TAGS := optional
    LOCAL_MODULE_CLASS := ETC
    LOCAL_MODULE_PATH := $(TARGET_RECOVERY_ROOT_OUT)
    LOCAL_HOST_REQUIRED_MODULES := depmod
    LOCAL_POST_INSTALL_CMD += \
        mkdir -p $(TARGET_RECOVERY_ROOT_OUT)/vendor; \
        cp -rf $(LOCAL_PATH)/vendor $(TARGET_RECOVERY_ROOT_OUT)/; \
        echo "Running depmod on cusco_modules"; \
        $(DEPMOD) -b $(TARGET_RECOVERY_ROOT_OUT)/vendor 1.1;
include $(BUILD_PHONY_PACKAGE)
