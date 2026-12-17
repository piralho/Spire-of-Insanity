--atlas just means like sprite stuff
--#region Atlases

SMODS.Atlas {
    key = "jokers",
    path = "jokers.png",
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = "eggman",
    path = "eggman.png",
    px =  935,
    py =  1245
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

--#endregion

--#region Sound Loading

SMODS.Sound:register_global()

--#endregion
