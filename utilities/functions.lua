-- I wasn't sure where to put this
SMODS.Attribute { key = "abn_double_sided_joker" }

ABN.is_even = function(card)
  return card and card.base and ABN.rank_is_even(card.base.value)
end

ABN.rank_is_even = function(key)
  return key == "2" or key == "4" or key == "6" or key == "8" or key == "10" or key == "abn_12" or key == "abn_14"
end

ABN.is_odd = function(card)
  return card and card.base and ABN.rank_is_odd(card.base.value)
end

ABN.rank_is_odd = function(key)
  return key == "Ace" or key == "3" or key == "5" or key == "7" or key == "9" or key == "abn_11" or key == "abn_13"
end

ABN.listStickers = function(card)
  local sticker_list = {}
  local ability = card.ability

  for _, v in pairs(SMODS.Stickers) do
    if ability[v.key] then
      sticker_list[#sticker_list + 1] = v.key
    end
  end

  return #sticker_list > 0 and sticker_list or nil
end

--IMPORTANT:
--"bypass_debuff = true" means it still count as its suit, or as any suit when wild, while debuffed
--"flush_calc = true" means it still counts as its base suit when debuffed, but won't count as other suits if wild
--If both of these are false, or not set, debuffed cards calculate as if they are suitless!
ABN.is_dark = function(card, bypass_debuff, flush_calc)
  if SMODS.has_no_suit(card) then return false end
  if (Card.is_suit_shade and card:is_suit_shade("dark")) or card:is_suit("Spades", bypass_debuff, flush_calc) or card:is_suit("Clubs", bypass_debuff, flush_calc) or card:is_suit('bunc_Halberds', bypass_debuff, flush_calc) or card:is_suit('paperback_Crowns', bypass_debuff, flush_calc) or card:is_suit("abn_Penumbra", bypass_debuff, flush_calc) then
    return true
  end
  return false
end

ABN.is_light = function(card, bypass_debuff, flush_calc)
  if SMODS.has_no_suit(card) then return false end
  if (Card.is_suit_shade and card:is_suit_shade("light")) or card:is_suit("Diamonds", bypass_debuff, flush_calc) or card:is_suit("Hearts", bypass_debuff, flush_calc) or card:is_suit('bunc_Fleurons', bypass_debuff, flush_calc) or card:is_suit('paperback_Stars', bypass_debuff, flush_calc) then
    return true
  end
  return false
end

ABN.is_vanilla_suit = function(card)
  if SMODS.has_no_suit(card) then return false end
  if card:is_suit("Spades") or card:is_suit("Clubs") or card:is_suit("Diamonds") or card:is_suit("Hearts") then
    return true
  end
  return false
end

ABN.is_suitless_suit = function(card)
  if SMODS.has_playing_card_property(card, "replace_base_card") then return false end
  return (card.base.suit == "abn_suitless" or card.base.suit == "abn_Vortex") and card.base.suit
end

ABN.is_number = function(card)
  return not SMODS.has_no_rank(card) and ABN.get_number_from_rank(card.base.value) ~= 0
end

--Expects SMODS.Ranks entry, or a rank key found in card.base.value
--Returns 0 if it can't be converted to a number value.
ABN.get_number_from_rank = function(rank)
  if type(rank) == "string" then rank = SMODS.Ranks[rank] end
  local key = rank.key
  if rank.original_mod then
    key = key:sub(rank.original_mod.prefix:len() + 2, key:len())
  end
  return tonumber(key) or 0
end

ABN.is_palindrome = function(table)
  local l = #table
  local ct = 0
  for i = 1, math.floor(l / 2) do
    if table[i] ~= table[l - i + 1] then
      return false
    else
      ct = ct + 1
    end
  end
  return ct
end
ABN.table_count = function(table, val)
  local ct = 0
  for i, v in ipairs(table) do
    if v == val then
      ct = ct + 1
    end
  end
  return ct
end

-- Find position of card
ABN.get_pos = function(card, area)
  for i, v in ipairs(area) do
    if v == card then
      return i
    end
  end
  return nil
end

-- Returns all cards with a specific prefix
function ABN.get_center_with_prefix(prefix)
  local results = {}
  if type(prefix) == "string" then
    for k, v in pairs(G.P_CENTERS) do
      if k:sub(1, #prefix) == prefix then
        table.insert(results, k)
      end
    end
  elseif type(prefix) == "table" then
    for k, v in pairs(G.P_CENTERS) do
      for kk, vv in ipairs(prefix) do
        if k:sub(1, #vv) == vv then
          table.insert(results, k)
        end
      end
    end
  end
  return results
end

-- Count Rarities
function ABN.count_rarities()
  if not G.jokers then
    return 0
  end
  local count = 0
  local rarities = {}
  ABN.all_jokers(function(v)
    local rarity = v.config.center.rarity
    if not rarities[rarity] then
      rarities[rarity] = true
      count = count + 1
    end
  end)
  return count
end

-- Count stickers
function ABN.count_unique_stickers()
  if not G.jokers then
    return 0
  end
  local count = 0
  for key in pairs(SMODS.Sticker.obj_table) do
    ABN.all_jokers(function(joker)
      if joker.ability and joker.ability[key] then
        count = count + 1
        return true
      end
    end)
  end
  return count
end

function ABN.count_stickers()
  if not G.jokers then
    return 0
  end
  local count = 0
  local jokers = {}
  for key, _ in pairs(SMODS.Sticker.obj_table) do
    ABN.all_jokers(function(joker)
      if joker.ability and joker.ability[key] then
        count = count + 1
        if not jokers[key] then
          table.insert(jokers, joker)
        end
      end
    end)
  end
  return count, jokers
end

-- Get Missing ranks in deck (used in lost media and mia joker)
function ABN.get_missing_ranks()
  if G.GAME and G.playing_cards and #G.playing_cards > 0 then
    local current_ranks = {}
    local missing_ranks = {}

    for _, playing_card in ipairs(G.playing_cards) do
      if not SMODS.has_no_rank(playing_card) then
        current_ranks[playing_card.base.value] = true
      end
    end

    for _, rank in ipairs(G.GAME.abn_starting_ranks) do
      if not current_ranks[rank] then
        table.insert(missing_ranks, rank)
      end
    end

    return missing_ranks
  end
  return {}
end

-- Get Missing suits in deck (used in mia joker)
function ABN.get_missing_suits()
  if G.GAME and G.playing_cards and #G.playing_cards > 0 then
    local current_suits = {}
    local missing_suits = {}

    for _, playing_card in ipairs(G.playing_cards) do
      if not SMODS.has_no_suit(playing_card) then
        current_suits[playing_card.base.value] = true
      end
    end

    for _, suit in ipairs(G.GAME.abn_starting_suits) do
      if not current_suits[suit] then
        table.insert(missing_suits, suit)
      end
    end

    return missing_suits
  end
  return {}
end

function ABN.random_sticker(card, seed)
  local compatible = {}

  for sticker in pairs(SMODS.Stickers) do
    --print(sticker)
    if sticker ~= 'pinned' then
      table.insert(compatible, sticker)
    end
  end

  return #compatible > 0 and pseudorandom_element(compatible, seed or 'abandonia') or 'perishable'
end

function ABN.msg(card, message, type, c)
  if not type then
    type = "extra"
  end
  card_eval_status_text(card, type, nil, nil, nil, { message = message, colour = c })
end

function ABN.get_all_cards()
  local cards = {}
  if G.jokers then
    for i, v in pairs(G.jokers.cards) do
      table.insert(cards, v)
    end
  end
  if G.consumeables then
    for i, v in pairs(G.consumeables.cards or {}) do
      table.insert(cards, v)
    end
  end
  table.insert(cards, G.GAME.selected_back)
  return cards
end

function ABN:calculate_blind_size_modify(blind_amount, ante)
  local calculate_tbl = {
    amount = blind_amount,
    ante = ante,
    original_amount = blind_amount,
  }
  local this_amount = blind_amount
  local cards = ABN.get_all_cards()
  for i, v in pairs(cards) do
    local config = v.config or v.effect
    local center = config.center
    if center.abn_modify_blind_size then
      calculate_tbl.amount = this_amount
      calculate_tbl.card = v
      this_amount = center:abn_modify_blind_size(v, calculate_tbl) or this_amount
    end
  end
  return this_amount
end

function ABN:get_non_editioned_cards_in_deck()
  local non_editioned = {}
  for i, card in ipairs(G.deck.cards) do
    if not card.edition then
      table.insert(non_editioned, card)
    end
  end
  return non_editioned
end

function ABN:update_non_editioned_cards_table(tabl, new_editioned_cards)
  for i, card in ipairs(new_editioned_cards) do
    local result = table.find(tabl, card)
    if result ~= nil then
      table.remove(tabl, result)
    end
  end
end

function ABN.get_random_nightshift()
  local nightshift_pool = {}
  for k, v in pairs(G.P_CENTER_POOLS["nightshift_cards"]) do
    nightshift_pool[#nightshift_pool + 1] = v.key
  end

  local chosen_key = pseudorandom_element(nightshift_pool, "seed" .. pseudorandom(0, 100))
  return chosen_key
end

-- Gets most played Poker Hand
-- Set just_played to a hand name if using this function immediately after playing a hand, in order to exclude that hand
ABN.most_played_hand = function(just_played)
  local _handname, _played, _order = 'High Card', -1, 100
  for k, v in pairs(G.GAME.hands) do
    local vplayed = v.played - (k == just_played and 1 or 0)
    if vplayed > _played or (vplayed == _played and _order > v.order) then
      _played = vplayed
      _handname = k
    end
  end
  if _played == 0 then return "High Card" end -- return High Card if no hands have been played
  return _handname
end

-- Gets highest level poker hand
-- If you include_hidden_hands, it will also check the levels of locked hidden hands like Flush Six
ABN.highest_level_hand = function(include_hidden_hands)
  local _handname, _played, _order, _level = 'High Card', -1, 100, -1
  for k, v in pairs(G.GAME.hands) do
    if (include_hidden_hands or SMODS.is_poker_hand_visible(k)) and (v.level > _level or (v.level == _level and _order > v.order)) then
      _level = v.level
      _handname = k
      _order = v.order
    end
  end
  return _handname
end

ABN.count_planet_ranks_played = function(hand)
  local total_level = 0
  for _, scored_card in ipairs(hand) do
    local level = G.GAME.abn_rank_upgrades[scored_card.base.value] and
        G.GAME.abn_rank_upgrades[scored_card.base.value].level or 1
    total_level = total_level + level
  end
  return total_level
end

ABN.planet_card_type = function(card)
	if card.ability.set ~= "Planet" then return nil end
	local attr = (card.config.center.attributes or {})[1]
	return attr or "hand_planet"
end

-- get random poker hand
ABN.poll_poker_hand = function(seed)
  seed = seed or "funny"
  local poker_hands = {}
  local total_weight = 0
  for _, handname in ipairs(G.handlist) do
    if G.GAME.hands[handname].visible then
      local weight = G.GAME.hands[handname].played + 1
      total_weight = total_weight + weight
      poker_hands[#poker_hands + 1] = { handname, total_weight }
    end
  end

  local weight = pseudorandom(seed) * total_weight
  local hand
  for _, h in ipairs(poker_hands) do
    if weight < h[2] then
      hand = h[1]
      break
    end
  end

  return hand
end

--allow tags to be in the shop

if not G.P_CENTERS['mod_shop_tag_base'] then
  G.P_CENTERS['mod_shop_tag_base'] = {
    key = 'mod_shop_tag_base',
    name = "Tag",
    set = "Tag",
    config = {},
    pos = { x = 0, y = 0 },
    atlas = 'tags'
  }
end

local old_card_save = Card.save
function Card.save(self)
  local cardTable = old_card_save(self)
  if self.ability and self.ability.is_shop_tag then
    cardTable.is_shop_tag = true
    cardTable.shop_tag_key = self.ability.shop_tag_key
  end
  return cardTable
end

local old_card_load = Card.load
function Card.load(self, cardTable, other_card)
  if cardTable.is_shop_tag and cardTable.shop_tag_key then
    local key = cardTable.shop_tag_key
    if not G.P_CENTERS[key] and G.P_TAGS[key] then
      local center = G.P_TAGS[key]
      G.P_CENTERS[key] = {
        key = key,
        name = center.name,
        set = "Tag",
        config = center.config or {},
	    loc_vars = center.loc_vars,
	    generate_ui = center.generate_ui,
        pos = center.pos or { x = 0, y = 0 },
        atlas = center.atlas or 'tags'
      }
    end
  end
  old_card_load(self, cardTable, other_card)
  if cardTable.is_shop_tag and cardTable.shop_tag_key then
	self.T.w = self.T.w * 0.4
    self.T.h = self.T.w
  end
end

ABN.add_tag_to_shop = function(key, price, extra)
  extra = extra or {}
  extra.W = extra.W or 0.832
  extra.H = extra.H or 0.832
  extra.area = extra.area or G.shop_vouchers
  local center = G.P_TAGS[key]
  if not center then return end
  local area = extra.area

  if not G.P_CENTERS[key] then
    G.P_CENTERS[key] = {
      key = key,
      name = center.name,
      set = "Tag",
      config = center.config or {},
	  loc_vars = center.loc_vars,
	  generate_ui = center.generate_ui,
      pos = center.pos or { x = 0, y = 0 },
      atlas = center.atlas or 'tags'
    }
  end

  if area == G.shop_vouchers then
    area.config.card_limit = area.config.card_limit + 1
  end

  local tag = Card(
    area.T.x + area.T.w / 2,
    area.T.y,
    extra.W,
    extra.H,
    G.P_CARDS.empty,
    G.P_CENTERS[key],
    { bypass_discovery_center = true, bypass_discovery_ui = true }
  )

  for i, v in pairs(center.config) do
    tag.config[i] = v
  end

  tag.ability.booster_pos = #area.cards + 1
  tag.ability.is_shop_tag = true
  tag.ability.shop_tag_key = key

  local tag_object = Tag(key)
  if key == "tag_orbital" then
    local available_hands = {}
    for _, v in ipairs(G.handlist) do
      local hand = G.GAME.hands[v]
      if hand.visible then
        available_hands[#available_hands + 1] = v
      end
    end
    tag_object.ability.orbital_hand = pseudorandom_element(available_hands,
      pseudoseed(tag.ability.booster_pos .. "_orbital"))
    tag.ability.orbital_hand = tag_object.ability.orbital_hand
  end
  tag.config.tag = tag_object
  tag.name = tag_object.name

  create_shop_card_ui(tag, "Tag", area)

  tag.edition = nil
  tag.base_cost = price or 1
  tag:set_cost()

  tag.config.center.set_card_type_badge = function(self, card, badges)
    badges[#badges + 1] = create_badge(localize('k_tag'), G.C.SECONDARY_SET.Planet, G.C.WHITE, 1.2)
  end

  tag.states.collide.can = true
  tag:start_materialize()
  area:emplace(tag)

  return tag
end

ABN.get_positive_stickers = function()
  local positive_stickers = {
    'abn_pump_up', 'abn_bullseye', 'abn_shovel',
    'abn_weight', 'abn_possibility', 'abn_square',
    'abn_lightning_bolt', 'abn_top_hat', 'abn_spicy',
    'abn_lucky', 'abn_glove_hand', 'abn_x', 'abn_negative_plus',
    'abn_question_mark', 'abn_even_legacy', 'abn_odd_legacy', 'abn_jimbo_legacy', 'abn_rejok_legacy',
    'abn_obmij_legacy', 'abn_jester_legacy', 'abn_currency'
  }
  return positive_stickers
end

function create_UIBox_used_sigils()
  local silent = false
  local keys_used = {}
  local area_count = 0
  local sigil_areas = {}
  local sigil_tables = {}
  local sigil_table_rows = {}
  for k, v in ipairs(G.P_CENTER_POOLS["sigils"]) do
    local key = 1 + math.floor((k - 0.1) / 2)
    keys_used[key] = keys_used[key] or {}
    if G.GAME.abn.used_sigils[v.key] then
      keys_used[key][#keys_used[key] + 1] = v
    end
  end
  for k, v in ipairs(keys_used) do
    if next(v) then
      area_count = area_count + 1
    end
  end
  for k, v in ipairs(keys_used) do
    if next(v) then
      if #sigil_areas == 5 or #sigil_areas == 10 then
        table.insert(sigil_table_rows,
          { n = G.UIT.R, config = { align = "cm", padding = 0, no_fill = true }, nodes = sigil_tables }
        )
        sigil_tables = {}
      end
      sigil_areas[#sigil_areas + 1] = CardArea(
        G.ROOM.T.x + 0.2 * G.ROOM.T.w / 2, G.ROOM.T.h,
        (#v == 1 and 1 or 1.33) * G.CARD_W,
        (area_count >= 10 and 0.75 or 1.07) * G.CARD_H,
        { card_limit = 2, type = 'voucher', highlight_limit = 0 })
      for kk, vv in ipairs(v) do
        local center = G.P_CENTERS[vv.key]
        local card = Card(sigil_areas[#sigil_areas].T.x + sigil_areas[#sigil_areas].T.w / 2,
          sigil_areas[#sigil_areas].T.y, G.CARD_W, G.CARD_H, nil, center,
          { bypass_discovery_center = true, bypass_discovery_ui = true, bypass_lock = true })
        card.ability.order = vv.order
        card:start_materialize(nil, silent)
        silent = true
        sigil_areas[#sigil_areas]:emplace(card)
      end
      table.insert(sigil_tables,
        {
          n = G.UIT.C,
          config = { align = "cm", padding = 0, no_fill = true },
          nodes = {
            { n = G.UIT.O, config = { object = sigil_areas[#sigil_areas] } }
          }
        }
      )
    end
  end
  table.insert(sigil_table_rows,
    { n = G.UIT.R, config = { align = "cm", padding = 0, no_fill = true }, nodes = sigil_tables }
  )


  local t = silent and {
        n = G.UIT.ROOT,
        config = { align = "cm", colour = G.C.CLEAR },
        nodes = {
          {
            n = G.UIT.R,
            config = { align = "cm" },
            nodes = {
              { n = G.UIT.O, config = { object = DynaText({ string = { localize('ph_abn_sigils_active') }, colours = { G.C.UI.TEXT_LIGHT }, bump = true, scale = 0.6 }) } }
            }
          },
          {
            n = G.UIT.R,
            config = { align = "cm", minh = 0.5 },
            nodes = {
            }
          },
          {
            n = G.UIT.R,
            config = { align = "cm", colour = G.C.BLACK, r = 1, padding = 0.15, emboss = 0.05 },
            nodes = {
              { n = G.UIT.R, config = { align = "cm" }, nodes = sigil_table_rows },
            }
          }
        }
      } or
      {
        n = G.UIT.ROOT,
        config = { align = "cm", colour = G.C.CLEAR },
        nodes = {
          { n = G.UIT.O, config = { object = DynaText({ string = { localize('ph_abn_no_sigils_active') }, colours = { G.C.UI.TEXT_LIGHT }, bump = true, scale = 0.6 }) } }
        }
      }
  return t
end

--#region Balance percent and set mult/chips stuff
table.insert(SMODS.calculation_keys, "abn_balance_percent")
if SMODS.other_calculation_keys then
  table.insert(SMODS.other_calculation_keys, "abn_balance_percent")
end
table.insert(SMODS.calculation_keys, "abn_set_mult")
if SMODS.scoring_parameter_keys then
    table.insert(SMODS.scoring_parameter_keys, "abn_set_mult")
    table.insert(SMODS.Scoring_Parameters['mult'], "abn_set_mult")
end
table.insert(SMODS.calculation_keys, "abn_set_chips")
if SMODS.scoring_parameter_keys then
    table.insert(SMODS.scoring_parameter_keys, "abn_set_chips")
    table.insert(SMODS.Scoring_Parameters['chips'], "abn_set_chips")
end

function calculate_balance_percent_values(input_hand_chips, input_mult, percent)
  local chip_mod = percent * input_hand_chips
  local mult_mod = percent * input_mult
  local avg = (chip_mod + mult_mod) / 2
  local new_hand_chips = input_hand_chips + (avg - chip_mod)
  local new_mult = input_mult + (avg - mult_mod)
  new_hand_chips = math.floor(new_hand_chips + 0.5)
  new_mult = math.floor(new_mult + 0.5)
  new_hand_chips = math.max(1, new_hand_chips)
  new_mult = math.max(1, new_mult)
  return new_hand_chips, new_mult
end

local abn_balance_mixed = false
local abn_original_smods_calculate_effect = SMODS.calculate_individual_effect
SMODS.calculate_individual_effect = function(effect, scored_card, key, amount, from_edition)
  if key == "abn_balance_percent" then
    amount = amount / 100
    if effect.card and effect.card ~= scored_card then
      juice_card(effect.card)
    end
    local new_hand_chips, new_mult = calculate_balance_percent_values(hand_chips, mult, amount)
    SMODS.Scoring_Parameters.chips:modify(new_hand_chips - hand_chips)
    SMODS.Scoring_Parameters.mult:modify(new_mult - mult)
    local text = localize("k_balanced") .. " " .. (amount * 100) .. "%"

    -- Plasma colour
    G.E_MANAGER:add_event(Event({
      trigger = "immediate",
      func = (function()
        ease_colour(G.C.UI_CHIPS, mix_colours(G.C.ABN_PLASMA, G.C.UI_CHIPS, amount))
        ease_colour(G.C.UI_MULT, mix_colours(G.C.ABN_PLASMA, G.C.UI_MULT, amount))
        if not abn_balance_mixed then
          abn_balance_mixed = true
          G.E_MANAGER:add_event(Event({
            trigger = "after",
            blockable = false,
            blocking = false,
            delay = 6.3,
            func = (function()
              if G.STATE ~= 2 then
                ease_colour(G.C.UI_CHIPS, G.C.BLUE, 2)
                ease_colour(G.C.UI_MULT, G.C.RED, 2)
                abn_balance_mixed = false
                return true
              end
            end)
          }))
        end
        return true
      end)
    }))
    if not effect.remove_default_message then
      if from_edition then
        card_eval_status_text(scored_card, "jokers", nil, percent, nil, {
          message = text,
          colour = G.C.ABN_PLASMA,
          sound = "gong",
          edition = true
        })
      else
        card_eval_status_text(
          effect.message_card or effect.juice_card or scored_card or effect.card or effect.focus, "extra", nil, percent,
          nil, {
            message = text,
            colour = G.C.ABN_PLASMA,
            sound = "gong"
          }
        )
      end
    end
  end
  if key == 'abn_set_mult' then
      if effect.card and effect.card ~= scored_card then juice_card(effect.card) end
      SMODS.Scoring_Parameters.mult:modify(amount - mult)
      if not effect.remove_default_message then
        card_eval_status_text(effect.message_card or effect.juice_card or scored_card or effect.card or effect.focus, 'jokers', nil, percent, nil, {message = localize{type='variable',key='a_abn_mult_equal',vars={amount},colour=G.C.MULT}})
      end
      return true
  end
  if key == 'abn_set_chips' then
      if effect.card and effect.card ~= scored_card then juice_card(effect.card) end
      SMODS.Scoring_Parameters.chips:modify(amount - hand_chips)
      if not effect.remove_default_message then
        card_eval_status_text(effect.message_card or effect.juice_card or scored_card or effect.card or effect.focus, 'jokers', nil, percent, nil, {message = localize{type='variable',key='a_abn_chips_equal',vars={amount},colour=G.C.CHIPS}})
      end
      return true
  end

  return abn_original_smods_calculate_effect(effect, scored_card, key, amount, from_edition)
end
--#endregion

ABN.enh_stickers_list = {
  "abn_stk_bonus",
  "abn_stk_mult",
  "abn_stk_wild",
  "abn_stk_glass",
  "abn_stk_steel",
  "abn_stk_stone",
  "abn_stk_gold",
  "abn_stk_lucky",
  "abn_stk_wallpaper",
  "abn_stk_reinforcement",
  "abn_stk_kinship",
  "abn_stk_zen",
  "abn_stk_ocean",
  "abn_stk_mountain",
  "abn_stk_teatag",
  "abn_stk_teastain",
  "abn_stk_polkadot",
  "abn_stk_petroleum",
  "abn_stk_oilfire",
  "abn_stk_fossil",
  "abn_stk_mercurial",
  "abn_stk_hot_iron",
  "abn_stk_infra",
  "abn_stk_hazard",
  --"abn_stk_contagion_seal", --while this is technically an enhancement, it will not count an "enhancement sticker" so that it wont remove nor get removed by enh stickers.
  "abn_stk_contagion_bonus",
  "abn_stk_contagion_mult",
  "abn_stk_monitor",
  "abn_stk_monitor_spades",
  "abn_stk_monitor_clubs",
  "abn_stk_monitor_diamonds",
  "abn_stk_monitor_hearts",
  "abn_stk_cotton",
  "abn_stk_sew",
  "abn_stk_darkner",
  "abn_stk_lightner",
  "abn_stk_kintsugi",
  "abn_stk_first_aid",
  "abn_stk_plank",
  "abn_stk_flux",
  "abn_stk_discontinued",
  "abn_stk_tile",
  "abn_stk_papermache",
}

-- please extend so that we can use
ABN.maps_enhancement_to_sticker = {
  -- Vanilla
  ["m_bonus"] = { mod = "Vanilla", sticker = "abn_stk_bonus" },
  ["m_mult"] = { mod = "Vanilla", sticker = "abn_stk_mult" },
  ["m_wild"] = { mod = "Vanilla", sticker = "abn_stk_wild" },
  ["m_glass"] = { mod = "Vanilla", sticker = "abn_stk_glass" },
  ["m_steel"] = { mod = "Vanilla", sticker = "abn_stk_steel" },
  ["m_stone"] = { mod = "Vanilla", sticker = "abn_stk_stone" },
  ["m_gold"] = { mod = "Vanilla", sticker = "abn_stk_gold" },
  ["m_lucky"] = { mod = "Vanilla", sticker = "abn_stk_lucky" },

  -- Abandonia
  ["m_abn_wallpaper"] = { mod = "Abandonia", sticker = "abn_stk_wallpaper" },
  ["m_abn_reinforcement"] = { mod = "Abandonia", sticker = "abn_stk_reinforcement" },
  ["m_abn_kinship"] = { mod = "Abandonia", sticker = "abn_stk_kinship" },
  ["m_abn_zen"] = { mod = "Abandonia", sticker = "abn_stk_zen" },
  ["m_abn_ocean"] = { mod = "Abandonia", sticker = "abn_stk_ocean" },
  ["m_abn_mountain"] = { mod = "Abandonia", sticker = "abn_stk_mountain" },
  ["m_abn_teatag"] = { mod = "Abandonia", sticker = "abn_stk_teatag" },
  ["m_abn_teastain"] = { mod = "Abandonia", sticker = "abn_stk_teastain" },
  ["m_abn_polkadot"] = { mod = "Abandonia", sticker = "abn_stk_polkadot" },
  ["m_abn_petroleum"] = { mod = "Abandonia", sticker = "abn_stk_petroleum" },
  ["m_abn_oilfire"] = { mod = "Abandonia", sticker = "abn_stk_oilfire" },
  ["m_abn_fossil"] = { mod = "Abandonia", sticker = "abn_stk_fossil" },
  ["m_abn_mercurial"] = { mod = "Abandonia", sticker = "abn_stk_mercurial" },
  ["m_abn_hot_iron"] = { mod = "Abandonia", sticker = "abn_stk_hot_iron" },
  ["m_abn_infra"] = { mod = "Abandonia", sticker = "abn_stk_infra" },
  ["m_abn_hazard"] = { mod = "Abandonia", sticker = "abn_stk_hazard" },
  ["m_abn_contagion_seal"] = { mod = "Abandonia", sticker = "abn_stk_contagion_seal" },
  ["m_abn_contagion_bonus"] = { mod = "Abandonia", sticker = "abn_stk_contagion_bonus" },
  ["m_abn_contagion_mult"] = { mod = "Abandonia", sticker = "abn_stk_contagion_mult" },
  ["m_abn_monitor"] = { mod = "Abandonia", sticker = "abn_stk_monitor" },
  ["m_abn_monitor_spades"] = { mod = "Abandonia", sticker = "abn_stk_monitor_spades" },
  ["m_abn_monitor_clubs"] = { mod = "Abandonia", sticker = "abn_stk_monitor_clubs" },
  ["m_abn_monitor_diamonds"] = { mod = "Abandonia", sticker = "abn_stk_monitor_diamonds" },
  ["m_abn_monitor_hearts"] = { mod = "Abandonia", sticker = "abn_stk_monitor_hearts" },
  ["m_abn_cotton"] = { mod = "Abandonia", sticker = "abn_stk_cotton" },
  ["m_abn_sew"] = { mod = "Abandonia", sticker = "abn_stk_sew" },
  ["m_abn_darkner"] = { mod = "Abandonia", sticker = "abn_stk_darkner" },
  ["m_abn_lightner"] = { mod = "Abandonia", sticker = "abn_stk_lightner" },
  ["m_abn_kintsugi"] = { mod = "Abandonia", sticker = "abn_stk_kintsugi" },
  ["m_abn_first_aid"] = { mod = "Abandonia", sticker = "abn_stk_first_aid" },
  ["m_abn_plank"] = { mod = "Abandonia", sticker = "abn_stk_plank" },
  ["m_abn_flux"] = { mod = "Abandonia", sticker = "abn_stk_flux" },
  ["m_abn_discontinued"] = { mod = "Abandonia", sticker = "abn_stk_discontinued" },
  ["m_abn_tile"] = { mod = "Abandonia", sticker = "abn_stk_tile" },
  ["m_abn_papermache"] = { mod = "Abandonia", sticker = "abn_stk_papermache" },
}

--- Lookup between enhs and equivalent stickers, reversible :)
--- @param key string enhancement key ("m_bonus") or a sticker key ("abn_stk_bonus").
--- @return table|nil  { mod = "...", sticker = "...", enhancement = "..." } or nil
function ABN.get_enh_sticker(key)
  if not key or not ABN.maps_enhancement_to_sticker then return nil end

  local data = ABN.maps_enhancement_to_sticker[key]
  if data then
    return {
      mod = data.mod,
      sticker = data.sticker,
      enhancement = key,
    }
  end

  for enh, info in pairs(ABN.maps_enhancement_to_sticker) do
    if info.sticker == key then
      return {
        mod = info.mod,
        sticker = info.sticker,
        enhancement = enh,
      }
    end
  end

  return nil
end

--- Returns the sticker key if Joker has enhancement sticker
--- @param card table e.g. joker you want to check
--- @return string|nil "abn_stk_darkner" or nil if none
function ABN.get_joker_enh(card)
  for _, key in ipairs(ABN.enh_stickers_list) do
    if card.ability and card.ability[key] then return key end
  end
  return nil
end

--- Returns true if joker has sticker
--- @param card table e.g. joker you want to check
--- @param key table specific sticker
--- @return boolean
function ABN.has_sticker(card, key)
  if card.ability and card.ability[key] then return true end
  return false
end

function ABN.is_prime(num)
  if num <= 0 then
    return false
  elseif num == 1 then
    return true
  end

  for x = num - 1, 2, -1 do
    if (((num % x) == 0) and x > 1) then
      return false
    end
  end

  return true
end

ABN.table_contains = function(table, element)
  for _, value in pairs(table) do
    if value == element then
      return true
    end
  end
  return false
end

ABN.count_unique = function(area, type)
  local cards = {}

  if type == "suit" then
    for _, v in ipairs(area) do
      cards[v.base.suit] = true
    end
  end

  if type == "rank" then
    for _, v in ipairs(area) do
      cards[v.base.value] = true
    end
  end

  local unique = 0
  for _ in pairs(cards) do
    unique = unique + 1
  end

  return unique
end

ABN.create_random_tag = function(card, seed)
  seed = seed or "abn_seed"
  local tag_pool = get_current_pool('Tag')
  local selected_tag = pseudorandom_element(tag_pool, seed)
  local it = 1
  while selected_tag == 'UNAVAILABLE' do
    it = it + 1
    selected_tag = pseudorandom_element(tag_pool, seed .. it)
  end

  if card then
    SMODS.calculate_effect({ message = localize("k_abn_plus_tag_ex") }, card)
  end

  G.E_MANAGER:add_event(Event({
    func = (function()
      add_tag(Tag(selected_tag, false, 'Small'))
      return true
    end)
  }))
end

ABN.is_modded_rank = function(card)
  if not card.base or SMODS.has_no_rank(card) then return false end
  if SMODS.Ranks[card.base.value] and SMODS.Ranks[card.base.value].mod and SMODS.Ranks[card.base.value].mod.id then
    return true
  end
end

ABN.is_modded_suit = function(card)
  if not card.base or SMODS.has_no_suit(card) then return false end
  if SMODS.Suits[card.base.suit] and SMODS.Suits[card.base.suit].mod and SMODS.Suits[card.base.suit].mod.id then
    return true
  end
end

ABN.is_modded_hand = function(handname)
	return SMODS.PokerHands[handname] and SMODS.PokerHands[handname].original_mod
end

ABN.is_modded_rarity = function(rarity)
	return SMODS.Rarities[rarity] and SMODS.Rarities[rarity].original_mod
end

ABN.is_vanilla_enh = function(enh_key)
  local vanilla = false
  local data = enh_key and ABN.get_enh_sticker(enh_key)

  if data and data.mod == "Vanilla" then
    vanilla = data
  end

  if vanilla then
    return true
  end
end

ABN.has_vanilla_enh = function(card)
	if not card or not card.ability then return false end
	if card.playing_card then
		for key in pairs(SMODS.get_enhancements(card) or {}) do
			if not G.P_CENTERS[key].original_mod then
				return true
			end
		end
		return false
	else
		return card.ability.abn_stk_mult or card.ability.abn_stk_bonus or card.ability.abn_stk_gold or card.ability.abn_stk_steel or card.ability.abn_stk_glass or card.ability.abn_stk_stone or card.ability.abn_stk_lucky
	end
end

ABN.get_unique_played_poker_hands = function()
  local played = 0
  for i, v in pairs(G.GAME.hands) do
    if v.played > 0 then played = played + 1 end
  end
  return played
end

-- huge thanks to All in Jest for the function :D // this may need some kind of checking since it doesnt work with dynatext stuff

function ABN.retrieve_joker_text(joker, descip, name, colours_only)
  local colours = {}
  local function get_colours(s)
    if type(s) == "string" then
      for v in string.gmatch(s, "{C:([^}]+)}") do
        colours[#colours + 1] = v
      end
    end
  end
  if colours_only then
    local loc = G.localization.descriptions["Joker"][joker.config.center.key]
    if loc then
      local function scan(node)
        if type(node) == "string" then
          get_colours(node)
        elseif type(node) == "table" then
          for _, n in ipairs(node) do
            scan(n)
          end
        end
      end
      if loc.text then scan(loc.text) end
    end
    return colours
  end

  local function get_text(main)
    local text = ""
    if type(main) == "string" then
      text = text .. main
      return text
    end
    for i = 1, #main do
      if type(main[i]) == "string" then
        text = text .. main[i]
      elseif main[i].config and main[i].config.text and type(main[i].config.text) == "string" then
        text = text .. main[i].config.text

        -- Parses any Dynatext objects
      elseif
      main[i].config
      and main[i].config.object
      and main[i].config.object.config
      and type(main[i].config.object.config) == "table"
      and main[i].config.object.config.string
      then
        local options = main[i].config.object.config.string
        local random_element = main[i].config.object.config.random_element
        local chosen_option = nil
        if random_element then
          chosen_option = options[pseudorandom("aij_retrieve_joker_text", 1, #options)]
        else
          chosen_option = options[math.floor(
            (G.TIMERS.REAL or pseudorandom("aij_retrieve_joker_text", 1, 60))
            * love.timer.getFPS()
            % #options
          ) + 1]
        end
        if type(chosen_option) == "table" then
          text = text .. chosen_option.string or get_text(chosen_option)
        else
          text = text .. chosen_option
        end
      elseif type(main[i]) == "table" then
        -- Parses any text in XMult/XChip/similar blocks
        if main[i].nodes and type(main[i].nodes) == "table" then
          text = text .. " "
          text = text .. get_text(main[i].nodes)
        else
          text = text .. " "
          text = text .. get_text(main[i])
        end
      end
    end
    return text
  end
  local text = ""
  if name and descip and G.localization.descriptions["Joker"][joker.key or joker] then
    local main = G.localization.descriptions["Joker"][joker.key or joker].name
    text = text .. get_text(main)
    if text and type(text) == "string" then
      text = string.gsub(text, "{.-}", "")
    end
  elseif descip and G.localization.descriptions["Joker"][joker.key or joker] then
    local main = G.localization.descriptions["Joker"][joker.key or joker].text
    text = text .. get_text(main)
    if text and type(text) == "string" then
      text = string.gsub(text, "{.-}", "")
    end
  else
    if joker.generate_UIBox_ability_table then
      if not joker.ability_UIBox_table then -- Removing this check causes memory leaks
        -- Safely resolve center object across standard and modified cards
        local center = (joker.config and joker.config.center) or joker.center
        if center then
          local other_vars, _, _ = joker:generate_UIBox_ability_table(true)
          joker.ability_UIBox_table = generate_card_ui(center, nil, other_vars)
          text = ABN.retrieve_joker_text(joker)
        end
      end
      if joker.ability_UIBox_table then
        local main = joker.ability_UIBox_table.main
        if main then
          text = text .. get_text(main)
        end
        local multi_box = joker.ability_UIBox_table.multi_box
        if multi_box then
          text = text .. " "
          text = text .. get_text(multi_box)
        end
      end
    end
  end
  return text
end

--Spawn either a normal boss, or a showdown boss, without a win ante check
function ABN.new_vanilla_boss(showdown)
	local eligible_bosses = {}

    local boss_already_chosen = function(key)
        for _, k in pairs(G.GAME.round_resets.blind_choices) do
            if k == key then return true end
        end
    end

    for k, v in pairs(G.P_BLINDS) do
        if v.boss and (v.boss.showdown or false) == (showdown or false) then
            local res, options = SMODS.add_to_pool(v)
            options = options or {}
            if not boss_already_chosen(k) and ((v.boss.min or G.GAME.round_resets.ante) <= math.max(1, G.GAME.round_resets.ante)) and ((v.boss.max or G.GAME.round_resets.ante) >= G.GAME.round_resets.ante) then
                eligible_bosses[k] = res and true or nil
            end
        end
    end
    for k, v in pairs(G.GAME.banned_keys) do
        if eligible_bosses[k] then eligible_bosses[k] = nil end
    end

	local min_use = 100
    for k, v in pairs(G.GAME.bosses_used.boss or G.GAME.bosses_used) do
        if eligible_bosses[k] then
            eligible_bosses[k] = v
            if eligible_bosses[k] <= min_use then 
                min_use = eligible_bosses[k]
            end
        end
    end
    local final_pool = {}
    for k, v in pairs(eligible_bosses) do
        if eligible_bosses[k] then
            if eligible_bosses[k] > min_use and not G.P_BLINDS[k].boss.allow_duplicates then 
                eligible_bosses[k] = nil
            else
                final_pool[#final_pool + 1] = k
            end
        end
    end

    local output = {}
    for k, _ in pairs(eligible_bosses) do
        output[#output + 1] = k
    end
    
	local ret_boss = pseudorandom_element(output, pseudoseed("boss"))
	SMODS.add_boss_to_used_table(ret_boss, "boss")
    return ret_boss
end

-- Iterate recursively through the entire contents of a UI Definition
-- in order to edit or add onto specific regions
-- In the callback, you may 'return true' to end iteration early
-- This function has no return value otherwise; the callback should be used to edit a table you already have.
function ABN.iterate_edit_ui(nodes, callback)
	if not nodes or not callback then return end
	if nodes.nodes then nodes = nodes.nodes end
	for _, node in ipairs(nodes) do
		if callback(node, nodes) then return true end
		if node.nodes then
			if ABN.iterate_edit_ui(node.nodes, callback) then return true end
		end
	end
end

function ABN.gate(min, num, max)
	return math.max(min, math.min(num, max))
end

function ABN.int_gate(min, num, max)
	num = math.floor(num + 0.5)
	return ABN.gate(min, num, max)
end

function ABN.all_jokers(callback)
	local r = nil
	if not callback then r = {} end
	for _, area in ipairs(SMODS.get_card_areas("jokers")) do
		for index, card in ipairs(area.cards) do
			if card.ability and card.ability.set == "Joker" then
				if r then
					table.insert(r, card)
				else
					local ret = callback(card, area, index)
					if ret then return ret end
				end
			end
		end
	end
	return r
end

local ref_shatter = Card.shatter
function Card:shatter(args)
	local ret = ref_shatter(self, args)
	if ret ~= false then
		self.abn_being_destroyed = true
	end
	return ret
end
local ref_dissolve = Card.start_dissolve
function Card:start_dissolve(dissolve_colours, silent, dissolve_time_fac, no_juice)
	local ret = ref_dissolve(self, args)
	if ret ~= false then
		self.abn_being_destroyed = true
	end
	return ret
end

function ABN.count_jokers(filter)
	local count = 0
	for _, area in ipairs(SMODS.get_card_areas("jokers")) do
		for index, card in ipairs(area.cards) do
			if card.ability and card.ability.set == "Joker" and not card.abn_being_destroyed and (not filter or filter(card, area, index)) then
				count = count + 1
			end
		end
	end
	return count
end

function ABN.highlighted_jokers(filter)
	local jokers = {}
	for _, area in ipairs(SMODS.get_card_areas("jokers")) do
		for index, card in ipairs(area.highlighted) do
			if card.ability and card.ability.set == "Joker" and not card.abn_being_destroyed and (not filter or filter(card, area, index)) then
				table.insert(jokers, card)
			end
		end
	end
	return jokers
end

function ABN.get_leftmost_joker(joker_slots_only)
	if joker_slots_only then return G.jokers and G.jokers.cards and G.jokers.cards[1] end
	return ABN.all_jokers(function(joker) return joker end)
end

function ABN.get_rightmost_joker(joker_slots_only)
	if joker_slots_only then return G.jokers and G.jokers.cards and G.jokers.cards[#G.jokers.cards] end
	local joker = nil
	ABN.all_jokers(function(j)
		joker = j
	end)
	return joker
end

function ABN.area_has_space(cardarea, args)
	args = args or {}
	local limit = cardarea.config.card_limit
	local cards = #cardarea.cards
	local margin = args.margin or 0
	for _, card in ipairs(args.cards_to_remove or {}) do
		limit = limit - (card.ability.card_limit or 0)
		cards = cards - 1 - (card.ability.extra_slots_used or 0)
	end
	for _, card in ipairs(args.cards_to_add or {}) do
		limit = limit + (card.ability.card_limit or 0)
		cards = cards + 1 + (card.ability.extra_slots_used or 0)
	end
	return limit - cards >= (margin or 1)
end

function ABN.suit_shade_tooltip(shade)
	assert(shade == "light" or shade == "dark")
	local suits, suit_map = {}, {}
	if G.GAME and G.playing_cards and #G.playing_cards > 0 then
		for _, card in ipairs(G.playing_cards) do
			if not SMODS.has_no_suit(card) and SMODS.Suits[card.base.suit].shade == shade then
				suit_map[card.base.suit] = true
			end
		end
	end
	if not next(suit_map) then
		if shade == "light" then
			suit_map.Hearts = true
			suit_map.Diamonds = true
		else
			suit_map.Clubs = true
			suit_map.Spades = true
		end
	end
	for suit in pairs(suit_map) do
		table.insert(suits, suit)
	end
	local lines = #suits <= 3 and 1 or math.ceil(math.sqrt(#suits))
	local suits_per_line = math.ceil(#suits / lines)
	local nodes = {}
	local scale = 0.3
	local suits_in_current_line = 0
	for i, suit in ipairs(suits) do
		local node = nodes[#nodes]
		if not node or suits_in_current_line >= suits_per_line then
			node = {n = G.UIT.R, config = {align = "cm"}, nodes = {}}
			table.insert(nodes, node)
			suits_in_current_line = 0
		end
		table.insert(node.nodes, {n = G.UIT.T, config = {text = localize(suit, "suits_plural"), colour = G.C.SUITS[suit], scale = scale}})
		suits_in_current_line = suits_in_current_line + 1
		if i < #suits then
			table.insert(node.nodes, {n = G.UIT.T, config = {text = ',', colour = G.C.UI.TEXT_DARK, scale = scale}})
			if suits_in_current_line < suits_per_line then
				table.insert(node.nodes, {n = G.UIT.T, config = {text = ' ', scale = scale}})
			end
		end
	end
	return {set = "Other", key = "abn_"..shade.."_suit", vars = {elements = {{n = G.UIT.C, config = {align = "cm"}, nodes = nodes}}}}
end

function ABN.joker_say_stuff(joker, key, n)
	if joker.abn_talking then return false end
	joker.abn_talking = true
	if not joker.children.abn_speech_bubble then
		joker.children.abn_speech_bubble = UIBox{
			definition = G.UIDEF.speech_bubble(key, {quip = true}),
			config = {align = "bm", offset = {x = 0, y = 0}, parent = joker}
		}
		joker.children.abn_speech_bubble:set_role{
			role_type = 'Minor',
			xy_bond = 'Weak',
			r_bond = 'Strong',
			major = joker,
		}
		joker.children.abn_speech_bubble.states.visible = false
	end
	local i = 0
	joker.abn_event = function()
		return Event({
			trigger = 'after',
			delay = 0.13 * G.SETTINGS.GAMESPEED,
			blockable = false,
			blocking = false,
			func = function()
				if joker.children.abn_speech_bubble then joker.children.abn_speech_bubble.states.visible = true end
				i = i + 1
				--For timing purposes, allow an extra silent iteration before speech bubble disappears
				if i > n then
					if joker.children.abn_speech_bubble then
						joker.children.abn_speech_bubble:remove()
						joker.children.abn_speech_bubble = nil
					end
					joker.abn_talking = false
				else
					if i <= math.floor(n/3 + 0.5) and i % 2 == 0 then joker:juice_up() end
					play_sound("voice"..math.random(1, 11), (math.random()*0.2+1), 0.5)
					G.E_MANAGER:add_event(joker.abn_event())
				end
				return true
			end
		})
	end
	G.E_MANAGER:add_event(joker.abn_event())
	return true
end
