#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from device
$(call inherit-product, device/motorola/fogona/device.mk)

# Inherit some common LineageOS stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Device identifier. This must come after all inclusions.
PRODUCT_NAME := lineage_fogona
PRODUCT_DEVICE := fogona
PRODUCT_BRAND := motorola
PRODUCT_MODEL := moto g play (2024)
PRODUCT_MANUFACTURER := motorola

PRODUCT_GMS_CLIENTID_BASE := android-motorola

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="fogona-user 13 U1TFS34.100-35-14-1-16 477a96 release-keys" \
    BuildFingerprint=motorola/fogona/fogona:13/U1TFS34.100-35-14-1-16/477a96:user/release-keys \
    DeviceProduct=fogona_retail
