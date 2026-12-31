# Eggless Chickens

A Minecraft datapack that lets you stop individual chickens from laying eggs, and start them again, by feeding them. Useful for pet chickens, decorative coops, or anywhere you don't want eggs piling up.

| | |
| --- | --- |
| **Version** | 1.0.0 |
| **Minecraft** | Java Edition 26.3 (data pack format 121) |
| **Author** | [Hedgehog Technologies](https://github.com/hedgehog-technologies) |

It's a server-side datapack: no mods or resource pack are needed, and players joining a server don't have to install anything.

## Usage

Hold the item in your **main hand** and right-click a chicken:

| Item | Works on | Effect | Particles |
| --- | --- | --- | --- |
| Rotten flesh | A normal chicken | Stops it laying eggs | Smoke |
| Gold nugget | An eggless chicken | Lets it lay eggs again | Green sparkles |

An eating sound confirms that it worked.

- One item is used per chicken. Items are not used up in Creative mode.
- No commands or operator permissions are needed.
- A chicken that is allowed to lay again gets a fresh timer of 5 to 10 minutes, the normal range for the game.
- Chicks bred from eggless chickens are normal chickens.
- Chickens spawned as part of a chicken jockey can't be made eggless.
- To check whether a chicken is eggless, right-click it with a gold nugget. Only eggless chickens accept it.

### Changing many chickens at once

With commands enabled, operators can change every chicken within 16 blocks.

Stop them laying (takes effect within 60 seconds):

```mcfunction
tag @e[type=chicken,distance=..16] add eggless
```

Let them lay again:

```mcfunction
execute as @e[type=chicken,tag=eggless,distance=..16] store result entity @s EggLayTime int 1 run random value 6000..12000
tag @e[type=chicken,tag=eggless,distance=..16] remove eggless
```

Run these two in order.

## Installation

1. Get the `eggless_chickens` folder. If you zip it, `pack.mcmeta` must be at the top level of the zip, not inside another folder.
2. Copy the folder or zip into your world's `datapacks` folder:
   - **Single player:** select the world, then **Edit** > **Open World Folder** > `datapacks`
   - **Server:** `<server folder>/<world name>/datapacks`
3. If the world is already running, run `/reload`. Otherwise, start it.
4. Run `/datapack list enabled` and check that Eggless Chickens is listed.

If it isn't listed, enable it with:

```mcfunction
datapack enable "file/eggless_chickens"
```

If you installed a zip, include the extension: `"file/eggless_chickens.zip"`.

## Uninstallation

Run the uninstall function **before** removing the pack. Otherwise, eggless chickens will stay eggless.

1. Go to where your eggless chickens are. The function only reaches chickens in loaded chunks.
2. Make sure nobody is holding rotten flesh or gold nuggets, since the pack is still active until step 4.
3. Run the uninstall function (requires operator permissions or cheats):

   ```mcfunction
   function eggless_chickens:uninstall
   ```

   If you have eggless chickens in several places, repeat this at each one.
4. Disable the pack (add `.zip` to the name if you installed a zip):

   ```mcfunction
   datapack disable "file/eggless_chickens"
   ```

5. Delete the folder or zip from the world's `datapacks` folder.

**Missed a chicken?** Stand next to it and run the two "Let them lay again" commands [above](#changing-many-chickens-at-once). They work without the pack.

## Development

### How it works

Chickens count down an `EggLayTime` value and lay an egg when it reaches zero. The pack gives a chicken the `eggless` tag and sets that timer to its maximum (`2147483647` ticks). Every 60 seconds it resets the timer on all loaded eggless chickens so it never runs out.

To detect the right-click, the pack uses invisible `interaction` entities:

1. Each tick, chickens within 8 blocks of a player holding a relevant item get an `interaction` entity riding on them. It is removed once no longer needed.
2. Right-clicking it triggers the `click` advancement, which runs the `click` function and is then revoked so it can fire again.
3. `use` checks the held item and the chicken's state, then runs `disable` or `enable`.

### Files

All paths are under `data/eggless_chickens/`.

| File | Purpose |
| --- | --- |
| `advancement/click.json` | Detects a player right-clicking a click target |
| `function/load.mcfunction` | Starts the 60-second refresh loop |
| `function/refresh.mcfunction` | Resets the timer on eggless chickens and reschedules itself |
| `function/tick.mcfunction` | Decides which chickens need a click target |
| `function/add_button.mcfunction` | Adds a click target to a chicken |
| `function/check_button.mcfunction` | Removes a click target that is no longer needed |
| `function/click.mcfunction` | Finds the click target the player used |
| `function/use.mcfunction` | Chooses between `disable` and `enable` |
| `function/disable.mcfunction` | Stops a chicken laying |
| `function/enable.mcfunction` | Lets a chicken lay again |
| `function/uninstall.mcfunction` | Restores loaded chickens and cleans up |
| `item_modifier/take_one.json` | Removes one item from the player's hand |
| `predicate/holding_flesh.json`, `predicate/holding_nugget.json` | Check the main-hand item |

`load` and `tick` are hooked up through the function tags in `data/minecraft/tags/function/`.

### Tags

| Tag | On | Meaning |
| --- | --- | --- |
| `eggless` | Chicken | Doesn't lay eggs. This is the only lasting state. |
| `eggless_chickens.want`, `eggless_chickens.need` | Chicken | Used while working out click targets |
| `eggless_chickens.button` | Interaction | Marks a click target |
| `eggless_chickens.new`, `eggless_chickens.orphan` | Interaction | Used while adding and removing click targets |
| `eggless_chickens.clicker` | Player | The player who just clicked |

### Testing changes

Put or link the pack folder in a test world's `datapacks` folder, edit the files, and run `/reload`. Errors in the pack's files appear in the game log.

Look at the nearest chicken's tags and egg timer:

```mcfunction
data get entity @e[type=chicken,sort=nearest,limit=1] Tags
data get entity @e[type=chicken,sort=nearest,limit=1] EggLayTime
```

Make the nearest chicken lay almost immediately:

```mcfunction
data modify entity @e[type=chicken,sort=nearest,limit=1] EggLayTime set value 1
```

### Common changes

- **Items:** update the matching `holding_*.json` predicate *and* the item check in `use.mcfunction`.
- **Range:** change `distance=..8` in `tick.mcfunction`.
- **Minecraft version:** update `pack_format`, `min_format` and `max_format` in `pack.mcmeta`, then retest. Data formats can change between versions.
- **Releases:** update the version number in `pack.mcmeta` and in this README.
