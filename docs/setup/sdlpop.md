# SDLPoP

SDLPoP is an open-source port of Prince of Persia, based on a disassembly of the DOS version and extended with new features. This port runs it natively on the SF3000, built from [SDLPoP](https://github.com/NagyD/SDLPoP) with a modified [SDL2 2.30.9](https://github.com/Maheshivara/sf3000-tools/tree/main/sdl2/2.30).

Select **SDLPoP** under **Games -> Ports** to start the game.

All needed files are included.

## Controls

| Button                         | Action                                           |
| ------------------------------ | ------------------------------------------------ |
| D-Pad Left / Right             | Run, turn                                        |
| D-Pad Up or X                  | Jump, climb up                                   |
| D-Pad Down or B                | Crouch, climb down                               |
| Y, A, L2 or R2 (held)          | Careful step, hang from a ledge, pick up, strike |
| L1                             | Show the time left                               |
| Start or Select                | Pause menu                                       |
| Select + Start (held together) | Quit immediately                                 |

In menus, **B** confirms and **A** goes back. Quicksave and quickload are in
the pause menu. Quitting does not save automatically.

## Supported devices

Tested on the SF3000. Other HiChip handhelds may work, but have not been tested.

## If something goes wrong

To record a log, replace the last line of `run.sh` (`exec ./prince`) with:

```sh
./prince > log.txt 2>&1
echo "EXIT CODE: $?" >> log.txt
sync
```

Start the game again and include `log.txt` when reporting a problem.

- **The game is very slow:** turn fullscreen off.
- **Settings cause trouble:** delete `SDLPoP.cfg` to drop the changes made in the
  game menu.

## Source and licenses

SDLPoP is licensed under the GNU General Public License, version 3. SDL2 and SDL2_image are under the zlib license, and the SF3000 changes to SDL2 are under the MIT license, the full licenses are in the `sdlpop/licenses` dir. The files in `data/` come from the SDLPoP distribution and include material from the original Prince of Persia, which remains the property of its owners. This port is not affiliated with or endorsed by them.
