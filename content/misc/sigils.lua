loc_colour()
G.C.SIGILS = HEX("fd5f55")
G.C.SIGILS_SECONDARY = HEX("983f39")
G.ARGS.LOC_COLOURS["abn_Sigils"] = G.C.SIGILS

SMODS.ConsumableType {
  key = "sigils",
  collection_rows = { 6, 6 },
  shop_rate = 0.0,
  primary_colour = G.C.SIGILS,
  secondary_colour = G.C.SIGILS_SECONDARY,
}

SMODS.UndiscoveredSprite {
  key = 'sigils',
  atlas = 'abn_AbandoniaUndiscovered',
  pos = { x = 2, y = 1 },
}

ABN.PokerHandToSigil = {}

ABN.Sigil = SMODS.Consumable:extend {
	set = "sigils",
	config = { extra = { used = false } },
	atlas = "abn_AbandoniaSigils",
	cost = 4,

	inject = function(self)
		ABN.Sigil.super.inject(self)
		if ABN.PokerHandToSigil[self.abn_sigil_hand] and ABN.PokerHandToSigil[self.abn_sigil_hand] ~= self then
			error("Attempt to register sigil for duplicate hand: "..self.abn_sigil_hand)
		end
		ABN.PokerHandToSigil[self.abn_sigil_hand] = self
	end,

	can_use = function(self, card)
		return true
	end,

	use = function(self, card, area, copier)
		G.GAME.abn.used_sigils[self.key] = true
		-- Create the card as a Voucher to live in the voucher area
		local _card = create_card('Voucher', G.vouchers, nil, nil, nil, nil, self.key)
		_card:add_to_deck()
		G.vouchers:emplace(_card)
	end,

	abn_sigil_hand = "High Card",
	abn_sigil_min = 1,

	abn_sigil_filter = function(self, card, other_card)
		--If false, given other_card won't be eligible for placement in the post-transformation hand.
		--If the resultig hand size would fall below abn_sigil_min, The sigil won't activate.
		return true
	end,

	abn_sigil_transform = function(self, card, hand)
		--Insert hand transformation effect here, when making individual sigils.
		--Optional, return true to prevent the sigil from being used up
		--as a form of condition that relies on the filtered+shuffled hand already being present.
	end,

	calculate = function(self, card, context)
		if context.press_play and card.area == G.vouchers then
			G.E_MANAGER:add_event(Event({
				func = function()
					if not G.play or not G.play.cards or #G.play.cards < self.abn_sigil_min then return true end
					local cards = {}
					for _, c in ipairs(G.play.cards) do
						if self:abn_sigil_filter(card, c) then
							table.insert(cards, c)
						end
					end
					if #cards < self.abn_sigil_min then return true end
					pseudoshuffle(cards, self.key.."_shuffle")
					if self:abn_sigil_transform(card, cards) then return true end
					card.ability.extra.used = true
					return true
				end
			}))
		end

		if context.before and card.area == G.vouchers and card.ability.extra.used and context.scoring_name == self.abn_sigil_hand then
			return {
				level_up = 1 + #SMODS.find_card("j_abn_example_joker")
			}
		end

		if (context.after or context.debuffed_hand) and card.area == G.vouchers and card.ability.extra.used then
			G.GAME.abn.used_sigils[self.key] = nil
			card:start_dissolve()
		end
	end,

	abn_artist_credits = {
		artist = "Robnnuy",
	},
}

ABN.Sigil {
  key = "bael",
  pos = { x = 0, y = 0 },

  abn_sigil_transform = function(self, card, hand)
    for _, c in ipairs(G.play.cards) do
      if c ~= hand[1] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
  end,
}

ABN.Sigil {
  key = "botis",
  pos = { x = 1, y = 0 },
  abn_sigil_hand = "Pair",
  abn_sigil_min = 2,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card)
  end,

  abn_sigil_transform = function(self, card, hand)
    for _, c in ipairs(G.play.cards) do
      if c ~= hand[1] and c ~= hand[2] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
    if hand[1].base.value ~= hand[2].base.value then
      SMODS.change_base(hand[2], nil, hand[1].base.value)
      hand[2]:juice_up(0.3, 0.3)
      play_sound('card1', 1)
    end
  end,
}

ABN.Sigil {
  key = "vinea",
  pos = { x = 2, y = 0 },
  abn_sigil_hand = "Two Pair",
  abn_sigil_min = 4,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card)
  end,

  abn_sigil_transform = function(self, card, hand)
    local targets = {}
    for _, c in ipairs(hand) do
      if not targets[1] then
        targets[1] = c
      elseif targets[1].base.value ~= c.base.value then
        targets[2] = c
        break
      end
    end
    if #targets < 2 then return true end
    local others = {}
    for _, c in ipairs(hand) do
      if c ~= targets[1] and c ~= targets[2] then
        table.insert(others, c)
        if #others >= 2 then break end
      end
    end
    if #others < 2 then return true end
    for _, c in ipairs(G.play.cards) do
      if c ~= targets[1] and c ~= targets[2] and c ~= others[1] and c ~= others[2] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
    for i = 1, 2 do
      if targets[i].base.value ~= others[i].base.value then
        SMODS.change_base(others[i], nil, targets[i].base.value)
        others[i]:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
  end,
}

ABN.Sigil {
  key = "morax",
  pos = { x = 3, y = 0 },
  abn_sigil_hand = "Three of a Kind",
  abn_sigil_min = 3,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card)
  end,

  abn_sigil_transform = function(self, card, hand)
    for _, c in ipairs(G.play.cards) do
      if c ~= hand[1] and c ~= hand[2] and c ~= hand[3] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
    for i = 2, 3 do
      if hand[1].base.value ~= hand[i].base.value then
        SMODS.change_base(hand[i], nil, hand[1].base.value)
        hand[i]:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
  end,
}

ABN.Sigil {
  key = "bune",
  pos = { x = 4, y = 0 },
  abn_sigil_hand = "Four of a Kind",
  abn_sigil_min = 4,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card)
  end,

  abn_sigil_transform = function(self, card, hand)
    for _, c in ipairs(G.play.cards) do
      if c ~= hand[1] and c ~= hand[2] and c ~= hand[3] and c ~= hand[4] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
    for i = 2, 4 do
      if hand[1].base.value ~= hand[i].base.value then
        SMODS.change_base(hand[i], nil, hand[1].base.value)
        hand[i]:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
  end,
}

ABN.Sigil {
  key = "furfur",
  pos = { x = 5, y = 0 },
  abn_sigil_hand = "Straight",
  abn_sigil_min = 5,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card)
  end,

  abn_sigil_transform = function(self, card, hand)
    local straight = {table.remove(hand, 1)}
    local added = true
    while added and #straight < self.abn_sigil_min do
      added = false
      local next_map = {}
      local starting_straight = #straight == 1
      if not SMODS.Ranks[straight[#straight].base.value].straight_edge or starting_straight then
        for _, r in ipairs(SMODS.Ranks[straight[#straight].base.value].next) do
          next_map[r] = true
        end
      end
      local prev_map = {}
      if not SMODS.Ranks[straight[1].base.value].straight_edge or starting_straight then
        for r, data in pairs(SMODS.Ranks) do
          for _, r2 in ipairs(data.next) do
            if r2 == straight[1].base.value then
              prev_map[r] = true
              break
            end
          end
        end
      end
      local found_next, found_prev = false, false
      for i = #hand, 1, -1 do
        local r = hand[i].base.value
        if next_map[r] and not found_next then
          found_next = true
          added = true
          table.insert(straight, table.remove(hand, i))
        elseif prev_map[r] and not found_prev then
          found_prev = true
          added = true
          table.insert(straight, 1, table.remove(hand, i))
        end
        if #straight >= self.abn_sigil_min or (found_next and found_prev) or (starting_straight and (found_next or found_prev)) then break end
      end
    end
    local rank_transforms = {}
    while #straight < self.abn_sigil_min do
      local next_rank = rank_transforms[straight[#straight]] or straight[#straight].base.value
      local next_list = SMODS.Ranks[next_rank].straight_edge and #straight > 1 and {} or SMODS.Ranks[next_rank].next
      local prev_rank = rank_transforms[straight[1]] or straight[1].base.value
      local prev_list = {}
      if not SMODS.Ranks[prev_rank].straight_edge then
        for r, data in pairs(SMODS.Ranks) do
          for _, r2 in ipairs(data.next) do
            if r2 == prev_rank then
              table.insert(prev_list, r)
              break
            end
          end
        end
      end
      if #next_list == 0 and #prev_list == 0 then return true end
      if #next_list > 0 then
        table.insert(straight, table.remove(hand, 1))
        rank_transforms[straight[#straight]] = pseudorandom_element(next_list, self.key.."_next")
      end
      if #prev_list > 0 and #straight < 5 then
        table.insert(straight, 1, table.remove(hand, 1))
        rank_transforms[straight[1]] = pseudorandom_element(prev_list, self.key.."_prev")
      end
    end
    for _, c in ipairs(G.play.cards) do
      if c ~= straight[1] and c ~= straight[2] and c ~= straight[3] and c ~= straight[4] and c ~= straight[5] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      elseif rank_transforms[c] then
        SMODS.change_base(c, nil, rank_transforms[c])
        c:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
  end
}

ABN.Sigil {
  key = "bifrons",
  pos = { x = 6, y = 0 },
  abn_sigil_hand = "Flush",
  abn_sigil_min = 5,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_suit(other_card) or SMODS.has_any_suit(other_card)
  end,

  abn_sigil_transform = function(self, card, hand)
    for _, c in ipairs(G.play.cards) do
      if not SMODS.has_any_suit(c) then
        if SMODS.has_no_suit(c) then
          SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
        elseif c.base.suit ~= hand[1].base.suit then
          SMODS.change_base(c, hand[1].base.suit)
          c:juice_up(0.3, 0.3)
          play_sound('card1', 1)
        end
      end
    end
  end
}

ABN.Sigil {
  key = "crocell",
  pos = { x = 7, y = 0 },
  abn_sigil_hand = "Full House",
  abn_sigil_min = 5,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card)
  end,

  abn_sigil_transform = function(self, card, hand)
    local targets = {}
    for _, c in ipairs(hand) do
      if not targets[1] then
        targets[1] = c
      elseif targets[1].base.value ~= c.base.value then
        targets[2] = c
        break
      end
    end
    if #targets < 2 then return true end
    local others = {}
    for _, c in ipairs(hand) do
      if c ~= targets[1] and c ~= targets[2] then
        table.insert(others, c)
        if #others >= 3 then break end
      end
    end
    if #others < 3 then return true end
    for _, c in ipairs(G.play.cards) do
      if c ~= targets[1] and c ~= targets[2] and c ~= others[1] and c ~= others[2] and c ~= others[3] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
    table.insert(targets, targets[2])
    for i = 1, 3 do
      if targets[i].base.value ~= others[i].base.value then
        SMODS.change_base(others[i], nil, targets[i].base.value)
        others[i]:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
  end,
}

ABN.Sigil {
  key = "belial",
  pos = { x = 0, y = 1 },
  abn_sigil_hand = "Straight Flush",
  abn_sigil_min = 5,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card) and (not SMODS.has_no_suit(other_card) or SMODS.has_any_suit(other_card))
  end,

  abn_sigil_transform = function(self, card, hand)
    local straight = {table.remove(hand, 1)}
    local added = true
    while added and #straight < self.abn_sigil_min do
      added = false
      local next_map = {}
      local starting_straight = #straight == 1
      if not SMODS.Ranks[straight[#straight].base.value].straight_edge or starting_straight then
        for _, r in ipairs(SMODS.Ranks[straight[#straight].base.value].next) do
          next_map[r] = true
        end
      end
      local prev_map = {}
      if not SMODS.Ranks[straight[1].base.value].straight_edge or starting_straight then
        for r, data in pairs(SMODS.Ranks) do
          for _, r2 in ipairs(data.next) do
            if r2 == straight[1].base.value then
              prev_map[r] = true
              break
            end
          end
        end
      end
      local found_next, found_prev = false, false
      for i = #hand, 1, -1 do
        local r = hand[i].base.value
        if next_map[r] and not found_next then
          found_next = true
          added = true
          table.insert(straight, table.remove(hand, i))
        elseif prev_map[r] and not found_prev then
          found_prev = true
          added = true
          table.insert(straight, 1, table.remove(hand, i))
        end
        if #straight >= self.abn_sigil_min or (found_next and found_prev) or (starting_straight and (found_next or found_prev)) then break end
      end
    end
    local rank_transforms = {}
    while #straight < self.abn_sigil_min do
      local next_rank = rank_transforms[straight[#straight]] or straight[#straight].base.value
      local next_list = SMODS.Ranks[next_rank].straight_edge and #straight > 1 and {} or SMODS.Ranks[next_rank].next
      local prev_rank = rank_transforms[straight[1]] or straight[1].base.value
      local prev_list = {}
      if not SMODS.Ranks[prev_rank].straight_edge then
        for r, data in pairs(SMODS.Ranks) do
          for _, r2 in ipairs(data.next) do
            if r2 == prev_rank then
              table.insert(prev_list, r)
              break
            end
          end
        end
      end
      if #next_list == 0 and #prev_list == 0 then return true end
      if #next_list > 0 then
        table.insert(straight, table.remove(hand, 1))
        rank_transforms[straight[#straight]] = pseudorandom_element(next_list, self.key.."_next")
      end
      if #prev_list > 0 and #straight < 5 then
        table.insert(straight, 1, table.remove(hand, 1))
        rank_transforms[straight[1]] = pseudorandom_element(prev_list, self.key.."_prev")
      end
    end
    for _, c in ipairs(G.play.cards) do
      if c ~= straight[1] and c ~= straight[2] and c ~= straight[3] and c ~= straight[4] and c ~= straight[5] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      elseif rank_transforms[c] or (c.base.suit ~= straight[1].base.suit and not SMODS.has_any_suit(c)) then
        SMODS.change_base(c, straight[1].base.suit, rank_transforms[c])
        c:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
  end
}

ABN.Sigil {
  key = "astaroth",
  pos = { x = 1, y = 1 },
  abn_sigil_hand = "Five of a Kind",
  abn_sigil_min = 5,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card)
  end,

  abn_sigil_transform = function(self, card, hand)
    for _, c in ipairs(G.play.cards) do
      if c ~= hand[1] and c ~= hand[2] and c ~= hand[3] and c ~= hand[4] and c ~= hand[5] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
    for i = 2, 5 do
      if hand[1].base.value ~= hand[i].base.value then
        SMODS.change_base(hand[i], nil, hand[1].base.value)
        hand[i]:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
  end,
}

ABN.Sigil {
  key = "asmodeus",
  pos = { x = 2, y = 1 },
  abn_sigil_hand = "Flush House",
  abn_sigil_min = 5,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card) and (not SMODS.has_no_suit(other_card) or SMODS.has_any_suit(other_card))
  end,

  abn_sigil_transform = function(self, card, hand)
    local targets = {}
    for _, c in ipairs(hand) do
      if not targets[1] then
        targets[1] = c
      elseif targets[1].base.value ~= c.base.value then
        targets[2] = c
        break
      end
    end
    if #targets < 2 then return true end
    local others = {}
    for _, c in ipairs(hand) do
      if c ~= targets[1] and c ~= targets[2] then
        table.insert(others, c)
        if #others >= 3 then break end
      end
    end
    if #others < 3 then return true end
    for _, c in ipairs(G.play.cards) do
      if c ~= targets[1] and c ~= targets[2] and c ~= others[1] and c ~= others[2] and c ~= others[3] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
    table.insert(targets, targets[2])
    for i = 1, 3 do
      if targets[i].base.value ~= others[i].base.value or (targets[1].base.suit ~= others[i].base.suit and not SMODS.has_any_suit(others[i])) then
        SMODS.change_base(others[i], targets[1].base.suit, targets[i].base.value)
        others[i]:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
    if targets[1].base.suit ~= targets[2].base.suit and not SMODS.has_any_suit(targets[2]) then
      SMODS.change_base(targets[2], targets[1].base.suit)
      targets[2]:juice_up(0.3, 0.3)
      play_sound('card1', 1)
    end
  end,
}

ABN.Sigil {
  key = "camio",
  pos = { x = 3, y = 1 },
  abn_sigil_hand = "Flush Five",
  abn_sigil_min = 5,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card) and (not SMODS.has_no_suit(other_card) or SMODS.has_any_suit(other_card))
  end,

  abn_sigil_transform = function(self, card, hand)
    for _, c in ipairs(G.play.cards) do
      if c ~= hand[1] and c ~= hand[2] and c ~= hand[3] and c ~= hand[4] and c ~= hand[5] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
    for i = 2, 5 do
      if hand[1].base.value ~= hand[i].base.value or (hand[1].base.suit ~= hand[i].base.suit and not SMODS.has_any_suit(hand[i])) then
        SMODS.change_base(hand[i], hand[1].base.suit, hand[1].base.value)
        hand[i]:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
  end,
}

ABN.Sigil {
  key = "ipos",
  pos = { x = 4, y = 1 },
  abn_sigil_hand = "abn_Royal Flush",
  abn_sigil_min = 5,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card) and (not SMODS.has_no_suit(other_card) or SMODS.has_any_suit(other_card))
  end,

  abn_sigil_transform = function(self, card, hand)
    local needed_ranks = { ['10'] = true, Jack = true, Queen = true, King = true, Ace = true }
    local rank_map = {}
    local card_map = {}
    local targets = {}
    local others = {}
    for _, c in ipairs(hand) do
      local rank = tostring(c.base.value)
      if needed_ranks[rank] and not rank_map[rank] then
        rank_map[rank] = c
        card_map[c] = rank
      else
        table.insert(others, c)
      end
    end
    for rank in pairs(needed_ranks) do
      if not rank_map[rank] then
        rank_map[rank] = table.remove(others, 1)
        card_map[rank_map[rank]] = rank
      end
      table.insert(targets, rank_map[rank])
    end
    for _, c in ipairs(G.play.cards) do
      if not card_map[c] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
    for i, c in ipairs(targets) do
      local csuit, crank = nil, nil
      if c.base.value ~= card_map[c] then
        crank = card_map[c]
      end
      if c.base.suit ~= targets[1].base.suit and not SMODS.has_any_suit(c) then
        csuit = targets[1].base.suit
      end
      if csuit or crank then
        SMODS.change_base(c, csuit, crank)
        c:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
  end,

  abn_artist_credits = { artist = "0kronix" },
}

ABN.Sigil {
  key = "forneus",
  pos = { x = 5, y = 1 },
  abn_sigil_hand = "abn_Flush Six",
  abn_sigil_min = 6,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card) and (not SMODS.has_no_suit(other_card) or SMODS.has_any_suit(other_card))
  end,

  abn_sigil_transform = function(self, card, hand)
    for _, c in ipairs(G.play.cards) do
      if c ~= hand[1] and c ~= hand[2] and c ~= hand[3] and c ~= hand[4] and c ~= hand[5] and c ~= hand[6] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
    for i = 2, 6 do
      if hand[1].base.value ~= hand[i].base.value or (hand[1].base.suit ~= hand[i].base.suit and not SMODS.has_any_suit(hand[i])) then
        SMODS.change_base(hand[i], hand[1].base.suit, hand[1].base.value)
        hand[i]:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
  end,

  abn_artist_credits = { artist = "0kronix" },
}

ABN.Sigil {
  key = "oso",
  pos = { x = 6, y = 1 },
  abn_sigil_hand = "abn_6oak",
  abn_sigil_min = 6,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card)
  end,

  abn_sigil_transform = function(self, card, hand)
    for _, c in ipairs(G.play.cards) do
      if c ~= hand[1] and c ~= hand[2] and c ~= hand[3] and c ~= hand[4] and c ~= hand[5] and c ~= hand[6] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
    for i = 2, 6 do
      if hand[1].base.value ~= hand[i].base.value then
        SMODS.change_base(hand[i], nil, hand[1].base.value)
        hand[i]:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
  end,

  abn_artist_credits = { artist = "0kronix" },
}

ABN.Sigil {
  key = "alocas",
  pos = { x = 0, y = 2 },
  abn_sigil_hand = "abn_double_triple",
  abn_sigil_min = 6,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card)
  end,

  abn_sigil_transform = function(self, card, hand)
    local targets = {}
    for _, c in ipairs(hand) do
      if not targets[1] then
        targets[1] = c
      elseif targets[1].base.value ~= c.base.value then
        targets[2] = c
        break
      end
    end
    if #targets < 2 then return true end
    local others = {}
    for _, c in ipairs(hand) do
      if c ~= targets[1] and c ~= targets[2] then
        table.insert(others, c)
        if #others >= 4 then break end
      end
    end
    if #others < 4 then return true end
    for _, c in ipairs(G.play.cards) do
      if c ~= targets[1] and c ~= targets[2] and c ~= others[1] and c ~= others[2] and c ~= others[3] and c ~= others[4] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
    for t = 1, 2 do
      for o = 1+2*(t-1), t*2 do
        if targets[t].base.value ~= others[o].base.value then
          SMODS.change_base(others[o], nil, targets[t].base.value)
          others[o]:juice_up(0.3, 0.3)
          play_sound('card1', 1)
        end
      end
    end
  end,

  abn_artist_credits = { artist = "0kronix" },
}

ABN.Sigil {
  key = "gaap",
  pos = { x = 1, y = 2 },
  abn_sigil_hand = "abn_triple_pair",
  abn_sigil_min = 6,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card)
  end,

  abn_sigil_transform = function(self, card, hand)
    local targets = {}
    for _, c in ipairs(hand) do
      if not targets[1] then
        targets[1] = c
      elseif not targets[2] and targets[1].base.value ~= c.base.value then
        targets[2] = c
      elseif targets[1].base.value ~= c.base.value and targets[2].base.value ~= c.base.value then
        targets[3] = c
        break
      end
    end
    if #targets < 3 then return true end
    local others = {}
    for _, c in ipairs(hand) do
      if c ~= targets[1] and c ~= targets[2] and c ~= targets[3] then
        table.insert(others, c)
        if #others >= 3 then break end
      end
    end
    if #others < 3 then return true end
    for _, c in ipairs(G.play.cards) do
      if c ~= targets[1] and c ~= targets[2] and c ~= targets[3] and c ~= others[1] and c ~= others[2] and c ~= others[3] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
    for i = 1, 3 do
      if targets[i].base.value ~= others[i].base.value then
        SMODS.change_base(others[i], nil, targets[i].base.value)
        others[i]:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
  end,

  abn_artist_credits = { artist = "0kronix" },
}

ABN.Sigil {
  key = "bathin",
  pos = { x = 2, y = 2 },
  abn_sigil_hand = "abn_Emperium Flush",
  abn_sigil_min = 5,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card) and (not SMODS.has_no_suit(other_card) or SMODS.has_any_suit(other_card))
  end,

  abn_sigil_transform = function(self, card, hand)
    local needed_ranks = { Ace = true, abn_11 = true, abn_12 = true, abn_13 = true, abn_14 = true }
    local rank_map = {}
    local card_map = {}
    local targets = {}
    local others = {}
    for _, c in ipairs(hand) do
      local rank = tostring(c.base.value)
      if needed_ranks[rank] and not rank_map[rank] then
        rank_map[rank] = c
        card_map[c] = rank
      else
        table.insert(others, c)
      end
    end
    for rank in pairs(needed_ranks) do
      if not rank_map[rank] then
        rank_map[rank] = table.remove(others, 1)
        card_map[rank_map[rank]] = rank
      end
      table.insert(targets, rank_map[rank])
    end
    for _, c in ipairs(G.play.cards) do
      if not card_map[c] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
    for i, c in ipairs(targets) do
      local csuit, crank = nil, nil
      if c.base.value ~= card_map[c] then
        crank = card_map[c]
      end
      if c.base.suit ~= targets[1].base.suit and not SMODS.has_any_suit(c) then
        csuit = targets[1].base.suit
      end
      if csuit or crank then
        SMODS.change_base(c, csuit, crank)
        c:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
  end,

  abn_artist_credits = { artist = "0kronix" },
}

ABN.Sigil {
  key = "vassago",
  pos = { x = 7, y = 1 },
  abn_sigil_hand = "abn_Mansion",
  abn_sigil_min = 6,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card)
  end,

  abn_sigil_transform = function(self, card, hand)
    local targets = {}
    for _, c in ipairs(hand) do
      if not targets[1] then
        targets[1] = c
      elseif targets[1].base.value ~= c.base.value then
        targets[2] = c
        break
      end
    end
    if #targets < 2 then return true end
    local others = {}
    for _, c in ipairs(hand) do
      if c ~= targets[1] and c ~= targets[2] then
        table.insert(others, c)
        if #others >= 4 then break end
      end
    end
    if #others < 4 then return true end
    for _, c in ipairs(G.play.cards) do
      if c ~= targets[1] and c ~= targets[2] and c ~= others[1] and c ~= others[2] and c ~= others[3] and c ~= others[4] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
    table.insert(targets, targets[2])
    table.insert(targets, targets[2])
    for i = 1, 4 do
      if targets[i].base.value ~= others[i].base.value then
        SMODS.change_base(others[i], nil, targets[i].base.value)
        others[i]:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
  end,

  abn_artist_credits = { artist = "0kronix" },
}

ABN.Sigil {
  key = "murmur",
  pos = { x = 3, y = 2 },
  abn_sigil_hand = "abn_Flush Mansion",
  abn_sigil_min = 6,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card) and (not SMODS.has_no_suit(other_card) or SMODS.has_any_suit(other_card))
  end,

  abn_sigil_transform = function(self, card, hand)
    local targets = {}
    for _, c in ipairs(hand) do
      if not targets[1] then
        targets[1] = c
      elseif targets[1].base.value ~= c.base.value then
        targets[2] = c
        break
      end
    end
    if #targets < 2 then return true end
    local others = {}
    for _, c in ipairs(hand) do
      if c ~= targets[1] and c ~= targets[2] then
        table.insert(others, c)
        if #others >= 4 then break end
      end
    end
    if #others < 4 then return true end
    for _, c in ipairs(G.play.cards) do
      if c ~= targets[1] and c ~= targets[2] and c ~= others[1] and c ~= others[2] and c ~= others[3] and c ~= others[4] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
    table.insert(targets, targets[2])
    table.insert(targets, targets[2])
    for i = 1, 4 do
      if targets[i].base.value ~= others[i].base.value or (targets[1].base.suit ~= others[i].base.value and not SMODS.has_any_suit(others[i])) then
        SMODS.change_base(others[i], targets[1].base.suit, targets[i].base.value)
        others[i]:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
    if targets[1].base.suit ~= targets[2].base.suit and not SMODS.has_any_suit(targets[2]) then
      SMODS.change_base(targets[2], targets[1].base.suit)
      targets[2]:juice_up(0.3, 0.3)
      play_sound('card1', 1)
    end
  end,

  abn_artist_credits = { artist = "0kronix" },
}

ABN.Sigil {
  key = "marbas",
  pos = { x = 4, y = 2 },
  abn_sigil_hand = "abn_Spectrum",
  abn_sigil_min = 5,

  abn_sigil_filter = function(self, card, other_card)
    return SMODS.has_any_suit(other_card) or not SMODS.has_no_suit(other_card)
  end,

  abn_sigil_transform = function(self, card, hand)
    local suit_map = {}
    local card_map = {}
    local count = 0
    for i = #hand, 1, -1 do
      if SMODS.has_any_suit(hand[i]) then
        card_map[table.remove(hand, i)] = true
        count = count + 1
      elseif not suit_map[hand[i].base.suit] then
        suit_map[hand[i].base.suit] = true
        card_map[table.remove(hand, i)] = true
        count = count + 1
      end
      if count >= 5 then break end
    end
    local suit_pool = {}
    for suit in pairs(SMODS.Suits) do
      if not suit_map[suit] and suit ~= "abn_suitless" and suit ~= "abn_Vortex" then
        table.insert(suit_pool, suit)
      end
    end
    for _, c in ipairs(G.play.cards) do
      if not card_map[c] then
        if count < 5 then
          count = count + 1
          local suit = table.remove(suit_pool, pseudorandom(self.key.."_suit", 1, #suit_pool))
          SMODS.change_base(c, suit)
          c:juice_up(0.3, 0.3)
          play_sound('card1', 1)
        else
          SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
        end
      end
    end
  end,

  abn_artist_credits = { artist = "0kronix" },
}

ABN.Sigil {
  key = "sitri",
  pos = { x = 5, y = 2 },
  abn_sigil_hand = "abn_Skeet Straight",
  abn_sigil_min = 5,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card)
  end,

  abn_sigil_transform = function(self, card, hand)
    local needed_ranks = { ['10'] = true, abn_11 = true, abn_12 = true, abn_13 = true, abn_14 = true }
    local rank_map = {}
    local card_map = {}
    local targets = {}
    local others = {}
    for _, c in ipairs(hand) do
      local rank = tostring(c.base.value)
      if needed_ranks[rank] and not rank_map[rank] then
        rank_map[rank] = c
        card_map[c] = rank
      else
        table.insert(others, c)
      end
    end
    for rank in pairs(needed_ranks) do
      if not rank_map[rank] then
        rank_map[rank] = table.remove(others, 1)
        card_map[rank_map[rank]] = rank
      end
      table.insert(targets, rank_map[rank])
    end
    for _, c in ipairs(G.play.cards) do
      if not card_map[c] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
    for i, c in ipairs(targets) do
      if c.base.value ~= card_map[c] then
        SMODS.change_base(c, nil, card_map[c])
        c:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
  end,

  abn_artist_credits = { artist = "0kronix" },
}

ABN.Sigil {
  key = "purson",
  pos = { x = 6, y = 2 },
  abn_sigil_hand = "abn_Void Space",
  abn_sigil_min = 5,

  abn_sigil_transform = function(self, card, hand)
    local card_data = {}
    local rankless_or_both, suitless_only, other = {}, {}, {}
    for _, c in ipairs(hand) do
      if SMODS.has_no_rank(c) then
        card_data[c] = {}
        table.insert(rankless_or_both, c)
      elseif SMODS.has_no_suit(c) then
        card_data[c] = {}
        table.insert(suitless_only, c)
      else
        table.insert(other, c)
      end
    end
    if #suitless_only + #other < 3 then return true end
    local rankless_enh_pool = {}
    for enh, data in pairs(G.P_CENTERS) do
      if data.set == "Enhanced" and data.no_rank then
        table.insert(rankless_enh_pool, enh)
      end
    end
    local suitless_suit_pool = {"abn_suitless", "abn_Vortex"}
    while #rankless_or_both < 2 do
      local c = table.remove(other, 1)
      card_data[c] = {enh = pseudorandom_element(rankless_enh_pool, self.key.."_enh")}
      table.insert(rankless_or_both, c)
    end
    while #suitless_only < 3 do
      local c = table.remove(other, 1)
      card_data[c] = {suit = pseudorandom_element(suitless_suit_pool, self.key.."_suit")}
      table.insert(suitless_only, c)
    end
    for _, c in ipairs(G.play.cards) do
      if card_data[c] then
        local any = false
        if card_data[c].enh then
          any = true
          c:set_ability(card_data[c].enh)
        elseif card_data[c].suit then
          any = true
          SMODS.change_base(c, card_data[c].suit)
        end
        if any then
          c:juice_up(0.3, 0.3)
          play_sound('card1', 1)
        end
      else
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
  end,

  abn_artist_credits = { artist = "0kronix" },
}

ABN.Sigil {
  key = "naberius",
  pos = { x = 7, y = 2 },
  abn_sigil_hand = "abn_Skeet Spectrum",
  abn_sigil_min = 5,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card) and (SMODS.has_any_suit(other_card) or not SMODS.has_no_suit(other_card))
  end,

  abn_sigil_transform = function(self, card, hand)
    local needed_ranks = { ['10'] = true, abn_11 = true, abn_12 = true, abn_13 = true, abn_14 = true }
    local rank_map = {}
    local suit_map = {}
    local card_map = {}
    local targets = {}
    local others = {}
    local suit_pool = {}
    for _, c in ipairs(hand) do
      if not SMODS.has_any_suit(c) then
        suit_map[c.base.suit] = true
      end
      local rank = tostring(c.base.value)
      if needed_ranks[rank] and not rank_map[rank] then
        rank_map[rank] = c
        card_map[c] = rank
      else
        table.insert(others, c)
      end
    end
    for suit in pairs(SMODS.Suits) do
      if not suit_map[suit] and suit ~= "abn_suitless" and suit ~= "abn_Vortex" then
        table.insert(suit_pool, suit)
      end
    end
    for rank in pairs(needed_ranks) do
      if not rank_map[rank] then
        rank_map[rank] = table.remove(others, 1)
        card_map[rank_map[rank]] = rank
      end
      table.insert(targets, rank_map[rank])
    end
    for _, c in ipairs(G.play.cards) do
      if not card_map[c] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
    for i, c in ipairs(targets) do
      local suit = nil
      if not SMODS.has_any_suit(c) then
        if not suit_map[c.base.suit] then
          suit_map[c.base.suit] = true
        else
          suit = table.remove(suit_pool, pseudorandom(self.key.."_suit", 1, #suit_pool))
        end
      end
      if c.base.value ~= card_map[c] or suit then
        SMODS.change_base(c, suit, card_map[c])
        c:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
  end,

  abn_artist_credits = { artist = "0kronix" },
}

ABN.Sigil {
  key = "stolas",
  pos = { x = 0, y = 3 },
  abn_sigil_hand = "abn_Straight Specflush",
  abn_sigil_min = 5,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card) and (not SMODS.has_no_suit(other_card) or SMODS.has_any_suit(other_card))
  end,

  abn_sigil_transform = function(self, card, hand)
    local straight = {table.remove(hand, 1)}
    local added = true
    while added and #straight < self.abn_sigil_min do
      added = false
      local next_map = {}
      local starting_straight = #straight == 1
      if not SMODS.Ranks[straight[#straight].base.value].straight_edge or starting_straight then
        for _, r in ipairs(SMODS.Ranks[straight[#straight].base.value].next) do
          next_map[r] = true
        end
      end
      local prev_map = {}
      if not SMODS.Ranks[straight[1].base.value].straight_edge or starting_straight then
        for r, data in pairs(SMODS.Ranks) do
          for _, r2 in ipairs(data.next) do
            if r2 == straight[1].base.value then
              prev_map[r] = true
              break
            end
          end
        end
      end
      local found_next, found_prev = false, false
      for i = #hand, 1, -1 do
        local r = hand[i].base.value
        if next_map[r] and not found_next then
          found_next = true
          added = true
          table.insert(straight, table.remove(hand, i))
        elseif prev_map[r] and not found_prev then
          found_prev = true
          added = true
          table.insert(straight, 1, table.remove(hand, i))
        end
        if #straight >= self.abn_sigil_min or (found_next and found_prev) or (starting_straight and (found_next or found_prev)) then break end
      end
    end
    local rank_transforms = {}
    while #straight < self.abn_sigil_min do
      local next_rank = rank_transforms[straight[#straight]] or straight[#straight].base.value
      local next_list = SMODS.Ranks[next_rank].straight_edge and #straight > 1 and {} or SMODS.Ranks[next_rank].next
      local prev_rank = rank_transforms[straight[1]] or straight[1].base.value
      local prev_list = {}
      if not SMODS.Ranks[prev_rank].straight_edge then
        for r, data in pairs(SMODS.Ranks) do
          for _, r2 in ipairs(data.next) do
            if r2 == prev_rank then
              table.insert(prev_list, r)
              break
            end
          end
        end
      end
      if #next_list == 0 and #prev_list == 0 then return true end
      if #next_list > 0 then
        table.insert(straight, table.remove(hand, 1))
        rank_transforms[straight[#straight]] = pseudorandom_element(next_list, self.key.."_next")
      end
      if #prev_list > 0 and #straight < 5 then
        table.insert(straight, 1, table.remove(hand, 1))
        rank_transforms[straight[1]] = pseudorandom_element(prev_list, self.key.."_prev")
      end
    end
    local found_non_wild = false
    for _, c in ipairs(G.play.cards) do
      if c ~= straight[1] and c ~= straight[2] and c ~= straight[3] and c ~= straight[4] and c ~= straight[5] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      else
        local crank = rank_transforms[c]
        local wildify = false
        if not SMODS.has_any_suit(c) then
          if not found_non_wild then
            found_non_wild = true
          else
            wildify = true
          end
        end
        if crank or wildify then
          if crank then SMODS.change_base(c, straight[1].base.suit, rank_transforms[c]) end
          if wildify then c:set_ability("m_wild") end
          c:juice_up(0.3, 0.3)
          play_sound('card1', 1)
        end
      end
    end
  end,

  abn_artist_credits = { artist = "0kronix" },
}

ABN.Sigil {
  key = "malphas",
  pos = { x = 1, y = 3 },
  abn_sigil_hand = "abn_Spectrum House",
  abn_sigil_min = 5,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card) and (not SMODS.has_no_suit(other_card) or SMODS.has_any_suit(other_card))
  end,

  abn_sigil_transform = function(self, card, hand)
    local targets = {}
    local suit_map = {}
    local suit_card_map = {}
    local suit_pool = {}
    for _, c in ipairs(hand) do
      if not targets[1] then
        targets[1] = c
      elseif targets[1].base.value ~= c.base.value then
        targets[2] = c
        break
      end
    end
    if #targets < 2 then return true end
    local others = {}
    for _, c in ipairs(hand) do
      if not SMODS.has_any_suit(c) then
        suit_map[c.base.suit] = true
      end
      if c ~= targets[1] and c ~= targets[2] then
        table.insert(others, c)
        if #others >= 3 then break end
      end
    end
    for suit in pairs(SMODS.Suits) do
      if not suit_map[suit] and suit ~= "abn_suitless" and suit ~= "abn_Vortex" then
        table.insert(suit_pool, suit)
      end
    end
    if #others < 3 then return true end
    for _, c in ipairs(G.play.cards) do
      if c ~= targets[1] and c ~= targets[2] and c ~= others[1] and c ~= others[2] and c ~= others[3] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      else
        if not SMODS.has_any_suit(c) then
          if not suit_map[c.base.suit] then
            suit_map[c.base.suit] = true
          else
            suit_card_map[c] = table.remove(suit_pool, pseudorandom(self.key.."_suit", 1, #suit_pool))
          end
        end
      end
    end
    table.insert(targets, targets[2])
    for i = 1, 3 do
      if i ~= 3 and suit_card_map[targets[i]] then
        SMODS.change_base(targets[i], suit_card_map[targets[i]])
        targets[i]:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
      if targets[i].base.value ~= others[i].base.value or suit_card_map[others[i]] then
        SMODS.change_base(others[i], suit_card_map[others[i]], targets[i].base.value)
        others[i]:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
  end,

  abn_artist_credits = { artist = "0kronix" },
}

ABN.Sigil {
  key = "andrealphus",
  pos = { x = 2, y = 3 },
  abn_sigil_hand = "Spectrum Five",
  abn_sigil_min = 5,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card) and (not SMODS.has_no_suit(other_card) or SMODS.has_any_suit(other_card))
  end,

  abn_sigil_transform = function(self, card, hand)
    local suit_map = {}
    local card_map = {}
    local count = 0
    for i = #hand, 1, -1 do
      if SMODS.has_any_suit(hand[i]) then
        card_map[table.remove(hand, i)] = true
        count = count + 1
      elseif not suit_map[hand[i].base.suit] then
        suit_map[hand[i].base.suit] = true
        card_map[table.remove(hand, i)] = true
        count = count + 1
      end
      if count >= 5 then break end
    end
    local suit_pool = {}
    for suit in pairs(SMODS.Suits) do
      if not suit_map[suit] and suit ~= "abn_suitless" and suit ~= "abn_Vortex" then
        table.insert(suit_pool, suit)
      end
    end
    for _, c in ipairs(G.play.cards) do
      local suit = nil
      if not card_map[c] then
        if count < 5 then
          count = count + 1
          suit = table.remove(suit_pool, pseudorandom(self.key.."_suit", 1, #suit_pool))
        else
          SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
        end
      end
      if suit or c.base.value ~= hand[1].base.value then
        SMODS.change_base(c, suit, hand[1].base.value)
        c:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
  end,

  abn_artist_credits = { artist = "0kronix" },
}

ABN.Sigil {
  key = "dantalion",
  pos = { x = 3, y = 3 },
  abn_sigil_hand = "abn_Empty Throne",
  abn_sigil_min = 5,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card)
  end,

  abn_sigil_transform = function(self, card, hand)
    local suitless_suit_pool = {"abn_suitless", "abn_Vortex"}
    local straight = {table.remove(hand, 1)}
    local added = true
    while added and #straight < self.abn_sigil_min do
      added = false
      local next_map = {}
      local starting_straight = #straight == 1
      if not SMODS.Ranks[straight[#straight].base.value].straight_edge or starting_straight then
        for _, r in ipairs(SMODS.Ranks[straight[#straight].base.value].next) do
          next_map[r] = true
        end
      end
      local prev_map = {}
      if not SMODS.Ranks[straight[1].base.value].straight_edge or starting_straight then
        for r, data in pairs(SMODS.Ranks) do
          for _, r2 in ipairs(data.next) do
            if r2 == straight[1].base.value then
              prev_map[r] = true
              break
            end
          end
        end
      end
      local found_next, found_prev = false, false
      for i = #hand, 1, -1 do
        local r = hand[i].base.value
        if next_map[r] and not found_next then
          found_next = true
          added = true
          table.insert(straight, table.remove(hand, i))
        elseif prev_map[r] and not found_prev then
          found_prev = true
          added = true
          table.insert(straight, 1, table.remove(hand, i))
        end
        if #straight >= self.abn_sigil_min or (found_next and found_prev) or (starting_straight and (found_next or found_prev)) then break end
      end
    end
    local rank_transforms = {}
    while #straight < self.abn_sigil_min do
      local next_rank = rank_transforms[straight[#straight]] or straight[#straight].base.value
      local next_list = SMODS.Ranks[next_rank].straight_edge and #straight > 1 and {} or SMODS.Ranks[next_rank].next
      local prev_rank = rank_transforms[straight[1]] or straight[1].base.value
      local prev_list = {}
      if not SMODS.Ranks[prev_rank].straight_edge then
        for r, data in pairs(SMODS.Ranks) do
          for _, r2 in ipairs(data.next) do
            if r2 == prev_rank then
              table.insert(prev_list, r)
              break
            end
          end
        end
      end
      if #next_list == 0 and #prev_list == 0 then return true end
      if #next_list > 0 then
        table.insert(straight, table.remove(hand, 1))
        rank_transforms[straight[#straight]] = pseudorandom_element(next_list, self.key.."_next")
      end
      if #prev_list > 0 and #straight < 5 then
        table.insert(straight, 1, table.remove(hand, 1))
        rank_transforms[straight[1]] = pseudorandom_element(prev_list, self.key.."_prev")
      end
    end
    for _, c in ipairs(G.play.cards) do
      if c ~= straight[1] and c ~= straight[2] and c ~= straight[3] and c ~= straight[4] and c ~= straight[5] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      else
        local suit = not SMODS.has_no_suit(c) and pseudorandom_element(suitless_suit_pool, self.key.."_suit")
        if rank_transforms[c] or suit then
          SMODS.change_base(c, suit, rank_transforms[c])
          c:juice_up(0.3, 0.3)
          play_sound('card1', 1)
        end
      end
    end
  end,

  abn_artist_credits = { artist = "0kronix" },
}

ABN.Sigil {
  key = "gamigin",
  pos = { x = 4, y = 3 },
  abn_sigil_hand = "abn_Twilight Distillation",
  abn_sigil_min = 6,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card)
  end,

  abn_sigil_transform = function(self, card, hand)
    local straight = {table.remove(hand, 1)}
    local added = true
    while added and #straight < self.abn_sigil_min do
      added = false
      local next_map = {}
      local starting_straight = #straight == 1
      if not SMODS.Ranks[straight[#straight].base.value].straight_edge or starting_straight then
        for _, r in ipairs(SMODS.Ranks[straight[#straight].base.value].next) do
          next_map[r] = true
        end
      end
      local prev_map = {}
      if not SMODS.Ranks[straight[1].base.value].straight_edge or starting_straight then
        for r, data in pairs(SMODS.Ranks) do
          for _, r2 in ipairs(data.next) do
            if r2 == straight[1].base.value then
              prev_map[r] = true
              break
            end
          end
        end
      end
      local found_next, found_prev = false, false
      for i = #hand, 1, -1 do
        local r = hand[i].base.value
        if next_map[r] and not found_next then
          found_next = true
          added = true
          table.insert(straight, table.remove(hand, i))
        elseif prev_map[r] and not found_prev then
          found_prev = true
          added = true
          table.insert(straight, 1, table.remove(hand, i))
        end
        if #straight >= self.abn_sigil_min or (found_next and found_prev) or (starting_straight and (found_next or found_prev)) then break end
      end
    end
    local rank_transforms = {}
    while #straight < self.abn_sigil_min do
      local next_rank = rank_transforms[straight[#straight]] or straight[#straight].base.value
      local next_list = SMODS.Ranks[next_rank].straight_edge and #straight > 1 and {} or SMODS.Ranks[next_rank].next
      local prev_rank = rank_transforms[straight[1]] or straight[1].base.value
      local prev_list = {}
      if not SMODS.Ranks[prev_rank].straight_edge then
        for r, data in pairs(SMODS.Ranks) do
          for _, r2 in ipairs(data.next) do
            if r2 == prev_rank then
              table.insert(prev_list, r)
              break
            end
          end
        end
      end
      if #next_list == 0 and #prev_list == 0 then return true end
      if #next_list > 0 then
        table.insert(straight, table.remove(hand, 1))
        rank_transforms[straight[#straight]] = pseudorandom_element(next_list, self.key.."_next")
      end
      if #prev_list > 0 and #straight < 5 then
        table.insert(straight, 1, table.remove(hand, 1))
        rank_transforms[straight[1]] = pseudorandom_element(prev_list, self.key.."_prev")
      end
    end
    local suit_transforms = {}
    local light, dark, sl, wild, sl_wild, excess = {}, {}, {}, {}, {}, {}
    for _, c in ipairs(straight) do
      local tbl = nil
      if SMODS.has_any_suit(c) and SMODS.has_no_suit(c) then tbl = sl_wild
      elseif SMODS.has_any_suit(c) then tbl = wild
      elseif SMODS.has_no_suit(c) then tbl = sl
      elseif ABN.is_light(c) then tbl = light
      else tbl = dark
      end
      if tbl == sl_wild or tbl == wild or #tbl < 2 then
        table.insert(tbl, c)
      else
        table.insert(excess, c)
      end
    end
    while #sl < 2 and #sl_wild > 0 do table.insert(sl, table.remove(sl_wild, #sl_wild)) end
    wild = SMODS.merge_lists({wild}, {sl_wild})
    for _, cate in ipairs({dark, light}) do
      while #cate < 2 and #wild > 0 do table.insert(cate, table.remove(wild, #wild)) end
    end
    excess = SMODS.merge_lists({excess}, {wilds})
    for _, cate in ipairs({sl, dark, light}) do
      while #cate < 2 and #excess > 0 do
        table.insert(cate, table.remove(excess, #excess))
        if cate == sl then
          suit_transforms[cate[#cate]] = pseudorandom_element({"abn_suitless", "abn_Vortex"}, self.key.."_suit")
        else
          local pool = {}
          for suit, data in pairs(SMODS.Suits) do
            if ((cate == dark and data.shade == "dark") or (cate == light and data.shade == "light")) and suit ~= "abn_suitless" and suit ~= "abn_Vortex" then
              table.insert(pool, suit)
            end
          end
          suit_transforms[cate[#cate]] = pseudorandom_element(pool, self.key.."_suit")
        end
      end
    end
    for _, c in ipairs(G.play.cards) do
      if c ~= straight[1] and c ~= straight[2] and c ~= straight[3] and c ~= straight[4] and c ~= straight[5] and c ~= straight[6] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      elseif rank_transforms[c] or suit_transforms[c] then
        SMODS.change_base(c, suit_transforms[c], rank_transforms[c])
        c:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
  end,

  abn_artist_credits = { artist = "0kronix" },
}

ABN.Sigil {
  key = "barbatos",
  pos = { x = 5, y = 3 },
  abn_sigil_hand = "abn_Haunted Mansion",
  abn_sigil_min = 6,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card)
  end,

  abn_sigil_transform = function(self, card, hand)
    local targets = {}
	local sl_chances = {1, 1}
    for _, c in ipairs(hand) do
      if not targets[1] then
        targets[1] = c
        if SMODS.has_no_suit(c) then sl_chances[1] = sl_chances[1] + 1 end
      elseif targets[1].base.value ~= c.base.value then
        targets[2] = c
        if SMODS.has_no_suit(c) then sl_chances[2] = sl_chances[2] + 1 end
        break
      end
    end
    if #targets < 2 then return true end
    local others = {}
    for _, c in ipairs(hand) do
      if c ~= targets[1] and c ~= targets[2] then
        table.insert(others, c)
        if SMODS.has_no_suit(c) then
          local i = #others <= 2 and 1 or 2
          sl_chances[i] = sl_chances[i] + 1
        end
        if #others >= 4 then break end
      end
    end
    if #others < 4 then return true end
    for _, c in ipairs(G.play.cards) do
      if c ~= targets[1] and c ~= targets[2] and c ~= others[1] and c ~= others[2] and c ~= others[3] and c ~= others[4] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
    local suitless_trio = pseudorandom(self.key.."_which_trio", 1, sl_chances[1] + sl_chances[2]) <= sl_chances[1] and 1 or 2
    local suit_pool = {}
    for suit, data in pairs(SMODS.Suits) do
      if suit ~= "abn_suitless" and suit ~= "abn_Vortex" then
        table.insert(suit_pool, suit)
      end
    end
    for t = 1, 2 do
      for o = 1+2*(t-1), t*2 do
        local suit = nil
        if suitless_trio == t and not SMODS.has_no_suit(targets[t]) then
          suit = pseudorandom_element({"abn_suitless", "abn_Vortex"}, self.key.."_suit")
        elseif suitless_trio ~= t and SMODS.has_no_suit(targets[t]) then
          suit = pseudorandom_element(suit_pool, self.key.."_suit")
        end
        if suit then
          SMODS.change_base(targets[t], suit)
          targets[t]:juice_up(0.3, 0.3)
          play_sound('card1', 1)
        end
        suit = nil
        if suitless_trio == t and not SMODS.has_no_suit(others[o]) then
          suit = pseudorandom_element({"abn_suitless", "abn_Vortex"}, self.key.."_suit")
        elseif suitless_trio ~= t and SMODS.has_no_suit(others[o]) then
          suit = pseudorandom_element(suit_pool, self.key.."_suit")
        end
        if targets[t].base.value ~= others[o].base.value or suit then
          SMODS.change_base(others[o], suit, targets[t].base.value)
          others[o]:juice_up(0.3, 0.3)
          play_sound('card1', 1)
        end
      end
    end
  end,

  abn_artist_credits = { artist = "0kronix" },
}

ABN.Sigil {
  key = "savnok",
  pos = { x = 6, y = 3 },
  abn_sigil_hand = "abn_Emperium Spectrum",
  abn_sigil_min = 6,

  abn_sigil_filter = function(self, card, other_card)
    return not SMODS.has_no_rank(other_card) and (not SMODS.has_no_suit(other_card) or SMODS.has_any_suit(other_card))
  end,

  abn_sigil_transform = function(self, card, hand)
    local needed_ranks = { King = true, Ace = true, abn_11 = true, abn_12 = true, abn_13 = true, abn_14 = true }
    local rank_map = {}
    local suit_map = {}
    local card_map = {}
    local suit_changes = {}
    local targets = {}
    local others = {}
    for _, c in ipairs(hand) do
      local rank = tostring(c.base.value)
      if needed_ranks[rank] and not rank_map[rank] then
        rank_map[rank] = c
        card_map[c] = rank
      else
        table.insert(others, c)
      end
      if not SMODS.has_any_suit(c) then
        if suit_map[c.base.suit] then
          suit_changes[c] = true
        else
          suit_map[c.base.suit] = true
        end
      end
    end
    for rank in pairs(needed_ranks) do
      if not rank_map[rank] then
        rank_map[rank] = table.remove(others, 1)
        card_map[rank_map[rank]] = rank
      end
      table.insert(targets, rank_map[rank])
    end
    for _, c in ipairs(G.play.cards) do
      if not card_map[c] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      end
    end
    local suit_pool = {}
    for suit in pairs(SMODS.Suits) do
      if suit ~= "abn_suitless" and suit ~= "abn_Vortex" and not suit_map[suit] then
        table.insert(suit_pool, suit)
      end
    end
    for i, c in ipairs(targets) do
      local csuit, crank = nil, nil
      if c.base.value ~= card_map[c] then
        crank = card_map[c]
      end
      if suit_changes[c] then
        csuit = table.remove(suit_pool, pseudorandom(self.key.."_suit", 1, #suit_pool))
      end
      if csuit or crank then
        SMODS.change_base(c, csuit, crank)
        c:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
  end,

  abn_artist_credits = { artist = "0kronix" },
}

ABN.Sigil {
  key = "haagenti",
  pos = { x = 7, y = 3 },
  abn_sigil_hand = "abn_Divider Conquered",
  abn_sigil_min = 6,

  abn_sigil_transform = function(self, card, hand)
    local keep_cards = {}
    local suit_transforms = {}
    local light, dark, sl, wild, sl_wild, excess = {}, {}, {}, {}, {}, {}
    for _, c in ipairs(hand) do
      local tbl = nil
      if SMODS.has_any_suit(c) and SMODS.has_no_suit(c) then tbl = sl_wild
      elseif SMODS.has_any_suit(c) then tbl = wild
      elseif SMODS.has_no_suit(c) then tbl = sl
      elseif ABN.is_light(c) then tbl = light
      else tbl = dark
      end
      if tbl == sl_wild or tbl == wild or #tbl < 2 then
        table.insert(tbl, c)
        table.insert(keep_cards, c)
      else
        table.insert(excess, c)
      end
    end
    while #sl < 2 and #sl_wild > 0 do table.insert(sl, table.remove(sl_wild, #sl_wild)) end
    wild = SMODS.merge_lists({wild}, {sl_wild})
    for _, cate in ipairs({dark, light}) do
      while #cate < 2 and #wild > 0 do
        table.insert(cate, table.remove(wild, #wild))
        table.insert(keep_cards, cate[#cate])
      end
    end
    excess = SMODS.merge_lists({excess}, {wilds})
    for _, cate in ipairs({sl, dark, light}) do
      while #cate < 2 and #excess > 0 do
        table.insert(cate, table.remove(excess, #excess))
        table.insert(keep_cards, cate[#cate])
        if cate == sl then
          suit_transforms[cate[#cate]] = pseudorandom_element({"abn_suitless", "abn_Vortex"}, self.key.."_suit")
        else
          local pool = {}
          for suit, data in pairs(SMODS.Suits) do
            if ((cate == dark and data.shade == "dark") or (cate == light and data.shade == "light")) and suit ~= "abn_suitless" and suit ~= "abn_Vortex" then
              table.insert(pool, suit)
            end
          end
          suit_transforms[cate[#cate]] = pseudorandom_element(pool, self.key.."_suit")
        end
      end
    end
    for _, c in ipairs(G.play.cards) do
      if c ~= keep_cards[1] and c ~= keep_cards[2] and c ~= keep_cards[3] and c ~= keep_cards[4] and c ~= keep_cards[5] and c ~= keep_cards[6] then
        SMODS.destroy_cards(card, {colours = {G.C.RED}, dissolve_time_fac = 1.6})
      elseif suit_transforms[c] then
        SMODS.change_base(c, suit_transforms[c])
        c:juice_up(0.3, 0.3)
        play_sound('card1', 1)
      end
    end
  end,

  abn_artist_credits = { artist = "0kronix" },
}

SMODS.Consumable {
  key = "baphomet",
  set = "Spectral",
  pos = { x = 0, y = 4 },
  soul_pos = { x = 1, y = 4 },
  atlas = "AbandoniaSigils",
  cost = 4,

  can_use = function(self, card)
    return self.area == G.consumeables or #G.consumeables.cards < G.consumeables.config.card_limit + 1
  end,

  use = function(self, card, area, copier)
    local target_sigil = ABN.PokerHandToSigil[ABN.most_played_hand()]
	target_sigil = target_sigil and target_sigil.key

    if #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
      G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
      G.E_MANAGER:add_event(Event({
        func = function()
          -- Fallback for hands with no associated sigil
          SMODS.add_card(target_sigil and {key = target_sigil} or {set = "sigils"})
          G.GAME.consumeable_buffer = G.GAME.consumeable_buffer - 1
          return true
        end
      }))
    end
  end,
}
