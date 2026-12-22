#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# Builds gormless.mipsel from the source/ submodule and takes the SoundFont from it. Needs the SF3500 MIPS toolchain
# (SF3500_TC=<its host folder>: GCC 6.3, glibc 2.20 sysroot with SDL2).
#
#   SF3500_TC=/path/to/toolchain/host ./build.sh
set -eu
PORT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
: "${SF3500_TC:?Set SF3500_TC to the SF3500 MIPS toolchain host directory}"
export SF3500_TC
cd "$PORT_DIR/source"
./build_sf3500.sh
cp build-sf3500/gormless.stripped.mipsel "$PORT_DIR/gormless.mipsel"
chmod +x "$PORT_DIR/gormless.mipsel"
cp soundfont/TimGM6mb.sf2 "$PORT_DIR/soundfont.sf2"
rm -rf build-sf3500
echo "built gormless.mipsel in $PORT_DIR"
