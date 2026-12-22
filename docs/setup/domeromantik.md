# Dome Romantik

Dome Romantik is a game by Bippinbits (René Habermann): you dig for resources under a dome while waves of monsters come,
and spend what you find on upgrades. This is an unofficial, fan-made port that runs it on TreeFrogUI devices: the game is a
Godot 3 project, and the port is a build of Godot 3.5.3 for the device that draws in software. The source is at
[Kryptikone316/dome-romantik-port](https://github.com/Kryptikone316/dome-romantik-port). It is not made, checked or
endorsed by the game's makers.

This package does not include the game. You download the game's own file yourself, once.

## Getting the game's file

What you need is one file, `domeromantik_linux.x86_64`. It is the game's free Linux download, on a PC.

1. Open the game's page: <https://bippinbits.itch.io/dome-romantik>
2. Download the **Linux** version (the itch.io download is free).
3. Take `domeromantik_linux.x86_64` out of the download. Nothing else is needed.
4. Copy it to the card, into `roms/ports/domeromantik/gamedata/`.

The folder then looks like this:

```text
roms/ports/domeromantik/
└── gamedata/
    ├── PUT-GAME-DATA-HERE.txt   # the placeholder, can stay
    └── domeromantik_linux.x86_64
```

Select **Dome Romantik** under **Games → Ports** to start. If the file is missing or in the wrong place, TreeFrogUI shows a
help screen with a link to this page instead. The file is only read, never run or changed: the game inside it is loaded by
the port's own engine.

## The settings screen

Before the game starts, a small screen asks how to run it. **D-Pad** moves, **A** changes or selects, **Start** starts.

| Line | What it does |
|--|--|
| Start game | Go on to the game |
| Sound: On / Off | Off does not start the sound driver at all |
| Exit | Leave without starting |

Your choices are kept in `settings.ini` in the port's folder: plain `key=value` lines with comments (`sound=on|off`,
`show_menu=yes|no`), editable by hand. With `show_menu=no` the screen is skipped and the game starts at once; hold
**Select** while it starts to get the screen back.

## Controls

| Button | Action |
|--|--|
| D-Pad | Move; choose upgrades |
| A, B, X or Y | Dig, use, buy, accept |
| Start | Pause |
| Select | Back / cancel |
| Start (on the ending screen) | Back to the title screen, to play again |
| Select + Start | Leave the game at once |
| L1 or R1 (held) + D-Pad | Mouse pointer: the D-pad moves it, **A** is a left click, **B** a right click; letting go hides it |

The game was made for keyboard and mouse. Playing needs only the buttons; the mouse is for the buttons of the pause menu
(difficulty, mute and so on). The hints on screen name keyboard keys. The layout and the pointer speed can be changed in
`keymap.ini`.

## How it differs from the desktop game

The game runs from its own file, unchanged. The game is drawn for a 1920x1080 screen; here it is shown in a 640x360 frame,
and the processor has no graphics chip, so it is drawn in software and runs slower than the desktop game, especially when
much of the screen changes at once. The text is made larger so that it reads on the small screen (`nodes.ini`), the
title and ending labels are moved up to stay on the screen, and the ending's web-link button is moved clear of the text
(it does nothing useful without a network). Not tested on the other devices.

## Saves, settings and logs

| File | What it is |
|--|--|
| `save/` | The game's settings and progress |
| `settings.ini` | The settings screen's choices |
| `log.txt`, `log.prev.txt` | What the port printed on its last two runs. Send these if you report a problem |

An empty file named `debug` in the port's folder switches on timing, memory and profile lines in `log.txt`.
