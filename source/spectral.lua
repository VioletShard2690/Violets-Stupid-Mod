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
SMODS.Consumable{key = 'discriminant',
    loc_txt = {
        name = 'Discriminant',
        text = {
            "Add a {C:attention}Parabola Seal{}",
            "to {C:attention}#1#{} selected",
            "card#2# in your hand",
        },
    },
    set = 'Spectral',
    config = {
		max_highlighted = 1,
	},
    discovered = true,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { set = "Other", key = "vsm_parabola_seal" }
        local s
        if card.ability.max_highlighted ~= 1 then
            s = "s"
        else
            s = ""
        end
        return { vars = { card.ability.max_highlighted, s } }
    end,
    use = function(self, card, area, copier)
		VSM.spectral_card_seal(copier, card, "vsm_parabola")
    end
}
SMODS.Consumable{key = 'illusion',
    loc_txt = {
        name = 'Illusion',
        text = {
            "Adds either a {C:red}Mult Seal{}",
            "or a {C:blue}Chip Seal{}",
            "to {C:attention}#1#{} selected",
            "card#2# in your hand",
        },
    },
    set = 'Spectral',
    config = {
		max_highlighted = 1,
	},
    discovered = true,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { set = "Other", key = "vsm_mult_seal" }
        info_queue[#info_queue + 1] = { set = "Other", key = "vsm_chip_seal" }
        local s
        if card.ability.max_highlighted ~= 1 then
            s = "s"
        else
            s = ""
        end
        return { vars = { card.ability.max_highlighted, s } }
    end,
    use = function(self, card, area, copier)
        if VSM.chance('vsm_illusion', 1, 2) then
            VSM.spectral_card_seal(copier, card, 'vsm_mult')
        else
            VSM.spectral_card_seal(copier, card, 'vsm_chip')
        end
	end
}
SMODS.Consumable{key = 'mirror',
    loc_txt = {
        name = 'Mirror',
        text = {
            "Add a {C:attention}Double Seal{}",
            "to {C:attention}#1#{} selected",
            "card#2# in your hand",
        },
    },
    set = 'Spectral',
    config = {
		max_highlighted = 1,
	},
    discovered = true,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { set = "Other", key = "vsm_double_seal" }
        local s
        if card.ability.max_highlighted ~= 1 then
            s = "s"
        else
            s = ""
        end
        return { vars = { card.ability.max_highlighted, s } }
    end,
    use = function(self, card, area, copier)
		VSM.spectral_card_seal(copier, card, "vsm_double")
    end
}
SMODS.Consumable{key = 'ctrl_c',
    loc_txt = {
        name = 'Ctrl+C',
        text = {
            "Add a {C:attention}Ctrl+V Seal{}",
            "to {C:attention}#1#{} selected",
            "card#2# in your hand",
        },
    },
    set = 'Spectral',
    config = {
		max_highlighted = 1,
	},
    discovered = true,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { set = "Other", key = "vsm_ctrl_v_seal" }
        local s
        if card.ability.max_highlighted ~= 1 then
            s = "s"
        else
            s = ""
        end
        return { vars = { card.ability.max_highlighted, s } }
    end,
    use = function(self, card, area, copier)
		VSM.spectral_card_seal(copier, card, "vsm_ctrl_v")
    end
}
SMODS.Consumable{key = 'luck',
    loc_txt = {
        name = 'Luck',
        text = {
            "Add a {C:vsm_black}Unknown Seal{}",
            "to {C:attention}#1#{} selected",
            "card#2# in your hand",
        },
    },
    set = 'Spectral',
    config = {
		max_highlighted = 1,
	},
    discovered = true,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { set = "Other", key = "vsm_unknown_seal" }
        local s
        if card.ability.max_highlighted ~= 1 then
            s = "s"
        else
            s = ""
        end
        return { vars = { card.ability.max_highlighted, s } }
    end,
    use = function(self, card, area, copier)
		VSM.spectral_card_seal(copier, card, "vsm_unknown")
    end
}
SMODS.Consumable{key = 'scales',
    loc_txt = {
        name = 'Scales',
        text = {
            "Add a {C:vsm_balance_percent}Gradient Seal{}",
            "to {C:attention}#1#{} selected",
            "card#2# in your hand",
        },
    },
    set = 'Spectral',
    config = {
		max_highlighted = 1,
	},
    discovered = true,
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { set = "Other", key = "vsm_gradient_seal", specific_vars = { VSM.balance_desc(60) } }
        local s
        if card.ability.max_highlighted ~= 1 then
            s = "s"
        else
            s = ""
        end
        return { vars = { card.ability.max_highlighted, s } }
    end,
    use = function(self, card, area, copier)
		VSM.spectral_card_seal(copier, card, "vsm_gradient")
    end
}