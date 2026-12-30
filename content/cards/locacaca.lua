-- Locacaca (code by Noodlemire)

SMODS.Joker{
	key = "locacaca",
	atlas = "ABNJokerSheet2",
	rarity = "abn_SuperRare",
	cost = 20,
	pos = {x = 5, y = 5},
	blueprint_compat = true,
	abn_retain_card_base = "m_stone",
	config = {extra = {min_hs = 8, asc = 0.3}},
	abn_use_config = {colour = G.C.ORANGE, text = "USE"},
	loc_vars = function(self, info_queue, joker)
		info_queue[#info_queue + 1] = G.P_CENTERS.m_stone
		info_queue[#info_queue + 1] = G.P_CENTERS.e_abn_vintage
		info_queue[#info_queue + 1] = {set = "Other", key = "abn_weight", vars = {2}}
		return {vars = {joker.ability.extra.min_hs, joker.ability.extra.asc}}
	end,
	can_use = function(self, joker)
		local found_self = nil
		return ABN.all_jokers(function(j)
			if found_self then
				return j.ability.eternal or j.ability.perishable or j.ability.abn_fragile or not j.ability.abn_weight or not j.ability.abn_stk_stone
			elseif joker == j then
				found_self = true
			end
		end)
	end,
	use = function(self, joker)
		local found_self = nil
		local target = ABN.all_jokers(function(j)
			if found_self then
				return j
			elseif joker == j then
				found_self = true
			end
		end)
		if not target then return end
		target:remove_sticker("eternal")
		target:remove_sticker("perishable")
		target:remove_sticker("abn_fragile")
		target:add_sticker("abn_weight", true)
		target:add_sticker("abn_stk_stone", true)
		target:juice_up()
		play_sound("gold_seal", 1.2, 0.4)
	end,
	calculate = function(self, joker, context)
		if context.poker_hand_changed and string.find(context.scoring_name, "abn_Slate") then
			local level_up = context.new_level - context.old_level
			local hand = G.GAME.hands[context.scoring_name]
			local cur_asc = hand.abn_asc or 0
			if level_up ~= 0 and (level_up > 0 or cur_asc > 0) then
				hand.abn_asc = math.max(0, cur_asc + joker.ability.extra.asc * level_up)
				return {
					message = localize({type = "variable", key = level_up > 0 and "a_asc" or "a_asc_minus", vars = {joker.ability.extra.asc * level_up}}),
					colour = G.C.YELLOW
				}
			end
		end
		if context.other_joker and context.other_joker.ability.abn_stk_stone and string.find(context.scoring_name, "abn_Slate") then
			return {chips = G.GAME.hands[context.scoring_name].chips}
		end
		if context.blueprint then return end
		if context.drawing_cards and #G.hand.cards + context.amount < joker.ability.extra.min_hs then
			return {cards_to_draw = joker.ability.extra.min_hs - #G.hand.cards}
		end
		if context.destroy_card and context.cardarea == G.play and not SMODS.has_enhancement(context.destroy_card, "m_stone") then
			return {remove = true}
		end
		if context.after then
			local add_edition = G.GAME.current_round.hands_played == 0 and string.find(context.scoring_name, "abn_Slate")
			for _, card in ipairs(context.scoring_hand) do
				if SMODS.has_enhancement(card, "m_stone") then
					local as = not card.seal and ABN.is_modded_suit(card)
					local ae = not card.edition and add_edition
					if as or ae then
						G.E_MANAGER:add_event(Event({
							trigger = "after", delay = 0.2,
							func = function()
								if as then
									card:set_seal(SMODS.poll_seal({guaranteed = true}), false, true)
								end
								if ae then
									card:set_edition("e_abn_vintage", true)
								end
								return true
							end
						}))
					end
				end
			end
		end
	end,
	abn_artist_credits = {
		artist = "Vlambambo"
	}
}
