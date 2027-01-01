SMODS.PokerHandPart { -- Spectrum Part - Copied from SpectrumFramework who got it from Bunco who got it from SixSuits
  key = 'spectrum',
  func = function(hand)
    if #hand < 5 then return {} end
    local suits = {}

    for k, _ in pairs(SMODS.Suits) do
      suits[k] = 0
    end

    for _, card in ipairs(hand) do
      if not SMODS.has_any_suit(card) then
        for suit, count in pairs(suits) do
          if card:is_suit(suit, nil, true) and count == 0 then
            suits[suit] = count + 1
            break
          end
        end
      end
    end

    for _, card in ipairs(hand) do
      if SMODS.has_any_suit(card) then
        for suit, count in pairs(suits) do
          if card:is_suit(suit, nil, true) and count == 0 then
            suits[suit] = count + 1
            break
          end
        end
      end
    end

    local unique_suits = 0

    for _, v in pairs(suits) do
      if v > 0 then unique_suits = unique_suits + 1 end
    end
    return (unique_suits >= 5) and { hand } or {}
  end
}

--#region
--[[
TODO: Need to make these not appear if you have paperback BUT still have all the jokers working,
perhaps make a function ABN.contains_spectrum() or ABN.is_spectrum_hand(hand)?
]]
--if not next(SMODS.find_mod('Paperback')) then
SMODS.PokerHand { -- Spectrum (Copied from Paperback who referenced it from SixSuits, thanks!)
  key = 'Spectrum',
  visible = false,
  chips = 50,
  mult = 6,
  l_chips = 20,
  l_mult = 2,
  example = {
    { 'S_2', true },
    { 'D_7', true },
    { 'C_3', true },
    { 'H_5', true, enhancement = "m_wild" },
    { 'H_K', true },
  },

  evaluate = function(parts)
    return parts.abn_spectrum
  end
}
SMODS.PokerHand { -- Straight Spectrum (Copied from Paperback who referenced it from SixSuits, thanks!)
  key = 'Straight Spectrum',
  visible = false,
  chips = 120,
  mult = 10,
  l_chips = 45,
  l_mult = 4,
  example = {
    { 'S_Q', true },
    { 'H_J', true, enhancement = "m_wild" },
    { 'C_T', true },
    { 'D_9', true },
    { 'H_8', true }
  },

  evaluate = function(parts)
    if not next(parts.abn_spectrum) or not next(parts._straight) then return {} end
    return { SMODS.merge_lists(parts.abn_spectrum, parts._straight) }
  end,

  modify_display_text = function(self, _cards, scoring_hand)
    local royal = true
    for j = 1, #scoring_hand do
      local rank = not SMODS.has_no_rank(scoring_hand[j]) and SMODS.Ranks[scoring_hand[j].base.value]
      royal = rank and royal and (rank.key == 'Ace' or rank.key == '10' or rank.face)
    end

    if royal then
      return self.key .. ' (Royal)'
    end
  end
}

SMODS.PokerHand { -- Spectrum House (Copied from Paperback who referenced it from SixSuits, thanks!)
  key = 'Spectrum House',
  above_hand = 'Flush House',
  visible = false,
  chips = 150,
  mult = 15,
  l_chips = 40,
  l_mult = 4,
  example = {
    { 'S_Q', true },
    { 'S_Q', true, enhancement = "m_wild" },
    { 'C_Q', true },
    { 'D_8', true },
    { 'H_8', true }
  },

  evaluate = function(parts)
    if #parts._3 < 1 or #parts._2 < 2 or not next(parts.abn_spectrum) then return {} end
    return { SMODS.merge_lists(parts._all_pairs, parts.abn_spectrum) }
  end
}

SMODS.PokerHand { -- Spectrum Five (Copied from Paperback who referenced it from SixSuits, thanks!)
  key = 'Spectrum Five',
  above_hand = 'Flush Five',
  visible = false,
  chips = 180,
  mult = 18,
  l_chips = 55,
  l_mult = 3,
  example = {
    { 'S_7', true },
    { 'D_7', true },
    { 'H_7', true, enhancement = "m_wild" },
    { 'H_7', true },
    { 'C_7', true }
  },

  evaluate = function(parts)
    if not next(parts._5) or not next(parts.abn_spectrum) then return {} end
    return { SMODS.merge_lists(parts._5, parts.abn_spectrum) }
  end
}
--end
--#endregion

SMODS.PokerHand {
  key = '6oak',
  mult = 16,
  chips = 160,
  l_chips = 35,
  l_mult = 3,
  visible = false,
  above_hand = 'Five of a Kind',
  example = {

    { 'S_A', true },
    { 'D_A', true },
    { 'C_A', true },
    { 'H_A', true },
    { 'S_A', true },
    { 'D_A', true }

  },
  evaluate = function(parts, hand)
    return get_X_same(6, hand)
  end
}

SMODS.PokerHand {
  key = 'double_triple',
  mult = 6,
  chips = 60,
  l_mult = 4,
  l_chips = 40,
  visible = false,
  example = {
    { 'H_Q', true },
    { 'C_Q', true },
    { 'D_Q', true },
    { 'H_7', true },
    { 'D_7', true },
    { 'S_7', true },
  },
  evaluate = function(parts, hand)
    return #parts._3 >= 2 and parts._all_pairs or {}
  end
}

SMODS.PokerHand {
  key = 'triple_pair',
  mult = 3,
  chips = 20,
  l_mult = 2,
  l_chips = 20,
  visible = false,
  above_hand = 'Two Pair',
  example = {
    { 'H_Q', true },
    { 'C_Q', true },
    { 'D_6', true },
    { 'H_6', true },
    { 'D_7', true },
    { 'S_7', true },
  },
  evaluate = function(parts, hand)
    if #hand == 6 then
      if #parts._2 < 3 then
        return {}
      end
      return parts._all_pairs
    end
  end
}

SMODS.PokerHand { -- Spectrum Six
  key = 'Spectrum Six',
  above_hand = 'Spectrum Five',
  visible = false,
  chips = 180,
  mult = 18,
  l_chips = 55,
  l_mult = 3,
  example = {
    { 'S_7', true },
    { 'D_7', true },
    { 'abn_SN_7', true },
    { 'H_7', true },
    { 'C_7', true },
    { 'H_7', true, enhancement = "m_wild" },
  },

  evaluate = function(parts, hand)
    if not next(get_X_same(6, hand)) or not next(parts.abn_spectrum) then return {} end
    return { SMODS.merge_lists(get_X_same(6, hand), parts.abn_spectrum) }
  end
}

SMODS.PokerHand { -- Specflush
  key = 'Specflush',
  visible = false,
  chips = 75,
  mult = 10,
  l_chips = 35,
  l_mult = 5,
  example = {
    { 'S_2', true },
    { 'D_5', true, enhancement = "m_wild" },
    { 'H_J', true, enhancement = "m_wild" },
    { 'S_A', true, enhancement = "m_wild" },
    { 'C_8', true, enhancement = "m_wild" },
  },
  evaluate = function(parts)
    if not next(parts.abn_spectrum) or not next(parts._flush) then return {} end
    return { SMODS.merge_lists(parts.abn_spectrum, parts._flush) }
  end,
}

SMODS.PokerHand { -- Straight Specflush
  key = 'Straight Specflush',
  visible = false,
  chips = 130,
  mult = 11,
  l_chips = 40,
  l_mult = 5,
  example = {
    { 'S_A', true },
    { 'H_2', true, enhancement = "m_wild" },
    { 'H_3', true, enhancement = "m_wild" },
    { 'C_4', true, enhancement = "m_wild" },
    { 'C_5', true, enhancement = "m_wild" },
  },
  evaluate = function(parts)
    if not next(parts.abn_spectrum) or not next(parts._flush) or not next(parts._straight) then return {} end
    return { SMODS.merge_lists(parts.abn_spectrum, parts._flush, parts._straight) }
  end,
}

SMODS.PokerHand { -- Specflush House
  key = 'Specflush House',
  visible = false,
  chips = 175,
  mult = 15,
  l_chips = 70,
  l_mult = 5,
  example = {
    { 'S_A', true },
    { 'C_A', true, enhancement = "m_wild" },
    { 'C_A', true, enhancement = "m_wild" },
    { 'C_5', true, enhancement = "m_wild" },
    { 'D_5', true, enhancement = "m_wild" },
  },
  evaluate = function(parts)
    if #parts._3 < 1 or #parts._2 < 2 or not next(parts.abn_spectrum) or not next(parts._flush) then return {} end
    return { SMODS.merge_lists(parts.abn_spectrum, parts._flush, parts._all_pairs) }
  end,
}

SMODS.PokerHand { -- Specflush Five
  key = 'Specflush Five',
  visible = false,
  chips = 190,
  mult = 19,
  l_chips = 80,
  l_mult = 5,
  example = {
    { 'S_8', true },
    { 'D_8', true, enhancement = "m_wild" },
    { 'H_8', true, enhancement = "m_wild" },
    { 'H_8', true, enhancement = "m_wild" },
    { 'C_8', true, enhancement = "m_wild" },
  },
  evaluate = function(parts)
    if not next(parts._5) or not next(parts.abn_spectrum) or not next(parts._flush) then return {} end
    return { SMODS.merge_lists(parts.abn_spectrum, parts._flush, parts._5) }
  end,
}

SMODS.PokerHand {
  key = 'Specflush Six',
  visible = false,
  chips = 200,
  mult = 20,
  l_chips = 80,
  l_mult = 5,
  example = {
    { 'S_8', true },
    { 'D_8', true, enhancement = "m_wild" },
    { 'H_8', true, enhancement = "m_wild" },
    { 'H_8', true, enhancement = "m_wild" },
    { 'C_8', true, enhancement = "m_wild" },
    { 'S_8', true, enhancement = "m_wild" },
  },
  evaluate = function(parts, hand)
    local six_oak = get_X_same(6, hand)
    if #hand == 6 and next(six_oak) and next(parts.abn_spectrum) and next(parts._flush) then
      return { SMODS.merge_lists(six_oak, parts.abn_spectrum, parts._flush) }
    end
  end
}

SMODS.PokerHand {
  key = 'Abyss',
  visible = false,
  chips = 38,
  mult = 4,
  l_chips = 20,
  l_mult = 2,
  example = {
    { 'abn_SUI_2', true },
    { 'abn_SUI_7', true },
    { 'abn_SUI_3', true },
    { 'abn_SUI_5', true },
    { 'abn_SUI_K', true },
  },
  evaluate = function(parts, hand)
    if #hand < 5 then return {} end
    local suitless_count = 0
    local suitless_cards = {}

    for _, card in ipairs(hand) do
      if SMODS.has_no_suit(card) then
        suitless_count = suitless_count + 1
        table.insert(suitless_cards, card)
      end
    end

    if suitless_count >= 5 then
      return { suitless_cards }
    end

    return {}
  end
}

SMODS.PokerHand {
  key = 'Haunted Mansion',
  visible = false,
  chips = 75,
  mult = 6,
  l_chips = 30,
  l_mult = 2,
  example = {
    { 'S_Q', true },
    { 'D_Q', true },
    { 'C_Q', true },
    { 'abn_SUI_7', true },
    { 'abn_SUI_7', true },
    { 'abn_SUI_7', true },
  },
  evaluate = function(parts, hand)
    if #hand < 6 then return {} end
    local suit_cards = {}
    local suitless_cards = {}

    for _, card in ipairs(hand) do
      if SMODS.has_no_suit(card) then
        table.insert(suitless_cards, card)
      else
        table.insert(suit_cards, card)
      end
    end

    if #suit_cards >= 3 and #suitless_cards >= 3 then
      local three_suits = get_X_same(3, suit_cards)
      local three_suitless = get_X_same(3, suitless_cards)

      if next(three_suits) and next(three_suitless) then
        return { SMODS.merge_lists(three_suits, three_suitless) }
      end
    end
    return {}
  end
}


SMODS.PokerHand {
  key = 'Empty Throne',
  visible = false,
  chips = 120,
  mult = 9,
  l_chips = 40,
  l_mult = 4,
  example = {
    { 'abn_SUI_5', true },
    { 'abn_SUI_6', true },
    { 'abn_SUI_7', true },
    { 'abn_SUI_8', true },
    { 'abn_SUI_9', true },
  },
  evaluate = function(parts, hand)
    if #hand < 5 then return {} end
    local suitless_cards = {}

    for _, card in ipairs(hand) do
      if SMODS.has_no_suit(card) then
        table.insert(suitless_cards, card)
      end
    end

    if #suitless_cards < 5 then return {} end

    return get_straight(suitless_cards, SMODS.four_fingers('straight'), SMODS.shortcut(), SMODS.wrap_around_straight())
  end,
  modify_display_text = function(self, _cards, scoring_hand)
    local royal = true
    for j = 1, #scoring_hand do
      local rank = not SMODS.has_no_rank(scoring_hand[j]) and SMODS.Ranks[scoring_hand[j].base.value]
      royal = rank and royal and (rank.key == 'Ace' or rank.key == '10' or rank.face)
    end
    if royal then
      return self.key .. ' (Royal)'
    end
  end
}


SMODS.PokerHand {
  key = 'Void Space',
  visible = false,
  chips = 50,
  mult = 4,
  l_chips = 25,
  l_mult = 3,
  example = {
    { 'abn_SUI_2', true },
    { 'abn_SUI_5', true },
    { 'abn_SUI_3', true },
    { 'H_A', true, enhancement = "m_abn_polkadot" },
    { 'S_K', true, enhancement = "m_abn_petroleum" },
  },
  evaluate = function(parts, hand)
    if #hand < 5 then return {} end
    local rankless_cards = {}
    local suitless_cards = {}

    for _, card in ipairs(hand) do
      if SMODS.has_no_rank(card) then
        table.insert(rankless_cards, card)
      elseif SMODS.has_no_suit(card) then
        table.insert(suitless_cards, card)
      end
    end

    if #rankless_cards >= 2 and #suitless_cards >= 3 then
      return { SMODS.merge_lists({rankless_cards}, {suitless_cards}) }
    end
    return {}
  end
}

SMODS.PokerHand {
  key = 'Inverse Spectrum',
  visible = false,
  chips = 80,
  mult = 8,
  l_chips = 25,
  l_mult = 3,
  example = {
    { 'S_2', true },
    { 'D_7', true },
    { 'C_3', true },
    { 'H_5', true },
    { 'abn_SN_K', true },
    { 'abn_SUI_A', true },
  },
  evaluate = function(parts, hand)
    if #hand < 6 then return {} end
    if not next(parts.abn_spectrum) then return {} end

    local suitless_cards = {}
    for _, card in ipairs(hand) do
      if SMODS.has_no_suit(card) then
        table.insert(suitless_cards, card)
      end
    end

    if #suitless_cards >= 1 then
      return { hand }
    end
    return {}
  end
}

SMODS.PokerHand {
  key = 'Divider Conquered',
  visible = false,
  chips = 120,
  mult = 10,
  l_chips = 40,
  l_mult = 4,
  example = {
    { 'H_Q', true },
    { 'D_Q', true },
    { 'S_7', true },
    { 'C_7', true },
    { 'abn_SUI_3', true },
    { 'abn_SUI_5', true },
  },
  evaluate = function(parts, hand)
    if #hand < 6 then return {} end
    local light, dark, sl, wild, sl_wild = {}, {}, {}, {}, {}

    for _, card in ipairs(hand) do
      if SMODS.has_any_suit(card) and SMODS.has_no_suit(card) then
        table.insert(sl_wild, card)
      elseif SMODS.has_any_suit(card) then
        table.insert(wild, card)
      elseif SMODS.has_no_suit(card) then
        table.insert(sl, card)
      elseif ABN.is_light(card) then
        table.insert(light, card)
      else
        table.insert(dark, card)
      end
    end

    while #sl < 2 do
      if #sl_wild == 0 then return {} end
      table.insert(sl, table.remove(sl_wild, #sl_wild))
    end

    wild = SMODS.merge_lists({wild}, {sl_wild})

    for _, cate in ipairs({dark, light}) do
      while #cate < 2 do
        if #wild == 0 then return {} end
        table.insert(cate, table.remove(wild, #wild))
      end
    end

    return { hand }
  end
}

SMODS.PokerHand {
  key = 'Twilight Distillation',
  visible = false,
  chips = 200,
  mult = 16,
  l_chips = 45,
  l_mult = 4,
  example = {
    { 'H_5', true },
    { 'D_6', true },
    { 'S_7', true },
    { 'C_8', true },
    { 'abn_SUI_9', true },
    { 'abn_SUI_T', true },
  },
  evaluate = function(parts, hand)
    if not next(parts._straight) or #parts._straight[1] < 6 then return {} end
    local light, dark, sl, wild, sl_wild = {}, {}, {}, {}, {}

    for _, card in ipairs(parts._straight[1]) do
      if SMODS.has_any_suit(card) and SMODS.has_no_suit(card) then
        table.insert(sl_wild, card)
      elseif SMODS.has_any_suit(card) then
        table.insert(wild, card)
      elseif SMODS.has_no_suit(card) then
        table.insert(sl, card)
      elseif ABN.is_light(card) then
        table.insert(light, card)
      else
        table.insert(dark, card)
      end
    end

    while #sl < 2 do
      if #sl_wild == 0 then return {} end
      table.insert(sl, table.remove(sl_wild, #sl_wild))
    end

    wild = SMODS.merge_lists({wild}, {sl_wild})

    for _, cate in ipairs({dark, light}) do
      while #cate < 2 do
        if #wild == 0 then return {} end
        table.insert(cate, table.remove(wild, #wild))
      end
    end

    return parts._straight
  end,
}

SMODS.PokerHand {
  key = 'Flush Six',
  visible = false,
  chips = 200,
  mult = 18,
  l_chips = 80,
  l_mult = 5,
  example = {
    { 'S_8', true },
    { 'S_8', true },
    { 'S_8', true },
    { 'S_8', true },
    { 'S_8', true },
    { 'S_8', true },
  },
  evaluate = function(parts, hand)
    local six_oak = get_X_same(6, hand)
    if #hand == 6 and next(six_oak) and next(parts._flush) then
      return { SMODS.merge_lists(six_oak, parts._flush) }
    end
  end
}

SMODS.PokerHand {
  key = 'Mansion',
  visible = false,
  chips = 100,
  mult = 10,
  l_chips = 40,
  l_mult = 3,
  example = {
    { 'S_K', true },
    { 'S_K', true },
    { 'H_Q', true },
    { 'H_Q', true },
    { 'H_Q', true },
    { 'H_Q', true },
  },
  evaluate = function(parts, hand)
    if #parts._4 < 1 or #parts._2 < 2 then return {} end

    local four_cards = parts._4[1]
    local four_rank = four_cards[1]:get_id()

    local pair_cards = nil
    for _, pair in ipairs(parts._2) do
      if pair[1]:get_id() ~= four_rank then
        pair_cards = pair
        break
      end
    end

    if pair_cards then
      return { SMODS.merge_lists(parts._4, parts._2) }
    end

    return {}
  end
}

SMODS.PokerHand {
  key = 'Flush Mansion',
  visible = false,
  chips = 200,
  mult = 16,
  l_chips = 50,
  l_mult = 4,
  above_hand = 'Flush Five',
  example = {
    { 'D_7', true },
    { 'D_7', true },
    { 'D_7', true },
    { 'D_7', true },
    { 'D_4', true },
    { 'D_4', true },
  },
  evaluate = function(parts, hand)
    if #hand < 6 then return {} end
    if #parts._4 < 1 or #parts._2 < 2 then return {} end

    local four_cards = parts._4[1]
    local four_rank = four_cards[1]:get_id()

    local pair_cards = nil
    for _, pair in ipairs(parts._2) do
      if pair[1]:get_id() ~= four_rank then
        pair_cards = pair
        break
      end
    end

    if pair_cards then
      local candidate_cards = {}
      for _, c in ipairs(four_cards) do table.insert(candidate_cards, c) end
      for _, c in ipairs(pair_cards) do table.insert(candidate_cards, c) end

      local first_suit = candidate_cards[1].base.suit
      local is_all_same_suit = true

      for i = 1, #candidate_cards do
        if not candidate_cards[i]:is_suit(first_suit, nil, true) then
          is_all_same_suit = false
          break
        end
      end

      if is_all_same_suit then
        return { candidate_cards }
      end
    end

    return {}
  end
}

SMODS.PokerHand {
  key = 'Emperium Flush',
  visible = false,
  chips = 180,
  mult = 12,
  l_chips = 90,
  l_mult = 6,
  above_hand = 'Straight Flush',
  example = {
    { 'S_abn_14', true },
    { 'S_abn_13', true },
    { 'S_abn_12', true },
    { 'S_abn_11', true },
    { 'S_A', true },
  },
  evaluate = function(parts, hand)
    if #hand < 5 then return {} end
    if not next(parts._straight) or not next(parts._flush) then return {} end

    local straight_cards = parts._straight[1]

    local target_ranks = {
      SMODS.Ranks['abn_14'].id,
      SMODS.Ranks['abn_13'].id,
      SMODS.Ranks['abn_12'].id,
      SMODS.Ranks['abn_11'].id,
      SMODS.Ranks['Ace'].id,
    }

    local ranks = {}
    for _, card in ipairs(straight_cards) do
      ranks[card:get_id()] = true
    end

    for _, id in ipairs(target_ranks) do
      if not ranks[id] then
        return {}
      end
    end

    return { SMODS.merge_lists(parts._straight, parts._flush) }
  end,
}

SMODS.PokerHand {
  key = 'Royal Flush',
  visible = false,
  chips = 160,
  mult = 10,
  l_chips = 160,
  l_mult = 10,
  above_hand = 'Straight Flush',
  example = {
    { 'S_A', true },
    { 'S_K', true },
    { 'S_Q', true },
    { 'S_J', true },
    { 'S_T', true }
  },

  evaluate = function(parts, hand)
    if not next(parts._straight) or not next(parts._flush) then return {} end
    for j = 1, #hand do
      local rank = not SMODS.has_no_rank(hand[j]) and SMODS.Ranks[hand[j].base.value]
      if not rank or (rank.key ~= 'Ace' and rank.key ~= '10' and not rank.face) then return {} end
    end
    return { SMODS.merge_lists(parts._straight, parts._flush) }
  end
}

SMODS.PokerHand {
  key = 'Emperium Spectrum',
  visible = false,
  chips = 400,
  mult = 200,
  l_chips = 100,
  l_mult = 50,
  above_hand = 'Flush Five',
  example = {
    { 'S_abn_14', true },
    { 'H_abn_13', true },
    { 'D_abn_12', true },
    { 'C_abn_11', true },
    { 'abn_SN_A', true },
    { 'abn_TI_K', true },
  },
  evaluate = function(parts, hand)
    if #hand < 6 then return {} end

    local r_14 = SMODS.Ranks['abn_14'] and SMODS.Ranks['abn_14'].id
    local r_13 = SMODS.Ranks['abn_13'] and SMODS.Ranks['abn_13'].id
    local r_12 = SMODS.Ranks['abn_12'] and SMODS.Ranks['abn_12'].id
    local r_11 = SMODS.Ranks['abn_11'] and SMODS.Ranks['abn_11'].id
    local r_A  = SMODS.Ranks['Ace'] and SMODS.Ranks['Ace'].id
    local r_K  = SMODS.Ranks['King'] and SMODS.Ranks['King'].id

    local target_ranks = { r_14, r_13, r_12, r_11, r_A, r_K }

    local matched_cards = {}
    local rank_tracker = {}

    for _, card in ipairs(hand) do
      local id = card:get_id()
      for _, target_id in ipairs(target_ranks) do
        if target_id and id == target_id and not rank_tracker[id] then
          rank_tracker[id] = true
          table.insert(matched_cards, card)
          break
        end
      end
    end

    if #matched_cards < 6 then return {} end

    local suits_seen = {}
    for _, card in ipairs(matched_cards) do
      local suit = card.base.suit
      if suits_seen[suit] then
        return {}
      end
      suits_seen[suit] = true
    end

    return { matched_cards }
  end,
}

ABN.skeet_ranks = {
	["10"] = true,
	abn_11 = true,
	abn_12 = true,
	abn_13 = true,
	abn_14 = true
}

SMODS.PokerHand {
  key = 'Skeet Straight',
  visible = false,
  chips = 80,
  mult = 5,
  l_chips = 35,
  l_mult = 3,
  example = {
    { 'C_abn_14', true },
    { 'C_abn_13', true },
    { 'D_abn_12', true },
    { 'H_abn_11', true },
    { 'S_T', true }
  },

  evaluate = function(parts, hand)
    if not next(parts._straight) then return {} end
    for j = 1, #hand do
      local rank = not SMODS.has_no_rank(hand[j]) and SMODS.Ranks[hand[j].base.value]
      if not rank or not ABN.skeet_ranks[rank.key] then return {} end
    end
    return parts._straight
  end
}

SMODS.PokerHand {
  key = 'Skeet Flush',
  visible = false,
  chips = 140,
  mult = 9,
  l_chips = 45,
  l_mult = 4,
  example = {
    { 'C_abn_14', true },
    { 'C_abn_13', true },
    { 'C_abn_12', true },
    { 'C_abn_11', true },
    { 'C_T', true }
  },

  evaluate = function(parts, hand)
    if not next(parts._straight) or not next(parts._flush) then return {} end
    for j = 1, #hand do
      local rank = not SMODS.has_no_rank(hand[j]) and SMODS.Ranks[hand[j].base.value]
      if not rank or not ABN.skeet_ranks[rank.key] then return {} end
    end
    return {SMODS.merge_lists(parts._straight, parts._flush)}
  end
}

SMODS.PokerHand {
  key = 'Skeet Spectrum',
  visible = false,
  chips = 130,
  mult = 8,
  l_chips = 50,
  l_mult = 4,
  example = {
    { 'S_abn_14', true },
    { 'S_abn_13', true, enhancement = "m_wild" },
    { 'H_abn_12', true },
    { 'D_abn_11', true },
    { 'C_T', true }
  },

  evaluate = function(parts, hand)
    if not next(parts._straight) or not next(parts.abn_spectrum) then return {} end
    for j = 1, #hand do
      local rank = not SMODS.has_no_rank(hand[j]) and SMODS.Ranks[hand[j].base.value]
      if not rank or not ABN.skeet_ranks[rank.key] then return {} end
    end
    return {SMODS.merge_lists(parts._straight, parts.abn_spectrum)}
  end
}


-- Slate Hands

local function get_slate_cards(hand)
    local slate_cards = {}

    for _, card in ipairs(hand) do
        -- rankless by nature, but currently retaining rank and suit
        if ABN.is_rankless(card)
        and not SMODS.has_no_rank(card)
        and not SMODS.has_no_suit(card) then
            table.insert(slate_cards, card)
        end
    end

    return slate_cards
end


SMODS.PokerHand {
    key = 'Slate Flush',
    visible = false,
    chips = 100,
    mult = 8,
    l_chips = 50,
    l_mult = 6,

    example = {
        { 'S_2', true, enhancement = "m_abn_null_example_stone" },
        { 'S_5', true, enhancement = "m_abn_null_example_stone" },
        { 'S_7', true, enhancement = "m_abn_null_example_stone" },
        { 'S_J', true, enhancement = "m_abn_null_example_stone" },
        { 'S_K', true, enhancement = "m_abn_null_example_stone" },
    },

    evaluate = function(parts, hand)
        local cards = get_slate_cards(hand)
        if #cards < 5 then return {} end

        return get_flush(cards)
    end
}

SMODS.PokerHand {
    key = 'Slate Straight',
    visible = false,
    chips = 100,
    mult = 6,
    l_chips = 50,
    l_mult = 6,

    example = {
        { 'S_2', true, enhancement = "m_abn_null_example_stone" },
        { 'H_3', true, enhancement = "m_abn_null_example_stone" },
        { 'D_4', true, enhancement = "m_abn_null_example_stone" },
        { 'C_5', true, enhancement = "m_abn_null_example_stone" },
        { 'S_6', true, enhancement = "m_abn_null_example_stone" },
    },

    evaluate = function(parts, hand)
        local cards = get_slate_cards(hand)
        if #cards < 5 then return {} end

        return get_straight(
            cards,
            SMODS.four_fingers('straight'),
            SMODS.shortcut(),
            SMODS.wrap_around_straight()
        )
    end
}

SMODS.PokerHand {
    key = 'Slate House',
    visible = false,
    chips = 100,
    mult = 5,
    l_chips = 50,
    l_mult = 6,

    example = {
        { 'S_Q', true, enhancement = "m_abn_null_example_stone" },
        { 'H_Q', true, enhancement = "m_abn_null_example_stone" },
        { 'D_Q', true, enhancement = "m_abn_null_example_stone" },
        { 'C_8', true, enhancement = "m_abn_null_example_stone" },
        { 'S_8', true, enhancement = "m_abn_null_example_stone" },
    },

    evaluate = function(parts, hand)
        local cards = get_slate_cards(hand)
        if #cards < 5 then return {} end

        local threes = get_X_same(3, cards)
        local twos = get_X_same(2, cards)

        for _, three in ipairs(threes) do
            for _, two in ipairs(twos) do
                if three[1]:get_id() ~= two[1]:get_id() then
                    return { SMODS.merge_lists(threes, twos) }
                end
            end
        end

        return {}
    end
}

SMODS.PokerHand {
    key = 'Slate Straight Flush',
    visible = false,
    chips = 200,
    mult = 16,
    l_chips = 50,
    l_mult = 6,

    example = {
        { 'S_2', true, enhancement = "m_abn_null_example_stone" },
        { 'S_3', true, enhancement = "m_abn_null_example_stone" },
        { 'S_4', true, enhancement = "m_abn_null_example_stone" },
        { 'S_5', true, enhancement = "m_abn_null_example_stone" },
        { 'S_6', true, enhancement = "m_abn_null_example_stone" },
    },

    evaluate = function(parts, hand)
        local cards = get_slate_cards(hand)
        if #cards < 5 then return {} end

        local straight = get_straight(
            cards,
            SMODS.four_fingers('straight'),
            SMODS.shortcut(),
            SMODS.wrap_around_straight()
        )

        local flush = get_flush(cards)

        if not next(straight) or not next(flush) then
            return {}
        end

        return {
            SMODS.merge_lists(straight, flush)
        }
    end
}

SMODS.PokerHand {
    key = 'Slate Five of a Kind',
    visible = false,
    chips = 240,
    mult = 24,
    l_chips = 50,
    l_mult = 6,

    example = {
        { 'S_7', true, enhancement = "m_abn_null_example_stone" },
        { 'D_7', true, enhancement = "m_abn_null_example_stone" },
        { 'H_7', true, enhancement = "m_abn_null_example_stone" },
        { 'C_7', true, enhancement = "m_abn_null_example_stone" },
        { 'S_7', true, enhancement = "m_abn_null_example_stone" },
    },

    evaluate = function(parts, hand)
        local cards = get_slate_cards(hand)
        if #cards < 5 then return {} end

        return get_X_same(5, cards)
    end
}

SMODS.PokerHand {
    key = 'Slate Spectrum',
    visible = false,
    chips = 140,
    mult = 12,
    l_chips = 50,
    l_mult = 6,

    example = {
        { 'S_2', true, enhancement = "m_abn_null_example_stone" },
        { 'D_7', true, enhancement = "m_abn_null_example_stone" },
        { 'C_3', true, enhancement = "m_abn_null_example_stone" },
        { 'H_5', true, enhancement = "m_abn_null_example_stone" },
        { 'abn_TI_K', true, enhancement = "m_abn_null_example_stone" },
    },

    evaluate = function(parts, hand)
        local cards = get_slate_cards(hand)
        if #cards < 5 then return {} end

        local suits = {}

        for _, card in ipairs(cards) do
            local suit = card.base.suit

            if suits[suit] then
                return {}
            end

            suits[suit] = true
        end

        return { cards }
    end
}

SMODS.PokerHand {
    key = 'Slate Skeet Straight',
    visible = false,
    chips = 200,
    mult = 16,
    l_chips = 50,
    l_mult = 6,

    example = {
        { 'C_abn_14', true, enhancement = "m_abn_null_example_stone" },
        { 'C_abn_13', true, enhancement = "m_abn_null_example_stone" },
        { 'D_abn_12', true, enhancement = "m_abn_null_example_stone" },
        { 'H_abn_11', true, enhancement = "m_abn_null_example_stone" },
        { 'S_T', true, enhancement = "m_abn_null_example_stone" },
    },

    evaluate = function(parts, hand)
        local cards = get_slate_cards(hand)
        if #cards < 5 then return {} end

        local straight = get_straight(
            cards,
            SMODS.four_fingers('straight'),
            SMODS.shortcut(),
            SMODS.wrap_around_straight()
        )

        if not next(straight) then return {} end

        for _, card in ipairs(straight[1]) do
            local rank = not SMODS.has_no_rank(card)
                and SMODS.Ranks[card.base.value]

            if not rank or not ABN.skeet_ranks[rank.key] then
                return {}
            end
        end

        return straight
    end
}

-- Down Hands

function ABN.get_down(hand, wilds_needed)

	if not (G.GAME and (G.GAME.abn_down_hands_unlocked or 0) > 0) then return {} end
	
    local wilds, naturals = {}, {}

    for _, card in ipairs(hand) do
        if SMODS.has_any_suit(card) then
            table.insert(wilds, card)
        elseif not SMODS.has_no_suit(card) then
            table.insert(naturals, card)
        end
    end

    if #wilds < wilds_needed then return {} end

    for _, first in ipairs(SMODS.Suit.obj_buffer) do
        for _, second in ipairs(SMODS.Suit.obj_buffer) do
            if first ~= second then
                local used, chosen = {}, {}
                local spare = #wilds - wilds_needed
                local complete = true

                for _, suit in ipairs({ first, second }) do
                    local found = 0

                    for _, card in ipairs(naturals) do
                        if found < 2 and not used[card] and card:is_suit(suit, nil, true) then
                            used[card] = true
                            table.insert(chosen, card)
                            found = found + 1
                        end
                    end

                    if 2 - found > spare then
                        complete = false
                        break
                    end
                    spare = spare - (2 - found)
                end

                if complete then
                    for i = 1, #wilds - spare do
                        table.insert(chosen, wilds[i])
                    end
                    return { chosen }
                end
            end
        end
    end

    return {}
end

SMODS.PokerHandPart {
    key = 'down',
    func = function(hand)
        return ABN.get_down(hand, 1)
    end
}

SMODS.PokerHand {
    key = 'Down',
    visible = false,
    chips = 50,
    mult = 5,
    l_chips = 3,
    l_mult = 15,
	abn_is_down_hand = true,
    example = {
        { 'S_K', true },
        { 'S_9', true },
        { 'H_7', true },
        { 'H_4', true },
        { 'D_2', true, enhancement = "m_wild" },
    },
    evaluate = function(parts)
        return parts.abn_down
    end
}

SMODS.PokerHand {
    key = 'Down House',
    visible = false,
    chips = 150,
    mult = 15,
    l_chips = 6,
    l_mult = 20,
	abn_is_down_hand = true,
    example = {
        { 'S_Q', true },
        { 'S_Q', true },
        { 'H_Q', true },
        { 'H_8', true },
        { 'D_8', true, enhancement = "m_wild" },
    },
    evaluate = function(parts)
        if #parts._3 < 1 or #parts._2 < 2 or not next(parts.abn_down) then return {} end
        return { SMODS.merge_lists(parts._all_pairs, parts.abn_down) }
    end
}

SMODS.PokerHand {
    key = 'Straight Down',
    visible = false,
    chips = 120,
    mult = 9,
    l_chips = 9,
    l_mult = 25,
	abn_is_down_hand = true,
    example = {
        { 'S_J', true },
        { 'S_T', true },
        { 'H_9', true },
        { 'H_8', true },
        { 'D_7', true, enhancement = "m_wild" },
    },
    evaluate = function(parts)
        if not next(parts._straight) or not next(parts.abn_down) then return {} end
        return { SMODS.merge_lists(parts._straight, parts.abn_down) }
    end
}

SMODS.PokerHand {
    key = 'Down Five',
    visible = false,
    chips = 170,
    mult = 17,
    l_chips = 12,
    l_mult = 35,
	abn_is_down_hand = true,
    above_hand = 'Flush Five',
    example = {
        { 'S_7', true },
        { 'S_7', true },
        { 'H_7', true },
        { 'H_7', true },
        { 'D_7', true, enhancement = "m_wild" },
    },
    evaluate = function(parts)
        if not next(parts._5) or not next(parts.abn_down) then return {} end
        return { SMODS.merge_lists(parts._5, parts.abn_down) }
    end
}

SMODS.PokerHand {
    key = 'Down Spectrum',
    visible = false,
    chips = 220,
    mult = 19,
    l_chips = 15,
    l_mult = 40,
	abn_is_down_hand = true,
    example = {
        { 'S_A', true },
        { 'S_J', true },
        { 'H_9', true },
        { 'H_6', true },
        { 'D_4', true, enhancement = "m_wild" },
        { 'C_2', true, enhancement = "m_wild" },
    },
    evaluate = function(parts, hand)
        return ABN.get_down(hand, 2)
    end
}

function ABN.get_blackjack(hand)
	if not (G.GAME and (G.GAME.abn_blackjack_unlocked or 0) > 0) then return {} end
	
	local rank_cards = {}
    local rank_total = 0
	local aces = 0

    for _, card in ipairs(hand) do
        if not SMODS.has_no_rank(card) then
			table.insert(rank_cards, card)
            rank_total = rank_total + card.base.nominal
			if card.base.id == 14 then aces = aces + 1 end
        end
    end

	while rank_total > 21 and aces > 0 do
		rank_total = rank_total - 10
		aces = aces - 1
	end

	return rank_total == 21 and {rank_cards} or {}
end

SMODS.PokerHandPart {
    key = 'blackjack',
    func = ABN.get_blackjack
}

SMODS.PokerHand {
    key = 'Blackjack',
    visible = false,
    chips = 21,
    mult = 7,
    l_chips = 10,
    l_mult = 11,
	abn_is_blackjack_hand = true,
    example = {
        { 'S_K', true },
        { 'C_A', true },
    },
    evaluate = function(parts)
        return parts.abn_blackjack
    end
}

SMODS.PokerHand {
    key = 'Flush Blackjack',
    visible = false,
    chips = 105,
    mult = 8,
    l_chips = 18,
    l_mult = 24,
	abn_is_blackjack_hand = true,
    example = {
        { 'H_2', true },
        { 'H_3', true },
        { 'H_4', true },
        { 'H_5', true },
        { 'H_7', true },
    },
    evaluate = function(parts)
		if not next(parts._flush) or not next(parts.abn_blackjack) then return {} end
		return { SMODS.merge_lists(parts._flush, parts.abn_blackjack) }
    end
}

SMODS.PokerHand {
    key = 'Spectrum Blackjack',
    visible = false,
    chips = 121,
    mult = 11,
    l_chips = 21,
    l_mult = 42,
	abn_is_blackjack_hand = true,
    example = {
        { 'S_2', true },
        { 'D_2', true, enhancement = "m_wild" },
        { 'H_4', true },
        { 'C_5', true },
        { 'D_8', true },
    },
    evaluate = function(parts)
		if not next(parts.abn_spectrum) or not next(parts.abn_blackjack) then return {} end
		return { SMODS.merge_lists(parts.abn_spectrum, parts.abn_blackjack) }
    end
}

SMODS.PokerHand {
    key = 'Spectrum Blackjack House',
    visible = false,
    chips = 28,
    mult = 52,
    l_chips = 28,
    l_mult = 50,
	abn_is_blackjack_hand = true,
	above_hand = 'abn_Spectrum House',
    example = {
        { 'D_3', true },
        { 'C_3', true, enhancement = "m_wild" },
        { 'C_5', true },
        { 'S_5', true },
        { 'H_5', true },
    },
    evaluate = function(parts)
		if #parts._3 < 1 or #parts._2 < 2 or not next(parts.abn_spectrum) or not next(parts.abn_blackjack) then return {} end
		return { SMODS.merge_lists(parts.abn_spectrum, parts.abn_blackjack, parts._all_pairs) }
    end
}

SMODS.PokerHand {
    key = 'Straight Blackjack',
    visible = false,
    chips = 35,
    mult = 49,
    l_chips = 27,
    l_mult = 41,
	abn_is_blackjack_hand = true,
    example = {
        { 'D_A', true },
        { 'C_2', true },
        { 'C_3', true },
        { 'S_4', true },
        { 'H_5', true },
        { 'S_6', true },
    },
    evaluate = function(parts, hand)
		if not next(parts._straight) or not next(parts.abn_blackjack) or #hand < 6 then return {} end
		return { SMODS.merge_lists(parts._straight, parts.abn_blackjack) }
    end
}
