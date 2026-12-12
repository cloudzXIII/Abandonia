SMODS.Joker {
  key = 'sloth',
  loc_vars = function(self, info_queue, card)
    local x_mult = card.ability.extra.x_mult*ABN.get_unique_played_poker_hands()
    return {
      vars = {
        x_mult,
        card.ability.extra.x_mult,
      }
    }
  end,

  rarity = 1,
  atlas = 'ABNJokerSheet14',
  pos = { x = 3, y = 0 },
  cost = 1,
  discovered = false,
  blueprint_compat = true,

  config = {
    extra = {
      x_mult=0.5,
    },

  },

  calculate = function(self, card, context)
    if context.joker_main and G.GAME.current_round.hands_left == 0 then
        return {
            x_mult=card.ability.extra.x_mult*ABN.get_unique_played_poker_hands()
        }
    end
  end,

  add_to_deck = function(self, card, from_debuff)
    if not card.ability.abn_from_purchase then return end
    card.ability.abn_from_purchase = nil
    for i,v in ipairs(G.jokers.cards) do
      v:set_eternal(true)
    end
  end,

  abn_artist_credits = {
    artist = "Comkyel",
  },
}
