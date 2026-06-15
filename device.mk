# Inherit from the proprietary versioning (The Glue)
$(call inherit-product, vendor/asus/P027/P027-vendor.mk)

# Inherit from common tablet configuration
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)

# Graphics - The proprietary blobs (gralloc and libion) are copied directly 
# via PRODUCT_COPY_FILES in P027-vendor.mk. No module declarations are needed.

# Audio - Essential for the tablet to boot past the animation
PRODUCT_PACKAGES += \
    audio.primary.mt8173

# Screen Settings for ZenPad 3S 10 (High Res 2048x1536)
PRODUCT_PROPERTY_OVERRIDES += \
    ro.sf.lcd_density=320 \
    ro.opengles.version=196608 \
    persist.demo.hdmirotates=0

# Hardware Permissions (Tells Android what the tablet has)
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.jazzhand.xml:system/etc/permissions/android.hardware.touchscreen.multitouch.jazzhand.xml \
    frameworks/native/data/etc/android.hardware.wifi.xml:system/etc/permissions/android.hardware.wifi.xml \
    frameworks/native/data/etc/android.hardware.sensor.accelerometer.xml:system/etc/permissions/android.hardware.sensor.accelerometer.xml

# Device Characteristics
PRODUCT_CHARACTERISTICS := tablet

# Hardware Manifest (VINTF)
DEVICE_MANIFEST_FILE := $(DEVICE_PATH)/manifest.xml

# Graphics Configuration and Fstab
PRODUCT_COPY_FILES += \
    device/asus/P027/egl.cfg:$(TARGET_COPY_OUT_VENDOR)/etc/egl.cfg \
    device/asus/P027/fstab.mt8173:root/fstab.mt8173
