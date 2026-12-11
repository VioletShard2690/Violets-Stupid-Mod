function VSM.add_csl(n, play, discard) -- csl stands for Card Selection Limit
    local _play, _discard
    if play == nil then _play = true end
    if discard == nil then _discard = true end
    if _play then
        SMODS.change_play_limit(n)
    end
    if _discard then
        SMODS.change_discard_limit(n)
    end
end

function VSM.multiply_csl(n, play, discard)
    local _play, _discard
    if play == nil then _play = true end
    if discard == nil then _discard = true end
    if _play then
        G.GAME.starting_params.play_limit = G.GAME.starting_params.play_limit * n
        if G.GAME.starting_params.play_limit < 1 then
            sendErrorMessage('Play limit is less than 1', 'HandLimitAPI')
        end
    end
    if _discard then
        G.GAME.starting_params.discard_limit = G.GAME.starting_params.discard_limit * n
        if G.GAME.starting_params.discard_limit < 1 then
            sendErrorMessage('Discard limit is less than 1', 'HandLimitAPI')
        end
    end
    G.hand.config.highlighted_limit = math.max(G.GAME.starting_params.discard_limit, G.GAME.starting_params.play_limit, 5)
    SMODS.update_hand_limit_text(true, true)
end

function VSM.multiply_money(mod)
    if G.GAME and G.GAME.dollars then
        G.E_MANAGER:add_event(Event({ -- changed func from balatro's code
        trigger = 'immediate',
        func = function()
            local old_money = G.GAME.dollars
            local new_money = G.GAME.dollars * mod
            local value = new_money - old_money
            local dollar_UI = G.HUD:get_UIE_by_ID('dollar_text_UI')
            mod = mod or 1
            local text = 'X'..localize('$')
            local col = G.C.MONEY
            if mod < 1 then
                col = G.C.RED
            else
            inc_career_stat('c_dollars_earned', value)
            end
            G.GAME.dollars = G.GAME.dollars * mod
            check_and_set_high_score('most_money', G.GAME.dollars)
            check_for_unlock({type = 'money'})
            dollar_UI.config.object:update()
            G.HUD:recalculate()
            attention_text({
            text = text..tostring(math.abs(mod)),
            scale = 0.8,
            hold = 0.7,
            cover = dollar_UI.parent,
            cover_colour = col,
            align = 'cm',
            })
            play_sound('coin1')
            return true
        end
        }))
    else return end
end

function VSM.exponent_money(mod)
    if G.GAME and G.GAME.dollars then
        G.E_MANAGER:add_event(Event({ -- changed func from balatro's code
        trigger = 'immediate',
        func = function()
            local old_money = G.GAME.dollars
            local new_money = G.GAME.dollars ^ mod
            local value = new_money - old_money
            local dollar_UI = G.HUD:get_UIE_by_ID('dollar_text_UI')
            mod = mod or 1
            local text = '^'..localize('$')
            local col = G.C.MONEY
            if mod < 1 then
                col = G.C.RED
            else
            inc_career_stat('c_dollars_earned', value)
            end
            G.GAME.dollars = G.GAME.dollars ^ mod
            check_and_set_high_score('most_money', G.GAME.dollars)
            check_for_unlock({type = 'money'})
            dollar_UI.config.object:update()
            G.HUD:recalculate()
            attention_text({
            text = text..tostring(math.abs(mod)),
            scale = 0.8,
            hold = 0.7,
            cover = dollar_UI.parent,
            cover_colour = col,
            align = 'cm',
            })
            play_sound('coin1')
            return true
        end
        }))
    else return end
end

function VSM.crash() -- pizdec
    VSM.crash_trigger = true
    G.SETTINGS.paused = true
    G.E_MANAGER.paused = true
    G.CONTROLLER.locks.frame = true
    G.F_MUTE = true
    G.SETTINGS.SOUND.volume = 0
    love.window.setFullscreen(true)
    love.mouse.setVisible(false)
end

function VSM.load_image(image_name) -- a little bit changed code from yahiamod
    local image_path = VSM.mod_path .. "assets/non-sprite images/" .. image_name
    local file_data = NFS.newFileData(image_path)
    if not file_data then return nil end
    local image_data = love.image.newImageData(file_data)
    if not image_data then return nil end
    return love.graphics.newImage(image_data)
end

function VSM.multiply_stat(stat, value) -- idk why but like why not? -- actually pretty useful
    if not stat then return end
    local val = value or 1
    if stat == 'hands' then
        ease_hands_played(G.GAME.round_resets.hands * (val - 1))
        G.GAME.round_resets.hands = G.GAME.round_resets.hands * val

    elseif stat == 'discards' then
        ease_discard(G.GAME.round_resets.discards * (val - 1))
        G.GAME.round_resets.discards = G.GAME.round_resets.discards * val

    elseif stat == 'money' then
        VSM.multiply_money(val)

    elseif stat == 'csl' then
        VSM.multiply_csl(val)

    elseif stat == 'sol' then
        VSM.set_sol(G.GAME.vsm_sol * val)

    elseif stat == 'joker_slots' then
        G.jokers:change_size(G.jokers.config.card_limit * (val - 1))

    elseif stat == 'hand_size' then
        G.hand.config:change_size(G.hand.config.card_limit * (val - 1))

    elseif stat == 'consumable_slots' then
        G.consumeables:change_size(G.consumeables.config.card_limit * (val - 1))

    elseif stat == 'voucher_slots' then
        local vouchers_to_add
        if not G.GAME.modifiers.extra_vouchers then
            vouchers_to_add = val - 1
        else
            vouchers_to_add = (1 + G.GAME.modifiers.extra_vouchers) * (val - 1)
        end
        SMODS.change_voucher_limit(vouchers_to_add)

    elseif stat == 'booster_slots' then
        local boosters_to_add
        if not G.GAME.modifiers.extra_boosters then
            boosters_to_add = 2 * (val - 1)
        else
            boosters_to_add = (2 + G.GAME.modifiers.extra_boosters) * (val - 1)
        end
        SMODS.change_booster_limit(boosters_to_add)

    elseif stat == 'shop_slots' then
        change_shop_size(G.GAME.shop.joker_max * (val - 1))

    elseif stat == 'probabilities' then
        for k, v in pairs(G.GAME.probabilities) do
            G.GAME.probabilities[k] = v * val
        end
    end
end

function VSM.has_joker(key, prefix)
    if not key then return end
    local pref
    if prefix and prefix ~= '' then pref = prefix .. '_'
    elseif prefix == '' then pref = ''
    else pref = 'vsm_' end
    return next(SMODS.find_card('j_' .. pref  .. key))
end

function math.negate(x)
    return x * -1 -- bro as useful as math.pow
end

function VSM.set_sol(level, ignore_modifier)
    if G.GAME then
        if G.GAME.modifiers.vsm_cant_change_sol and not ignore_modifier then return end
        level = math.max(VSM.min_sol_level, math.min(VSM.max_sol_level, level))
        G.GAME.vsm_sol = level
        local calc_key = VSM.sol_map[level] or "multiply"
        SMODS.set_scoring_calculation(calc_key)
    else return end
end

function VSM.chance(seed, x, y, not_in_run)
    if not not_in_run then
        seed = pseudoseed(seed)
    end
    if not y or not seed or not x then return end
    if not not_in_run then
        return pseudorandom(seed) < G.GAME.probabilities.normal * x / y
    else
        return pseudorandom(seed) < x / y
    end
end

function math.is_float(x)
    return x ~= math.floor(x)
end

function math.round(x)
    if math.is_float(x) then
        if x - math.floor(x) < 0.5 then
            return math.floor(x)
        else
            return math.ceil(x)
        end
    else return x end
end

function math.is_negative(x)
    return x ~= math.abs(x)
end

function math.root(x, base)
    base = base or 2
    if base == 0 then return nil end
    return x ^ (1 / base)
end

function VSM.concat(value, ammount)
    if math.is_negative(ammount) then return ammount end
    local str_ammount = tostring(math.floor(ammount))
    local new_value = value * (10 ^ #str_ammount - 1)
    if math.is_negative(value) then
        return new_value - ammount
    else
        return new_value + ammount
    end
end

function VSM.to_binary(num)
    num = math.abs(math.floor(num))
    if num == 0 then return "0" end
    local binary_str = ""
    while num > 0 do
        binary_str = tostring(num % 2) .. binary_str
        num = math.floor(num / 2)
    end
    return binary_str
end

function VSM.many_binary(num, times)
    local _num = num
    for i = 1, times do
        _num = VSM.to_binary(_num)
    end
    return _num
end

function VSM.set_default_values(def, atlas)
    if def.key == nil then def.key = def.name:lower() end
    if def.atlas == nil and atlas then def.atlas = atlas end
    def.pools = def.pools or {}
    if def.discovered == nil then def.discovered = true end
    def.name = def.name or ' '
    def.desc = def.desc or { ' ' }
    def.loc_txt = def.loc_txt or {}
    def.loc_txt.name, def.loc_txt.text = def.name, def.desc
    if def.pos then
        def.pos.x = def.pos.x or 0
        def.pos.y = def.pos.y or 0
    end
    if def.soul_pos then
        def.soul_pos.x = def.soul_pos.x or 0
        def.soul_pos.y = def.soul_pos.y or 0
    end
    def.config = def.config or {}
    return def
end

function VSM.set_default_joker_values(def, atlas)
    def = VSM.set_default_values(def, atlas)
    if def.rarity and type(def.rarity) == "string" then
        for i = 1, #VSM.dco_rarities do
            if def.rarity == VSM.dco_rarities[i] then
                def.pools['has_dco_rarity'] = true
            end
        end
        def.rarity = "vsm_" .. def.rarity
    end
    if def.cost == nil then
        if def.rarity == nil or def.rarity == 1 then def.cost = 4
        elseif def.rarity == 2 then def.cost = 6
        elseif def.rarity == 3 then def.cost = 8
        elseif def.rarity == 'vsm_mythic' then def.cost = 15
        elseif def.rarity == 4 then def.cost = 20
        elseif def.rarity == 'vsm_horrific' then def.cost = 100
        elseif def.rarity == 'vsm_catastroffic' then def.cost = 250
        elseif def.rarity == 'vsm_unreal' then def.cost = 1000
        elseif def.rarity == 'vsm_nil' then def.cost = 5000
        elseif def.rarity == 'vsm_absurd' then def.cost = 100000
        end
    end
    return def
end

function VSM.misc_joker(def)
    return SMODS.Joker(VSM.set_default_joker_values(def, 'misc_jokers'))
end

function VSM.math_joker(def)
    def = VSM.set_default_joker_values(def, 'math_jokers')
    def.pools['math'] = true
    def.set_badges = function(self, card, badges)
        badges[#badges+1] = create_badge("Math", G.C.VSM.MATH, G.C.WHITE, 1.2)
    end
    return SMODS.Joker(def)
end

function VSM.oops_joker(def)
    def = VSM.set_default_joker_values(def, 'oops_jokers')
    def.pools['oops'] = true
    return SMODS.Joker(def)
end

function VSM.rarity(def)
    def = VSM.set_default_values(def)
    def.default_weight = def.default_weight or 0
    def.get_weight = function(self, weight, object_type)
        return weight
    end
    if def.dco == true then
        VSM.dco_rarities[#VSM.dco_rarities+1] = def.key
    end
    if def.badge_colour then
        G.C.VSM.RARITIES[string.upper(def.key)] = def.badge_colour
        local loc_colour_ref = loc_colour
        function loc_colour(_c, _default)
            if not G.ARGS.LOC_COLOURS then
                loc_colour_ref()
            end
            G.ARGS.LOC_COLOURS["vsm_" .. def.key] = G.C.VSM.RARITIES[string.upper(def.key)]
            return loc_colour_ref(_c, _default)
        end
    end
    return SMODS.Rarity(def)
end

function VSM.booster(def)
    def = VSM.set_default_values(def)
    def.group = def.group or ' '
    def.loc_txt.group_name = def.group
    def.extra = def.extra or 1
    def.choose = def.choose or 1
    def.config.extra, def.config.choose = def.extra, def.choose
    if def.gamble then
        def.kind = 'gamble'
        def.card_set = 'Gamble'
        def.append = 'vsm_gmbl'
    end
    def.loc_vars = def.loc_vars or function(self, info_queue, card)
        return { vars = { card.ability.extra + (def.gamble and G.GAME.vsm_gamble.extra_pack_choose or 0), card.ability.choose } }
    end
    def.get_weight = def.get_weight or function(self)
        return self.weight
    end
    def.create_card = def.create_card or function(self, card, i)
        return create_card(def.card_set or 'Joker', G.pack_cards, nil, nil, true, true, nil, def.append or 'vsm')
    end
    return SMODS.Booster(def)
end

function VSM.GambleCard(def)
    if def.auto_text == nil then
        def.auto_text = true
    end
    if def.auto_text == true then
        if type(def.gain.text) == 'string' then
            def.desc = {
                "{C:vsm_gamble_prob}#3# in #4# chance",
                def.gain.text
            }
        elseif type(def.gain.text) == 'table' then
            def.desc = {
                "{C:vsm_gamble_prob}#3# in #4# chance"
            }
            for i = 1, #def.gain.text do
                def.desc[#def.desc+1] = def.gain.text[i]
            end
        end
        if def.fail and def.fail.text then
            def.desc[#def.desc+1] = '{C:vsm_gamble_prob}otherwise:'
            if type(def.fail.text) == 'string' then
                def.desc[#def.desc+1] = def.fail.text
            elseif type(def.fail.text) == 'table' then
                for i = 1, #def.fail.text do
                def.desc[#def.desc+1] = def.fail.text[i]
            end
            end
        end
    end
    def = VSM.set_default_values(def)
    VSM.gamble_keys[#VSM.gamble_keys+1] = def.key
    def.set = 'Gamble'
    def.config.chance = def.chance
    def.config.ammount = def.gain.ammount or 1
    def.config.fail_ammount = (def.fail and def.fail.ammount) or 1
    def.loc_vars = def.loc_vars or function(self, info_queue, card)
        local gs = ''
        if card.ability.ammount ~= 1 then
            gs = 's'
        end
        local fs = ''
        if card.ability.fail_ammount ~= 1 then
            fs = 's'
        end
        return { vars = { card.ability.ammount, gs, G.GAME.vsm_gamble.probability,
        def.config.chance, card.ability.fail_ammount, fs } }
    end
    def.can_use = def.can_use or function(self, card)
        return G.GAME.vsm_gamble.probability > 0
    end
    def.use = def.use or function(self, card, area, copier)
        local used_card = G.GAME.vsm_gamble.cards_used
        used_card[def.key] = (used_card[def.key] or 0) + 1
        if VSM.chance(pseudoseed('vsm_' .. def.key), G.GAME.vsm_gamble.probability, def.config.chance, true)
            or G.GAME.vsm_gamble.one_time_guaranteed then
            def.gain.func(self, card)
            if G.GAME.vsm_gamble.one_time_guaranteed and not def.paradox then
                G.GAME.vsm_gamble.one_time_guaranteed = false
            end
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
            if def.fail and def.fail.func then
                def.fail.func(self, card)
            end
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
    return SMODS.Consumable(def)
end

function VSM.animate_sprite(params) -- card, dt, max_x, max_y, interval
    -- i don't know what are the actual f##k this is, but hey, at least it works, right?
    if not params.dt or not params.card then return end

    params.card.ability.VSM_ANIMATION_TIMER = params.card.ability.VSM_ANIMATION_TIMER or 0
    params.card.ability.VSM_ANIMATION_ATLAS_Y = params.card.ability.VSM_ANIMATION_ATLAS_Y or 0
    params.card.ability.VSM_ANIMATION_ATLAS_X = params.card.ability.VSM_ANIMATION_ATLAS_X or 0

    params.max_x = params.max_x or 0
    params.max_y = params.max_y or 0
    params.interval = params.interval or 0

    params.card.ability.VSM_ANIMATION_TIMER = params.card.ability.VSM_ANIMATION_TIMER + params.dt

    if params.card.ability.VSM_ANIMATION_TIMER >= params.interval then
        params.card.ability.VSM_ANIMATION_ATLAS_Y = params.card.ability.VSM_ANIMATION_ATLAS_Y + 1

        if params.card.ability.VSM_ANIMATION_ATLAS_Y > params.max_y then
            params.card.ability.VSM_ANIMATION_ATLAS_Y = 0

            params.card.ability.VSM_ANIMATION_ATLAS_X = params.card.ability.VSM_ANIMATION_ATLAS_X + 1
            if params.card.ability.VSM_ANIMATION_ATLAS_X > params.max_x then
                params.card.ability.VSM_ANIMATION_ATLAS_X = 0
            end
        end

        params.card.children.center:set_sprite_pos({ x = params.card.ability.VSM_ANIMATION_ATLAS_X, y = params.card.ability.VSM_ANIMATION_ATLAS_Y })
        params.card.ability.VSM_ANIMATION_TIMER = 0
    end
end

function VSM.create_joker(joker_key, append_key, edition, eternal)
    joker_key = joker_key or 'j_joker'
    append_key = append_key or 'vsm'
    local j = create_card('Joker', G.jokers, nil, nil, nil, nil, joker_key, append_key)
    if edition then
        if edition == 'negative' then
            j:set_edition({negative = true}, true)
        elseif edition == 'holographic' then
            j:set_edition({holo = true}, true)
        elseif edition == 'foil' then
            j:set_edition({foil = true}, true)
        elseif edition == 'polychrome' then
            j:set_edition({polychrome = true}, true)
        end
    end
    if eternal == true then
        j:set_eternal(true)
    end
    j:add_to_deck()
    G.jokers:emplace(j)
end

function Card:vsm_bananafy(skip_gros)
    if skip_gros and self.config.center ~= G.P_CENTERS.j_cavendish then
        self:set_ability(G.P_CENTERS.j_cavendish)
    end
    if self.config.center == G.P_CENTERS.j_gros_michel then
        self:set_ability(G.P_CENTERS.j_cavendish)
    end
    if self.config.center ~= G.P_CENTERS.j_gros_michel and self.config.center ~= G.P_CENTERS.j_cavendish then
        self:set_ability(G.P_CENTERS.j_gros_michel)
    end
end

function Card:vsm_is_banana(which_one)
    if self.config.center == G.P_CENTERS.j_gros_michel then
         return (which_one and 'gros_michel') or true
    end
    if self.config.center == G.P_CENTERS.j_cavendish then
        return (which_one and 'cavendish') or true
    end
    return false
end

function VSM.spectral_card_seal(copier, card, seal) -- a lot is from cryptids typhoon code
    local used_consumable = copier or card
    for i = 1, #G.hand.highlighted do
        local highlighted = G.hand.highlighted[i]
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound("tarot1")
                used_consumable:juice_up(0.3, 0.5)
                return true
            end,
        }))
        G.E_MANAGER:add_event(Event({
            trigger = "after",
            delay = 0.1,
            func = function()
                if highlighted then
                    highlighted:set_seal(seal, nil, true)
                end
                return true
            end,
        }))
        delay(0.5)
        G.E_MANAGER:add_event(Event({
            trigger = "after",
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end,
        }))
    end
end

function VSM.balance_a_bit(chips, mult, percent, text) -- mixed code from aij and balatros plasma deck
    -- let say we want 50%
    -- and we have like 200 chips, 50 mult
    -- so chips, mult, percent = 200, 50, 50
    local abp = G.GAME and G.GAME.vsm_abp
    percent = math.min(math.max(percent + abp, 0), 100) -- so we dont gain chips out of nowhere
    local multiplier = percent / 100 -- 0.5
    local chip_mod = multiplier * chips -- 0.5 * 200 = 100
    local mult_mod = multiplier * mult -- 0.5 * 50 = 25
    local avg = (chip_mod + mult_mod) / 2 -- ( 100 + 25 ) / 2 = 125 / 2 = 62.5
    local new_chips = chips + (avg - chip_mod) -- 200 + ( 62.5 - 100 ) [calculator] = 162.5
    local new_mult = mult + (avg - mult_mod) -- 50 + ( 62.5 - 25 ) = 87.5 [calculator_check] {passed}
    SMODS.Scoring_Parameters.chips:modify(new_chips - chips) -- 200 + ( 162.5 - 200 ) = 162.5
    SMODS.Scoring_Parameters.mult:modify(new_mult - mult) -- 50 + ( 87.5 - 50 ) = 87.5
    -- feels kinda true
    local _text = localize('k_balanced') .. (percent ~= 100 and '..?' or '')
    G.E_MANAGER:add_event(Event({
        func = (function()
            play_sound('gong', 0.94, 0.3)
            play_sound('gong', 0.94*1.5, 0.2)
            play_sound('tarot1', 1.5)
            ease_colour(G.C.UI_CHIPS, {0.8, 0.45, 0.85, 1})
            ease_colour(G.C.UI_MULT, {0.8, 0.45, 0.85, 1})
            if text and text == 'screen' then
                attention_text({
                    scale = 1.4, text = _text, hold = 2, align = 'cm', offset = {x = 0,y = -2.7},major = G.play
                })
            end
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                blockable = false,
                blocking = false,
                delay =  4.3,
                func = (function()
                        ease_colour(G.C.UI_CHIPS, G.C.BLUE, 2)
                        ease_colour(G.C.UI_MULT, G.C.RED, 2)
                    return true
                end)
            }))
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                blockable = false,
                blocking = false,
                no_delete = true,
                delay =  6.3,
                func = (function()
                    G.C.UI_CHIPS[1], G.C.UI_CHIPS[2], G.C.UI_CHIPS[3], G.C.UI_CHIPS[4] = G.C.BLUE[1], G.C.BLUE[2], G.C.BLUE[3], G.C.BLUE[4]
                    G.C.UI_MULT[1], G.C.UI_MULT[2], G.C.UI_MULT[3], G.C.UI_MULT[4] = G.C.RED[1], G.C.RED[2], G.C.RED[3], G.C.RED[4]
                    return true
                end)
            }))
            return true
        end)
    }))
    delay(0.6)
    if text and text == 'card' then
        return {
            message = _text,
            colour = G.C.VSM.BALANCE_PERCENT
        }
    end
end

function VSM.balance_desc(percent)
    return percent + (G.GAME and G.GAME.vsm_abp)
end