SMODS.Joker {
	key = 'chip_stone',
	rarity = 2,
	atlas = 'ABNJokerSheet9',
	pos = { x = 4, y = 1 },
	cost = 5,
	discovered = false,
	blueprint_compat = true,
	abn_retain_card_base = "m_stone",
	config = {extra = {xchip_counter = 3, base_mult = 2}},
	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = G.P_CENTERS.m_stone
		info_queue[#info_queue + 1] = {set = "Other", key = "abn_counter_xchips", vars = {ABN.Counters.xchips.amount}}
		return {vars = {card.ability.extra.xchip_counter, card.ability.extra.base_mult}}
	end,
	
	in_pool = function(self)
		for _, v in ipairs(G.playing_cards or {}) do
			if SMODS.has_enhancement(v, "m_stone") then
				return true
			end
		end
		return false
	end,

	calculate = function(self, card, context)
		if context.individual_scoring_step and next(SMODS.find_card("j_abn_mult_stone")) then
			return {xmult = card.ability.extra.base_mult}
		elseif context.individual and context.cardarea == G.play and SMODS.has_enhancement(context.other_card, "m_stone") and ABN.is_odd(context.other_card) then
			context.other_card:abn_add_counter("xchips", card.ability.extra.xchip_counter)
			return {message = localize("k_upgrade_ex"), colour = G.C.CHIPS}
		end
	end,

	abn_artist_credits = {
		artist = "technotoad64",
	},
}

--See SMODS.has_playing_card_property hook in utilities/hooks.lua
