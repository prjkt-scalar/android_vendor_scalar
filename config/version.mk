# SPDX-FileCopyrightText: 2026 The Scalar Project
# SPDX-License-Identifier: Apache-2.0

SCALAR_CODENAME := Andromeda
SCALAR_VERSION := $(SCALAR_CODENAME)-$(LINEAGE_VERSION_SUFFIX)

PRODUCT_PRODUCT_PROPERTIES += \
    ro.scalar.codename=$(SCALAR_CODENAME) \
    ro.scalar.version=$(SCALAR_VERSION)

# Maintainer
ifneq ($(strip $(SCALAR_MAINTAINER)),)
scalar_empty :=
scalar_space := $(scalar_empty) $(scalar_empty)
PRODUCT_PRODUCT_PROPERTIES += \
    ro.scalar.maintainer=$(subst $(scalar_space),_,$(strip $(SCALAR_MAINTAINER)))
endif
