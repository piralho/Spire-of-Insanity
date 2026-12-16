return {
    descriptions = {
        Joker = {
            -- j is the universal index for a joker and TSoI is my mods thing and test joker is the joker I made
            j_TSoI_test_joker = {
                name = "Test Joker",
                text = {
                    -- {C:chips} makes the text blue until the {} I think
                    -- #1# grabs the first value from the loc_vars function in the joker
                    -- so this would be read as "(blue) + {number of chips specified} (no longer blue) chips" so "+100 chips" but +100 is blue for an amazing reason
                    "{C:chips}+#1#{} chips"
                },
            },
            j_TSoI_icle_joker = {
                name = "Icle Joker",
                text = {
                    {
                        "Gives {C:money}$#1#{} for each",
                        "Scoring {C:clubc}Club{} Card"
                    },
                    {
                        "Money scales by {C:attention}#2#",
                        "every trigger",
                        "{C:inactive}(Resets at end of round)"
                    }
                },
            },
            j_TSoI_quiz_joker = {
                name = "Quiz Joker",
                text = {
                    {
                        "{C:red}+#1# discards{} while held"
                },
                  {  "At end of round gain {C:money}$1",
                    "Per unspent discard"
                  }
                }
            },
        }
    }
}