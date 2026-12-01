# SPDX-License-Identifier: Apache-2.0
# Opt-in Qualcomm telephony dependencies; not inherited by generic Cloyuri products.
# Runtime library required by CLO SystemUI, Settings and the QTI phone service.
PRODUCT_PACKAGES += \
    extphonelib \
    extphonelib.xml \
    qti-telephony-utils \
    qti_telephony_utils.xml \
    qti-telephony-hidl-wrapper \
    qti_telephony_hidl_wrapper.xml \
    qti-telephony-utils-prd \
    qti_telephony_utils_prd.xml \
    qti-telephony-hidl-wrapper-prd \
    qti_telephony_hidl_wrapper_prd.xml \
    ims-ext-common \
    ims_ext_common.xml

