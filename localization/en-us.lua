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
            j_TSoI_egg = {
                name = "Egg?",
                text = {{
                    "This joker gains {C:money}$#1#{} of",
                    "{C:attention}sell value{} at",
                    "end of round"},
                    {
                        "This joker will {C:green}evolve{} if",
                        "it surpasses {C:attention}$20{} of {C:attention}sell value",
                        "{C:inactive,s:0.8}It's evolution!"

                    }
                }
            },
            j_TSoI_eggman = {
                name = "E.G.G.M.A.N",
                text = {
                    {
                    "This joker gains {C:money}$#1#{} of",
                    "{C:attention}sell value{} at",
                    "end of round"
                    },
                    {
                    "On play hand converts the",
                    "{C:attention}rightmost non-Stone card",
                    "into a {C:attention}Stone Card.",
                    "{C:attention}Stone Cards{} now give",
                    "{C:chips}+#2# chips{}, {X:mult,C:white} X#3# {} mult",
                    "and {C:money}+$#4# dollars."
                    }
                }
            },
            j_TSoI_exam_joker = {
                name = "Exam Joker",
                text = {
                    "While this joker is held",
                    "{C:attention}Booster Packs{} are {C:money}free"
                }
            },
            j_TSoI_essay_joker = {
                name = "Essay Joker",
                text = {"While this joker is {C:green}held",
                "All shop prices will be {C:attention}halved"
                }
            }
        }
    }
}