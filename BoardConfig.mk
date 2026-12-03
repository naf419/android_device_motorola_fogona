#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from sm6225-common
#TODO: use switch that is easier to set
TARGET_KERNEL_VERSION := 5.15
include device/motorola/sm6225-common/BoardConfigCommon.mk

DEVICE_PATH := device/motorola/fogona

# Audio
AUDIO_FEATURE_ENABLED_DLKM := true
AUDIO_FEATURE_ENABLED_DTS_EAGLE := false
AUDIO_FEATURE_ENABLED_GEF_SUPPORT := true
AUDIO_FEATURE_ENABLED_HW_ACCELERATED_EFFECTS := false
AUDIO_FEATURE_ENABLED_INSTANCE_ID := true
AUDIO_FEATURE_ENABLED_PAL_HIDL := true
AUDIO_FEATURE_ENABLED_PROXY_DEVICE := true
AUDIO_FEATURE_ENABLED_EC_REF_CAPTURE := true
BOARD_SUPPORTS_OPENSOURCE_STHAL := true
TARGET_USES_QCOM_MM_AUDIO := true
$(call soong_config_set,android_hardware_audio,run_64bit,true)

# Boot
BOARD_BOOT_HEADER_VERSION := 4
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOT_HEADER_VERSION)
BOARD_INIT_BOOT_HEADER_VERSION := 4
BOARD_MKBOOTIMG_INIT_ARGS += --header_version $(BOARD_INIT_BOOT_HEADER_VERSION)

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME := fogona

# DTB / DTBO
BOARD_USES_QCOM_MERGE_DTBS_SCRIPT := true
TARGET_NEEDS_DTBOIMAGE := true
TARGET_MERGE_DTBS_WILDCARD ?= khaje-moto-base-cnss*

# Fstab
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/init/fstab.recovery
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/init/fstab.qcom:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/first_stage_ramdisk/fstab.qcom \
    $(DEVICE_PATH)/init/fstab.qcom:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.qcom

# HIDL
ODM_MANIFEST_SKUS += b
ODM_MANIFEST_B_FILES := $(DEVICE_PATH)/sku/manifest_b.xml


# Kernel
BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_PAGESIZE := 4096
BOARD_RAMDISK_USE_LZ4 := true
TARGET_KERNEL_CONFIG := gki_defconfig vendor/bengal_GKI.config vendor/ext_config/moto-bengal.config vendor/ext_config/moto-bengal-fogona.config
TARGET_KERNEL_SOURCE := kernel/motorola/sm8550
BOARD_KERNEL_IMAGE_NAME := Image
KERNEL_LTO := thin
BOARD_KERNEL_CMDLINE += printk.devkmsg=on printk.always_kmsg_dump=1 loglevel=7
BOARD_BOOTCONFIG := 
    androidboot.hardware=qcom \
    androidboot.usbcontroller=4e00000.dwc3 \
    androidboot.memcg=1 \
    androidboot.load_modules_parallel=true
BOARD_KERNEL_CMDLINE := \
    video=vfb:640x400,bpp=32,memsize=3072000 \
    firmware_class.path=/vendor/firmware_mnt/image \
    mem.enable_mglru=1

# Kernel modules
TARGET_KERNEL_EXT_MODULE_ROOT := kernel/motorola/sm8550-modules
BOARD_USES_GENERIC_KERNEL_IMAGE := true
TARGET_HAS_GENERIC_KERNEL_HEADERS := true
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(strip $(shell cat $(DEVICE_PATH)/modules.load))
BOARD_VENDOR_KERNEL_MODULES_BLOCKLIST_FILE := $(DEVICE_PATH)/modules.blocklist
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(strip $(shell cat $(DEVICE_PATH)/modules.load.vendor_boot))
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_BLOCKLIST_FILE := $(DEVICE_PATH)/modules.blocklist
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(strip $(shell cat $(DEVICE_PATH)/modules.load.recovery))
BOOT_KERNEL_MODULES := $(strip $(shell cat $(DEVICE_PATH)/modules.load $(DEVICE_PATH)/modules.load.vendor_boot))
TARGET_KERNEL_EXT_MODULES := \
    qcom/opensource/mmrm-driver \
    qcom/opensource/mm-drivers/hw_fence \
    qcom/opensource/mm-drivers/msm_ext_display \
    qcom/opensource/mm-drivers/sync_fence \
    qcom/opensource/audio-kernel-fogona \
    qcom/opensource/camera-kernel-fogona \
    qcom/opensource/dataipa/drivers/platform/msm \
    qcom/opensource/datarmnet/core \
    qcom/opensource/datarmnet-ext/aps \
    qcom/opensource/datarmnet-ext/offload \
    qcom/opensource/datarmnet-ext/shs \
    qcom/opensource/datarmnet-ext/perf \
    qcom/opensource/datarmnet-ext/perf_tether \
    qcom/opensource/datarmnet-ext/sch \
    qcom/opensource/datarmnet-ext/wlan \
    qcom/opensource/securemsm-kernel \
    qcom/opensource/display-drivers-fogona/msm \
    qcom/opensource/video-driver-fogona \
    qcom/opensource/graphics-kernel \
    qcom/opensource/bt-kernel \
    qcom/opensource/wlan-fogona/platform \
    qcom/opensource/wlan-fogona/qcacld-3.0 \
    nxp/opensource/driver \
    motorola/drivers/sensors \
    motorola/drivers/input/misc/chipone_fps_mmi_v1 \
    motorola/drivers/input/misc/fpc_fps_mmi \
    motorola/drivers/input/misc/goodix_fod_mmi \
    motorola/drivers/input/misc/qpnp_power_on_mmi \
    motorola/drivers/input/touchscreen/chipone_tddi_v2_mmi \
    motorola/drivers/input/touchscreen/touchscreen_mmi \
    motorola/drivers/input/touchscreen/ilitek_v3_mmi \
    motorola/drivers/input/touchscreen/nova_0flash_mmi \
    motorola/drivers/mmi_annotate \
    motorola/drivers/mmi_info \
    motorola/drivers/mmi_relay \
    motorola/drivers/misc/utag \
    motorola/drivers/misc/aw9610x \
    motorola/drivers/misc/mmi_sys_temp \
    motorola/drivers/misc/ldo_vibrator_mmi \
    motorola/drivers/misc/sx937x_multi \
    motorola/drivers/misc/sx933x \
    motorola/drivers/misc/tps61280a \
    motorola/drivers/moto_f_usbnet \
    motorola/drivers/moto_sched \
    motorola/drivers/nfc/st21nfc \
    motorola/drivers/power/mmi_discrete_charger \
    motorola/drivers/power/bq2589x_chg_mmi \
    motorola/drivers/power/cw2217b_fg_mmi \
    motorola/drivers/power/bm_adsp_ulog \
    motorola/drivers/power/mmi_charger \
    motorola/drivers/power/qti_glink_charger \
    motorola/drivers/power/qpnp_adaptive_charge \
    motorola/drivers/power/rt9426a_fg_mmi \
    motorola/drivers/power/mmi_lpd_mitigate \
    motorola/drivers/power/sgm4154x_chg_mmi \
    motorola/drivers/power/sm5602_fg_mmi \
    motorola/drivers/power/wakeup_sources \
    motorola/drivers/regulator/wl2868c \
    motorola/drivers/usb/typec/adapter_class \
    motorola/drivers/usb/typec/mmi_tcpc \
    motorola/drivers/watchdogtest

# Metadata
BOARD_ROOT_EXTRA_FOLDERS := metadata

# Partitions
BOARD_INIT_BOOT_IMAGE_PARTITION_SIZE := 8388608
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 100663296
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 104857600
BOARD_SUPER_PARTITION_SIZE := 6710886400
BOARD_MOTO_DYNAMIC_PARTITIONS_PARTITION_LIST += system_dlkm vendor_dlkm
BOARD_MOTO_DYNAMIC_PARTITIONS_SIZE := 6706692096 # BOARD_SUPER_PARTITION_SIZE - 4MB
BOARD_EXCLUDE_KERNEL_FROM_RECOVERY_IMAGE := true

BOARD_USES_SYSTEM_DLKMIMAGE := true
BOARD_USES_VENDOR_DLKMIMAGE := true
TARGET_COPY_OUT_SYSTEM_DLKM := system_dlkm
BOARD_SYSTEM_DLKMIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_COPY_OUT_VENDOR_DLKM := vendor_dlkm
BOARD_VENDOR_DLKMIMAGE_FILE_SYSTEM_TYPE := ext4

# Properties
TARGET_VENDOR_PROP := $(DEVICE_PATH)/vendor.prop

# Recovery
BOARD_USES_FULL_RECOVERY_IMAGE := true
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs

# SELinux
include device/lineage/sepolicy/libperfmgr/sepolicy.mk
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor
PRODUCT_PRIVATE_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/private
PRODUCT_PUBLIC_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/public

# Verified Boot
BOARD_MOVE_GSI_AVB_KEYS_TO_VENDOR_BOOT := true
BOARD_AVB_ROLLBACK_INDEX := 24

# Inherit the proprietary files
include vendor/motorola/fogona/BoardConfigVendor.mk
