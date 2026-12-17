SMODS.Booster {
    key = "PCHOOOOO",
    atlas = "boosters",
    pos = {x = 1, y = 8},
    config = {
        --choose and extra are how many cards you can choose and pick from for a booster pack so this is like you can choose 1 of 4 cards
        choose = 1,
        extra = 4
    },
    group_key = "k_tsoi_bomb",
    weight = 1,
    cost = 4,
    kind = "PCHOOOOO",
    create_card = function (self, card, i)
        return {set = "tsoi_bomb_fish", area = G.pack_cards, skip_materialize = true, soulable = true, key_append = "PCHOOOOOgen"}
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