# Crossy Road Clone

Hop across endless roads of traffic without being hit. The further you get, the faster the lanes; every road has a
traffic light, and when it is red the cars on that lane stop. Nine animals to play, three background tracks, a top-three
leaderboard and Continue. Everything needed to play is included; nothing has to be downloaded.

Select **Crossy Road Clone** under **Games → Ports** to start.

This is an unofficial fan project, not affiliated with, endorsed by, or connected to Hipster Whale, Yodo1, or the
"Crossy Road" game or trademark. It is an original game inspired by the open-source "Crossy Clone" by hydroshiba and
Group 01 (22CLC06), with its own code, artwork, sounds and music.

## Controls

| Button | What it does |
|---|---|
| D-pad | Hop: Up goes forward, Left and Right move along the road, Down hops back (never past the edge of the view) |
| A | Select in menus |
| B | Back |
| Start | Pause: Continue, Options, Save and Quit (Save and Quit keeps the run for **Continue** on the title screen) |
| Select | On the Leaderboard: reset all scores (it asks first) |
| Select + Start | Leave the game at once (a run in progress is saved) |

When you are hit, a CRASH banner shows while an ambulance drives in; then the Game Over screen follows. If your score
makes the top three you can enter a name: Up and Down change the letter, **A** moves to the next one, **B** deletes, **Start**
finishes.

## Options

| Option | What it does |
|---|---|
| Music, Sound | The two volumes |
| Skin | Chicken, duck, cat, pigeon, squirrel, bulldog, crow, rabbit or goat |
| Track | Which of the three tracks loops: Slow Crossing, Wooden Steps or Island Crosswalk (the music restarts when you change it) |
| Crash Banner | Shows or hides the CRASH banner when you are hit (on by default) |

## Saves and logs

The options, the top three and the run in progress are kept in `data/` in the port folder (`settings.txt`, `run.txt`).
Deleting the folder starts fresh. `log.txt` holds what the game printed on its last run, including its frame rate; send it
if you report a problem.

```text
roms/ports/crossy/
├── crossy.mipsel        # the game
├── crossy.pak           # sprites and sound effects
├── music/               # the three background tracks (Ogg Vorbis)
├── lib/                 # Ogg Vorbis decoder (Tremor) and libogg
├── data/                # your options, scores and saved run
└── log.txt              # what the game printed on its last run
```

## Credits and licence

Code, artwork, sound effects and music by AthruZ, under the **MIT licence** (`licenses/`, `NOTICE.md`; the full source is
the pinned `source/` submodule, from
[Kryptikone316/crossy-clone-port](https://github.com/Kryptikone316/crossy-clone-port)). Music is rendered with the FluidR3 GM
sound font (Frank Wen, MIT). Ogg Vorbis decoding by Tremor and libogg (Xiph.Org). Inspired by "Crossy Clone" by hydroshiba and
Group 01 (22CLC06), 2023.
