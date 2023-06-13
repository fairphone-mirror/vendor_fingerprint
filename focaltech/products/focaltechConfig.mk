ifeq ($(strip $(FOCALTECH_FP_SUPPORT)),)
FOCALTECH_FP_SUPPORT := yes
endif

ifeq ($(strip $(FOCALTECH_FP_SUPPORT)),yes)
    FOCALTECH_FP_TEE_TYPE := qsee
	
    FOCALTECH_FP_CA_BITS := 64

    FOCALTECH_FP_TEST_SUPPORT := yes
endif
