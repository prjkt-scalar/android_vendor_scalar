# SPDX-FileCopyrightText: 2026 The Scalar Project
# SPDX-License-Identifier: Apache-2.0

include vendor/scalar/config/version.mk

MALLOC_SCUDO_TSDS_MAX := true

PRODUCT_PACKAGES += \
    scalar-component-overrides.xml

ifneq ($(SCALAR_UPDATER_URL),)
PRODUCT_PRODUCT_PROPERTIES += \
    lineage.updater.uri=$(SCALAR_UPDATER_URL)
else
PRODUCT_PACKAGES := $(filter-out Updater,$(PRODUCT_PACKAGES))
endif
