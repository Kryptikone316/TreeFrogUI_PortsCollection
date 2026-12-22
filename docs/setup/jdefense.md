# jDefense

jDefense is a tower defense game. Enemies walk a path toward your castle, and every one that gets through
costs a citizen. Kills pay money; spend it on four kinds of tower and on upgrades (speed, range and power,
five levels each), or sell a tower for half of what it cost. The game is endless: how many waves can you hold?

This is a port of the free jDefense 0.3 Beta ([SourceForge](https://sourceforge.net/projects/jdefense/), by
Aaron Fan and Kurt Nelson), a Java game made for a mouse. The front end is new, written for the handheld, and
the rules, numbers, maps and artwork are the original's. The enemies' routes are a port of the original's own
path code, so the original maps give the same routes and the same number of citizens. Everything needed to play
is included and nothing has to be downloaded. The full source of this port, with the scripts that build it and
that draw the extra maps and skins, is at [Kryptikone316/jdefense-port](https://github.com/Kryptikone316/jdefense-port),
together with the original game's source.

Select **jDefense** under **Games → Ports** to start. Your map and skin, and your best wave on each map, are
kept in the port folder:

```text
roms/ports/jdefense/
├── native-options.cfg   # the map and skin you chose last, and the best wave per map
├── game.config          # the balance numbers (the original's file)
├── maps/                # maps, in category folders; add your own .map files here
├── skins/               # skins; add your own folders here
└── log.txt              # what the game printed on its last run
```

## Controls

| Button | Action |
|--|--|
| D-pad | Move the cursor (hold to run) |
| A | Build the chosen tower on open ground; on a tower, open its upgrade panel |
| L1 / R1 | Choose tower type 1 to 4 |
| L2 / R2 | Jump to the previous / next tower |
| Select (tap) | Jump between the portals and the castles (useful on the big maps) |
| X | Send the next wave now |
| Y | Game speed ×1, ×2, ×3 |
| Start | Pause menu (resume, send the next wave, speed, how to play, main menu, quit) |
| Select + Start | Leave the game from anywhere |

In a tower's panel, Up and Down choose Speed, Range, Power or Sell, A buys (Sell asks for a second press), and B
goes back. A ring shows the tower's range; a dashed ring shows the range of the tower you are about to build, or
the next range level. Enemies that have been hit show a small health bar.

## The title screen

* **Start Game** plays the chosen map with the chosen skin.
* **Category** and **Map**: Left and Right change them. A small picture shows the layout of the map.
* **Skin**: Left and Right change it.
* **High scores**: the best wave you reached on each map, grouped by category. X resets the selected map and Y
  resets all of them; each needs a second press to confirm, and moving away cancels it.
* **How to play** and **Quit**.

## Maps

| Category | Maps |
|--|--|
| Original | default, LargeMap, SplitsAndManyEnds (the original's three) |
| Small and Fast | **Sprint** (one short zigzag), **Gauntlet** (three portals funnel into one short corridor: brutal) |
| Mid-size | **Serpentine** (a long snake), **Crossroads** (two routes cross, one forks to a near or a far castle), **ForkLake** (the road splits around an island and rejoins) |
| Grand | **Labyrinth** (a fork whose branches weave across each other, a second portal, merges and a final fork), **GrandCentral** (four portals, crossings, a three-way merge, two castles; it scrolls a lot) |
| Novelty | **Ribbit** (the road traces a frog; it shows best in the title screen's thumbnail) |

A category is a folder in `maps/`; a leading digit orders the categories and is not shown, and a `.map` loose in
`maps/` appears under **Custom**. The maps use the original's text format (width, height, then rows of tiles:
`~` ground, `=` and `|` straight road, `#` crossing, `Y` fork or merge, `J L 7 r` corners, `S` portal,
`E` castle), so maps made for the original work.

## Skins

**Space** and **Classic** are the original's. The others were made for this port and change looks only:
**Arcade** (neon grid roads and chunky 1980s-style sprites: a robot, a rocket, a joystick and a trophy against bugs and glitches), **Bedtime** (teddy bears against the monsters under the
bed), **Double-Wide** (a trailer-park yard, strays and watermelon seeds), **Dust Bunnies** (lint bunnies in a sofa
against hazmat cleaners), **Medieval** (knights and castles, as generic as it gets), **Nuts & Feathers** (squirrels
against birds), **Salt & Savanna** (tuna hold the sea against lions) and **Treefrog** (a tribute to TreeFrogUI;
its title picture contains the TreeFrogUI logo and is CC BY-NC-SA 4.0 rather than GPL, see `licenses/TreeFrogUI-logo.txt`). Some skins reword the counters to suit
(Acorns, Kin, Cookies, ...).

## Supported devices

The game shows its frames through the display driver that TreeFrogUI names for the device (`TF_DRIVER` in
`/tmp/tfdevice.env`; the SF3500 driver if none is named), like the other ports here, and reads the pad the way
they do. That covers the devices that present with the driver's `disp_frame` call: SF3000, SF3000 HD, SF3100,
SF3500 and GB350. The R36SX and R36HD present with `fbwrite` instead, which none of the ports in this collection
support; `log.txt` says so when TreeFrogUI reports one of them. It uses SDL2, SDL2_ttf and SDL2_image from the
firmware's `cubegm/usr/lib`; the stock SD images of the SF3000, SF3000 HD, SF3100, SF3500, GB350 and R36SX all
carry identical copies of those three libraries (SDL2 2.0.14.0, SDL2_ttf 2.0.14.1, SDL2_image 2.0.3). It has been
tested on the SF3500 only.

## Troubleshooting

`log.txt` in the port folder ends with `EXIT CODE: 0` after a normal exit; the previous run's log is kept as
`log.previous.txt`. The game prints a `perf` line every 600 frames (milliseconds spent drawing and presenting).
If something looks wrong, please attach `log.txt` to a report.
