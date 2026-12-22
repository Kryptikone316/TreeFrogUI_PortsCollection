# Mini Golf

*Mini Golf* (also called *Mini Golf Adventure*) is a freeware Windows game from 2002 by Natomic Studios, with graphics and
design by Jake: ten holes of top-down mini golf, with coins to collect for bonus points, water, sand, teleporters and a
limit of 59 strokes for the whole course. This is an unofficial, fan-made port that runs it on TreeFrogUI devices: the game
is a Multimedia Fusion 1.5 program, and the port is a new program that reads the game's own files and plays them. The
source is at [Kryptikone316/natomic-minigolf-port](https://github.com/Kryptikone316/natomic-minigolf-port). It is not made,
checked or endorsed by the game's makers.

This package does not include any part of the game. You download the game yourself, once.

## Getting the game's file

The game is a free download listed on <https://www.caiman.us/scripts/fw/f325.html> ("Mini Golf", freeware, 2002).

1. Download the game from that page. You get `minigolf.zip`.
2. Copy that file, as it is, to the card, into `roms/ports/minigolf/gamedata/`. You do not need to open the zip, and the
   installer inside it is never run: the port reads the game's files from inside it. The installer itself
   (`minigolf.exe`), or `golf.exe` from an installed copy, works too.

The folder then looks like this:

```text
roms/ports/minigolf/
└── gamedata/
    ├── PUT-MINIGOLF-HERE.txt     # the placeholder, can stay
    └── minigolf.zip              # or minigolf.exe, or golf.exe
```

Select **Mini Golf** under **Games → Ports** to start. If the file is missing or in the wrong place, TreeFrogUI shows a help
screen with a link to this page instead. Nothing is installed or unpacked onto the card.

## The opening menu

Before the game, the port shows a small menu. **D-Pad** moves, **A** or **Start** selects, **B** goes back.

| Line | What it does |
|--|--|
| Play | Start the game (its own title screen comes first: Lets go!, Tutorial, Quit). Play the tutorial first |
| High Scores | The best ten, kept on the card. The game's online scoreboard no longer exists. Under the list, **Reset scores** wipes the table, after asking: **A** resets, **B** keeps it |
| Options | Sound effects, Music, Volume |
| Exit | Back to the TreeFrogUI menu |

Your choices are kept in `config.txt` in the port's folder: plain `name = value` lines with comments, editable by hand.
Deleting the file gives the normal settings back.

## Controls

| Button | Action |
|--|--|
| Left / Right | Aim (hold the button) |
| Up / Down | More / less power |
| L1 / R1 | Less / more power, a little at a time |
| A (or B) | Hit the ball; choose; next line of the tutorial |
| Start | On the course: the pause menu |
| Select + Start (hold half a second) | Leave the game at once |

The pause menu has **Resume Play** (Start or B does the same), **Options** (sound effects, music, volume) and **Exit to Main
Menu**, which gives up the round and returns to the game's own title screen.

## High scores

When you finish the course and your score is among the best ten, you are asked for a name: **Up/Down** change the letter,
**Right** or **A** moves on, **Left** or **B** goes back, **Start** finishes. The table is kept in `save/scores.txt`.

## Music

The original plays MIDI files. The port plays them with `soundfont.sf2` (TimGM6mb, in the port's folder). Another General
MIDI SoundFont under the same name replaces it; small ones work best on the handheld.

## How it differs from the desktop game

The game's holes, rules, graphics, sounds and music are the original's, drawn at its own 640x480 size with black bars left
and right so the picture keeps its shape on the wide screen. The online scoreboard is replaced by the local high scores. The
opening menu and the pause menu are new. Not tested on the other devices (SF3000, SF3000 HD, SF3100, GB350).

## Saves, settings and logs

| File | What it is |
|--|--|
| `save/scores.txt` | The high scores |
| `config.txt` | The options |
| `log.txt`, `log.prev.txt` | What the port printed on its last two runs. Send these if you report a problem |
