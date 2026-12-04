# Automatically generated file. DO NOT MODIFY
#

PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

PRODUCT_PACKAGES += \
    default-atv-permissions.xml \
    gapps.rc \
    google-hiddenapi-package-whitelist.xml \
    google-staged-installer-whitelist.xml \
    google.xml \
    google_atv.xml \
    privapp-permissions-atv-product.xml \
    privapp-permissions-google-product.xml \
    privapp-permissions-google-system.xml \
    privapp-permissions-google-system_ext.xml \
    split-permissions-google.xml

ifeq ($(GMS_VARIANT),gtv)
PRODUCT_PACKAGES += \
    amati_experience.xml \
    default-atv-amati-permissions.xml \
    privapp-permissions-atv-amati-product.xml
endif

PRODUCT_SOONG_NAMESPACES += \
    vendor/gapps_tv/overlay \
    vendor/gapps_tv/overlay-gtv

ifeq ($(GMS_VARIANT),gtv)
PRODUCT_PACKAGES += \
    ConnectivityOverlayTV \
    GTVSConfigOverlayX \
    GTVSSettingsProviderOverlayX \
    TvSettingsFeatureStringsOverlay \
    TvSettingsGmsResOverlay \
    TvSettingsGoogleResOverlay \
    TvSettingsTwoPanel \
    TvSettingsVendorResOverlay \
    com.android.libraries.tv.tvsystem
endif

ifneq ($(GMS_VARIANT),gtv)
PRODUCT_PACKAGES += \
    ATVOverlay
endif
