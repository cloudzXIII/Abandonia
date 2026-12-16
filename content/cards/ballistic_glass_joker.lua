SMODS.Joker {
	key = 'ballistic_glass_joker',
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS.m_glass
		return {
			vars = {
				card.ability.extra.h_x_mult,
				card.ability.extra.x_chips,
				card.ability.extra.dollars,
			},
		}
	end,

	rarity = 3,
	atlas = 'ABNJokerSheet11',
	pos = { x = 2, y = 3 },
	cost = 8,
	discovered = false,
	blueprint_compat = true,

	config = {
		extra = {
			h_x_mult=1.5,
			x_chips=2,
			dollars=5,
		},
	},

	calculate = function(self, card, context)
		if (context.individual and context.cardarea == G.play and SMODS.has_enhancement(context.other_card, "m_glass")) or (context.other_joker and context.other_joker.ability.abn_stk_glass) then
			return {
				x_chips=card.ability.extra.x_chips,
				dollars=-card.ability.extra.dollars,
			}
		end
		if context.individual and context.cardarea == G.hand and not context.end_of_round then
			if SMODS.has_enhancement(context.other_card,"m_glass") then
				return {
					x_mult=card.ability.extra.h_x_mult,
				}
			end
		end
		if context.mod_probability and (context.identifier == "glass" or context.identifier == "abn_stk_glass") then
			return {numerator = 0}
		end
	end,
	
	in_pool = function(self)
		for _, c in ipairs(G.consumeables.cards) do
			if SMODS.has_enhancement(c, "m_glass") then
				return true
			end
		end
		return ABN.all_jokers(function(j)
			if j.ability.abn_stk_glass then
				return true
			end
		end)
	end,

	abn_artist_credits = {
		artist = "Ricottakitten",
	},
}
