SMODS.Joker:take_ownership('four_fingers', {
    loc_txt = {
        name = 'Four Fingers',
        text = {
            "{C:vsm_fs_req}-1 Flush{} requirement",
            "{C:vsm_fs_req}-1 Straight{} requirement"
        }
    },
    add_to_deck = function(self, card, from_debuff)
        G.GAME.vsm_flush_req = G.GAME.vsm_flush_req - 1
        G.GAME.vsm_straight_req = G.GAME.vsm_straight_req - 1
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.GAME.vsm_flush_req = G.GAME.vsm_flush_req + 1
        G.GAME.vsm_straight_req = G.GAME.vsm_straight_req + 1
    end
})

function get_flush(hand)
    local ret = {}
    local four_fingers = 5 + G.GAME.vsm_flush_req
    local suits = SMODS.Suit.obj_buffer
    if #hand < four_fingers then return ret else
        for j = 1, #suits do
            local t = {}
            local suit = suits[j]
            local flush_count = 0
            for i=1, #hand do
                if hand[i]:is_suit(suit, nil, true) then flush_count = flush_count + 1;  t[#t+1] = hand[i] end
            end
            if flush_count >= four_fingers then
                table.insert(ret, t)
                return ret
            end
        end
        return {}
    end
end

function get_straight(hand)
    local ret = {}
    local four_fingers = 5 + G.GAME.vsm_straight_req
    if #hand < four_fingers then return ret else
        local t = {}
        local IDS = {}
        for i=1, #hand do
            local id = hand[i]:get_id()
            if id > 1 and id < 15 then
                if IDS[id] then
                    IDS[id][#IDS[id]+1] = hand[i]
                else
                    IDS[id] = {hand[i]}
                end
            end
        end

      local straight_length = 0
      local straight = false
      local can_skip = next(find_joker('Shortcut'))
      local skipped_rank = false
      for j = 1, 14 do
          if IDS[j == 1 and 14 or j] then
              straight_length = straight_length + 1
              skipped_rank = false
              for k, v in ipairs(IDS[j == 1 and 14 or j]) do
                  t[#t+1] = v
              end
          elseif can_skip and not skipped_rank and j ~= 14 then
              skipped_rank = true
          else
              straight_length = 0
              skipped_rank = false
              if not straight then t = {} end
              if straight then break end
          end
          if straight_length >= four_fingers then straight = true end
      end
      if not straight then return ret end
      table.insert(ret, t)
      return ret
    end
end

local create_card_ref = create_card
function create_card(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
    local card = create_card_ref(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
    if _type == "Joker" then
        if G.GAME.modifiers.vsm_all_windows then
            card.ability.vsm_windows = true
        end
    end
    return card
end

if G.P_CENTERS.j_oops then
    G.P_CENTERS.j_oops.pools = G.P_CENTERS.j_oops.pools or {}
    G.P_CENTERS.j_oops.pools['Oops!'] = true
end

local igor = Game.init_game_object -- игорь
function Game:init_game_object()
    local ret = igor(self)
    ret.vsm_sol = 3
    ret.vsm_flush_req = 0
    ret.vsm_straight_req = 0
    local _cards_used = {}
    for _, key in ipairs(VSM.gamble_keys) do
        _cards_used['c_vsm_' .. key] = 0
    end
    ret.vsm_gamble = {
        probability = 1,
        extra_pack_choose = 0,
        one_time_guaranteed = false,
        cards_used = _cards_used
    }
    ret.vsm_abp = 0 -- Additional Balance Percent
    return ret
end

local calc_reroll_ref = calculate_reroll_cost
function calculate_reroll_cost(skip_increment)
    if G.GAME.modifiers.vsm_no_reroll_reset then
        G.GAME.current_round.reroll_cost_increase = G.GAME.vsm_reroll_increase or 0
        calc_reroll_ref(skip_increment)
        G.GAME.vsm_reroll_increase = G.GAME.current_round.reroll_cost_increase
    else
        calc_reroll_ref(skip_increment)
    end
end

local update_ref = love.update
function love.update(dt)
    update_ref(dt)
    if VSM.crash_trigger and not VSM.cmd_trigger then
        if not VSM.crash_timer then VSM.crash_timer = G.TIMERS.REAL end
        if G.TIMERS.REAL >= VSM.crash_timer + 5 then love.event.quit() end
    end
end

local use_ref = Card.use_consumeable
function Card:use_consumeable(area, copier)
    local pseudoref = pseudorandom
    if self.ability.name == 'The Wheel of Fortune' and G.GAME.vsm_one_time_guaranteed_wof then
        function pseudorandom(seed, min, max)
            if seed == 'wheel_of_fortune' then return math.negate(math.inf) else return pseudoref(seed, min, max) end
        end
    end
    use_ref(self, area, copier)
    if self.ability.name == 'The Wheel of Fortune' then
        pseudorandom = pseudoref
        G.GAME.vsm_one_time_guaranteed_wof = false
    end
end