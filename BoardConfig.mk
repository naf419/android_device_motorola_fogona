#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from sm6225-5.15-common
include device/motorola/sm6225-5.15-common/BoardConfigCommon.mk

DEVICE_PATH := device/motorola/fogona

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME := fogona

# Display
TARGET_SCREEN_DENSITY := 280

# HIDL
ODM_MANIFEST_SKUS += b
ODM_MANIFEST_B_FILES := $(DEVICE_PATH)/sku/manifest_b.xml

# Kernel
TARGET_KERNEL_CONFIG += vendor/ext_config/moto-bengal-fogona.config

# Recovery
TARGET_RECOVERY_DENSITY := hdpi
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/init/fstab.qcom
TARGET_RECOVERY_UI_MARGIN_HEIGHT := 43

# Security patch level
BOOT_SECURITY_PATCH := 2026-05-01
VENDOR_SECURITY_PATCH := $(BOOT_SECURITY_PATCH)

# Verified Boot
BOARD_AVB_ROLLBACK_INDEX := 26
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX := 26

# Inherit from the proprietary version
include vendor/motorola/fogona/BoardConfigVendor.mk
