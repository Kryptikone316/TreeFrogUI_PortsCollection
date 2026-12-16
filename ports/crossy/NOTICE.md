# Crossy Road Clone on the Datafrog SF3500

An unofficial fan project. It is not affiliated with, endorsed by, or connected to Hipster Whale, Yodo1, or the
"Crossy Road" game or trademark. It is an original, from-scratch game inspired by the open-source "Crossy Clone" by
hydroshiba and Group 01 (22CLC06), 2023 (https://github.com/hydroshiba/crossy-clone). It contains none of that project's
code or assets, and none of Crossy Road's code, artwork or sounds.

## Licence

The code, the artwork, the sound effects and the three music tracks are original to this port, written and made by
AthruZ, and released under the MIT licence (`licenses/LICENSE`).

- **Code:** all of `source/` (the game, `plat/` display, audio and pad glue, the tools). The display, audio and gamepad
  glue (`hwdisp`, `hwaudio`, `joykey`, `sf3500_mixer`) is derived from TreeFrogUI's pico286 SF3000 patch and is shared by
  the other SF3500 ports.
- **Artwork:** every sprite in `crossy.pak` is drawn by `tools/art_models.py` and `tools/isoviz.py` (a small voxel
  renderer); the block font is drawn by the same tools. Nothing is traced or copied from another game.
- **Sound effects:** synthesised by `tools/make_sfx.py` and stored in `crossy.pak`.
- **Music:** "Slow Crossing", "Wooden Steps" and "Island Crosswalk" are original compositions written as MIDI
  (`music/*.py` in the source) and rendered with the FluidR3 GM sound font by Frank Wen (MIT; excerpt in
  `licenses/FluidR3_GM-licence-excerpt.txt`). They are inspired by the mood of a laid-back bossa nova, not a copy of any
  existing piece.
- **Box art:** a floppy-disk illustration made for this collection.

## Libraries

- **Tremor** (Ogg Vorbis decoder, Xiph.Org, BSD-style licence) and **libogg** (Xiph.Org, BSD-style licence) come with
  the port in `lib/`; their licences are in `licenses/Tremor.txt` and `licenses/libogg.txt`.
- The C and C++ runtime libraries are the device's own.

## Source

`source/` is the repository https://github.com/Kryptikone316/crossy-clone-port at the pinned commit. A clean
`git archive` of it, built with `build_sf3500.sh` (`-O2`, Codescape mips-mti-linux-gnu, glibc 2.20 sysroot), gives a
binary identical to `crossy.mipsel`. `crossy.pak` is made with `tools/build_assets.py`.
