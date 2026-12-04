#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# Builds the shipped program (zombie-attack.mipsel) from the source/ submodule. The source includes the Zinc
# compiler the game is written in, which is built first, so the host needs a gcc that can make 32-bit programs
# (-m32; on Debian and Ubuntu, gcc-multilib). The build is reproducible: the same sources give the same bytes
# wherever they are checked out.
#
#   SF3500_TC=/path/to/toolchain/host ./build.sh
set -eu
PORT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
: "${SF3500_TC:?Set SF3500_TC to the SF3500 MIPS toolchain host directory}"
export SF3500_TC
( cd "$PORT_DIR/source" && sh zinc/build_mips.sh )
B="$PORT_DIR/source/zinc/dist/roms/ports/zombieattack"
cp "$B/zombie-attack.mipsel" "$PORT_DIR/"
chmod +x "$PORT_DIR/zombie-attack.mipsel"
rm -r "$PORT_DIR/source/zinc/build" "$PORT_DIR/source/zinc/dist"
echo "built zombie-attack.mipsel in $PORT_DIR"
