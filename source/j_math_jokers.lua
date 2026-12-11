VSM.math_joker{key = "divide_sign",
    rarity = 2,
    pos = { x = 1 },
    config = { mult = 500 },
    name = "/",
    desc = {
        "{C:mult}+#1#{} mult",
        "halves after each reroll",
        "in shop"
            },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.mult } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return { mult = card.ability.mult }
        end
        if context.reroll_shop then
            card.ability.mult = card.ability.mult / 2
            return {
                message = "/2",
                colour = G.C.MULT
            }
        end
    end
}
VSM.math_joker{key = "bitwise_shift_sign",
    rarity = 'mythic',
    pos = { x = 2 },
    name = "<<",
    desc = {
        "{X:vsm_dark_sol,C:white}=5{} sol",
        "{C:inactive}(sets {C:vsm_sol}sol{C:inactive} to <<)"
            },
    add_to_deck = function(self, card, from_debuff)
        card.ability.old_sol = G.GAME.vsm_sol
        VSM.set_sol(5)
    end,
    remove_from_deck = function(self, card, from_debuff)
        VSM.set_sol(card.ability.old_sol)
    end
}
VSM.math_joker{key = "plus_sign",
    rarity = 1,
    pos = { x = 3 },
    name = "+",
    desc = {
        "Gives {C:red}mult{} equal to",
        "your {C:attention}hand size",
        "{C:inactive}(currently {C:red}+#1#{C:inactive} mult)"
            },
    loc_vars = function(self, info_queue, card)
        local current_handsize = G.hand and G.hand.config and G.hand.config.card_limit or 0
        return { vars = { current_handsize } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            local mult = G.hand and G.hand.config and G.hand.config.card_limit
            return { mult = mult }
        end
    end
}
VSM.math_joker{key = "exponent_sign",
    rarity = 1,
    pos = { x = 4 },
    name = "^",
    desc = {
        "Gives {X:red,C:white}^mult{} equal to",
        "{C:attention}1 + current ante / 25"
            },
    calculate = function(self, card, context)
        if context.joker_main then
            local mult = 1 + G.GAME.round_resets.ante / 25
            return {
                message = "^" .. mult .. " Mult",
                colour = G.C.MULT,
                Emult_mod = mult
            }
        end
    end
}
VSM.math_joker{key = "multiply_sign",
    rarity = 2,
    config = { xmult = 1.25 },
    pos = { x = 5 },
    name = "X",
    desc = {
        "every owned {C:attention}consumeable",
        "gives {X:red,C:white}x#1#{} Mult"
            },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.xmult } }
    end,
    calculate = function(self, card, context)
        if context.other_consumeable then
            return { Xmult = card.ability.xmult }
        end
    end

}
VSM.math_joker{key = "floor",
    rarity = 1,
    name = "floor(n)",
    desc = { "{C:vsm_sol}-1{} sol" },
    add_to_deck = function(self, card, from_debuff)
        VSM.set_sol(G.GAME.vsm_sol - 1)
    end,
    remove_from_deck = function(self, card, from_debuff)
        VSM.set_sol(G.GAME.vsm_sol + 1)
    end
}
VSM.math_joker{key = "ceiling",
    rarity = 3,
    name = "ceiling(n)",
    desc = { "{C:vsm_sol}+1{} sol" },
    add_to_deck = function(self, card, from_debuff)
        VSM.set_sol(G.GAME.vsm_sol + 1)
    end,
    remove_from_deck = function(self, card, from_debuff)
        VSM.set_sol(G.GAME.vsm_sol - 1)
    end
}
VSM.math_joker{key = "round",
    rarity = 2,
    name = "round(n)",
    desc = { "{X:vsm_dark_sol,C:white}=1{} sol" },
    add_to_deck = function(self, card, from_debuff)
        card.ability.old_sol = G.GAME.vsm_sol
        VSM.set_sol(1)
    end,
    remove_from_deck = function(self, card, from_debuff)
        VSM.set_sol(card.ability.old_sol)
    end
}
VSM.math_joker{key = "0.30000000000000004",
    rarity = 1,
    name = "0.1 + 0.2",
    desc = { "{C:mult}+0.30000000000000004{} Mult" },
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                message = "+0.30000000000000004 Mult",
                colour = G.C.MULT,
                mult = 0.30000000000000004
            }
        end
    end
}
VSM.math_joker{key = "math_placeholder",
    rarity = 4,
    name = "Math Joker Placeholder",
    desc = { "{X:vsm_sol,C:white}X2{} sol" },
    add_to_deck = function(self, card, from_debuff)
        if G.GAME.vsm_sol <= VSM.max_sol_level / 2 then
            card.ability.old_sol = G.GAME.vsm_sol
            VSM.set_sol(G.GAME.vsm_sol * 2)
        else
            local levels_to_add = VSM.max_sol_level - G.GAME.vsm_sol
            card.ability.old_sol = G.GAME.vsm_sol
            VSM.set_sol(G.GAME.vsm_sol + levels_to_add)
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        if card.ability.old_sol <= VSM.max_sol_level / 2 then
            VSM.set_sol(G.GAME.vsm_sol / 2)
        else
            local levels_to_subtract = VSM.max_sol_level - card.ability.old_sol
            VSM.set_sol(G.GAME.vsm_sol - levels_to_subtract)
        end
    end
}
VSM.math_joker{key = "factorial",
    rarity = 'catastroffic',
    name = "n!",
    desc = {
        "Every played {C:attention}card{} gives {X:mult,C:white}Xmult{} equal to",
        "its {C:attention}rank{} times how much {C:attention}previous{} card gave"
            },
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then -- if it's working, don't touch it
            local xmult = 0
            if context.other_card == context.scoring_hand[1] then
                xmult = context.scoring_hand[1].base.nominal
            elseif context.other_card ~= context.scoring_hand[1] then
                for i = 1, #context.scoring_hand do
                    if context.scoring_hand[i] == context.other_card then
                        for j = 1, i do
                            if j == 1 then
                                xmult = context.scoring_hand[j].base.nominal
                            else
                                xmult = xmult * context.scoring_hand[j].base.nominal
                            end
                        end
                    end
                end
            end
            return { Xmult = xmult }
        end
    end
}
VSM.math_joker{key = "hyperfactorial",
    rarity = 'nil',
    name = "H(n)",
    desc = {
        "Every played {C:attention}card{} gives {X:mult,C:white}xMult{} and {X:chips,C:white}xChips{} equal to",
        "its {C:attention}rank{} {C:dark_edition}raised to the power of itself",
        "times how much {C:attention}previous{} card gave"
            },
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then -- lorem ipsum
            local xmult = 0
            local xchips = 0
            if context.other_card == context.scoring_hand[1] then
                local card_mult = context.scoring_hand[1].base.nominal
                xmult = card_mult ^ card_mult
                xchips = card_mult ^ card_mult
            elseif context.other_card ~= context.scoring_hand[1] then
                for i = 1, #context.scoring_hand do
                    if context.scoring_hand[i] == context.other_card then
                        for j = 1, i do
                            if j == 1 then
                                local card_mult = context.scoring_hand[j].base.nominal
                                xmult = card_mult ^ card_mult
                                xchips = card_mult ^ card_mult
                            else
                                local card_mult = context.scoring_hand[j].base.nominal
                                xmult = xmult * card_mult ^ card_mult
                                xchips = xchips * card_mult ^ card_mult
                            end
                        end
                    end
                end
            end
            return {
                Xmult = xmult,
                Xchip_mod = xchips
            }
        end
    end
}
VSM.math_joker{key = 'equals', -- no sprite (sprite color - orange)
    rarity = 3,
    name = '=',
    desc = {
        'Each {C:attention}Joker{C:vsm_balance_percent} balances',
        '{C:blue}Chips{} and {C:red}Mult{C:vsm_balance_percent} by #1#%'
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { VSM.balance_desc(10) } }
    end,
    calculate = function(self, card, context)
        if context.other_joker then
            local text = VSM.balance_a_bit(hand_chips, mult, 10, 'card')
            return text
        end
    end
}

VSM.booster{key='calc', -- calc is short for calculator
    atlas = 'boosters',
    extra = math.root(math.floor(math.tau + math.pi), math.floor(math.euler)), -- V
    cost = math.round(math.tau + math.ceil(math.euler) - math.floor(math.pi)), -- why there are no numbers T_T
    weight = math.euler / (math.ceil(math.pi) - math.floor(math.euler)), --       ^
    discovered = true,
    name = 'Calculator',
    desc = {
        'Choose {C:attention}#2#{} of up to',
        "{C:attention}#1# {C:vsm_math}math{} jokers"
    },
    group = "Calculator",
    kind = 'math',
    card_set = 'math',
    append = 'vsm_calc' -- calc is short for calculator
}