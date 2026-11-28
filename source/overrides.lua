SMODS.Joker:take_ownership('four_fingers', {
    config = { less = 1 },
    loc_txt = {
        name = 'Four Fingers',
        text = {
            "All {C:attention}Flushes{} and",
            "{C:attention}Straights{} can be",
            "made with {C:attention}#1# less{} card#2#",
        }
    },
    loc_vars = function(self, info_queue, card)
        local s = card.ability.less ~= 1 and 's' or ''
        return { vars = { card.ability.less, s } }
    end,
    add_to_deck = function(self, card, from_debuff)
        VSM.finger_count = VSM.finger_count + card.ability.less
    end,
    remove_from_deck = function(self, card, from_debuff)
        VSM.finger_count = VSM.finger_count - card.ability.less
    end
})

function get_flush(hand)
  local ret = {}
  local four_fingers = 5 - VSM.finger_count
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
  local four_fingers = 5 - VSM.finger_count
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
    ret.vsm_sol = 2
    return ret
end

local calc_reroll_ref = calculate_reroll_cost
function calculate_reroll_cost(skip_increment)
    if G.GAME.modifiers and G.GAME.modifiers.vsm_no_reroll_reset then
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
        if G.TIMERS.REAL >= VSM.crash_timer + 3 then love.event.quit() end
    end
end
