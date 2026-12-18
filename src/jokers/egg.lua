SMODS.Joker{
    key = "egg",
    atlas = "jokers",
    discovered = true,
    pos = {
        x = 0,
        y = 10
    },
    config = {
        extra = {
            scalar = 3,
            rounds = 5,
        }
    },
    rarity = 1,
    cost = 2,
    blueprint_compat = false,
    pools = {["tsoi_insanity"] = true},
    loc_vars = function(self, infoqueue, card)
        return {
            vars = {
                card.ability.extra.scalar
            }
        }
    end,

    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then
            -- See note about SMODS Scaling Manipulation on the wiki
            card.ability.extra_value = (card.ability.extra_value or 0) + card.ability.extra.scalar
            card:set_cost()
            if (card.sell_cost or 0) < 20 then
                return {
                    message = localize('k_val_up'),
                    colour = G.C.MONEY
                }
            else
                SMODS.destroy_cards(card, nil, nil, true)
                SMODS.add_card{key = "j_tsoi_eggman"}
            
            end
        end
    end


}
