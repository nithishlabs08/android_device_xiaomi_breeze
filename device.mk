#
# Copyright (C) 2026 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/xiaomi/breeze

# Dynamic partitions & Virtual A/B
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota.mk)
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_VIRTUAL_AB_OTA := true
PRODUCT_FULL_TREBLE_OVERRIDE := true
PRODUCT_CHECK_PREBUILT_MAX_PAGE_SIZE := false
PRODUCT_SHIPPING_API_LEVEL := 34

# A/B
AB_OTA_POSTINSTALL_CONFIG += \
    RUN_POSTINSTALL_system=true \
    POSTINSTALL_PATH_system=system/bin/otapreopt_script \
    FILESYSTEM_TYPE_system=ext4 \
    POSTINSTALL_OPTIONAL_system=true

# Update engine, A/B & QCOM decryption tools
PRODUCT_PACKAGES += \
    otapreopt_script \
    cppreopts.sh \
    update_engine \
    update_verifier \
    update_engine_sideload \
    qcom_decrypt \
    qcom_decrypt_fbe

# Touchscreen firmware, flashlight kernel module, twrp.flags, and crypto HAL blobs for recovery
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/twrp.flags:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/twrp.flags \
    $(LOCAL_PATH)/prebuilt/firmware/novatek_ts_fw.bin:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/firmware/novatek_ts_fw.bin \
    $(LOCAL_PATH)/prebuilt/firmware/novatek_ts_mp.bin:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/firmware/novatek_ts_mp.bin \
    $(LOCAL_PATH)/prebuilt/firmware/novatek_ts_fw.bin:$(TARGET_COPY_OUT_RECOVERY)/root/lib/firmware/novatek_ts_fw.bin \
    $(LOCAL_PATH)/prebuilt/firmware/novatek_ts_mp.bin:$(TARGET_COPY_OUT_RECOVERY)/root/lib/firmware/novatek_ts_mp.bin \
    $(LOCAL_PATH)/prebuilt/firmware/focaltech_ts_fw_huaxing.bin:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/firmware/focaltech_ts_fw_huaxing.bin \
    $(LOCAL_PATH)/prebuilt/firmware/focaltech_mp_fw_huaxin.ini:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/firmware/focaltech_mp_fw_huaxin.ini \
    $(LOCAL_PATH)/prebuilt/firmware/focaltech_ts_fw_huaxing.bin:$(TARGET_COPY_OUT_RECOVERY)/root/lib/firmware/focaltech_ts_fw_huaxing.bin \
    $(LOCAL_PATH)/prebuilt/firmware/focaltech_mp_fw_huaxin.ini:$(TARGET_COPY_OUT_RECOVERY)/root/lib/firmware/focaltech_mp_fw_huaxin.ini \
    $(LOCAL_PATH)/prebuilt/modules/camera.ko:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/modules/camera.ko \
    $(LOCAL_PATH)/prebuilt/modules/5.10/miev.ko:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/modules/5.10/miev.ko \
    $(LOCAL_PATH)/prebuilt/modules/5.10/hqsys_pcba.ko:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/modules/5.10/hqsys_pcba.ko \
    $(LOCAL_PATH)/prebuilt/modules/5.10/hqsysfs.ko:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/modules/5.10/hqsysfs.ko \
    $(LOCAL_PATH)/prebuilt/modules/5.10/xiaomi_panel_notifier.ko:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/modules/5.10/xiaomi_panel_notifier.ko \
    $(LOCAL_PATH)/prebuilt/modules/5.10/xiaomi_touch_notifier.ko:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/modules/5.10/xiaomi_touch_notifier.ko \
    $(LOCAL_PATH)/prebuilt/modules/5.10/xiaomi_usb_touch_notifier.ko:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/modules/5.10/xiaomi_usb_touch_notifier.ko \
    $(LOCAL_PATH)/prebuilt/modules/5.10/xiaomi_headset_touch_notifier.ko:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/modules/5.10/xiaomi_headset_touch_notifier.ko \
    $(LOCAL_PATH)/prebuilt/modules/5.10/xiaomi_touch.ko:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/modules/5.10/xiaomi_touch.ko \
    $(LOCAL_PATH)/prebuilt/modules/5.10/nvt_36672c.ko:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/modules/5.10/nvt_36672c.ko \
    $(LOCAL_PATH)/prebuilt/modules/5.10/fts_8725.ko:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/modules/5.10/fts_8725.ko \
    $(LOCAL_PATH)/prebuilt/modules/6.6/xiaomi_panel_notifier.ko:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/modules/6.6/xiaomi_panel_notifier.ko \
    $(LOCAL_PATH)/prebuilt/modules/6.6/xiaomi_touch_notifier.ko:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/modules/6.6/xiaomi_touch_notifier.ko \
    $(LOCAL_PATH)/prebuilt/modules/6.6/xiaomi_usb_touch_notifier.ko:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/modules/6.6/xiaomi_usb_touch_notifier.ko \
    $(LOCAL_PATH)/prebuilt/modules/6.6/xiaomi_headset_touch_notifier.ko:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/modules/6.6/xiaomi_headset_touch_notifier.ko \
    $(LOCAL_PATH)/prebuilt/modules/6.6/xiaomi_touch.ko:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/modules/6.6/xiaomi_touch.ko \
    $(LOCAL_PATH)/prebuilt/modules/6.6/nvt_36672c_n19.ko:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/modules/6.6/nvt_36672c_n19.ko \
    $(LOCAL_PATH)/prebuilt/modules/6.6/fts_8725.ko:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/modules/6.6/fts_8725.ko \
    $(LOCAL_PATH)/prebuilt/modules/6.6/fox_flash.ko:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib/modules/6.6/fox_flash.ko \
    $(LOCAL_PATH)/recovery/root/system/bin/load_touch.sh:$(TARGET_COPY_OUT_RECOVERY)/root/system/bin/load_touch.sh \
    $(LOCAL_PATH)/recovery/root/system/bin/setup_hw.sh:$(TARGET_COPY_OUT_RECOVERY)/root/system/bin/setup_hw.sh \
    $(LOCAL_PATH)/recovery/root/system/etc/task_profiles.json:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/task_profiles.json \
    $(LOCAL_PATH)/recovery/root/system/bin/prepdecrypt.sh:$(TARGET_COPY_OUT_RECOVERY)/root/system/bin/prepdecrypt.sh \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/etc/gpfspath_oem_config.xml:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/etc/gpfspath_oem_config.xml \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/etc/ueventd.rc:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/etc/ueventd.rc \
    $(LOCAL_PATH)/prebuilt/crypto/system/etc/vintf/manifest.xml:$(TARGET_COPY_OUT_RECOVERY)/root/system/etc/vintf/manifest.xml \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/etc/vintf/manifest.xml:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/etc/vintf/manifest.xml \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/etc/vintf/manifest/android.hardware.keymaster@4.1-qti.xml:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/etc/vintf/manifest/android.hardware.keymaster@4.1-qti.xml \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libqtikeymint.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libqtikeymint.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libqtikeymint.so:$(TARGET_COPY_OUT_RECOVERY)/root/system/lib64/libqtikeymint.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/android.hardware.security.keymint-V1-ndk_platform.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/android.hardware.security.keymint-V1-ndk_platform.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/android.hardware.security.keymint-V1-ndk_platform.so:$(TARGET_COPY_OUT_RECOVERY)/root/system/lib64/android.hardware.security.keymint-V1-ndk_platform.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/android.hardware.security.secureclock-V1-ndk_platform.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/android.hardware.security.secureclock-V1-ndk_platform.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/android.hardware.security.secureclock-V1-ndk_platform.so:$(TARGET_COPY_OUT_RECOVERY)/root/system/lib64/android.hardware.security.secureclock-V1-ndk_platform.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/android.hardware.security.sharedsecret-V1-ndk_platform.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/android.hardware.security.sharedsecret-V1-ndk_platform.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/android.hardware.security.sharedsecret-V1-ndk_platform.so:$(TARGET_COPY_OUT_RECOVERY)/root/system/lib64/android.hardware.security.sharedsecret-V1-ndk_platform.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libkeymasterdeviceutils.so:$(TARGET_COPY_OUT_RECOVERY)/root/system/lib64/libkeymasterdeviceutils.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libkeymasterutils.so:$(TARGET_COPY_OUT_RECOVERY)/root/system/lib64/libkeymasterutils.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libqcbor.so:$(TARGET_COPY_OUT_RECOVERY)/root/system/lib64/libqcbor.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libQSEEComAPI.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libQSEEComAPI.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libdiag.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libdiag.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libdrmfs.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libdrmfs.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libdrmtime.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libdrmtime.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libtime_genoff.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libtime_genoff.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/librpmb.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/librpmb.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libssd.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libssd.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libqisl.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libqisl.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libGPreqcancel.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libGPreqcancel.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libGPreqcancel_svc.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libGPreqcancel_svc.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libkeymasterdeviceutils.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libkeymasterdeviceutils.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libkeymasterutils.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libkeymasterutils.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libkeymasterprovision.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libkeymasterprovision.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libqtikeymaster4.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libqtikeymaster4.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libqcbor.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libqcbor.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/vendor.qti.hardware.qseecom@1.0.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/vendor.qti.hardware.qseecom@1.0.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/hw/android.hardware.gatekeeper@1.0-impl-qti.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/hw/android.hardware.gatekeeper@1.0-impl-qti.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/hw/vendor.qti.hardware.qseecom@1.0-impl.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/hw/vendor.qti.hardware.qseecom@1.0-impl.so \
    $(LOCAL_PATH)/recovery/root/system/bin/vendor.qti.hardware.qteeconnector@1.0-service:$(TARGET_COPY_OUT_RECOVERY)/root/system/bin/vendor.qti.hardware.qteeconnector@1.0-service \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/etc/init/android.hardware.security.keymint-service-qti.rc:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/etc/init/android.hardware.security.keymint-service-qti.rc \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/etc/init/vendor.qti.hardware.qteeconnector@1.0-service.rc:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/etc/init/vendor.qti.hardware.qteeconnector@1.0-service.rc \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/etc/vintf/manifest/android.hardware.boot@1.2.xml:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/etc/vintf/manifest/android.hardware.boot@1.2.xml \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/etc/vintf/manifest/android.hardware.security.keymint-service-qti.xml:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/etc/vintf/manifest/android.hardware.security.keymint-service-qti.xml \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/vendor.qti.hardware.qteeconnector@1.0.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/vendor.qti.hardware.qteeconnector@1.0.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libQTEEConnector_vendor.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libQTEEConnector_vendor.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libQTEEConnector_listener.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libQTEEConnector_listener.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libminkdescriptor.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libminkdescriptor.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libminksocket_vendor.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libminksocket_vendor.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libGPQTEEC_vendor.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libGPQTEEC_vendor.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/hw/vendor.qti.hardware.qteeconnector@1.0-impl.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/hw/vendor.qti.hardware.qteeconnector@1.0-impl.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/hw/android.hardware.boot@1.0-impl-1.2-qti.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/hw/android.hardware.boot@1.0-impl-1.2-qti.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/libboot_control_qti.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/libboot_control_qti.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/librecovery_updater.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/librecovery_updater.so \
    $(LOCAL_PATH)/prebuilt/crypto/vendor/lib64/librecovery_updater_msm.so:$(TARGET_COPY_OUT_RECOVERY)/root/vendor/lib64/librecovery_updater_msm.so
