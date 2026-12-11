SMODS.Back{key = "descended_deck",
    discovered = true,
    atlas = 'decks',
    loc_txt = {
        name = "Descended Deck",
        text = {
            "{X:attention,C:white}x0.1{} blind size",
            "{X:vsm_dark_sol,C:white}=1{} sol",
            "{C:vsm_sol}sol{} cant be changed",
        }
    },
    apply = function(self)
        G.E_MANAGER:add_event(Event({
            func = function()
                VSM.set_sol(1)
                G.GAME.modifiers.vsm_cant_change_sol = true
                return true
            end
        }))
    end,
    calculate = function(self, back, context)
        if context.setting_blind then
            G.GAME.blind.chips = math.floor(G.GAME.blind.chips * 0.1)
        end
    end
}
SMODS.Back{key = "ascended_deck",
    discovered = true,
    atlas = 'decks',
    loc_txt = {
        name = "Ascended Deck",
        text = {
            "{X:attention,C:white}x2500{} blind size",
            "{X:vsm_dark_sol,C:white}=6{} sol",
            "win at ante {C:attention}24",
            "{C:attention}+10000{} ante scaling",
            "THIS F{X:red,C:red}UCK{}ING SCORING", -- when i just created this deck, it was x50 blind size, 16 win ante and +0 ante scaling, so, yea...
            "OPERATOR IS TO OVERPOWERED"
        }
    },
    apply = function(self)
        G.E_MANAGER:add_event(Event({
            func = function()
                VSM.set_sol(6)
                G.GAME.win_ante = 24
                G.GAME.modifiers.scaling = (G.GAME.modifiers.scaling or 1) + 10000
                G.GAME.ascended_deck_applied = true
                return true
            end
        }))
    end,
    calculate = function(self, back, context)
        if context.setting_blind then
            G.GAME.blind.chips = math.floor(G.GAME.blind.chips * 2500)
        end
    end
}
SMODS.Back{key = "small_deck_just_like_your_pp",
    discovered = true,
    atlas = 'decks',
    loc_txt = {
        name = "idk how to call this deck",
        text = {
                    "No Big Blind",
                    "No Boss Blind",
                    "{C:inactive,s:0.8}(wait, how i'm supposed to increase ante?)",
                    VSM.wip_text
        }
    },
    apply = function(self)
        G.E_MANAGER:add_event(Event({
            func = function()
                G.GAME.round_resets.blind_states["Boss"] = "Hide"
                G.GAME.round_resets.blind_states["Big"] = "Hide"
                return true
            end
        }))
    end,
    update = function(self, deck, dt)
        -- if G.GAME.round_resets.blind_states["Boss"] ~= "Hide" then G.GAME.round_resets.blind_states["Boss"] = "Hide" end
        -- if G.GAME.round_resets.blind_states["Big"] ~= "Hide" then G.GAME.round_resets.blind_states["Big"] = "Hide" end -- doesn't workz
    end
}
SMODS.Back{key = "kced_amsalp",
    discovered = true,
    atlas = 'decks',
    pos = { x = 1, y = 0 },
    loc_txt = {
        name = "kceD amsalP",
        text = {
            "swaps {C:chips}Chips{} with {C:mult}Mult",
            "before scoring",
            VSM.wip_text
        }
    },
    calculate = function(self, card, context)
        -- if context.before then
            -- return {
            --     swap = true -- updates back for some reason
            -- }

            -- local old_mult = mult -- lterally the same
            -- mult = mod_mult(hand_chips)
            -- hand_chips = mod_chips(old_mult)
            -- update_hand_text({delay = 0}, {chips = hand_chips, mult = mult})
        -- end
        
        -- if context.individual and context.cardarea == G.play and not context.other_card then
        --     return {
        --         swap = true
        --     }
        -- end

        -- if context.individual and context.cardarea == G.play then
        --     if context.other_card == context.scoring_hand[1] then
        --         return {
        --             swap = true -- swaps every time first card in scoring is scored, not what i wanted -- atleast it doesn't updates back
        --         }
        --     end
        -- end
    end
}
SMODS.Back{key = 'greg_deck',
    loc_txt = {
        name = 'Greg Deck',
        text = {
            "Start run with all cards",
            "of a {C:attention}random suit{}",
            "converted into {C:attention}Greg{} cards"
        }
    },
    discovered = true,
    atlas = 'decks',
    pos = { x = 2, y = 0 },
    apply = function(self)
        G.E_MANAGER:add_event(Event({
        func = function()
            local random_card = pseudorandom_element(G.P_CARDS, pseudoseed('greg_deck'))
            local target_suit = random_card.suit
            for k, v in pairs(G.playing_cards) do
            if v.base.suit == target_suit then
                v:set_ability(G.P_CENTERS.m_vsm_greg)
            end
            end
            return true
        end
        }))
    end
}
SMODS.Back{key = 'rigged_deck',
    loc_txt = {
        name = 'Rigged Deck',
        text = {
            "{C:green}good{} probabilities now",
            "has {C:attention}better{} odds",
            "and {C:red}bad{} probabilities",
            "has {C:attention}worser{} odds to happen",
            VSM.wip_text
        }
    },
    discovered = true,
    atlas = 'decks',
    apply = function(self)
        G.E_MANAGER:add_event(Event({ -- will not work if those overrides will be in overrides.lua
        func = function()
            -- Jokers
            G.P_CENTERS.j_8_ball.config.extra = G.P_CENTERS.j_8_ball.config.extra - 1 -- 1 in 3
            G.P_CENTERS.j_gros_michel.config.extra.odds = G.P_CENTERS.j_gros_michel.config.extra.odds + 4 -- 1 in 10
            G.P_CENTERS.j_business.config.extra = G.P_CENTERS.j_business.config.extra * 0.75 -- 1 in 1.5
            G.P_CENTERS.j_space.config.extra = G.P_CENTERS.j_space.config.extra / 2 -- 1 in 2
            G.P_CENTERS.j_cavendish.config.extra.odds = G.P_CENTERS.j_cavendish.config.extra.odds * 10 -- 1 in 10000
            G.P_CENTERS.j_reserved_parking.config.extra.odds = G.P_CENTERS.j_reserved_parking.config.extra.odds * 0.6 -- 1 in 1.2
            G.P_CENTERS.j_hallucination.config.extra = G.P_CENTERS.j_hallucination.config.extra * 0.9 -- 1 in 1.8
            G.P_CENTERS.j_bloodstone.config.extra.odds = G.P_CENTERS.j_bloodstone.config.extra.odds * 0.845 -- 1 in 1.69, nice
            -- Tarots
            G.P_CENTERS.c_wheel_of_fortune.config.extra = G.P_CENTERS.c_wheel_of_fortune.config.extra / 2
            -- Enhancements
            G.P_CENTERS.m_glass.config.extra = G.P_CENTERS.m_glass.config.extra + 2 -- 1 in 6
             -- all code below is for lucky enhancement
            function Card:get_chip_mult()
                if self.ability.set == 'Joker' then return 0 end
                local ret = (not self.ability.extra_enhancement and self.ability.perma_mult) or 0
                if self.ability.effect == "Lucky Card" then
                    if SMODS.pseudorandom_probability(self, 'lucky_mult', 1, 3) then
                        self.lucky_trigger = true
                        ret = ret + self.ability.mult
                    end
                else
                    ret = ret + self.ability.mult
                end
                return ret
            end

            function Card:get_p_dollars()
                local ret = 0
                local obj = G.P_SEALS[self.seal] or {}
                if obj.get_p_dollars and type(obj.get_p_dollars) == 'function' then
                    ret = ret + obj:get_p_dollars(self)
                elseif self.seal == 'Gold' and not self.ability.extra_enhancement then
                    ret = ret +  3
                end
                if self.ability.p_dollars > 0 then
                    if self.ability.effect == "Lucky Card" then 
                        if SMODS.pseudorandom_probability(self, 'lucky_money', 1, 10) then
                            self.lucky_trigger = true
                            ret = ret +  self.ability.p_dollars
                        end
                    else
                        ret = ret + self.ability.p_dollars
                    end
                elseif self.ability.p_dollars < 0 then
                    ret = ret + self.ability.p_dollars
                end
                ret = ret + ((not self.ability.extra_enhancement and self.ability.perma_p_dollars) or 0)
                if ret ~= 0 then
                    G.GAME.dollar_buffer = (G.GAME.dollar_buffer or 0) + ret
                    if not Talisman.config_file.disable_anims then G.E_MANAGER:add_event(Event({func = (function() G.GAME.dollar_buffer = 0; return true end)})) else G.GAME.dollar_buffer = 0 end
                end
                return ret
            end
            SMODS.Enhancement:take_ownership('lucky', {
                loc_txt = {
                    name = 'Lucky Card',
                    text = {
                        "{C:green}#1# in #3#{} chance",
                        "for {C:mult}+#2#{} Mult",
                        "{C:green}#6# in #5#{} chance",
                        "to win {C:money}$#4#"
                    }
                },
                loc_vars = function(self, info_queue, card)
                    local probs = G.GAME.probabilities.normal
                    return { vars = { probs, card.ability.mult, 3, card.ability.p_dollars, 10, probs } } -- will return nil on 3rd line if i didn't use second probs in loc_vars for some reason
                end
            }) -- lucky enhancement torture ends
            -- Bosses
            -- WIP
            return true
        end
        }))
    end
}
SMODS.Back{key = "kced_deggir",
    discovered = true,
    atlas = 'decks',
    loc_txt = {
        name = "kceD deggiR",
        text = {
                    "Enhancements now",
                    "gives {C:attention}better{} effects"
        }
    },
    apply = function(self)
        G.E_MANAGER:add_event(Event({
            func = function()
                G.P_CENTERS.e_foil.config.extra = G.P_CENTERS.e_foil.config.extra * 4.5 -- +225
                G.P_CENTERS.e_holo.config.extra = G.P_CENTERS.e_holo.config.extra * 5 -- +50
                G.P_CENTERS.e_polychrome.config.extra = G.P_CENTERS.e_polychrome.config.extra + 1 -- X2.5
                G.P_CENTERS.e_negative.config.extra = G.P_CENTERS.e_negative.config.extra * 2 -- +2
                return true
            end
        }))
    end
}
SMODS.Back{key = 'rgb_deck',
    discovered = true,
    atlas = 'decks',
    loc_txt = {
        name = "RGB Keyboard Deck",
        text = {
            "Screen starts with",
            "a random {C:attention}Edition{}"
        },
    },
    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                local ed = pseudorandom_element(VSM.RGB_EDITIONS, pseudoseed('vsm_rgb_monitor'))
                G.GAME.vsm_rgb_edition = ed
                if ed == 'foil' then play_sound('foil1', 1.2, 0.4)
                elseif ed == 'holo' then play_sound('holo1', 1.2*1.58, 0.4)
                elseif ed == 'polychrome' then play_sound('polychrome1', 1.2, 0.7)
                elseif ed == 'negative' then play_sound('negative', 1.5, 0.4)
                end
                return true
            end
        }))
    end,
    calculate = function(self, back, context)
        if context.final_scoring_step then
            local ed = G.GAME.vsm_rgb_edition
            if ed == 'foil' then return { chips = 50 }
            elseif ed == 'holo' then return { mult = 10 }
            elseif ed == 'polychrome' then return { xmult = 1.5 }
            end
        end
    end
}
SMODS.Back{key = 'banana_deck',
    discovered = true,
    atlas = 'Joker',
    prefix_config = { atlas = false },
    pos = { x = 7, y = 6 },
    loc_txt = {
        name = "Banana Deck",
        text = {
            "there's {C:red}no{} such thing",
            'as {C:attention}"enough bananas"',
        },
    },
    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                local cavendish_count = 0
                for k, v in pairs(G.playing_cards) do
                    if VSM.chance('vsm_banana_deck', 1, 10) then
                        v:vsm_bananafy(true)
                        cavendish_count = cavendish_count + 1
                    else
                        v:vsm_bananafy()
                    end
                end
                if cavendish_count == #G.playing_cards then
                    check_for_unlock({ type = 'vsm_cavendish_deck' })
                end
                return true
            end
        }))
    end
}
SMODS.Back{key = 'chips_deck',
    discovered = true,
    atlas = 'decks',
    loc_txt = {
        name = "Chips Deck",
        text = {
            "start a run with {C:attention}Wee Joker{}",
            "and {C:attention}Hack",
            "{X:red,C:white}^0{} Mult after",
            "all scoring is finished"
        },
    },
    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                VSM.create_joker('j_wee', self.key)
                VSM.create_joker('j_hack', self.key)
                return true
            end
        }))
    end,
    calculate = function(self, back, context)
        if context.final_scoring_step then
            return {
                Emult_mod = 0
            }
        end
    end
}
SMODS.Back{key = 'very_big_deck',
    discovered = true,
    atlas = 'decks',
    loc_txt = {
        name = "Very Big Deck ",
        text = {
            "Start with {C:attention}10 suits",
            "in your deck"
        },
    },
    apply = function(self, back)
        VSM.ten_suits = true
    end
}
SMODS.Back{key = 'thin_deck',
    discovered = true,
    atlas = 'decks',
    loc_txt = {
        name = "Thin Deck",
        text = {
            "{C:vsm_fs_req}+1 Flush{} requirement",
            "{C:vsm_fs_req}-1 Straight{} requirement",
        },
    },
    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                G.GAME.vsm_flush_req = G.GAME.vsm_flush_req + 1
                G.GAME.vsm_straight_req = G.GAME.vsm_straight_req - 1
                return true
            end
        }))
    end
}
SMODS.Back{key = 'testdeck',
    loc_txt = {
        name = 'Gamble Test DEck',
        text = {
            'test',
            '{C:purple}+20 Consumable slots',
            string.rep(VSM.wip_text, 10)
        }
    },
    config = { consumable_slot = 20 },
    print_gcu = function(self)
        print(string.rep('-', 50))
        for k, v in pairs(G.GAME.vsm_gamble.cards_used) do
            print(k .. ' has been used ' .. v .. ' times')
        end
    end,
    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                for i = 1, 5 do
                    print(pseudorandom_element(G.P_CENTER_POOLS.Gamble, pseudoseed('vsm_paradox')).key)
                end
                self.print_gcu()
                return true
            end
        }))
    end,
    calculate = function(self, back, context)
        if context.setting_blind then
            self.print_gcu()
        end
    end
}