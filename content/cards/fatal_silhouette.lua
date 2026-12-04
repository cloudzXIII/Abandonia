SMODS.Joker {
  key = 'fatal_silhouette',
  rarity = 2,
  atlas = 'ABNJokerSheet5',
  pos = { x = 7, y = 1 },
  cost = 4,
  discovered = false,
  blueprint_compat = true,
  config = { extra = { xchips = 2 } },

  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = { key = "abn_light_suit", set = "Other" }
    info_queue[#info_queue + 1] = { key = "abn_dark_suit", set = "Other" }
    info_queue[#info_queue + 1] = G.P_SEALS.abn_silver_seal
    return { vars = { card.ability.extra.xchips } }
  end,

  add_to_deck = function(self, card, from_debuff)
    if G.GAME.blind.in_blind then
	  for _, c in ipairs(G.playing_cards) do
		SMODS.recalc_debuff(c)
	  end
    end
  end,

  remove_from_deck = function(self, card, from_debuff)
    if G.GAME.blind.in_blind then
	  for _, c in ipairs(G.playing_cards) do
		SMODS.recalc_debuff(c)
	  end
    end
  end,

  calculate = function(self, card, context)
    if context.debuff_card and ABN.is_dark(context.debuff_card, false, true) then
      return { debuff = true }
    end

    -- Check individual cards in the played hand during scoring
    if context.individual and context.cardarea == G.play then
      -- Verify if the current card is Light and has the Silver seal using your helper functions
      if ABN.is_light(context.other_card) and context.other_card.seal == 'abn_silver' then
        local is_first_matching_card = false
        for i = 1, #context.scoring_hand do
          local scoring_card = context.scoring_hand[i]
          if ABN.is_light(scoring_card) and scoring_card.seal == 'abn_silver' then
            is_first_matching_card = (scoring_card == context.other_card)
            break
          end
        end

        if is_first_matching_card then
          return {
            xchips = card.ability.extra.xchips,
            card = card
          }
        end
      end
    end
  end,

  in_pool = function(self, args)
    for _, card in ipairs(G.playing_cards or {}) do
      if ABN.is_light(card) and card.seal == 'abn_silver' then
        return true
      end
    end
    return false
  end,

  abn_artist_credits = {
    artist = "Sustato",
  },
}
