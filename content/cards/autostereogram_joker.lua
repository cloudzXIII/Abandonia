SMODS.Joker {
    key = 'autostereogram_joker',
    rarity = 3,
    atlas = 'ABNJokerSheet9',
    pos = { x = 4, y = 2 },
    cost = 10,
    discovered = false,
    blueprint_compat = true,
    abn_coder = "LasagnaFelidae",
    config = { extra = { x_mult_mod = 0.05, x_chips_mod = 0.1, x_mult = 1, x_chips = 1 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.x_mult_mod, card.ability.extra.x_chips_mod, card.ability.extra.x_mult, card.ability.extra.x_chips, } }
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            local current = context.other_card

            local matching = 0

            for _, other in ipairs(context.scoring_hand) do
                if other ~= current then
                    if other.edition and current.edition and (current.edition.key == other.edition.key) then
                        matching = matching + 1
                        break
                    end
                end
            end

            if matching > 0 then
                if ABN.is_odd(context.other_card) then
                    SMODS.scale_card(card, {
                        ref_table = card.ability.extra,
                        ref_value = "x_chips",
                        scalar_value = "x_chips_mod",
                        operation = function(ref_table, ref_value, initial, change)
                            ref_table[ref_value] = initial + matching * change
                        end,
                    })
                end
                if ABN.is_even(context.other_card) then
                    SMODS.scale_card(card, {
                        ref_table = card.ability.extra,
                        ref_value = "x_mult",
                        scalar_value = "x_mult_mod",
                        operation = function(ref_table, ref_value, initial, change)
                            ref_table[ref_value] = initial + matching * change
                        end,
                    })
                end
            end
        end
        if context.joker_main then
            return {
                x_chips = card.ability.extra.x_chips,
                x_mult = card.ability.extra.x_mult,
            }
        end
    end,
    in_pool = function(self, args)
		for key, count in pairs(ABN.deck_state_table("editions")) do
			if count >= 2 then return true end
		end
        return false
    end,


    abn_artist_credits = {
        artist = "Technotoad64",
    },
}
