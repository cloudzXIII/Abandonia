local consumable_debuffing_sticker_apply = function(card, val, source, type1, type2)
  for _, area in ipairs({G.consumeables, G.shop_jokers, G.pack_cards}) do
    for _, v in ipairs(area and area.cards or {}) do
      if v.ability and ((type1 and v.ability.set == type1) or (type2 and v.ability.set == type2)) then
        SMODS.debuff_card(v, val, source)
      end
    end
  end
end

local consumable_debuffing_sticker_calculate = function(card, context, source, type1, type2)
  if (context.card_added or context.modify_shop_card or context.modify_booster_card) and context.card.ability and ((type1 and context.card.ability.set == type1) or (type2 and context.card.ability.set == type2)) then
    SMODS.debuff_card(context.card, true, source)
  end

  if context.selling_self or ((context.selling_card or context.joker_type_destroyed) and context.card == card) then
    for _, area in ipairs({G.consumeables, G.shop_jokers, G.pack_cards}) do
	  for _, v in ipairs(area and area.cards or {}) do
	    if v.ability and ((type1 and v.ability.set == type1) or (type2 and v.ability.set == type2)) then
	      SMODS.debuff_card(v, false, source)
	    end
	  end
    end
  end
end

SMODS.Sticker {
  key = 'pump_up',
  atlas = "AbandoniaStickers",
  pos = { x = 1, y = 5 },
  badge_colour = HEX("fda0a5"),
  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability[self.key].mult,
      }
    }
  end,
  config = {
    mult = 10
  },
  calculate = function(self, card, context)
    if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
      SMODS.calculate_effect({ mult = card.ability[self.key].mult }, card)
    end
  end,
  
}

--#region Immortal
SMODS.Sticker {
  key = 'immortal',
  atlas = "AbandoniaStickers",
  pos = { x = 0, y = 0 },
  badge_colour = HEX("daa54e"),
  sets = { Joker = true },
  loc_vars = function(self, info_queue, card)
	if card.ability.abn_fragile then
		return {key = self.key.."_fragile"}
	end
  end,
  calculate = function(self, card, context)
    if context.check_eternal and context.other_card == card then
      return {
        no_destroy = true
      }
    end
  end
}

local set_debuff_ref = Card.set_debuff
function Card:set_debuff(should_debuff)
  set_debuff_ref(self, should_debuff)
  
  if self.ability.abn_immortal then
    self.debuff = false
    self.perma_debuff = false
  end
end

local can_sell_ref = Card.can_sell_card
function Card:can_sell_card(context)
  local result = can_sell_ref(self, context)
  if self.ability.abn_immortal then
    return true
  end
  return result
end

--#endregion

SMODS.Sticker {
  key = 'bullseye',
  atlas = "AbandoniaStickers",
  pos = { x = 4, y = 5 },
  badge_colour = HEX("3cb4ff"),
  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability[self.key].chips,
      }
    }
  end,
  config = {
    chips = 100
  },
  calculate = function(self, card, context)
    if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
      SMODS.calculate_effect({ chips = card.ability[self.key].chips }, card)
    end
  end,
}

SMODS.Sticker {
  key = 'shovel',
  atlas = "AbandoniaStickers",
  pos = { x = 1, y = 6 },
  badge_colour = HEX("a6a6a6"),
  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability[self.key].x_chips,
      }
    }
  end,
  config = {
    x_chips = 2
  },
  calculate = function(self, card, context)
    if (context.pre_joker or (context.main_scoring and context.cardarea == G.play)) and G.GAME.current_round.hands_played == 0 then
      SMODS.calculate_effect({ x_chips = card.ability[self.key].x_chips }, card)
    end
  end,
}

SMODS.Sticker {
  key = 'downgrade',
  atlas = "AbandoniaStickers",
  pos = { x = 4, y = 1 },
  badge_colour = HEX("b73d2f"),
  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability[self.key].mult,
      }
    }
  end,
  config = {
    mult = -5
  },
  calculate = function(self, card, context)
    if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
      SMODS.calculate_effect({ mult = card.ability[self.key].mult }, card)
    end
  end,
}

SMODS.Sticker {
  key = 'vessel',
  atlas = "AbandoniaStickers",
  pos = { x = 1, y = 1 },
  badge_colour = HEX("8a71e1"),
  config = {
    percent = 0.1
  },
  calculate = function(self, card, context)
    if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
      G.E_MANAGER:add_event(Event({
        trigger = 'before',
        delay = 0.0,
        func = function()
          G.GAME.blind.chips = math.floor(G.GAME.blind.chips + G.GAME.blind.chips * card.ability[self.key].percent)
          G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
          return true
        end
      }))
      SMODS.calculate_effect({ message = localize("k_abn_increased") }, card)
    end
  end,
}

SMODS.Sticker {
  key = "weight",
  atlas = "AbandoniaStickers",
  pos = { x = 1, y = 4 },
  badge_colour = HEX("676388"),
  sets = { Joker = true },
  
  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability[self.key].x_chips,
      }
    }
  end,
  config = {
    x_chips = 2
  },
  apply = function(self, card, val)
    card.ability[self.key] = val
    if val and self.config and next(self.config) then
      card.ability[self.key] = {}
      for k, v in pairs(self.config) do
        if type(v) == 'table' then
          card.ability[self.key][k] = copy_table(v)
        else
          card.ability[self.key][k] = v
          if k == 'card_limit' or k == 'extra_slots_used' then
            card.ability[k] = (card.ability[k] or 0) + v
          end
        end
      end
    end
    card.states.drag.can = not val
  end,
  calculate = function(self, card, context)
    if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
      SMODS.calculate_effect({ x_chips = card.ability[self.key].x_chips }, card)
    end
  end
}

--card.states.drag.can does not automatically save between runs, so it needs to be restored manually
local old_start_run = Game.start_run
function Game:start_run(args)
	old_start_run(self, args)

	ABN.all_jokers(function(joker)
		if joker.ability.abn_weight then
			joker.states.drag.can = false
		end
	end)
end

--region Crown: Card cannot change editions
SMODS.Sticker {
  key = "crown",
  atlas = "AbandoniaStickers",
  pos = { x = 2, y = 5 },
  badge_colour = HEX("fdcf51"),
  config = {},
}
local set_edition_ref = Card.set_edition
function Card:set_edition(edition, immediate, silent)
  if self.ability.abn_crown then
    return
  end
  return set_edition_ref(self, edition, immediate, silent)
end

--#endregion

SMODS.Sticker {
  key = "flip",
  atlas = "AbandoniaStickers",
  pos = { x = 0, y = 2 },
  badge_colour = HEX("1f4a8f"),
  
  config = {},
  calculate = function(self, card, context)
    if context.after then
      card:flip()
    end
  end
}

SMODS.Sticker {
  key = "fragile",
  atlas = "AbandoniaStickers",
  pos = { x = 3, y = 3 },
  badge_colour = HEX("e6d5c3"),
  sets = { Default = true },
  
  loc_vars = function(self, info_queue, card)
    local numerator, denominator = SMODS.get_probability_vars(card, card.ability[self.key].base,
    card.ability[self.key].odds, 'abn_fragile')
	local key = self.key
	if card.ability.eternal then
		key = key.."_eternal"
	end
    return {
      key = key,
      vars = {
        numerator,
        denominator
      }
    }
  end,
  config = {
    base = 1,
    odds = 4
  },
  calculate = function(self, card, context)
    if card.ability.abn_immortal then return end
    if context.destroy_card and context.cardarea == G.play and context.destroy_card == card and
    SMODS.pseudorandom_probability(card, 'abn_fragile', card.ability[self.key].base, card.ability[self.key].odds) then
      card.glass_trigger = true
      return { remove = true }
    end
    if (context.pre_joker or (context.main_scoring and context.cardarea == G.play)) and not ABN.blackmore_isnt_fragile(card) and SMODS.pseudorandom_probability(card, 'abn_fragile', card.ability[self.key].base, card.ability[self.key].odds) then
      G.E_MANAGER:add_event(Event({
        trigger = 'before',
        delay = 0.0,
        func = function()
          card:shatter()
          SMODS.calculate_context({ joker_type_destroyed = true, card = card, shatters = true })
          return true
        end
      }))
    end
  end
}
SMODS.Sticker {
  key = "abn_possibility",
  atlas = "AbandoniaStickers",
  pos = { x = 2, y = 1 },
  badge_colour = HEX("469c79"),
  config = {},
  calculate = function(self, card, context)
    if context.press_play and G.GAME.current_round.hands_played == 0 then
      G.GAME.abn_possibility_sticker = true
      SMODS.calculate_effect({ message = "Active!", colour = G.C.GREEN }, card)
    end
  end
}

SMODS.Sticker({
  key = "question_mark",
  atlas = "AbandoniaStickers",
  pos = { x = 2, y = 0 },
  badge_colour = HEX("e5e4e2"),
  config = {},
  
  calculate = function(self, card, context)
    if context.before then
      for i = 1, #context.scoring_hand do
        context.scoring_hand[i]:change_suit('abn_suitless')
      end
    end
  end
})

SMODS.Sticker({
  key = "square",
  atlas = "AbandoniaStickers",
  pos = { x = 0, y = 1 },
  badge_colour = HEX("95d5f5"),
  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability[self.key].x_chips,
      }
    }
  end,
  config = {
    x_chips = 4
  },
  
  calculate = function(self, card, context)
    if context.individual and context.cardarea == G.play then
      if context.scoring_hand[1] == context.other_card then
        return {
          x_chips = card.ability[self.key].x_chips,
        }
      end
    end
  end
})

SMODS.Sticker({
  key = "lightning_bolt",
  atlas = "AbandoniaStickers",
  pos = { x = 0, y = 7 },
  badge_colour = HEX("83e9f8"),
  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability[self.key].repetitions,
      }
    }
  end,
  config = {
    repetitions = 1
  },
  
  calculate = function(self, card, context)
    if context.repetition and context.cardarea == G.play then
      local first_number = nil
      for i = 1, #context.scoring_hand do
        if ABN.is_number(context.scoring_hand[i]) then
          first_number = context.scoring_hand[i]
          break
        end
      end
      
      if context.other_card == first_number then
        return {
          message = localize('k_again_ex'),
          repetitions = card.ability[self.key].repetitions,
          card = card
        }
      end
    end
  end
})

SMODS.Sticker({
  key = "top_hat",
  atlas = "AbandoniaStickers",
  pos = { x = 1, y = 7 },
  badge_colour = HEX("5e7977"),
  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability[self.key].repetitions,
      }
    }
  end,
  config = {
    repetitions = 1
  },
  
  calculate = function(self, card, context)
    if context.repetition and context.cardarea == G.play then
      local first_enhanced = nil
      for i = 1, #context.scoring_hand do
        if context.scoring_hand[i].ability.set == "Enhanced" then
          first_enhanced = context.scoring_hand[i]
          break
        end
      end
      
      if context.other_card == first_enhanced then
        return {
          message = localize('k_again_ex'),
          repetitions = card.ability[self.key].repetitions,
          card = card
        }
      end
    end
  end
})

SMODS.Sticker({
  key = "cat_eye",
  atlas = "AbandoniaStickers",
  pos = { x = 2, y = 7 },
  badge_colour = HEX("74cca8"),
  loc_vars = function(self, info_queue, card)
  end,
  config = {
    repetitions = 1
  },
  
  calculate = function(self, card, context)
    if context.repetition and context.cardarea == G.play then
      -- Find the first Ace in the scoring hand
      local first_ace = nil
      for i = 1, #context.scoring_hand do
        if context.scoring_hand[i]:get_id() == 14 then
          first_ace = context.scoring_hand[i]
          break
        end
      end
      
      -- If the current card being evaluated is that specific first Ace
      if context.other_card == first_ace then
        return {
          message = localize('k_again_ex'),
          repetitions = card.ability[self.key].repetitions,
          card = card
        }
      end
    end
  end
})

SMODS.Sticker({
  key = "negative_plus",
  atlas = "AbandoniaStickers",
  pos = { x = 1, y = 0 },
  badge_colour = HEX("454e4d"),
  config = {},
  
  calculate = function(self, card, context)
    if context.after and G.GAME.current_round.hands_left == 0 then
      local target = pseudorandom_element(context.scoring_hand, "abn_negative_plus")
      target:set_edition("e_negative", true)
      return { message = localize('k_negative'), colour = G.C.DARK_EDITION }
    end
  end
})

SMODS.Sticker({
  key = "eraser",
  atlas = "AbandoniaStickers",
  pos = { x = 3, y = 0 },
  badge_colour = HEX("ffffff"),
  config = {},
  
  calculate = function(self, card, context)
    if context.before then
      local left = context.scoring_hand[1]
      if left and left.ability.set == "Enhanced" then
        left:set_ability('c_base', true)
        return { message = localize('k_cleared'), colour = G.C.WHITE }
      end
    end
  end
})

SMODS.Sticker {
  key = "lucky",
  atlas = "AbandoniaStickers",
  pos = { x = 4, y = 0 },
  badge_colour = HEX("75ce84"),
  
  loc_vars = function(self, info_queue, card)
    local numerator, denominator = SMODS.get_probability_vars(card, card.ability[self.key].base,
    card.ability[self.key].odds, 'abn_lucky')
    return {
      vars = {
        numerator,
        denominator,
        card.ability[self.key].dollars,
      }
    }
  end,
  config = {
    base = 1,
    odds = 6,
    dollars = 10
  },
  calculate = function(self, card, context)
    if context.individual and context.cardarea == G.play and
    SMODS.pseudorandom_probability(card, 'abn_fragile', card.ability[self.key].base, card.ability[self.key].odds) then
      return {
        mult = card.ability[self.key].dollars
      }
    end
  end
}

SMODS.Sticker {
  key = 'glove_hand',
  atlas = "AbandoniaStickers",
  pos = { x = 4, y = 6 },
  badge_colour = HEX("fd5f55"),
  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability[self.key].discards,
      }
    }
  end,
  config = {
    discards = 1
  },
  calculate = function(self, card, context)
    if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
      ease_discard(card.ability[self.key].discards)
    end
  end,
}

SMODS.Sticker {
  key = 'spicy',
  atlas = "AbandoniaStickers",
  pos = { x = 3, y = 5 },
  badge_colour = HEX("eb6b43"),
  
  calculate = function(self, card, context)
    -- Trigger at the end of scoring if the round is won
    if context.final_scoring_step then
      local current_score = SMODS.calculate_round_score()
      local target_score = G.GAME.blind.chips
      
      if current_score > target_score then
        -- Define the specific keys we are allowed to double
        local valid_keys = {
          chips = true,
          mult = true,
        }
        
        local doubled = false
        
        
        if type(card.ability.extra) == "table" then
          for k, v in pairs(card.ability.extra) do
            if valid_keys[k] and type(v) == "number" then
              card.ability.extra[k] = v * 2
              doubled = true
            end
          end
        elseif type(card.ability.extra) == "number" then
          
        end
        
        for k, v in pairs(card.ability) do
          if valid_keys[k] and type(v) == "number" then
            card.ability[k] = v * 2
            doubled = true
          end
        end
        
        if doubled then
          return {
            message = 'Spicy!',
            colour = HEX("eb6b43"),
            card = card
          }
        end
      end
    end
  end,
}

SMODS.Sticker {
  key = 'x',
  atlas = "AbandoniaStickers",
  pos = { x = 2, y = 3 },
  badge_colour = HEX("f2994b"),
  config = { xmult = 5 },
  loc_vars = function(self, info_queue, card)
    return { vars = { (card.ability[self.key] and card.ability[self.key].xmult) or self.config.xmult } }
  end,
  
  calculate = function(self, card, context)
    -- If we found debuffed cards, return the XMult
    if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
      for i, scoring_card in ipairs(context.scoring_hand) do
        if scoring_card.debuff then
          SMODS.calculate_effect({ xmult = card.ability[self.key].xmult }, card)
        end
      end
    end
  end,
}



SMODS.Sticker {
  key = 'spade',
  atlas = "AbandoniaStickers",
  pos = { x = 1, y = 2 },
  badge_colour = HEX("3c4368"),
  
  calculate = function(self, card, context)
    for _, _card in ipairs(G.playing_cards or {}) do
      if not _card:is_suit("Spades") then
        _card:set_debuff(true)
      end
    end
    if context.individual and context.cardarea == G.play then
      if context.other_card:is_suit("Spades") then
        return {
          chips = context.other_card.base.nominal * 2
        }
      end
    end
  end,
}

SMODS.Sticker {
  key = 'heart',
  atlas = "AbandoniaStickers",
  pos = { x = 2, y = 2 },
  badge_colour = HEX("f03464"),
  
  calculate = function(self, card, context)
    for _, _card in ipairs(G.playing_cards or {}) do
      if not _card:is_suit("Hearts") then
        _card:set_debuff(true)
      end
    end
    if context.individual and context.cardarea == G.play then
      if context.other_card:is_suit("Hearts") then
        return {
          chips = context.other_card.base.nominal * 2
        }
      end
    end
  end,
}

SMODS.Sticker {
  key = 'club',
  atlas = "AbandoniaStickers",
  pos = { x = 3, y = 2 },
  badge_colour = HEX("235955"),
  
  calculate = function(self, card, context)
    for _, _card in ipairs(G.playing_cards or {}) do
      if not _card:is_suit("Clubs") then
        _card:set_debuff(true)
      end
    end
    if context.individual and context.cardarea == G.play then
      if context.other_card:is_suit("Clubs") then
        return {
          chips = context.other_card.base.nominal * 2
        }
      end
    end
  end,
}

SMODS.Sticker {
  key = 'diamond',
  atlas = "AbandoniaStickers",
  pos = { x = 4, y = 2 },
  badge_colour = HEX("f06b3f"),
  
  calculate = function(self, card, context)
    for _, _card in ipairs(G.playing_cards or {}) do
      if not _card:is_suit("Diamonds") then
        _card:set_debuff(true)
      end
    end
    if context.individual and context.cardarea == G.play then
      if context.other_card:is_suit("Diamonds") then
        return {
          chips = context.other_card.base.nominal * 2
        }
      end
    end
  end,
}


SMODS.Sticker {
  key = 'daytime',
  atlas = "AbandoniaStickers",
  pos = { x = 0, y = 3 },
  badge_colour = HEX("eba61c"),
  
  apply = function(self, card, val)
    card.ability[self.key] = val
    for _, _card in ipairs(G.playing_cards or {}) do
      if ABN.is_dark(_card, true) then
        SMODS.debuff_card(_card, val, "abn_daytime_sticker")
      end
    end
  end,
  
  calculate = function(self, card, context)
    if context.playing_card_added then
      for _, _card in ipairs(context.cards) do
        if ABN.is_dark(_card, true) then
          SMODS.debuff_card(_card, true, "abn_daytime_sticker")
        end
      end
    elseif (context.modify_shop_card or context.modify_booster_card) and ABN.is_dark(context.card, true) then
      SMODS.debuff_card(context.card, true, "abn_daytime_sticker")
    elseif context.individual and context.cardarea == G.play then
      if ABN.is_light(context.other_card) then
        return {
          chips = context.other_card.base.nominal * 2
        }
      end
    end
  end,
}

SMODS.Sticker {
  key = 'nighttime',
  atlas = "AbandoniaStickers",
  pos = { x = 1, y = 3 },
  badge_colour = HEX("435b8c"),
  
  apply = function(self, card, val)
    card.ability[self.key] = val
    for _, _card in ipairs(G.playing_cards or {}) do
      if ABN.is_light(_card, true) then
        SMODS.debuff_card(_card, val, "abn_nighttime_sticker")
      end
    end
  end,

  calculate = function(self, card, context)
    if context.playing_card_added then
      for _, _card in ipairs(context.cards) do
        if ABN.is_light(_card, true) then
          SMODS.debuff_card(_card, true, "abn_nighttime_sticker")
        end
      end
    elseif (context.modify_shop_card or context.modify_booster_card) and ABN.is_light(context.card, true) then
      SMODS.debuff_card(context.card, true, "abn_nighttime_sticker")
    elseif context.individual and context.cardarea == G.play then
      if ABN.is_dark(context.other_card) then
        return {
          chips = context.other_card.base.nominal * 2
        }
      end
    end
  end,
}

SMODS.Sticker {
  key = 'even_legacy',
  atlas = "AbandoniaStickers",
  pos = { x = 0, y = 8 },
  badge_colour = HEX("fd5f55"),
  
  calculate = function(self, card, context)
    if context.individual and context.cardarea == G.play then
      if ABN.is_even(context.other_card) then
        return {
          chips = context.other_card.base.nominal * 3
        }
      elseif ABN.is_odd(context.other_card) then
        return {
          chips = 1
        }
      end
    end
  end,
}

SMODS.Sticker {
  key = 'odd_legacy',
  atlas = "AbandoniaStickers",
  pos = { x = 0, y = 12 },
  badge_colour = HEX("009cfd"),
  
  calculate = function(self, card, context)
    if context.individual and context.cardarea == G.play then
      if ABN.is_odd(context.other_card) then
        return {
          chips = context.other_card.base.nominal * 3
        }
      elseif ABN.is_even(context.other_card) then
        return {
          chips = 1
        }
      end
    end
  end,
}

SMODS.Sticker {
  key = 'jimbo_legacy',
  atlas = "AbandoniaStickers",
  pos = { x = 1, y = 12 },
  badge_colour = HEX("009cfd"),
  
  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability[self.key].chips,
      }
    }
  end,
  config = {
    chips = 50
  },
  
  calculate = function(self, card, context)
    if context.joker_main then
      local triggered = false
      ABN.all_jokers(function(v)
        if v:is_rarity("Common") then
          triggered = true
          SMODS.calculate_effect(
            { chips = self.config.chips, juice_card = v, message_card = v },
          card)
          return true
        end
      end)
    end
    if triggered then return nil, true end
  end
}

SMODS.Sticker {
  key = 'rejok_legacy',
  atlas = "AbandoniaStickers",
  pos = { x = 2, y = 12 },
  badge_colour = HEX("fda200"),
  
  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability[self.key].chips,
      }
    }
  end,
  config = {
    chips = 100
  },
  
  calculate = function(self, card, context)
    if context.joker_main then
      local triggered = false
      ABN.all_jokers(function(v)
        if v:is_rarity("Uncommon") then
          triggered = true
          SMODS.calculate_effect(
            { chips = self.config.chips, juice_card = v, message_card = v },
          card)
          return true
        end
      end)
      if triggered then return nil, true end
    end
  end,
}

SMODS.Sticker {
  key = 'obmij_legacy',
  atlas = "AbandoniaStickers",
  pos = { x = 3, y = 12 },
  badge_colour = HEX("fd5f55"),
  
  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability[self.key].mult,
      }
    }
  end,
  config = {
    mult = 20
  },
  
  calculate = function(self, card, context)
    if context.joker_main then
      local triggered = false
      ABN.all_jokers(function(v)
        if v:is_rarity("Rare") then
          triggered = true
          SMODS.calculate_effect(
            { mult = self.config.mult, juice_card = v, message_card = v },
          card)
          return true
        end
      end)
      if triggered then return nil, true end
    end
  end,
}

SMODS.Sticker {
  key = 'jester_legacy',
  atlas = "AbandoniaStickers",
  pos = { x = 4, y = 12 },
  badge_colour = HEX("009cfd"),
  
  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability[self.key].mult,
      }
    }
  end,
  config = {
    mult = 40
  },
  
  calculate = function(self, card, context)
    if context.joker_main then
      local triggered = false
      ABN.all_jokers(function(v)
        if v:is_rarity("abn_SuperRare") then
          triggered = true
          SMODS.calculate_effect(
            { mult = self.config.mult, juice_card = v, message_card = v },
          card)
          return true
        end
      end)
      if triggered then return nil, true end
    end
  end,
}

SMODS.Sticker {
  key = 'currency',
  atlas = "AbandoniaStickers",
  pos = { x = 3, y = 6 },
  badge_colour = HEX("86c06b"),
  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability[self.key].dollars,
      }
    }
  end,
  config = {
    dollars = 1
  },
  calculate = function(self, card, context)
    if context.pre_joker or (context.main_scoring and context.cardarea == G.play) then
      SMODS.calculate_effect({ dollars = card.ability[self.key].dollars }, card)
    end
  end,
}

SMODS.Sticker {
  key = 'chain',
  atlas = "AbandoniaStickers",
  pos = { x = 0, y = 6 },
  badge_colour = HEX("537df2"),
  loc_vars = function(self, info_queue, card)
  end,
  config = {
  },
  calculate = function(self, card, context)
    if context.pre_discard then
      local hand_count = #G.hand.cards
      for i = 1, hand_count do
        draw_card(G.hand, G.discard, i * 100 / hand_count, 'down', nil, nil, 0.07)
      end
    end
  end,
}

SMODS.Sticker {
  key = 'aim',
  atlas = "AbandoniaStickers",
  pos = { x = 2, y = 8 },
  badge_colour = HEX("ee7270"),
  loc_vars = function(self, info_queue, card)
  end,
  config = {
  },
  
  set_ability = function(self, card)
    if card.config.center.set == 'Joker' then
      card.states.drag.can = false
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.7,
        func = function()
          local in_use = {}
          for _, joker in pairs(card.area.cards) do
            if joker.ability and joker.ability.extra.aim then
              in_use[joker.ability.extra.aim] = true
            end
          end
          if #card.area.cards == 1 then in_use[1] = false end
          local position = pseudorandom(pseudoseed('aim_joker'), 1, #card.area.cards)
          while in_use[position] do
            position = pseudorandom(pseudoseed('aim_joker_reroll'), 1, #card.area.cards)
          end
          card.ability.extra.aim = position
          return true
        end
      }))
    end
  end,
  calculate = function(self, card, context)
    if context.after and card.config.center.set == 'Joker' then
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.7,
        func = function()
          local in_use = {}
          for _, joker in pairs(card.area.cards) do
            if joker.ability and joker.ability.extra.aim then
              in_use[joker.ability.extra.aim] = true
            end
          end
          if #card.area.cards == 1 then in_use[1] = false end
          local position = pseudorandom(pseudoseed('aim_joker'), 1, #card.area.cards)
          while in_use[position] do
            position = pseudorandom(pseudoseed('aim_joker_reroll'), 1, #card.area.cards)
          end
          card.ability.extra.aim = position
          card.states.drag.can = false
          return true
        end
      }))
      return {
        message = '!',
        colour = self.badge_colour
      }
    end
  end
}

SMODS.Sticker {
  key = 'stinker',
  atlas = "AbandoniaStickers",
  pos = { x = 3, y = 8 },
  badge_colour = HEX("86e631"),
  loc_vars = function(self, info_queue, card)
  end,
  config = {
  },
  apply = function(self, card, val)
    card.ability[self.key] = val
    consumable_debuffing_sticker_apply(card, val, "spectraldebuff", "Spectral")
  end,
  
  calculate = function(self, card, context)
    consumable_debuffing_sticker_calculate(card, context, "spectraldebuff", "Spectral")
  end,
  
}


SMODS.Sticker {
  key = 'bug',
  atlas = "AbandoniaStickers",
  pos = { x = 3, y = 11 },
  badge_colour = HEX("6462EC"),
  
  apply = function(self, card, val)
    card.ability[self.key] = val
    consumable_debuffing_sticker_apply(card, val, "tarotdebuff", "Tarot")
  end,
  
  calculate = function(self, card, context)
    consumable_debuffing_sticker_calculate(card, context, "tarotdebuff", "Tarot")
  end,
  
}
SMODS.Sticker {
  key = 'martini',
  atlas = "AbandoniaStickers",
  pos = { x = 1, y = 11 },
  badge_colour = HEX("DB8B93"),
  
  apply = function(self, card, val)
    card.ability[self.key] = val
    consumable_debuffing_sticker_apply(card, val, "planetdebuff", "Planet")
  end,
  
  calculate = function(self, card, context)
    consumable_debuffing_sticker_calculate(card, context, "planetdebuff", "Planet")
  end,
  
}

SMODS.Sticker {
  key = 'lightbulb',
  atlas = "AbandoniaStickers",
  pos = { x = 3, y = 4 },
  badge_colour = HEX("34C9EA"),
  
  apply = function(self, card, val)
    card.ability[self.key] = val
    consumable_debuffing_sticker_apply(card, val, "lightbulbdebuff", "program_pack", "solid_state")
  end,
  
  calculate = function(self, card, context)
    consumable_debuffing_sticker_calculate(card, context, "lightbulbdebuff", "program_pack", "solid_state")
  end,
  
}

SMODS.Sticker {
  key = 'pawn',
  atlas = "AbandoniaStickers",
  pos = { x = 1, y = 10 },
  badge_colour = HEX("C59873"),
  
  apply = function(self, card, val)
    card.ability[self.key] = val
    consumable_debuffing_sticker_apply(card, val, "pawndebuff", "astro_cards", "sigils")
  end,
  
  calculate = function(self, card, context)
    consumable_debuffing_sticker_calculate(card, context, "pawndebuff", "astro_cards", "sigils")
  end,
  
}

SMODS.Sticker {
  key = 'road_block',
  atlas = "AbandoniaStickers",
  pos = { x = 0, y = 4 },
  badge_colour = HEX("4F6367"),
  
  loc_vars = function(self, info_queue, card)
  end,
  config = {
  },
  apply = function(self, card, val)
    card.ability[self.key] = val
  end,
  
  calculate = function(self, card, context)
    if context.first_hand_drawn and not context.blueprint then
      local eval = function() return G.GAME.current_round.hands_played == 0 and not G.RESET_JIGGLES end
      juice_card_until(card, eval, true)
    end
    if context.final_scoring_step and G.GAME.current_round.hands_played == 0 then
      return {
        xchips = 0,
        xmult = 0,
        xscore = 0,
      }
    end
  end,
  
}

SMODS.Sticker {
  key = 'matchstick',
  atlas = "AbandoniaStickers",
  pos = { x = 3, y = 9 },
  badge_colour = HEX("E09C60"),
  loc_vars = function(self, info_queue, card)
  end,
  config = {
  },
  apply = function(self, card, val)
    card.ability[self.key] = val
  end,
  
  calculate = function(self, card, context)
    if context.after and context.main_eval and not context.game_over and not context.blueprint then
      if SMODS.last_hand_oneshot then
        SMODS.destroy_cards(card)     
      end
    end
  end,
  
}

SMODS.Sticker {
  key = 'tnt',
  atlas = "AbandoniaStickers",
  pos = { x = 1, y = 9 },
  badge_colour = HEX("F71D1D"),
  loc_vars = function(self, info_queue, card)
    return { vars = {self.config.extra.xmult}}
  end,
  config = {
    extra = { 
      xmult = 2, 
    }
  },
  apply = function(self, card, val)
    card.ability[self.key] = val
  end,
  
  calculate = function(self, card, context)
    if context.joker_main then
      return { xmult = self.config.extra.xmult }
    end
    if context.after then
      local die = pseudorandom_element(G.hand.cards,pseudoseed("abn_tnt"))
      if die then
        G.E_MANAGER:add_event(Event({
          func = function()
            SMODS.destroy_cards(die)
            return true
          end
        }))
      end
      
    end
  end,
  
}

SMODS.Sticker {
  key = 'bomb',
  atlas = "AbandoniaStickers",
  pos = { x = 4, y = 8 },
  badge_colour = HEX("506765"),
  loc_vars = function(self, info_queue, card)
  end,
  config = {
  },
  apply = function(self, card, val)
    card.ability[self.key] = val
  end,
  
  calculate = function(self, card, context)
    if context.after and context.main_eval and not context.game_over and not context.blueprint then
      if SMODS.last_hand_oneshot then
        G.E_MANAGER:add_event(Event({
          func = function()
            SMODS.destroy_cards(G.play.cards)
            return true
          end
        }))
      end
    end
  end,
  
}

SMODS.Sticker {
  key = 'cigarettes',
  atlas = "AbandoniaStickers",
  pos = { x = 2, y = 9 },
  badge_colour = HEX("A62222"),
  apply = function(self, card, val)
    card.ability[self.key] = val
  end,
  
  calculate = function(self, card, context)
    if context.after then
      local die = pseudorandom_element(G.playing_cards,pseudoseed("abn_tnt"))
      if die then
        G.E_MANAGER:add_event(Event({
          func = function()
            SMODS.destroy_cards(die)
            return true
          end
        }))
      end
      
    end
  end,
  
}
SMODS.Sticker {
  key = 'platano',
  atlas = "AbandoniaStickers",
  pos = { x = 3, y = 10 },
  badge_colour = HEX("97DB54"),
  loc_vars = function(self, info_queue, card)
    local n, d = SMODS.get_probability_vars(card,self.config.extra.n,self.config.extra.d,"abn_platano",pseudoseed("abn_platano"))
    return { vars = {self.config.extra.emult, n, d}}
  end,
  config = {
    extra = { 
      emult = 2,
      n = 1,
      d = 4,
    }
  },
  apply = function(self, card, val)
    card.ability[self.key] = val
  end,
  
  calculate = function(self, card, context)
    if context.joker_main then
      return { emult = self.config.extra.emult }
    end
    if context.after and SMODS.pseudorandom_probability(card,pseudoseed("abn_platano"),self.config.extra.n,self.config.extra.d,"abn_platano") then
      if ABN.count_jokers() > 0 then
        G.E_MANAGER:add_event(Event({
          func = function()
            SMODS.destroy_cards(ABN.all_jokers())
            return true
          end
        }))
      end
    end
  end,
  
}

SMODS.Sticker {
  key = 'unholy_relic',
  atlas = "AbandoniaStickers",
  pos = { x = 4, y = 10 },
  badge_colour = HEX("5E5E5E"),
  
  apply = function(self, card, val)
    card.ability[self.key] = val
    consumable_debuffing_sticker_apply(card, val, "unholy_relicdebuff", "ruinous_power", "nightshift_cards")
  end,
  
  calculate = function(self, card, context)
    consumable_debuffing_sticker_calculate(card, context, "unholy_relicdebuff", "ruinous_power", "nightshift_cards")
  end,
  
}

SMODS.Sticker {
  key = 'cowboy_hat',
  atlas = "AbandoniaStickers",
  pos = { x = 0, y = 9 },
  badge_colour = HEX("4B3B3B"),
  
  apply = function(self, card, val)
    card.ability[self.key] = val
    consumable_debuffing_sticker_apply(card, val, "cowboy_hatdebuff", "weather_report", "lexica")
  end,
  
  calculate = function(self, card, context)
    consumable_debuffing_sticker_calculate(card, context, "cowboy_hatdebuff", "weather_report", "lexica")
  end,
  
}

SMODS.Sticker {
  key = 'cactus',
  atlas = "AbandoniaStickers",
  pos = { x = 0, y = 11 },
  badge_colour = HEX("FFEAA6"),
  
  apply = function(self, card, val)
    card.ability[self.key] = val
    consumable_debuffing_sticker_apply(card, val, "cactusdebuff", "artistry_cards", "calligraphy")
  end,
  
  calculate = function(self, card, context)
    consumable_debuffing_sticker_calculate(card, context, "cactusdebuff", "artistry_cards", "calligraphy")
  end
}

SMODS.Sticker {
  key = 'gelato',
  atlas = "AbandoniaStickers",
  pos = { x = 2, y = 11 },
  badge_colour = HEX("f6b3ff"),
  
  apply = function(self, card, val)
    card.ability[self.key] = val
    consumable_debuffing_sticker_apply(card, val, "gelatodebuff", "atomic", "algebraic")
  end,
  
  calculate = function(self, card, context)
    consumable_debuffing_sticker_calculate(card, context, "gelatodebuff", "atomic", "algebraic")
  end
}

SMODS.Sticker {
  key = 'technical_error',
  atlas = "AbandoniaStickers",
  pos = { x = 4, y = 4 },
  badge_colour = HEX("f2994b"),
  
  apply = function(self, card, val)
    card.ability[self.key] = val
    consumable_debuffing_sticker_apply(card, val, "technicalerrordebuff", "ram", "periodic")
  end,
  
  calculate = function(self, card, context)
    consumable_debuffing_sticker_calculate(card, context, "technicalerrordebuff", "ram", "periodic")
  end
}

SMODS.Sticker {
  key = 'emoji',
  atlas = "AbandoniaStickers",
  pos = { x = 4, y = 3 },
  badge_colour = HEX("47a3ff"),
  
  apply = function(self, card, val)
    card.ability[self.key] = val
    consumable_debuffing_sticker_apply(card, val, "emojidebuff", "tonality", "paradox")
  end,
  
  calculate = function(self, card, context)
    consumable_debuffing_sticker_calculate(card, context, "emojidebuff", "tonality", "paradox")
  end
}


