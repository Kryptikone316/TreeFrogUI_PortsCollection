# Castle of Demon

*悪魔の城* (Akuma no Shiro, "Castle of Demon") is a freeware platform game by nemoj (2005): a knight explores a
castle, collects coins that raise his health, reads the signs to save, and looks for the room of the boss. The
original is a Windows program running on nemoj's ZG-Engine. This port is a new engine, written for the handheld,
that runs the game's own files. Everything needed to play is included and nothing has to be downloaded; the
original game archive is in `gamedata/`, unchanged.

Select **Castle of Demon** under **Games → Ports** to start.

## Controls

| Button | Action |
|--|--|
| D-pad left and right | Walk |
| D-pad up | Read a sign (this saves the game) |
| A | Jump |
| B | Attack; choose in the game's menus |
| Start | Choose on the title screen; pause in the game |
| Select | Pause in the game |
| Select + Start | Quit to the front-end |

In **Options** and the **User Stage** list, B or Start chooses, A goes back, and left and right change a setting.

## The title menu

| Entry | What it does |
|--|--|
| **Start** | The game's first stage. |
| **Continue** | Goes on from your last save of it. |
| **User Stage** | The game's own **Demo Stage**, and two stages added by this port (below). **Continue** entries for those appear once they have a save. |
| **Options** | Language and music volume. Also in the pause menu, above Quit. |
| **Quit** | Back to the front-end. |

### Stages added by the port

* **Stage 1 Mirrored:** stage 1 as its own mirror image, with the writing still readable.
* **Stage 1 Reimagined:** an extra level for after the game, partly stage 1 turned round or joined up
  differently and partly new, made only from the game's own tiles and objects.

Both are made while the game runs; the game's files are not changed. Each keeps its own save. The first sign
still says to load with **Continue** on the title screen, as the game wrote it; for these two stages use
**User Stage**.

## Languages

**Options → Language** offers English, Japanese (the game's own), German, Spanish, French, Italian, Polish,
Portuguese (Brazil), Russian, Turkish and Chinese (Simplified): TreeFrogUI's languages apart from Arabic. The
signs and every menu change, including the title and pause menus: in English those two are the game's own
pictures, and in the other languages the port draws the words in the same styles. The choice is the port's own;
it does not follow TreeFrogUI's language setting.

The sign translations are **unofficial translations of nemoj's text, to be removed if nemoj asks**. They say what
the game's signs say, with two differences: the welcome sign names the handheld's buttons in place of the PC's
keys, and where it says to choose **Continue** on the title screen it uses the word on that language's menu. The
languages other than English, menu words included, have not been reviewed by a native speaker.

## Files

```text
roms/ports/castleofdemon/
├── castleofdemon.mipsel          # the port's engine
├── run.sh                        # starts it
├── gamedata/
│   ├── 2934-akumanoshiro.zip     # the game, as published
│   ├── save0.dat                 # your save (made when you read a sign)
│   ├── new-save0.dat             # ... of Stage 1 Reimagined
│   ├── mirror-save0.dat          # ... of Stage 1 Mirrored
│   └── system.ini                # language and music volume
├── lang/                         # the sign translations
├── levels/reimagined.lvl         # the recipe for Stage 1 Reimagined
├── readme-akumanoshiro.txt       # the author's readme (Japanese, Shift-JIS), copied from the archive
├── log.txt                       # what the port printed on its last run
└── log.prev.txt                  # ... and the run before
```

Delete `system.ini` to go back to English and full music volume.

## Notes

* The game is free. The author's readme asks that it go with any copy; see `NOTICE.md` in the port folder.
* The port draws 30 pictures a second and runs the game at its original speed. Things the original shows only
  on every other picture are drawn half transparent.
* Sound is one channel, sent to both sides, because the handheld's speakers play only the right one.
* The author's readme says Shift jumps and Z attacks; the game itself does the opposite. The buttons above
  follow what the game does.
* `log.txt` ends with an `EXIT CODE:` line. Include it and `log.prev.txt` when reporting a problem.

## Supported devices

The port loads the display driver that TreeFrogUI selects for your device (it reads it from
`/tmp/tfdevice.env`). It is tested on the SF3500. Other devices that show pictures through the same kind of
driver should work but have not been tested. It does **not** run on devices that write to the framebuffer
directly, such as the R36SX and R36HD.
