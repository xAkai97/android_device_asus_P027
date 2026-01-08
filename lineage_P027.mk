$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, device/asus/P027/device.mk)

PRODUCT_NAME := lineage_P027
PRODUCT_DEVICE := P027
PRODUCT_BRAND := asus
PRODUCT_MODEL := P027
PRODUCT_MANUFACTURER := asus

# Call the vendor blobs
$(call inherit-product, vendor/asus/P027/P027-vendor.mk)
