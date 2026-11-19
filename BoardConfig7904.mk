#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Keep the Gralloc 3 defaults used on Exynos 7904.
BOARD_DISABLE_GRALLOC_ION_HANDLE_IMPORT ?= false
BOARD_USES_GRALLOC_7885_WA ?= false

include hardware/samsung_slsi-linaro/config/BoardConfig7885.mk
