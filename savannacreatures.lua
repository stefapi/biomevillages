local S = minetest.get_translator("biomevillages")

mobs:register_mob("biomevillages:malelion", {
stepheight = 1,
	type = "monster",
	passive = false,
        attack_type = "dogfight",
	attack_animals = true,
	reach = 2,
        damage = 10,
	hp_min = 45,
	hp_max = 75,
	armor = 100,
	collisionbox = {-0.5, -0.01, -0.5, 0.5, 0.95, 0.5},
	visual = "mesh",
	mesh = "Lionmale.b3d",
	visual_size = {x = 1.0, y = 1.0},
	textures = {
		{"texturelionmale.png"},
	},
	sounds = {
		attack = "biomevillages_lion2",
		random = "biomevillages_lion",
		damage = "biomevillages_lion4",
		death = "biomevillages_lion3",
		distance = 10,
	},
	makes_footstep_sound = true,
	walk_velocity = 1,
	run_velocity = 3,
	runaway = false,
	jump = false,
        jump_height = 2,
        stay_near = {{"biomevillages:savannacorpse"}, 4},
	drops = {
	},
	water_damage = 0,
	lava_damage = 4,
	light_damage = 0,
	fear_height = 4,
	animation = {
		speed_normal = 50,
		stand_start = 0,
		stand_end = 100,
		stand2_start = 100,
		stand2_end = 200,
		walk_start = 200,
		walk_end = 300,
                punch_speed = 100,
		punch_start = 300,
		punch_end = 400,
		die_start = 300,
		die_end = 400,
		die_speed = 50,
		die_loop = false,
		die_rotate = true,
	},

	follow = {
		},
	view_range = 15,

	on_rightclick = function(self, clicker)

		-- feed or tame
		if mobs:feed_tame(self, clicker, 4, false, true) then return end
		if mobs:protect(self, clicker) then return end
		if mobs:capture_mob(self, clicker, 0, 15, 25, false, nil) then return end
	end,
})


if not mobs.custom_spawn_biomevillages then
mobs:spawn({
	name = "biomevillages:malelion",
	neighbors = {"biomevillages:savannacorpse"},
	nodes = biomevillages.biomes.get_ground("savanna"),
	min_light = 0,
	interval = 60,
	active_object_count = 1,
	chance = 15000,
	min_height = 10,
	max_height = 50,

})
end

mobs:register_egg("biomevillages:malelion", S("Male Lion"), "amalelion.png")

mobs:register_mob("biomevillages:femalelion", {
stepheight = 1,
	type = "monster",
	passive = false,
        attack_type = "dogfight",
	attack_animals = true,
	reach = 2,
        damage = 7,
	hp_min = 45,
	hp_max = 75,
	armor = 100,
	collisionbox = {-0.5, -0.01, -0.5, 0.5, 0.95, 0.5},
	visual = "mesh",
	mesh = "Lionfemale.b3d",
	visual_size = {x = 1.0, y = 1.0},
	textures = {
		{"texturelionfemale.png"},
	},
	sounds = {
		attack = "biomevillages_lion2",
		random = "biomevillages_lion",
		damage = "biomevillages_lion4",
		death = "biomevillages_lion3",
		distance = 10,
	},
	makes_footstep_sound = true,
	walk_velocity = 1,
	run_velocity = 4,
	runaway = false,
	jump = false,
        jump_height = 2,
        stay_near = {{"biomevillages:savannacorpse"}, 4},
	drops = {
	},
	water_damage = 0,
	lava_damage = 4,
	light_damage = 0,
	fear_height = 4,
	animation = {
		speed_normal = 50,
		stand_start = 0,
		stand_end = 100,
		stand2_start = 100,
		stand2_end = 200,
		walk_start = 200,
		walk_end = 300,
                punch_speed = 100,
		punch_start = 300,
		punch_end = 400,
		die_start = 300,
		die_end = 400,
		die_speed = 50,
		die_loop = false,
		die_rotate = true,
	},

	follow = {
		},
	view_range = 15,

	on_rightclick = function(self, clicker)

		-- feed or tame
		if mobs:feed_tame(self, clicker, 4, false, true) then return end
		if mobs:protect(self, clicker) then return end
		if mobs:capture_mob(self, clicker, 0, 15, 25, false, nil) then return end
	end,
})


if not mobs.custom_spawn_biomevillages then
mobs:spawn({
	name = "biomevillages:femalelion",
	neighbors = {"biomevillages:savannacorpse"},
	nodes = biomevillages.biomes.get_ground("savanna"),
	min_light = 0,
	interval = 60,
	active_object_count = 1,
	chance = 15000,
	min_height = 10,
	max_height = 50,

})
end

mobs:register_egg("biomevillages:femalelion", S("Female Lion"), "afemalelion.png")

mobs.savannadoctor_drops = {
	"biomevillages:zombietame"
}

mobs:register_mob("biomevillages:savannadoctor", {
	type = "npc",
	passive = false,
	damage = 3,
        range = 4,
	attack_type = "dogfight",
	attacks_monsters = true,
	attack_npcs = false,
	owner_loyal = true,
	pathfinding = true,
	hp_min = 40,
	hp_max = 70,
	armor = 100,
	collisionbox = {-0.35,-1.0,-0.35, 0.35,0.8,0.35},
	visual = "mesh",
	mesh = "Savannadoctor.b3d",
	drawtype = "front",
	textures = {
		{"texturesavannadoctor.png"},

	},
	makes_footstep_sound = true,
sounds = {
		random = "biomevillages_savannahealer",
		attack = "biomevillages_savannahealer2",
		damage = "biomevillages_savannamale4",
	},
	walk_velocity = 1,
        walk_chance = 15,
	run_velocity = 3,
	jump = true,
        stay_near = {{"biomevillages:savannavshrine"}, 4},
	drops = {
	},
	water_damage = 0,
	lava_damage = 2,
	light_damage = 0,
	follow = {},
	view_range = 15,
	owner = "",
	order = "follow",
	fear_height = 3,
	animation = {
		speed_normal = 50,
		stand_start = 0,
		stand_end = 100,
		walk_start = 100,
		walk_end = 200,
                punch_speed = 100,
		punch_start = 200,
		punch_end = 300,
		die_start = 300,
		die_end = 400,
		die_speed = 50,
		die_loop = false,
		die_rotate = true,
	},

	on_rightclick = function(self, clicker)

		-- feed to heal npc
		if mobs:feed_tame(self, clicker, 8, true, true) then return end

		-- capture npc with net or lasso
		if mobs:capture_mob(self, clicker, 0, 15, 25, false, nil) then return end

		-- protect npc with mobs:protector
		if mobs:protect(self, clicker) then return end

		local item = clicker:get_wielded_item()
		local name = clicker:get_player_name()

		-- right clicking with gold lump drops random item from mobs.savannadoctor_drops
		if item:get_name() == "people:warriorgrave" or item:get_name() == "people:doctorgrave" or item:get_name() == "people:minergrave" or item:get_name() == "people:farmergrave" or item:get_name() == "people:villagergrave" or item:get_name() == "people:instructorgrave" or item:get_name() == "people:smithgrave" then

			if not mobs.is_creative(name) then
				item:take_item()
				clicker:set_wielded_item(item)
			end

			local pos = self.object:get_pos()

			pos.y = pos.y + 0.5

			local drops = self.npc_drops or mobs.savannadoctor_drops

			minetest.add_item(pos, {
				name = drops[math.random(1, #drops)]
			})

			minetest.chat_send_player(name, S("Savanna Healer created a tame Zombie!"))

			return
		end

		-- by right-clicking owner can switch npc between follow and stand
		if self.owner and self.owner == name then

			if self.order == "follow" then

				self.attack = nil
				self.order = "stand"
				self.state = "stand"
				self:set_animation("stand")
				self:set_velocity(0)

				minetest.chat_send_player(name, S("Savanna Healer stands still."))
			else
				self.order = "follow"

				minetest.chat_send_player(name, S("Savanna Healer will follow you."))
			end
		end
	end,
})

if not mobs.custom_spawn_biomevillages then
mobs:spawn({
	name = "biomevillages:savannadoctor",
	nodes = biomevillages.biomes.get_ground("savanna"),
	neighbors = {"biomevillages:savannavshrine"},
	min_light = 0,
	interval = 60,
	active_object_count = 1,
	chance = 15000,
	min_height = 0,
	max_height = 120,
})
end

mobs:register_egg("biomevillages:savannadoctor", S("Savanna Healer"), "asavannadoctor.png")

mobs.savannaqueen_drops = {
	"default:goldblock"
}

mobs:register_mob("biomevillages:savannaqueen", {
	type = "npc",
	passive = false,
	damage = 3,
	attack_type = "dogfight",
	attacks_monsters = true,
	attack_npcs = false,
	owner_loyal = true,
	pathfinding = true,
	hp_min = 50,
	hp_max = 100,
	armor = 100,
	collisionbox = {-0.35,-1.0,-0.35, 0.35,0.8,0.35},
	visual = "mesh",
	mesh = "Savannaqueen.b3d",
	drawtype = "front",
	textures = {
		{"texturesavannaqueen.png"},

	},
	makes_footstep_sound = true,
sounds = {
		random = "biomevillages_savannafemale",
		attack = "biomevillages_savannafemale3",
		damage = "biomevillages_savannafemale4",
		death = "biomevillages_savannafemale2",
	},
	walk_velocity = 1,
        walk_chance = 15,
	run_velocity = 3,
	jump = true,
        stay_near = {{"biomevillages:savannavshrine", "biomevillages:savannathrone", "biomevillages:savannavessels"}, 5},
	drops = {
	},
	water_damage = 0,
	lava_damage = 2,
	light_damage = 0,
	follow = {},
	view_range = 15,
	owner = "",
	order = "follow",
	fear_height = 3,
	animation = {
		speed_normal = 50,
		stand_start = 0,
		stand_end = 100,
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

	on_rightclick = function(self, clicker)

		-- feed to heal npc
		if mobs:feed_tame(self, clicker, 8, true, true) then return end

		-- capture npc with net or lasso
		if mobs:capture_mob(self, clicker, 0, 15, 25, false, nil) then return end

		-- protect npc with mobs:protector
		if mobs:protect(self, clicker) then return end

		local item = clicker:get_wielded_item()
		local name = clicker:get_player_name()

		-- right clicking with gold lump drops random item from mobs.savannaqueen_drops
		if item:get_name() == "default:diamond" then

			if not mobs.is_creative(name) then
				item:take_item()
				clicker:set_wielded_item(item)
			end

			local pos = self.object:get_pos()

			pos.y = pos.y + 0.5

			local drops = self.npc_drops or mobs.savannaqueen_drops

			minetest.add_item(pos, {
				name = drops[math.random(1, #drops)]
			})

			minetest.chat_send_player(name, S("Royalty dropped you an item for gold!"))

			return
		end

		-- by right-clicking owner can switch npc between follow and stand
		if self.owner and self.owner == name then

			if self.order == "follow" then

				self.attack = nil
				self.order = "stand"
				self.state = "stand"
				self:set_animation("stand")
				self:set_velocity(0)

				minetest.chat_send_player(name, S("Royalty stands still."))
			else
				self.order = "follow"

				minetest.chat_send_player(name, S("Royalty will follow you."))
			end
		end
	end,
})

if not mobs.custom_spawn_biomevillages then
mobs:spawn({
	name = "biomevillages:savannaqueen",
	nodes = biomevillages.biomes.get_ground("savanna"),
	neighbors = {"biomevillages:savannathrone"},
	min_light = 0,
	interval = 60,
	active_object_count = 1,
	chance = 15000,
	min_height = 0,
	max_height = 120,
})
end

mobs:register_egg("biomevillages:savannaqueen", S("Savanna Queen"), "asavannaqueen.png")

mobs.savannamale_drops = {
	"farming:vanilla", "farming:pumpkin", "farming:potato", "farming:pineapple", "farming:pepper", "farming:onion", "farming:peas", "farming:melon", "farming:cucumber", "farming:coffee_beans"
}

mobs:register_mob("biomevillages:savannamale", {
	type = "npc",
	passive = false,
	damage = 3,
	attack_type = "dogfight",
	attacks_monsters = true,
	attack_npcs = false,
	owner_loyal = true,
	pathfinding = true,
	hp_min = 40,
	hp_max = 60,
	armor = 100,
	collisionbox = {-0.35,-1.0,-0.35, 0.35,0.8,0.35},
	visual = "mesh",
	mesh = "Savannamale.b3d",
	drawtype = "front",
	textures = {
		{"texturesavannamale.png"},
		{"texturesavannamale2.png"},
		{"texturesavannamale3.png"},
		{"texturesavannamale4.png"},

	},
	makes_footstep_sound = true,
sounds = {
		random = "biomevillages_savannamale",
		attack = "biomevillages_savannamale3",
		damage = "biomevillages_savannamale4",
		death = "biomevillages_savannamale2",
	},
	walk_velocity = 1,
        walk_chance = 15,
	run_velocity = 3,
	jump = true,
        stay_near = {{"biomevillages:savannavshrine", "biomevillages:savannathrone", "biomevillages:savannavessels"}, 5},
	drops = {
	},
	water_damage = 0,
	lava_damage = 2,
	light_damage = 0,
	follow = {},
	view_range = 15,
	owner = "",
	order = "follow",
	fear_height = 3,
	animation = {
		speed_normal = 50,
		stand_start = 0,
		stand_end = 100,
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

	on_rightclick = function(self, clicker)

		-- feed to heal npc
		if mobs:feed_tame(self, clicker, 8, true, true) then return end

		-- capture npc with net or lasso
		if mobs:capture_mob(self, clicker, 0, 15, 25, false, nil) then return end

		-- protect npc with mobs:protector
		if mobs:protect(self, clicker) then return end

		local item = clicker:get_wielded_item()
		local name = clicker:get_player_name()

		-- right clicking with gold lump drops random item from mobs.savannamale_drops
		if item:get_name() == "biomevillages:pearl" then

			if not mobs.is_creative(name) then
				item:take_item()
				clicker:set_wielded_item(item)
			end

			local pos = self.object:get_pos()

			pos.y = pos.y + 0.5

			local drops = self.npc_drops or mobs.savannamale_drops

			minetest.add_item(pos, {
				name = drops[math.random(1, #drops)]
			})

			minetest.chat_send_player(name, S("Savanna Villager dropped you an item for a pearl!"))

			return
		end

		-- by right-clicking owner can switch npc between follow and stand
		if self.owner and self.owner == name then

			if self.order == "follow" then

				self.attack = nil
				self.order = "stand"
				self.state = "stand"
				self:set_animation("stand")
				self:set_velocity(0)

				minetest.chat_send_player(name, S("Savanna Villager stands still."))
			else
				self.order = "follow"

				minetest.chat_send_player(name, S("Savanna Villager will follow you."))
			end
		end
	end,
})

-- deferred to register_on_mods_loaded so the neighbours can be enriched
-- with every bed node of the running game (see spawn.lua)
minetest.register_on_mods_loaded(function()
if not mobs.custom_spawn_biomevillages then
mobs:spawn({
	name = "biomevillages:savannamale",
	nodes = biomevillages.biomes.get_ground("savanna"),
	neighbors = biomevillages.spawn.neighbors_for("biomevillages:savannavessels"),
	min_light = 0,
	interval = 60,
	active_object_count = 2,
	chance = 15000,
	min_height = 0,
	max_height = 120,
})
end
end)

mobs:register_egg("biomevillages:savannamale", S("Male Savanna Villager"), "asavannamale.png")

mobs.savannaking_drops = {
	"default:goldblock"
}

mobs:register_mob("biomevillages:savannaking", {
	type = "npc",
	passive = false,
	damage = 3,
	attack_type = "dogfight",
	attacks_monsters = true,
	attack_npcs = false,
	owner_loyal = true,
	pathfinding = true,
	hp_min = 50,
	hp_max = 120,
	armor = 100,
	collisionbox = {-0.35,-1.0,-0.35, 0.35,0.8,0.35},
	visual = "mesh",
	mesh = "Savannaking.b3d",
	drawtype = "front",
	textures = {
		{"texturesavannaking.png"},

	},
	makes_footstep_sound = true,
sounds = {
		random = "biomevillages_savannamale",
		attack = "biomevillages_savannamale3",
		damage = "biomevillages_savannamale4",
		death = "biomevillages_savannamale2",
	},
	walk_velocity = 1,
        walk_chance = 15,
	run_velocity = 3,
	jump = true,
        stay_near = {{"biomevillages:savannavshrine", "biomevillages:savannathrone", "biomevillages:savannavessels"}, 5},
	drops = {
	},
	water_damage = 0,
	lava_damage = 2,
	light_damage = 0,
	follow = {},
	view_range = 15,
	owner = "",
	order = "follow",
	fear_height = 3,
	animation = {
		speed_normal = 50,
		stand_start = 0,
		stand_end = 100,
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

	on_rightclick = function(self, clicker)

		-- feed to heal npc
		if mobs:feed_tame(self, clicker, 8, true, true) then return end

		-- capture npc with net or lasso
		if mobs:capture_mob(self, clicker, 0, 15, 25, false, nil) then return end

		-- protect npc with mobs:protector
		if mobs:protect(self, clicker) then return end

		local item = clicker:get_wielded_item()
		local name = clicker:get_player_name()

				-- right clicking with gold lump drops random item from mobs.savannaking_drops
		if item:get_name() == "default:diamond" then

			if not mobs.is_creative(name) then
				item:take_item()
				clicker:set_wielded_item(item)
			end

			local pos = self.object:get_pos()

			pos.y = pos.y + 0.5

			local drops = self.npc_drops or mobs.savannaking_drops

			minetest.add_item(pos, {
				name = drops[math.random(1, #drops)]
			})

			minetest.chat_send_player(name, S("Royalty dropped you an item for gold!"))

			return
		end

		-- by right-clicking owner can switch npc between follow and stand
		if self.owner and self.owner == name then

			if self.order == "follow" then

				self.attack = nil
				self.order = "stand"
				self.state = "stand"
				self:set_animation("stand")
				self:set_velocity(0)

				minetest.chat_send_player(name, S("Royalty stands still."))
			else
				self.order = "follow"

				minetest.chat_send_player(name, S("Royalty will follow you."))
			end
		end
	end,
})

if not mobs.custom_spawn_biomevillages then
mobs:spawn({
	name = "biomevillages:savannaking",
	nodes = biomevillages.biomes.get_ground("savanna"),
	neighbors = {"biomevillages:savannathrone"},
	min_light = 0,
	interval = 60,
	active_object_count = 1,
	chance = 15000,
	min_height = 0,
	max_height = 120,
})
end

mobs:register_egg("biomevillages:savannaking", S("Savanna King"), "asavannaking.png")

mobs.savannafemale_drops = {
	"farming:vanilla", "farming:pumpkin", "farming:potato", "farming:pineapple", "farming:pepper", "farming:onion", "farming:peas", "farming:melon", "farming:cucumber", "farming:coffee_beans"
}

mobs:register_mob("biomevillages:savannafemale", {
	type = "npc",
	passive = false,
	damage = 3,
	attack_type = "dogfight",
	attacks_monsters = true,
	attack_npcs = false,
	owner_loyal = true,
	pathfinding = true,
	hp_min = 30,
	hp_max = 60,
	armor = 100,
	collisionbox = {-0.35,-1.0,-0.35, 0.35,0.8,0.35},
	visual = "mesh",
	mesh = "Savannafemale.b3d",
	drawtype = "front",
	textures = {
		{"texturesavannafemale.png"},
		{"texturesavannafemale2.png"},
		{"texturesavannafemale3.png"},

	},
	makes_footstep_sound = true,
sounds = {
		random = "biomevillages_savannafemale",
		attack = "biomevillages_savannafemale3",
		damage = "biomevillages_savannafemale4",
		death = "biomevillages_savannafemale2",
	},
	walk_velocity = 1,
        walk_chance = 15,
	run_velocity = 3,
	jump = true,
        stay_near = {{"biomevillages:savannavshrine", "biomevillages:savannathrone", "biomevillages:savannavessels"}, 5},
	drops = {
	},
	water_damage = 0,
	lava_damage = 2,
	light_damage = 0,
	follow = {},
	view_range = 15,
	owner = "",
	order = "follow",
	fear_height = 3,
	animation = {
		speed_normal = 50,
		stand_start = 0,
		stand_end = 100,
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

	on_rightclick = function(self, clicker)

		-- feed to heal npc
		if mobs:feed_tame(self, clicker, 8, true, true) then return end

		-- capture npc with net or lasso
		if mobs:capture_mob(self, clicker, 0, 15, 25, false, nil) then return end

		-- protect npc with mobs:protector
		if mobs:protect(self, clicker) then return end

		local item = clicker:get_wielded_item()
		local name = clicker:get_player_name()

		-- right clicking with gold lump drops random item from mobs.savannafemale_drops
		if item:get_name() == "biomevillages:pearl" then

			if not mobs.is_creative(name) then
				item:take_item()
				clicker:set_wielded_item(item)
			end

			local pos = self.object:get_pos()

			pos.y = pos.y + 0.5

			local drops = self.npc_drops or mobs.savannafemale_drops

			minetest.add_item(pos, {
				name = drops[math.random(1, #drops)]
			})

			minetest.chat_send_player(name, S("Savanna Villager dropped you an item for a pearl!"))

			return
		end

		-- by right-clicking owner can switch npc between follow and stand
		if self.owner and self.owner == name then

			if self.order == "follow" then

				self.attack = nil
				self.order = "stand"
				self.state = "stand"
				self:set_animation("stand")
				self:set_velocity(0)

				minetest.chat_send_player(name, S("Savanna Villager stands still."))
			else
				self.order = "follow"

				minetest.chat_send_player(name, S("Savanna Villager will follow you."))
			end
		end
	end,
})

-- deferred to register_on_mods_loaded so the neighbours can be enriched
-- with every bed node of the running game (see spawn.lua)
minetest.register_on_mods_loaded(function()
if not mobs.custom_spawn_biomevillages then
mobs:spawn({
	name = "biomevillages:savannafemale",
	nodes = biomevillages.biomes.get_ground("savanna"),
	neighbors = biomevillages.spawn.neighbors_for("biomevillages:savannavessels"),
	min_light = 0,
	interval = 60,
	active_object_count = 2,
	chance = 15000,
	min_height = 0,
	max_height = 120,
})
end
end)

mobs:register_egg("biomevillages:savannafemale", S("Female Savanna Villager"), "asavannafemale.png")

