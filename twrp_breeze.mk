#
# Copyright (C) 2026 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit TWRP/OrangeFox common config
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit from breeze device
$(call inherit-product, device/xiaomi/breeze/device.mk)

PRODUCT_DEVICE := breeze
PRODUCT_NAME := twrp_breeze
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := Redmi 13 5G
PRODUCT_MANUFACTURER := xiaomi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="breeze-user 14 UKQ1.231003.002 OS3.0.9.0.WNUINXM release-keys"

BUILD_FINGERPRINT := Redmi/breeze/breeze:14/UKQ1.231003.002/OS3.0.9.0.WNUINXM:user/release-keys
