#!/bin/sh
set -eu

PORT_DIR=/mnt/sdcard/roms/ports/sdlpop
cd "$PORT_DIR" || exit 1

export HOME="$PORT_DIR" LC_ALL=C LANG=C
export LD_LIBRARY_PATH="/mnt/sdcard/cubegm/lib:/lib:/usr/lib"
export SDL_VIDEODRIVER=dummy SDL_FBDEV=/dev/fb0 SDL_FBDEV_SCALE=integer

mkdir -p "$PORT_DIR/saves"
export SDLPOP_SAVE_PATH="$PORT_DIR/saves"

exec "$PORT_DIR/prince"
