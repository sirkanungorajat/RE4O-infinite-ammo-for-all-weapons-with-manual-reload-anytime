# Changelog

## 1.2.0
- New ini switches for each game mode: `MainGame`, `SeparateWays`, `AssignmentAda`, `Mercenaries`. A mode that is switched off plays like the unmodded game.
- Case ammo is now kept by wrapping the two calls to the game's ammo-transfer code, so it also respects the per-mode switches (1.1.x patched the transfer for the whole game).

## 1.1.1
- Fix: the mod switched itself off when Windows loaded `bio4.exe` at a different address (ASLR). Every game address is now rebased to where the exe actually loaded.

## 1.1.0
- New `ReloadStyle` setting. `handcannon` (default): the magazine never goes down and manual reload still plays, like the game's own infinite guns. `magazine`: the magazine empties and you must reload, but case ammo is never used up.

## 1.0.0
- First version: reloading never takes ammo from the attache case and works with no ammo in it.
