#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

TARGET_LINUX_KERNEL_VERSION := 5.15

TARGET_SOC_BASE := s5e8835

# Acryl
BOARD_LIBACRYL_DEFAULT_SCALER := mscl_votf

# Codec2
BOARD_HDR_DYNAMIC_META_LIB := librechdr10plus.plugin.so
BOARD_SUPPORT_MFC_ENC_BT2020 := true
BOARD_SUPPORT_MFC_ENC_RGB := true
BOARD_USE_CSC_FILTER := true
BOARD_USE_FLEXIBLE_P010 := true
BOARD_USE_FULL_ST2094_40 := true
BOARD_USE_HDR10PLUS_STAT_ENC := true

# Gralloc
BOARD_GPU_SUPPORT_AFBC_BASIC := true
BOARD_GRALLOC_DPU_SUPPORT_1010102_AFBC := true
BOARD_GRALLOC_INIT_AFBC := true
BOARD_GRALLOC_PRODUCT_VENDOR_VERSION := true
BOARD_USES_EXYNOS_GRALLOC_VERSION := 4

# HWC
BOARD_LIBHDR10P_META_PLUGIN ?= //vendor/samsung/a54x:libhdr10p_meta_plugin_default
BOARD_LIBHDR_PLUGIN := //hardware/samsung_slsi-linaro/exynos:libhdr_plugin
BOARD_LIBHDR_META_PLUGIN ?= //vendor/samsung/a54x:vendor.samsung.libcolor.custom
BOARD_USES_DEFAULT_LIBHDR_HEADER := true
BOARD_USES_DISPLAY_COLOR_INTERFACE := true
BOARD_USES_VIRTUAL_DISPLAY := true
HWC_SUPPORT_COLOR_TRANSFORM := true
TARGET_USES_DISPLAY_RENDER_INTENTS := true

# Misc
BOARD_SBWC_WRAPPER_PRIORITY := mscl

include hardware/samsung_slsi-linaro/config/BoardConfigCommon.mk
