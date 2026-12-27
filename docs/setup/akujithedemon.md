# Akuji the Demon

*Akuji the Demon* (魔王のアクジ) is a freeware platformer from 2002 by Buster, the author of Hydra Castle Labyrinth: programming and
sprites Buster, music Zac, title and ending art Naoku. Akuji, once a demon king, was sealed into nine stones and shut in an
underground labyrinth by the hero who beat him. You explore the Lost Underground to win back his nine powers, collect Mana (every set
amount adds one to your life), and face the hero again. This is an unofficial, fan-made port that runs it on TreeFrogUI devices: the
game is a Windows (Delphi / DirectDraw) program, and the port is a new program that reads the game's own files and plays them. The
source is at [Kryptikone316/akujithedemon-port](https://github.com/Kryptikone316/akujithedemon-port). It is not made, checked or
endorsed by the game's author.

This package does not include any part of the game. You download the game yourself, once.

## Getting the game's files

The game is a free download listed on <https://www.caiman.us/scripts/fw/f315.html> ("Akuji the Demon", freeware, 2002).

1. Download the game from that page. You get `akuji.zip`. (`akuji_ver101.zip`, from another archive of the author's page, works too.)
2. Copy that file, as it is, to the card, into `roms/ports/akujithedemon/gamedata/`. You do not need to open the zip: the port reads
   the game's files from inside it. An unpacked copy works as well: put `akuji.exe`, `bmp.qda` and the `data`, `map`, `midi` and
   `wav` folders into `gamedata/` instead.

The folder then looks like this:

```text
roms/ports/akujithedemon/
└── gamedata/
    ├── PUT-GAME-DATA-HERE.txt     # the placeholder, can stay
    └── akuji.zip                  # or akuji_ver101.zip, or the unpacked files
```

Select **Akuji the Demon** under **Games → Ports** to start. If the files are missing or in the wrong place, TreeFrogUI shows a help
screen with a link to this page instead. Nothing is installed or unpacked onto the card.

## Language

The original is in Japanese. The port shows it in English by default, from the English translation by Do-jin Nyuu (translator
Nobuyuki, English documentation Podunkian), applied in memory to your copy while the game starts. Your files are not changed. On the
title screen, **OPTION → LANGUAGE** (left/right) switches between English, Deutsch, Español, Français, Italiano, Polski, Português
(BR), Русский, Türkçe, 简体中文 and Japanese (your copy's own text and pictures). The nine translations other than English and
Japanese were made for this port from the English text and are not reviewed by native speakers. They are plain text files in the
`lang/` folder, and corrections are welcome. The title, option and ending pictures stay as drawn.

## Controls

| Button | Action |
|--|--|
| D-pad | Move; choose in the menus |
| A | Jump; OK in the menus |
| B | Fire; OK in the menus |
| Start | Pause menu |
| Select + Start (hold) | Leave the game at once |

OPTION → JUMP BUTTON / FIRE BUTTON can give jump and fire to A, B, X, Y, L or R instead.

A jump commits to the direction you take off in: you cannot steer in the air, stop, or turn around until you land. A jump straight
up comes straight down. That is how the original plays; other games by Buster let you steer in the air, so it takes some getting
used to. Pick the direction before you jump.

The pause menu has **Continue**, **SE Volume** and **Music Volume** (left/right change them), **Reset** (back to the title) and
**Exit**.

## Options

On the title screen, OPTION has GAME LEVEL (Easy, Normal, Hard), SE VOLUME, MUSIC VOLUME, LANGUAGE, JUMP BUTTON, FIRE BUTTON,
GALLERY (the pictures the ending unlocks) and EXIT. The original's full-screen, wait and vsync rows do nothing on the handheld and
are left out; music volume and the button choices are the port's own.

## Music

The original plays MIDI files. The port plays them with `soundfont.sf2` (TimGM6mb) in the port's folder. You can put another General
MIDI SoundFont in its place under the same name; small ones work best on this handheld.

## Saving

The game saves at the save points (talk to the Devil Statue). Your save, and the settings, are kept in `save/` in the port's
folder, not in the game folder.

## Saves, settings and logs

| File | What it is |
|--|--|
| `save/save.dat` | Your saved game |
| `save/settings.txt` | The options, and what the ending has unlocked |
| `log.txt`, `log.prev.txt` | What the port printed on its last two runs. Send these if you report a problem |

Tested on the SF3500; not tested on the other devices (SF3000, SF3000 HD, SF3100, GB350).
