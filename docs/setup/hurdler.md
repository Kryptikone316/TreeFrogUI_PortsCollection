# Hurdler

Hurdler is a freeware game from 2003 by KNPMASTER (programming) and MasterRaichu (art), made for The Games Page. Your runner
runs by himself; you choose the jump that clears each hurdle, wall or hole, and try to reach the yellow balloon at the end
of each of the 30 levels. This is an unofficial, fan-made port that runs it on TreeFrogUI devices: the game is a
Multimedia Fusion 1.5 program, and the port is a new program that reads the game's own files and plays them. The source is at
[Kryptikone316/hurdler-port](https://github.com/Kryptikone316/hurdler-port). It is not made, checked or endorsed by the
game's makers.

This package does not include any part of the game. You download the game yourself, once.

## Getting the game's file

The game is a free download listed on <https://www.caiman.us/scripts/fw/f2489.html> ("Hurdler", freeware, 2003).

1. Download the game from that page. You get `hurdler_installer.zip`, or `hurdler_installer.exe`.
2. Copy that file, as it is, to the card, into `roms/ports/hurdler/gamedata/`. You do not need to open the zip, and the
   installer is never run: the port reads the game's files from inside it.

The folder then looks like this:

```text
roms/ports/hurdler/
└── gamedata/
    ├── PUT-GAME-DATA-HERE.txt     # the placeholder, can stay
    └── hurdler_installer.zip      # or hurdler_installer.exe
```

Select **Hurdler** under **Games → Ports** to start. If the file is missing or in the wrong place, TreeFrogUI shows a help
screen with a link to this page instead. Nothing is installed or unpacked onto the card.

## The opening menu

Before the game, the port shows a small menu. **D-Pad** moves, **A** or **Start** selects, **B** goes back.

| Line | What it does |
|--|--|
| Play | Start the game (its own title screen comes first) |
| High Scores | The best ten, kept on the card. The game's online scoreboard no longer exists. **X** or **Y** here wipes the table, after asking |
| Options | See below |
| Exit | Back to the TreeFrogUI menu |

| Option | What it does |
|--|--|
| Video | **Whole level**: the game's 1024-wide program, scaled down so the whole level is on the screen (the default). **Close up**: the 640-wide program at full size, with the picture following the runner. Takes effect when you press Play |
| Sound effects, Music, Volume | Sound settings |
| Music mixing | **Light** leaves more of the processor to the game and loses a little of the music's brightness; **Full** is full quality |
| Game speed | 50% to 100%; 100% is the original speed |

Your choices are kept in `config.txt` in the port's folder: plain `name = value` lines with comments, editable by hand.
Deleting the file gives the normal settings back.

## Controls

| Button | Action |
|--|--|
| Up (or X) | High jump |
| Down (or B) | Normal jump |
| Right (or A) | Long jump |
| Left (or Y) | Short hop |
| Start | Start / confirm; in a level, the pause menu |
| Select | Back (the original's Esc key) |
| Select + Start (hold half a second) | Leave the game at once |

In the menus, **A** and **B** both confirm. The pause menu has **Resume Play**, **Options** (sound effects, music, volume)
and **Exit to Main Menu**, which gives up the level and returns to the game's own title screen (Start, High-Scores,
Instructions, Exit).

## High scores

When a game ends and your score is among the best ten, you are asked for a name: **Up/Down** change the letter, **Right**
or **A** moves on, **Left** or **B** goes back, **Start** finishes. The table is kept in `save/scores.txt`.

## How it differs from the desktop game

The game's levels, rules, graphics and music are the original's. It is drawn into a 640x360 frame that the device stretches
to the screen; the whole-level view reduces the 1024-wide window to fit, and the game's text is redrawn larger so that it
reads on the small screen. The online scoreboard is replaced by the local high scores. The pause menu is new. Not tested on
the other devices (SF3000, SF3000 HD, SF3100, GB350).

## Saves, settings and logs

| File | What it is |
|--|--|
| `save/scores.txt` | The high scores |
| `config.txt` | The options |
| `log.txt`, `log.prev.txt` | What the port printed on its last two runs. Send these if you report a problem |
