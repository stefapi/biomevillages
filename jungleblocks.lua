local S = minetest.get_translator("biomevillages")

minetest.register_node("biomevillages:meatrack", {
	description = S"Meat Rack",
	tiles = {
		"biomevillages_meatrack_top.png",
		"biomevillages_meatrack_bottom.png",
		"biomevillages_meatrack_right.png",
		"biomevillages_meatrack_left.png",
		"biomevillages_meatrack_back.png",
		"biomevillages_meatrack_front.png"
	},
	groups = {crumbly = 3},
	drop = "biomevillages:driedmeat 9",
	sounds = default.node_sound_dirt_defaults(),
})

minetest.register_craft({
	output = "biomevillages:meatrack",
	recipe = {
		{"biomevillages:driedmeat", "biomevillages:driedmeat", "biomevillages:driedmeat"},
		{"biomevillages:driedmeat", "biomevillages:driedmeat", "biomevillages:driedmeat"},
		{"biomevillages:driedmeat", "biomevillages:driedmeat", "biomevillages:driedmeat"},
	}
})


minetest.register_craftitem(":biomevillages:driedmeat", {
	description = S("Dried Meat"),
	inventory_image = "biomevillages_driedmeat.png",
	on_use = minetest.item_eat(2),
	groups = {mushroom = 1, snappy = 3, attached_node = 1, flammable = 1},
})


minetest.register_node("biomevillages:jungleshrine", {
    description = S"Jungle Shrine",
    visual_scale = 1,
    mesh = "Jungleshrine.b3d",
    tiles = {"texturejungleshrine.png"},
    inventory_image = "ajungleshrine.png",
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
	output = "default:bronzeblock",
	recipe = "biomevillages:jungleshrine",
})