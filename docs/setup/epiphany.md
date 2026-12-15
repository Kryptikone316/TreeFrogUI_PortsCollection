# Epiphany

Epiphany is a free Boulder Dash style game: dig through the earth, collect the gems, dodge the falling boulders and the
bombs, and reach the exit before the time runs out. There are 23 levels. Each has a minimum score to reach before the exit
opens (emeralds are worth 1, sapphires 3) and a time limit, and coloured doors need the key of their colour.

This is Giuseppe D'Aquì and Giuseppe Martino's Epiphany 0.7.0
([sourceforge.net/projects/epiphany](https://sourceforge.net/projects/epiphany/), GPL) ported to the Datafrog SF3500,
with a pause menu and five looks to choose from. Everything needed to play is included; nothing has to be downloaded.

Select **Epiphany** under **Games → Ports** to start.

## Controls

In the menus, the **D-pad** moves and changes a value (level, volumes, season), and **A** or **Start** selects; **B** goes back.

| Button | In a level |
|---|---|
| D-pad | Walk and dig |
| A / B / X / Y | Snap: eat or dig the square next to you without moving. Also "continue" after a death |
| Start | Pause menu: Resume, Sound Volume, Music Volume, Restart Level, Exit to Main Menu (**B** also resumes) |
| Select (tap) | Give the level up and go back to the menu |
| Select + Start | Leave the game at once, from anywhere (the settings and your progress are saved) |

## Watch out for the sapphires

A boulder that is *falling* and lands on a sapphire destroys it. Where a boulder, an emerald and a sapphire are stacked,
take the sapphire first (from the side or from below), then the rest. If the gems left on the map can no longer reach the
score the exit needs, the bar at the bottom shows **Gem lost! Restart**: open the pause menu with Start and choose Restart
Level.

## Options

| Option | What it does |
|---|---|
| Sound Volume, Music Volume | The two volumes |
| Season | **Classic** (the original artwork), **Spring**, **Summer**, **Autumn** or **Winter**. Only the pictures change; the game does not. The seasons use flat colours so that earth, walls and rocks stay easy to tell apart on the small screen (`SEASONS.md`) |
| Reset Game | Back to level 0. Press **A** on it, then **A** again to confirm; moving the cursor away cancels. Volumes and season are kept |

## Saves and logs

Your volumes, season and the highest level you have unlocked are kept in `.epiphany` in the port folder. Deleting it starts
from level 0. `log.txt` holds what the game printed on its last run; send it if you report a problem.

```text
roms/ports/epiphany/
├── epiphany.mipsel      # the game
├── data/                # levels, pictures, sounds and music (data/themes holds the four seasons)
├── .epiphany            # your settings and progress
└── log.txt              # what the game printed on its last run
```

## Credits and licence

Epiphany 0.7.0: code and level design by Giuseppe D'Aquì and Giuseppe Martino, graphics by Giuseppe D'Aquì and Antonio
Malara, music and sounds from the original release. It is free software under the **GNU General Public License, version 2
or later**, and so is this port (`licenses/`, `NOTICE.md`; the full source is the pinned `source/` submodule, from
[Kryptikone316/epiphany-port](https://github.com/Kryptikone316/epiphany-port)). The SF3500 port, the pause menu, the
seasons and the Reset Game option are by AthruZ; the display, audio and gamepad glue is derived from TreeFrogUI's pico286
SF3000 patch.
