SMODS.Joker{
    key = "icle_joker",
    atlas = "jokers",
    discovered = true,
    pos = {
        x = 4,
        y = 4
    },
    config = {extra = {
            dollars = 1,
            reset = 1,
            scalar = 1
        }},
    rarity = 2,
    cost = 6,
    pools = {["tsoi_insanity"] = true},
    loc_vars = function(self, infoqueue, card)
        return {
            vars = {
                -- returns a table with the chips defined in config (card.ability is the same as config as far as I know)
                card.ability.extra.dollars,
                card.ability.extra.scalar
            }
        }
    end,
    calculate = function(self, card, context)
        --if we are looking at a scoring card at a time and the cards are being scored(thats what G.play means) and the card is a club
        if context.individual and context.cardarea == G.play and context.other_card:is_suit("Clubs") then
            -- calculate effect is like return but different?? and text for + money will show up on the card because of context.other card
            SMODS.calculate_effect({dollars = card.ability.extra.dollars}, context.other_card)
            -- after recieving a dollar make the reference the extras table (like setting a relative directory), and change dollars by scalar (1->2, 2->3) and make a special color(?)
            SMODS.scale_card(card, {
                ref_table = card.ability.extra,
                ref_value = "dollars",
                scalar_value ="scalar",
                message_colour = G.C.ATTENTION
            })
        end
            -- if the round is over and make sure this doesn't scale twice with blueprint and make sure there isn't some evil thing with like golds and steels
        if context.end_of_round and not context.blueprint and not context.repetition and not context.individual  then
            card.ability.extra.dollars = card.ability.extra.reset
            return {
                message = localize("k_reset")
            }
        end
    end
    }