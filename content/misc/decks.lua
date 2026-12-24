Abandonia = SMODS.current_mod

SMODS.Back {
    key = 'CrimsonDeck',
    atlas = 'AbandoniaDecks',
    pos = { x = 0, y = 0 },

    apply = function()
        G.E_MANAGER:add_event(Event({

            func = function()
                -- Halve base chips for all hands
                for k, v in pairs(G.GAME.hands) do
                    v.chips = v.chips / 2
                end

                local known_hands = {}
                for hand, data in pairs(G.GAME.hands) do
                    if data.visible then
                        known_hands[#known_hands + 1] = hand
                    end
                end

                -- If somehow nothing is known yet, do nothing safely
                if #known_hands == 0 then return end

                SMODS.upgrade_poker_hands({
                    hands = known_hands,
                    parameters = { "chips", "mult" },
                    level_up = 0,
                    instant = true,

                    from = card,
                })

                G.GAME.starting_params.ante_scaling = G.GAME.starting_params.ante_scaling * 1.8


                return true
            end
        }))
    end,

    calculate = function(self, card, context)
        if context.final_scoring_step then
            return {
                xmult = 2,
                card = card,
            }
        end
    end,
}


SMODS.Back {
    key = 'AzulDeck',
    atlas = 'AbandoniaDecks',
    pos = { x = 1, y = 0 },

    apply = function()
        G.E_MANAGER:add_event(Event({

            func = function()
                SMODS.change_play_limit(1)
                SMODS.change_discard_limit(1)

                return true
            end
        }))
    end,

    calculate = function(self, card, context)
        if context.final_scoring_step then
            if context.full_hand and #context.full_hand < 6 then
                return {
                    dollars = -3,
                    colour = G.C.MONEY,
                }
            end
        end
    end,
}

SMODS.Back {
    key = 'GoldenDeck',
    atlas = 'AbandoniaDecks',
    pos = { x = 2, y = 0 },

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            local currentCard = context.other_card
            if currentCard then
                return {
                    dollars = 1,
                    colour = G.C.MONEY,
                }
            end
        end

        if G.GAME.dollars <= 0 and G.GAME.blind and G.GAME.blind.chips and G.GAME.blind.chips > 0 and not context.game_over and G.STATE ~= G.STATES.GAME_OVER then
            G.STATE = G.STATES.HAND_PLAYED
            G.STATE_COMPLETE = true
            end_round()
        end
    end,
}

SMODS.Back {
    name = 'Emerald Deck',
    key = 'EmeraldDeck',
    atlas = 'AbandoniaDecks',
    pos = { x = 3, y = 0 },

    apply = function()
        G.E_MANAGER:add_event(Event({

            func = function()
                --give vouchers
                local _card = create_card('Voucher', G.vouchers, nil, nil, nil, nil, 'v_reroll_surplus')
                _card:add_to_deck()
                G.vouchers:emplace(_card)

                local _card2 = create_card('Voucher', G.vouchers, nil, nil, nil, nil, 'v_reroll_glut')
                _card2:add_to_deck()
                G.vouchers:emplace(_card2)

                G.GAME.round_resets.reroll_cost = G.GAME.round_resets.reroll_cost - 4
                G.consumeables.config.card_limit = 0

                return true
            end
        }))
    end,
}

local old_negative_get_weight = G.P_CENTERS.e_negative.get_weight
--print("Original Negative weight function captured: ", old_negative_get_weight)

G.P_CENTERS.e_negative.get_weight = function(self)
    -- Get the base weight from the original function
    local weight = old_negative_get_weight(self)

    -- Debug: Check initial weight and current deck
    local deck_key = (G.GAME and G.GAME.selected_back) and G.GAME.selected_back.effect.center.key or "None"
    --print("Base weight: " .. tostring(weight) .. " | Current Deck: " .. tostring(deck_key))

    -- Apply multiplier if White Deck is active
    if G.GAME and G.GAME.selected_back and G.GAME.selected_back.effect.center.key == 'b_abn_WhiteDeck' then
        weight = weight * 2
        --print("White Deck detected! Doubled weight: " .. tostring(weight))
    end

    return weight
end

SMODS.Back {
    name = 'White Deck',
    key = 'WhiteDeck',
    atlas = 'AbandoniaDecks',
    pos = { x = 4, y = 0 },

    apply = function()
        G.E_MANAGER:add_event(Event({

            func = function()
                G.jokers.config.card_limit = G.jokers.config.card_limit - 2

                return true
            end
        }))
    end,
}




SMODS.Back {
    key = 'EvenOddDeck',
    atlas = 'AbandoniaDecks',
    pos = { x = 1, y = 2 },

    apply = function(self)
        G.E_MANAGER:add_event(Event({
            trigger = 'immediate',
            func = function()
                if not G.playing_cards or #G.playing_cards == 0 then
                    return false
                end

                local rank_mapping = {
                    [11] = 'abn_11',
                    [12] = 'abn_12',
                    [13] = 'abn_13',
                    [14] = 'abn_14'
                }

                for i = 1, #G.playing_cards do
                    local card = G.playing_cards[i]
                    local card_id = card:get_id()

                    if rank_mapping[card_id] then
                        local suit_prefix = string.sub(card.base.suit, 1, 1) .. '_'
                        local target_suffix = rank_mapping[card_id]

                        local target_card_def = G.P_CARDS[suit_prefix .. target_suffix]

                        if target_card_def then
                            card:set_base(target_card_def)
                        end
                    end
                end

                if G.deck then G.deck:sort() end
                return true
            end
        }))
    end,
}

SMODS.Back {
    key = 'SnowDeck',
    atlas = 'AbandoniaDecks',
    pos = { x = 4, y = 2 },

    config = {
        vouchers = { "v_omen_globe", },
        extra = {
            base = 1,
            odds = 6,
        }
    },
    abandonia = {
        create_snows = true
    },

    loc_vars = function(self, info_queue, back)
        local numerator, denominator = SMODS.get_probability_vars(self, self.config.extra.base, self.config.extra.odds)
        return {
            vars = {
                localize { type = 'name_text', key = self.config.vouchers[1], set = 'Voucher' },
                numerator,
                denominator
            }
        }
    end,

    calculate = function(self, card, context)
        if context.end_of_round and context.main_eval then
            for _, playing_card in ipairs(G.playing_cards) do
                if not playing_card.base.suit ~= "abn_Snow" and not SMODS.has_no_suit(playing_card) and SMODS.pseudorandom_probability(card, 'abn_snowdeck', self.config.extra.base, self.config.extra.odds) then
                    assert(SMODS.change_base(playing_card, "abn_Snow"))
                end
            end
        end
    end,
}

SMODS.Back {
    key = 'PenumbraDeck',
    atlas = 'AbandoniaDecks',
    pos = { x = 0, y = 1 },
    abandonia = {
        create_penumbras = true
    }
}

SMODS.Back {
    name = 'Dark Nebula Deck',
    key = 'DarkNebulaDeck',
    atlas = 'AbandoniaDecks',
    pos = { x = 1, y = 1 },
	config = {vouchers = {"v_abn_new_frontier"}},
}

SMODS.Back {
    name = 'Poltergiest Deck',
    key = 'PoltergiestDeck',
    atlas = 'AbandoniaDecks',
    pos = { x = 2, y = 1 },

    calculate = function(self, card, context)
        if context.using_consumeable then
            G.GAME.starting_params.ante_scaling = G.GAME.starting_params.ante_scaling +
                (G.GAME.starting_params.ante_scaling * 0.02)
        end
    end
}


local card_is_suit_ref = Card.is_suit
function Card:is_suit(suit, bypass_debuff, flush_calc)
    -- First, check the original game logic
    local ret = card_is_suit_ref(self, suit, bypass_debuff, flush_calc)

    -- If the original check was false and the card isn't "suitless"
    if not ret and not SMODS.has_no_suit(self) then
        -- Check if the Deck's special suit is currently active
        if G.GAME and G.GAME.paint_deck_suit then
            -- If THIS card's base suit is the one chosen by Inverted Qualia...
            if self.base.suit == G.GAME.paint_deck_suit then
                -- ...then it counts as the suit being checked (All Suits)
                return true
            end
        end
    end

    return ret
end

SMODS.Back {
    name = 'Inverted Qualia',
    key = 'InvertedQualia',
    atlas = 'AbandoniaDecks',
    pos = { x = 3, y = 1 },

    -- pick suit and show the text
    trigger_suit_change = function(self, seed_suffix)
        local available_suits = {}
        local seen = {}

        -- Identify which suits actually exist in the deck
        for _, c in ipairs(G.deck.cards) do
            local s = c.base.suit
            if not seen[s] then
                table.insert(available_suits, s)
                seen[s] = true
            end
        end

        if #available_suits > 0 then
            local chosen_suit = pseudorandom_element(available_suits, pseudoseed('paint_deck' .. seed_suffix))
            G.GAME.paint_deck_suit = chosen_suit


            local clean_suit_name = chosen_suit:gsub("^[^_]+_", "")


            clean_suit_name = clean_suit_name:sub(1, 1):upper() .. clean_suit_name:sub(2)

            -- display text
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    play_sound('tarot1', 1.1, 0.6)
                    attention_text({
                        scale = 0.8,
                        text = "New Suit: " .. clean_suit_name,
                        hold = 2,
                        align = 'cm',
                        offset = { x = 0, y = -1 },
                        major = G.play
                    })
                    return true
                end
            }))
            return chosen_suit
        end
    end,

    loc_vars = function(self, info_queue)
        local display_suit = G.GAME.paint_deck_suit or 'Spades'
        local clean_display = display_suit:gsub("^[^_]+_", "")
        clean_display = clean_display:sub(1, 1):upper() .. clean_display:sub(2)

        return { vars = { clean_display } }
    end,

    apply = function(self)
        -- pick suit
        G.E_MANAGER:add_event(Event({
            func = function()
                self:trigger_suit_change('start')
                return true
            end
        }))
    end,

    calculate = function(self, card, context)
        -- boss defeated
        if context.end_of_round and G.GAME.blind.boss
            and not context.repetition and not context.individual then
            self:trigger_suit_change(G.GAME.round_resets.ante)
        end
    end
}


local Card_set_debuff_ref = Card.set_debuff

function Card:set_debuff(should_debuff)
    if self.config.center and self.config.center == G.P_CENTERS.c_base and G.GAME.selected_back.effect.center.key == 'b_abn_OxidizedDeck' then
        self.debuff = false
        return
    end

    Card_set_debuff_ref(self, should_debuff)
end

SMODS.Back {
    name = 'Oxidized Deck',
    key = 'OxidizedDeck',
    atlas = 'AbandoniaDecks',
    pos = { x = 4, y = 1 },

    calculate = function(self, card, context)
        if context.after then
			G.E_MANAGER:add_event(Event({
				func = function()
				    for _, played_card in ipairs(G.play.cards) do
				        if played_card.config.center ~= G.P_CENTERS.c_base then
				            played_card.ability.perma_debuff = true
				        end
				    end
					return true
				end
			}))
        end
    end
}

SMODS.Back {
    name = 'Platinum Deck',
    key = 'PlatinumDeck',
    atlas = 'AbandoniaDecks',
    pos = { x = 5, y = 1 },
	config = {hand_size = 5, discards = -1},

    apply = function()
        G.GAME.abn_blind_edition_rate = 1
		SMODS.upgrade_poker_hands({ instant = true, level_up = 2 })
    end,

    calculate = function(self, card, context)
		if context.abn_modify_blind_edition_pool then
			local rep_pool = {}
			for _, obj in pairs(context.abn_modify_blind_edition_pool) do
				if ABN.BlindEditions[obj.name].vanilla then
					table.insert(rep_pool, obj)
				end
			end
			return rep_pool
        end
    end
}

SMODS.Back {
    name = 'Convergence Deck',
    key = 'ConvergenceDeck',
    atlas = 'AbandoniaDecks',
    pos = { x = 5, y = 3 },

    apply = function()
        G.E_MANAGER:add_event(Event({
            func = function()
                G.GAME.starting_params.ante_scaling = G.GAME.starting_params.ante_scaling * 2.5
                return true
            end
        }))
    end,

    calculate = function(self, card, context)
        if context.modify_hand then
            local current_chips = G.GAME.hands[context.scoring_name].chips
            local current_mult = G.GAME.hands[context.scoring_name].mult

            hand_chips = mod_chips(current_mult)
            mult = mod_mult(current_chips)

            update_hand_text({ delay = 0 }, { chips = hand_chips, mult = mult })
        end
    end,
}

local original_game_update = Game.update
function Game:update(dt)
    original_game_update(self, dt)
    if G.GAME and G.GAME.selected_back and G.GAME.selected_back.effect and G.GAME.selected_back.effect.center and G.GAME.selected_back.effect.center.key == 'b_abn_JugglerDeck' and G.STATE ~= 8 then
        G.GAME.round_resets.hands = G.GAME.current_round.hands_left
    end
end

SMODS.Back {
    name = 'Juggler Deck',
    key = 'JugglerDeck',
    atlas = 'AbandoniaDecks',
    pos = { x = 0, y = 4 },

    config = {
        hands = 6
    },

    calculate = function(self, card, context)
        if context.selling_card and context.card ~= card and context.card.config.center.rarity and context.card.ability.set == 'Joker' then
            local card_rarity = context.card.config.center.rarity
            if card_rarity == 1 then
                G.GAME.round_resets.hands = G.GAME.round_resets.hands + 1
                ease_hands_played(1)
            elseif card_rarity == 2 then
                G.GAME.round_resets.hands = G.GAME.round_resets.hands + 2
                ease_hands_played(2)
            elseif card_rarity == 3 then
                G.GAME.round_resets.hands = G.GAME.round_resets.hands + 5
                ease_hands_played(5)
            elseif card_rarity == 4 then
                G.GAME.round_resets.hands = G.GAME.round_resets.hands + 10
                ease_hands_played(10)
            elseif card_rarity ~= 1 and card_rarity ~= 2 and card_rarity ~= 3 and card_rarity ~= 4 then
                G.GAME.round_resets.hands = G.GAME.round_resets.hands + 3
                ease_hands_played(3)
            end
        end
    end,
}

SMODS.Back {
    key = "ensnared",
    name = "Ensnared Deck",
    config = {
        extra = {
            slots = 0,
            slots_mod = 1,
            debt = 10
        }
    },
    atlas = "AbandoniaDecks",
    pos = { x = 4, y = 4 },
    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                self.config.extra.slots,
                self.config.extra.slots_mod,
                self.config.extra.debt
            }
        }
    end,
    apply = function(self)
        G.E_MANAGER:add_event(Event({
            trigger = 'immediate',
            func = function()
                for _, card in ipairs(G.playing_cards) do
                    if card.base.suit == "Hearts" or card.base.suit == "Diamonds" then
						SMODS.change_base(card, "abn_Vortex")
					else
						SMODS.change_base(card, "abn_suitless")
					end
                end
                return true
            end
        }))
        G.GAME.starting_params.consumable_slots = self.config.extra.slots
        G.GAME.bankrupt_at = G.GAME.bankrupt_at - self.config.extra.debt
    end,
    calculate = function(self, card, context)
        if context.beat_boss and context.main_eval then
            G.consumeables.config.card_limit = G.consumeables.config.card_limit + self.config.extra.slots_mod
            self.config.extra.slots = self.config.extra.slots + self.config.extra.slots_mod
        end
    end,
}

SMODS.Back {
    key = 'treaty',
    name = "Treaty Of Colors",
    atlas = 'AbandoniaDecks',
    pos = { x = 5, y = 4 },
    abandonia = {
        create_snows = true,
        create_penumbras = true,
        create_ties = true,
        create_bows = true,
    }
}

SMODS.Back {
    key = 'photometry',
    name = "Photometry Deck",
    atlas = 'AbandoniaDecks',
    pos = { x = 0, y = 5 },
	initial_deck = {
		suits = {"Diamonds", "Hearts", "Spades", "Clubs"},
		exclude = true
	},
    abandonia = {
        create_arrows = true,
        create_anchors = true,
        create_roses = true,
        create_shields = true,
        create_snows = true,
        create_penumbras = true,
        create_ties = true,
        create_bows = true
    }
}

local old_uibox_blind_tag = create_UIBox_blind_tag
function create_UIBox_blind_tag(blind_choice, run_info)
	if G.GAME.selected_back_key.key ~= "b_abn_photometry" then
		return old_uibox_blind_tag(blind_choice, run_info)
	end
end

SMODS.Back {
    key = 'synesthic',
    name = "Synesthetic Circle",
    atlas = 'AbandoniaDecks',
    pos = { x = 0, y = 6 },
	initial_deck = {
		suits = {"Diamonds", "Hearts", "Spades", "Clubs"},
		ranks = {"King", "Queen", "Jack"},
		exclude = true
	},
    abandonia = {
        create_bows = true,
        create_ties = true,
        create_penumbras = true,
        create_snows = true,
        create_chalices = true,
        create_batons = true,
        create_coins = true,
        create_swords = true,
    },

	apply = function(self)
		G.E_MANAGER:add_event(Event({
			func = function()
				SMODS.change_play_limit(1)
				SMODS.change_discard_limit(1)
				return true
			end
		}))
	end,

    calculate = function(self, card, context)
        if context.end_of_round and context.main_eval and not context.blueprint and G.GAME.blind and G.GAME.blind.boss then
            G.GAME.starting_params.ante_scaling = G.GAME.starting_params.ante_scaling * 1.3
        end
    end,
}

SMODS.Back {
    key = 'epoch',
    name = 'New Epoch',
    atlas = 'AbandoniaDecks',
    pos = { x = 1, y = 6 },
	
    abandonia = {
        create_talons = true,
        create_crowns = true,
        create_moons = true,
        create_stars = true,
    },
			

    calculate = function(self, card, context)
		if context.skip_blind then
			G.GAME.starting_params.ante_scaling = G.GAME.starting_params.ante_scaling + 1
		end
    end,
}

SMODS.Back {
    key = 'shackle',
    name = "Shackle Maniac",
    atlas = 'AbandoniaDecks',
    pos = { x = 5, y = 2 },
	initial_deck = {
		suits = {"Diamonds", "Hearts"},
		exclude = true
	},
	
    abandonia = {
        create_penumbras = true,
        create_bows = true,
    },

    apply = function(self)
        G.E_MANAGER:add_event(Event({
            func = function()
                for _, card in ipairs(G.playing_cards) do
                    card:set_edition({ abn_chthonian = true }, true, true)
                end
                return true
            end
        }))
    end
}

SMODS.Back {
    key = "cyber",
    atlas = 'AbandoniaDecks',
    pos = { x = 3, y = 2 },
    config = { solid_state_rate = 2, consumables = { 'c_abn_database' } },
    loc_vars = function(self, info_queue, back)
        return { vars = { self.config.solid_state_rate, self.config.consumables[1] } }
    end,
    apply = function(self, back)
        G.GAME.solid_state_rate = self.config.solid_state_rate
    end,
}

SMODS.Back {
    key = "calamity",
    atlas = 'AbandoniaDecks',
    pos = { x = 5, y = 0 },
    config = {
        extra = {
            base = 1,
            odds = 6,
        }
    },

    loc_vars = function(self, info_queue, back)
        local numerator, denominator = SMODS.get_probability_vars(self, self.config.extra.base, self.config.extra.odds)
        return {
            vars = {
                numerator,
                denominator
            }
        }
    end,

    calculate = function(self, card, context)
        if context.discard then
            if SMODS.pseudorandom_probability(card, 'abn_calamity', self.config.extra.base, self.config.extra.odds) then
                SMODS.calculate_effect({ message = localize("k_abn_destroyed"), colour = G.C.RED },
                    G.deck.cards[1] or G.deck)
                return {
                    remove = true
                }
            end
        end
        if context.setting_blind then
            G.E_MANAGER:add_event(Event({
                func = function()
                    local sigil_card = SMODS.add_card { set = "sigils" }
					sigil_card:use_consumeable()
					SMODS.calculate_effect({message = localize({ type = 'name_text', key = sigil_card.config.center.key, set = 'sigils' })}, sigil_card)
					G.E_MANAGER:add_event(Event({
						trigger = "after",
						delay = 0.5,
						func = function()
							sigil_card:start_dissolve()
							return true
						end
					}))
                    return true
                end
            }))
        end
    end,
}

SMODS.Back {
    key = "woebegone",
    atlas = 'AbandoniaDecks',
    pos = { x = 1, y = 5 },

    config = {
        vouchers = { "v_abn_tarot_master" }
    },

    abandonia = {
        create_chalices = true,
        create_batons = true,
        create_coins = true,
        create_swords = true,
    },

    loc_vars = function(self, info_queue, back)
        return {
            vars = {
                localize { type = 'name_text', key = self.config.vouchers[1], set = 'Voucher' },
            }
        }
    end,

    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                G.GAME.modifiers.no_interest = true
                return true
            end
        }))
    end,
	
	calculate = function(self, card, context)
        if context.pre_discard and context.full_hand and #context.full_hand == 5 then
            return {
                dollars = 2,
            }
        end
    end,
}

-- Glue Deck (coded by cloudzXIII)
SMODS.Back {
    key = "glue_deck",
    atlas = 'AbandoniaDecks',
    pos = { x = 1, y = 4 },

    config = {
        vouchers = { "v_abn_gold_tree" }
    },


    loc_vars = function(self, info_queue, back)
        return {
            vars = {
                localize { type = 'name_text', key = self.config.vouchers[1], set = 'Voucher' },
            }
        }
    end,

    calculate = function(self, card, context)
        if context.card_added and context.card.ability.set == "Joker" then
            context.card:add_sticker("pinned", true)
        end
    end,
}

SMODS.Back {
    key = "das_goodtime",
    atlas = 'AbandoniaDecks',
    pos = { x = 4, y = 6 },

    config = { hand_size = 2, },

    loc_vars = function(self, info_queue, back)
        return {
            vars = {
                self.config.hand_size
            }
        }
    end,

    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                for _, playing_card in ipairs(G.playing_cards) do
                    if playing_card.base.suit == 'Hearts' then
                        playing_card:change_suit('abn_Florette')
                    end
                    if playing_card.base.suit == 'Diamonds' then
                        playing_card:change_suit('abn_Bell')
                    end
                    if playing_card.base.suit == 'Clubs' then
                        playing_card:change_suit('abn_Acorn')
                    end
                    if playing_card.base.suit == 'Spades' then
                        playing_card:change_suit('abn_Leaf')
                    end
                end
                SMODS.change_discard_limit(-4)
                return true
            end
        }))
    end,
}

SMODS.Back {
    key = 'untamed',
    name = 'Untamed Deck',
    atlas = 'AbandoniaDecks',
    pos = { x = 1, y = 3 },

    config = {
        vouchers = { "v_abn_satellite", "v_abn_chaos" }
    },

    loc_vars = function(self, info_queue, back)
        return {
            vars = {
                localize { type = 'name_text', key = self.config.vouchers[1], set = 'Voucher' },
                localize { type = 'name_text', key = self.config.vouchers[2], set = 'Voucher' },
            }
        }
    end,

    --See SMODS.reset_blind_choices in hooks.lua for how the small blind is turned into a big blind
}

SMODS.Back {
    key = 'anaglyphic',
    name = 'Anaglyphic Deck',
    atlas = 'AbandoniaDecks',
    pos = { x = 0, y = 9 },

    calculate = function(self, card, context)
        if context.modify_shop_card and context.card.edition then
            context.card.cost = math.max(1, math.floor(context.card.cost / 2))
        end
    end,
}

local effect_keys = {"chips", "h_chips", "chip_mod", "mult", "h_mult", "mult_mod"}
local old_calc = SMODS.calculate_effect
function SMODS.calculate_effect(effect, scored_card, from_edition, pre_jokers)
	if scored_card and G.GAME.selected_back.effect.center.key == "b_abn_anaglyphic" and not scored_card.edition then
		for _, eff in ipairs(effect_keys) do
			if effect[eff] then effect[eff] = math.floor(effect[eff] / 2) end
		end
	end

	return old_calc(effect, scored_card, from_edition, pre_jokers)
end

SMODS.Back {
    key = 'crumbling',
    name = 'Crumbling Deck',
    atlas = 'AbandoniaDecks',
    pos = { x = 1, y = 9 },
	config = {vouchers = {"v_abn_silver_spoon", "v_illusion", "v_magic_trick"}},

    loc_vars = function(self, info_queue, back)
		local config = SMODS.Stickers.abn_fragile.config
		info_queue[#info_queue + 1] = {key = 'abn_fragile', set = 'Other', vars = {SMODS.get_probability_vars(back, config.base, config.odds)}}
	end,

    calculate = function(self, card, context)
        if (context.modify_shop_card or context.modify_booster_card) and context.card.ability.set == "Joker" then
            context.card:add_sticker("abn_fragile", true)
		elseif context.destroy_card and (context.cardarea == G.play or context.cardarea == "unscored") and G.GAME.current_round.hands_played == 0 then
			return {remove = true}
        end
    end,
}

SMODS.Back {
    key = 'mission_success',
    atlas = 'AbandoniaDecks',
    pos = { x = 3, y = 6 },

    apply = function()
        G.E_MANAGER:add_event(Event({
            func = function()
                G.GAME.astro_cards_rate = 2
                return true
            end
        }))
    end,

    calculate = function(self, card, context)
        if context.round_eval and G.GAME.last_blind and G.GAME.last_blind.boss then
            G.E_MANAGER:add_event(Event({
                func = function()
                    add_tag({ key = 'tag_orbital' })
                    play_sound('generic1', 0.9 + math.random() * 0.1, 0.8)
                    play_sound('holo1', 1.2 + math.random() * 0.1, 0.4)
                    return true
                end
            }))
        end
    end
}

local ref_pack = get_pack
function get_pack(_key, _type)
	local pack_center = ref_pack(_key, _type)

	while G.GAME.selected_back_key.key == "b_abn_mission_success" and string.find(pack_center.key, "celestial") do
		pack_center = ref_pack()
	end

	return pack_center
end


SMODS.Back {
    key = 'branded_deck',
    name = 'Branded Deck',
    atlas = 'AbandoniaDecks',
    pos = { x = 2, y = 9 },

    config = {
        joker_slot = 2,
        dollars = 25,
        extra = {
            hand_selection = 2,
            hand_cost = 3,
        }
    },

    loc_vars = function(self, info_queue, back)
        return {
            vars = {
                self.config.joker_slot,
                self.config.extra.hand_selection,
                self.config.dollars,
                self.config.extra.hand_cost,
            }
        }
    end,

    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                SMODS.change_play_limit(self.config.extra.hand_selection)
                SMODS.change_discard_limit(self.config.extra.hand_selection)
                return true
            end
        }))
    end,

    calculate = function(self, back, context)
        if context.before then
            local effect = {
                dollars = -self.config.extra.hand_cost,
            }
            if G.GAME.dollars < 0 then
                effect.message = "The House Always Wins"
            end
            return effect
        end

        if context.end_of_round and context.main_eval and G.GAME.blind and G.GAME.blind.boss then
            G.E_MANAGER:add_event(Event({
                func = function()
                    local pool = {}
                    for tag_key, tag_center in pairs(G.P_TAGS) do
                        if tag_center.atlas == G.P_TAGS["tag_abn_common_malice"].atlas then
                            table.insert(pool, tag_key)
                        end
                    end
                    table.sort(pool)
                    add_tag(Tag(pseudorandom_element(pool, pseudoseed('abn_branded_deck'))))
                    play_sound('generic1', 0.9 + math.random() * 0.1, 0.8)
                    return true
                end
            }))
            return {
                message = "The House Always Wins",
            }
        end
    end,
}

SMODS.Back {
    key = 'oxygen_bill_deck',
    name = 'Oxygen Bill Deck',
    atlas = 'AbandoniaDecks',
    pos = { x = 4, y = 9 },

    config = {
        hand_size = 3,
        discards = -3,
        extra = {
            selection_limit = 1,
        }
    },

    loc_vars = function(self, info_queue, back)
        return {
            vars = {
                self.config.extra.selection_limit,
                self.config.hand_size,
            }
        }
    end,

    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                SMODS.change_play_limit(self.config.extra.selection_limit)
                SMODS.change_discard_limit(self.config.extra.selection_limit)
                return true
            end
        }))
    end,

    calculate = function(self, back, context)
        if context.setting_blind and G.GAME.blind and G.GAME.blind.boss then
            G.E_MANAGER:add_event(Event({
                func = function()
                    local malicious_pool = {}
                    local hazard_pool = {}
                    for tag_key, tag_center in pairs(G.P_TAGS) do
                        if tag_center.atlas == G.P_TAGS["tag_abn_common_malice"].atlas then
                            table.insert(malicious_pool, tag_key)
                        end
                        if tag_center.config and tag_center.config.hazard then
                            table.insert(hazard_pool, tag_key)
                        end
                    end
                    table.sort(malicious_pool)
                    table.sort(hazard_pool)
                    add_tag(Tag(pseudorandom_element(malicious_pool, pseudoseed('abn_oxygen_bill_malicious'))))
                    add_tag(Tag(pseudorandom_element(hazard_pool, pseudoseed('abn_oxygen_bill_hazard'))))
                    play_sound('generic1', 0.9 + math.random() * 0.1, 0.8)
                    return true
                end
            }))
        end
    end,
}


SMODS.Back {
    key = 'poneglyph',
    name = 'Poneglyph Deck',
    atlas = 'AbandoniaDecks',
    pos = { x = 3, y = 4 },

    config = {
        extra = {
            blind_increase = 0.30,
        }
    },

    loc_vars = function(self, info_queue, back)
        return {
            vars = {
                self.config.extra.blind_increase * 100,
            }
        }
    end,

    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            trigger = 'immediate',
            func = function()
                if not G.playing_cards or #G.playing_cards == 0 then
                    return false
                end

                local rank_set = { '2', '3', '4', '5', '6', '7', '8', '9', '10', 'Jack', 'Queen', 'King', 'Ace' }

                local card_sets = {
                    { enhancement = 'm_stone',         suit = 'Spades' },
                    { enhancement = 'm_abn_petroleum', suit = 'Clubs' },
                    { enhancement = 'm_abn_polkadot',  suit = 'Hearts' },
                    { suit = 'abn_suitless' },
                    { suit = 'abn_Vortex' },
                }

                local card_index = 1
                for _, card_set in ipairs(card_sets) do
                    for _, rank in ipairs(rank_set) do
                        local existing_card = G.playing_cards[card_index]
                        if existing_card then
                            SMODS.change_base(existing_card, card_set.suit, rank)
                            if card_set.enhancement then
                                existing_card:set_ability(G.P_CENTERS[card_set.enhancement], nil, true)
                            end
                        else
                            SMODS.add_card({
                                set = 'Base',
                                area = G.deck,
                                rank = rank,
                                suit = card_set.suit,
                                enhancement = card_set.enhancement,
                                skip_materialize = true,
                            })
                        end
                        card_index = card_index + 1
                    end
                end

                G.GAME.starting_deck_size = #G.playing_cards
                G.deck:shuffle('abn_poneglyph')
                return true
            end
        }))
    end,

    calculate = function(self, card, context)
        if context.before and G.GAME.blind and not G.GAME.blind.disabled then
            for _, played_card in ipairs(context.full_hand) do
                if not SMODS.has_no_suit(played_card) and not played_card.debuff then
                    SMODS.calculate_effect({
                        message = '+' .. (self.config.extra.blind_increase * 100) .. '%',
                        colour = G.C.RED,
                        sound = 'cancel',
                    }, played_card)

                    G.E_MANAGER:add_event(Event({
                        func = function()
                            G.GAME.blind.chips = math.floor(G.GAME.blind.chips *
                                (1 + self.config.extra.blind_increase))
                            G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
                            G.HUD_blind:recalculate()
                            local blind_count_element = G.HUD_blind:get_UIE_by_ID('HUD_blind_count')
                            if blind_count_element then blind_count_element:juice_up() end
                            return true
                        end
                    }))
                end
            end
        end
    end,
}

SMODS.Back {
    key = 'harden',
    name = 'Harden Deck',
    atlas = 'AbandoniaDecks',
    pos = { x = 2, y = 10 },

    config = {
        vouchers = { "v_abn_ace_relic" },
    },

    initial_deck = {
        suits = { "Hearts", "Spades", "Clubs" },
        exclude = true,
    },

    abandonia = {
        create_coins = true,
        create_chalices = true,
        create_arrows = true,
        create_shields = true,
    },

    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                for _, card in ipairs(G.playing_cards) do
					card:set_ability("m_stone")
				end
                return true
            end
        }))
    end,

    calculate = function(self, back, context)
        if context.debuff_hand and not string.find(context.scoring_name, "abn_Slate") then
            return {
				debuff = true,
				debuff_text = localize("k_abn_harden_deck_warning")
			}
        end
    end,
}

do
local original_game_update = Game.update
function Game:update(dt)
    original_game_update(self, dt)
	if G.GAME and G.GAME.selected_back and G.GAME.selected_back.effect and G.GAME.selected_back.effect.center and G.GAME.selected_back.effect.center.key == 'b_abn_deck_of_red' and G.STATE ~= 8  then
		G.GAME.round_resets.discards = G.GAME.current_round.discards_left
    end
end
end

SMODS.Back {
    key = 'deck_of_red',
    name = 'Deck of Red',
    atlas = 'AbandoniaInverseDecks',
    pos = { x = 0, y = 1 },

    apply = function(self, back)
        G.GAME.abn_inverse = true
    end,

    calculate = function(self, back, context)
        if context.end_of_round and context.main_eval or context.skip_blind then
			G.GAME.round_resets.discards = G.GAME.round_resets.discards + 3
            G.GAME.current_round.discards_left = G.GAME.current_round.discards_left + 3
		end
    end,
}

do
local original_game_update = Game.update
function Game:update(dt)
    original_game_update(self, dt)
	if G.GAME and G.GAME.selected_back and G.GAME.selected_back.effect and G.GAME.selected_back.effect.center and G.GAME.selected_back.effect.center.key == 'b_abn_deck_of_blue' and G.STATE ~= 8  then
		G.GAME.round_resets.hands = G.GAME.current_round.hands_left
    end
end
end

SMODS.Back {
    key = 'deck_of_blue',
    name = 'Deck of Blue',
    atlas = 'AbandoniaInverseDecks',
    pos = { x = 1, y = 1 },

    apply = function(self, back)
        G.GAME.abn_inverse = true
    end,

    calculate = function(self, back, context)
        if context.end_of_round and context.main_eval or context.skip_blind then
			G.GAME.round_resets.hands = G.GAME.round_resets.hands + 4
            G.GAME.current_round.hands_left = G.GAME.current_round.hands_left + 4
		end
    end,
}

local card_set_cost_ref = Card.set_cost
function Card:set_cost()
    card_set_cost_ref(self)
    if G.GAME and G.GAME.selected_back and G.GAME.selected_back.effect and G.GAME.selected_back.effect.center
        and G.GAME.selected_back.effect.center.key == 'b_abn_deck_of_yellow'
        and self.ability and self.ability.set == 'Joker' and not self.ability.couponed
        and self.config and self.config.center then
        local rarity = self.config.center.rarity
        if rarity == 1 or rarity == 2 then
            self.cost = 1
        elseif rarity == 3 then
            self.cost = self.cost * 2
        end
    end
end

SMODS.Back {
    key = 'deck_of_yellow',
    name = 'Deck of Yellow',
    atlas = 'AbandoniaInverseDecks',
    pos = { x = 2, y = 1 },
    config = { extra = { debt = 10 } },

    loc_vars = function(self, info_queue, back)
        return {
            vars = {
                self.config.extra.debt,
            }
        }
    end,

    apply = function(self, back)
        G.GAME.abn_inverse = true
        G.GAME.bankrupt_at = G.GAME.bankrupt_at - self.config.extra.debt
    end,
}

SMODS.Back {
    key = 'argyle',
    name = 'Argyle Deck',
    atlas = 'AbandoniaInverseDecks',
    pos = { x = 3, y = 2 },

    config = {
        vouchers = { "v_abn_broken_abacus" },
    },

    initial_deck = {
        suits = { "Diamonds", "Hearts", "Spades", "Clubs" },
        exclude = true,
    },

    abandonia = {
        create_musica = true,
        create_suitless = true,
        create_stars = true,
    },

    loc_vars = function(self, info_queue, back)
        return {
            vars = {
                localize { type = 'name_text', key = self.config.vouchers[1], set = 'Voucher' },
            }
        }
    end,

    apply = function(self, back)
        G.GAME.abn_inverse = true
    end,
}

SMODS.Back {
    key = 'adopted',
    name = 'Adopted Deck',
    atlas = 'AbandoniaInverseDecks',
    pos = { x = 1, y = 0 },

    config = {
        vouchers = { "v_abn_carbon_dating" },
        extra = {
            ante_scaling = 2,
        },
    },

    initial_deck = {
        ranks = { "5", "6", "7", "8", "9", "10", "Jack", "Queen", "King" },
        exclude = true,
    },

    abandonia = {
        create_leafs = true,
        create_bells = true,
        create_acorns = true,
        create_florettes = true,
        create_stars = true,
        create_moons = true,
        create_crowns = true,
        create_talons = true,
    },

    loc_vars = function(self, info_queue, back)
        return {
            vars = {
                localize { type = 'name_text', key = self.config.vouchers[1], set = 'Voucher' },
                self.config.extra.ante_scaling,
            }
        }
    end,

    apply = function(self, back)
        G.GAME.abn_inverse = true
        G.GAME.starting_params.ante_scaling =
            G.GAME.starting_params.ante_scaling * self.config.extra.ante_scaling

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.1,
            func = function()
                local rank_mapping = {
                    ['Ace'] = 'abn_11',
                    ['2'] = 'abn_12',
                    ['3'] = 'abn_13',
                    ['4'] = 'abn_14',
                }

                for _, playing_card in ipairs(G.playing_cards or {}) do
                    local new_rank = rank_mapping[playing_card.base.value]

                    if new_rank then
                        SMODS.change_base(playing_card, nil, new_rank)
                    end
                end

                return true
            end
        }))
    end,
}