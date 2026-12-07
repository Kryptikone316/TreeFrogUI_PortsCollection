#!/bin/sh
# SPDX-License-Identifier: MIT
# Builds pockettactics.mipsel from the source/ submodule: stock Godot 3.3.4-stable plus the port's software renderer
# and sf3500 platform. The Godot source comes from the official release (downloaded, or give the tarball):
#
#   SF3500_TC=/path/to/toolchain/host PYTHON=/path/to/python3-with-scons [GODOT_TARBALL=godot-3.3.4-stable.tar.gz] ./build.sh
set -eu
PORT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
: "${SF3500_TC:?Set SF3500_TC to the SF3500 MIPS toolchain host directory}"
export SF3500_TC
cd "$PORT_DIR/source"
rm -rf godot build-tools
./setup.sh ${GODOT_TARBALL:+"$GODOT_TARBALL"}
./build.sh sf3500
"$SF3500_TC/bin/mips-mti-linux-gnu-strip" -o "$PORT_DIR/pockettactics.mipsel" godot/bin/godot_sf3500.sf3500.opt.mips
chmod +x "$PORT_DIR/pockettactics.mipsel"
rm -rf godot build-tools
echo "built pockettactics.mipsel in $PORT_DIR"
