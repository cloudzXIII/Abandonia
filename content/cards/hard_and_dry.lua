SMODS.Joker {
  key = 'hard_and_dry',
  rarity = 'abn_SuperRare',
  atlas = 'ABNJokerSheet4',
  pos = { x = 1, y = 4 },
  cost = 20,
  discovered = false,
  blueprint_compat = true,

  update = function(self, card)
    if card.area == G.shop_jokers then
      card.cost = 30
    end
  end,

  calculate = function(self, card, context)
    -- Triggers at the end of the round
    if context.end_of_round and context.game_over == false and context.main_eval then
      local leftmost = ABN.get_leftmost_joker()

      -- Ensure there is a joker to the left and it isn't this card itself
      if leftmost and leftmost ~= card then
        local changed = false
        Spectrallib.manipulate(leftmost, {value = 2, type = 'X'})

        -- Visual feedback
        leftmost:juice_up()
        return {
          message = localize('k_upgrade_ex'),
          colour = G.C.Mult,
          card = leftmost
        }
      end
    end
  end,

  abn_artist_credits = {
    artist = "Garb",
  },
}
