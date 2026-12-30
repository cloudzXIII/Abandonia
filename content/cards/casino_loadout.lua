-- Casino Loadout (code by Noodlemire)

SMODS.Joker{
	key = "casino_loadout",
	atlas = "ABNJokerSheet21",
	rarity = 1,
	cost = 4,
	pos = {x = 4, y = 1},
	blueprint_compat = false,
	loc_vars = function(self, info_queue, joker)
		info_queue[#info_queue + 1] = {set = "Other", key = "abn_blackjack_hands"}
		return {vars = {self:calc_dollar_bonus(joker)}}
	end,
	add_to_deck = function(self, card, from_debuff)
		G.GAME.abn_blackjack_unlocked = (G.GAME.abn_blackjack_unlocked or 0) + 1
	end,
	remove_from_deck = function(self, card, from_debuff)
		G.GAME.abn_blackjack_unlocked = (G.GAME.abn_blackjack_unlocked or 0) - 1
	end,
	calc_dollar_bonus = function(self, joker)
		if not G.GAME then return 0 end
		local dollars = 0
		for name, data in pairs(G.GAME.hands) do
			if SMODS.PokerHands[name].abn_is_blackjack_hand and SMODS.is_poker_hand_visible(name) then
				dollars = dollars + data.level
			end
		end
		return dollars
	end,
	abn_artist_credits = {
		artist = "Superb Thing"
	}
}
