-------Wooden Crate---------

minetest.register_node("medieval_details:crate", {
    description = "Wooden Storage Crate",
    tiles = {"crate.png"},
    groups = {choppy = 2, oddly_breakable_by_hand = 3, wood = 1},
    sounds = default.node_sound_wood_defaults(),
    paramtype2 = "facedir",
    is_ground_content = false,

    on_construct = function(pos)
        local meta = minetest.get_meta(pos)
        meta:set_string("formspec",
            "size[8,9]" ..
            "list[context;main;0,0;8,4;]" ..
            "list[current_player;main;0,5;8,4;]" ..
            "listring[context;main]" ..
            "listring[current_player;main]"
        )
        local inv = meta:get_inventory()
        inv:set_size("main", 32)
    end,

    on_right_click_twice = function(pos, node, clicker, itemstack, pointed_thing)
        local meta = minetest.get_meta(pos)
        minetest.show_formspec(
            clicker:get_player_name(),
            "medieval_details:crate_" .. minetest.pos_to_string(pos),
            meta:get_string("formspec")
        )
    end,

    can_dig = function(pos, player)
        local meta = minetest.get_meta(pos)
        local inv = meta:get_inventory()
        return inv:is_empty("main")
    end,

    allow_metadata_inventory_put = function(pos, listname, index, stack, player)
        return stack:get_count()
    end,

    allow_metadata_inventory_take = function(pos, listname, index, stack, player)
        return stack:get_count()
    end,

    allow_metadata_inventory_move = function(pos, from_list, from_index, to_list, to_index, count, player)
        return count
    end,
})

minetest.register_craft({
    output = "medieval_details:crate 2",
    recipe = {
        {"default:wood", "default:wood", "default:wood"},
        {"default:wood", "default:stick", "default:wood"},
        {"default:wood", "default:wood", "default:wood"}
    }
})
-- 1. Runestone
minetest.register_node("medieval_details:Runestone", {
    description = "Runestone",
    tiles = {"slate_tiles.png"},
    groups = {cracky = 3, stone = 1},
    sounds = default.node_sound_stone_defaults(),
})

minetest.register_craft({
    output = "medieval_details:Runestone 4",
    recipe = {
        {"default:stone", "default:cobble"},
        {"default:cobble", "default:cobble"},
    }
})

-- 2. Desert Runestone

local modname = "medieval_details"
local stone_sounds = minetest.node_sound_stone_defaults and minetest.node_sound_stone_defaults() or nil

minetest.register_node(modname .. ":Desert_Runestone", {
    description = "Desert Runestone",
    -- Strips the green moss and applies a rich, dark-brown desert cobblestone color tint
    tiles = { "slate_tiles.png^[contrast:30^[colorize:#663a22:150" },
    groups = {cracky = 3, stone = 1},
    sounds = default.node_sound_stone_defaults(),
})

minetest.register_craft({
    output = modname .. ":Desert_Runestone 4",
    recipe = {
        {"default:cobble", "default:desert_cobble"},
        {"default:desert_cobble", "default:cobble"},
    }
})
-- 3. Verdigris Runestone
minetest.register_node("medieval_details:Verdigris_Runestone", {
    description = "Verdigris Runestone",
    tiles = {"slate_tiles.png^[multiply:#e3c896"},
    groups = {cracky = 3, stone = 1},
    sounds = default.node_sound_stone_defaults(),
})
minetest.register_craft({
    output = modname .. ":Verdigris_Runestone 4",
    recipe = {
        {"group:cobble", "default:leaves"},
        {"default:leaves", "group:cobble"},
    }
})
-- 4. Slate Runestone
minetest.register_node("medieval_details:Slate_Runestone", {
    description = "Slate Runestone",
    tiles = {"slate_tiles.png^[multiply:#7c8a96"},
    groups = {cracky = 3, stone = 1},
    sounds = default.node_sound_stone_defaults(),
})

minetest.register_craft({
    output = "medieval_details:Slate_Runestone 4",
    recipe = {
        {"default:gravel", "default:cobble"},
        {"default:cobble", "default:cobble"},
    }
})
-- 5. Sandstone Runestone
minetest.register_node("medieval_details:Sandstone_Runestone", {
    description = "Sandstone Runestone",
    tiles = {"slate_tiles.png^[colorize:#e4be82:170"},
    groups = {cracky = 3, stone = 1},
    sounds = default.node_sound_stone_defaults(),
})

minetest.register_craft({
    output = "medieval_details:Sandstone_Runestone 4",
    recipe = {
        {"default:cobble", "default:sand"},
        {"default:sand", "default:cobble"},
    }
})
-- Automatically register StairsPlus shapes for all your runestones at once
if minetest.global_exists("stairsplus") then
    local runestones = {
        {"Runestone", "slate_tiles.png"},
        {"Desert_Runestone", "slate_tiles.png^[colorize:#e4be82:170"},
        {"Verdigris_Runestone", "slate_tiles.png^[multiply:#e3c896"},
        {"Slate_Runestone", "slate_tiles.png^[multiply:#7c8a96"},
        {"Sandstone_Runestone", "slate_tiles.png^[colorize:#e4be82:170"},
    }

    for _, data in ipairs(runestones) do
        local name = data[1]
        local tile = data[2]
        stairsplus:register_all("medieval_details", name, "medieval_details:" .. name, {
            description = name:gsub("_", " "),
            tiles = {tile},
            groups = {cracky = 3, stone = 1},
            sounds = default.node_sound_stone_defaults(),
        })
    end
end
--iron_wall_hook
minetest.register_node("medieval_details:iron_wall_hook", {
    description = "Medieval Iron Hook",
    drawtype = "nodebox",
    paramtype = "light",
    paramtype2 = "facedir",
    tiles = {
        "default_steel_block.png" -- Reuses the built-in game steel texture cleanly
    },
    groups = {cracky = 2, attached_node = 1},
    sounds = minetest.node_sound_stone_defaults and minetest.node_sound_stone_defaults() or nil,
    node_box = {
        type = "fixed",
        fixed = {
            { -0.1250, -0.2500,  0.4375,  0.1250,  0.2500,  0.5000 },
            { -0.0625, -0.0625,  0.1875,  0.0625,  0.0625,  0.4375 },
            { -0.0625,  0.0625,  0.1250,  0.0625,  0.1250,  0.2500 }, 
        }
    },
    selection_box = {
        type = "fixed",
        fixed = { -0.1250, -0.2500,  0.1250,  0.1250,  0.2500,  0.5000 }
    }
})

-- Crafting Recipe for the Hook
minetest.register_craft({
    output = "medieval_details:iron_wall_hook 2",
    recipe = {
        {"default:steel_ingot"},
        {"default:steel_ingot"}
    }
})

-- =============================================================================
-- WOODEN STOOLS & BENCHES
-- =============================================================================

local modname = "medieval_details"

-- Safely resolve wood sound defaults across Luanti engine versions
local function get_wood_sounds()
    if default and default.node_sound_wood_defaults then
        return default.node_sound_wood_defaults()
    elseif minetest.node_sound_wood_defaults then
        return minetest.node_sound_wood_defaults()
    end
    return nil
end

-- Wood variants definition table
local wood_types = {
    { suffix = "wood",        desc = "Wooden",        texture = "default_wood.png",        material = "default:wood" },
    { suffix = "pine",        desc = "Pine Wood",     texture = "default_pine_wood.png",   material = "default:pine_wood" },
    { suffix = "acacia",      desc = "Acacia Wood",   texture = "default_acacia_wood.png", material = "default:acacia_wood" },
    { suffix = "aspen",       desc = "Aspen Wood",    texture = "default_aspen_wood.png",  material = "default:aspen_wood" },
    { suffix = "junglewood",  desc = "Jungle Wood",   texture = "default_junglewood.png",  material = "default:junglewood" }
}

-- Table to track currently sitting players across steps
local active_sitters = {}

-- Maintain sitting posture frame-by-frame so player_api step doesn't force standing
minetest.register_globalstep(function(dtime)
    for player_name, pos in pairs(active_sitters) do
        local player = minetest.get_player_by_name(player_name)
        if player then
            if player_api and player_api.set_animation then
                player_api.set_animation(player, "sit")
            end
        else
            active_sitters[player_name] = nil
        end
    end
end)


-- SITTING FUNCTIONALITY HANDLER

local function handle_sit(pos, clicker)
    if not clicker or not clicker:is_player() then return end
    
    local player_name = clicker:get_player_name()
    local meta = minetest.get_meta(pos)
    local current_sitter = meta:get_string("sitter")
    
    -- Case A: Player clicks while seated to stand up
    if current_sitter ~= "" then
        if current_sitter == player_name then
            meta:set_string("sitter", "")
            active_sitters[player_name] = nil
            
            -- Restore default movement physics
            clicker:set_physics_override({
                speed = 1,
                jump = 1,
                gravity = 1
            })
            
            -- Reset eye offset
            clicker:set_eye_offset({x = 0, y = 0, z = 0}, {x = 0, y = 0, z = 0})
            
            -- Reset animation posture to stand
            if player_api and player_api.set_animation then
                player_api.set_animation(clicker, "stand")
            end
            
            -- Move player slightly above stool top surface
            clicker:set_pos({x = pos.x, y = pos.y + 0.5, z = pos.z})
        else
            minetest.chat_send_player(player_name, "This seat is already taken!")
        end
        return
    end
    
    -- Case B: Sit down on stool / bench
    meta:set_string("sitter", player_name)
    active_sitters[player_name] = pos
    
    -- Position player centered on top of seat (y = pos.y + 0.3 raises player up onto seat)
    clicker:set_pos({x = pos.x, y = pos.y + 0.3, z = pos.z})
    
    -- Freeze movement velocity while seated
    clicker:set_physics_override({
        speed = 0,
        jump = 0,
        gravity = 1
    })
    
    -- Adjust camera eye offset slightly down for sitting perspective
    clicker:set_eye_offset({x = 0, y = -2, z = 0}, {x = 0, y = -2, z = 0})
    
    -- Apply sitting animation
    if player_api and player_api.set_animation then
        player_api.set_animation(clicker, "sit")
    end
end


-- =============================================================================
-- WOODEN STOOLS
-- =============================================================================

for _, wood in ipairs(wood_types) do
    local wood_sounds = get_wood_sounds()

    minetest.register_node(modname .. ":stool_" .. wood.suffix, {
        description = wood.desc .. " Stool",
        drawtype = "nodebox",
        paramtype = "light",
        paramtype2 = "facedir",
        tiles = { wood.texture },
        groups = {snappy = 2, choppy = 2, oddly_breakable_by_hand = 3, flammable = 3},
        sounds = wood_sounds,
        node_box = {
            type = "fixed",
            fixed = {
                { -0.3125,  0.1250, -0.3125,  0.3125,  0.2500,  0.3125 }, 
                { -0.2500, -0.5000, -0.2500, -0.1250,  0.1250, -0.1250 }, 
                {  0.1250, -0.5000, -0.2500,  0.2500,  0.1250, -0.1250 }, 
                { -0.2500, -0.5000,  0.1250, -0.1250,  0.1250,  0.2500 }, 
                {  0.1250, -0.5000,  0.1250,  0.2500,  0.1250,  0.2500 }, 
                { -0.1250, -0.1875, -0.2500,  0.1250, -0.1250, -0.1875 }, 
                { -0.1250, -0.1875,  0.1875,  0.1250, -0.1250,  0.2500 }, 
                { -0.2500, -0.1875, -0.1250, -0.1875, -0.1250,  0.1250 }, 
                {  0.1875, -0.1875, -0.1250,  0.2500, -0.1250,  0.1250 }, 
            }
        },
        selection_box = {
            type = "fixed",
            fixed = { -0.3125, -0.5000, -0.3125,  0.3125,  0.2500,  0.3125 }
        },
        on_rightclick = function(pos, node, clicker, itemstack, pointed_thing)
            handle_sit(pos, clicker)
            return itemstack
        end,
        on_destruct = function(pos)
            local meta = minetest.get_meta(pos)
            local current_sitter = meta:get_string("sitter")
            if current_sitter ~= "" then
                active_sitters[current_sitter] = nil
                local player = minetest.get_player_by_name(current_sitter)
                if player then 
                    player:set_physics_override({speed = 1, jump = 1, gravity = 1})
                    player:set_eye_offset({x = 0, y = 0, z = 0}, {x = 0, y = 0, z = 0})
                    if player_api and player_api.set_animation then
                        player_api.set_animation(player, "stand")
                    end
                end
            end
        end
    })

    minetest.register_craft({
        output = modname .. ":stool_" .. wood.suffix .. " 1",
        recipe = {
            { "",            wood.material,   ""            },
            { "default:stick",  "",             "default:stick" },
            { "default:stick",  "",             "default:stick" }
        }
    })
end


-- =============================================================================
-- WOODEN BENCHES
-- =============================================================================

for _, wood in ipairs(wood_types) do
    local wood_sounds = get_wood_sounds()

    minetest.register_node(modname .. ":bench_" .. wood.suffix, {
        description = wood.desc .. " Bench",
        drawtype = "nodebox",
        paramtype = "light",
        paramtype2 = "facedir",
        tiles = { wood.texture },
        groups = {snappy = 2, choppy = 2, oddly_breakable_by_hand = 3, flammable = 3},
        sounds = wood_sounds,
        node_box = {
            type = "fixed",
            fixed = {
                { -0.5000,  0.1250, -0.3125,  0.5000,  0.2500,  0.3125 }, 
                { -0.4375, -0.5000, -0.2500, -0.3125,  0.1250, -0.1250 }, 
                {  0.3125, -0.5000, -0.2500,  0.4375,  0.1250, -0.1250 }, 
                { -0.4375, -0.5000,  0.1250, -0.3125,  0.1250,  0.2500 }, 
                {  0.3125, -0.5000,  0.1250,  0.4375,  0.1250,  0.2500 }, 
                { -0.3125, -0.1875, -0.2500,  0.3125, -0.1250, -0.1875 }, 
                { -0.3125, -0.1875,  0.1875,  0.3125, -0.1250,  0.2500 }, 
                { -0.4375, -0.1875, -0.1250, -0.3750, -0.1250,  0.1250 }, 
                {  0.3750, -0.1875, -0.1250,  0.4375, -0.1250,  0.1250 }, 
            }
        },
        selection_box = {
            type = "fixed",
            fixed = { -0.5000, -0.5000, -0.3125,  0.5000,  0.2500,  0.3125 }
        },
        on_rightclick = function(pos, node, clicker, itemstack, pointed_thing)
            handle_sit(pos, clicker)
            return itemstack
        end,
        on_destruct = function(pos)
            local meta = minetest.get_meta(pos)
            local current_sitter = meta:get_string("sitter")
            if current_sitter ~= "" then
                active_sitters[current_sitter] = nil
                local player = minetest.get_player_by_name(current_sitter)
                if player then 
                    player:set_physics_override({speed = 1, jump = 1, gravity = 1})
                    player:set_eye_offset({x = 0, y = 0, z = 0}, {x = 0, y = 0, z = 0})
                    if player_api and player_api.set_animation then
                        player_api.set_animation(player, "stand")
                    end
                end
            end
        end
    })

    minetest.register_craft({
        output = modname .. ":bench_" .. wood.suffix .. " 1",
        recipe = {
            { modname .. ":stool_" .. wood.suffix, modname .. ":stool_" .. wood.suffix, "" }
        }
    })
end

-- medieval_details:ceramic_terracotta_mug
minetest.register_node("medieval_details:Terracotta_mug", {
    description = "Ceramic Terracotta Mug",
    drawtype = "nodebox",
    paramtype = "light",
    paramtype2 = "facedir",
    tiles = { "mug1.2.png" },
    groups = {snappy = 2, oddly_breakable_by_hand = 3},
    sounds = minetest.node_sound_stone_defaults and minetest.node_sound_stone_defaults() or nil,
    node_box = {
        type = "fixed",
        fixed = {
            -- 1. Main Mug Base/Bottom
            { -0.1875, -0.5000, -0.1875,  0.1875, -0.4375,  0.1875 }, 
            
            -- 2. Hollow Mug Walls (Front, Back, Left, Right rings)
            { -0.1875, -0.4375, -0.1875, -0.1250,  0.0625,  0.1875 }, -- Left wall
            {  0.1250, -0.4375, -0.1875,  0.1875,  0.0625,  0.1875 }, -- Right wall
            { -0.1250, -0.4375,  0.1250,  0.1250,  0.0625,  0.1875 }, -- Back wall
            { -0.1250, -0.4375, -0.1875,  0.1250,  0.0625, -0.1250 }, -- Front wall
            
            -- 3. The 3D Curved Handle (Sticks out the side)
            { -0.3125, -0.3125, -0.0625, -0.1875, -0.2500,  0.0625 }, -- Handle bottom connector
            { -0.3125, -0.2500, -0.0625, -0.2500, -0.0625,  0.0625 }, -- Handle vertical grip ring
            { -0.3125, -0.0625, -0.0625, -0.1875,  0.0000,  0.0625 }, -- Handle top connector
        }
    },
    selection_box = {
        type = "fixed",
        fixed = { -0.3125, -0.5000, -0.1875,  0.1875,  0.0625,  0.1875 }
    }
})

-- Updated Recipe using Desert Stone
minetest.register_craft({
    output = "medieval_details:ceramic_mug 2",
    recipe = {
        {"", "",                     ""},
        {"default:desert_stone", "",                     "default:desert_stone"},
        {"default:desert_stone", "default:desert_stone", "default:desert_stone"}
    }
})

-- medieval_details:ceramic_mug
minetest.register_node("medieval_details:ceramic_mug", {
    description = "Ceramic Mug",
    drawtype = "nodebox",
    paramtype = "light",
    paramtype2 = "facedir",
    tiles = { "mug2.1.png" },
    groups = {snappy = 2, oddly_breakable_by_hand = 3},
    sounds = minetest.node_sound_stone_defaults and minetest.node_sound_stone_defaults() or nil,
    node_box = {
        type = "fixed",
        fixed = {
            -- 1. Main Mug Base/Bottom
            { -0.1875, -0.5000, -0.1875,  0.1875, -0.4375,  0.1875 }, 
            
            -- 2. Hollow Mug Walls (Front, Back, Left, Right rings)
            { -0.1875, -0.4375, -0.1875, -0.1250,  0.0625,  0.1875 }, -- Left wall
            {  0.1250, -0.4375, -0.1875,  0.1875,  0.0625,  0.1875 }, -- Right wall
            { -0.1250, -0.4375,  0.1250,  0.1250,  0.0625,  0.1875 }, -- Back wall
            { -0.1250, -0.4375, -0.1875,  0.1250,  0.0625, -0.1250 }, -- Front wall
            
            -- 3. The 3D Curved Handle (Sticks out the side)
            { -0.3125, -0.3125, -0.0625, -0.1875, -0.2500,  0.0625 }, -- Handle bottom connector
            { -0.3125, -0.2500, -0.0625, -0.2500, -0.0625,  0.0625 }, -- Handle vertical grip ring
            { -0.3125, -0.0625, -0.0625, -0.1875,  0.0000,  0.0625 }, -- Handle top connector
        }
    },
    selection_box = {
        type = "fixed",
        fixed = { -0.3125, -0.5000, -0.1875,  0.1875,  0.0625,  0.1875 }
    }
})

-- Crafting Recipe
minetest.register_craft({
    output = "medieval_details:tawny_ceramic_mug 2",
    recipe = {
        {"", "",                         ""},
        {"default:desert_sandstone", "",                         "default:desert_sandstone"},
        {"default:desert_sandstone", "default:desert_sandstone", "default:desert_sandstone"}
    }
})



local modname = "medieval_details"
local wood_sounds = minetest.node_sound_wood_defaults and minetest.node_sound_wood_defaults() or nil

-- =============================================================================
-- 1. WOODEN BUCKET
-- =============================================================================
minetest.register_node(modname .. ":wooden_bucket", {
    description = "Wooden Bucket",
    drawtype = "nodebox",
    paramtype = "light",
    paramtype2 = "facedir",
    tiles = {
        "default_wood.png" -- Clean, uniform rustic timber look on all faces
    },
    groups = {snappy = 2, choppy = 2, oddly_breakable_by_hand = 3},
    sounds = wood_sounds,
    node_box = {
        type = "fixed",
        fixed = {
            -- Flat Bottom Floor Slab (Wider footprint: -0.3125 to 0.3125)
            { -0.3125, -0.5000, -0.3125,  0.3125, -0.4375,  0.3125 }, 
            
            -- Outer Heavy Stave Walls (Lowered height max from 0.1250 down to -0.0625)
            { -0.3125, -0.4375, -0.3125, -0.2500, -0.0625,  0.3125 }, -- Left wall
            {  0.2500, -0.4375, -0.3125,  0.3125, -0.0625,  0.3125 }, -- Right wall
            { -0.2500, -0.4375,  0.2500,  0.2500, -0.0625,  0.3125 }, -- Back wall
            { -0.2500, -0.4375, -0.3125,  0.2500, -0.0625, -0.2500 }, -- Front wall
            
            -- Overhead Carrying Handle (Lowered to match the shorter frame)
            { -0.3125, -0.0625, -0.0625, -0.2500,  0.1875,  0.0625 }, -- Handle left upright
            {  0.2500, -0.0625, -0.0625,  0.3125,  0.1875,  0.0625 }, -- Handle right upright
            { -0.2500,  0.1250, -0.0625,  0.2500,  0.1875,  0.0625 }, -- Handle horizontal grip crossbar
        }
    },
})


-- =============================================================================
-- 2. THE WICKER BASKET
-- =============================================================================
minetest.register_node(modname .. ":wicker_basket", {
    description = "Wicker Basket",
    drawtype = "nodebox",
    paramtype = "light",
    paramtype2 = "facedir",
    tiles = {
        "default_dry_grass.png" -- Clean, pixelated straw-colored grass pattern
    },
    groups = {snappy = 2, choppy = 2, oddly_breakable_by_hand = 3, flammable = 3},
    sounds = wood_sounds,
    node_box = {
        type = "fixed",
        -- Pushed out wider (-0.3750 to 0.3750) but kept short, adding a clean handle loop across
        fixed = {
            -- Flat Floor Plate (Expanded width)
            { -0.3750, -0.5000, -0.3750,  0.3750, -0.4375,  0.3750 }, 
            
            -- Hollow Outer Wall Rings (Short, compact profile)
            { -0.3750, -0.4375, -0.3750, -0.3125,  0.0000,  0.3750 }, -- Left wall panel
            {  0.3125, -0.4375, -0.3750,  0.3750,  0.0000,  0.3750 }, -- Right wall panel
            { -0.3125, -0.4375,  0.3125,  0.3125,  0.0000,  0.3750 }, -- Back wall panel
            { -0.3125, -0.4375, -0.3750,  0.3125,  0.0000, -0.3125 }, -- Front wall panel
            
            -- Wide Handle Arching Across the Entire Top Opening
            { -0.3750,  0.0000, -0.0625, -0.3125,  0.3125,  0.0625 }, -- Left handle post
            {  0.3125,  0.0000, -0.0625,  0.3750,  0.3125,  0.0625 }, -- Right handle post
            { -0.3125,  0.2500, -0.0625,  0.3125,  0.3125,  0.0625 }, -- Top cross handle grip
        }
    },
    selection_box = {
        type = "fixed",
        fixed = { -0.3750, -0.5000, -0.3750,  0.3750,  0.3125,  0.3750 }
    },
})

-- =============================================================================
-- RECIPES
-- =============================================================================

-- Wooden Bucket Recipe
minetest.register_craft({
    output = modname .. ":wooden_bucket 1",
    recipe = {
        {"",          "",             ""},
        {"default:stick", "",             "default:stick"},
        {"",                    "group:wood",   ""}
    }
})

-- Wicker Basket Recipe (Now includes an upper bar row for the handle)
minetest.register_craft({
    output = modname .. ":wicker_basket 1",
    recipe = {
        {"default:stick",       "default:stick",       "default:stick"},
        {"default:dry_grass_1", "",                    "default:dry_grass_1"},
        {"", "", ""}
    }
})
-- Harvest Pumpkin Definition for medieval_details

minetest.register_node("medieval_details:harvest_pumpkin", {
    description = "Harvest Pumpkin",
    drawtype = "nodebox",
    tiles = {
        "harvest_pumpkin_top.png",    -- Top texture (with your green stem)
        "harvest_pumpkin_bottom.png", -- Bottom texture
        "harvest_pumpkin_side.png",   -- Front texture
        "harvest_pumpkin_side.png",   -- Back texture
        "harvest_pumpkin_side.png",   -- Left texture
        "harvest_pumpkin_side.png",   -- Right texture
    },
    paramtype = "light",
    paramtype2 = "facedir",
    sunlight_propagates = true,
    is_ground_content = false,
    groups = {choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, plant = 1},
    sounds = default.node_sound_wood_defaults(),
    
    -- Smooth single-box shape using your preferred sizing
    node_box = {
        type = "fixed",
        fixed = {
            {-0.31, -0.5, -0.31, 0.31, 0.15, 0.31}, 
        }
    },
    selection_box = {
        type = "fixed",
        fixed = {-0.31, -0.5, -0.31, 0.31, 0.15, 0.31}
    },
})

-- Unique Crafting Recipe: 
-- 1 Clay Lump (Soil/Molding) + 1 Dry Shrub (Vine/Plant) + 1 Stick (Stem) = 1 Harvest Pumpkin
minetest.register_craft({
    output = "medieval_details:harvest_pumpkin",
    recipe = {
        {"default:dry_shrub"},
        {"default:clay_lump"},
        {"default:stick"},
    }
})
-- ==========================================
-- Tiny Harvest Pumpkin Definition Only
-- ==========================================
minetest.register_node("medieval_details:tiny_harvest_pumpkin", {
    description = "Tiny Harvest Pumpkin",
    drawtype = "nodebox",
    tiles = {
        "harvest_pumpkin_top.png",
        "harvest_pumpkin_bottom.png",
        "harvest_pumpkin_side.png",
        "harvest_pumpkin_side.png",
        "harvest_pumpkin_side.png",
        "harvest_pumpkin_side.png",
    },
    paramtype = "light",
    paramtype2 = "facedir",
    sunlight_propagates = true,
    is_ground_content = false,
    groups = {choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, plant = 1},
    sounds = default.node_sound_wood_defaults(),
    node_box = {
        type = "fixed",
        fixed = {{-0.2, -0.5, -0.2, 0.2, -0.1, 0.2}}
    },
    selection_box = {
        type = "fixed",
        fixed = {-0.2, -0.5, -0.2, 0.2, -0.1, 0.2}
    },
})

-- Crafting Recipe: 
-- 1 regular Harvest Pumpkin (the one already in your mod) = 3 Tiny Harvest Pumpkins
minetest.register_craft({
    output = "medieval_details:tiny_harvest_pumpkin 3",
    recipe = {
        {"medieval_details:harvest_pumpkin"}
    }
})
-- ==========================================
-- White Harvest Pumpkin Definition (Regular Size)
-- ==========================================
minetest.register_node("medieval_details:harvest_pumpkin_white", {
    description = "White Harvest Pumpkin",
    drawtype = "nodebox",
    tiles = {
        "harvest_pumpkin_white_top.png", -- New white top texture with stem
        "harvest_pumpkin_white_bottom.png",    -- Bottom texture
        "harvest_pumpkin_white_side.png",      -- Front texture
        "harvest_pumpkin_white_side.png",      -- Back texture
        "harvest_pumpkin_white_side.png",      -- Left texture
        "harvest_pumpkin_white_side.png",      -- Right texture
    },
    paramtype = "light",
    paramtype2 = "facedir",
    sunlight_propagates = true,
    is_ground_content = false,
    groups = {choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, plant = 1},
    sounds = default.node_sound_wood_defaults(),
    
    -- Regular harvest pumpkin sizing
    node_box = {
        type = "fixed",
        fixed = {
            {-0.31, -0.5, -0.31, 0.31, 0.15, 0.31}, 
        }
    },
    selection_box = {
        type = "fixed",
        fixed = {-0.31, -0.5, -0.31, 0.31, 0.15, 0.31}
    },
})

-- ==========================================
-- Crafting Recipe for White Harvest Pumpkin
-- ==========================================
-- Unique Recipe: 1 Regular Harvest Pumpkin + 1 White Dye = 1 White Harvest Pumpkin
minetest.register_craft({
    output = "medieval_details:harvest_pumpkin_white",
    recipe = {
        {"medieval_details:harvest_pumpkin"},
        {"dye:white"},
    }
})
-- ==========================================
-- Tiny White Harvest Pumpkin Definition
-- ==========================================
minetest.register_node("medieval_details:tiny_harvest_pumpkin_white", {
    description = "Tiny White Harvest Pumpkin",
    drawtype = "nodebox",
    tiles = {
        "harvest_pumpkin_white_top.png", -- White top texture
        "harvest_pumpkin_white_bottom.png",    -- Bottom texture
        "harvest_pumpkin_white_side.png",      -- Front texture
        "harvest_pumpkin_white_side.png",      -- Back texture
        "harvest_pumpkin_white_side.png",      -- Left texture
        "harvest_pumpkin_white_side.png",      -- Right texture
    },
    paramtype = "light",
    paramtype2 = "facedir",
    sunlight_propagates = true,
    is_ground_content = false,
    groups = {choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, plant = 1},
    sounds = default.node_sound_wood_defaults(),
    
    -- Small cannonball size
    node_box = {
        type = "fixed",
        fixed = {{-0.2, -0.5, -0.2, 0.2, -0.1, 0.2}}
    },
    selection_box = {
        type = "fixed",
        fixed = {-0.2, -0.5, -0.2, 0.2, -0.1, 0.2}
    },
})

-- ==========================================
-- Crafting Recipe for Tiny White Pumpkins
-- ==========================================
-- 1 Regular White Harvest Pumpkin = 3 Tiny White Harvest Pumpkins
minetest.register_craft({
    output = "medieval_details:tiny_harvest_pumpkin_white 3",
    recipe = {
        {"medieval_details:harvest_pumpkin_white"}
    }
})
-- ==========================================
-- Pale Harvest Pumpkin Definition (Regular Size)
-- ==========================================
minetest.register_node("medieval_details:harvest_pumpkin_pale", {
    description = "Pale Harvest Pumpkin",
    drawtype = "nodebox",
    tiles = {
        "harvest_pumpkin_pale_top.png", -- Pale top texture with stem
        "harvest_pumpkin_bottom.png",   -- Bottom texture
        "harvest_pumpkin_pale_side.png",     -- Front texture
        "harvest_pumpkin_pale_side.png",     -- Back texture
        "harvest_pumpkin_pale_side.png",     -- Left texture
        "harvest_pumpkin_pale_side.png",     -- Right texture
    },
    paramtype = "light",
    paramtype2 = "facedir",
    sunlight_propagates = true,
    is_ground_content = false,
    groups = {choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, plant = 1},
    sounds = default.node_sound_wood_defaults(),
    
    -- Regular harvest pumpkin sizing
    node_box = {
        type = "fixed",
        fixed = {
            {-0.31, -0.5, -0.31, 0.31, 0.15, 0.31}, 
        }
    },
    selection_box = {
        type = "fixed",
        fixed = {-0.31, -0.5, -0.31, 0.31, 0.15, 0.31}
    },
})

-- ==========================================
-- Crafting Recipe for Pale Harvest Pumpkin
-- ==========================================
-- Recipe: 1 Regular Harvest Pumpkin + 1 Yellow Dye = 1 Pale Harvest Pumpkin
minetest.register_craft({
    output = "medieval_details:harvest_pumpkin_pale",
    recipe = {
        {"medieval_details:harvest_pumpkin"},
        {"dye:yellow"},
    }
})
-- ==========================================
-- Tiny Pale Harvest Pumpkin Definition
-- ==========================================
minetest.register_node("medieval_details:tiny_harvest_pumpkin_pale", {
    description = "Tiny Pale Harvest Pumpkin",
    drawtype = "nodebox",
    tiles = {
        "harvest_pumpkin_pale_top.png",    -- Pale top texture
        "harvest_pumpkin_pale_bottom.png", -- Pale bottom texture
        "harvest_pumpkin_pale_side.png",   -- Pale front texture
        "harvest_pumpkin_pale_side.png",   -- Pale back texture
        "harvest_pumpkin_pale_side.png",   -- Pale left texture
        "harvest_pumpkin_pale_side.png",   -- Pale right texture
    },
    paramtype = "light",
    paramtype2 = "facedir",
    sunlight_propagates = true,
    is_ground_content = false,
    groups = {choppy = 2, oddly_breakable_by_hand = 2, flammable = 2, plant = 1},
    sounds = default.node_sound_wood_defaults(),
    
    -- Small cannonball size
    node_box = {
        type = "fixed",
        fixed = {{-0.2, -0.5, -0.2, 0.2, -0.1, 0.2}}
    },
    selection_box = {
        type = "fixed",
        fixed = {-0.2, -0.5, -0.2, 0.2, -0.1, 0.2}
    },
})

-- ==========================================
-- Crafting Recipe for Tiny Pale Pumpkins
-- ==========================================
-- 1 Regular Pale Harvest Pumpkin = 3 Tiny Pale Harvest Pumpkins
minetest.register_craft({
    output = "medieval_details:tiny_harvest_pumpkin_pale 3",
    recipe = {
        {"medieval_details:harvest_pumpkin_pale"}
    }
})
-- ==========================================
-- Square/Octagonal Archery Target
-- ==========================================
minetest.register_node("medieval_details:archery_target", {
    description = "Archery Target",
    drawtype = "nodebox",
    tiles = {
        "mediaval_target_side.png",         -- Top edge
        "mediaval_target_side.png",         -- Bottom edge
        "mediaval_target_side.png",         -- Left edge
        "mediaval_target_side.png",         -- Right edge
        "archery_target.png",      -- Back face
        "archery_target.png",      -- Front face
    },
    paramtype = "light",
    paramtype2 = "facedir",
    is_ground_content = false,
    groups = {choppy = 2, oddly_breakable_by_hand = 2, flammable = 3},
    sounds = default.node_sound_wood_defaults(),
    
    -- An octagonal flat panel built from overlapping boxes
    node_box = {
        type = "fixed",
        fixed = {
            {-0.35, -0.5, 0.3,  0.35,  0.5, 0.5}, -- Main vertical middle pillar
            {-0.5,  -0.35, 0.3, 0.5,   0.35, 0.5}, -- Main horizontal middle cross
            {-0.42, -0.42, 0.3, 0.42,  0.42, 0.5}, -- Diagonal cross to clip the 4 sharp corners
        }
    },
    selection_box = {
        type = "fixed",
        fixed = {-0.5, -0.5, 0.3, 0.5, 0.5, 0.5}
    },
minetest.register_craft({
    output = "medieval_details:archery_target",
    recipe = {
        {"", "default:stick", ""},
        {"default:stick", "dye:red", "default:stick"},
        {"", "default:stick", ""},
    }
})
})
-- ==========================================
-- Medieval Iron Cauldron & Crafting Recipe
-- ==========================================
minetest.register_node("medieval_details:cauldron", {
    description = "Cauldron",
    drawtype = "nodebox",
    tiles = {
        "default_coal_block.png", -- Top rim / consistent iron look
        "default_coal_block.png", -- Bottom base
        "default_coal_block.png", -- Sides
    },
    paramtype = "light",
    paramtype2 = "facedir",
    is_ground_content = false,
    groups = {cracky = 2, choppy = 2, oddly_breakable_by_hand = 2},
    sounds = default.node_sound_metal_defaults(),
    
    node_box = {
        type = "fixed",
        fixed = {
            -- 1. Main outer walls
            {-0.32, -0.35, -0.38,  0.32,  0.12, -0.32}, -- Back wall
            {-0.32, -0.35,  0.32,  0.32,  0.12,  0.38}, -- Front wall
            {-0.38, -0.35, -0.32, -0.32,  0.12,  0.32}, -- Left wall
            { 0.32, -0.35, -0.32,  0.38,  0.12,  0.32}, -- Right wall
            
            -- 2. Corner-clipping pieces (octagonal round shape)
            {-0.38, -0.35, -0.38, -0.32,  0.12, -0.32},
            { 0.32, -0.35, -0.38,  0.38,  0.12, -0.32},
            {-0.38, -0.35,  0.32, -0.32,  0.12,  0.38},
            { 0.32, -0.35,  0.32,  0.38,  0.12,  0.38},
            
            -- 3. The thin, flared rim at the top
            {-0.35,  0.12, -0.41,  0.35,  0.18, -0.35}, -- Back rim
            {-0.35,  0.12,  0.35,  0.35,  0.18,  0.41}, -- Front rim
            {-0.41,  0.12, -0.35, -0.35,  0.18,  0.35}, -- Left rim
            { 0.35,  0.12, -0.35,  0.41,  0.18,  0.35}, -- Right rim
            {-0.41,  0.12, -0.41, -0.35,  0.18, -0.35}, -- Top-left rim corner
            { 0.35,  0.12, -0.41,  0.41,  0.18, -0.35}, -- Top-right rim corner
            {-0.41,  0.12,  0.35, -0.35,  0.18,  0.41}, -- Bottom-left rim corner
            { 0.35,  0.12,  0.35,  0.41,  0.18,  0.41}, -- Bottom-right rim corner

            -- 4. The bottom floor of the cauldron bowl
            {-0.32, -0.3, -0.32, 0.32, -0.25, 0.32},
            
            -- 5. Four taller, thicker feet at the corners
            {-0.38, -0.5, -0.38, -0.20, -0.25, -0.20}, -- Front-left foot
            { 0.20, -0.5, -0.38,  0.38, -0.25, -0.20}, -- Front-right foot
            {-0.38, -0.5,  0.20, -0.20, -0.25,  0.38}, -- Back-left foot
            { 0.20, -0.5,  0.20,  0.38, -0.25,  0.38}, -- Back-right foot
        }
    },
    selection_box = {
        type = "fixed",
        fixed = {-0.42, -0.5, -0.42, 0.42, 0.2, 0.42}
    },
})

-- Crafting Recipe: 3 Steel Ingots
minetest.register_craft({
    output = "medieval_details:cauldron",
    recipe = {
        {"", "", ""},
        {"default:steel_ingot", "", "default:steel_ingot"},
        {"", "default:steel_ingot", ""},
    }
})
-- Medieval Details Mod - Table Node

minetest.register_node("medieval_details:table", {
    description = "Medieval Table",
    drawtype = "nodebox",
    tiles = {
        "table5.png",
        "table5.png",
        "table5.png^[transformR90",
        "table5.png^[transformR90",
        "table5.png^[transformR90",
        "table5.png^[transformR90",
    },
    paramtype = "light",
    paramtype2 = "facedir",
    groups = {choppy = 2, oddly_breakable_by_hand = 2, flammable = 2},
    sounds = default.node_sound_wood_defaults(),
    
    node_box = {
        type = "fixed",
        fixed = {
            -- Tabletop (flat slab on top)
            {-0.5, 0.3, -0.5, 0.5, 0.5, 0.5},
            
            -- 4 Corner Legs
            {-0.45, -0.5, -0.45, -0.35, 0.3, -0.35}, -- Front-Left Leg
            { 0.35, -0.5, -0.45,  0.45, 0.3, -0.35}, -- Front-Right Leg
            {-0.45, -0.5,  0.35, -0.35, 0.3,  0.45}, -- Back-Left Leg
            { 0.35, -0.5,  0.35,  0.45, 0.3,  0.45}, -- Back-Right Leg
            
            -- Lower Connecting Supports / Stretchers
            {-0.45, -0.2, -0.35, -0.35, -0.1,  0.35}, -- Left Side Stretcher
            { 0.35, -0.2, -0.35,  0.35, -0.1,  0.35}, -- Right Side Stretcher
            {-0.35, -0.2, -0.45,  0.35, -0.1, -0.35}, -- Front Stretcher
            {-0.35, -0.2,  0.35,  0.35, -0.1,  0.45}, -- Back Stretcher
        }
    },
})
minetest.register_craft({
    output = "medieval_details:table",
    recipe = {
        {"group:wood", "group:wood"},
        {"default:stick", "default:stick"},
    }
})

-- =============================================================================
-- SODA BREAD
-- =============================================================================
minetest.register_node(modname .. ":soda_bread", {
    description = "Soda Bread",
    drawtype = "nodebox",
    paramtype = "light",
    paramtype2 = "facedir",
    is_ground_content = false,
    tiles = {
        "breadtop3.png",   -- Top crust
        "breadside2.png",  -- Bottom 
        "breadside2.png",  -- Right side
        "breadside2.png",  -- Left side
        "breadside2.png",  -- Back
        "breadside2.png"   -- Front
    },
    groups = {oddly_breakable_by_hand = 3, flammable = 2},
    sounds = default.node_sound_defaults(),
    node_box = {
        type = "fixed",
        fixed = {
            -- Main 6x6 center core (6 pixels wide, 6 pixels long)
            { -0.1875, -0.5, -0.1875,  0.1875, -0.3125,  0.1875 },
            { -0.2500, -0.5, -0.1875, -0.1875, -0.3125,  0.1875 }, -- Left extension
            {  0.1875, -0.5, -0.1875,  0.2500, -0.3125,  0.1875 }, -- Right extension
            { -0.1875, -0.5, -0.2500,  0.1875, -0.3125, -0.1875 }, -- Back extension
            { -0.1875, -0.5,  0.1875,  0.1875, -0.3125,  0.2500 }, -- Front extension
        }
    },
    selection_box = {
        type = "fixed",
        fixed = { -0.25, -0.5, -0.25, 0.25, -0.3125, 0.25 }
    },

    -- LEFT CLICK TO EAT (While holding it in your hand)
    on_use = function(itemstack, user, pointed_thing)
        if user then
            -- Get current health and maximum health limits
            local current_hp = user:get_hp()
            local max_hp = user:get_properties().hp_max or 20
            
            -- If already at full health, don't waste the bread
            if current_hp >= max_hp then
                return itemstack
            end

            -- Set the new health value (clamped so it doesn't exceed maximum)
            user:set_hp(math.min(current_hp + 6, max_hp))
            
            -- Play eating sound at player position
            minetest.sound_play("default_eat_soft", {to_player = user:get_player_name(), gain = 1.0}, true)
            
            -- Consume 1 bread from the player's active hand stack
            itemstack:take_item()
            return itemstack
        end
    end,

}) -- <-- Closes minetest.register_node

-- =============================================================================
-- CHEESE WHEEL
-- =============================================================================
minetest.register_node("medieval_details:cheese_wheel", {
    description = "Cheese Wheel",
    drawtype = "nodebox",
    paramtype = "light",
    paramtype2 = "facedir",
    sunlight_propagates = true,
    is_ground_content = false,
    tiles = {
        "cheese1.png",    -- Top texture (+Y)
        "cheese1.png",    -- Bottom texture (-Y)
        "cheeseside.png", -- Right texture (+X)
        "cheeseside.png", -- Left texture (-X)
        "cheeseside.png", -- Back texture (+Z)
        "cheeseside.png", -- Front texture (-Z)
    },
    groups = {oddly_breakable_by_hand = 3, flammable = 2},
    sounds = default.node_sound_defaults(),
    
    node_box = {
        type = "fixed",
        fixed = {
            -- Main 6x6 core
            { -0.1875, -0.5, -0.1875,  0.1875, -0.3125,  0.1875 },
            
            -- Outer extensions (3 pixels trimmed off corners)
            { -0.2500, -0.5, -0.1250, -0.1875, -0.3125,  0.1250 }, -- Left
            {  0.1875, -0.5, -0.1250,  0.2500, -0.3125,  0.1250 }, -- Right
            { -0.1250, -0.5, -0.2500,  0.1250, -0.3125, -0.1875 }, -- Back
            { -0.1250, -0.5,  0.1875,  0.1250, -0.3125,  0.2500 }, -- Front
        }
    },
    selection_box = {
        type = "fixed",
        fixed = { -0.25, -0.5, -0.25, 0.25, -0.3125, 0.25 }
    },
    
    on_use = function(itemstack, user, pointed_thing)
        if user then
            local hp = user:get_hp()
            local hp_max = user:get_properties().hp_max or 20
            user:set_hp(math.min(hp + 4, hp_max))
            minetest.sound_play("default_eat_soft", {pos = user:get_pos(), gain = 1.0}, true)
            itemstack:take_item()
        end
        return itemstack
    end,
    
    on_dig = function(pos, node, digger)
        if digger then
            local hp = digger:get_hp()
            local hp_max = digger:get_properties().hp_max or 20
            digger:set_hp(math.min(hp + 4, hp_max))
            minetest.sound_play("default_eat_soft", {pos = pos, gain = 1.0}, true)
        end
        minetest.remove_node(pos)
    end,
})

-- Recipe: Brown Mushroom + Red Mushroom
minetest.register_craft({
    output = "medieval_details:cheese_wheel",
    recipe = {
        {"flowers:mushroom_brown", "flowers:mushroom_red"}
    }
})


local modname = minetest.get_current_modname()

-- Wooden support pole
minetest.register_entity(modname .. ":dummy_pole", {
    initial_properties = {
        physical = false,
        collide_with_objects = false,
        visual = "cube",
        textures = {
            "default_junglewood.png",
            "default_junglewood.png",
            "default_junglewood.png",
            "default_junglewood.png",
            "default_junglewood.png",
            "default_junglewood.png"
        },
        visual_size = {x = 0.13, y = 0.925, z = 0.13},
        pointable = false,
        static_save = false,
    },
})

-- Training dummy
minetest.register_entity(modname .. ":training_dummy_entity", {
    initial_properties = {
        physical = true,
        collide_with_objects = true,
        pointable = true,
        visual = "mesh",
        mesh = "character.b3d",
        textures = {"default_wood.png"},
        visual_size = {x = 1, y = 1},
        collisionbox = {-0.3, 0, -0.3, 0.3, 1.7, 0.3},
        hp_max = 10,
        static_save = true,
    },

    on_activate = function(self)
        -- Prevent normal entity damage from bypassing hit counting
        self.object:set_armor_groups({fleshy = 0})

        -- Freeze default standing pose
        self.object:set_animation(
            {x = 0, y = 0},
            0,
            0,
            true
        )

        -- Attach shorter wooden pole
        local pole = minetest.add_entity(
            self.object:get_pos(),
            modname .. ":dummy_pole"
        )

        if pole then
            pole:set_attach(
                self.object,
                "",
                {x = 0, y = 0.4625, z = -0.20},
                {x = 0, y = 0, z = 0}
            )
            self.pole = pole
        end
    end,

    -- Wooden breaking
    on_punch = function(self, puncher, time_from_last_punch, tool_capabilities)
        if not puncher then
            return
        end

        local tool = puncher:get_wielded_item()
        local tool_name = tool:get_name()

        -- Axes break it faster than bare hands
        local hits_required = 5

        if tool_capabilities
        and tool_capabilities.groupcaps
        and tool_capabilities.groupcaps.choppy then
            hits_required = 2
        end

        self.hits = (self.hits or 0) + 1

        -- Wood chopping sound on every hit
        minetest.sound_play("default_dig_choppy", {
            pos = self.object:get_pos(),
            gain = 0.4,
            max_hear_distance = 16
        })

        -- Apply tool wear
        if tool_name ~= "" then
            tool:add_wear(math.floor(65535 / hits_required))
            puncher:set_wielded_item(tool)
        end

        if self.hits < hits_required then
            return
        end

        local pos = self.object:get_pos()

        -- Wooden breaking sound
        minetest.sound_play("default_wood_footstep", {
            pos = pos,
            gain = 1.0,
            max_hear_distance = 16
        })

        if self.pole then
            self.pole:remove()
        end

        self.object:remove()
        minetest.add_item(pos, modname .. ":training_dummy")
    end,

    on_deactivate = function(self)
        if self.pole then
            self.pole:remove()
        end
    end,
})

-- Placeable training dummy
minetest.register_craftitem(modname .. ":training_dummy", {
    description = "Wooden Training Dummy",
    inventory_image = "default_wood.png",

    on_place = function(itemstack, placer, pointed_thing)
        if not pointed_thing or pointed_thing.type ~= "node" then
            return itemstack
        end

        local under = pointed_thing.under
        local pos = pointed_thing.above
        local node = minetest.get_node(under)
        local def = minetest.registered_nodes[node.name]

        -- Remove thin snow layers
        if def
        and string.find(node.name, "snow", 1, true)
        and def.drawtype == "nodebox" then

            local below = {
                x = under.x,
                y = under.y - 1,
                z = under.z
            }

            local ground = minetest.get_node(below)
            local ground_def = minetest.registered_nodes[ground.name]

            if ground_def and ground_def.walkable then
                minetest.remove_node(under)
                pos = under
            end
        end

        local name = placer and placer:get_player_name() or ""

        if minetest.is_protected(pos, name) then
            minetest.record_protection_violation(pos, name)
            return itemstack
        end

        -- Check placement space
        local space = minetest.get_node(pos)
        local space_def = minetest.registered_nodes[space.name]

        if space_def and space_def.walkable then
            return itemstack
        end

        local dummy = minetest.add_entity(
            pos,
            modname .. ":training_dummy_entity"
        )

        if dummy then
            if placer then
                dummy:set_yaw(placer:get_look_horizontal())
            end

            if not minetest.is_creative_enabled(name) then
                itemstack:take_item()
            end
        end

        return itemstack
    end,
})


