# Vampire Blaze

Vampire Blaze is a Castlevania-style action platformer by dhr-Lab / dHR研, free to play on Steam
([app 4434310](https://store.steampowered.com/app/4434310/VampireBlaze/), released March 2026): seven stages and six
extra ones, two playable characters (the Assassin and the Vampire Hunter), a weapon-panel system, bosses and a
stage select. This is an unofficial, fan-made port that runs it natively on TreeFrogUI devices with a new engine
written for this port. The source is at
[Kryptikone316/vampire-blaze-port](https://github.com/Kryptikone316/vampire-blaze-port). It is not made, checked
or endorsed by the game's makers.

This package does not include the game. You copy the game's own files in yourself, once, from your own copy.

## Getting the game's files

What you need is the game's `vampireblaze` folder: the one with `scene.scn`, `BMP`, `MUSIC`, `ST00`, ... in it
(about 57 MB). The port was made for Steam build 22208563 (March 2026). There are two ways to get it, on a PC.

**A. From a Steam install**

1. In Steam, add **Vampire Blaze** to your library (it is free) and install it.
2. Right-click it, **Manage**, **Browse local files**. In the folder that opens, find the folder named
   `vampireblaze` (Windows: `...\steamapps\common\vampireblaze\vampireblaze`; Linux:
   `~/.steam/steam/steamapps/common/vampireblaze/vampireblaze`).
3. Copy that whole folder to the card, into `roms/ports/vampireblaze/gamedata/`.

**B. With SteamCMD** (no game launch, no Windows needed)

```text
steamcmd +login <your Steam name> +download_depot 4434310 4434311 4239424815744169789 +quit
```

`4434310` is the app, `4434311` its only depot, and the long number the manifest of the build the port was made
for. SteamCMD prints where it put the files, a folder like `steamapps/content/app_4434310/depot_4434311`. Copy
what is in it (the `vampireblaze` folder) into `roms/ports/vampireblaze/gamedata/`. If a login with your own
account is refused for this free game, an anonymous login (`+login anonymous`) may work.

Either way, the files end up like this:

```text
roms/ports/vampireblaze/
└── gamedata/
    ├── PUT-GAME-DATA-HERE.txt   # the placeholder, can stay
    └── vampireblaze/
        ├── scene.scn
        ├── BMP/ ...
        ├── MUSIC/ ...
        └── ST00/ ...
```

The `vampireblaze` folder itself must sit in `gamedata/` (not its contents, and not inside another folder), so that
`gamedata/vampireblaze/scene.scn` exists. Select **Vampire Blaze** under **Games → Ports** to start. If the files are
missing or in the wrong place, TreeFrogUI shows a help screen with a link to this page instead. Your own files are
only read, never changed.

**Which build.** The port was made and tested with Steam build 22208563. If Steam has since updated the game, a newer
build is tried but is untested and may not run (the log says "newer or different Steam build (not tested)"); files
that are not a Steam release of the game at all are refused with a screen saying so. Method B above, with the manifest
shown, always fetches the tested build, whatever Steam's current one is.

## The first start

The first start (and again if the game's files change) shows **Getting the game ready** with a progress bar for
about a minute. The port decodes every picture of your copy once and keeps the result, in a packed form, in
`gamedata/cache/`, so that the stages then load several times faster. The cache can be deleted at any time; it is
made again the next time. **Select + Start** skips it (the stages then load slower, and it asks again next time).

## Controls

| Button | Action |
|--|--|
| D-Pad | Move; **Down** crouches; **Up** alone at the foot of stairs climbs |
| A | Jump |
| B | Attack |
| X or Y | Guard (dodge, with the right weapon) |
| Start | Pause |
| Select | The port's Options menu (volumes, speed counter, language, how to play) |
| Select + Start | Quit |

In the game's menus, **A**, **B** or **Start** chooses. On the stage-clear screen, hold **A**, **B**, **X**, **Y** or
**Start** to speed it up (the score still builds up in front of you). Taking a weapon panel changes your weapon for
good; pressing **jump and attack together** while it is being taken keeps the weapon you have.

## Languages

The game's words are in its pictures, so the port paints the chosen language over them as each picture loads
(your files are not changed). English, Japanese, German, Spanish, French, Italian, Polish, Portuguese (Brazil),
Russian, Turkish and Simplified Chinese: the title menu, config, pause panel, tutorial, HUD labels, stage names,
stage clear, game over, player and stage select, the key-config and gallery screens and the credits' roles.

Choose the language with the **LANGUAGE** line under the difficulty in **CONFIG** on the title menu (Left / Right),
or in the Options menu. It is remembered in `gamedata/system.ini`. The translations are unofficial drafts that no
native speaker has checked. Every word is a line in `lang/ui.<code>.txt` (UTF-8, `id=text`, `|` is a new line), so
they can be corrected or retranslated; `lang/ui.en.txt` lists all of them.

## Saves, settings and logs

| File | What it is |
|--|--|
| `gamedata/gdata1.dat` | The game's saved progress |
| `gamedata/system.ini` | Volumes, the speed counter and the language |
| `gamedata/cache/` | The picture cache of the first start |
| `log.txt`, `log.prev.txt` | What the port printed on its last two runs; `log.first.txt` is the first start's. Send these if you report a problem |
