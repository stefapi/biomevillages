-- Data driven definitions of the jungle buildings. Every entry is
-- passed to biomevillages.placement.register_building() (placement.lua),
-- which decides how the building is actually placed.

local buildings = {
    {
        name = "junglehouse1",
        schematic = "junglehouse1_30_90.mts",
        biomes = {"jungle"},
        offset = -4,
        y_max = 20.5,
        y_min = 10.5,
        fill_ratio = 0.00005,
    },
    {
        name = "junglehouse2",
        schematic = "junglehouse2_30_90.mts",
        biomes = {"jungle"},
        offset = -4,
        y_max = 20.5,
        y_min = 10.5,
        fill_ratio = 0.00005,
    },
    {
        name = "junglehouse3",
        schematic = "junglehouse3_30_90.mts",
        biomes = {"jungle"},
        offset = -4,
        y_max = 20.5,
        y_min = 10.5,
        fill_ratio = 0.00005,
    },
    {
        name = "junglecage",
        schematic = "junglecage_30_270.mts",
        biomes = {"jungle"},
        offset = -4,
        y_max = 20.5,
        y_min = 10.5,
        fill_ratio = 0.00005,
    },
    {
        name = "junglepit",
        schematic = "junglepit_30_270.mts",
        biomes = {"jungle"},
        offset = -4,
        y_max = 20.5,
        y_min = 10.5,
        fill_ratio = 0.00005,
    },
    {
        name = "jungletower",
        schematic = "jungletower_30_180.mts",
        biomes = {"jungle"},
        offset = -4,
        y_max = 20.5,
        y_min = 10.5,
        fill_ratio = 0.00005,
    },
}

for _, def in ipairs(buildings) do
    biomevillages.placement.register_building(def)
end
