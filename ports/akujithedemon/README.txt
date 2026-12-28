AKUJI THE DEMON - Datafrog SF3500 port
======================================

THE GAME
  Akuji the Demon (1.01) is a freeware game by Buster (2002), the author of Hydra Castle Labyrinth. All credit for it
  is his: programming and sprites Buster, music Zac, title and ending art Naoku. This port is an unofficial tribute,
  made so that more people can enjoy the game on a handheld. It is not affiliated with or endorsed by its author.
  The game is NOT included here. The port is a new program that reads the original files.

SETTING UP
  1. Download the game: https://www.caiman.us/scripts/fw/f315.html (akuji.zip), or akuji_ver101.zip from
     another archive of Buster's page.
  2. Copy the download, as it is, into  roms/ports/akujithedemon/gamedata/
     (An unpacked folder works too: akuji.exe, bmp.qda and the data, map, midi and wav folders.)
  3. Start "Akuji the Demon".
  Nothing is installed or unpacked on the card: the port reads the game straight out of the download.

LANGUAGE
  The original is in Japanese. The port shows it in English by default: the text and the redrawn title, options and
  ending pictures follow the English translation by Do-jin Nyuu (translator Nobuyuki), applied in memory to your copy
  while the game starts. Your files are not changed. If your copy already has that English patch it is used as it is.
  OPTION > LANGUAGE (left/right) switches between English, Deutsch, Espanol, Francais, Italiano, Polski,
  Portugues (BR), Russian, Turkce, Simplified Chinese and Japanese. The Japanese choice shows your copy's own
  Japanese text and pictures. The other translations were made for this port from the English text, are not
  checked by native speakers, and will gladly take corrections: they are plain text files in the lang/ folder
  (lang/en.tk.txt lists every message, with its number). The title, option and ending pictures stay as drawn.

HOW TO PLAY
  Akuji must regain his power. Explore the Lost Underground, collect Mana (every set amount adds one to your life),
  find the nine stones and bring down the Man of Valor.

CONTROLS
  D-pad ........... move, choose
  A ............... jump; OK in the menus
  B ............... fire; OK in the menus
                    (OPTION > JUMP BUTTON / FIRE BUTTON can give them to A, B, X, Y, L or R instead)
  START ........... pause: CONTINUE, SE VOLUME and MUSIC VOLUME (left/right change them), RESET (back to the title), EXIT
  SELECT + START .. hold to leave at once

SAVING
  The game saves at the save points. Your save is kept in roms/ports/akujithedemon/save/, not in the game folder.

OPTIONS
  On the title screen, OPTION has GAME LEVEL, SE VOLUME, MUSIC VOLUME (the port's own, 0-100%), LANGUAGE, JUMP BUTTON, FIRE BUTTON, GALLERY and EXIT.
  The level, both volumes, the language and the buttons are kept in save/settings.txt, with what the ending has unlocked.

MUSIC
  The original plays MIDI files. The port plays them with soundfont.sf2 (TimGM6mb). You can put another
  General MIDI SoundFont in its place under the same name; small ones work best on this handheld.

QUESTIONS AND ANSWERS
  I jumped and now I am stuck going one way, or I seem to bump into an invisible wall in mid-air. Is that a bug?
    No, that is how the original plays. A jump commits to the direction you take off in: you cannot steer in the
    air, stop, or turn around until you land. If you jump straight up you come straight down. Other games by Buster
    let you steer in the air, so this takes some getting used to. Pick the direction before you jump, and use
    the height of the jump to judge where you will land.

PROBLEMS
  If a launch drops back to the front-end, read log.txt in the port folder (log.prev.txt is the run before).
  "Can't find ..." on the screen means the game files are not where the port looks for them (see SETTING UP).
