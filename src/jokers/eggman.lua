SMODS.Joker{
    key = "eggman",
    atlas = "eggman",
    pos = {
        x = 0,
        y = 0
    },
    config = {
        extra = {
            scalar = 5,
            chips = 50,
            xmult = 1.5,
            dollars = 5,
        }
    },
    rarity = 3,
    cost = 2,
    set = "tsoi_insanity",
    in_pool = function(self, args)
        return false
    end,
    loc_vars = function(self, infoqueue, card)
        return {
            vars = {
                card.ability.extra.scalar,
                card.ability.extra.chips,
                card.ability.extra.xmult,
                card.ability.extra.dollars
            }
        }
    end,
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint then
            -- See note about SMODS Scaling Manipulation on the wiki
            card.ability.extra_value = (card.ability.extra_value or 0) + card.ability.extra.scalar
            card:set_cost()
            return {
                message = localize('k_val_up'),
                colour = G.C.MONEY
            }
        end
        if context.individual and context.cardarea == G.play and SMODS.has_enhancement(context.other_card, 'm_stone') then
              SMODS.calculate_effect({chips = card.ability.extra.chips}, context.other_card)   
              SMODS.calculate_effect({xmult = card.ability.extra.xmult}, context.other_card)      
              SMODS.calculate_effect({dollars = card.ability.extra.dollars}, context.other_card)      
              G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.0,
                    func = function()
                    play_sound('tsoi_pingas', 0.96 + math.random() * 0.08, 1) 
                    card:juice_up()
                    return true
                    end
                }))
        end
        if context.before and not context.blueprint and context.main_eval then
            for i_card = #context.full_hand, 1, -1 do
                card = context.full_hand[i_card]
                if not SMODS.has_enhancement(card, "m_stone") then
                    play_sound("tsoi_pingas", 0.75, 1)
                    card:set_ability("m_stone", nil, true)
                    break
                end

            end
        end
    end


}
