SMODS.Consumable {
    key = "toil_consumable",
    atlas = "tarots",
    pos = { x = 6, y = 2},
    config = {extra = {
        dollar = 5
    }},
    set = "tsoi_bomb_fish",
    discovered = true,
    loc_vars = function (self, infoqueue, card)
        return {vars = {
            card.ability.extra.dollar,
            card.ability.extra.dollar * G.GAME.hands_played
        }}
    end,
    use = function (self, card, area, copier)
        ease_dollars(card.ability.extra.dollar * G.GAME.hands_played)                
    end,
    can_use = function (self, card)
        return true        
    end
}