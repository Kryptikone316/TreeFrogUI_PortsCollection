#!/bin/sh
set -u

PORT_DIR=/mnt/sdcard/roms/ports/celesteclassic

# The game's graphics, sound and music are not part of this port: the player's own copy of the ccleste release (ccleste-win.zip, as
# downloaded, or the unpacked data folder) goes in gamedata/. The port only reads it.
set -- gamedata/ccleste-win.zip
[ -f "$PORT_DIR/$1" ] || set -- gamedata/ccleste-master.zip
[ -f "$PORT_DIR/$1" ] || set -- gamedata/ccleste-1.4.0.zip
[ -f "$PORT_DIR/$1" ] || set -- gamedata/data/gfx.bmp gamedata/data/font.bmp gamedata/data/mus0.ogg
# A browser may have saved the download under another name (for example "ccleste-win (1).zip"): any zip in gamedata/ will do, the
# port looks inside it for the data folder.
if [ ! -f "$PORT_DIR/$1" ]; then
    for z in "$PORT_DIR"/gamedata/*.zip "$PORT_DIR"/gamedata/*.ZIP; do
        if [ -f "$z" ]; then set -- "gamedata/${z##*/}"; break; fi
    done
fi
if ! /mnt/sdcard/cubegm/port_check.sh \
    celesteclassic \
    https://github.com/tzubertowski/TreeFrogUI_PortsCollection/blob/main/docs/setup/celesteclassic.md \
    /mnt/sdcard/frogui/port-help/celesteclassic.png \
    "$PORT_DIR" "$@"; then exit 0; fi

cd "$PORT_DIR"
rm -f /mnt/sdcard/cubegm/port_error.txt

# SDL is only used for surfaces and decoding, but its video start-up opens the console and the mouse, which fails without these.
export SDL_VIDEODRIVER=fbcon
export SDL_NOMOUSE=1

# Output goes to log.txt, ending with an exit code line. The previous run's log is kept as log.prev.txt, and the log of any run
# shorter than 10 seconds (a launch that dropped back to the front-end) as log.short.txt.
[ -f log.txt ] && cp log.txt log.prev.txt
: > log.txt
rc=0
t0=$(date +%s)
"$PORT_DIR/ccleste.mipsel" "$PORT_DIR/gamedata" "$PORT_DIR/save" < /dev/null >> log.txt 2>&1 || rc=$?
echo "EXIT CODE: $rc" >> log.txt
t1=$(date +%s)
if [ $((t1 - t0)) -lt 10 ]; then cp log.txt log.short.txt; fi
exit "$rc"
