SMODS.Joker {
  key = 'jokerian_dogma',

  loc_vars = function(self, info_queue, card)
    local cae = card.ability.extra
    return {
      vars = {
        cae.asc,
      },
    }
  end,

  rarity = 3,
  atlas = 'ABNJokerSheet24',
  pos = { x = 5, y = 1 },
  cost = 8,
  discovered = false,
  blueprint_compat = true,

  config = {
    extra = {
      asc = 0.25,
    }
  },
  calculate = function(self, card, context)
    if context.individual and context.cardarea == G.play then
      local editions = { "e_foil", "e_polychrome", "e_holo", "e_negative" }
      if context.other_card.ability.set == "Enhanced" and context.other_card.edition and not ABN.table_contains(editions, context.other_card.edition.key) then
        return {
          asc = card.ability.extra.asc
        }
      end
    end
  end,

  abn_artist_credits = {
    artist = "Lucithecreature",
  },

  in_pool = function(self, args)
    local has_modded_suit = false
    local has_vanilla_suit = false
	for key, count in pairs(ABN.deck_state_table("suits")) do
	  if count > 0 then
        if SMODS.Suits[key].original_mod then
          has_modded_suit = true
        else
          has_vanilla_suit = true
        end
        if has_modded_suit and has_vanilla_suit then return true end
      end
	end
    return false
  end
}
