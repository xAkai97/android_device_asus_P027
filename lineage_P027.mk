# Inherit from those core Android files
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from the LineageOS common configuration
$(call inherit-product, vendor/lineage/config/common_full_tablet_wifionly.mk)

# Inherit from the P027 device configuration
$(call inherit-product, device/asus/P027/device.mk)

# Device Identity
PRODUCT_DEVICE := P027
PRODUCT_NAME := lineage_P027
PRODUCT_BRAND := asus
PRODUCT_MODEL := ZenPad 3S 10
PRODUCT_MANUFACTURER := asus
