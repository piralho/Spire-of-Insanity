
SMODS.Consumable {
    key = "bomb_fish",
    atlas = "bomb_fish",
    pos = { x = 0, y = 0},
    config = {extra = {
        percent = 20
    }},
    set = "tsoi_bomb_fish",
    discovered = true,
    select_card = "consumeables",
	select_button_text = "b_tsoi_pull",
    loc_vars = function (self, infoqueue, card)
        return {vars = {
            card.ability.extra.percent
        }}
    end,
    use = function (self, card, area, copier)
        tsoi.play_explosion()
        G.GAME.chips = G.GAME.chips + (G.GAME.blind.chips * card.ability.extra.percent / 100)   
        tsoi.pending_win = true
        
    end,
    can_use = function (self, card)
        return G.hand and G.GAME.blind.in_blind and G.STATE == G.STATES.SELECTING_HAND      
    end
}