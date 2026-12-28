# A Game with a Kitty

*A Game with a Kitty* is a freeware platform adventure for Windows (2005, version 1.4) by Bernie, developed for Fallen Angel Industries,
with music by Sean Cameron. You play a cat, talk to the characters you meet, and make your way through caves, towers and other places
on the world map. This is an unofficial, fan-made port that runs it on TreeFrogUI devices: the game was made with Multimedia Fusion 1.5,
and the port is a new program that reads the game's own files and plays them. The source is at
[Kryptikone316/A-Game-With-A-Kitty-port](https://github.com/Kryptikone316/A-Game-With-A-Kitty-port). It is not made, checked or
endorsed by the game's creators.

This package does not include any part of the game. You download the game yourself, once. It takes about two minutes.

## Getting the game's files

The game is a free download on <https://www.caiman.us/scripts/fw/f1977.html> (the author's own page is
<https://www.origamihero.com/ori6/games.php>).

1. Download the game from that page. You get `kitty.zip`.
2. Copy that file, as it is, to the card, into `roms/ports/agamewithakitty/gamedata/`. You do not need to open the zip: the port reads
   the game's files from inside it. An unpacked copy works as well: put `kitty.app` and the `.xm` music files into `gamedata/` instead.
   (The download's `kitty.exe` is only the Windows starter; the port does not use it.)

The folder then looks like this:

```text
roms/ports/agamewithakitty/
└── gamedata/
    ├── PUT-GAME-DATA-HERE.txt     # the placeholder, can stay
    └── kitty.zip                  # or the unpacked kitty.app and .xm files
```

Select **A Game with a Kitty** under **Games → Ports** to start. If the files are missing or in the wrong place, TreeFrogUI shows a help
screen with a link to this page instead. Nothing is installed or unpacked onto the card.

## Controls

| Button | Action |
|--|--|
| D-pad | Move; Up talks to someone and enters doors |
| A or B | Jump; choose in the menus (the original's Shift key) |
| X, Y, L1 or R1 | Run; Up + run = charge (both are learned during the game) |
| Start | Pause |
| Select | Back to the game's title screen; on the title screen, to the opening menu |
| Select + Start (hold half a second) | Leave at once |

To talk, stand beside the character, facing them, and press Up. For switches and save points, stand in front of them.

## The opening menu

**Play Game** starts the game with your settings, **Settings** opens the list below, and **Exit Game** returns to the handheld's menu.
Up and Down choose, A selects; in Settings, Left and Right change a value and B goes back.

| Setting | What it does |
|--|--|
| Sound effects, Music | On or off |
| Volume | Sounds and music together, on top of the handheld's own volume |
| FPS | 25 to 50. This is the speed of the whole game: 50 (normal) is the original's full speed; lower numbers play slower and keep up better in busy places |
| Scenery | The background in the first cave and Lake Asgath. "Fewer" (normal) leaves out one layer to draw faster; "Full" is as in the original |
| Music mixing | "Light" (normal) leaves more time for the game and loses a little of the music's brightness; "Full" is full quality |
| Reset save data | Erases your saved game and all progress, after asking (press X). The old file stays behind as `save1.sav.erased`, which the game never reads; renaming it back to `save1.sav` undoes the reset |

The settings are kept in `config.txt` in the port's folder, which can also be edited by hand; delete it to get the normal settings back.

## Saving

The game saves where the original does (at its save points). Saves are kept in `save/` in the port's folder, and your `gamedata/` folder is
never changed.

## Files the port writes

| File | What it is |
|--|--|
| `save/save1.sav` | Your saved game |
| `config.txt` | The settings |
| `log.txt`, `log.prev.txt` | What the port printed on its last two runs. Send these if you report a problem |

Tested on the SF3500; not tested on the other devices (SF3000, SF3000 HD, SF3100, GB350).
