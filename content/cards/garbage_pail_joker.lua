-- Garbage Pail Joker (code by Noodlemire)

SMODS.Joker{
	key = "garbage_pail_joker",
	atlas = "ABNJokerSheet18",
	rarity = 2,
	cost = 6,
	pos = {x = 2, y = 5},
	blueprint_compat = false,
	loc_vars = function(self, info_queue, joker)
		if not joker.ability.perishable then
			info_queue[#info_queue + 1] = {key = "perishable", set = "Other", vars = {5, 5}}
		end
	end,
	calculate = function(self, joker, context)
		if context.blueprint then return end
		if context.before and joker.ability.perishable and G.GAME.current_round.current_hand.abn_underhand then
			local perishables = ABN.count_jokers(function(j)
				return j.ability.perishable
			end)
			ABN.level_up_underhand(G.GAME.current_round.current_hand.abn_underhand, card, perishables)
		end
	end,
	abn_artist_credits = {
		artist = "Tisisrealnow"
	},
	in_pool = function(self, args)
		return G.GAME.abn_underhands_unlocked
	end
}

-- See utilities/underhands.lua for the "Underhands can be made with four cards" part
