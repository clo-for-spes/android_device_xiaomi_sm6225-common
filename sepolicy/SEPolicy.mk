# Copyright (C) 2022 Paranoid Android
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Public Sepolicy
SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += \
    device/xiaomi/sm6225-common/sepolicy/public

# Private Sepolicy
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += \
    device/xiaomi/sm6225-common/sepolicy/private

# QCOM Sepolicy
BOARD_VENDOR_SEPOLICY_DIRS += \
    device/xiaomi/sm6225-common/sepolicy/vendor/qcom

# Xiaomi and (Device specific) Sepolicy
BOARD_VENDOR_SEPOLICY_DIRS += \
    device/xiaomi/sm6225-common/sepolicy/vendor/xiaomi/camera \
    device/xiaomi/sm6225-common/sepolicy/vendor/xiaomi/common \
    device/xiaomi/sm6225-common/sepolicy/vendor/xiaomi/fingerprint \
    device/xiaomi/sm6225-common/sepolicy/vendor/xiaomi/last_kmsg \
    device/xiaomi/sm6225-common/sepolicy/vendor/xiaomi/modem \
    device/xiaomi/sm6225-common/sepolicy/vendor/xiaomi/nfc \
    device/xiaomi/sm6225-common/sepolicy/vendor/xiaomi/power \
    device/xiaomi/sm6225-common/sepolicy/vendor/xiaomi/power_supply \
    device/xiaomi/sm6225-common/sepolicy/vendor/xiaomi/usb

# Both QTI trees label the same Bengal nodes. Keep the full BSP policy
# and add only the extra Penguin rules for this platform.
TARGET_EXCLUDE_QCOM_SEPOLICY := true
include device/qcom/sepolicy_vndr/SEPolicy.mk
include device/qcom/common/sepolicy/SEPolicy.mk
BOARD_VENDOR_SEPOLICY_DIRS := $(filter-out device/qcom/common/sepolicy/qva/vendor/bengal,$(BOARD_VENDOR_SEPOLICY_DIRS))
BOARD_VENDOR_SEPOLICY_DIRS += device/xiaomi/sm6225-common/sepolicy/vendor/bengal
