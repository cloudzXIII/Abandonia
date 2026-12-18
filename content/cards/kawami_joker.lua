SMODS.Joker {
    key = "kawami_joker",
    atlas = "ABNJokerSheet28",
    pos = { x = 7, y = 2 },
    rarity = 3,
    cost = 6,
    config = { extra = { chips = 0, mult = 0, overscoring_tier = 2, overscoring_antes = 0 } },

    loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = { key = "perishable", set = "Other", vars = { 5, 5 } }
        return { vars = { card.ability.extra.chips, card.ability.extra.mult } }
    end,

    add_to_deck = function(self, card, from_debuff)
        ABN.enable_overscoring("kawami_joker", card.ability.extra.overscoring_tier, card.ability.extra.overscoring_antes)
    end,
	
    remove_from_deck = function(self, card, from_debuff)
        ABN.disable_overscoring("kawami_joker")
    end,

    calculate = function(self, card, context)
        if context.joker_main then
            return {
                chips = card.ability.extra.chips,
                mult = card.ability.extra.mult,
            }
        end

        if context.final_scoring_step then
            local blind_chips = G.GAME.blind and G.GAME.blind.chips or 0
            local hand_score = SMODS.calculate_round_score()

            if hand_score > blind_chips then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        local food_keys = {}
                        for _, center in ipairs(G.P_CENTER_POOLS.Joker) do
                            local is_food = (center.pools or {}).Food
                            for attribute_key, attribute in pairs(center.attributes or {}) do
                                if attribute == "food" or attribute_key == "food" then is_food = true end
                            end
                            if is_food then
                                food_keys[#food_keys + 1] = center.key
                            end
                        end
                        if #food_keys == 0 then return true end

                        local food = SMODS.add_card({
                            key = pseudorandom_element(food_keys, pseudoseed("abn_kawami_joker")),
                            edition = "e_negative",
                            stickers = { "perishable" },
                            force_stickers = true,
                            key_append = "abn_kawami_joker",
                        })
                        food.ability.extra_value = -food.sell_cost
                        food:set_cost()
                        return true
                    end,
                }))
            end

            local played_hand = G.GAME.hands[context.scoring_name]
            if not context.blueprint and played_hand and hand_score + G.GAME.chips >= blind_chips then
                card.ability.extra.chips = card.ability.extra.chips + played_hand.chips
                card.ability.extra.mult = card.ability.extra.mult + played_hand.mult
                return {
                    message = localize("k_upgrade_ex"),
                    colour = G.C.ATTENTION,
                }
            end
        end
    end,

    abn_artist_credits = {
        artist = "Comykel",
    },
}