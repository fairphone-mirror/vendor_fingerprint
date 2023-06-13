LOCAL_PATH := vendor/fingerprint/focaltech

FF_FP_ROOT := $(LOCAL_PATH)

include $(FF_FP_ROOT)/products/focaltechConfig.mk

ifeq ($(strip $(FOCALTECH_FP_SUPPORT)),yes)

PRODUCT_PACKAGES += \
    android.hardware.biometrics.fingerprint@2.1-service

#PRODUCT_COPY_FILES += \
#    frameworks/native/data/etc/android.hardware.fingerprint.xml:vendor/etc/permissions/android.hardware.fingerprint.xml

ifeq ($(strip $(FOCALTECH_FP_CA_BITS)),32)
PRODUCT_COPY_FILES += $(FF_FP_ROOT)/libfingerprint.default.so:vendor/lib/hw/fingerprint.default.so
endif
ifeq ($(strip $(FOCALTECH_FP_CA_BITS)),64)
PRODUCT_COPY_FILES += $(FF_FP_ROOT)/libfingerprint.default.so:vendor/lib64/hw/fingerprint.default.so
endif

ifeq ($(strip $(FOCALTECH_FP_TEST_SUPPORT)),yes)
PRODUCT_COPY_FILES += $(FF_FP_ROOT)/vendor.focaltech.hardware.biometrics.fingerprint@1.0-service:vendor/bin/hw/vendor.focaltech.hardware.biometrics.fingerprint@1.0-service
PRODUCT_COPY_FILES += $(FF_FP_ROOT)/vendor.focaltech.hardware.biometrics.fingerprint@1.0-service.rc:vendor/etc/init/vendor.focaltech.hardware.biometrics.fingerprint@1.0-service.rc
endif

$(warning “fingerprint in ca”)
endif
