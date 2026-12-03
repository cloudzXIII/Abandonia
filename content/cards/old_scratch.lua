-- Coded by Okronix
SMODS.Joker {
    key = 'old_scratch',
    rarity = 2,
    atlas = 'ABNJokerSheet26',
    pos = { x = 4, y = 1 },
    cost = 6,
    discovered = false,
    blueprint_compat = false,

    config = {
        extra = { rank = "6", type = "Three of a Kind", chthonian = false }
    },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.e_abn_chthonian
        info_queue[#info_queue + 1] = G.P_CENTERS.m_abn_darkner
        info_queue[#info_queue + 1] = G.P_CENTERS.e_negative
        return {
            vars = {
                localize(card.ability.extra.rank, "ranks"),
                localize(card.ability.extra.type, "poker_hands")
            }
        }
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and not context.other_card.edition and not SMODS.has_no_rank(context.other_card) and context.other_card.base.value == card.ability.extra.rank then
            local target_card = context.other_card
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    target_card:set_edition("e_abn_chthonian", true)
                    target_card:juice_up(0.3, 0.5)
                    return true
                end
            }))
        end

        if context.individual and context.cardarea == G.play and context.other_card.area == G.hand and context.other_card.edition and context.other_card.edition.key == "e_abn_chthonian" and not SMODS.has_enhancement(context.other_card, "m_abn_darkner") then
            local target_card = context.other_card

            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    target_card:set_ability("m_abn_darkner")
                    return true
                end
            }))
            SMODS.calculate_effect({ message = localize("k_upgrade_ex") }, context.other_card)
        end

        if context.initial_scoring_step and context.scoring_name == card.ability.extra.type then
            for _, c in ipairs(context.scoring_hand) do
                if not SMODS.has_no_rank(c) and c.base.value ~= card.ability.extra.rank then
                    return
                end
            end

            local base_chips = G.GAME.hands[card.ability.extra.type].chips or 30
            local base_mult = G.GAME.hands[card.ability.extra.type].mult or 3

			local jokers = {}
			ABN.all_jokers(function(joker)
				if not joker.edition and joker.ability.abn_stk_darkner then
					table.insert(jokers, joker)
				end
			end)
			local j = pseudorandom_element(jokers, "j_abn_old_scratch")
			if j then
		        G.E_MANAGER:add_event(Event({
		            trigger = 'after',
		            delay = 0.4,
		            func = function()
		                j:set_edition("e_negative", true)
		                j:juice_up(0.3, 0.5)
		                return true
		            end
		        }))
			end

            return {
                message = "666!",
                colour = G.C.RED,
                chip_mod = base_chips * 2,
                mult_mod = base_mult * 2,
            }
        end
    end,

    abn_artist_credits = {
        artist = "Morphine Milkshake",
    },
}

--See content/misc/seals.lua, this borrows the hook used by Skyblue Seals to handle making cards score while held in hand.
