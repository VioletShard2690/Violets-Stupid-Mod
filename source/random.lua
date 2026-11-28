SMODS.Font{key = "wingdings",
    path = "wingdings.ttf",
    render_scale = 200,
    TEXT_HEIGHT_SCALE = 0.83,
    TEXT_OFFSET = {x=0,y=0},
    FONTSCALE = 0.1,
    squish = 1,
    DESCSCALE = 1
}
SMODS.Sound{key = "putin_music",
    path = "anthem of Russia.ogg",
    pitch = 1,
    volume = 0.6,
    select_music_track = function()
        if VSM.has_joker('putin') then
		    return true
        end
	end
}
SMODS.Enhancement{key = 'greg', -- greg key
    loc_txt = {
        name = 'Greg', -- greg name
        text = {
            "#1#", -- greg description
        }
    },
    config = { greg = true }, -- greg config
    discovered = true, -- greg discovery
    atlas = 'other', -- greg atlas
    greg = true or self.config.greg, -- greg greg
    loc_vars = function(self) -- greg function 
        local greg = 'Greg' -- greg local
        return { vars = { greg } } -- greg vars
    end,
    -- greg -- greg comment
    evaluate = function(self, card, context) -- greg function 2
        if context or self.greg then -- greg condition
            local greg = self.greg -- greg local 2
            if greg then -- greg before greg
                return greg -- the greg
            end
        end
    end -- greg ends =(
}
SMODS.Consumable{key = 'greg_tarot', -- more greg!
    loc_txt = {
        name = 'Greg tarot',
        text = {
            "Turn up to {C:attention}#1#{} cards",
            "into {C:attention}Gregs{}"
        }
    },
    set = 'Tarot',
    config = { mod_conv = "m_vsm_greg", max_highlighted = 3 },
    discovered = true,
    atlas = 'other',
    pos = { x = 1, y = 0 },
    loc_vars = function(self, info_queue, card)
        if G.P_CENTERS.m_vsm_greg then
            info_queue[#info_queue + 1] = G.P_CENTERS.m_vsm_greg
        end
        return { vars = { card and card.ability.max_highlighted or self.config.max_highlighted } }
    end
}
SMODS.Sound{key = "or_is_it_intro", path = "or_is_it_intro.mp3"}
SMODS.Sound{key = "or_is_it_words", path = "or_is_it_words.mp3"}
SMODS.ObjectType{key = "math",
    default = "j_vsm_0.30000000000000004",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
    rarities = {
        { key = "Common" },
        { key = "Uncommon" },
        { key = "Rare" },
    }
}
SMODS.ObjectType{key = "Oops!",
    default = "j_vsm_D6",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
    rarities = {
        { key = "Common" },
        { key = "Uncommon" },
        { key = "Rare" },
    }
}
SMODS.Consumable{key = 'roffle',
    loc_txt = {
        name = 'Roffle',
        text = {
            "{C:green}>be me",
            "{C:green}>playing balatro",
            "{C:green}>playing VSM",
            "{C:green}>shop",
            "{C:green}>spectral pack",
            "{C:green}>looks inside", -- bro said the line
            "{C:green}>roffle",
            "{C:green}>pressing use button",
            "{C:green}>free photochad"
        }
    },
    set = 'Spectral',
    discovered = true,
    can_use = function(self)
        return true
    end,
    use = function(self)
        VSM.create_joker('j_photograph', self.key)
        VSM.create_joker('j_hanging_chad', self.key)
    end
}
SMODS.CommandList{key = 'cmd_joker_commands',
    list = 'cl_vsm_cmd_commands',
    os_control = true,
    active = function()
        return VSM.has_joker('cmd') and VSM.cmd_trigger
    end
}
SMODS.Consumable{key = 'distortion',
    loc_txt = {
        name = 'Distortion',
        text = {
            "Turn up to {C:attention}1{} card",
            "into {C:attention}Random Joker{}"
        }
    },
    set = 'Spectral',
    discovered = true,
    can_use = function(self, card)
        return G.hand and (#G.hand.highlighted == 1) and G.hand.highlighted[1]
    end,
    use = function(self, card) -- i hate it
        local _card = G.hand.highlighted[1]
        G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
            play_sound('tarot1')
            card:juice_up(0.3, 0.5)
            return true end }))
        local percent = 1.15 - (1-0.999)/(1-0.998)*0.3
        G.E_MANAGER:add_event(Event({trigger = 'after',
            delay = 0.15,
            func = function()
                _card:flip()
                play_sound('card1', percent)
                _card:juice_up(0.3, 0.3)
                return true end
            }))
        local j = pseudorandom_element(G.P_CENTER_POOLS.Joker, pseudoseed('vsm_distortion'))
        _card:set_ability(j)
        _card:flip()
    end
}
SMODS.Seal{key = 'parabola', -- obtainable from discriminant
    pos = { x = 2, y = 0 },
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
    text_colour = HEX('000000'),
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            return {
                Emult_mod = 1.05,
                Echip_mod = 1.05
            }
        end
    end
}
SMODS.Sticker{key = 'windows',
    loc_txt = {
        name = 'Windows Sticker',
        label = 'Windows Sticker',
        text = {
            "{C:green}#1# in 25{} chance to {C:red}crash",
            "the game at {C:attention}end of round"
        }
    },
    discovered = true,
    badge_colour = HEX("0827F5"),
    loc_vars = function(self, info_queue, card)
        return { vars = { G.GAME.probabilities.normal } }
    end,
    calculate = function(self, card, context)
        if context.end_of_round then
            if VSM.chance('windows_sticker', 1, 25) then
                VSM.crash()
            end
        end
    end
}
