SMODS.Joker {
    key = "exam_joker",
    pos = { x = 3, y = 13 },
    atlas = "jokers",
    rarity = 1,
    blueprint_compat = false,
    cost = 5,
    discovered = true,
    pools = {["tsoi_insanity"] = true},

    calculate = function(self, card, context)
        if context.create_shop_booster then
            context.booster.cost = 0
        end
    end
}