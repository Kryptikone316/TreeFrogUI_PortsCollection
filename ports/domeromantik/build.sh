#!/bin/sh
# SPDX-License-Identifier: MIT
# Builds domeromantik.mipsel from the source/ submodule (Godot 3.5.3-stable, downloaded from the official release or given
# as GODOT_TARBALL, plus the spine and this game's files):
#
#   SF3500_TC=/path/to/toolchain/host PYTHON=/path/to/python3-with-scons [GODOT_TARBALL=godot-3.5.3-stable.tar.gz] ./build.sh
set -eu
PORT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
: "${SF3500_TC:?Set SF3500_TC to the SF3500 MIPS toolchain host directory}"
export SF3500_TC
cd "$PORT_DIR/source"
./build.sh
cp package/domeromantik/domeromantik.mipsel "$PORT_DIR/domeromantik.mipsel"
chmod +x "$PORT_DIR/domeromantik.mipsel"
rm -rf spine/godot spine/build-tools package
echo "built domeromantik.mipsel in $PORT_DIR"
