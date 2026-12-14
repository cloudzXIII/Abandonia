SMODS.Joker {
  key = 'joker_midnight',

  loc_vars = function(self, info_queue, card)
    if not card.edition or card.edition.key ~= card.ability.extra.edition then
      info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.extra.edition]
    end
    info_queue[#info_queue + 1] = ABN.suit_shade_tooltip("light")
    local tally = 0
    for _, c in ipairs(G.playing_cards or {}) do
      if c.edition and c.edition.key == card.ability.extra.edition then tally = tally + 1 end
    end
    return {
      vars = {
        card.ability.extra.asc,
        card.ability.extra.asc * tally,
        localize({ type = 'name_text', key = card.ability.extra.edition, set = "Edition" })
      }
    }
  end,

  rarity = 3,
  atlas = 'ABNJokerSheet3',
  pos = { x = 2, y = 1 },
  cost = 8,
  discovered = false,
  blueprint_compat = true,

  config = {
    extra = {
      asc = 0.05,
      edition = "e_abn_sunscourge"
    },
  },
  calculate = function(self, card, context)
    if context.debuff_card and ABN.is_light(context.debuff_card, true) and not context.blueprint then
      return { debuff = true }
    end
    if context.first_hand_drawn and context.hand_drawn[1] and not context.blueprint then
      if not context.hand_drawn[1].edition then
        context.hand_drawn[1]:juice_up()
        context.hand_drawn[1]:set_edition(card.ability.extra.edition, true)
      end
    end
    if context.joker_main then
      local tally = 0
      for _, c in ipairs(G.playing_cards) do
        if c.edition and c.edition.key == card.ability.extra.edition then tally = tally + 1 end
      end
      return {
        asc = card.ability.extra.asc * tally
      }
    end
  end,
  abn_artist_credits = {
    artist = "AmaibleYak"
  },
}
