SMODS.Tag{key = 'gamble_related_tag_1', -- didn't came up with the names yet
    loc_txt = {
        name = 'gamble_related_tag_1',
        text = {
            'creates {C:attention}most used',
            '{C:vsm_gamble}Gamble Card'
        }
    },
    discovered = true,
    min_ante = 2,
    apply = function(self, tag, context) -- from cryptids banana tag
		if context.type == "immediate" then
			if G.consumeables and #G.consumeables.cards < G.consumeables.config.card_limit then
				local lock = tag.ID
				G.CONTROLLER.locks[lock] = true
				tag:yep("+", G.C.PURPLE, function()
					if G.consumeables and #G.consumeables.cards < G.consumeables.config.card_limit then
                        local most_used_key, most_used_score = nil, 0
                        for k, v in pairs(G.GAME.vsm_gamble.cards_used) do
                            if v > most_used_score then
                                most_used_score, most_used_key = v, k
                            end
                        end
                        local card = create_card("Gamble", G.consumeables, nil, nil, nil, nil,
                                                    most_used_key and (most_used_key) or nil)
                        card:add_to_deck()
                        G.consumeables:emplace(card)
					end
					G.CONTROLLER.locks[lock] = nil
					return true
				end)
			else
				tag:nope()
			end
			tag.triggered = true
			return true
		end
	end
}
SMODS.Tag{key = 'gamble_related_tag_2',
    loc_txt = {
        name = 'gamble_related_tag_2',
        text = {
            '{C:vsm_gamble_prob}#1# in 2 chance',
            'to make next',
            '{C:vsm_gamble}gamble card',
            'guaranteed'
        }
    },
    discovered = true,
    loc_vars = function(self, info_queue, card)
        return { vars = { G.GAME.vsm_gamble.probability } }
    end,
    apply = function(self, tag, context)
		if context.type == "immediate" then
			if G.GAME.vsm_gamble and not G.GAME.vsm_gamble.one_time_guaranteed
            and VSM.chance(pseudoseed('vsm_guaranteed_gamble_tag'), G.GAME.vsm_gamble.probability, 2, true) then
				local lock = tag.ID
				G.CONTROLLER.locks[lock] = true
				tag:yep("Yep!", G.C.GREEN, function()
					if G.GAME.vsm_gamble and not G.GAME.vsm_gamble.one_time_guaranteed then
                        G.GAME.vsm_gamble.one_time_guaranteed = true
					end
					G.CONTROLLER.locks[lock] = nil
					return true
				end)
			else
				tag:nope()
			end
			tag.triggered = true
			return true
		end
	end
}
SMODS.Tag{key = 'gamble_related_tag_3',
    loc_txt = {
        name = 'gamble_related_tag_3',
        text = {
            "Gives a free",
            "{C:vsm_gamble}Mega Nope! Pack",
        }
    },
    discovered = true,
    min_ante = 2,
    loc_vars = function(self, info_queue)
		info_queue[#info_queue + 1] = { set = "Other", key = "p_vsm_mega_nope_pack_1", specific_vars = { 5, 2 } }
	end,
	apply = function(self, tag, context)
		if context.type == "new_blind_choice" then
			local lock = tag.ID
			G.CONTROLLER.locks[lock] = true
			tag:yep("+", G.C.SECONDARY_SET.Spectral, function()
				local key = "p_vsm_mega_nope_pack_1"
				local card = Card(
					G.play.T.x + G.play.T.w / 2 - G.CARD_W * 1.27 / 2,
					G.play.T.y + G.play.T.h / 2 - G.CARD_H * 1.27 / 2,
					G.CARD_W * 1.27,
					G.CARD_H * 1.27,
					G.P_CARDS.empty,
					G.P_CENTERS[key],
					{ bypass_discovery_center = true, bypass_discovery_ui = true }
				)
				card.cost = 0
				card.from_tag = true
				G.FUNCS.use_card({ config = { ref_table = card } })
				card:start_materialize()
				G.CONTROLLER.locks[lock] = nil
				return true
			end)
			tag.triggered = true
			return true
		end
	end
}
SMODS.Tag{key = 'gamble_related_tag_4',
    loc_txt = {
        name = 'gamble_related_tag_4',
        text = {
            '{C:vsm_gamble_prob}#1# in 3 chance',
            "to give a free",
            "{C:vsm_gamble}Super Nope! Pack",
        }
    },
    discovered = true,
    min_ante = 3,
    loc_vars = function(self, info_queue)
		info_queue[#info_queue + 1] = { set = "Other", key = "p_vsm_super_nope_pack", specific_vars = { 8, 3 } }
        return { vars = { G.GAME.vsm_gamble.probability } }
	end,
	apply = function(self, tag, context)
		if context.type == "new_blind_choice" then
            if VSM.chance(pseudoseed('vsm_super_gamble_tag'), G.GAME.vsm_gamble.probability, 3, true) then
                local lock = tag.ID
                G.CONTROLLER.locks[lock] = true
                tag:yep("+", G.C.VSM.GAMBLE, function()
                    local key = "p_vsm_super_nope_pack"
                    local card = Card(
                        G.play.T.x + G.play.T.w / 2 - G.CARD_W * 1.27 / 2,
                        G.play.T.y + G.play.T.h / 2 - G.CARD_H * 1.27 / 2,
                        G.CARD_W * 1.27,
                        G.CARD_H * 1.27,
                        G.P_CARDS.empty,
                        G.P_CENTERS[key],
                        { bypass_discovery_center = true, bypass_discovery_ui = true }
                    )
                    card.cost = 0
                    card.from_tag = true
                    G.FUNCS.use_card({ config = { ref_table = card } })
                    card:start_materialize()
                    G.CONTROLLER.locks[lock] = nil
                    return true
                end)
            else
                tag:nope()
            end
            tag.triggered = true
            return true
        end
	end
}