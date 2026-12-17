SMODS.Booster {
    key = "insanity",
    atlas = "boosters",
    pos = {x = 1, y = 2},
    config = {
        choose = 2,
        extra = 5
    },
    group_key = "k_tsoi_insanity",
    weight = 2,
    kind = "Buffoon",
    cost = 5,
    create_card = function (self, card, i)
        return {set = "tsoi_insanity", area = G.pack_cards, skip_materialize = true, soulable = true, key_append = "insanitygen"}
    end,
    loc_vars = function(self, info_queue, card)
        local size = math.max(1, card.ability.extra + (G.GAME.modifiers.booster_size_mod or 0))
        local choose = math.min(card.ability.choose + (G.GAME.modifiers.booster_choice_mod or 0), size)
        return { vars = { choose, size } }
    end,
    ease_background_colour = function (self)
        ease_colour(G.C.DYN_UI.MAIN, G.C.SET.Tarot)
        ease_background_colour({new_colour = G.C.SET.Tarot, special_colout = G.C.BLACK,contrast = 2 })
    end
}