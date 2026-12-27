# Notice

*Celeste Classic* is the PICO-8 game by **Maddy Thorson and Noel Berry** (2015). All credit for the game is theirs. This port is
an unofficial, fan-made tribute and is not affiliated with or endorsed by them.

- **No part of the game's art or sound is included.** The graphics, sound effects and music (`data/` in the ccleste release)
  are not ours to give out, so the port reads the player's own copy of them (see `README.md`).
- **The game logic is not ours either.** `upstream/celeste.c`, `celeste.h` and `tilemap.h` are lemon32767's ccleste 1.4.0,
  a hand translation of the cartridge's code, unmodified (`upstream/UPSTREAM.md`). They carry no licence, and their author
  says why (issue #11 of the ccleste repository). They are included in the source and compiled into the binary
  without any licence grant from the game's authors or from lemon32767, on the same footing as ccleste itself. If the owners
  ask, they will be removed.
- **The sound effects and music** come from ccleste's `data/` folder. According to ccleste's README, the sound effects are from
  the Celeste-Classic-GBA project by JeffRuLz, and the music is converted from WAV dumps of the PICO-8 game.
- **The rest of the code** (`src/`, `tests/`, `build_sf3500.sh`) is Copyright (C) 2026 its contributors, under the GNU General
  Public License, version 3 or later (`LICENSE`), except that `src/frontend.cpp` still contains the drawing and input-mapping
  code of ccleste's `sdl12main.c`, which its author offers as "WTFPL or similar" (issue #11), and the display, audio and gamepad
  glue in `src/sf3500/` is derived from TreeFrogUI's pico286 SF3000 patch and picoarch's SF3000 code.
- stb_vorbis and stb_image by Sean Barrett: public domain / MIT (`licenses/stb-LICENSE.txt`).
- This software is provided as-is, without warranty of any kind. Use at your own risk.
