SMODS.Joker {
    key = "a_better_tomorrow",
    atlas = "ABNJokerSheet26",
    pos = { x = 0, y = 1 },
    rarity = 3,
    cost = 8,
    config = { extra = { saved = false, overscoring_antes = 0 } },

    add_to_deck = function(self, card, from_debuff)
        ABN.enable_overscoring("a_better_tomorrow_2", 2, card.ability.extra.overscoring_antes)
        ABN.enable_overscoring("a_better_tomorrow_4", 4, card.ability.extra.overscoring_antes)
        ABN.unlock_hand_buffs("a_better_tomorrow", "vanilla")
    end,
    remove_from_deck = function(self, card, from_debuff)
        ABN.disable_overscoring("a_better_tomorrow_2")
        ABN.disable_overscoring("a_better_tomorrow_4")
        ABN.lock_hand_buffs("a_better_tomorrow")
    end,

    calculate = function(self, card, context)
        if context.game_over and context.main_eval and not context.blueprint then
            card.ability.extra.saved = true
            ease_ante(1 - G.GAME.round_resets.ante)
            SMODS.destroy_cards(card, nil, nil, true)
            return {
                message = localize("k_saved_ex"),
                saved = true,
                colour = G.C.RED,
            }
        end

        if context.other_joker then
            if context.other_joker.sell_cost then
                return {
                    xmult = context.other_joker.sell_cost,
                    xchips = context.other_joker.sell_cost,
                    message_card = context.other_joker,
                }
            end
        end
    end,

    abn_artist_credits = {
        artist = "Comykel",
    },
}