# Atomiks

*Atomiks* is Mateusz Viste's remake of **Atomix**, the puzzle game by Softtouch & RoSt (Thalion Software, 1990). You slide
atoms around a walled field until they form the molecule shown on the left. An atom keeps moving until it hits a wall or
another atom, so the order of your moves matters. There are 30 levels, each against the clock. This is an unofficial,
fan-made port that plays as the original does on TreeFrogUI devices. The source is at
[Kryptikone316/atomiks-port](https://github.com/Kryptikone316/atomiks-port). It is not made, checked or endorsed by the
game's authors.

This port does not include the game's graphics, levels, sounds or music. You download one free file and put it on the
card, once.

## What you need

- The port installed from the Ports Collection (the **requiring game data** package), so that the folder
  `roms/ports/atomiks/` exists on the card.
- A computer to download one file and copy it to the card.

## Step 1: Download the game

Open the [Atomiks 1.0.4.1 download folder](https://sourceforge.net/projects/atomiks/files/v1.0.4.1/) and download
**`atomiks-1.0.4.1.tar.gz`** (about 1.5 MB). This is the source release. The Windows `.zip` beside it does **not** work.

## Step 2: Copy it to the card

Copy the file into this folder, **as it is**:

```text
roms/ports/atomiks/
└── gamedata/
    ├── PUT-GAME-DATA-HERE.txt       # the placeholder, can stay
    └── atomiks-1.0.4.1.tar.gz
```

- **Do not unpack it.** The port reads the files from inside it.
- The name does not matter if it still ends in `.tar.gz`, `.tgz` or `.tar`, so a second copy called
  `atomiks-1.0.4.1 (1).tar.gz` works too.
- An unpacked copy also works: put the `atomiks-1.0.4.1` folder, or just its `data.h` and `levels.h`, into `gamedata/`.

## Step 3: Play

Select **Atomiks** under **Games → Ports**. The title picture and the logo are the port's own drawings; everything else
is the game's. Choose **Play** on the first screen. After the title and three short screens, choose a level with left and
right and press **A**.

## Launcher and pause menu

The port starts at a launcher that shows the highest level you have solved. From it you can play, turn sound effects and
music on or off and set their volume (**A** and left/right), choose the button style, **reset progress** (the levels lock
again; high scores are kept) or quit. **Button style:** *Original* keeps presses made while something is moving and
repeats a held direction; *No repeat* only keeps the presses.

**Start** pauses a level, with the board hidden and the clock stopped: sound, music, **restart level** or **main menu**
(level select). The original has no music during levels; the tune plays while the music row is selected, to set its volume.

## Controls

The game's own text names keyboard keys. **ENTER** is the **A** button and the cursor keys are the D-pad.

| Button | Action |
|--|--|
| D-pad | Move the cursor; with an atom held, push it that way; in level select, choose a level |
| A | Grab or release an atom; confirm |
| B | Back to level select; from level select, back to the launcher |
| L1 / R1 | First / furthest unlocked level, in level select |
| Start | Pause menu, during a level |
| Select + Start (held together) | Leave the game at once |

Your unlocked levels and high scores are saved after each completed level; sound and button settings in `settings.cfg`.

## If it does not start

If the screen goes black for a moment and you are back in the menu, check `roms/ports/atomiks/log.txt`.

| Check | What to do |
|--|--|
| Is the file in the right folder? | It must be in `roms/ports/atomiks/gamedata/` |
| Is it the right download? | `atomiks-1.0.4.1.tar.gz`, not the `win32.zip` |
| Did the download finish? | The file should be 1,497,851 bytes |

If there is no `log.txt`, or its time has not changed, the port did not find the file at all. A new log ends with an
`EXIT CODE:` line, and above it says what was wrong. Send that file when you report a problem.

## Supported devices

The port loads the display and audio driver that TreeFrogUI selects for your device (it reads it from
`/tmp/tfdevice.env`). It is tested on the SF3500. The SF3000, SF3000 HD, SF3100 and GB350 use the same method and should
work, but have not been tested. It does **not** run on the R36SX and R36HD, which write to the framebuffer directly.
