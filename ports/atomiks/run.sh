#!/bin/sh
set -u

PORT_DIR=/mnt/sdcard/roms/ports/atomiks

# The game's graphics, levels, sounds and music are not part of this port: the player's own download of the Atomiks source release
# (atomiks-1.0.4.1.tar.gz, as it is) goes in gamedata/. The port only reads it.
set -- gamedata/atomiks-1.0.4.1.tar.gz
[ -f "$PORT_DIR/$1" ] || set -- gamedata/data.h gamedata/levels.h
# A browser may have saved the download under another name, or unpacked part of it: any tar archive, or the unpacked folder, will do.
if [ ! -f "$PORT_DIR/$1" ]; then
    for f in "$PORT_DIR"/gamedata/*.tar.gz "$PORT_DIR"/gamedata/*.tgz "$PORT_DIR"/gamedata/*.tar "$PORT_DIR"/gamedata/*/data.h; do
        if [ -f "$f" ]; then set -- "${f#"$PORT_DIR"/}"; break; fi
    done
fi
if ! /mnt/sdcard/cubegm/port_check.sh \
    atomiks \
    https://github.com/tzubertowski/TreeFrogUI_PortsCollection/blob/main/docs/setup/atomiks.md \
    /mnt/sdcard/frogui/port-help/atomiks.png \
    "$PORT_DIR" "$@"; then exit 0; fi

cd "$PORT_DIR"
rm -f /mnt/sdcard/cubegm/port_error.txt

# Progress and high scores are saved under the port folder.
export HOME="$PORT_DIR"
unset XDG_DATA_HOME
# SDL only draws into memory and decodes images; the port sends the picture and sound to the device driver itself.
export SDL_VIDEODRIVER=dummy
export SDL_AUDIODRIVER=dummy

# Output goes to log.txt, ending with an exit code line. The previous run's log is kept as log.prev.txt.
[ -f log.txt ] && cp log.txt log.prev.txt
rc=0
"$PORT_DIR/atomiks.mipsel" < /dev/null > log.txt 2>&1 || rc=$?
echo "EXIT CODE: $rc" >> log.txt
exit "$rc"
