SMODS.Joker {
    key = "spilling_salt",
    blueprint_compat = true,
    rarity = 1,
    cost = 7,
    atlas = 'ABNJokerSheet15',
    pos = { x = 6, y = 0 },
    config = { extra = { mult_counters = 2, chip_counters = 2 } },
    loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = { set = "Other", key = "abn_counter_mult", vars = { ABN.Counters.mult.amount } }
		info_queue[#info_queue + 1] = { set = "Other", key = "abn_counter_chip", vars = { ABN.Counters.chip.amount } }
        return { vars = { card.ability.extra.mult_counters, card.ability.extra.chip_counters } }
    end,
    calculate = function(self, card, context)
        if context.before then
            for _, scored_card in ipairs(context.scoring_hand) do
                if scored_card.base.suit == "abn_suitless" and ABN.is_even(scored_card) then
                    scored_card:abn_add_counter("mult", card.ability.extra.mult_counters)
                elseif scored_card.base.suit == "abn_Vortex" and ABN.is_odd(scored_card) then
                    scored_card:abn_add_counter("chip", card.ability.extra.chip_counters)
                end
            end
        end
    end,
    in_pool = function(self, args)
        for _, playing_card in ipairs(G.playing_cards or {}) do
            if playing_card.base.suit == "abn_suitless" or playing_card.base.suit == "abn_Vortex" then
                return true
            end
        end
        return false
    end,
    abn_artist_credits = {
        artist = "Grassy",
    },
}