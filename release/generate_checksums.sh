#!/bin/bash
set -ex
cd "$(dirname ${BASH_SOURCE[0]})"
. build_common

cd "$OUTPUT_DIR"
sha256sum "sscc-server-$VERSION" \
    "sscc-linux-x86_64-$VERSION.tar.gz" \
    "sscc-win32-$VERSION.zip" \
    "sscc-win64-$VERSION.zip" \
    "sscc-winarm64-$VERSION.zip" \
    "sscc-macos-aarch64-$VERSION.tar.gz" \
    "sscc-macos-x86_64-$VERSION.tar.gz" \
        | tee SHA256SUMS.txt
echo "Release checksums generated in $PWD/SHA256SUMS.txt"
