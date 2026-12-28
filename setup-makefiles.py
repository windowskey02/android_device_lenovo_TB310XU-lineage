#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

import extract_files

if __name__ == '__main__':
    utils = extract_files.ExtractUtils.device(extract_files.module)
    utils.run()
