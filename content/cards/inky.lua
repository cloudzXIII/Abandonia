SMODS.Joker {
    key = 'inky',
    rarity = 3,
    atlas = 'AbandoniaTeamJokers',
    pos = { x = 0, y = 1 },
    cost = 8,
    discovered = false,
    blueprint_compat = true,

    config = { extra = { vanilla_values = 0.5, modded_values = 2 } },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.vanilla_values, card.ability.extra.modded_values } }
    end,

    calculate = function(self, card, context)
        if context.card_added and not context.blueprint and context.card ~= card and context.card.ability.set == 'Joker' then
            local joker = context.card
            local center = joker.config.center

            if joker.ability.abn_inky_scaled ~= center.key then
                joker.ability.abn_inky_scaled = center.key

                local value = center.original_mod and card.ability.extra.modded_values or card.ability.extra.vanilla_values

                if Spectrallib.manipulate(joker, { type = "X", value = value }) then
                    return {
                        message = "X" .. value,
                        colour = G.C.ATTENTION,
                    }
                end
            end
        end

        if context.initial_scoring_step then
            local vanilla_hands = {
                ["High Card"] = true, ["Pair"] = true, ["Two Pair"] = true,
                ["Three of a Kind"] = true, ["Straight"] = true, ["Flush"] = true,
                ["Full House"] = true, ["Four of a Kind"] = true, ["Straight Flush"] = true,
                ["Five of a Kind"] = true, ["Flush House"] = true, ["Flush Five"] = true,
            }
            if not vanilla_hands[context.scoring_name] then return end

            local modded_hands = {}
            for _, key in ipairs(G.handlist) do
                if not vanilla_hands[key] and G.GAME.hands[key] then
                    modded_hands[#modded_hands + 1] = key
                end
            end
            if #modded_hands == 0 then return end

            local key = pseudorandom_element(modded_hands, pseudoseed('abn_inky'))
            return {
                chips = G.GAME.hands[key].s_chips,
                mult = G.GAME.hands[key].s_mult,
            }
        end
    end,

    abn_artist_credits = {
        artist = "Comykel",
    },
}