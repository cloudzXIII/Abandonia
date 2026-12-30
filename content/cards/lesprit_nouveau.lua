SMODS.Joker {
    key = 'lesprit_nouveau',
    atlas = 'ABNJokerSheet22',
    pos = { x = 2, y = 6 },
    rarity = 1,
    cost = 4,
    unlocked = true,
    discovered = false,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,

    add_to_deck = function(self, card, from_debuff)
        G.GAME.abn_down_hands_unlocked = (G.GAME.abn_down_hands_unlocked or 0) + 1
    end,

    remove_from_deck = function(self, card, from_debuff)
        G.GAME.abn_down_hands_unlocked = (G.GAME.abn_down_hands_unlocked or 0) - 1
    end,
	
	abn_artist_credits = {
		artist = "GM36",
	},
}