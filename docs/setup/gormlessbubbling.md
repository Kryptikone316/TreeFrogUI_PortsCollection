# Gormless Bubbling

Gormless Bubbling is a freeware game from 2004 by eBullient Software: a one-screen platformer in which you trap the
enemies in bubbles and burst them, on your own or with a second player. This is an unofficial, fan-made port that runs it
on TreeFrogUI devices: the game was made with Game Maker 5.3A, and the port is a new program that reads the game's own
file and plays it. The source is at
[Kryptikone316/gormless-bubbling-port](https://github.com/Kryptikone316/gormless-bubbling-port). It is not made, checked
or endorsed by the game's makers.

This package does not include any part of the game. You download the game yourself, once.

## Getting the game's file

The game is a free download listed on <https://www.caiman.us/scripts/fw/f1343.html> ("Gormless Bubbling", freeware).

1. Download the game from that page. You get `gormlessbubbling.zip`.
2. Copy that file, as it is, to the card, into `roms/ports/gormlessbubbling/gamedata/`. You do not need to unzip it
   (`Gormless Bubbling.exe` from inside it works too). The Windows program is never run.

The folder then looks like this:

```text
roms/ports/gormlessbubbling/
└── gamedata/
    ├── PUT-GAME-DATA-HERE.txt     # the placeholder, can stay
    └── gormlessbubbling.zip       # or "Gormless Bubbling.exe"
```

Select **Gormless Bubbling** under **Games → Ports** to start. If the file is missing or in the wrong place the port does
not start; depending on the TreeFrogUI version you see a help screen with a link to this page, or you return to the menu.
Nothing is installed or unpacked onto the card.

## How to play

Blow a bubble at an enemy to trap it, then touch the bubble to burst it. If you wait too long the enemy gets out, angrier
than before. You can jump on top of your own bubbles, which is how some platforms are reached. Clear a screen to move on;
there are fifty.

## Controls

One player:

| Button | Action |
|--|--|
| Left / Right | Walk |
| Up or A | Jump |
| B, X, Y or R1 | Blow a bubble |
| Start | Back to the main menu (asks first) |
| Select | The port's menu |
| Select + Start (hold half a second) | Leave the game at once |

Two players share the one pad (choose **2 players** on the title screen):

| | Walk | Jump | Bubble |
|--|--|--|--|
| Player 1 | D-Pad Left / Right | D-Pad Up | L1 |
| Player 2 | Y / A | X | R1 |

On the title screen the D-Pad moves between the buttons and **A** presses the chosen one; **High scores** is below the
round buttons. Where the game says "Press
Space", press A or B.

## The port's menu (Select)

| Line | What it does |
|--|--|
| Resume | Back to the game |
| Screen | **original** (4:3, as the game was drawn) or **stretched** to the wide screen |
| Music, Sound effects | Volume of each |
| Back to level start | The game saves by itself at the start of every level |
| Save game, Load game | One save of your own |
| Controls | The list above |
| Main menu | Back to the title screen |
| Leave the game | Back to TreeFrogUI |

## High scores

When a game for one player ends and your score is among the best ten, you are asked for a name: **Up/Down** change the
letter, **Right** or **A** moves on, **Left** goes back, **Start** finishes. The **High scores** button on the title screen
shows the table at any time, and **Select** on the table erases it, after asking. The table is kept in
`save/highscores.txt`.

## How it differs from the desktop game

The levels, graphics, sounds and music are the original's, and so are the rules, except where a fault of the original got
in the way of play:

- enemies no longer get stuck jittering in place, inside a platform after breaking out of a bubble, or against a wall
- player 1 no longer starts one level caught on a platform
- a rock thrower stays a rock thrower after a bubble, and each one throws the way it faces
- losing a life sends the hurry-up ghost away and starts its clock again
 The 800x600 picture is reduced to the handheld's
screen. The original's MIDI music is played with a small General MIDI SoundFont (TimGM6mb), so the instruments sound a
little different from a PC's. The high-score table and its title-screen button, the yes/no box and the Select menu are the port's own. Tested on the
SF3500; not tested on the other devices (SF3000, SF3000 HD, SF3100, GB350).

## Saves, settings and logs

| File | What it is |
|--|--|
| `save/` | The level-start save, your own save and the high scores |
| `config.txt` | The settings, written when you change one |
| `soundfont.sf2` | The instruments for the music; another General MIDI SoundFont can take its place |
| `log.txt`, `log.prev.txt` | What the port printed on its last two runs. Send these if you report a problem |
