--[[
Mult-To-Chips and Chips-To-Mult conversion tables
--]]
ABN.mult_to_chips = {
	mult = "chips",
	h_mult = "h_chips",
	mult_mod = "chip_mod",
	x_mult = "x_chips",
	Xmult = "xchips",
	xmult = "xchips",
	x_mult_mod = "Xchip_mod",
	Xmult_mod = "Xchip_mod",
	eq_mult = "eq_chips",
	Eqmult_mod = "Eqchips_mod",
	xlog_mult = "xlog_chips",
	e_mult = "e_chips",
	emult = "echips",
	Emult_mod = "Echip_mod",
	ee_mult = "ee_chips",
	eemult = "eechips",
	EEmult_mod = "EEchip_mod",
}
ABN.chips_to_mult = {}
for k, v in pairs(ABN.mult_to_chips) do
	ABN.chips_to_mult[v] = k
end



--[[
Deck State:
A list of pre-calculated counts of many modifiers to playing cards,
so that in_pool functions have much less need to calculate those
modifiers by themselves.

Note, currently this is for Playing Cards only.

Curent types available: enhancements, editions, seals, suits, ranks

May add if lag spike issues resume later:
- Stamps (for Efo Joker)
- Combination Tables? (For Early Sketch, Eccentric Artist, ENA Joker, Enchanted Night, Fatal Silhouette, Fortune Joker,
		Invisible Ink Joker, Ishihara Joker, Joker ENA, Joker Note, Mult Disco, Penultimate Joker, Rough Draft Joker,
		Spihcneve)

Likely incompatible:
- Perma bonuses and Perma Flipped states, as they can be applied without use of functions
--]]

function ABN.deck_state(type, key)
	if not G.GAME or not G.GAME.abn_deck_state then return 0 end
	assert(G.GAME.abn_deck_state[type], "Card modifier of type '"..tostring(type).."' is not configured for tracking.")
	assert(G.GAME.abn_deck_state[type][key], "Key '"..tostring(key).."' is not present in type '"..tostring(type).."'")
	return G.GAME.abn_deck_state[type][key]
end

function ABN.deck_state_table(type)
	if not G.GAME or not G.GAME.abn_deck_state then return {} end
	assert(G.GAME.abn_deck_state[type], "Card modifier of type '"..tostring(type).."' is not configured for tracking.")
	return G.GAME.abn_deck_state[type]
end

--Use via DebugPlus console to verify what the deck has in the middle of a run.
function ABN.debug_deck_state()
	local dds = {}
	for type, tbl in pairs(G.GAME.abn_deck_state or {}) do
		for key, count in pairs(tbl) do
			if count ~= 0 then
				dds[type] = dds[type] or {}
				dds[type][key] = count
			end
		end
	end
	return dds
end

-- +1 to add, -1 to remove
local function set_card(card, val)
	if card.debuff then val = -1 end
	if (val > 0) == ((card.ability.abn_deck_state_tracking and 1 or -1) > 0) then return end
	card.ability.abn_deck_state_tracking = not card.ability.abn_deck_state_tracking
	if not SMODS.has_playing_card_property(card, "replace_base_card") then
		G.GAME.abn_deck_state.suits[card.base.suit] = G.GAME.abn_deck_state.suits[card.base.suit] + val
		G.GAME.abn_deck_state.ranks[card.base.value] = G.GAME.abn_deck_state.ranks[card.base.value] + val
	end
	for key in pairs(SMODS.get_enhancements(card) or {}) do
		G.GAME.abn_deck_state.enhancements[key] = G.GAME.abn_deck_state.enhancements[key] + val
	end
	if card.edition then
		G.GAME.abn_deck_state.editions[card.edition.key] = G.GAME.abn_deck_state.editions[card.edition.key] + val
	end
	if card.seal then
		G.GAME.abn_deck_state.seals[card.seal] = G.GAME.abn_deck_state.seals[card.seal] + val
	end
end

local function update_value(type, old_key, new_key)
	if old_key == new_key then return end
	if old_key then
		G.GAME.abn_deck_state[type][old_key] = G.GAME.abn_deck_state[type][old_key] - 1
	end
	if new_key then
		G.GAME.abn_deck_state[type][new_key] = G.GAME.abn_deck_state[type][new_key] + 1
	end
end

function ABN.track_deck_modifications(self, context)
	if (context.setting_blind or context.skip_blind) and G.GAME and not G.GAME.abn_deck_state then
		G.GAME.abn_deck_state = {
			suits = {}, ranks = {},
			enhancements = {}, seals = {},
			editions = {}
		}
		for key, data in pairs(G.P_CENTERS) do
			if data.set == "Enhanced" then
				G.GAME.abn_deck_state.enhancements[key] = 0
			elseif data.set == "Edition" then
				G.GAME.abn_deck_state.editions[key] = 0
			end
		end
		for _, t in ipairs({"Suits", "Ranks", "Seals"}) do
			for key in pairs(SMODS[t]) do
				G.GAME.abn_deck_state[t:lower()][key] = 0
			end
		end
		for _, card in ipairs(G.playing_cards) do
			set_card(card, 1)
		end
	end
	if not G.GAME or not G.GAME.abn_deck_state then return end
	if context.change_suit and not SMODS.has_playing_card_property(context.other_card, "replace_base_card") then
		update_value("suits", context.old_suit, context.new_suit)
	end
	if context.change_rank and not SMODS.has_playing_card_property(context.other_card, "replace_base_card") then
		local old_value, new_value = nil, nil
		for key, data in pairs(SMODS.Ranks) do
			if data.id == context.old_rank then
				old_value = key
			end
			if data.id == context.new_rank then
				new_value = key
			end
		end
		update_value("ranks", old_value, new_value)
	end
end

local ref_add_to_deck = Card.add_to_deck
function Card:add_to_deck(from_debuff)
	ref_add_to_deck(self, from_debuff)
	if G.GAME and G.GAME.abn_deck_state and self.playing_card and self.ability and not self.ability.abn_deck_state_tracking and self.added_to_deck then
		set_card(self, 1)
	end
end

local ref_remove_from_deck = Card.remove_from_deck
function Card:remove_from_deck(from_debuff)
	ref_remove_from_deck(self, from_debuff)
	if G.GAME and G.GAME.abn_deck_state and self.playing_card and self.ability and self.ability.abn_deck_state_tracking and not self.added_to_deck then
		set_card(self, -1)
	end
end

local ref_set_debuff = Card.set_debuff
function Card:set_debuff(should_debuff)
	ref_set_debuff(self, should_debuff)
	if G.GAME and G.GAME.abn_deck_state and self.playing_card then
		set_card(self, 1)
	end
end

local ref_set_ability = Card.set_ability
function Card:set_ability(center, initial, delay_sprites)
	if not G.GAME or not G.GAME.abn_deck_state or not self.playing_card or not self.ability or not self.ability.abn_deck_state_tracking then
		ref_set_ability(self, center, initial, delay_sprites)
		return
	end
	local old_ability = self.config and self.config.center and self.config.center.key
	local old_rbc = SMODS.has_playing_card_property(self, "replace_base_card")
	ref_set_ability(self, center, initial, delay_sprites)
	local new_ability = self.config and self.config.center and self.config.center.key
	local new_rbc = SMODS.has_playing_card_property(self, "replace_base_card")
	update_value("enhancements", old_ability ~= "c_base" and old_ability, new_ability ~= "c_base" and new_ability)
	update_value("suits", not old_rbc and self.base.suit, not new_rbc and self.base.suit)
	update_value("ranks", not old_rbc and self.base.value, not new_rbc and self.base.value)
end

local ref_set_edition = Card.set_edition
function Card:set_edition(edition, immediate, silent, delay)
	if not G.GAME or not G.GAME.abn_deck_state or not self.playing_card or not self.ability or not self.ability.abn_deck_state_tracking then
		ref_set_edition(self, edition, immediate, silent, delay)
		return
	end
	local old_edition = self.edition and self.edition.key
	local old_rbc = SMODS.has_playing_card_property(self, "replace_base_card")
	ref_set_edition(self, edition, immediate, silent, delay)
	local new_edition = self.edition and self.edition.key
	local new_rbc = SMODS.has_playing_card_property(self, "replace_base_card")
	update_value("editions", old_edition, new_edition)
	update_value("suits", not old_rbc and self.base.suit, not new_rbc and self.base.suit)
	update_value("ranks", not old_rbc and self.base.value, not new_rbc and self.base.value)
end

local ref_set_seal = Card.set_seal
function Card:set_seal(_seal, silent, immediate)
	if not G.GAME or not G.GAME.abn_deck_state or not self.playing_card or not self.ability or not self.ability.abn_deck_state_tracking then
		ref_set_seal(self, _seal, silent, immediate)
		return
	end
	local old_seal = self.seal
	local old_rbc = SMODS.has_playing_card_property(self, "replace_base_card")
	ref_set_seal(self, _seal, silent, immediate)
	local new_seal = self.seal
	local new_rbc = SMODS.has_playing_card_property(self, "replace_base_card")
	update_value("seals", old_seal, new_seal)
	update_value("suits", not old_rbc and self.base.suit, not new_rbc and self.base.suit)
	update_value("ranks", not old_rbc and self.base.value, not new_rbc and self.base.value)
end
