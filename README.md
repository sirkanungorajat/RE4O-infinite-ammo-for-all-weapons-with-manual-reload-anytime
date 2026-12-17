# Infinite ammo with manual reload anytime based on user's button press for Resident Evil 4 (2005)

A mod for the Steam "UHD" release of Resident Evil 4 (game version 1.1.0, `Bin32\bio4.exe`). Your ammo never runs out, but you still get to reload.

- **`ReloadStyle = handcannon`** (default): every magazine-fed gun works like the game's own infinite Handcannon and Chicago Typewriter. The magazine count never goes down, the HUD still shows the real magazine size, and pressing reload still plays the reload.
- **`ReloadStyle = magazine`**: shooting empties the magazine and you have to reload, but reloading never takes ammo from the attache case, even with no ammo for that gun.
- On/off switches for each mode: Main Game, Separate Ways, Assignment Ada and The Mercenaries. All are on by default.

Left as they are in the unmodded game: guns the game already makes infinite, rocket launchers, grenades and the bow guns.

## Install
Download the zip from [Releases](../../releases).
- **Vortex:** drag the zip into the Mods page, then install, enable and deploy.
- **Manual:** copy `X3DAudio1_7.dll` and `InfiniteReserveAmmo.ini` into `Bin32` next to `bio4.exe`.

When the game starts, `Bin32\InfiniteReserveAmmo.log` should say `Reload hooks installed.`

Keep other mods' own infinite ammo turned off: the re4_tweaks trainer's "Infinite Ammo", and `infinite_ammo` in RE4 SDK's ini.

## Compatibility
- Works alongside **re4_tweaks** and **boshjerns' RE4 SDK**. It loads as `X3DAudio1_7.dll`, so it doesn't share their file names (`dinput8.dll`, `xinput1_3.dll`), and it passes audio calls on to Windows' own X3DAudio.
- It chains to any hooks other mods place on the same functions.
- Before changing anything, it checks every byte it relies on. If your `bio4.exe` is a different version, it logs the reason and does nothing.
- Nothing on disk is changed in `bio4.exe` or your saves. All patching is done in memory.

## Build
You need a 32-bit MinGW-w64 compiler.
- Linux or WSL: run `sudo apt install gcc-mingw-w64-i686 zip`, then `./build.sh`.
- Windows (MSYS2 MINGW32 shell): run `pacman -S mingw-w64-i686-gcc zip`, then `CC=gcc ./build.sh`.

The output goes to `build/`.

## Credits
- **Rajat**: idea, design and real-time in-game testing.
- **Claude (Anthropic)**: code, reverse engineering and emulator testing.
- **[re4_tweaks](https://github.com/nipkownix/re4_tweaks)** by nipkow and contributors: reference for game-mode flags. No re4_tweaks code is included.

## License
[MIT](LICENSE). Resident Evil 4 is a trademark of Capcom. This project is not affiliated with Capcom and contains no game files.
