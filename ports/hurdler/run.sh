#!/bin/sh
set -u

PORT_DIR=/mnt/sdcard/roms/ports/hurdler

# The game is not part of this port: the player's own download (hurdler_installer.zip, or the .exe inside it) goes in
# gamedata/. The port only reads it.
F=gamedata/hurdler_installer.zip
[ -f "$PORT_DIR/$F" ] || F=gamedata/hurdler_installer.exe
if ! /mnt/sdcard/cubegm/port_check.sh \
    hurdler \
    https://github.com/tzubertowski/TreeFrogUI_PortsCollection/blob/main/docs/setup/hurdler.md \
    /mnt/sdcard/frogui/port-help/hurdler.png \
    "$PORT_DIR" "$F"; then exit 0; fi

cd "$PORT_DIR"
rm -f /mnt/sdcard/cubegm/port_error.txt
export LD_LIBRARY_PATH=/mnt/sdcard/cubegm/lib:/mnt/sdcard/cubegm/usr/lib:${LD_LIBRARY_PATH:-}

# No real SDL video or audio device on this hardware: SDL's dummy drivers let SDL start, the frames go to the device
# driver directly and the sound through the software mixer.
export SDL_VIDEODRIVER=dummy
export SDL_AUDIODRIVER=dummy

# The port draws its own 16:9 picture (640x360), so it is shown over the whole screen.

# Output goes to log.txt, with an exit code line. The previous run's log is kept as log.prev.txt, and the log of any run
# shorter than 10 seconds (a launch that dropped back to the front-end) as log.short.txt.
mkdir -p "$PORT_DIR/save"
[ -f log.txt ] && cp log.txt log.prev.txt
: > log.txt
rc=0
t0=$(date +%s)
"$PORT_DIR/hurdler.mipsel" "$PORT_DIR/gamedata" "$PORT_DIR/save" < /dev/null >> log.txt 2>&1 || rc=$?
echo "EXIT CODE: $rc" >> log.txt
t1=$(date +%s)
if [ $((t1 - t0)) -lt 10 ]; then cp log.txt log.short.txt; fi
exit "$rc"
