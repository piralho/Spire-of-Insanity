return {
    descriptions = {
        Joker = {
            -- j is the universal index for a joker and tsoi is my mods thing and test joker is the joker I made
            j_tsoi_test_joker = {
                name = "Test Joker",
                text = {
                    -- {C:chips} makes the text blue until the {} I think
                    -- #1# grabs the first value from the loc_vars function in the joker
                    -- so this would be read as "(blue) + {number of chips specified} (no longer blue) chips" so "+100 chips" but +100 is blue for an amazing reason
                    "{C:chips}+#1#{} chips"
                },
            },
            j_tsoi_icle_joker = {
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
            j_tsoi_quiz_joker = {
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
            j_tsoi_egg = {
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
            j_tsoi_eggman = {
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
                    "and {C:money}+$#4#."
                    }
                }
            },
            j_tsoi_exam_joker = {
                name = "Exam Joker",
                text = {
                    "While this joker is held",
                    "{C:attention}Booster Packs{} are {C:money}free"
                }
            },
            j_tsoi_essay_joker = {
                name = "Essay Joker",
                text = {"While this joker is {C:green}held",
                "All shop prices will be {C:attention}halved"
                }
            }
        },
        Tarot = {
            c_tsoi_work_consumable = {
                name = "Work consumable",
                text = {"Grants {C:money}$#1#{} when used"}
            },
        },
        tsoi_bomb_fish = {
            c_tsoi_toil_consumable = {
                name = "Toil Consumable",
                text = {
                    "Grants {C:money}$#1#{} per played {C:blue}hands",
                    "while {C:attention}held{}",
                    "{C:attention}Resets{} on new ante",
                    "{C:inactive,s:0.8}Currently at {C:money,s:0.8}$#2#"
                }
            },
            c_tsoi_bomb_fish = {
                name = "Bomb Fish",
                text = {
                    "On use adds {C:attention}#1#%{} of blind",
                    "requirement to score",
                    "{C:inactive,s:0.8}(will not win blind until",
                    "{C:inactive,s:0.8}hand is played)"
                }
            }
        },
        Other = {
            undiscovered_tsoi_bomb_fish = {
                name = "Undiscovered Bomb Fish",
                text = {
                    "Purchase or use",
                    "this card in an",
                    "unseeded run to",
                    "learn what it does"
                        }
                                            },
            p_tsoi_PCHOOOOO = {
                name = "PCHOOOOO Pack",
                text = {"Choose {C:attention}#1#{} of up to",
                        "{C:attention}#2#{} {C:tsoi_bomb_fish}Bomb Fish{} cards to",
                        "be used immediately"}
                                },
            p_tsoi_insanity = {
                name = "Insanity Pack",
                text = {"Choose {C:attention}#1#{} of up to",
                        "{C:attention}#2#{} {C:tsoi_insanity}Insane{} Jokers"
                        }

                                },
                            }
    },
        misc = {
            dictionary = {
                b_tsoi_bomb_fish_cards = "Bomb Fish Cards",
                k_tsoi_bomb_fish = "Bomb Fish",
                k_tsoi_bomb = "PCHOOOOO Pack",
                k_tsoi_insanity = "Insanity Pack",
                b_tsoi_pull = "PULL"
                        },
            labels = {
                tsoi_bomb_fish = "Bomb Fish"
                    }
                }
        
    
}