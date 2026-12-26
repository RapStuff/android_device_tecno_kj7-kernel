# SPDX-License-Identifier: Apache-2.0
KJ7_MODULES := $(KJ7_KERNEL_PATH)/modules
KJ7_EARLY_MODULES := $(KJ7_MODULES)/vendor_ramdisk
KJ7_LATE_MODULES := $(KJ7_MODULES)/vendor_dlkm

KJ7_SRCMOD_KO_NAMES := \
	nt37703a_fhdp_dsi_vdo_dsc_tm_tm_120hz_kj7.ko \
	rm69220_fhdp_dsi_vdo_dsc_csot_csot_120hz_kj7.ko \
	st21nfc.ko \
	gt9916_common.ko \
	focaltech_ft3683g.ko

KJ7_LATE_SRCMOD_NAMES := \
	st21nfc.ko \
	gt9916_common.ko \
	focaltech_ft3683g.ko \
	flashlights-aw36515.ko \
	elliptic-ultrasound.ko

ifeq ($(KJ7_BUILD_EXT_MODULES_FROM_SOURCE),true)
KJ7_SRCMOD_OUT := $(PRODUCT_OUT)/obj/KJ7_EXT_MODULES
BOARD_VENDOR_RAMDISK_KERNEL_MODULES := \
	$(filter-out $(addprefix $(KJ7_EARLY_MODULES)/,$(KJ7_SRCMOD_KO_NAMES)),$(sort $(wildcard $(KJ7_EARLY_MODULES)/*.ko))) \
	$(addprefix $(KJ7_SRCMOD_OUT)/,$(KJ7_SRCMOD_KO_NAMES))
BOARD_VENDOR_KERNEL_MODULES := \
	$(filter-out $(addprefix $(KJ7_LATE_MODULES)/,$(KJ7_LATE_SRCMOD_NAMES)),$(sort $(wildcard $(KJ7_LATE_MODULES)/*.ko))) \
	$(addprefix $(KJ7_SRCMOD_OUT)/,$(KJ7_LATE_SRCMOD_NAMES))
else
BOARD_VENDOR_RAMDISK_KERNEL_MODULES := $(sort $(wildcard $(KJ7_EARLY_MODULES)/*.ko))
BOARD_VENDOR_KERNEL_MODULES := $(sort $(wildcard $(KJ7_LATE_MODULES)/*.ko))
endif

BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(strip $(shell cat $(KJ7_EARLY_MODULES)/modules.load))
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(strip $(shell cat $(KJ7_EARLY_MODULES)/modules.load.recovery))
BOARD_DO_NOT_STRIP_VENDOR_RAMDISK_MODULES := true
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(strip $(shell cat $(KJ7_LATE_MODULES)/modules.load))
BOARD_DO_NOT_STRIP_VENDOR_MODULES := true
