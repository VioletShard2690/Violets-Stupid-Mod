SMODS.ConsumableType{key = "Gamble",
	primary_colour = G.C.VSM.GAMBLE,
	secondary_colour = G.C.VSM.GAMBLE,
	collection_rows = { 5, 4 },
	shop_rate = 0,
    loc_txt = {
        name = 'Gamble Card',
        collection = 'Gamble Cards',
        undiscovered = {
            name = "Locked",
            text = {
                "Gamble this card to discover"
            }
        }
    },
	default = "c_vsm_wormhole"
}

-- cards
VSM.GambleCard{name = 'Implant',
    chance = 6,
    gain = {
        text = 'to gain {C:blue}+#1# hand#2#',
        func = function(self, card)
            ease_hands_played(card.ability.ammount)
            G.GAME.round_resets.hands = G.GAME.round_resets.hands + card.ability.ammount
        end
    }
}
VSM.GambleCard{key = 'trashing_can',
    name = 'Trashing Can',
    chance = 4,
    gain = {
        text = 'to gain {C:red}+#1# discard#2#',
        func = function(self, card)
            ease_discard(card.ability.ammount)
            G.GAME.round_resets.discards = G.GAME.round_resets.discards + card.ability.ammount
        end
    }
}
VSM.GambleCard{name = 'Glasses',
    chance = 5,
    gain = {
        text = 'to gain {C:attention}+#1# hand size',
        func = function(self, card)
            G.hand:change_size(card.ability.ammount)
        end
    }
}
VSM.GambleCard{name = 'Pocket',
    chance = 7,
    gain = {
        text = 'to gain {C:purple}+#1# consumable slot#2#',
        func = function(self, card)
            G.consumeables:change_size(card.ability.ammount)
        end
    }
}
VSM.GambleCard{name = 'Folder',
    chance = 9,
    gain = {
        text = 'to gain {C:dark_edition}+#1# joker slot#2#',
        func = function(self, card)
            G.jokers:change_size(card.ability.ammount)
        end
    }
}
VSM.GambleCard{key = 'wheel_of_wheels',
    name = 'Wheel of Wheels',
    chance = 3,
    can_use = function(self, card)
        return G.GAME.vsm_gamble.probability > 0 and not G.GAME.vsm_one_time_guaranteed_wof
    end,
    gain = {
        text = {
            'to make next',
            '{C:purple}Wheel of Fortune',
            '{C:attention}guaranteed'
        },
        func = function(self, card)
            G.GAME.vsm_one_time_guaranteed_wof = true
        end
    }
}
VSM.GambleCard{name = 'Lazer',
    chance = 25,
    can_use = function(self, card)
        return G.GAME.vsm_gamble.probability > 0 and not G.GAME.vsm_force_plasma_balancing and
        G.GAME.selected_back.effect.center.key ~= 'b_plasma'
    end,
    gain = {
        text = {
            'to activate {C:dark_edition}Balancing',
            'from {C:attention}Plasma Deck'
        },
        func = function(self, card)
            G.GAME.vsm_force_plasma_balancing = true
        end
    },
    in_pool = function(self, args)
        return G.GAME.selected_back.effect.center.key ~= 'b_plasma'
    end
}
VSM.GambleCard{name = 'Brain',
    chance = 5,
    gain = {
        text = {
            'to create {C:attention}random',
            '{C:vsm_gamble}Gamble Card'
        },
        func = function(self, card)
            local _card = create_card('Gamble', G.consumeables, nil, nil, nil, nil, nil, 'vsm_brain')
            _card:add_to_deck()
            G.consumeables:emplace(_card)
            card:juice_up(0.3, 0.5)
        end
    }
}
VSM.GambleCard{key = 'gambling_machine',
    name = 'Gambling Machine',
    chance = 12,
    gain = {
        ammount = 1,
        text = {
            'to gain {C:attention}+#1# additional',
            'card#2# in {C:vsm_gamble}Nope! Packs',
            'to {C:attention}choose{} from'
        },
        func = function(self, card)
            G.GAME.vsm_gamble.extra_pack_choose = G.GAME.vsm_gamble.extra_pack_choose + card.ability.ammount
        end
    }
}
VSM.GambleCard{name = 'Fanta',
    chance = 2,
    gain = {
        text = 'to obtain random {C:attention}tag',
        func = function(self, card)
            local tag = pseudorandom_element(G.P_CENTER_POOLS.Tag, pseudoseed('vsm_gamble_tag')).key
            add_tag(Tag(tag))
            play_sound('generic1', 0.9 + math.random()*0.1, 0.8)
            play_sound('holo1', 1.2 + math.random()*0.1, 0.4)
        end
    }
}
VSM.GambleCard{name = 'Paradox',
    paradox = true,
    chance = 10,
    gain = {
        text = {
            'to make next',
            '{C:vsm_gamble}Gamble Card',
            '{C:attention}guaranteed'
        },
        func = function(self, card)
            G.GAME.vsm_gamble.one_time_guaranteed = true
        end
    }
}
VSM.GambleCard{key = 'triple_seven',
    name = 'Triple Seven',
    chance = 3,
    gain = {
        ammount = 25,
        text = 'to earn {C:money}$#1#',
        func = function(self, card)
            ease_dollars(card.ability.ammount)
        end
    },
    fail = {
        ammount = 5,
        text = 'loses {C:red}$#5#',
        func = function(self, card)
            ease_dollars(-card.ability.fail_ammount)
        end
    }
}
VSM.GambleCard{name = 'Moon',
    chance = 3,
    mph = function(self)
        local mph = "High Card"
        local play_count = -1
        for k, v in pairs(G.GAME.hands) do
            if v.played > play_count then
                play_count = v.played
                mph = k
            end
        end
        return mph, play_count
    end,
    loc_vars = function(self, info_queue, card)
        local mph, play_count = self.mph()
        if play_count == 0 then
            mph = "High Card"
        end
        local s, a = '', card.ability.ammount
        if a ~= 1 then s = 's' end
        return { vars = { mph, nil, G.GAME.vsm_gamble.probability, card.ability.chance, a, s } }
    end,
    gain = {
        ammount = 2,
        text = {
            'to {C:attention}upgrade{} your',
            '{C:attention}most played{} poker hand',
            '{C:attention}#5#{} time#6#',
            '{C:inactive}(will maybe upgrade {C:attention}#1#{C:inactive})'
        },
        func = function(self, card)
            local mph, play_count = self.mph()
            SMODS.smart_level_up_hand(card, mph, nil, card.ability.ammount)
        end
    },
    fail = {
        text = {
            '{C:red}decreases{} level of',
            'random poker hand'
        },
        func = function(self, card)
            local hand_list = {}
            for k, v in pairs(G.GAME.hands) do
                hand_list[#hand_list+1] = k
            end
            local random_hand = pseudorandom_element(hand_list, pseudoseed('vsm_moon'))
            SMODS.smart_level_up_hand(card, random_hand, nil, -1)
        end
    }
}
VSM.GambleCard{key = 'clone_machine',
    name = 'Clone Machine',
    chance = 8,
    can_use = function(self, card)
        if G.GAME.vsm_gamble.probability <= 0 then return false end
        for _, c in ipairs(G.consumeables.cards) do
            if c ~= card and #G.consumeables.cards < G.consumeables.config.card_limit then return true end
        end
        return false
    end,
    gain = {
        text = {
            'to {C:attention}copy{} a random',
            'consumable'
        },
        func = function(self, card)
            local cards = {}
            for _, c in ipairs(G.consumeables.cards) do
                if c ~= card then cards[#cards+1] = c end
            end
            local target = pseudorandom_element(cards, pseudoseed('vsm_mirror'))
            if target then
                local copy = copy_card(target)
                copy:add_to_deck()
                G.consumeables:emplace(copy)
            end
        end
    }
}
SMODS.Consumable{key = 'house',
    loc_txt = {
        name = 'House',
        text = {
            '{C:vsm_gamble_prob}#1# in #2# chance',
            'to gain {C:vsm_gamble}+1 gamble probability',
            '{C:vsm_gamble_prob}otherwise:',
            '{C:red}-0.1{C:vsm_gamble} gamble probability'
        }
    },
    discovered = true,
    set = 'Spectral',
    hidden = true,
    soul_set = 'Gamble',
    loc_vars = function(self, info_queue, card)
        return { vars = { G.GAME.vsm_gamble.probability, G.GAME.vsm_gamble.probability + 1 } }
    end,
    can_use = function(self, card)
        return G.GAME.vsm_gamble.probability > 0
    end,
    use = function(self, card, area, copier)
        if VSM.chance(pseudoseed('vsm_' .. self.key), G.GAME.vsm_gamble.probability,
            G.GAME.vsm_gamble.probability + 1, true) then
            G.GAME.vsm_gamble.probability = G.GAME.vsm_gamble.probability + 1
            G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
                attention_text({
                    text = 'Yep!',
                    scale = 1.3,
                    hold = 1.4,
                    major = card,
                    backdrop_colour = G.C.GREEN,
                    align = (G.STATE == G.STATES.TAROT_PACK or G.STATE == G.STATES.SPECTRAL_PACK) and 'tm' or 'cm',
                    offset = {x = 0, y = (G.STATE == G.STATES.TAROT_PACK or G.STATE == G.STATES.SPECTRAL_PACK) and -0.2 or 0},
                    silent = true
                    })
                    G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.06*G.SETTINGS.GAMESPEED, blockable = false, blocking = false, func = function()
                        play_sound('tarot2', 0.76, 0.4);return true end}))
                    play_sound('tarot2', 1, 0.4)
                    card:juice_up(0.3, 0.5)
            return true end }))
        else
            G.GAME.vsm_gamble.probability = G.GAME.vsm_gamble.probability - 0.1
            G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
                attention_text({
                    text = localize('k_nope_ex'),
                    scale = 1.3,
                    hold = 1.4,
                    major = card,
                    backdrop_colour = G.C.SECONDARY_SET.Tarot,
                    align = (G.STATE == G.STATES.TAROT_PACK or G.STATE == G.STATES.SPECTRAL_PACK) and 'tm' or 'cm',
                    offset = {x = 0, y = (G.STATE == G.STATES.TAROT_PACK or G.STATE == G.STATES.SPECTRAL_PACK) and -0.2 or 0},
                    silent = true
                    })
                    G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.06*G.SETTINGS.GAMESPEED, blockable = false, blocking = false, func = function()
                        play_sound('tarot2', 0.76, 0.4);return true end}))
                    play_sound('tarot2', 1, 0.4)
                    card:juice_up(0.3, 0.5)
            return true end }))
        end
    end
}


-- boosters
for i = 1, 9 do
    if i <= 4 then
        VSM.booster{key = 'nope_pack_' .. i,
            extra = 3,
            cost = 4,
            gamble = true,
            weight = 1,
            name = 'Nope! pack',
            desc = {
                "Choose {C:attention}#2#{} of up to",
                "{C:attention}#1#{} {C:vsm_gamble}Gamble Cards"
            },
            group = "Nope! pack"
        }
    elseif i <= 6 then
        VSM.booster{key = 'jumbo_nope_pack_' .. i - 4,
            extra = 5,
            cost = 6,
            gamble = true,
            weight = 0.5,
            name = 'Jumbo Nope! pack',
            desc = {
                "Choose {C:attention}#2#{} of up to",
                "{C:attention}#1#{} {C:vsm_gamble}Gamble Cards"
            },
            group = "Jumbo Nope! pack"
        }
    elseif i <= 8 then
        VSM.booster{key = 'mega_nope_pack_' .. i - 6,
            extra = 5,
            choose = 2,
            gamble = true,
            cost = 8,
            weight = 0.25,
            name = 'Mega Nope! pack',
            desc = {
                "Choose {C:attention}#2#{} of up to",
                "{C:attention}#1#{} {C:vsm_gamble}Gamble Cards"
            },
            group = "Mega Nope! pack"
        }
    else
        VSM.booster{key = 'super_nope_pack',
            extra = 8,
            choose = 3,
            gamble = true,
            cost = 12,
            weight = 0,
            name = 'Super Nope! pack',
            desc = {
                "Choose {C:attention}#2#{} of up to",
                "{C:attention}#1#{} {C:vsm_gamble}Gamble Cards"
            },
            group = "Super Nope! pack",
            no_collection = true
        }
    end
end