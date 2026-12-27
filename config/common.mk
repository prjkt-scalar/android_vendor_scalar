# SPDX-FileCopyrightText: 2026 The Scalar Project
# SPDX-License-Identifier: Apache-2.0

include vendor/scalar/config/version.mk

MALLOC_SCUDO_TSDS_MAX := true

PRODUCT_PACKAGES += \
    scalar-component-overrides.xml
