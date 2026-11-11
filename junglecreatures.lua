local S = minetest.get_translator("biomevillages")

mobs:register_mob("biomevillages:jungleking", {
	type = "monster",
	passive = false,
        attack_type = "shoot",
	shoot_interval = 1,
	arrow = "biomevillages:fireball",
	shoot_offset = 2,
	attack_animals = true,
        damage = 7,
	hp_min = 55,
	hp_max = 85,
	armor = 100,
	collisionbox = {-0.35,-1.0,-0.35, 0.35,0.8,0.35},
	visual = "mesh",
	mesh = "Jungleking.b3d",
	visual_size = {x = 1.0, y = 1.0},
	textures = {
		{"texturejungleking.png"},
	},
sounds = {
		random = "biomevillages_junglemale",
		shoot = "biomevillages_junglemale2",
		damage = "biomevillages_junglemale3",
		death = "biomevillages_junglemale4",
	},
	makes_footstep_sound = true,
	walk_velocity = 1.5,
	run_velocity = 3,
	runaway = false,
	jump = true,
        jump_height = 2,
        stepheight = 2,
        fear_height = 3,
        stay_near = {{"biomevillages:jungleshrine", "biomevillages:meatrack"}, 5},
	drops = {
		{name = "default:copper_lump", chance = 1, min = 1, max = 1},
	},
	water_damage = 5,
	lava_damage = 4,
	light_damage = 0,
	animation = {
		speed_normal = 50,
		stand_start = 0,
		stand_end = 100,
		walk_speed = 75,
		walk_start = 100,
		walk_end = 200,
		shoot_speed = 100,
		shoot_start = 200,
		shoot_end = 300,
		die_start = 200,
		die_end = 300,
		die_speed = 50,
		die_loop = false,
		die_rotate = true,
	},
	view_range = 15,

	on_rightclick = function(self, clicker)

		-- feed or tame
		if mobs:feed_tame(self, clicker, 4, false, true) then return end
		if mobs:protect(self, clicker) then return end
		if mobs:capture_mob(self, clicker, 0, 15, 25, false, nil) then return end
	end,
})

-- deferred to register_on_mods_loaded so the neighbours can be enriched
-- with every bed node of the running game (see spawn.lua)
minetest.register_on_mods_loaded(function()
if not mobs.custom_spawn_biomevillages then
mobs:spawn({
	name = "biomevillages:jungleking",
	nodes = biomevillages.biomes.get_ground("jungle"),
	neighbors = biomevillages.spawn.neighbors_for("biomevillages:jungleshrine"),
	min_light = 0,
	interval = 60,
	chance = 2, -- 15000
	min_height = 0,
	max_height = 40,
})
end
end)

mobs:register_arrow("biomevillages:fireball", {
	visual = "sprite",
	visual_size = {x=.5, y=.5},
	textures = {"biomevillages_fireball.png"},
	velocity = 12,
	drop = true,

	hit_player = function(self, player)
		player:punch(self.object, 1.0, {
		full_punch_interval=1.0,
		damage_groups = {fleshy=13},
                }, nil)
	end,

	hit_mob = function(self, player)
		player:punch(self.object, 1.0, {
		full_punch_interval=1.0,
		damage_groups = {fleshy=13},
                }, nil)
	end,

	hit_node = function(self, pos, node)
	end,
})


mobs:register_egg("biomevillages:jungleking", S("Jungle King"), "ajungleking.png")

mobs:register_mob("biomevillages:junglearcher", {
	type = "monster",
	passive = false,
	attack_type = "shoot",
	shoot_interval = 2,
	arrow = "people:bolt",
	shoot_offset = 2,
	attacks_monsters = false,
        damage = 4,
	hp_min = 55,
	hp_max = 85,
	armor = 100,
	collisionbox = {-0.35,-1.0,-0.35, 0.35,0.8,0.35},
	visual = "mesh",
	mesh = "Junglearcher.b3d",
	visual_size = {x = 1.0, y = 1.0},
	textures = {
		{"texturejunglearcher.png"},
	},
sounds = {
		random = "biomevillages_junglemale",
		attack = "biomevillages_junglemale2",
		damage = "biomevillages_junglemale3",
		death = "biomevillages_junglemale4",
	},
	makes_footstep_sound = true,
	walk_velocity = 2,
	run_velocity = 3,
	runaway = false,
	jump = true,
        jump_height = 2,
        stepheight = 2,
        fear_height = 3,
        stay_near = {{"biomevillages:jungleshrine", "biomevillages:meatrack"}, 5},
	drops = {
		{name = "default:tin_lump", chance = 1, min = 1, max = 1},
	},
	water_damage = 5,
	lava_damage = 4,
	light_damage = 0,
	animation = {
		speed_normal = 50,
		stand_start = 0,
		stand_end = 100,
		walk_speed = 75,
		walk_start = 100,
		walk_end = 200,
		shoot_speed = 50,
		shoot_start = 200,
		shoot_end = 300,
		die_start = 200,
		die_end = 300,
		die_speed = 50,
		die_loop = false,
		die_rotate = true,
	},
	view_range = 15,

	on_rightclick = function(self, clicker)

		-- feed or tame
		if mobs:feed_tame(self, clicker, 4, false, true) then return end
		if mobs:protect(self, clicker) then return end
		if mobs:capture_mob(self, clicker, 0, 15, 25, false, nil) then return end
	end,
})

-- deferred to register_on_mods_loaded so the neighbours can be enriched
-- with every bed node of the running game (see spawn.lua)
minetest.register_on_mods_loaded(function()
if not mobs.custom_spawn_biomevillages then
mobs:spawn({
	name = "biomevillages:junglearcher",
	nodes = biomevillages.biomes.get_ground("jungle"),
	neighbors = biomevillages.spawn.neighbors_for("biomevillages:jungleshrine"),
	min_light = 0,
	interval = 60,
	chance = 2, -- 15000
	active_object_count = 2,
	min_height = 0,
	max_height = 40,
})
end
end)

mobs:register_egg("biomevillages:junglearcher", S("Jungle Hunter"), "ajunglearcher.png")

mobs:register_mob("biomevillages:junglewarrior", {
	type = "monster",
	passive = false,
        attack_type = "dogfight",
	attack_animals = true,
	reach = 2,
        damage = 6,
	hp_min = 55,
	hp_max = 85,
	armor = 100,
	collisionbox = {-0.35,-1.0,-0.35, 0.35,0.8,0.35},
	visual = "mesh",
	mesh = "Junglewarrior.b3d",
	visual_size = {x = 1.0, y = 1.0},
	textures = {
		{"texturejunglewarrior.png"},
	},
sounds = {
		random = "biomevillages_junglefemale",
		attack = "biomevillages_junglefemale2",
		damage = "biomevillages_junglefemale3",
		death = "biomevillages_junglefemale4",
	},
	makes_footstep_sound = true,
	walk_velocity = 2,
	run_velocity = 3,
	runaway = false,
	jump = true,
        jump_height = 2,
        stepheight = 2,
        fear_height = 3,
        stay_near = {{"biomevillages:jungleshrine", "biomevillages:meatrack"}, 5},
	drops = {
		{name = "default:copper_lump", chance = 1, min = 1, max = 1},
	},
	water_damage = 5,
	lava_damage = 4,
	light_damage = 0,
	animation = {
		speed_normal = 50,
		stand_start = 0,
		stand_end = 100,
		walk_speed = 75,
		walk_start = 100,
		walk_end = 200,
		punch_speed = 100,
		punch_start = 200,
		punch_end = 300,
		die_start = 200,
		die_end = 300,
		die_speed = 50,
		die_loop = false,
		die_rotate = true,
	},
	view_range = 15,

	on_rightclick = function(self, clicker)

		-- feed or tame
		if mobs:feed_tame(self, clicker, 4, false, true) then return end
		if mobs:protect(self, clicker) then return end
		if mobs:capture_mob(self, clicker, 0, 15, 25, false, nil) then return end
	end,
})

-- deferred to register_on_mods_loaded so the neighbours can be enriched
-- with every bed node of the running game (see spawn.lua)
minetest.register_on_mods_loaded(function()
if not mobs.custom_spawn_biomevillages then
mobs:spawn({
	name = "biomevillages:junglewarrior",
	nodes = biomevillages.biomes.get_ground("jungle"),
	neighbors = biomevillages.spawn.neighbors_for("biomevillages:meatrack"),
	min_light = 0,
	interval = 60,
	active_object_count = 2,
	chance = 2, -- 15000
	min_height = 0,
	max_height = 40,
})
end
end)

mobs:register_egg("biomevillages:junglewarrior", S("Jungle Warrior"), "ajunglewarrior.png")

mobs:register_mob("biomevillages:junglescout", {
	type = "monster",
	passive = false,
        attack_type = "dogfight",
	attack_animals = true,
	reach = 2,
        damage = 6,
	hp_min = 15,
	hp_max = 35,
	armor = 100,
	collisionbox = {-0.35,-1.0,-0.35, 0.35,0.8,0.35},
	visual = "mesh",
	mesh = "Junglescout.b3d",
	visual_size = {x = 1, y = 1},
	textures = {
		{"texturejunglescout.png"},
	},
sounds = {
		random = "biomevillages_junglechild3",
		attack = "biomevillages_junglechild2",
		damage = "biomevillages_junglechild",
	},
	makes_footstep_sound = true,
	walk_velocity = 3,
	run_velocity = 5,
	runaway = false,
        stepheight = 4,
        fear_height = 6,
	jump = true,
        jump_height = 4,
        stepheight = 2,
        fear_height = 5,
        stay_near = {{"biomevillages:jungleshrine", "biomevillages:meatrack"}, 5},
	drops = {
		{name = "default:iron_lump", chance = 1, min = 1, max = 1},
	},
	water_damage = 5,
	lava_damage = 4,
	light_damage = 0,
	animation = {
		speed_normal = 100,
		stand_start = 0,
		stand_end = 100,
		walk_speed = 150,
		walk_start = 100,
		walk_end = 200,
		punch_speed = 100,
		punch_start = 200,
		punch_end = 300,
		die_start = 200,
		die_end = 300,
		die_speed = 50,
		die_loop = false,
		die_rotate = true,
	},
	view_range = 15,

	on_rightclick = function(self, clicker)

		-- feed or tame
		if mobs:feed_tame(self, clicker, 4, false, true) then return end
		if mobs:protect(self, clicker) then return end
		if mobs:capture_mob(self, clicker, 0, 15, 25, false, nil) then return end
	end,
})

-- deferred to register_on_mods_loaded so the neighbours can be enriched
-- with every bed node of the running game (see spawn.lua)
minetest.register_on_mods_loaded(function()
if not mobs.custom_spawn_biomevillages then
mobs:spawn({
	name = "biomevillages:junglescout",
	nodes = biomevillages.biomes.get_ground("jungle"),
	neighbors = biomevillages.spawn.neighbors_for("biomevillages:meatrack"),
	min_light = 0,
	interval = 60,
	chance = 2, -- 15000
	active_object_count = 2,
	min_height = 0,
	max_height = 40,
})
end
end)

mobs:register_egg("biomevillages:junglescout", S("Jungle Scout"), "ajunglescout.png")
