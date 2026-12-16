SMODS.Joker {
    key = 'example_joker',
    rarity = 3,
    atlas = 'ABNJokerSheet11',
    pos = { x = 5, y = 4 },
    cost = 8,
    discovered = false,
    blueprint_compat = true,
	config = {extra = {chips = 5}},

	loc_vars = function(self, info_queue, card)
		return {vars = {card.ability.extra.chips}}
	end,

    calculate = function(self, card, context)
		if context.before and not context.blueprint then
			card.ability.extra.found = false
			for _, c in ipairs(G.vouchers.cards) do
				if c.ability.set == "sigils" and c.ability.extra.used then
					card.ability.extra.found = true
					return
				end
			end
		elseif context.individual and context.cardarea == G.hand and card.ability.extra.found and not context.end_of_round then
			--context.other_card.ability.perma_bonus = context.other_card.ability.perma_bonus or 0
			SMODS.scale_card(context.other_card, {
				ref_table = context.other_card.ability,
				ref_value = "perma_bonus",
				scalar_table = card.ability.extra,
				scalar_value = "chips",
				message_colour = G.C.CHIPS
			})
		elseif context.after and G.GAME.chips + SMODS.last_hand_score >= G.GAME.blind.chips and G.GAME.current_round.hands_left == 0 then
            local chosen_sigil = ABN.PokerHandToSigil[context.scoring_name]
			chosen_sigil = chosen_sigil and chosen_sigil.key
			if #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
				G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
				G.E_MANAGER:add_event(Event({
					func = function()
						-- Fallback for hands with no associated sigil
						SMODS.add_card(chosen_sigil and {key = chosen_sigil} or {set = "sigils"})
						G.GAME.consumeable_buffer = G.GAME.consumeable_buffer - 1
						return true
					end
				}))
			end
			return {message = localize("k_abn_plus_sigil")}
        end
    end,

    abn_artist_credits = {
        artist = "Flote"
    },
}
