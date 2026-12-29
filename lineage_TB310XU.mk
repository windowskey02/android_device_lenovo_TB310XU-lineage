#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)

# Inherit some common Lineage stuff (LTE tablet, NOT wifionly — installs apns-conf.xml).
$(call inherit-product, vendor/lineage/config/common_full_tablet.mk)

# Enable telephony for LTE variant (TB310XU)
$(call inherit-product, $(SRC_TARGET_DIR)/product/telephony_vendor.mk)

# Inherit from TB310XU device
$(call inherit-product, device/lenovo/TB310XU/device.mk)

PRODUCT_NAME := lineage_TB310XU
PRODUCT_DEVICE := TB310XU
PRODUCT_MANUFACTURER := LENOVO
PRODUCT_BRAND := Lenovo
PRODUCT_MODEL := TB310XU

PRODUCT_GMS_CLIENTID_BASE := android-lenovo

TARGET_VENDOR_PRODUCT_NAME := TB310XU
TARGET_VENDOR_DEVICE_NAME := TB310XU

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="TB310XU_EEA-user 13 TP1A.220624.014 S000916_260105_ROW release-keys" \
    BuildFingerprint="Lenovo/TB310XU_EEA/TB310XU:13/TP1A.220624.014/S000916_260105_ROW:user/release-keys" \
    DeviceName=TB310XU \
    SystemDevice=TB310XU \
    SystemName=TB310XU_EEA
