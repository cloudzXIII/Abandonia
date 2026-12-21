SMODS.Joker {
    key = 'tv_evangelist',
    rarity = 1,
    atlas = 'ABNJokerSheet26',
    pos = { x = 2, y = 3 },
    cost = 6,
    discovered = false,
    blueprint_compat = true,
    config = {
        extra = {
            chips = 25,
            mult = 15,
            dollars = 4
        }
    },

    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.chips,
                card.ability.extra.mult,
                card.ability.extra.dollars
            }
        }
    end,

    in_pool = function(self, args)
        return G.GAME.abn_has_played_six_hand
    end,

    calculate = function(self, card, context)
        if context.joker_main and context.full_hand and #context.full_hand >= 6 then
            local vanilla_hands = {
                ['Flush'] = true,
                ['Straight'] = true,
                ['Full House'] = true,
                ['Straight Flush'] = true,
                ['Five of a Kind'] = true,
                ['Flush House'] = true,
                ['Flush Five'] = true
            }

            if vanilla_hands[context.scoring_name] then
                return {
                    dollars = card.ability.extra.dollars,
                    chips = card.ability.extra.chips,
                    mult = card.ability.extra.mult,
                    card = card
                }
            end
        end
    end,

    abn_artist_credits = {
        artist = "Vlambambo"
    }
}
