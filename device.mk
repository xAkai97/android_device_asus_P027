# Inherit from the proprietary versioning (The Glue)
$(call inherit-product, vendor/asus/P027/P027-vendor.mk)

# Inherit from common tablet configuration
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)

# Graphics - This tells the OS to use the drivers we pulled
PRODUCT_PACKAGES += \
    gralloc.mt8173.img \
    libGLESv1_CM_mtk \
    libGLESv2_mtk \
    libion_mtk

# MediaTek Common Libraries
PRODUCT_PACKAGES += \
    libxlog

# Audio - Essential for the tablet to boot past the animation
PRODUCT_PACKAGES += \
    audio.primary.mt8173

# Screen Settings for ZenPad 3S 10 (High Res 2048x1536)
PRODUCT_PROPERTY_OVERRIDES += \
    ro.sf.lcd_density=320 \
    ro.opengles.version=196608 \
    persist.demo.hdmirotates=0

# MediaTek Platform Details
PRODUCT_PROPERTY_OVERRIDES += \
    ro.mediatek.platform=MT8173 \
    ro.hardware=mt8173 \
    ro.opengles.version=196608 \
    wifi.interface=wlan0

# Hardware Permissions (Tells Android what the tablet has)
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.jazzhand.xml:system/etc/permissions/android.hardware.touchscreen.multitouch.jazzhand.xml \
    frameworks/native/data/etc/android.hardware.wifi.xml:system/etc/permissions/android.hardware.wifi.xml \
    frameworks/native/data/etc/android.hardware.sensor.accelerometer.xml:system/etc/permissions/android.hardware.sensor.accelerometer.xml

# Device Characteristics
PRODUCT_CHARACTERISTICS := tablet

# Hardware Manifest (VINTF)

# Media Configuration
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/configs/media_codecs.xml:system/etc/media_codecs.xml \
    $(DEVICE_PATH)/configs/audio_policy.conf:system/etc/audio_policy.conf

# Rootdir / Init Scripts (The "Brain" of the boot process)
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/rootdir/fstab.P027:root/fstab.P027 \
    $(DEVICE_PATH)/rootdir/fstab.P027:root/fstab.mt8173 \
    $(DEVICE_PATH)/rootdir/init.P027.rc:root/init.mt8173.rc \
    $(DEVICE_PATH)/rootdir/ueventd.mt8173.rc:root/ueventd.mt8173.rc \
    $(DEVICE_PATH)/rootdir/init.connectivity.rc:root/init.connectivity.rc

# Keylayout (Physical Buttons)
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/keylayout/P027-kpd.kl:system/usr/keylayout/P027-kpd.kl \
    $(DEVICE_PATH)/keylayout/P027-kpd.kl:system/usr/keylayout/mtk-kpd.kl
