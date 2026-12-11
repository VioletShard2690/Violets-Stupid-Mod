SMODS.Seal{key = 'parabola',
    atlas = 'seals',
    pos = { x = 5, y = 0 },
    loc_txt = {
        name = 'Parabola Seal',
        label = 'Parabola Seal',
        text = {
            "{X:mult,C:white}^1.05{} Mult",
            "{X:chips,C:white}^1.05{} Chips"
        }
    },
    discovered = true,
    badge_colour = HEX("CFCFCF"),
    text_colour = G.C.VSM.BLACK,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            return {
                Emult_mod = 1.05,
                Echip_mod = 1.05,
                message = '^1.05',
                colour = G.C.DARK_EDITION
            }
        end
    end
}
SMODS.Seal{key = 'mult',
    atlas = 'seals',
    pos = { x = 1, y = 0 },
    loc_txt = {
        name = 'Mult Seal',
        label = 'Mult Seal',
        text = {
            "{C:red}+20{} Mult"
        }
    },
    discovered = true,
    badge_colour = G.C.RED,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            return { mult = 20 }
        end
    end
}
SMODS.Seal{key = 'chip',
    atlas = 'seals',
    pos = { x = 2, y = 0 },
    loc_txt = {
        name = 'Chip Seal',
        label = 'Chip Seal',
        text = {
            "{C:chips}+100{} Chips"
        }
    },
    discovered = true,
    badge_colour = G.C.BLUE,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            return { chips = 100 }
        end
    end
}
SMODS.Seal{key = 'double',
    atlas = 'seals',
    pos = { x = 3, y = 0 },
    loc_txt = {
        name = 'Double Seal',
        label = 'Double Seal',
        text = {
            "This card gains",
            "{C:red}+2{} Mult permanently",
            "if it scored in",
            "{C:attention}first hand{} of round"
        }
    },
    discovered = true,
    badge_colour = G.C.FILTER,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play and G.GAME.current_round.hands_played == 0 then
            if card.ability.perma_mult then
                card.ability.perma_mult = card.ability.perma_mult + 2
            else
                card.ability.perma_mult = 2
            end
            return {
                message = '+2'
            }
        end
    end
}
SMODS.Seal{key = 'ctrl_v',
    atlas = 'seals',
    pos = { x = 5, y = 0 },
    loc_txt = {
        name = 'Ctrl+V Seal',
        label = 'Ctrl+V Seal',
        text = {
            "creates a {C:attention}copy{} of {C:attention}this{} card",
            "when it played in",
            "{C:attention}last hand{} of round"
        }
    },
    discovered = true,
    badge_colour = G.C.GREEN,
    text_colour = G.C.VSM.BLACK,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play and G.GAME.current_round.hands_left == 0 then
            local _card = copy_card(card, nil, nil, G.playing_card)
            _card:add_to_deck()
            G.deck.config.card_limit = G.deck.config.card_limit + 1
            table.insert(G.playing_cards, _card)
            G.hand:emplace(_card)
            _card.states.visible = nil
            G.E_MANAGER:add_event(Event({
                func = function()
                    _card:start_materialize()
                    return true
                end
            }))
            return {
                message = localize('k_copied_ex'),
                colour = G.C.GREEN,
                playing_cards_created = {true}
            }
        end
    end
}
SMODS.Seal{key = 'unknown',
    atlas = 'seals',
    pos = { x = 5, y = 0 },
    loc_txt = {
        name = 'Unknown Seal',
        label = 'Unknown Seal',
        text = {
            "turns into a",
            "{C:dark_edition}random {C:attention}seal",
            "{C:attention}after{} this {C:attention}card",
            "is {C:attention}scored"
        }
    },
    discovered = true,
    badge_colour = G.C.VSM.BLACK,
    calculate = function(self, card, context)
        if context.after then
            local new_seal = pseudorandom_element(G.P_CENTER_POOLS.Seal, pseudoseed('vsm_unknown_seal')).key
            card.seal = nil
            card.seal = new_seal
            return {
                message = 'Seal!',
                colour = G.C.VSM.BLACK
            }
        end
    end
}
SMODS.Seal{key = 'gradient',
    atlas = 'seals',
    pos = { x = 5, y = 0 },
    loc_txt = {
        name = 'Gradient Seal',
        label = 'Gradient Seal',
        text = {
            '{C:vsm_balance_percent}Balances{C:blue} Chips{}',
            'and {C:red}Mult{C:vsm_balance_percent} by #1#%'
        }
    },
    discovered = true,
    badge_colour = G.C.VSM.BALANCE_PERCENT,
    loc_vars = function(self, info_queue, card)
        return { vars = { VSM.balance_desc(60) } }
    end,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            local text = VSM.balance_a_bit(hand_chips, mult, 60, 'card')
            return text
        end
    end
}