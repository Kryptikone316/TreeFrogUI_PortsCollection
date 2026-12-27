#!/bin/sh
set -u

PORT_DIR=/mnt/sdcard/roms/ports/akujithedemon

# The game is not part of this port: the player's own download (akuji.zip or akuji_ver101.zip, or its unpacked files) goes in
# gamedata/. The port only reads it.
set -- gamedata/akuji.zip
[ -f "$PORT_DIR/$1" ] || set -- gamedata/akuji_ver101.zip
[ -f "$PORT_DIR/$1" ] || set -- gamedata/akuji.exe gamedata/bmp.qda
if ! /mnt/sdcard/cubegm/port_check.sh \
    akujithedemon \
    https://github.com/tzubertowski/TreeFrogUI_PortsCollection/blob/main/docs/setup/akujithedemon.md \
    /mnt/sdcard/frogui/port-help/akujithedemon.png \
    "$PORT_DIR" "$@"; then exit 0; fi

cd "$PORT_DIR"
rm -f /mnt/sdcard/cubegm/port_error.txt

# Output goes to log.txt, ending with an exit code line. The previous run's log is kept as log.prev.txt, and the log of any run
# shorter than 10 seconds (a launch that dropped back to the front-end) as log.short.txt.
[ -f log.txt ] && cp log.txt log.prev.txt
: > log.txt
rc=0
t0=$(date +%s)
"$PORT_DIR/akuji.mipsel" "$PORT_DIR/gamedata" < /dev/null >> log.txt 2>&1 || rc=$?
echo "EXIT CODE: $rc" >> log.txt
t1=$(date +%s)
if [ $((t1 - t0)) -lt 10 ]; then cp log.txt log.short.txt; fi
exit "$rc"
