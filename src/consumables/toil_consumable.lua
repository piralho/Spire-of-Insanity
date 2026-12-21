SMODS.Consumable {
    key = "toil_consumable",
    atlas = "tarots",
    pos = { x = 6, y = 2},
    config = {extra = {
        dollar = 5,
    }},
    set = "tsoi_bomb_fish",
    discovered = true,
    select_card = "consumeables",
	select_button_text = "b_tsoi_pull",
    loc_vars = function (self, infoqueue, card)
        local extra = card.ability.extra
        local hands = 0
        if extra.offset and G.GAME then
            hands = (G.GAME.hands_played or 0) - extra.offset
        end
        return { vars = { extra.dollar, extra.dollar * hands } }
    end,


    use = function (self, card, area, copier)
        ease_dollars(card.ability.extra.dollar * ((G.GAME.hands_played or 0)-card.ability.extra.offset))                
    end,

    can_use = function (self, card)
        return true        
    end,

    --check every frame if the antes over
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval and not context.blueprint and context.beat_boss then
            card.ability.extra.offset = (G.GAME.hands_played or 0)
            return {
                message = localize('k_reset'),
                colour = G.C.RED
        }
        end
    end,

    add_to_deck = function(self, card, from_debuff)
        if card.ability.extra.offset == nil then
            card.ability.extra.offset = G.GAME.hands_played or 0
        end
    end
}