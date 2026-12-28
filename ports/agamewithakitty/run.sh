#!/bin/sh
set -u

PORT_DIR=/mnt/sdcard/roms/ports/agamewithakitty

# The game itself is not part of this port: the player's own copy of the original download (kitty.zip, as downloaded, or the
# unpacked kitty.app and .xm files) goes in gamedata/. The port only reads it.
set -- gamedata/kitty.zip
[ -f "$PORT_DIR/$1" ] || set -- gamedata/kitty.app
if ! /mnt/sdcard/cubegm/port_check.sh \
    agamewithakitty \
    https://github.com/tzubertowski/TreeFrogUI_PortsCollection/blob/main/docs/setup/agamewithakitty.md \
    /mnt/sdcard/frogui/port-help/agamewithakitty.png \
    "$PORT_DIR" "$@"; then exit 0; fi

cd "$PORT_DIR"
rm -f /mnt/sdcard/cubegm/port_error.txt
export LD_LIBRARY_PATH=/mnt/sdcard/cubegm/lib:/mnt/sdcard/cubegm/usr/lib:${LD_LIBRARY_PATH:-}

# No real SDL video or audio device on this hardware: SDL's dummy drivers let SDL start,
# the frames go to the device driver directly and the sound through the software mixer.
export SDL_VIDEODRIVER=dummy
export SDL_AUDIODRIVER=dummy

# The game's screen is nearly square (220x201). It is shown at 4:3 inside black side bars on the
# 16:9 panel. Remove the next line to stretch it over the whole screen.
export SF3500_ASPECT=16:9

# Output goes to log.txt, with an exit code line. The previous run's log is kept as log.prev.txt, and the
# log of any run shorter than 10 seconds (a launch that dropped back to the front-end) as log.short.txt.
[ -f log.txt ] && cp log.txt log.prev.txt
: > log.txt
rc=0
t0=$(date +%s)
"$PORT_DIR/kitty.mipsel" "$PORT_DIR/gamedata" "$PORT_DIR/save" < /dev/null >> log.txt 2>&1 || rc=$?
echo "EXIT CODE: $rc" >> log.txt
t1=$(date +%s)
if [ $((t1 - t0)) -lt 10 ]; then cp log.txt log.short.txt; fi
exit "$rc"
