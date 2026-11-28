SMODS.Challenge{key = 'one_more',
    loc_txt = {
        name = 'One more'
    },
    rules = {
        custom = {
            { id = 'vsm_no_reroll_reset' },
        },
    },
    restrictions = { -- just to make life harder
        banned_cards = {
            { id = 'j_chaos' }
        },
        banned_tags = {
            { id = 'tag_d_six' }
        },
    },
    button_colour = G.C.GREEN
}
SMODS.Challenge{key = 'camouflage',
    loc_txt = {
        name = 'Camouflage',
    },
    rules = {
        custom = {
            { id = 'vsm_no_flush' },
        },
    },
    deck = {
        type = 'Challenge Deck',
        enhancement = 'm_wild',
    },
    restrictions = {
        banned_other = {
            { id = 'bl_window', type = 'blind' },
            { id = 'bl_club',   type = 'blind' },
            { id = 'bl_head',   type = 'blind' },
            { id = 'bl_goad',   type = 'blind' }
        },
    },
    jokers = {
        {
            id = 'j_four_fingers',
            edition = 'negative',
            eternal = true
        }
    },
    calculate = function(self, context)
        if context.debuff_hand and context.poker_hands and next(context.poker_hands['Flush']) then
            return {
                debuff = true,
                debuff_text = "Can't play Flush",
            }
        end
    end,
    button_colour = G.C.VSM.BROWN,
    text_colour = G.C.GREEN
}
SMODS.Challenge{key = 'madness',
    loc_txt = {
        name = 'Madness',
    },
    rules = {
        custom = {
            { id = 'vsm_equals_neg_2_sol' },
            { id = 'vsm_cant_change_sol' },
        },
    },
    restrictions = {
        banned_cards = { -- everything that interacts with sol
            { id = 'j_vsm_floor' },
            { id = 'j_vsm_ceiling' },
            { id = 'j_vsm_round' },
            { id = 'j_vsm_bitwise_shift_sign' },
            { id = 'j_vsm_scoring_god' },
            { id = 'j_vsm_tree_3' }
        },
        banned_other = {
            { id = 'bl_vsm_violetshard', type = 'blind' }
        },
    },
    jokers = { -- every absurd joker with negative edition and eternal sticker
        {
            id = 'j_vsm_assembly',
            edition = 'negative',
            eternal = true
        },
        {
            id = 'j_vsm_tax_evasion',
            edition = 'negative',
            eternal = true
        },
        {
            id = 'j_vsm_all_infs',
            edition = 'negative',
            eternal = true
        },
    },
    apply = function(self)
        G.E_MANAGER:add_event(Event({
            func = function()
                VSM.set_sol(-2, true)
                return true
            end
        }))
    end,
    button_colour = G.C.EDITION,
    text_colour = G.C.DARK_EDITION
}
SMODS.Challenge{key = 'sys_31',
    loc_txt = {
        name = 'System 31',
    },
    rules = {
        custom = {
            { id = 'vsm_all_windows' }
        },
    },
    jokers = {
        {
            id = 'j_vsm_all_4s',
            edition = 'negative',
            eternal = true
        }
    },
    button_colour = HEX("0827F5"),
}
