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

You should see the black, starry title screen with the CELESTE mountain logo, and hear music. Press **A** (or **B**) to
begin. The "X+C" on the title screen is the PICO-8 version's key names; here, A and B do the same.

## Controls

| Button | Action |
|--|--|
| D-pad | Move; look up or down; aim the dash |
| A | Jump (also off a wall you are pressed against) |
| B | Dash |
| Start | Pause |
| X | Screenshake on / off |
| L1 + R1 (hold about a second) | Back to the start of the game |
| Select + Start (hold) | Leave the game at once |

The game has no save: it always starts from the title screen, and the pause menu is only a pause.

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
| `log.txt`, `log.prev.txt` | What the port printed on its last two runs |
| `log.short.txt` | The log of a run that lasted under 10 seconds (a launch that dropped straight back to the menu) |

Tested on the SF3500; not tested on the other devices (SF3000, SF3000 HD, SF3100, GB350).
