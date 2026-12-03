#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

from extract_utils.extract import extract_fns_user_type
from extract_utils.extract_star import extract_star_firmware
from extract_utils.fixups_blob import (
    blob_fixup,
    blob_fixups_user_type,
)
from extract_utils.fixups_lib import (
    lib_fixups,
    lib_fixups_user_type,
)
from extract_utils.main import (
    ExtractUtils,
    ExtractUtilsModule,
)

namespace_imports = [
    'device/motorola/fogona',
    'device/motorola/sm6225-common',
    'vendor/motorola/sm6225-common',
    'vendor/qcom/opensource/display',
    'vendor/qcom/opensource/dataservices',
    'hardware/qcom-caf/sm6225-5.15',
    'hardware/qcom-caf/wlan',
    'hardware/motorola',
]

lib_fixups: lib_fixups_user_type = {
    **lib_fixups,
}

blob_fixups: blob_fixups_user_type = {
    'system_ext/priv-app/ims/ims.apk': blob_fixup()
        .apktool_patch('ims-patches'),
    'vendor/etc/resourcemanager_bengal_idp.xml': blob_fixup()
        .regex_replace('<speaker_protection_enabled>1<', '<speaker_protection_enabled>0<'),
}  # fmt: skip

module = ExtractUtilsModule(
    'fogona',
    'motorola',
    blob_fixups=blob_fixups,
    lib_fixups=lib_fixups,
    namespace_imports=namespace_imports,
)

if __name__ == '__main__':
    utils = ExtractUtils.device_with_common(
        module, 'sm6225-common', module.vendor
    )
    utils.run()
