# SPDX-FileCopyrightText: 2026 The Scalar Project
# SPDX-License-Identifier: Apache-2.0

include vendor/scalar/config/version.mk

MALLOC_SCUDO_TSDS_MAX := true

# ART
PRODUCT_DEXPREOPT_SPEED_APPS += \
    Settings

PRODUCT_PRODUCT_PROPERTIES += \
    dalvik.vm.dex2oat64.enabled=true

PRODUCT_PACKAGES += \
    scalar-component-overrides.xml

ifneq ($(SCALAR_UPDATER_URL),)
PRODUCT_PRODUCT_PROPERTIES += \
    lineage.updater.uri=$(SCALAR_UPDATER_URL)
else ifeq ($(SCALAR_OFFICIAL),)
PRODUCT_PACKAGES := $(filter-out Updater,$(PRODUCT_PACKAGES))
endif

# GMS
ifneq ($(SCALAR_OFFICIAL),)
include vendor/gms_spoof/config.mk
endif

# Face unlock
TARGET_FACE_UNLOCK_SUPPORTED ?= true
ifeq ($(TARGET_FACE_UNLOCK_SUPPORTED),true)
PRODUCT_PACKAGES += \
    ParanoidSense

PRODUCT_SYSTEM_EXT_PROPERTIES += \
    ro.face.sense_service=true

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.biometrics.face.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/android.hardware.biometrics.face.xml
endif

# GameSpace
PRODUCT_PACKAGES += \
    GameSpace

# Overlays
PRODUCT_ENFORCE_RRO_EXCLUDED_OVERLAYS += vendor/scalar/overlay
PRODUCT_PACKAGE_OVERLAYS += vendor/scalar/overlay

# Sandbox
PRODUCT_PACKAGES += \
    Sandbox

# Sidebar
PRODUCT_PACKAGES += \
    LMOFreeform \
    LMOFreeformSidebar

# Live wallpaper
PRODUCT_PACKAGES += \
    ScalarField
