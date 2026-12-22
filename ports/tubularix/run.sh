#!/bin/sh
set -eu

PORT_DIR=/mnt/sdcard/roms/ports/tubularix
cd "$PORT_DIR"
rm -f /mnt/sdcard/cubegm/port_error.txt
[ -f "$PORT_DIR/log.txt" ] && mv -f "$PORT_DIR/log.txt" "$PORT_DIR/log.prev.txt"

# Qt comes with the port: its libraries sit beside the program and it draws
# straight to the framebuffer (linuxfb).
export LD_LIBRARY_PATH="$PORT_DIR${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
export QT_QPA_PLATFORM_PLUGIN_PATH="$PORT_DIR/plugins"
export QT_QPA_PLATFORM="linuxfb:fb=/dev/fb0"
export QT_QPA_FB_FORCE_FULLSCREEN=1
export QT_QPA_FONTDIR="$PORT_DIR/fonts"

# The game's output goes to log.txt in the port folder, ending with an exit
# code line, so a problem can be diagnosed from the card.
rc=0
"$PORT_DIR/tubularix" < /dev/null > "$PORT_DIR/log.txt" 2>&1 || rc=$?
echo "EXIT CODE: $rc" >> "$PORT_DIR/log.txt"
exit "$rc"
