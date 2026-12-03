#!/bin/sh
# SPDX-License-Identifier: Apache-2.0
set -eu

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 PATH_TO_DIGITALHUB_TVM_RUST PATH_TO_DIGITALHUB_SERVERLESS" >&2
    exit 2
fi
toolkit=$(dirname "$0")
for script in release-images.py check-image-tag.py; do
    cmp "$toolkit/$script" "$1/scripts/$script"
    cmp "$toolkit/$script" "$2/images/tvm/$script"
done
