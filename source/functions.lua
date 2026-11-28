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

function VSM.crash()
    VSM.crash_trigger = true
    G.SETTINGS.paused = true
    G.E_MANAGER.paused = true
    G.CONTROLLER.locks.frame = true
    G.F_MUTE = true
    G.SETTINGS.SOUND.volume = 0
    love.window.setFullscreen(true)
    love.mouse.setVisible(false)
end

function VSM.load_image(image_name)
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
        G.jokers.config.card_limit = G.jokers.config.card_limit * val

    elseif stat == 'hand_size' then
        G.hand.config.card_limit = G.hand.config.card_limit * val

    elseif stat == 'consumable_slots' then
        G.consumeables.config.card_limit = G.consumeables.config.card_limit * val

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
        G.GAME.probabilities.normal = G.GAME.probabilities.normal * val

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

function VSM.set_default_joker_values(def, atlas)
    if def.atlas == nil then def.atlas = atlas end
    def.pools = def.pools or {}
    if def.rarity and type(def.rarity) == "string" then
        for i = 1, #VSM.dco_rarities do
            if def.rarity == VSM.dco_rarities[i] then
                def.pools['has_dco_rarity'] = true
            end
        end
        def.rarity = "vsm_" .. def.rarity
    end
    if def.discovered == nil then def.discovered = true end
    if def.cost == nil then
        if def.rarity == nil or def.rarity == 1 then def.cost = 4
        elseif def.rarity == 2 then def.cost = 6
        elseif def.rarity == 3 then def.cost = 8
        elseif def.rarity == 4 then def.cost = 20
        elseif def.rarity == 'vsm_horrific' then def.cost = 100
        elseif def.rarity == 'vsm_catastroffic' then def.cost = 250
        elseif def.rarity == 'vsm_unreal' then def.cost = 1000
        elseif def.rarity == 'vsm_nil' then def.cost = 5000
        elseif def.rarity == 'vsm_absurd' then def.cost = 100000
        end
    end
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
    def.pools['Oops!'] = true
    return SMODS.Joker(def)
end

function VSM.rarity(def)
    def.loc_txt = def.loc_txt or {}
    if def.name then
        def.loc_txt.name = def.name
        def.key = string.lower(def.name)
    end
    def.default_weight = def.default_weight or 0
    def.get_weight = function(self, weight, object_type)
        return weight
    end
    if def.dco == true then
        VSM.dco_rarities[#VSM.dco_rarities+1] = def.key
    end
    return SMODS.Rarity(def)
end

function VSM.booster(def)
    if def.pos then
        def.pos.x = def.pos.x or 0
        def.pos.y = def.pos.y or 0
    end
    def.name = def.name or ' '
    def.desc = def.desc or { ' ' }
    def.group = def.group or ' '
    def.loc_txt = def.loc_txt or {}
    def.loc_txt.name, def.loc_txt.text, def.loc_txt.group_name = def.name, def.desc, def.group
    def.extra = def.extra or 1
    def.choose = def.choose or 1
    def.config = def.config or {}
    def.config.extra, def.config.choose = def.extra, def.choose
    if def.discovered == nil then def.discovered = true end

    def.loc_vars = def.loc_vars or function(self, info_queue, card)
        return { vars = { card.ability.extra, card.ability.choose } }
    end
    def.get_weight = def.get_weight or function(self)
        return self.weight
    end
    def.create_card = def.create_card or function(self, card, i)
        return create_card(def.card_set or 'Joker', G.pack_cards, nil, nil, true, true, nil, def.append or 'vsm')
    end
    return SMODS.Booster(def)
end

function VSM.animate_sprite(params) -- card, dt, max_x, max_y, interval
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
