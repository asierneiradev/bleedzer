#!/bin/sh
# Installs wgpu-native v29 in /usr/local, where Blood's ui looks for it. Run once: sudo tools/setup.sh
set -eu
prefix=/usr/local
[ -f "$prefix/lib/libwgpu_native.so" ] && { echo "wgpu-native is there: $prefix"; exit 0; }
[ -w "$prefix" ] || { echo "run it with sudo" >&2; exit 1; }
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
curl -fsSL -o "$tmp/w.zip" https://github.com/gfx-rs/wgpu-native/releases/download/v29.0.1.1/wgpu-linux-x86_64-release.zip
echo "95a4d90c071005a98d03eab348beaa6b07e16eb00d1dcdb9f8348f75eb97ec5a  $tmp/w.zip" | sha256sum -c -
unzip -qo "$tmp/w.zip" -d "$tmp/w"
install -Dm644 -t "$prefix/include/webgpu" "$tmp/w/include/webgpu/webgpu.h" "$tmp/w/include/webgpu/wgpu.h"
install -Dm755 -t "$prefix/lib" "$tmp/w/lib/libwgpu_native.so"
