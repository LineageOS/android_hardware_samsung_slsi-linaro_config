#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

$(call soong_config_set,arm_gralloc,gralloc_version,four)

ifeq ($(BOARD_GPU_SUPPORT_AFBC_BASIC), true)
$(call soong_config_set_bool,arm_gralloc,mali_gpu_support_afbc_basic,true)
endif

ifeq ($(BOARD_GPU_SUPPORT_AFBC_SPLITBLK), true)
$(call soong_config_set_bool,arm_gralloc,mali_gpu_support_afbc_splitblk,true)
endif

ifeq ($(BOARD_GPU_SUPPORT_AFBC_WIDEBLK), true)
$(call soong_config_set_bool,arm_gralloc,mali_gpu_support_afbc_wideblk,true)
endif

ifeq ($(BOARD_GPU_SUPPORT_AFBC_TILED_HEADERS), true)
$(call soong_config_set_bool,arm_gralloc,mali_gpu_support_afbc_tiled_headers,true)
endif

ifeq ($(BOARD_GPU_SUPPORT_AFBC_YUV_WRITE), true)
$(call soong_config_set_bool,arm_gralloc,mali_gpu_support_afbc_yuv_write,true)
endif

# The DPU cannot decode AFBC; keep buffers it reads linear
ifeq ($(BOARD_GRALLOC_DPU_NO_AFBC), true)
$(call soong_config_set_bool,arm_gralloc,dpu_no_afbc,true)
endif

ifeq ($(BOARD_GRALLOC_DPU_SUPPORT_1010102_AFBC), true)
$(call soong_config_set_bool,arm_gralloc,dpu_support_1010102_afbc,true)
endif

ifeq ($(BOARD_GRALLOC_INIT_AFBC), true)
$(call soong_config_set_bool,arm_gralloc,gralloc_init_afbc,true)
endif

ifeq ($(BOARD_GRALLOC_NO_EXTERNAL_AFBC), true)
$(call soong_config_set_bool,arm_gralloc,gralloc_arm_no_external_afbc,true)
endif

ifeq ($(BOARD_USES_EXYNOS_AFBC_FEATURE), true)
$(call soong_config_set_bool,arm_gralloc,uses_exynos_afbc_feature,true)
endif

ifeq ($(BOARD_USES_EXYNOS_DATASPACE_FEATURE), true)
$(call soong_config_set_bool,arm_gralloc,uses_exynos_dataspace_feature,true)
endif

ifeq ($(BOARD_USES_GRALLOC_ION_SYNC), true)
$(call soong_config_set_bool,arm_gralloc,gralloc_ion_sync_on_lock,true)
endif

ifneq ($(BOARD_EXYNOS_S10B_FORMAT_ALIGN),)
$(call soong_config_set,arm_gralloc,exynos_s10b_format_align,$(BOARD_EXYNOS_S10B_FORMAT_ALIGN))
endif

ifeq ($(BOARD_USES_ALIGN_RESTRICTION), true)
$(call soong_config_set_bool,arm_gralloc,uses_align_restriction,true)
endif

ifeq ($(BOARD_USES_MFC_CHROMA_VALIGN), true)
$(call soong_config_set_bool,arm_gralloc,mfc_chroma_valign,true)
endif

# Prebuilt vendor blobs that read the buffer handle directly still expect the
# gralloc3 private_handle_t layout (older Exynos SoCs, e.g. exynos9820).
ifeq ($(BOARD_GRALLOC4_LEGACY_V3_HANDLE), true)
$(call soong_config_set_bool,arm_gralloc,gralloc3_compat_handle,true)
endif
