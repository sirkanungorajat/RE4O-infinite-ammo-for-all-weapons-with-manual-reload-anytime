# Infinite Reserve Ammo for Resident Evil 4 (2005)

A mod for the Steam "UHD" release of Resident Evil 4 (game version 1.1.0, `Bin32\bio4.exe`). Your ammo never runs out, but you still get to reload.

- **`ReloadStyle = handcannon`** (default): every magazine-fed gun works like the game's own infinite Handcannon and Chicago Typewriter. The magazine count never goes down, the HUD still shows the real magazine size, and pressing reload still plays the reload.
- **`ReloadStyle = magazine`**: shooting empties the magazine and you have to reload, but reloading never takes ammo from the attache case. By default it works even with no ammo for that gun.
- On/off switches for each mode: main game, Separate Ways, Assignment Ada and The Mercenaries.

Left as they are in the unmodded game: guns the game already makes infinite, rocket launchers, grenades and the bow guns.

## Install
Download the zip from [Releases](../../releases). In Vortex, drag the zip into the Mods page, then install, enable and deploy. To install by hand, copy `X3DAudio1_7.dll` and `InfiniteReserveAmmo.ini` into `Bin32` next to `bio4.exe`.

When the game starts, `Bin32\InfiniteReserveAmmo.log` should say `Reload hooks installed.`

Keep other mods' own infinite ammo turned off: the re4_tweaks trainer's "Infinite Ammo", and `[fun] infinite_ammo=0` in RE4 SDK's `re4modern.ini`.

## Compatibility
- It loads as `X3DAudio1_7.dll`, an import of `bio4.exe`, and passes the two real X3DAudio functions on to the Windows copy. That means it doesn't use the file names of re4_tweaks (`dinput8.dll`) or RE4 SDK / re4modern (`xinput1_3.dll`).
- It redirects the game's jump thunks rather than patching function starts, and it chains to whatever was there before, so it works alongside hooks other mods place on the same functions.
- Before changing anything, it checks every byte it relies on. If your `bio4.exe` is a different version, it logs the reason and does nothing.
- Nothing on disk is changed in `bio4.exe` or your saves. All patching is done in memory when the game starts.

## How it works
These are file addresses for `bio4.exe` 1.1.0 (PE timestamp `0x5A6192E5`). They are rebased at run time.

| What | Address | Reached through |
|---|---|---|
| cItemMgr reload check | `0x7081F0` | thunk `0x403A67` |
| cItemMgr reload | `0x70DED0` | thunk `0x40E980` |
| cItemMgr trigger (each shot) | `0x7090F0` | thunk `0x40CE37` |
| Ammo-to-gun transfer | `0x7063C0` | calls at `0x708A87`, `0x708BCC` |

The game mode is read from the system flags at `GLOBAL_WK+0x54`: Separate Ways is `0x1000`, Assignment Ada is `0x80000000` and The Mercenaries is `0x40000000`.

## Build
You need a 32-bit MinGW-w64 compiler.
- Linux or WSL: run `sudo apt install gcc-mingw-w64-i686 zip`, then `./build.sh`.
- Windows with MSYS2: in the **MSYS2 MINGW32** shell, run `pacman -S mingw-w64-i686-gcc zip`, then `CC=gcc ./build.sh`.

The output goes to `build/`.

## Credits
- **Rajat**: idea, design and in-game testing.
- **Claude (Anthropic)**: code, reverse engineering of `bio4.exe` and emulator testing.
- **[re4_tweaks](https://github.com/nipkownix/re4_tweaks)** by nipkow and contributors: reference for the game's item structures and game-mode flags. No re4_tweaks code is included.

## License
[MIT](LICENSE). Resident Evil 4 is a trademark of Capcom. This project is not affiliated with Capcom, and it contains no game files.
