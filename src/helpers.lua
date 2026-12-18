tsoi = tsoi or {}

local EXP_FRAMES, EXP_FPS = 12, 7
function tsoi.play_explosion()
    local atlas = G.ASSET_ATLAS["tsoi_deltarune_explosion"]
    local h = 5
    local w = h * atlas.px / atlas.py
    local sprite = Sprite(0, 0, w, h, atlas, { x = 0, y = 0 })

    local target = G.HUD:get_UIE_by_ID('hand_text_area')
    local ui = UIBox{
        definition = {
            n = G.UIT.ROOT,
            config = { colour = G.C.CLEAR },
            nodes = { { n = G.UIT.O, config = { object = sprite } } },
        },
        config = {
            align = 'cm',
            offset = { x = 1, y = -2 },
            major = target
        },
    }
    play_sound("tsoi_deltarune_explosion", 0.96 + math.random() * 0.08, 0.5)
    local start = G.TIMERS.REAL
    G.E_MANAGER:add_event(Event({
        blocking = false,
        blockable = false,
        func = function()
            local frame = math.floor((G.TIMERS.REAL - start) * EXP_FPS)
            if frame >= EXP_FRAMES then
                ui:remove()
                return true
            end
            sprite:set_sprite_pos({ x = frame, y = 0 })
            return false   
        end,
    }))
end


tsoi.pending_win = false
local old_game_update = Game.update
function Game:update(dt)
    old_game_update(self, dt)
    if tsoi.pending_win and G.STATE == G.STATES.SELECTING_HAND then
        tsoi.pending_win = false
        if G.GAME.chips >= G.GAME.blind.chips then
            G.STATE = G.STATES.NEW_ROUND
            G.STATE_COMPLETE = false
        end
    end
end
