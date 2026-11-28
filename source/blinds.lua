SMODS.Blind{key='y=x^2',
    loc_txt = {
        name = 'The y = x^2',
        text = {
            '^0.85 chips',
            '^0.85 mult'
        }
    },
    boss = {min = 1},
    boss_colour = HEX('000000'),
    discovered = true,
    calculate = function(self, card, context)
        if context.final_scoring_step then
            return {
                Echip_mod = 0.85,
                Emult_mod = 0.85
            }
        end
    end
}
SMODS.Blind{key='exam',
    loc_txt = {
        name = 'The Exam',
        text = {
            'all math jokers',
            'are debuffed'
        }
    },
    boss = {min = 1},
    boss_colour = HEX('000000'),
    discovered = true,
    recalc_debuff = function(self, card, from_blind)
		if (card.area == G.jokers) and not G.GAME.blind.disabled and card.config.center
            and card.config.center.pools  and card.config.center.pools.math == true then
			return true
		end
		return false
	end
}
SMODS.Blind{key = 'greg_gater',
    loc_txt = {
        name = 'The Greg Hater',
        text = {
            "you can't play",
            "Greg cards"
        }
    },
    boss = {min = 1},
    boss_colour = HEX('969696'),
    discovered = true,
    debuff_hand = function(self, cards, hand, handname, check)
        for _, card in ipairs(cards) do
            if card.config.center and card.config.center.key == 'm_vsm_greg' then
                return true
            end
        end
        return false
    end,
    get_loc_debuff_text = function(self)
        return "you can't play Greg cards"
    end
}
SMODS.Blind{key = 'violetshard', -- hey, it's me!
    loc_txt = {
        name = 'The VioletShard',
        text = {
            "-1 sol"
        }
    },
    boss = {min = 1, showdown = true},
    boss_colour = HEX('000000'),
    discovered = true,
    set_blind = function(self)
        VSM.set_sol(G.GAME.vsm_sol - 1)
    end,
    disable = function(self)
        VSM.set_sol(G.GAME.vsm_sol + 1)
    end,
    defeat = function(self)
        VSM.set_sol(G.GAME.vsm_sol + 1)
    end
}
