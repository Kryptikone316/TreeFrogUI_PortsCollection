#!/bin/sh
set -u

PORT_DIR=/mnt/sdcard/roms/ports/vampireblaze
if ! /mnt/sdcard/cubegm/port_check.sh \
    vampireblaze \
    https://github.com/tzubertowski/TreeFrogUI_PortsCollection/blob/main/docs/setup/vampireblaze.md \
    /mnt/sdcard/frogui/port-help/vampireblaze.png \
    "$PORT_DIR" gamedata/vampireblaze/scene.scn; then exit 0; fi

# The program runs from gamedata/, where the player's copy of the game ("vampireblaze/scene.scn") lives. The
# saves, system.ini and the picture cache (cache/, made on the first run) are written there too, so everything
# the player supplies or the port creates stays out of the files the port ships. The words of the other
# languages are read from ../lang.
cd "$PORT_DIR/gamedata"
rm -f /mnt/sdcard/cubegm/port_error.txt
[ -f "$PORT_DIR/log.txt" ] && mv -f "$PORT_DIR/log.txt" "$PORT_DIR/log.prev.txt"

# The first run (the one that makes the picture cache) is kept apart: its whole log is copied to log.first.txt
# when the game ends, so that it is not overwritten by later runs.
FIRST=0
[ -f "$PORT_DIR/gamedata/cache/stamp.txt" ] || FIRST=1

# The port's own output goes to log.txt in the port folder, ending with an exit code line, so a problem can be
# diagnosed from the card.
rc=0
"$PORT_DIR/vampireblaze.mipsel" < /dev/null > "$PORT_DIR/log.txt" 2>&1 || rc=$?
echo "EXIT CODE: $rc" >> "$PORT_DIR/log.txt"
[ "$FIRST" = 1 ] && cp -f "$PORT_DIR/log.txt" "$PORT_DIR/log.first.txt"
exit "$rc"
