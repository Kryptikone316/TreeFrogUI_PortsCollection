# Pocket Tactics

Pocket Tactics is a GameBoy-styled tactics game by Team Potato, made for GBJAM 8 (2020): you lead a small band of
units across turn-based maps, with a story told in short dialogue scenes, and every picture is drawn for a 160x144
screen. This is an unofficial, fan-made port that runs it on TreeFrogUI devices: the game is a Godot 3 project, and the
port is a build of Godot 3.5.3 for the device that draws in software (the game's file was made with 3.3.4, which the newer engine opens). The source is at
[Kryptikone316/pocket-tactics-port](https://github.com/Kryptikone316/pocket-tactics-port). It is not made, checked or
endorsed by the game's makers.

This package does not include the game. You download the game's own file yourself, once.

## Getting the game's file

What you need is one file, `pocket_tactics.pck`. It is in the game's free Linux download, on a PC.

1. Open the game's page: <https://team-potato.itch.io/pocket-tactics>
2. Download the **Linux** version (`pocket-tactics-linux.zip`; the itch.io download is free).
3. Open the zip and take `pocket_tactics.pck` out of it. The `.x86_64` file in the zip is not needed.
4. Copy `pocket_tactics.pck` to the card, into `roms/ports/pockettactics/gamedata/`.

The folder then looks like this:

```text
roms/ports/pockettactics/
└── gamedata/
    ├── PUT-GAME-DATA-HERE.txt   # the placeholder, can stay
    └── pocket_tactics.pck
```

Use the file from the authors' page. A Godot game file carries the game's scripts, and the engine runs whatever scripts are in the file it is given, so a copy from anywhere else is best avoided.

Select **Pocket Tactics** under **Games → Ports** to start. If the file is missing or in the wrong place, TreeFrogUI
shows a help screen with a link to this page instead. Your file is only read, never changed.

## The settings screen

Before the game starts, a small screen asks how to run it. **D-Pad** moves, **A** changes or selects, **Start** starts.

| Line | What it does |
|--|--|
| Start game | Go on to the game |
| Display: Fast / Sharp | **Fast**: a small 256x144 frame that the display hardware scales up; lighter on the CPU, slightly soft edges. This is the default. **Sharp**: a 640x480 frame with an exact 3x zoom of the game, pixel-exact with black bars; a little heavier |
| Sound: On / Off | Off does not start the sound driver at all |
| Exit | Leave without starting |

Your choices are kept in `settings.ini` in the port's folder: plain `key=value` lines with comments (`display=fast|sharp`,
`sound=on|off`, `show_menu=yes|no`), editable by hand. With `show_menu=no` the screen is skipped and the game starts at
once; hold **Select** while it starts to get the screen back.

## Controls

| Button | Action |
|--|--|
| D-Pad | Move the cursor and menus |
| A | Accept (select, attack, talk) |
| B | Cancel (back; changes the active character on the map) |
| Start | Pause menu |
| Select | Back |
| Select + Start | Leave the game at once |

## Saves, settings and logs

| File | What it is |
|--|--|
| `save/` | The game's settings and progress |
| `settings.ini` | The settings screen's choices |
| `log.txt`, `log.prev.txt` | What the port printed on its last two runs. Send these if you report a problem |

Known upstream issue, not caused by the port: after beating the enemy side, units that cannot reach the well can leave
a level stuck.
