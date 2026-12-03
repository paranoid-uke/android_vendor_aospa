#
# Copyright (C) 2026 Paranoid Android
#
# SPDX-License-Identifier: Apache-2.0
#

ifeq (aospa_uke,$(TARGET_PRODUCT))

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)

# Inherit from the custom device configuration.
$(call inherit-product, device/xiaomi/uke/device.mk)

# Wi-Fi only tablet
TARGET_NO_TELEPHONY := true

# Inherit from the AOSPA configuration.
$(call inherit-product, vendor/aospa/target/product/aospa-target.mk)

# Boot animation resolution.
TARGET_BOOT_ANIMATION_RES := 2160

PRODUCT_NAME := aospa_uke
PRODUCT_DEVICE := uke
PRODUCT_BRAND := Xiaomi
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_MODEL := 2410CRP4C

PRODUCT_SYSTEM_NAME := uke
PRODUCT_SYSTEM_DEVICE := uke

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="missi-user 17 CP2A.260605.016 17OS4.0.261119.102509169.QCPDGL.S release-keys" \
    BuildFingerprint=Xiaomi/uke_eea/uke:17/CP2A.260605.016/17OS4.0.261119.102509169.QCPDGL.S:user/release-keys \
    DeviceName=$(PRODUCT_SYSTEM_DEVICE) \
    DeviceProduct=$(PRODUCT_SYSTEM_NAME)

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

endif
