#!/usr/bin/env bash
set -e

BUILDDIR=build-auto
PREBUILT_SERVER_URL=https://github.com/xcoot/sscc/releases/download/v5.0.1/sscc-server-v5.0.1
PREBUILT_SERVER_SHA256=764eb6f79811d5211fe9df341120882ba9994c7a61b897d7bf3fb662e53bc536

echo "[sscc] Downloading prebuilt server..."
wget "$PREBUILT_SERVER_URL" -O sscc-server
echo "[sscc] Verifying prebuilt server..."
echo "$PREBUILT_SERVER_SHA256  sscc-server" | sha256sum --check

echo "[sscc] Building client..."
rm -rf "$BUILDDIR"
meson setup "$BUILDDIR" --buildtype=release --strip -Db_lto=true \
    -Dprebuilt_server=sscc-server
cd "$BUILDDIR"
ninja

echo "[sscc] Installing (sudo)..."
sudo ninja install
