-- Gambit (code by Noodlemire)

local function face_down_hand(hand)
	for _, card in ipairs(hand) do
		if card.facing == "back" then
			return true
		end
	end
	return false
end

SMODS.Joker{
	key = "gambit",
	atlas = "AbandoniaLegendary",
	rarity = 4,
	cost = 20,
	pos = {x = 6, y = 1},
	soul_pos = {x = 7, y = 1},
	blueprint_compat = true,
	config = {extra = {multiplier = 3, increase = 0.2, odds = 4}},
	loc_vars = function(self, info_queue, joker)
		local num, den = SMODS.get_probability_vars(joker, 1, joker.ability.extra.odds)
		return {vars = {joker.ability.extra.multiplier, num, den, joker.ability.extra.increase}}
	end,
	calculate = function(self, joker, context)
		if context.pre_discard and not context.blueprint and not joker.abn_discard_quipped then
			joker.abn_discard_quipped = ABN.joker_say_stuff(joker, "abn_gambit_discard", 11)
		elseif context.press_play and not context.blueprint and (G.GAME.current_round.hands_played > 0 or joker.abn_greeting_quipped) and face_down_hand(G.hand.highlighted) then
			G.E_MANAGER:add_event(Event({
				func = function()
					ABN.joker_say_stuff(joker, "abn_gambit_facedown", 18)
					return true
				end
			}))
		elseif context.before and not context.blueprint then
			if G.GAME.current_round.hands_played == 0 and not joker.abn_greeting_quipped then
				joker.abn_greeting_quipped = ABN.joker_say_stuff(joker, "abn_gambit_greeting", 19)
			elseif ABN.is_modded_hand(context.scoring_name) then
				ABN.joker_say_stuff(joker, "abn_gambit_moddedhand", 12)
			elseif #context.scoring_hand == 5 then
				ABN.joker_say_stuff(joker, "abn_gambit_fivecards", 18)
			end
		elseif context.final_scoring_step then
			local diff = hand_chips - G.GAME.chips
			SMODS.calculate_effect({
				chips = -diff,
				score = diff
			}, joker)
			SMODS.calculate_effect({
				x_chips = joker.ability.extra.multiplier,
				x_score = joker.ability.extra.multiplier
			}, joker)
		elseif context.destroy_card and context.cardarea == G.play and not context.blueprint and SMODS.pseudorandom_probability(joker, "j_abn_gambit", 1, joker.ability.extra.odds) then
			return {remove = true}
		elseif context.remove_playing_cards then
			if not context.blueprint then
				G.E_MANAGER:add_event(Event({
					func = function()
						ABN.joker_say_stuff(joker, "abn_gambit_destroy", 13)
						return true
					end
				}))
				SMODS.scale_card(joker, {
					ref_table = joker.ability.extra,
					ref_value = "multiplier",
					scalar_value = "increase",
					operation = function(ref_table, ref_value, initial, change)
						ref_table[ref_value] = initial + change * #context.removed
					end
				})
			end
			local to_hand = G.GAME.blind.in_blind or #G.hand.cards > 0
			for _, removed in ipairs(context.removed) do
				local copy = SMODS.copy_card(removed, {area = to_hand and G.hand or G.deck})
				if to_hand then
					copy.states.visible = nil
					G.E_MANAGER:add_event(Event({
						func = function()
							copy:start_materialize()
							return true
						end
					}))
				end
			end
		end
	end,
	abn_artist_credits = {
		artist = "Comkyel"
	}
}
