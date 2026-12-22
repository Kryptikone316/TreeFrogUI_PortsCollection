HURDLER - Datafrog SF3500 port
==============================

THE GAME
  Hurdler is by KNPMASTER (programming) and MasterRaichu (art), made for The Games Page in 2003.
  All credit for it is theirs. This port is an unofficial tribute to their game, made so that
  more people can enjoy it on a handheld. It is not affiliated with or endorsed by them.
  The game is NOT included here. The port is a new program that reads the original files.

SETTING UP
  1. Download the game from  https://www.caiman.us/scripts/fw/f2489.html
  2. Copy the download (hurdler_installer.exe, or the zip it comes in), as it is, into
     roms/ports/hurdler/gamedata/
     (Hurdler.exe, Hurdler_smallres.exe and the music file, loose, work too.)
  3. Start "Hurdler" and choose Play.
  Nothing is installed or unpacked on the card: the port reads the files inside the download.

THE GAME IN ONE LINE
  Your runner runs by himself. Jump the hurdles, walls and holes and reach the yellow balloon.
  The yellow signs show which jump to use. Every level you finish gives a life.

CONTROLS
  Up ........ high jump              (X does the same)
  Down ...... normal jump            (B)
  Right ..... long jump              (A)
  Left ...... short hop              (Y)
  START ..... start / confirm        (A or B also confirm in the menus)
              in a level: the pause menu
  SELECT .... back (the original's Esc key)
  SELECT + START ... hold half a second to leave at once

THE PAUSE MENU
  Press START during a level. The game stands still.
  Resume Play ......... carry on exactly where you were (START or B does the same)
  Options ............. sound effects, music and volume (kept in config.txt)
  Exit to Main Menu ... back to the game's own title screen: Start, High-Scores,
                        Instructions and Exit. The level in progress is given up.

THE OPENING MENU
  Play ......... start the game
  High Scores .. the best ten, kept on the card (the original's online scoreboard is gone).
                 X (or Y) here wipes the table, after asking: A resets, B keeps it.
  Options ...... see below
  Exit ......... back to the handheld's menu

OPTIONS
  Video ........ "Whole level": the 1024 wide program, scaled down so the whole level is on
                 screen (the original's big window). "Close up": the 640 wide program, shown at
                 full size; the picture follows the runner. It takes effect when you press Play.
  Sound effects, Music, Volume
  Music mixing . "Light" leaves more time for the game and loses a little of the music's
                 brightness; "Full" is full quality.
  Game speed ... 50% to 100%. 100% is the original speed.
  Changes are kept in config.txt (which can also be edited by hand).

HIGH SCORES
  When a game ends (all lives lost, or the last level finished) and your score is among the best
  ten, you are asked for a name: Up/Down change the letter, Right or A moves on, Left or B goes
  back, START finishes. The table is kept in roms/ports/hurdler/save/scores.txt.

PROBLEMS
  roms/ports/hurdler/log.txt records the last run.

LICENCE
  The port's code is under the GNU General Public License, version 3 or later (licenses/).
  That covers the port only, not the game. See NOTICE.md.
