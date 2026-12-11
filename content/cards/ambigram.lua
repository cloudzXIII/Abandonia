SMODS.Joker {
  key = 'ambigram',

  loc_vars = function(self, info_queue, card)
    return { vars = { card.ability.extra.asc_gain, card.ability.extra.mult, card.ability.extra.asc } }
  end,

  rarity = 3,
  atlas = 'ABNJokerSheet1',
  pos = { x = 5, y = 0 },
  cost = 6,
  discovered = false,
  blueprint_compat = true,

  config = { extra = { mult = 0, asc = 0, asc_gain = 0.25, mult_gain = 0 } },

  calculate = function(self, card, context)
    if context.before and not context.blueprint then
      local ranks = {}
      local sum = 0
      for _, c in ipairs(context.full_hand) do
        if SMODS.has_no_rank(c) then
          table.insert(ranks, false)
        else
          table.insert(ranks, c:get_id())
        end
      end
      for _, c in ipairs(context.scoring_hand) do
        if not SMODS.has_no_rank(c) then
          sum = sum + c.base.nominal
        end
      end

      for i = 1, #ranks do
        if ranks[i] ~= ranks[#ranks - i + 1] then
          return
        end
      end

      card.ability.extra.mult_gain = sum
      if sum > 0 then
        SMODS.scale_card(card, {
          ref_table = card.ability.extra,
          ref_value = "mult",
          scalar_value = "mult_gain",
          no_message = true
        })
      end
      SMODS.scale_card(card, {
        ref_table = card.ability.extra,
        ref_value = "asc",
        scalar_value = "asc_gain"
      })
    end
    if context.joker_main then
      return {mult = card.ability.extra.mult, asc = card.ability.extra.asc}
    end
  end,
  abn_artist_credits = {
    artist = "thingie53",
  },
}
