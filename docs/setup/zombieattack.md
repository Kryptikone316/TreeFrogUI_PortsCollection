# Zombie Attack

*Zombie Attack* is a top-down farmyard shooter from 2009 by Kamil Pawlowski. A lone commando holds a farm
against zombies that come in from both sides, day and night, and earns an upgrade each time he levels up. This
version is written in the Zinc programming language. Everything needed to play is included and nothing has to be
downloaded.

Select **Zombie Attack** under **Games → Ports** to start. It opens at its own main menu:

| Entry | What it does |
|--|--|
| **Play Classic Game** | The original game's rules, art and timing, with a few small differences (below). |
| **Play Enhanced Game** | An endless version with new artwork and many additions (below). |
| **Settings** | Sound, music and global volume, and whether the Enhanced commando speaks. Saved when you leave. |
| **High Scores** | The best score of each mode, with a reset entry under each. |
| **How To Play** | Controls, Classic and Enhanced pages; turn them with L1 and R1. |
| **Exit Game** | Returns to the front-end. |

## Controls

| Button | Action |
|--|--|
| D-pad | Move, and choose in menus |
| A | Fire, or select |
| B | Cancel the level-up menu |
| Start | Pause and resume (a cancelled level-up offer is kept in Enhanced; the pause panel then has **Choose Upgrade**) |
| L1 / R1 | Turn the How To Play pages |
| Select + Start | Leave the game at any time |

The level-up menu opens by itself when your score reaches the next threshold.

## Classic Game

The original game, rebuilt from its source: the same spawning, movement, firing and overheat cycle, bullet
collision, day and night, and level-up thresholds, and the original art and font. Four things differ:

* Start pauses the game, and there is a way out of the level-up menu.
* **Zombies can hurt the commando.** In the original he cannot be hurt at all.
* All three zombie types appear. The original's code skips the third by mistake.
* The sounds are new (see below).

## Enhanced Game

An endless game: the waves keep coming, faster, until the commando falls. New artwork and:

* Zombie farm animals (chickens, pigs, sheep, goats, cows, llamas and, rarely, unicorns) and crows; at night,
  zombie coyotes that eat the fallen; zombie rabbits that hop about and breed.
* Ten upgrades with five ranks each, including a lawn mower that runs down the busiest lane, a wood chipper, a
  Beagle Buddy, Laser Aim, and Time Stop, which brings a yeti that saves the commando from a fatal blow.
* Pickups for health, damage, speed, fire rate, ammunition and gun coolant, finite rifle ammunition, poisoning
  and crippling mutations, cow pies, and a squirrel that throws bad nuts by day.
* **Gun heat.** The rifle heats with every shot; a full gun jams (the Gun bar goes red and reads OVERHEAT) and
  frees itself once it has cooled to 40 percent, about two seconds later. The pistol, which takes over when the
  rifle is out of ammunition, never jams. More Shots makes room for more heat, and Fast Shoot fires faster with
  less heat in each shot. A blue **coolant** crate takes half the heat off and, for twelve seconds, makes each
  shot much cooler, so the gun does not jam; a snowflake shows above the commando while it lasts.
* A pig rescue event with the Big Bad Wolf, and a commando who talks (switch it off in Settings).

## Files

```text
roms/ports/zombieattack/
├── zombie-attack.mipsel     # the game, written in Zinc and built for this device
├── run.sh                   # starts the game
├── data/
│   ├── classic/             # the original art and font, and the Classic sounds
│   ├── enhanced/            # the Enhanced Game's art and its five extra sounds
│   ├── original-sounds/     # empty: put the original game's sounds here if you want them
│   ├── settings.cfg         # your settings; delete it to go back to the defaults
│   └── highscores.cfg       # your best scores
├── README.md, NOTICE.md, LICENSE, licenses/
├── log.txt                  # what was printed on the last run
└── log.prev.txt             # the run before
```

## Notes

* **The sounds.** The original game's sound samples come from sources the author does not name, so they are not
  included, and both games play sounds made for this port (the Enhanced Game has five of its own: its rifle and
  pistol shots, a thump, a chime and the hiss of an overheated gun). To hear the originals, copy `gun.wav`, `zombie_hit.wav`,
  `zombie_sound01.wav` to `zombie_sound08.wav` and `surround01.wav` to `surround03.wav` from the original
  project's source archive (`ZombieAttack-prealfa-src.tar.gz`, in the *prealfa demo* folder of its SourceForge
  files, under `ZombieAttack/Data/`) into `data/original-sounds/`. Each file you add is used in place of the
  port's sound, and updating the port leaves them alone. `log.txt` says how many of each were loaded.
* The picture is the game's 4:3 shape, so there are black bars at the sides on the 16:9 screen.
* There is no music; the music setting is kept for later.
* Your settings, scores and logs are not part of the port, so installing a newer version keeps them.
