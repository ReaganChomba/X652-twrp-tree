#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/infinix/X652

# Legacy FDE on the X652 derives its key through the Mediatek hardware
# keystore HAL.  TWRP unmounts /vendor before prompting for the credential,
# so keep the HAL and its non-platform dependency in the recovery ramdisk.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery/root/vendor/lib64/hw/keystore.mt6765.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/hw/keystore.mt6765.so \
    $(LOCAL_PATH)/recovery/root/vendor/lib64/libimsg_log.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libimsg_log.so \
    $(LOCAL_PATH)/recovery/root/vendor/bin/teei_daemon:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/bin/teei_daemon
