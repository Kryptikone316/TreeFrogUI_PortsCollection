# Celeste Classic

*Celeste Classic* is the PICO-8 platformer by Maddy Thorson and Noel Berry (2015), the small game that grew into *Celeste*. You
climb Celeste Mountain one screen at a time: run, jump, leap off walls and dash in any of eight directions, once until you land, to get
past spikes, falling blocks and springs, and collect strawberries on the way. This is an unofficial, fan-made port that runs it on
TreeFrogUI devices, using [ccleste](https://github.com/lemon32767/ccleste) by lemon32767 (a C translation of the game). The source
is at [Kryptikone316/cceleste-port](https://github.com/Kryptikone316/cceleste-port). It is not made, checked or endorsed by the
game's authors.

This port does not include the game's graphics, sound effects or music. You download one free file and put it on the card, once.
It takes about two minutes.

## What you need

- The port installed from the Ports Collection (the **requiring game data** package), so that the folder
  `roms/ports/celesteclassic/` exists on the card.
- A computer to download one file and copy it to the card.

## Step 1: Download the game's files

1. Open the [ccleste v1.4.0 release page](https://github.com/lemon32767/ccleste/releases/tag/v1.4.0).
2. Scroll down to **Assets** and click **`ccleste-win.zip`** (about 3 MB). It is a Windows download, but the port only uses the
   `data` folder inside it. Ignore the other file there (`ccleste.3dsx`).

## Step 2: Copy it to the card

Put the card in your computer and copy `ccleste-win.zip` into this folder, **as it is**:

```text
roms/ports/celesteclassic/gamedata/
```

- **Do not unzip it.** The port reads the files from inside the zip.
- The name does not matter: if your browser saved it as `ccleste-win (1).zip`, that works too.
- The folder then looks like this:

```text
roms/ports/celesteclassic/
└── gamedata/
    ├── PUT-GAME-DATA-HERE.txt     # the placeholder, can stay
    └── ccleste-win.zip
```

Other ways that work, if you prefer them: the zip from GitHub's **Code → Download ZIP** on the ccleste repository, or an unpacked
copy: put the zip's `data` folder itself into `gamedata/`, so that `gamedata/data/gfx.bmp` exists.

## Step 3: Play

Put the card back, and select **Celeste Classic** under **Games → Ports**.

You get the game's title screen with the CELESTE mountain logo, music, and a menu under it:

| Menu item | What it does |
|--|--|
| **Play Celeste Classic** | Starts the game, from the first room |
| **High Score** | Shows your best run (see below), and lets you reset it |
| **Options** | Sound effects, music and mute settings, and screenshake |
| **Exit Game** | Back to the front-end |

Move with up / down and choose with **A**. **B** goes back. After **Play**, the game runs as the original does: the flash, the music
change, and the first room (100 m).

## Controls

| Button | Action |
|--|--|
| D-pad | Move; look up or down; aim the dash |
| A | Jump (also off a wall you are pressed against) |
| B | Dash |
| Start | Pause menu |
| X | Screenshake on / off |
| L1 + R1 (hold about a second) | Start the game over, from its title screen |
| Select + Start (hold) | Leave the game at once |

In the menus: up / down move, left / right change a setting (hold to repeat), **A** chooses, **B** goes back.

The game itself has no save: a run always starts from the first room.

## Pause menu

**Start** pauses the game and opens a menu: **Continue** (or press Start or B again), **Options** (the same screen as in the main
menu, so you can change the volume while the game is paused and hear it straight away) and **Main Menu**, which ends the run and
goes back to the title menu.

## High score

The game keeps no score of its own, so the port keeps the best run it has seen, shown **stage first, then score**:

- **Stage** is the furthest room you have reached, as the game names it: `100 m` up to `3000 m`, `old site`, or `summit`.
- **Score** is the number of strawberries you had collected in that run.

A run beats the best one if it reaches a further stage, or the same stage with more strawberries. It is saved when you pause, go back to the menu or
leave, so it counts even if you stop halfway. Choose **High Score** in the main menu and press **X** to reset it (you are asked to confirm with **A**, or **B** to cancel).

## Options

| Option | What it does |
|--|--|
| Sound effects | On / off |
| Effects volume | 0 to 10 |
| Music | On / off |
| Music volume | 0 to 10 |
| Mute all | Silences everything at once, and keeps the other settings as they are |
| Screenshake | On / off (the X button does the same during the game) |

Changes apply at once, and are remembered.

## If it does not start

If the screen goes black for a moment and you are back in the menu, the port could not find the game's files, and nothing is
wrong with the card. (A front-end that supports it shows a help page with a link to this guide; older ones, such as
TreeFrogUI v1.9.0, just return to the menu.) Check, in this order:

| Check | What to do |
|--|--|
| Is the file in the right folder? | It must be directly in `roms/ports/celesteclassic/gamedata/`, not in a subfolder of it and not one level up |
| Is it still a zip? | Do not unzip it (or, if you did, the folder must be named `data` and sit in `gamedata/`, with `gfx.bmp` inside) |
| Is it the right file? | It must be `ccleste-win.zip` from the **v1.4.0** release (or the repository zip). The 3DS file `ccleste.3dsx` does not work |
| Did the download finish? | The file should be about 3 MB (2,972,378 bytes). Download it again if it is much smaller |
| Is there more than one zip in `gamedata/`? | That is fine, the port tries each, but remove any that are broken or partial |

`roms/ports/celesteclassic/log.txt` is only written when the port really started, so if the black flash happened and the log's time
has not changed, the files are not where the port looks (the first rows above). If the log is new, it ends with `EXIT CODE:` and, above
that, says what it did not find (for example `gamefs: missing data/gfx.bmp`, or that a zip has no `data` folder). Send that file when
you report a problem.

If the game runs but has no sound, the log lists the sound it could not load (`snd…` or `mus…`); that points to an incomplete
download, so download the zip again.

## Files the port writes

| File | What it is |
|--|--|
| `save/settings.txt` | Your options |
| `save/scores.txt` | Your high score. Delete it, or reset it in the menu, to start over |
| `log.txt`, `log.prev.txt` | What the port printed on its last two runs |
| `log.short.txt` | The log of a run that lasted under 10 seconds (a launch that dropped straight back to the menu) |

## Other ways to play it

The card also has PICO-8 players (the **fake08**, **picante8** and **retro8** cores, under the PICO-8 system). If you own or have
downloaded the *Celeste Classic* cartridge (`Celeste.p8.png`, from the game's page on the Lexaloffle BBS), you can put it in
`roms/pico8` and play the original cartridge that way. That is the right choice for the rest of the PICO-8 library, and for the
cartridge exactly as its authors published it.

This port is the dedicated alternative. It runs the game's own code natively (ccleste) and does not need the cartridge. It starts
from its own entry under **Games → Ports** with box art, and adds what the cartridge has no room for: the menu, a high score
(stage and strawberries), a pause menu, and separate on / off and volume settings for effects and music with a mute, all remembered
between sessions.

Tested on the SF3500; not tested on the other devices (SF3000, SF3000 HD, SF3100, GB350).
