CELESTE CLASSIC - Datafrog SF3500 port
======================================

THE GAME
  Celeste Classic is the 2015 PICO-8 game by Maddy Thorson and Noel Berry. All credit for it is theirs. This port is an
  unofficial tribute, made so that more people can enjoy the game on a handheld. It is not affiliated with or endorsed by
  its authors. It runs ccleste 1.4.0 by lemon32767 (https://github.com/lemon32767/ccleste), a C translation of the game.
  The game's graphics, sound effects and music are NOT included here: you add one free file, once.

SETTING UP (about two minutes)
  1. On a computer, open https://github.com/lemon32767/ccleste/releases/tag/v1.4.0 , scroll to "Assets" and download
     ccleste-win.zip (about 3 MB). It is a Windows download, but only the data inside it is used.
  2. Put the card in the computer and copy ccleste-win.zip, AS IT IS (do not unzip it), into
         roms/ports/celesteclassic/gamedata/
     Any file name is fine, so "ccleste-win (1).zip" works. (An unpacked copy works too: put the zip's  data  folder
     into gamedata/, so that gamedata/data/gfx.bmp exists.)
  3. Put the card back and start "Celeste Classic" under Games > Ports. A menu appears over the game's title screen:
     Play Celeste Classic, High Score, Options, Exit Game. Up/down and A choose, B goes back.
  Nothing is installed or unpacked on the card: the port reads the files straight out of the download.

IF IT DOES NOT START
  A black flash and then the menu again means the port did not find the game's files. Check that the zip sits directly in
  roms/ports/celesteclassic/gamedata/, that it is not unzipped into some other folder, and that it is ccleste-win.zip from
  the v1.4.0 release (about 3 MB, not the .3dsx file). If the port did start but could not use the files, log.txt in the same
  folder says what it did not find.
  The full guide, with a table of checks: docs/setup/celesteclassic.md in
  https://github.com/tzubertowski/TreeFrogUI_PortsCollection

CONTROLS
  D-pad         move, look up / down, aim the dash
  A             jump (also off a wall)
  B             dash
  Start         pause menu: Continue / Options / Main Menu
  X             screenshake on / off
  L1 + R1       hold about a second: start the game over
  Select+Start  hold: leave the game at once

MENUS
  High Score shows your best run: the furthest stage (100 m ... summit), then the strawberries you had in it. A resets it.
  Options: sound effects and music, each on/off with a volume of 0-10, a mute for everything, and screenshake. They can also be
  reached from the pause menu, and are remembered (save/settings.txt; the high score is in save/scores.txt).

OTHER WAYS TO PLAY
  The card's PICO-8 players (fake08, picante8, retro8) can run the original Celeste.p8.png cartridge from roms/pico8. This port
  is the dedicated version: it needs no cartridge, starts from Games > Ports, and adds the menu, high score, pause menu and
  separate effect / music volumes.

THE PORT
  Written for the Datafrog SF3500: front end, display, sound and pad code of its own around ccleste's unmodified game logic.
  The game is run in PICO-8's own fixed point arithmetic, so it plays as the original does.
  Source: https://github.com/Kryptikone316/cceleste-port
  Licences and credits: NOTICE.md and the licenses/ folder.

LOG
  log.txt holds what the port printed on its last run (log.prev.txt the one before). Send it if you report a problem.
