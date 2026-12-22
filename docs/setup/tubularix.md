# Tubularix

**Tubularix** is a Tetris-like game with a twist: in the tube modes the board is a ring seen from inside, so
pieces fall towards the centre and a line is a whole ring of blocks. It is by Miguel Escudero Gestal
(2008-2011, free software, GPL). This port runs the real game on the handheld, with music. Everything needed
is included and nothing has to be downloaded.

Select **Tubularix** under **Games → Ports** to start. Any button leaves the title screen.

## Modes

Choose one of six on the menu, or **X** to quit.

| Mode | The board |
|--|--|
| **Tube** | A ring seen from inside; pieces fall towards the centre and wrap round. |
| **Tube Rev** | The ring the other way round: pieces start at the centre and fall outwards. |
| **Open** | The well, but pieces wrap round the sides. |
| **Open Rev** | The same, upside down. |
| **Tetris** | The classic well. |
| **Tetris Rev** | The well upside down: pieces fall upwards. |

Rules and scoring are the game's own: complete a row (or ring) to clear it; every ten lines the game speeds up.

## Controls

| Button | Action |
|--|--|
| D-pad left and right | Move the piece (hold to keep moving) |
| D-pad down | Fall faster while held |
| D-pad up | Drop the piece at once |
| A | Turn the piece clockwise |
| B | Turn the piece anticlockwise |
| Start | Pause and resume |
| Select (while paused) | Back to the mode menu |
| L2 (while paused) | Music controls |
| Select + Start | Quit to the front-end |

In the **music controls**, up and down choose, **A** does it (previous track, next track, pause music, mute),
and **L2** closes them. Mute is remembered.

On the menu, the D-pad moves between modes and **A** or **Start** starts one. After a game ends, **A** or
**Start** goes back to the menu.

## Music

Six original tracks and eight public-domain pieces play in a shuffled order while you play. A calm title tune
plays on the title screen and mode menu and fades out when you pick a mode. To use your own music, put Ogg
Vorbis files in the port's `bgm/` folder (a tune for the title screen goes in `bgm/title/`). They should be
**48 kHz stereo**; other rates play at the wrong speed. The music in the port, and where each piece comes from,
is listed in `NOTICE.md` in the port folder.

## Colours

The board uses a high-contrast palette with light grid lines. To get the original grey look back, put an empty
file named `classic-colors` in the port's folder.

## Files

```text
roms/ports/tubularix/
├── tubularix                    # the game
├── run.sh                       # starts it
├── libQt5*.so.5 and others      # Qt 5.15 and the libraries it needs, bundled
├── plugins/platforms/           # Qt's framebuffer plugin
├── fonts/Vera.ttf
├── images/                      # title backdrop and mode menu pictures
├── bgm/                         # the music (bgm/title/ for the title screen)
├── licenses/ and NOTICE.md      # credits and licences
├── log.txt                      # what the game printed on its last run
└── log.prev.txt                 # ... and the run before
```

## Notes

* The game draws every picture in full and the screen is turned 90 degrees to match the panel; it runs at the
  game's own speed on the SF3500.
* `log.txt` ends with an `EXIT CODE:` line. Include it and `log.prev.txt` when reporting a problem.
* The port is free software (GPL-3.0-or-later). The source is in the port's `source/` folder, which is a link
  to <https://github.com/Kryptikone316/tubularix-port>.

## Supported devices

It draws straight to the framebuffer (`/dev/fb0`) through Qt rather than through TreeFrogUI's display driver, and
uses the sound driver TreeFrogUI selects for your device. It is tested on the SF3500 only. It is not expected to
work on devices whose panel is not a plain 480x854 (turned 90 degrees) framebuffer.
