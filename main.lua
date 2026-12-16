-- SMODS.NFS is just how we load files from a directory i guess
local jokers_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/jokers")
for _, file in ipairs(jokers_src) do
    -- assert is like in python where it tries to check if the file is really there with load file and if it isn't it throws out an error
    assert(SMODS.load_file("src/jokers/" .. file))()
end