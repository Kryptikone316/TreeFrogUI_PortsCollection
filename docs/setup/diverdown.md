# Diver Down

Diver Down is a stealth platformer by Delta-key and Sklaiser (Escada Games), made for Godot Wild Jam #2: you jump
and dive into the ground, walls and ceilings to get through twenty short stages of spotlights, spikes and doors. This is an unofficial, fan-made port that runs it on TreeFrogUI devices: the game is a
Godot 3 project, and the port is a build of Godot 3.5.3 for the device that draws in software. The source is at
[Kryptikone316/diver-down-port](https://github.com/Kryptikone316/diver-down-port). It is not made, checked or endorsed
by the game's makers.

This package does not include the game. You download the game's own file yourself, once.

## Getting the game's file

What you need is one file, `diverDown.pck`. It is in the game's free Linux download, on a PC.

1. Open the game's page: <https://escada-games.itch.io/diver-down>
2. Download the **Linux** version (the itch.io download is free). Use version 1.1 or later; the original jam build does
   not run on this engine.
3. Open the download and take `diverDown.pck` out of it. The other files are not needed.
4. Copy `diverDown.pck` to the card, into `roms/ports/diverdown/gamedata/`.

The folder then looks like this:

```text
roms/ports/diverdown/
└── gamedata/
    ├── PUT-GAME-DATA-HERE.txt   # the placeholder, can stay
    └── diverDown.pck
```

Select **Diver Down** under **Games → Ports** to start. If the file is missing or in the wrong place, the game does not
start; front-ends that have the missing-files screen show a help screen with a link to this page. Your file is only read,
never changed.

## The settings screen

Before the game starts, a small screen asks how to run it. **D-Pad** moves, **A** changes or selects, **Start** starts.

| Line | What it does |
|--|--|
| Start game | Go on to the game |
| Effects: Full / Medium / Light | The splash drops that fly off when she dives are the heaviest thing for this processor. **Full** is the game as made. **Medium** keeps at most 36 drops alive at a time, **Light** at most 12 (the oldest are removed first). A new install starts on **Medium**, a good middle; Light is the fastest |
| Sound: On / Off | Off does not start the sound driver at all |
| Exit | Leave without starting |

Your choices are kept in `settings.ini` in the port's folder: plain `key=value` lines with comments (`effects=full|medium|light`,
`sound=on|off`, `show_menu=yes|no`), editable by hand. With `show_menu=no` the screen is skipped and the game starts at
once; hold **Select** while it starts to get the screen back.

## Controls

| Button | Action |
|--|--|
| D-Pad | Move; aim the dive |
| A or X | Jump |
| B or Y | Dive (hold a direction towards a wall, floor or ceiling) |
| Start | Pause |
| Select | Restart the stage |
| L1 + R1 | Mute |
| Select + Start | Leave the game at once |

The hints on screen in the desktop game name keyboard keys; the port shows the buttons instead (`text.ini`). The layout
can be changed in `keymap.ini`.

## How it differs from the desktop game

The game runs from its own file, unchanged. The processor has no graphics chip, so a few things are drawn differently:
the ripple when diving is drawn by the processor with slightly harder edges, the aim arrow is a little larger so that its
direction reads at this resolution, and the screen is not darkened while she is submerged; instead she sinks into the
ground as a dark, smoky shape. The game runs at roughly 25 to 35 frames per second on the SF3500, a little less in the
busiest moments; Medium or Light help there. Tested on the SF3500 only. Played on the device from the first stage to Stage 14; Stages 15 to 21 and the end screen are checked only in an emulator so far.

## Saves, settings and logs

| File | What it is |
|--|--|
| `save/` | The game's settings and progress |
| `settings.ini` | The settings screen's choices |
| `log.txt`, `log.prev.txt` | What the port printed on its last two runs. Send these if you report a problem |

An empty file named `debug` in the port's folder switches on timing, memory and profile lines in `log.txt`.
