#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# Builds minigolf.mipsel from the source/ submodule and takes the SoundFont from it. Needs the SF3500 MIPS toolchain
# (SF3500_TC=<its host folder>: GCC 6.3, glibc 2.20 sysroot with SDL2). The release is profile-optimised: a first build
# plays several screens under QEMU, so QEMU (qemu-mipsel-static, in source/work/ or on PATH) and a copy of the game's
# download (GAMEDATA=<folder with minigolf.zip>) are needed; without them a plain optimised build is made.
#
#   SF3500_TC=/path/to/toolchain/host GAMEDATA=/path/to/folder ./build.sh
set -eu
PORT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
: "${SF3500_TC:?Set SF3500_TC to the SF3500 MIPS toolchain host directory}"
export SF3500_TC
cd "$PORT_DIR/source"
./build_sf3500.sh
cp build-sf3500/minigolf.stripped.mipsel "$PORT_DIR/minigolf.mipsel"
chmod +x "$PORT_DIR/minigolf.mipsel"
cp soundfont/TimGM6mb.sf2 "$PORT_DIR/soundfont.sf2"
rm -rf build-sf3500 build-sf3500-train build-sf3500-profile
echo "built minigolf.mipsel in $PORT_DIR"
