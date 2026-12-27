#
# SPDX-FileCopyrightText: Paranoid Android
# SPDX-License-Identifier: Apache-2.0
#

PRODUCT_SOONG_NAMESPACES += \
    device/qcom/common/vendor/overlay

# Overlays
PRODUCT_PACKAGES += \
    BluetoothResTarget_$(TARGET_BOARD_PLATFORM) \
    FrameworksResTarget_$(TARGET_BOARD_PLATFORM) \
    SecureElementResTarget_$(TARGET_BOARD_PLATFORM) \
    WifiResTarget_$(TARGET_BOARD_PLATFORM) \
    WifiResTarget_spf_$(TARGET_BOARD_PLATFORM)

ifneq ($(TARGET_USES_AOSP_OVERLAY_TARGETS),true)
PRODUCT_PACKAGES += \
    WifiResTargetMainline_$(TARGET_BOARD_PLATFORM) \
    WifiResTargetMainline_spf_$(TARGET_BOARD_PLATFORM)
endif

ifeq ($(TARGET_BOARD_PLATFORM),lahaina)
PRODUCT_PACKAGES += WifiResTarget_yupik_iot
ifneq ($(TARGET_USES_AOSP_OVERLAY_TARGETS),true)
PRODUCT_PACKAGES += WifiResTargetMainline_yupik_iot
endif
endif

ifeq ($(TARGET_BOARD_PLATFORM),taro)
PRODUCT_PACKAGES += \
    WifiResTarget_cape \
    WifiResTarget_ukee
ifneq ($(TARGET_USES_AOSP_OVERLAY_TARGETS),true)
PRODUCT_PACKAGES += \
    WifiResTargetMainline_cape \
    WifiResTargetMainline_ukee
endif
endif
