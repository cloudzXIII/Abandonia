-- Ultimo Joker (coded by cloudzXIII)
SMODS.Joker {
  key = 'ultimo_joker',

  rarity = 3,
  atlas = 'ABNJokerSheet4',
  pos = { x = 3, y = 1 },
  cost = 10,
  discovered = false,
  blueprint_compat = true,

  calculate = function(self, card, context)
    if context.before then
      local enhancements = 0
      for _, c in ipairs(context.scoring_hand) do
        if ABN.has_vanilla_enh(c) then
          enhancements = enhancements + 1
        end
      end

      if enhancements > 0 then
        G.abn_rescore_cards = G.abn_rescore_cards or {}
        for i = 1, enhancements do
          table.insert(G.abn_rescore_cards, context.scoring_hand)
        end

        if G.GAME.current_round.hands_played == 0 and not SMODS.PokerHands[context.scoring_name].original_mod and ABN.has_vanilla_enh(card) then
          return {level_up = enhancements}
        end
      end
    end
  end,
  abn_artist_credits = {
    artist = "Revenge",
  },
}
