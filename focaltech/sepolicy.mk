LOCAL_PATH := vendor/fingerprint/focaltech

FF_FP_ROOT := $(LOCAL_PATH)

include $(FF_FP_ROOT)/products/focaltechConfig.mk

ifeq ($(strip $(FOCALTECH_FP_SUPPORT)),yes)

    BOARD_SEPOLICY_DIRS += $(FF_FP_ROOT)/sepolicy

endif
