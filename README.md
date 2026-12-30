# Biome Villages

**Biome Villages** (`biomevillages`) is a Luanti (formerly Minetest) mod that
generates villages suited to their surroundings. Grasslands, deserts, savannas,
jungles, lakes and Arctic regions each have their own buildings, villagers and
creatures.

![Biome Villages preview](screenshot.png)

## Installation

1. Use Luanti 5.0 or later with a game that provides the core mods from
   Minetest Game.
2. Copy the contents of this repository into Luanti’s `mods/biomevillages/`
   directory. Make sure [mod.conf](mod.conf) is directly inside that directory.
3. Install any required dependencies your game does not already provide.
4. Enable `biomevillages` and its dependencies in your world settings.
   Launch the world and explore newly generated terrain.

### Required dependencies

`anvil`, `carpets`, `carts`, `cottages`, `default`, `doors`, `farming`, `flowerpot`,
`mobs`, `moreblocks`, `moretrees`, `nether`, `people`, `tnt`, `walls`, `wool`, `xpanes`.

## Exploration and trading

Look for trapdoors in houses to discover hidden basements with multiple levels.
Some villagers are hostile, while others will trade with you. Bring bread to
trade with grassland villagers and steel ingots for the Arctic sled trader.
The items you receive can vary with each trade.

See the [trading guide](guide.txt) for details on what each group sells and
what they accept in return.

### Optional integrations

| Mod | Gameplay effect |
| --- | --- |
| `pathv7` | Villages near roads can grow into larger market towns. |
| `randungeon` | Secret steel trapdoors can lead to spiral dungeons. |
| `cloudlands` | Houses and tents appear on floating islands. |
| `multidimensions` | Villages can appear in compatible dimensions. |

See [mod.conf](mod.conf) for the full list of optional dependencies.

## Settings

Search for `biomevillages` in Luanti’s settings or edit `minetest.conf`.
The [settings reference](settingtypes.txt) lists the default values and
allowed ranges for each option.

To allow buildings to appear at higher elevations on plateaus, add the following
line to your configuration file, then explore newly generated terrain.

```ini
biomevillages.relax_altitude = true
```

If villages are still scarce, adjust these settings to suit the terrain.

| Setting | Default | Effect |
| --- | --- | --- |
| `biomevillages.village_chance` | `0.08` | Probability that a region contains a village zone. |
| `biomevillages.placement_density` | `0.00035` | Density of potential building sites the mod tests. |
| `biomevillages.max_ground_diff` | `3` | Maximum height difference across a building’s footprint, in blocks. |
| `biomevillages.min_spacing` | `4` | Minimum distance between buildings, in blocks. |

Increasing the density makes the mod test more sites. It still checks the
biome, ground type, elevation and slope before placing a building.

## License

[MIT](LICENSE) © 2026 stefapi
