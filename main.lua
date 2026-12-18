--atlas just means like sprite stuff



--#region Atlases

SMODS.Atlas {
    key = "jokers",
    path = "jokers.png",
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = "tarots",
    path = "tarots.png",
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = "boosters",
    path = "boosters.png",
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = "eggman",
    path = "eggman.png",
    px =  935,
    py =  1245
}

SMODS.Atlas {
    key = "bomb_fish",
    path = "bomb_fish.png",
    px = 142,
    py = 192
}

SMODS.Atlas {
    key = "deltarune_explosion",
    path = "deltarune_explosion.png",
    px = 71,
    py = 100
}

--#endregion

--#region File Loading

-- local means that this variable is only for this file
-- .. means connenct strings ex: "ab" .. "cd" == "abcd"
-- SMODS.NFS is like the library we use to load files from a directory
-- this code will "get" the items in the folder made of the current mods folder provided by smods + src/jokers which is where we keep our jokers
-- also this variable is a table and is like a list but with first index being 1 instead of 0
local jokers_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/jokers")
-- ipairs gives you a position object pair for a for loop like if in python we could turn [7,4] into [(1,7),(2,4)] also it starts at 1 here
-- we don't care about position so we set it as an _ but we do care about the file name so we set that to file
for _, file in ipairs(jokers_src) do
    -- here we load the joker files relative to the current folder and we assert it so that if some bullshit happens and it returns nil instead of a function it goes "nuh uh uh" and stops the code
    -- also the parenthesis at the end is to run the function because joker files are loaded as functions i guess
    assert(SMODS.load_file("src/jokers/" .. file))()
-- i guess we have to end for loops instead of just stopping the indentation
end

local consumables_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/consumables")
for _, file in ipairs(consumables_src) do
    assert(SMODS.load_file("src/consumables/" .. file))()
end

local boosters_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/boosters")
for _, file in ipairs(boosters_src) do
    assert(SMODS.load_file("src/boosters/" .. file))()
end

--set bomb fish type
SMODS.ConsumableType {
    key = "tsoi_bomb_fish",
    primary_colour = HEX("E36920"),
    secondary_colour = HEX("141211"),
    default = "c_tsoi_toil_consumable",
    shop_rate = 0,
}

--set all jokers from the mod into a pool
SMODS.ObjectType ({
    key = "tsoi_insanity",
    default = "j_tsoi_egg"
})

--#endregion

--#region Sound Loading

SMODS.Sound:register_global()

local old_eval = G.FUNCS.evaluate_play
G.FUNCS.evaluate_play = function(e)
    G.GAME.mymod_hits = 0
    return old_eval(e)
end

function mymod_play_rising(sound, base, step, vol)
    G.GAME.mymod_hits = (G.GAME.mymod_hits or 0) + 1
    local pitch = math.min((base or 0.8) + G.GAME.mymod_hits * (step or 0.05), 2.5)
    G.E_MANAGER:add_event(Event({
        trigger = "immediate",
        func = function()
            play_sound(sound, pitch, vol or 1)
            return true
        end
    }))
end

--#endregion

--#region Helper stuff loading
assert(SMODS.load_file("src/helpers.lua"))()
--#endregion
