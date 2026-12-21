SMODS.Joker {
  key = 'photopic_efficiency_joker',
  atlas = 'ABNJokerSheet28',
  pos = { x = 1, y = 5 },
  rarity = 3,
  cost = 10,
  blueprint_compat = true,
  eternal_compat = true,
  perishable_compat = true,

  config = {
    extra = {
      score = 400,
    }
  },

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.score,
      }
    }
  end,

  in_pool = function(self, args)
    return ABN.deck_state("editions", "e_foil") > 0 and ABN.deck_state("editions", "e_holo") > 0 and ABN.deck_state("editions", "e_polychrome") > 0
  end,

  calculate = function(self, card, context)
    if context.before and not context.blueprint then
      for _, scored_card in ipairs(context.scoring_hand) do
        if scored_card.edition and not scored_card.debuff then
          local is_even = ABN.is_even(scored_card)
          local is_odd = ABN.is_odd(scored_card)
          local new_edition = nil

          if scored_card.edition.key == 'e_foil' then
            if is_even then new_edition = 'e_abn_gloss'
            elseif is_odd then new_edition = 'e_abn_glitter' end
          elseif scored_card.edition.key == 'e_holo' then
            if is_even then new_edition = 'e_abn_iridescent'
            elseif is_odd then new_edition = 'e_abn_sparkling' end
          elseif scored_card.edition.key == 'e_polychrome' then
            if is_even then new_edition = 'e_abn_pearlescent'
            elseif is_odd then new_edition = 'e_abn_rgb' end
          end

          if new_edition then
            scored_card:set_edition(new_edition, true)
          end
        end
      end
    end

    if context.joker_main and card.edition and next(context.poker_hands["abn_Spectrum"]) then
      local times_played = G.GAME.hands[context.scoring_name].played
      return {
        score = card.ability.extra.score * times_played,
      }
    end
  end,

  abn_artist_credits = {
    artist = "Vlambambo",
  },
}
