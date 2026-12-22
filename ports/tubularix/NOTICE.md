# Notice

This is an unofficial port of Tubularix to the Datafrog SF3500. It is not made or endorsed by Tubularix's
author. It is free and must not be sold.

## The game and its source

* **Tubularix 0.5.1.7**, Copyright (C) 2008-2011 Miguel Escudero Gestal, GNU General Public License
  version 3 or later. The source of this port is https://github.com/Kryptikone316/tubularix-port (in the ports collection, the `source/` submodule); the first commit there is the upstream source unmodified.
* **The port's changes** (`src/main.cpp` and the other changes listed in that repository's `README.md`) are also licensed
  GPL-3.0-or-later. The files written for the port carry an SPDX line saying so.
* The display-free glue for the handheld (`src/hwaudio.*`, `src/joykey.*`, `src/tfenv.h`) is derived from
  TreeFrogUI's and picoarch's SF3000 code; it is distributed here under GPL-compatible terms.

## Bundled with the port package (the ports collection)

| What | Licence |
|--|--|
| Qt 5.15.2: `libQt5Core`, `libQt5Gui`, `libQt5Widgets`, `plugins/platforms/libqlinuxfb.so` | LGPL-3.0 (also available under GPL and commercial terms) |
| FreeType 2.10.4 (`libfreetype.so.6`) | FreeType Licence (BSD-style) or GPL-2.0 |
| PCRE2 10.36 (`libpcre2-16.so.0`) | BSD-3-Clause, with the PCRE2 exemption |
| libpng 1.6.37 (`libpng16.so.16`) | libpng licence (BSD-style) |
| zlib 1.2.11 (`libz.so.1`) | zlib licence |
| libogg 1.3.4 (`libogg.so.0`) | BSD-3-Clause |
| Tremor, libvorbisidec (`libvorbisidec.so.1`) | BSD-3-Clause (Xiph.Org) |
| libatomic (`libatomic.so.1`), from the GCC 6.3.0 toolchain | GPL-3.0 with the GCC Runtime Library Exception |
| Bitstream Vera Sans (`fonts/Vera.ttf`) | Bitstream Vera licence |

**Qt.** The Qt libraries are unmodified builds of Qt 5.15.2 from Buildroot 2021.05-rc2's `qt5base` package
(with Buildroot's own patches), cross-compiled with GCC 6.3.0 and shipped as separate shared libraries, so
they can be replaced. Qt's source is at <https://download.qt.io/archive/qt/5.15/5.15.2/submodules/>, and the
Buildroot options used are `BR2_PACKAGE_QT5BASE_GUI`, `_WIDGETS` and `_LINUXFB`. The only change made to the
Qt source tree is one added `#include <limits>` in `qglobal.h`, so that Qt's build tools compile with a
current host compiler. The licence texts are in `licenses/`.

## Music

All music is in `bgm/`.

* **`tubmus_focus`, `_drive`, `_bounce`, `_sparkle`, `_cascade`, `_dream`** (the last is the title music, in
  `bgm/title/`) are original arrangements made for this port by `tools/music/` in that repository. Their chord progressions
  come from **free-midi-chords** by Ludovic Drolez (MIT; <https://github.com/ldrolez/free-midi-chords>), and
  they are rendered with the **FluidR3_GM** SoundFont by Frank Wen (MIT). The arrangements are released
  under the same licence as the port (GPL-3.0-or-later).
* **The other eight tracks** are MIDI sequences of public-domain classical and traditional pieces, rendered
  to Ogg (`bach_ave-maria`, `Bach_Sonata_No2_BWV1031_Siciliano`, `Concerto Grosso op6 n04 2mov`,
  `Concerto op3 n06 for Violin RV356 1mov`, `German Dance No.1`, `korobeiniki`, `mozart04`,
  `Scherzo-in-C-Sharp-Minor-Nr-3`). The port author took them from freely available public-domain MIDI
  files; where each file came from was not recorded, and the files themselves carry little information:
  * `Bach_Sonata_No2_BWV1031_Siciliano`: the sequence is by **Lanny Chambers**, (c) 2000, whose notice in the
    file says permission is not required for non-commercial use.
  * `korobeiniki`: the traditional Russian tune (the one Tetris made famous), a short keyboard performance.
    Its embedded metadata names another piece and another person by mistake and is not relied on.
  * The others carry no author or licence notice.
  Other tracks the port author could not place as public domain were left out of the package.
  This port is free and non-commercial. If you are the author of one of these sequences and want it removed or
  credited, please open an issue and it will be done.

## Pictures

The mode-menu picture and the box art were made by the port author. The title backdrop began as the port
author's own art, which was then reworked with AI-assisted tools to get its 3D effect. They are used only to
identify the game. This software is provided as-is, without warranty of any kind. Use it at your own risk.
