#
# SPDX-FileCopyrightText: Paranoid Android
# SPDX-License-Identifier: Apache-2.0
#

# AIDL / HIDL
SYSTEM_EXT_MANIFEST_FILES += $(QCOM_COMMON_PATH)/system/telephony/atcmdfwd-saidl.xml

# Properties
PRODUCT_SYSTEM_EXT_PROPERTIES += \
    persist.vendor.cne.feature=1 \
    persist.vendor.data.mode=concurrent \
    persist.vendor.dpm.feature=11 \
    persist.vendor.dpm.idletimer.mode=default \
    ril.subscription.types=NV,RUIM \
    ro.telephony.default_network=26,26 \
    ro.telephony.sim_slots.count=2 \
    ro.vendor.use_data_netmgrd=true \
    telephony.active_modems.max_count=2 \
    telephony.lteOnCdmaDevice=1

ifneq ($(TARGET_BUILD_VARIANT),eng)
PRODUCT_SYSTEM_EXT_PROPERTIES += \
    persist.vendor.ims.disableADBLogs=1 \
    persist.vendor.ims.disableDebugLogs=1 \
    persist.vendor.ims.disableIMSLogs=1 \
    persist.vendor.ims.disableQXDMLogs=1
endif

# Keep the generated list intact. Route only its sample tools to debug builds.
-include vendor/qcom/common/system/telephony/telephony-vendor.mk

qti_diag_samples := diag_callback_sample_system diag_dci_sample_system test_diag_system
PRODUCT_PACKAGES_DEBUG := $(PRODUCT_PACKAGES_DEBUG) $(filter $(qti_diag_samples),$(PRODUCT_PACKAGES))
PRODUCT_PACKAGES := $(filter-out $(qti_diag_samples),$(PRODUCT_PACKAGES))
qti_diag_samples :=
