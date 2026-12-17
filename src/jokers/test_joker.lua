SMODS.Joker{
    key = "test_joker",
    atlas = "jokers",
    discovered = true,
    -- where in our placeholer image we will take the image (these values are multiplied by the ones is the atlas)
    pos = {
        x = 3,
        y = 10
    },
    --the info of the joker
    config = {extra = {
            chips = 100
        }},
    rarity = 1,
    cost = 5,
    pools = {["tsoi_insanity"] = true},
    --when the game asks for values it uses this instead of config for some reason
    loc_vars = function(self, infoqueue, card)
        return {
            vars = {
                -- returns a table with the chips defined in config (card.ability is the same as config as far as I know)
                card.ability.extra.chips
            }
        }
    end,
    --what is run when the joker is played
    calculate = function(self, card, context)
        -- if we are in the main joker scoring phase (like when sly joker does its thing or smth)
        if context.joker_main then
            return {
                -- see line 20
                chips = card.ability.extra.chips
            }
        end
    end
    -- there are other thing we can add here like blueprint_compat = false 
}