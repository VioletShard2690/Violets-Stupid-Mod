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
            { id = 'vsm_equals_neg_8_sol' },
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
                VSM.set_sol(-8, true)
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
SMODS.Challenge{key = 'test', -- taken from balatro code
    loc_txt = {
        name = 'TEST',
    },
    rules = {
        custom = {
            {id = 'no_reward'},
            -- {id = 'no_reward_specific', value = 'Big'}, -- overwrites by no_reward
            {id = 'no_extra_hand_money'},
            {id = 'no_interest'},
            -- {id = 'daily'}, -- useless
            -- {id = 'set_seed', value = 'SEEDEEDS'}, -- does nothing
        },
        modifiers = {
            {id = 'dollars', value = 100},
            {id = 'discards', value = 1},
            {id = 'hands', value = 6},
            {id = 'reroll_cost', value = 10},
            {id = 'joker_slots', value = 8},
            {id = 'consumable_slots', value = 3},
            {id = 'hand_size', value = 5},
        }
    },
    jokers = {
        {id = 'j_egg'},
        {id = 'j_egg'},
        {id = 'j_egg'},
        {id = 'j_egg'},
        {id = 'j_egg', edition = 'foil', eternal = true}
    },
    consumeables = {
        {id = 'c_sigil'}
    },
    vouchers = {
        {id = 'v_hieroglyph'},
    },
    deck = {
            enhancement = 'm_glass',
        --     edition = 'foil', -- all f##king useless
        --     gold_seal = true,
        --     yes_ranks = {['3'] = true,T = true},
        --     no_ranks = {['4'] = true},
        --     yes_suits = {S=true},
        --     no_suits = {D=true},
        -- cards = {{s='D',r='2',e='m_glass',},{s='D',r='3',e='m_glass',},{s='D',r='4',e='m_glass',},{s='D',r='5',e='m_glass',},{s='D',r='6',e='m_glass',},{s='D',r='7',e='m_glass',},{s='D',r='8',e='m_glass',},{s='D',r='9',e='m_glass',},{s='D',r='T',e='m_glass',},{s='D',r='J',e='m_glass',},{s='D',r='Q',e='m_glass',},{s='D',r='K',e='m_glass',},{s='D',r='A',e='m_glass',},{s='C',r='2',e='m_glass',},{s='C',r='3',e='m_glass',},{s='C',r='4',e='m_glass',},{s='C',r='5',e='m_glass',},{s='C',r='6',e='m_glass',},{s='C',r='7',e='m_glass',},{s='C',r='8',e='m_glass',},{s='C',r='9',e='m_glass',},{s='C',r='T',e='m_glass',},{s='C',r='J',e='m_glass',},{s='C',r='Q',e='m_glass',},{s='C',r='K',e='m_glass',},{s='C',r='A',e='m_glass',},{s='H',r='2',e='m_glass',},{s='H',r='3',e='m_glass',},{s='H',r='4',e='m_glass',},{s='H',r='5',e='m_glass',},{s='H',r='6',e='m_glass',},{s='H',r='7',e='m_glass',},{s='H',r='8',e='m_glass',},{s='H',r='9',e='m_glass',},{s='H',r='T',e='m_glass',},{s='H',r='J',e='m_glass',},{s='H',r='Q',e='m_glass',},{s='H',r='K',e='m_glass',},{s='H',r='A',e='m_glass',},{s='S',r='2',e='m_glass',},{s='S',r='3',e='m_glass',},{s='S',r='4',e='m_glass',},{s='S',r='5',e='m_glass',},{s='S',r='6',e='m_glass',},{s='S',r='7',e='m_glass',},{s='S',r='8',e='m_glass',},{s='S',r='9',e='m_glass',},{s='S',r='T',e='m_glass',},{s='S',r='J',e='m_glass',},{s='S',r='Q',e='m_glass',},{s='S',r='K',e='m_glass',},{s='S',r='A',e='m_glass',},},
        type = 'Challenge Deck'
    },
    restrictions = {
        banned_cards = {
            {id = 'j_joker'},
            {id = 'j_egg'},
        },
        banned_tags = {
            {id = 'tag_garbage'},
            {id = 'tag_handy'},
        },
        banned_other = {
            {id = 'bl_wall', type = 'blind'}
        }
    }
}
SMODS.Challenge{key = 'gamble_addict',
    loc_txt = {
        name = 'Gamble Addict'
    },
    rules = {
        custom = {
            { id = 'vsm_only_gamble_in_shop' },
        },
    },
    restrictions = {
        banned_cards = {
            { id = 'p_arcana_normal_1' }, -- all the f##king vanilla boosters
            { id = 'p_arcana_normal_2' },
            { id = 'p_arcana_normal_3' },
            { id = 'p_arcana_normal_4' },
            { id = 'p_arcana_jumbo_1' },
            { id = 'p_arcana_jumbo_2' },
            { id = 'p_arcana_mega_1' },
            { id = 'p_arcana_mega_2' },
            { id = 'p_celestial_normal_1' },
            { id = 'p_celestial_normal_2' },
            { id = 'p_celestial_normal_3' },
            { id = 'p_celestial_normal_4' },
            { id = 'p_celestial_jumbo_1' },
            { id = 'p_celestial_jumbo_2' },
            { id = 'p_celestial_mega_1' },
            { id = 'p_celestial_mega_2' },
            { id = 'p_spectral_normal_1' },
            { id = 'p_spectral_normal_2' },
            { id = 'p_spectral_jumbo_1' },
            { id = 'p_spectral_mega_1' },
            { id = 'p_standard_normal_1' },
            { id = 'p_standard_normal_2' },
            { id = 'p_standard_normal_3' },
            { id = 'p_standard_normal_4' },
            { id = 'p_standard_jumbo_1' },
            { id = 'p_standard_jumbo_2' },
            { id = 'p_standard_mega_1' },
            { id = 'p_standard_mega_2' },
            { id = 'p_buffoon_normal_1' },
            { id = 'p_buffoon_normal_2' },
            { id = 'p_buffoon_jumbo_1' },
            { id = 'p_buffoon_mega_1' },
            { id = 'p_vsm_calc' },
            { id = 'p_vsm_oops_pack' },
            
            { id = 'j_astronomer' }, -- useless jokirs
            { id = 'j_8_ball' },
            { id = 'j_fortune_teller' },
            { id = 'j_hallucination' },
            { id = 'j_sixth_sense' },
            { id = 'j_constellation' },
            { id = 'j_hallucination' },
            { id = 'j_superposition' },
            { id = 'j_seance' },
            { id = 'j_hallucination' },
            { id = 'j_vagabond' },
            { id = 'j_satellite' },
            { id = 'j_cartomancer' },

            { id = 'v_tarot_merchant' }, -- useless vouchers
            { id = 'v_planet_merchant' },
            { id = 'v_tarot_tycoon' },
            { id = 'v_planet_tycoon' },

            { id = 'v_illusion' }, -- anti blue/purple seals
            { id = 'j_certificate' },
            { id = 'c_trance' },
            { id = 'c_medium' },
            { id = 'c_vsm_luck' },
        },
        banned_tags = {
            'tag_charm',
            'tag_standard',
            'tag_ethereal',
            'tag_buffoon',
            'tag_meteor'
        }
    },
    apply = function(self)
        G.GAME.joker_rate = 0
        G.GAME.tarot_rate = 0
        G.GAME.planet_rate = 0
        G.GAME.spectral_rate = 0
        G.GAME.gamble_rate = 20
    end,
    button_colour = G.C.VSM.GAMBLE
}
-- SMODS.Challenge{key = 'qweasd',
-- -- no joker slots, every card in deck is random joker
--     loc_txt = {
--         name = 'Qwe Asd'
--     },
--     rules = {
--         custom = {
--             { id = '' },
--         },
--         modifiers = {
--             { id = 'joker_slots', value = 0 }
--         }
--     },
--     restrictions = {
--         banned_cards = {
--             'c_vsm_folder',
--             'v_antimatter'
--         },
--         banned_tags = {
--             'tag_negative'
--         }
--     },
--     apply = function(self)
--         G.E_MANAGER:add_event(Event({
--             func = function()
--                 print(tostring(pseudoseed(' ')))
--                 return true
--             end
--         }))
--     end
-- }