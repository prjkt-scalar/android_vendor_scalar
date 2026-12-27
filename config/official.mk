# Copyright (C) 2026 Project Scalar
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

SCALAR_OFFICIAL :=
SCALAR_OFFICIAL_DEVICE := $(wildcard vendor/official_devices/devices/$(LINEAGE_BUILD).json)

ifeq ($(SCALAR_BUILD_TYPE),OFFICIAL)
ifeq ($(SCALAR_OFFICIAL_DEVICE),)
$(warning $(LINEAGE_BUILD) is not in vendor/official_devices, building UNOFFICIAL)
else ifeq ($(wildcard vendor/scalar-priv/keys/keys.mk),)
$(warning No signing keys in vendor/scalar-priv/keys, building UNOFFICIAL)
else
SCALAR_OFFICIAL := true
LINEAGE_BUILDTYPE := OFFICIAL
SCALAR_MAINTAINER ?= $(shell sed -n 's/.*"maintainer": *"\([^"]*\)".*/\1/p' $(SCALAR_OFFICIAL_DEVICE))
endif
endif
