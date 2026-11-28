VSM.oops_joker{key = 'all_9s',
    name = 'Oops! All 9s',
    desc = {
        "square numerator of",
        "all {C:attention}listed{} {C:green,E:1,S:1.1}probabilities{}",
        "{C:inactive}(ex:{} {C:green,E:1,S:1.1}4 in 10{} {C:inactive}->{} {C:green,E:1,S:1.1}16 in 10{}{C:inactive}){}"
    },
    rarity = 2,
    blueprint_compat = false,
    pos = { x = 6 },
    add_to_deck = function(self, card, from_debuff)
        G.GAME.probabilities.normal = G.GAME.probabilities.normal ^ 2
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.probabilities.normal = G.GAME.probabilities.normal ^ 0.5
    end
}
VSM.oops_joker{key = 'D6',
    name = 'Regular D6',
    desc = {
        "{C:green}#1# in #2#{} chance to",
        "Double all {C:attention}listed{}",
        "{C:green,E:1,S:1.1}probabilities{}",
        "when sold",
        "{C:inactive}(ex:{} {C:green,E:1,S:1.1}1 in 3{} {C:inactive}->{} {C:green,E:1,S:1.1}2 in 3{}{C:inactive}){}"
    },
    rarity = 2,
    config = { odds = 6 },
    pos = { x = 3, y = 1 },
    loc_vars = function(self, info_queue, card)
        return { vars = { (G.GAME.probabilities.normal or 1), card.ability.odds } }
    end,
    calculate = function(self, card, context)
        if context.selling_self then
            G.E_MANAGER:add_event(Event({
                func = function()
                    if pseudorandom('D6_roll') < G.GAME.probabilities.normal / card.ability.odds then
                            play_sound('coin6')
                            G.GAME.probabilities.normal = G.GAME.probabilities.normal * 2
                            return true
                    else
                        play_sound('glass6')
                        return true
                    end
                    return true
                end
            }))
        end
    end
}
VSM.oops_joker{key = 'all_4s',
    name = 'Oops! All 4s',
    desc = {
        "Increases all {C:attention}listed{}",
        "{C:green,E:1,S:1.1}probabilities{} by {C:attention}#1#{}",
        "{C:inactive}(ex:{} {C:green,E:1,S:1.1}2 in 4{} {C:inactive}->{} {C:green,E:1,S:1.1}3 in 4{}{C:inactive}){}"
    },
    config = { extra = 1 },
    rarity = 2,
    blueprint_compat = false,
    pos = { y = 1 },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra } }
    end,
    add_to_deck = function(self, card, from_debuff)
        G.GAME.probabilities.normal = G.GAME.probabilities.normal + card.ability.extra
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.probabilities.normal = G.GAME.probabilities.normal - card.ability.extra
    end
}
VSM.oops_joker{key = 'all_1s',
    name = 'Oops! All 1s',
    desc = {
        "halves all {C:attention}listed{}",
        "{C:green,E:1,S:1.1}probabilities{}",
        "{C:inactive}(ex:{} {C:green,E:1,S:1.1}2 in 3{} {C:inactive}->{} {C:green,E:1,S:1.1}1 in 3{}{C:inactive}){}"
    },
    rarity = 2,
    blueprint_compat = false,
    pos = { x = 7 },
    add_to_deck = function(self, card, from_debuff)
        G.GAME.probabilities.normal = G.GAME.probabilities.normal / 2
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.probabilities.normal = G.GAME.probabilities.normal * 2
    end
}
VSM.oops_joker{key = 'forgot_cube',
    name = 'Oops! I forgot the cube',
    desc = {
        "Scored {C:attention}7s{} Increase all",
        "listed {C:green,E:1,S:1.1}probabilities{} by {C:green}#1#{}",
        "{C:inactive}(ex:{} {C:green,E:1,S:1.1}1 in 3{} {C:inactive}->{} {C:green,E:1,S:1.1}#2# in 3{}{C:inactive}){}",
        "{C:inactive,s:0.7}Timmy! How the freak are we gonna play monopoly?!{}"
    },
    config = { g7 = 0.2 },
    rarity = 3,
    pos = { x = 2, y = 1 },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.g7, (1 + card.ability.g7) } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            if context.other_card:get_id() == 7 then
                G.GAME.probabilities.normal = G.GAME.probabilities.normal + card.ability.g7
                return {
                    message = '+' .. card.ability.g7,
                    card = context.other_card,
                    colour = G.C.GREEN
                }
            end
        end
        if context.selling_self and VSM.has_joker('missing_cube') and not context.blueprint then
            check_for_unlock({ type = "vsm_other_way" })
        end
    end
}
VSM.oops_joker{key = 'missing_cube',
    name = "Oops! I found the missing cube",
    desc = {
        "sell it to have permanent {X:green,C:white}^5{} bonus",
        "for all {C:attention}listed{} {C:green,E:1,S:1.1}probabilities{}",
        "if you have {C:green}Oops! I for got the cube{}",
        "{C:inactive,s:0.7}oh, so that's were he was!{}"
    },
    rarity = 2,
    pos = { x = (5 * 71 + 13) / 71, y = (2 * 95 + 21) / 95 },
    pixel_size = { w = 43, h = 42 },
    calculate = function(self, card, context)
        if context.selling_self and VSM.has_joker('forgot_cube') then
            G.GAME.probabilities.normal = G.GAME.probabilities.normal ^ 5
            return {
                message = '^5',
                colour = G.C.GREEN
            }
        end
    end
}
VSM.oops_joker{key = 'all_0s',
    name = 'Oops! All 0s',
    desc = {
        "Reduces all {C:attention}listed{}",
        "{C:green,E:1,S:1.1}probabilities{} by {C:attention}#1#{}",
        "{C:inactive}(ex:{} {C:green,E:1,S:1.1}3 in 4{} {C:inactive}->{} {C:green,E:1,S:1.1}2 in 4{}{C:inactive}){}"
    },
    config = { extra = 1 },
    rarity = 2,
    blueprint_compat = false,
    pos = { x = 8 },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra } }
    end,
    add_to_deck = function(self, card, from_debuff)
        G.GAME.probabilities.normal = G.GAME.probabilities.normal - card.ability.extra
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.probabilities.normal = G.GAME.probabilities.normal + card.ability.extra
    end
}
VSM.oops_joker{key = 'all_oops',
    name = 'Oops! All Oops!',
    desc = {
        "Creates random {C:green}Oops!{} joker",
        "when sold",
    },
    rarity = 2,
    pos = { x = 9 },
    calculate = function(self, card, context)
        if context.selling_self then
            G.E_MANAGER:add_event(Event({
                func = function()
                    local oops_pool = {}
                    for k, v in pairs(G.P_CENTERS) do
                        if v.set == 'Joker' and v.pools and v.pools['Oops!'] then
                            oops_pool[#oops_pool + 1] = v.key
                        end
                    end
                    if #oops_pool > 0 then
                        local forced_key = pseudorandom_element(oops_pool, pseudoseed('all_oops_sell' .. (G.GAME.round_resets.ante or 1)))
                        local new_card = create_card('Joker', G.jokers, nil, nil, nil, nil, forced_key, 'all_oops')
                        new_card:add_to_deck()
                        G.jokers:emplace(new_card)
                    end
                    return true
                end
            }))
        end
    end
}
VSM.oops_joker{key = 'all_legendary',
    name = "Oops! I'm legendary now",
    desc = {
        "{C:green}#1# in #2#{} chance to create",
        "random {C:dark_edition}negative{} {C:red}rare{} joker",
        "at end of round",
        "otherwise creates {C:dark_edition}negative{} {C:green}Oops! All Oops!{}"
    },
    config = { extra = { odds = 33 } },
    rarity = 4,
    pos = { x = 5, y = 1 },
    soul_pos = { x = 5 , y = 2 },
    loc_vars = function(self, info_queue, card)
        return { vars = { (G.GAME.probabilities.normal or 1), card.ability.extra.odds } }
    end,
    calculate = function(self, card, context)
        if context.end_of_round and not context.blueprint and not context.repetition and not context.individual then
            G.E_MANAGER:add_event(Event({
                func = function()
                    local forced_key = nil
                    if pseudorandom('all_rares_roll') < G.GAME.probabilities.normal / card.ability.extra.odds then
                        local rare_pool = {}
                        for k, v in pairs(G.P_CENTERS) do
                            if v.set == 'Joker' and v.rarity == 3 then
                                rare_pool[#rare_pool + 1] = v.key
                            end
                        end
                        if #rare_pool > 0 then
                            forced_key = pseudorandom_element(rare_pool, pseudoseed('all_rares_success'))
                        end
                    else
                        forced_key = 'j_vsm_all_oops'
                    end
                    if forced_key and G.P_CENTERS[forced_key] then
                        local new_card = create_card('Joker', G.jokers, nil, nil, nil, nil, forced_key, 'all_rares')
                        new_card:set_edition({negative = true}, true, true)
                        new_card:add_to_deck()
                        G.jokers:emplace(new_card)
                        card:juice_up(0.3, 0.5)
                    end
                    return true
                end
            }))
        end
    end
}
VSM.oops_joker{key = 'all_misprints',
    name = 'Oops! All misprints',
    desc = {
        "{C:green}#1##2#{} to all",
        "{C:attention}listed{} {C:green,E:1,S:1.1}probabilities{}",
        "{C:inactive}(ex:{} {C:green,E:1,S:1.1}1 in 3{} {C:inactive}->{} {C:green,E:1,S:1.1}#3# in 3{}{C:inactive}){}",
        "{C:inactive}(Changes every round){}"
    },
    config = { extra = { op = 'X', n = 1, original_prob = 1, ex = 1 } },
    rarity = 3,
    blueprint_compat = false,
    pos = { x = 1, y = 1 },
    loc_vars = function(self, info_queue, card)
        local display_op = card.ability.extra.op
        if display_op == 'X' then display_op = 'x' end
        return { vars = { display_op, card.ability.extra.n, card.ability.extra.ex } }
    end,
    add_to_deck = function(self, card, from_debuff)
        card.ability.extra.original_prob = G.GAME.probabilities.normal
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.probabilities.normal = card.ability.extra.original_prob
    end,
    calculate = function(self, card, context)
        if context.end_of_round and not context.blueprint and not context.repetition and not context.individual and not card.debuff then
            local operators = {'+', '-', 'X', '/', '^', '||', '<<', '>>'}
            card.ability.extra.op = pseudorandom_element(operators, pseudoseed('misprint_op' .. G.GAME.round_resets.ante))
            card.ability.extra.n = math.random(0, 9)
            local base_prob = card.ability.extra.original_prob or 1
            if card.ability.extra.op == '+' then
                G.GAME.probabilities.normal = base_prob + card.ability.extra.n
                card.ability.extra.ex = 1 + card.ability.extra.n
            elseif card.ability.extra.op == '-' then
                G.GAME.probabilities.normal = base_prob - card.ability.extra.n
                card.ability.extra.ex = 1 - card.ability.extra.n
            elseif card.ability.extra.op == 'X' then
                G.GAME.probabilities.normal = base_prob * card.ability.extra.n
                card.ability.extra.ex = 1 * card.ability.extra.n
            elseif card.ability.extra.op == '/' then
                G.GAME.probabilities.normal = card.ability.extra.n ~= 0 and (base_prob / card.ability.extra.n) or base_prob
                card.ability.extra.ex = 1 / card.ability.extra.n
            elseif card.ability.extra.op == '^' then
                G.GAME.probabilities.normal = base_prob ^ card.ability.extra.n
                card.ability.extra.ex = 1 ^ card.ability.extra.n
            elseif card.ability.extra.op == '||' then
                G.GAME.probabilities.normal = G.GAME.probabilities.normal + VSM.concat(G.GAME.probabilities.normal, card.ability.extra.n)
                card.ability.extra.ex = 1 + VSM.concat(1, card.ability.extra.n)
            elseif card.ability.extra.op == '<<' then
                G.GAME.probabilities.normal = G.GAME.probabilities.normal * 2 ^ card.ability.extra.n
                card.ability.extra.ex = 1 * 2 ^ card.ability.extra.n
            elseif card.ability.extra.op == '>>' then
                G.GAME.probabilities.normal = G.GAME.probabilities.normal / 2 ^ card.ability.extra.n
                card.ability.extra.ex = 1 / 2 ^ card.ability.extra.n
            end
            return {
                message = 'Oops!',
                colour = G.C.GREEN
            }
        end
    end
}
VSM.oops_joker{key = 'all_is',
    name = "Oops! All i's",
    desc = {
        "square root numerator of",
        "all {C:attention}listed{} {C:green,E:1,S:1.1}probabilities{}",
        "{C:inactive}(ex:{} {C:green,E:1,S:1.1}16 in 20{} {C:inactive}->{} {C:green,E:1,S:1.1}4 in 20{}{C:inactive}){}"
    },
    rarity = 2,
    blueprint_compat = false,
    pos = { x = 2 },
    add_to_deck = function(self, card, from_debuff)
        G.GAME.probabilities.normal = G.GAME.probabilities.normal ^ 0.5
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.probabilities.normal = G.GAME.probabilities.normal ^ 2
    end
}
VSM.oops_joker{key = 's6_lla',
    name = "s6 llA !spoO",
    desc = {
        "{C:green}#1# in 12{} chance to permanetly double all {C:attention}listed{}",
        "{C:green,E:1,S:1.1}probabilities{} at end of round",
        "increase this chance by {C:green}0.5{} every time roll is failed",
        "chance set back to {C:green}1{} when its sucsessfully rolled",
        "chance can't be changed in any other way"
    },
    rarity = 4,
    blueprint_compat = false,
    pos = { x = 4, y = 1 },
    soul_pos = { x = 4 , y = 2 },
    loc_vars = function(self, info_queue, card)
        local chance = (G.GAME and G.GAME.EULAV_S6_LLA) or 1
        return { vars = { chance } }
    end,
    calculate = function(self, card, context)
        if context.end_of_round and not context.blueprint and not context.repetition and not context.individual then
            G.GAME.EULAV_S6_LLA = G.GAME.EULAV_S6_LLA or 1
            G.E_MANAGER:add_event(Event({
                func = function()
                    if pseudorandom('llor_6D') < G.GAME.EULAV_S6_LLA / 12 then
                        play_sound('coin6')
                        G.GAME.probabilities.normal = G.GAME.probabilities.normal * 2
                        G.GAME.EULAV_S6_LLA = 1
                        card:juice_up()
                    else
                        G.GAME.EULAV_S6_LLA = G.GAME.EULAV_S6_LLA + 0.5
                        play_sound('glass6')
                        card:juice_up()
                    end
                    return true
                end
            }))
        end
    end
}
VSM.oops_joker{key = 'all_negative',
    name = "Oops! All negative",
    desc = {
        "{X:green,C:white}X-1{} to all",
        "{C:attention}listed{} {C:green,E:1,S:1.1}probabilities{}",
        "{C:inactive}(ex:{} {C:green,E:1,S:1.1}1 in 3{} {C:inactive}->{} {C:green,E:1,S:1.1}-1 in 3{}{C:inactive}){}"
    },
    rarity = 2,
    blueprint_compat = false,
    pos = { x = 4 },
    add_to_deck = function(self, card, from_debuff)
        G.GAME.probabilities.normal = math.negate(G.GAME.probabilities.normal)
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.probabilities.normal = math.negate(G.GAME.probabilities.normal)
    end
}
VSM.oops_joker{key = 'all_a',
    name = "Oops! A",
    desc = {
        "{X:green,C:white}X1.5{} to all",
        "{C:attention}listed{} {C:green,E:1,S:1.1}probabilities{}",
        "{C:inactive}(ex:{} {C:green,E:1,S:1.1}6 in 10{} {C:inactive}->{} {C:green,E:1,S:1.1}9 in 10{}{C:inactive}){}"
    },
    rarity = 2,
    blueprint_compat = false,
    pos = { x = 7, y = 1 },
    pixel_size = { w = 44, h = 95 },
    add_to_deck = function(self, card, from_debuff)
        G.GAME.probabilities.normal = G.GAME.probabilities.normal * 1.5
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.probabilities.normal = G.GAME.probabilities.normal / 3 * 2
    end
}
VSM.oops_joker{key = 'all_berries', -- no sprite
    name = "Oops! All berries",
    desc = {
        "gives {X:mult,C:white}XMult{} equal to",
        "value of {C:green,E:1,S:1.1}probabilities{} divided by {C:attention}100{}",
        "{C:inactive}(currently {X:mult,C:white}X#1#{C:inactive} Mult)",
    },
    rarity = 3,
    loc_vars = function(self, info_queue, card)
        local mult = (((G.GAME and G.GAME.probabilities.normal) or 1) / 100) + 1
        return { vars = { mult } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            return {
                message = 'X' .. number_format((G.GAME.probabilities.normal / 100) + 1) .. ' Mult',
                Xmult = (G.GAME.probabilities.normal / 100) + 1,
                colour = G.C.RED
                
            }
        end
    end
}
VSM.oops_joker{key = 'all_in', -- no sprite
    name = 'Oops! All In',
    desc = {
        "Permanently doubles all {C:attention}listed{}",
        "{C:green,E:1,S:1.1}probabilities{} if blind is",
        "defeated in {C:attention}1{} hand",
        "otherwise sets all {C:attention}listed{} {C:green,E:1,S:1.1}probabilities{} to {C:attention}0{}"
    },
    rarity = 2,
    blueprint_compat = false,
    calculate = function(self, card, context)
        if context.end_of_round and not context.repetition and not context.blueprint and not context.individual then
            if G.GAME.hands_played == 1 then
                G.GAME.probabilities.normal = G.GAME.probabilities.normal * 2
                return {
                    message = 'X2',
                    colour = G.C.GREEN
                }
            else
                G.GAME.probabilities.normal = 0
                return {
                    message = 'X0',
                    colour = G.C.RED
                }
            end
        end
    end
}
VSM.oops_joker{key = 'all_double_it',
    name = 'Oops! It and give it to the next person',
    desc = {
        'permanently doubles value of',
        'this joker when it {C:attention}sold{}',
        '{C:inactive}(currently {X:green,C:white}X#1#{C:inactive} to all listed probabilities)'
    },
    rarity = 2,
    blueprint_compat = false,
    pos = { x = 6, y = 1 },
    loc_vars = function(self, info_queue, card)
        G.GAME.double_it_mult = G.GAME.double_it_mult or 1
        return { vars = { G.GAME.double_it_mult } }
    end,
    add_to_deck = function(self, card, from_debuff)
        G.GAME.double_it_mult = G.GAME.double_it_mult or 1
        G.GAME.probabilities.normal = G.GAME.probabilities.normal * G.GAME.double_it_mult
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.double_it_mult = G.GAME.double_it_mult or 1
        G.GAME.probabilities.normal = G.GAME.probabilities.normal / (G.GAME.double_it_mult / 2)
    end,
    calculate = function(self, card, context)
        if context.selling_self and not context.blueprint then
            G.GAME.double_it_mult = G.GAME.double_it_mult or 1
            G.GAME.double_it_mult = G.GAME.double_it_mult * 2
            return {
                message = 'X' .. G.GAME.double_it_mult,
                colour = G.C.GREEN
            }
        end
    end
}
VSM.oops_joker{key = 'all_madnesss', -- no sprite
    name = 'Oops! All madnesss',
    desc = {
        "{C:green}#1# in{} {C:blue}#2# out of{} {C:purple}#3#{} chance",
        "to get {X:chips,C:white}^green banana{} Chips,",
        "with a {C:green}#4# in FOUR{} chance to",
        "re-index the matrix by {X:mult,C:white}^#5#{} mult.",
        "Every time {C:green}New-York in 12.673e$!* {C:blue}between jokir12 {C:purple}out 6",
        "{C:red}inside sideway potato {C:attention}with i for range(chance){} chance is triggered",
        "this joker gains {C:green}+#6# probability{} if {C:attention}1 in cow{} chance not triggered.",
        "If {C:red}System.Error(void){} == {C:blue}true{}, formats {C:attention}G.GAME.hands['NaN']{}",
        "into {X:mult,C:white}^#7#{} mult inside your {C:inactive}windows/system32/{}",
        "{C:red}FATAL ERROR:{} Unhandled potato exception in {C:attention}G.FUNCS.collide_cow(){}",
        "Multiply Ante by {X:purple,C:white}^0.0001%{} for each {C:money}sub-atomic cent{} owned",
        "Convert {C:hearts}Hearts{} into {C:diamonds}Diamonds{} sideways",
        "If played hand contains exactly {C:attention}3.54 of a Kind{}, delete {C:joker}Joker 4{} from reality Number 907",
        "Execute {C:purple}for _, v in ipairs(G.GALAXY) do void() end{}",
        "{X:mult,C:white}^cucumber{} mult if system clock is divisible by {C:attention}green{}",
        "{C:green}sqrt(-1) out of pi{} chance to trigger all of this",
        "each frame there are a {C:green}* inside #8#{} chance for {C:green}backflip in q order 84 chances {C:blue}with geometrical finger{} chance",
        "for {C:green}el primo in vortex {C:blue}in ^2^ {C:purple}out {C:red}inside {C:attention}between {}{C:money}under {}{C:inactive}on WASD{} chance of",
        "{C:green}#9# on shardium{} chance to trigger {C:red}+1-1{} Mult",
        "otherwise:",
        "{C:green}blueberry in milky way Number D{} chance of {C:green}!! in !!!!!!{} chance for {C:green}yaguar in white pants {C:blue}in australia{} chance",
        "to do {C:dark_edition}NOTHING{} if {C:green}socks in butterfly {C:blue}with leaf {C:purple}out lighter{} chance not triggered {C:attention}328{} times in a row.",
        "{C:inactive}(Increases or decreases all variations of Luck, Potatoes, Bovines and Your Sanity){}"
    },
    config = {
        extra = {
            madness_level = 3, apple_factor = 2, four_factorial = 24, banana_exponent = 1.5, mult_power = 0.77,
            cow_prob = 1, potato_power = 999, socks_streak = 0
        }
    },
    rarity = 2,
    loc_vars = function(self, info_queue, card) -- just threw some random shit in here
        local vars = (card and card.ability and card.ability.extra) and card.ability.extra or self.config.extra
        return { vars = { 
            vars.madness_level, vars.apple_factor, "apple", 
            vars.banana_exponent, vars.mult_power, vars.cow_prob, vars.potato_power,
            "([{*!*}])", "{C:green}"
        } }
    end,
    calculate = function(self, card, context) -- same as loc_vars
        if context.joker_main then
            if pseudorandom('cow_chance') > (G.GAME.probabilities.normal / 10) then
                card.ability.extra.cow_prob = card.ability.extra.cow_prob + 1
                if VSM.chance('sideway_potato', 9, 10) then
                    local shift_amount = math.random(1, 4)
                    local sub_atomic_cents = (G.GAME.dollars % 1) * 1000
                    if sub_atomic_cents > 0 then
                        ease_ante(sub_atomic_cents * 0.00001)
                    end
                    local cucumber_mult = 1
                    if os.time() % 2 == 0 then
                        cucumber_mult = 1.5
                    end
                    if VSM.chance('backflip', 1, 2) then
                        SMODS.change_play_limit(math.random(-1, 2))
                        SMODS.change_discard_limit(math.random(-1, 2))
                    end
                    local final_emult = (card.ability.extra.mult_power ^ card.ability.extra.cow_prob) * cucumber_mult
                    return {
                        message = '+1-1 Mult',
                        Xchip_mod = 2 ^ shift_amount,
                        Emult_mod = final_emult,
                        colour = G.C.GREEN
                    }
                end
            else
                card.ability.extra.cow_prob = 1
                card.ability.extra.socks_streak = 0
                G.hand:change_size(-1)
                return {
                    message = 'COW COLLISION ERROR!',
                    colour = G.C.RED
                }
            end
            card.ability.extra.socks_streak = card.ability.extra.socks_streak + 1
            if card.ability.extra.socks_streak >= 328 then
                card.ability.extra.socks_streak = 0
                check_for_unlock({ type = "vsm_actual_nothing" })
                return {
                    message = 'ABSOLUTE NOTHINGNESS',
                    colour = G.C.DARK_EDITION
                }
            end
        end
        if context.discard and not context.blueprint then
            if #context.full_hand == 3 then
                for _, c in ipairs(G.hand.cards) do
                    if c.base.suit == 'Hearts' then
                        c:change_suit('Diamonds')
                    end
                end
                return { message = 'Hearts rotated 90°', colour = G.C.PURPLE }
            end
        end
    end
}
VSM.oops_joker{key = 'all_placeholder',
    name = 'Oops! All Placeholders',
    desc = {
        "Gains {X:mult,C:white}X#1#{} Mult for every",
        "{C:green}Oops!{} Joker you own",
        "{C:inactive}(including this one)",
        "{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult)"
    },
    config = { extra = { x_mult_gain = 2 } },
    rarity = 4,
    loc_vars = function(self, info_queue, card)
        local count = 0
        if G.jokers and G.jokers.cards then
            for _, j in ipairs(G.jokers.cards) do
                if j.config.center and j.config.center.pools and j.config.center.pools["Oops!"] then
                    count = count + 1
                end
            end
        end
        local current_mult = count * card.ability.extra.x_mult_gain
        return { vars = { card.ability.extra.x_mult_gain, current_mult } }
    end,
    calculate = function(self, card, context)
        if context.joker_main then
            local count = 0
            for _, j in ipairs(G.jokers.cards) do
                if j.config.center and j.config.center.pools and j.config.center.pools["Oops!"] then
                    count = count + 1
                end
            end
            local current_mult = count * card.ability.extra.x_mult_gain
            if current_mult > 1 then
                return {
                    message = 'X' .. current_mult .. ' Mult',
                    Xmult = current_mult,
                    colour = G.C.MULT
                }
            end
        end
    end
}
VSM.oops_joker{key = 'god_of_all_oops', -- no sprite
    name = 'The God of all Oops!',
    desc = {
        "Gains {X:chips,C:white}^#1#{} Chips whenever you",
        "obtain or sell an {C:green}Oops!{} Joker",
        "{C:inactive}(Currently {X:chips,C:white}^#2#{C:inactive} Chips)",
        "Creates {C:attention}#3#{} random {C:dark_edition}Negative{} {C:green}Oops!{} Jokers",
        "at the end of the round. This amount increases",
        "by {C:attention}1{} every time {C:green}Oops! All Oops!{} is sold"
    },
    config = { extra = { gain = 0.03, current_e_chips = 1, base_negatives = 1, sold_bonus = 0 } },
    rarity = 'horrific',
    loc_vars = function(self, info_queue, card)
        local total_negatives = card.ability.extra.base_negatives + card.ability.extra.sold_bonus
        return { vars = { card.ability.extra.gain, card.ability.extra.current_e_chips, total_negatives } }
    end,
    calculate = function(self, card, context)
        if context.joker_main and card.ability.extra.current_e_chips > 1 then
            return {
                message = '^' .. card.ability.extra.current_e_chips .. ' Chips',
                Echip_mod = card.ability.extra.current_e_chips,
                colour = G.C.BLUE
            }
        end
        if (context.buying_card and context.card and context.card.config.center and context.card.config.center.pools and context.card.config.center.pools['Oops!']) or
           (context.open_booster and context.card and context.card.config.center and context.card.config.center.pools and context.card.config.center.pools['Oops!']) then
            card.ability.extra.current_e_chips = card.ability.extra.current_e_chips + card.ability.extra.gain
            return {
                message = 'Upgrade!',
                colour = G.C.GREEN
            }
        end
        if context.selling_card and context.card and context.card.config.center then
            if context.card.config.center.pools and context.card.config.center.pools['Oops!'] then
                card.ability.extra.current_e_chips = card.ability.extra.current_e_chips + card.ability.extra.gain
                return {
                    message = 'Upgrade!',
                    colour = G.C.GREEN
                }
            end
            if context.card.config.center.key == 'j_vsm_all_oops' then
                card.ability.extra.sold_bonus = card.ability.extra.sold_bonus + 1
                return {
                    message = '+1 Negative',
                    colour = G.C.DARK_EDITION
                }
            end
        end
        if context.end_of_round and not context.blueprint and not context.repetition and not context.individual and not card.debuff then
            local total_negatives = card.ability.extra.base_negatives + card.ability.extra.sold_bonus
            local oops_pool = {}
            for k, v in pairs(G.P_CENTERS) do
                if v.set == 'Joker' and v.pools and v.pools['Oops!'] then
                    oops_pool[#oops_pool + 1] = v.key
                end
            end
            for i = 1, total_negatives do
                if #G.jokers.cards < G.jokers.config.card_limit or true then
                    local forced_key = #oops_pool > 0 and pseudorandom_element(oops_pool, pseudoseed('god_oops')) or nil
                    local new_card = create_card('Joker', G.jokers, nil, nil, nil, nil, forced_key, 'god_oops')
                    new_card:set_edition({negative = true}, true)
                    new_card:add_to_deck()
                    G.jokers:emplace(new_card)
                end
            end
            return {
                message = 'Blessing!',
                colour = G.C.GREEN
            }
        end
    end
}
VSM.oops_joker{key = 'all_random_lines',
    name = 'Oops! All some random lines',
    desc = {
        "{X:green,C:white}||3{} all {C:attention}listed{}",
        "{C:green,E:1,S:1.1}probabilities{}",
        "{C:inactive}(ex:{} {C:green,E:1,S:1.1}1 in 3{} {C:inactive}->{} {C:green,E:1,S:1.1}13 in 3{}{C:inactive}){}"
    },
    rarity = 2,
    blueprint_compat = false,
    pos = { x = 9, y = 1 },
    add_to_deck = function(self, card, from_debuff)
        G.GAME.probabilities.normal = G.GAME.probabilities.normal + VSM.concat(G.GAME.probabilities.normal, 3)
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.probabilities.normal = (G.GAME.probabilities.normal - 3) / 10
    end
}
VSM.oops_joker{key = "all_scoring_operators",
    rarity = 3,
    pos = { x = 8, y = 1 },
    name = "Oops! All Scoring Operators",
    desc = {
        "increases {C:sol}sol{} by current value of",
        "all listed probabilities when bought",
        "{C:inactive}(will give {C:sol}+#1#{C:inactive} sol)"
            },
    loc_vars = function(self, info_queue, card)
        local alp = G.GAME and G.GAME.probabilities and G.GAME.probabilities.normal
        return { vars = { alp } }
    end,
    add_to_deck = function(self, card, from_debuff)
        card.ability.alp_when_applied = G.GAME.probabilities.normal
        VSM.set_sol(G.GAME.vsm_sol + card.ability.alp_when_applied)
    end,
    remove_from_deck = function(self, card, from_debuff)
        VSM.set_sol(G.GAME.vsm_sol - card.ability.alp_when_applied)
    end
}
VSM.oops_joker{key = "all_jimbos",
    rarity = 3,
    pos = { x = 1 },
    name = "Oops! All Jimbos",
    desc = {
        "increases {C:dark_edition}all slots{} by current value",
        "of all listed probabilities when bought",
        "{C:inactive}(will give {C:dark_edition}+#1#{C:inactive} slots)"
            },
    loc_vars = function(self, info_queue, card)
        local alp = G.GAME and G.GAME.probabilities and G.GAME.probabilities.normal
        return { vars = { alp } }
    end,
    add_to_deck = function(self, card, from_debuff)
        card.ability.alp_when_applied = G.GAME.probabilities.normal
        G.jokers.config.card_limit = G.jokers.config.card_limit + card.ability.alp_when_applied
        G.hand.config.card_limit = G.hand.config.card_limit + card.ability.alp_when_applied
        G.consumeables.config.card_limit = G.consumeables.config.card_limit + card.ability.alp_when_applied
        SMODS.change_voucher_limit(card.ability.alp_when_applied)
        SMODS.change_booster_limit(card.ability.alp_when_applied)
        change_shop_size(card.ability.alp_when_applied)
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.jokers.config.card_limit = G.jokers.config.card_limit - card.ability.alp_when_applied
        G.hand.config.card_limit = G.hand.config.card_limit - card.ability.alp_when_applied
        G.consumeables.config.card_limit = G.consumeables.config.card_limit - card.ability.alp_when_applied
        SMODS.change_voucher_limit(-card.ability.alp_when_applied)
        SMODS.change_booster_limit(-card.ability.alp_when_applied)
        change_shop_size(-card.ability.alp_when_applied)
    end
}
VSM.oops_joker{key = 'all_infs',
    pos = { y = 2 },
    rarity = 'absurd',
    name = 'Oops! All Infinities',
    desc = {
        '{C:attention}ALL{} chances in the {C:attention}game',
        'are now {C:dark_edition,E:1}guaranteed!',
        '{C:inactive}(has unpredictable side-effects)'
    },
    add_to_deck = function(self, card, from_debuff)
        function pseudorandom(seed, min, max)
            if min then return min else return 10 ^ -100 end
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        pseudorandom = VSM.ORIG_PSEUDORANDOM
    end
}
VSM.oops_joker{key = 'or_is_it',
    pos = { x = 3 },
    name = "Oops! All 6's, or is it?", -- definitely not vsauce reference, or is it?
    desc = {
        "Doubles all {C:attention}listed{}",
        "{C:green,E:1,S:1.1}probabilities{}",
        "{C:inactive}(ex:{} {C:green,E:1,S:1.1}1 in 3{} {C:inactive}->{} {C:green,E:1,S:1.1}2 in 3{}{C:inactive}){}",
-- JACKPOT!!!
        "{C:green}#1# in {C:blue}2 in {C:purple}4 in 8 chance{} to",
        "{X:green,C:white}x0.9{} all listed probabilities at end of round",
        "{C:inactive}(ex:{} {C:green,E:1,S:1.1}2 in 3{} {C:inactive}->{} {C:green,E:1,S:1.1}1.8 in 3{}{C:inactive}){}",
        "{C:inactive}(currently {X:green,C:white}x#2#{C:inactive})"
    },
    rarity = 2,
    blueprint_compat = false,
    config = { alp_mult = 2 },
    add_to_deck = function(self, card, from_debuff)
        G.GAME.probabilities.normal = G.GAME.probabilities.normal * card.ability.alp_mult
        if not from_debuff then
            play_sound('vsm_or_is_it_intro')
        end
    end,
    loc_vars = function(self, info_queue, card)
        return { vars = { G.GAME.probabilities.normal, card.ability.alp_mult } }
    end,
    calculate = function(self, card, context)
        if context.end_of_round and not context.blueprint and not context.repetition and not context.individual then
            if VSM.chance('vsm_or_is_it_1', 1, 2) then
                if VSM.chance(pseudoseed('vsm_or_is_it_2'), 2, 4, true) then
                    if VSM.chance(pseudoseed('vsm_or_is_it_3'), 4, 8, true) then
                        G.GAME.probabilities.normal = G.GAME.probabilities.normal * 0.9
                        card.ability.alp_mult = card.ability.alp_mult * 0.9
                        play_sound("vsm_or_is_it_words")
                        return { message = 'Or is it?' }
                    end
                end
            end
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.probabilities.normal = G.GAME.probabilities.normal / card.ability.alp_mult
    end
}
