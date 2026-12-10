#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from sm6225-5.15-common
$(call inherit-product, device/motorola/sm6225-5.15-common/common.mk)

# A/B
AB_OTA_PARTITIONS += \
    recovery

# Boot animation
TARGET_SCREEN_HEIGHT := 1600
TARGET_SCREEN_WIDTH := 720

# Init
PRODUCT_PACKAGES += \
    fstab.qcom \
    init.mmi.overlay.rc

# Lights
PRODUCT_PACKAGES += \
    android.hardware.light-service.lineage

# LiveDisplay
$(call soong_config_set_bool,livedisplay_sysfs,enable_ab,true)

# Overlay
PRODUCT_PACKAGES += \
    FrameworksResDevice \
    LineagePlatformDevice \
    SystemUIResDevice \
    WifiResDevice

# Shipping API level
BOARD_SHIPPING_API_LEVEL := 29
PRODUCT_SHIPPING_API_LEVEL := 29

# Ramdisk
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/init/fstab.qcom:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/fstab.qcom \
    $(LOCAL_PATH)/init/fstab.qcom:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/first_stage_ramdisk/fstab.qcom

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Get non-open-source specific aspects
$(call inherit-product, vendor/motorola/fogona/fogona-vendor.mk)
