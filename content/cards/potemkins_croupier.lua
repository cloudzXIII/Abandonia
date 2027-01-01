-- Potemkin's Croupier (code by Noodlemire)

SMODS.Joker{
	key = "potemkins_croupier",
	atlas = "ABNJokerSheet16",
	rarity = 2,
	cost = 6,
	pos = {x = 9, y = 1},
	blueprint_compat = true,
	config = {extra = {debt_limit = 10}},
	loc_vars = function(self, info_queue, joker)
		info_queue[#info_queue + 1] = {set = "Other", key = "abn_blackjack_hands"}
		info_queue[#info_queue + 1] = {set = "Other", key = "abn_down_hands"}
		if not joker.ability.abn_stk_steel then
			info_queue[#info_queue + 1] = {set = "Other", key = "abn_stk_steel", vars = {1.5}}
		end
		return {vars = {joker.ability.extra.debt_limit}}
	end,
	add_to_deck = function(self, card, from_debuff)
		G.GAME.abn_blackjack_unlocked = (G.GAME.abn_blackjack_unlocked or 0) + 1
		G.GAME.abn_down_hands_unlocked = (G.GAME.abn_down_hands_unlocked or 0) + 1
	end,
	remove_from_deck = function(self, card, from_debuff)
		G.GAME.abn_blackjack_unlocked = (G.GAME.abn_blackjack_unlocked or 0) - 1
		G.GAME.abn_down_hands_unlocked = (G.GAME.abn_down_hands_unlocked or 0) - 1
	end,
	calculate = function(self, joker, context)
		if context.before then
			local hand_def = SMODS.PokerHands[context.scoring_name]
			local ret = nil
			if hand_def.abn_is_blackjack_hand then
				ret = {level_up = true, dollars = -G.GAME.hands[context.scoring_name].level+1}
				if not joker.abn_bj_quipped and not context.blueprint then
					joker.abn_bj_quipped = true
					ABN.joker_say_stuff(joker, self.key.."_blackjack", 7)
				end
			end
			if hand_def.abn_is_down_hand then
				ret = ret or {dollars = G.GAME.hands[context.scoring_name].level}
				if joker.ability.abn_stk_steel then
					ret.level_up = true
				end
				if not joker.abn_down_quipped and not context.blueprint then
					joker.abn_down_quipped = true
					ABN.joker_say_stuff(joker, self.key.."_down", 4)
				end
			end
			return ret
		elseif context.money_altered and not context.blueprint and context.initial + context.amount <= -joker.ability.extra.debt_limit then
			ABN.joker_say_stuff(joker, self.key.."_suicide", 6)
			G.E_MANAGER:add_event(Event({
				trigger = "after", delay = 2,
				func = function()
					SMODS.destroy_cards(joker)
					return true
				end
			}))
		end
	end,
	abn_artist_credits = {
		artist = "NiceCream"
	},
}
