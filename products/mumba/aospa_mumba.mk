#
# Copyright (C) 2026 The PenguinOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifeq (aospa_mumba,$(TARGET_PRODUCT))

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from the mumba device.
$(call inherit-product, device/motorola/mumba/device.mk)

# Platform
TARGET_BOARD_PLATFORM := parrot
TARGET_KERNEL_VERSION := 6.6
TARGET_USES_KERNEL_PLATFORM := false
TARGET_PROVIDES_POWERHAL := true

# Mumba uses Lineage CAF HALs and Motorola blobs instead of vendor/qcom/common and hardware/qcom/wlan
PRODUCT_SOURCE_ROOT_DIRS += -vendor/qcom/common -hardware/qcom/wlan

# Inherit from the AOSPA configuration.
$(call inherit-product, vendor/aospa/target/product/aospa-target.mk)

PRODUCT_NAME := aospa_mumba
PRODUCT_DEVICE := mumba
PRODUCT_MANUFACTURER := motorola
PRODUCT_BRAND := motorola
PRODUCT_MODEL := motorola moto g57 power

PRODUCT_GMS_CLIENTID_BASE := android-motorola

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="mumba_g-user 17 A171WAAM-A171-ST2.1 933d2 release-keys" \
    BuildFingerprint=motorola/mumba_g/mumba:17/A171WAAM-A171-ST2.1/933d2:user/release-keys \
    DeviceName=mumba \
    DeviceProduct=mumba_g \
    SystemDevice=mumba \
    SystemName=mumba_g

# Boot animation resolution.
TARGET_BOOT_ANIMATION_RES := 1080

endif
