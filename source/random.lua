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
    default = "j_vsm_math_placeholder",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
    rarities = {
        { key = "Common" },
        { key = "Uncommon" },
        { key = "Rare" },
        { key = "vsm_mythic" }
    }
}
SMODS.ObjectType{key = "oops",
    default = "j_vsm_all_placeholders",
    cards = {},
    inject = function(self)
        SMODS.ObjectType.inject(self)
    end,
    rarities = {
        { key = "Common" },
        { key = "Uncommon" },
        { key = "Rare" },
        { key = "vsm_mythic" }
    }
}
SMODS.current_mod.calculate = function(self, context)
    if context.individual and context.cardarea == G.play then
        if context.other_card:vsm_is_banana(true) == 'gros_michel' then
            return { mult = G.P_CENTERS.j_gros_michel.config.extra.mult }
        end
        if context.other_card:vsm_is_banana(true) == 'cavendish' then
            return { xmult = G.P_CENTERS.j_cavendish.config.extra.Xmult }
        end
    end
    if context.open_booster and context.card.vsm_gamble then
        context.card.ability.extra = context.card.ability.extra + G.GAME.vsm_gamble.extra_pack_choose
    end
    if G.GAME.vsm_force_plasma_balancing then
        if context.final_scoring_step then
            VSM.balance_a_bit(hand_chips, mult, 100, 'screen')
        end
    end
end
for _, ed in ipairs(VSM.RGB_EDITIONS) do
    SMODS.ScreenShader{key = 'vsm_' .. ed,
        shader = ed,
        prefix_config = { shader = false },
        should_apply = function(self)
            return G.GAME.vsm_rgb_edition and G.GAME.vsm_rgb_edition == ed
        end,
        send_vars = function(self)
            local w, h = G.CANVAS:getPixelWidth(), G.CANVAS:getPixelHeight()
            return {
                [ed] = { G.TIMERS.REAL / 28, G.TIMERS.REAL },
                time = G.TIMERS.REAL,
                texture_details = { 0, 0, w, h },
                image_details = { w, h },
            }
        end
    }
end
SMODS.CommandList{key = 'cmd_joker_commands',
    list = 'cl_vsm_cmd_commands',
    os_control = true,
    active = function()
        return VSM.has_joker('cmd') and VSM.cmd_trigger
    end
}
SMODS.Sticker{key = 'windows',
    loc_txt = {
        name = 'Windows',
        label = 'Windows',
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
SMODS.Consumable{key = 'distortion',
    loc_txt = {
        name = 'Distortion',
        text = {
            "Turn up to {C:attention}1{} card",
            "into {C:attention}Random Joker{}"
        }
    },
    set = 'Tarot',
    discovered = true,
    config = {
        max_highlighted = 1
    },
    use = function(self, card) -- i hate it
        local _card = G.hand.highlighted[1]
        G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.4, func = function()
            play_sound('tarot1')
            card:juice_up(0.3, 0.5)
            return true end
        }))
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
SMODS.Consumable{key = 'palm_tree',
    loc_txt = {
        name = 'Palm Tree',
        text = {
            "Select up to {C:attention}3{} cards",
            "to {C:attention}Bananafy{} them"
        }
    },
    set = 'Tarot',
    discovered = true,
    config = {
        max_highlighted = 3
    },
    use = function(self, card) -- i hate it even more
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        for i = 1, #G.hand.highlighted do
            local _card = G.hand.highlighted[i]
            local percent = 1.15 - (i-0.999)/(i-0.998)*0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    _card:flip()
                    play_sound('card1', percent)
                    _card:juice_up(0.3, 0.3)
                    return true
                end
            }))
            _card:vsm_bananafy()
            _card:flip()
        end
    end
}