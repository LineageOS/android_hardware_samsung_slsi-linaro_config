#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

TARGET_LINUX_KERNEL_VERSION := 4.19

TARGET_SOC_BASE := exynos9830

# Acryl
BOARD_LIBACRYL_DEFAULT_COMPOSITOR := fimg2d_L16FSBWC
BOARD_LIBACRYL_DEFAULT_SCALER := mscl_sbwc
BOARD_LIBACRYL_DEFAULT_BLTER := fimg2d_9810_blter
BOARD_LIBACRYL_G2D9810_HDR_PLUGIN := libacryl_plugin_slsi_hdr10

# Codec2
BOARD_USE_CSC_FILTER := true

# Gralloc
BOARD_GPU_SUPPORT_AFBC_BASIC := true
BOARD_GRALLOC_INIT_AFBC := true
BOARD_GRALLOC4_LEGACY_V3_HANDLE := true
BOARD_USES_ALIGN_RESTRICTION := true
BOARD_USES_EXYNOS_GRALLOC_VERSION := 4
BOARD_USES_GRALLOC_ION_SYNC := true

# HWC
BOARD_USES_VIRTUAL_DISPLAY := true

# Libhwjpeg
$(call soong_config_set,libhwjpeg,HWJPEG_ANDROID_VERSION,11)

# Scaler
BOARD_USES_SCALER_M2M1SHOT := true

include hardware/samsung_slsi-linaro/config/BoardConfigCommon.mk
