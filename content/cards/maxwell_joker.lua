SMODS.Joker {
  key = 'maxwell_joker',

  loc_vars = function(self, info_queue, card)
    if not card.edition or card.edition.key ~= card.ability.extra.edition then
      info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.extra.edition]
    end
    return { vars = {
      card.ability.extra.xmult,
      localize({ type = 'name_text', key = card.ability.extra.edition, set = "Edition" }),
      card.ability.extra.asc
    }}
  end,

  rarity = 3,
  atlas = 'ABNJokerSheet3',
  pos = { x = 4, y = 0 },
  cost = 8,
  discovered = false,
  blueprint_compat = true,

  config = { extra = { xmult = 3.5, asc = 0.25, edition = "e_foil" } },

  calculate = function(self, card, context)
    if context.other_joker and context.other_joker.edition and context.other_joker.edition.key == card.ability.extra.edition and card ~= context.other_joker then
      return {
        asc = card.edition and card.edition.key == card.ability.extra.edition and card.ability.extra.asc,
        xmult = card.ability.extra.xmult,
        message_card = context.other_joker
      }
    end
    if context.individual and context.cardarea == G.play and context.other_card.edition and context.other_card.edition.key == card.ability.extra.edition then
      return {
        asc = card.edition and card.edition.key == card.ability.extra.edition and card.ability.extra.asc,
        xmult = card.ability.extra.xmult,
        message_card = context.other_card
      }
    end
  end,
  in_pool = function(self, args)
    if ABN.all_jokers(function(joker)
      if joker.edition and joker.edition.key == self.config.extra.edition then return end
    end) then return true end
    for _, card in ipairs(G.playing_cards or {}) do
      if card.edition and card.edition.key == self.config.extra.edition then return true end
    end
    return false
  end,
  abn_artist_credits = {
    artist = "Stellarblue",
  },
}
