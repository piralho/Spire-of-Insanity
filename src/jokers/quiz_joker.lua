SMODS.Joker{
    key = "quiz_joker",
    atlas = "jokers",
    discovered = true,
    pos = {
        x = 8,
        y = 0
    },
    config = {
        extra = {
            discards = 2
        }
    },
    rarity = 2,
    cost = 7,
    pools = {["tsoi_insanity"] = true},
    loc_vars = function(self, infoqueue, card)
        return {
            vars = {
                -- returns a table with the chips defined in config (card.ability is the same as config as far as I know)
                card.ability.extra.discards
            }
        }
    end,
    --what happens when you get it
    add_to_deck = function(self, card, from_debuff)
        -- sets the amount discards will be at at end of round
        G.GAME.round_resets.discards = G.GAME.round_resets.discards + card.ability.extra.discards
        --increases current discards by amount
        ease_discard(card.ability.extra.discards)        
    end,
    --what appens when you get rid of it
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.round_resets.discards = G.GAME.round_resets.discards - card.ability.extra.discards
        ease_discard(-card.ability.extra.discards)     
    end,
    --what happens in the cashout screen
    calc_dollar_bonus = function(self, card)
        return G.GAME.current_round.discards_left
    end
    }