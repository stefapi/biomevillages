local S = minetest.get_translator("biomevillages")

minetest.register_node("biomevillages:hookah", {
    description = S"Hookah",
    visual_scale = 1,
    mesh = "Hookah.b3d",
    tiles = {"texturehookah.png"},
    inventory_image = "ahookah.png",
    paramtype = "light",
    paramtype2 = "facedir",
    groups = {choppy = 3},
    drawtype = "mesh",
    collision_box = {
        type = "fixed",
        fixed = {
            {-0.2, -0.5, -0.2, 0.2, 0.5, 0.2},
            --[[{-0.2, -0.5, -0.2, 0.2, 0.5, 0.2},
            {-0.2, -0.5, -0.2, 0.2, 0.5, 0.2}]]
        }
    },
    selection_box = {
        type = "fixed",
        fixed = {
            {-0.2, -0.5, -0.2, 0.2, 0.5, 0.2}
        }
    },
    sounds = default.node_sound_wood_defaults()
})

minetest.register_craft({
	type = "cooking",
	output = "default:bronzeblock",
	recipe = "biomevillages:hookah",
})

minetest.register_node("biomevillages:desertcrpet", {
    description = S"Desert Carpet",
    visual_scale = 1,
    mesh = "Desertcarpet.b3d",
    tiles = {"texturedesertcarpet.png"},
    inventory_image = "adesertcarpet.png",
    paramtype = "light",
    paramtype2 = "facedir",
    groups = {choppy = 3},
    drawtype = "mesh",
    collision_box = {
        type = "fixed",
        fixed = {
            {-0.5, -0.5, -0.5, 0.5, -0.45, 0.5},
            --[[{-0.5, -0.5, -0.5, 0.5, -0.45, 0.5},
            {-0.5, -0.5, -0.5, 0.5, -0.45, 0.5}]]
        }
    },
    selection_box = {
        type = "fixed",
        fixed = {
            {-0.5, -0.5, -0.5, 0.5, -0.45, 0.5}
        }
    },
    sounds = default.node_sound_wood_defaults()
})

minetest.register_craft({
	type = "cooking",
	output = "wool:red",
	recipe = "biomevillages:desertcarpet",
})

minetest.register_node("biomevillages:marketcage", {
    description = S"Market Cage",
    visual_scale = 1,
    mesh = "Desertcage.b3d",
    tiles = {"texturemarketcage.png"},
    inventory_image = "amarketcage.png",
    paramtype = "light",
    paramtype2 = "facedir",
    groups = {choppy = 3},
    walkable = false,
    drawtype = "mesh",
    collision_box = {
        type = "fixed",
        fixed = {
            {-0.5, -0.5, -0.5, 0.5, 0.5, 0.5},
            --[[{-0.5, -0.5, -0.5, 0.5, 0.5, 0.5},
            {-0.5, -0.5, -0.5, 0.5, 0.5, 0.5}]]
        }
    },
    selection_box = {
        type = "fixed",
        fixed = {
            {-0.5, -0.5, -0.5, 0.5, 0.5, 0.5}
        }
    },
    sounds = default.node_sound_wood_defaults()
})

minetest.register_craft({
	type = "cooking",
	output = "default:steelblock",
	recipe = "biomevillages:marketcage",
})

minetest.register_node("biomevillages:desertseeds", {
    description = S"Desert Seeds",
    visual_scale = 1,
    mesh = "Desertseeds.b3d",
    tiles = {"texturedesertseeds.png"},
    inventory_image = "adesertseeds.png",
    paramtype = "light",
    paramtype2 = "facedir",
    groups = {choppy = 3},
    drawtype = "mesh",
    collision_box = {
        type = "fixed",
        fixed = {
            {-0.5, -0.5, -0.5, 0.5, -0.45, 0.5},
            --[[{-0.5, -0.5, -0.5, 0.5, -0.45, 0.5},
            {-0.5, -0.5, -0.5, 0.5, -0.45, 0.5}]]
        }
    },
    selection_box = {
        type = "fixed",
        fixed = {
            {-0.5, -0.5, -0.5, 0.5, -0.45, 0.5}
        }
    },
    sounds = default.node_sound_wood_defaults()
})

minetest.register_craft({
	type = "cooking",
	output = "farming:bread",
	recipe = "biomevillages:deserseeds",
})