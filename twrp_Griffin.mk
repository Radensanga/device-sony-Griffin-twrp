# Inherit from common AOSP config
$(call inherit-product, build/target/product/core_64_bit.mk)
$(call inherit-product, build/target/product/base.mk)
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit device configuration
$(call inherit-product, device/sony/Griffin/device.mk)

# Device identifier
PRODUCT_DEVICE := Griffin
PRODUCT_NAME := twrp_Griffin
PRODUCT_BRAND := Sony
PRODUCT_MODEL := Xperia 1 (SOV40)
PRODUCT_MANUFACTURER := Sony
PRODUCT_RELEASE_NAME := Griffin

# Security patch matching stock 55.2.C.3.21
PRODUCT_PROPERTY_OVERRIDES += \
    ro.vendor.build.security_patch=2021-10-01

# OrangeFox Specific Flags (Compact < 64MB + Indonesian Support)
OF_MAINTAINER := Radensanga
FOX_AB_DEVICE := 1
FOX_USE_TWRP_RECOVERY_IMAGE_BUILDER := 1
OF_USE_LZMA_COMPRESSION := 1
OF_NO_TREBLE_COMPATIBILITY_CHECK := 1
OF_SKIP_MULTIUSER_FOLDERS_BACKUP := 1
OF_DISABLE_MIUI_SPECIFIC_FEATURES := 1
OF_NO_ADDITIONAL_MIUI_PROPS_CHECK := 1
OF_DELETE_AROMAFM := 1
OF_USE_GREEN_LED := 1
OF_SCREEN_H := 3840
OF_STATUS_H := 120
OF_STATUS_INDENT_LEFT := 64
OF_STATUS_INDENT_RIGHT := 64
OF_CLOCK_POS := 1
OF_ALLOW_DISABLE_NAVBAR := 0
FOX_R11 := 1
