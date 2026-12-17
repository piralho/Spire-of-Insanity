SMODS.Joker{
    key = "essay_joker",
    atlas = "jokers",
    pos = {
        x = 5,
        y = 6
    },
    rarity = 2,
    cost = 6,
    blueprint_imcompatible = true,
    discovered = true,
    pools = {["tsoi_insanity"] = true},
    }

local old_set_cost_function = Card.set_cost
Card.set_cost = function(self)
    old_set_cost_function(self)
    if next(SMODS.find_card("j_tsoi_essay_joker")) then
        self.cost = self.cost /2
    end
end