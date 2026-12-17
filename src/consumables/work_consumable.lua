SMODS.Consumable {
    key = "work_consumable",
    atlas = "tarots",
    pos = { x = 6, y = 2},
    config = {extra = {
        dollar = 10
    }},
    set = "Tarot",
    discovered = true,
    loc_vars = function (self, infoqueue, card)
        return {vars = {
            card.ability.extra.dollar
        }}
    end,
    use = function (self, card, area, copier)
        ease_dollars(card.ability.extra.dollar)                
    end,
    can_use = function (self, card)
        return true        
    end
}