SMODS.Voucher({ -- Overstock Maximum
	key = "overstock_maximum",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 0,
		y = 0,
	},
	config = {
		extra = {
			inc = 1,
		},
	},
	
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.inc } }
	end,
	requires = { "v_overstock_plus" },
	redeem = function(self, card)
		local cae = card.ability.extra
		change_shop_size(cae.inc)
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({ -- Tarot Master
	key = "tarot_master",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 1,
		y = 0,
	},
	config = {
		extra = {},
	},
	
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
	end,
	requires = { "v_tarot_tycoon" },
	redeem = function(self, card)
		local cae = card.ability.extra
		G.GAME.modifiers.abn_tarot_odd = true
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "planet_master",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 2,
		y = 0,
	},
	config = {
		extra = {},
	},
	
	requires = { "v_planet_tycoon" },
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		G.GAME.modifiers.abn_planet_odd = true
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "money_master",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 3,
		y = 0,
	},
	config = {
		extra = {
			discount = 70,
		},
	},
	
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.discount } }
	end,
	requires = { "v_liquidation" },
	redeem = function(self, card)
		local cae = card.ability.extra
		G.GAME.discount_percent = cae.discount
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "glow_master",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 4,
		y = 0,
	},
	config = {
		extra = {
		},
	},
	requires = { "v_glow_up" },
	
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		G.GAME.modifiers.abn_all_edition = true
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "food_master",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 5,
		y = 0,
	},
	config = {
		extra = {
			lim = 1
		},
	},
	
	requires = { "v_nacho_tong" },
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.lim } }
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		SMODS.change_play_limit(cae.lim)
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})
SMODS.Voucher({
	key = "recycle_master",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 6,
		y = 0,
	},
	config = {
		extra = {
			lim = 1
		},
	},
	
	requires = { "v_recyclomancy" },
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.lim } }
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		SMODS.change_discard_limit(cae.lim)
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "negative_master",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 7,
		y = 0,
	},
	config = {
		extra = {
			lim = 2
		},
	},
	requires = { "v_antimatter" },
	
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.lim } }
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		G.jokers.config.card_limit = G.jokers.config.card_limit + cae.lim
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})
SMODS.Voucher({
	key = "reroll_master",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 0,
		y = 1,
	},
	config = {
		extra = {
		},
	},
	
	requires = { "v_reroll_glunt" },
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.lim } }
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		G.GAME.modifiers.abn_no_reroll_increase = true
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "gold_tree",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 1,
		y = 1,
	},
	config = {
		extra = {
			interest = 30
		},
	},
	
	requires = { "v_money_tree" },
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.interest } }
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		G.E_MANAGER:add_event(Event({
			func = function()
				G.GAME.interest_cap = cae.interest
				return true
			end
		}))
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "cataclysm_globe",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 2,
		y = 1,
	},
	config = {
		extra = {
			interest = 30
		},
	},
	
	requires = { "v_omen_globe" },
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.lim } }
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		G.GAME.modifiers.abn_guarantee_spectral_in_tarot = true
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "satellite",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 3,
		y = 1,
	},
	config = {
		extra = {
			interest = 30
		},
	},
	
	requires = { "v_observatory" },
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.lim } }
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
	end,
	calculate = function(self, card, context)
		if context.end_of_round and context.main_eval then
			for k, v in pairs(G.consumeables.cards) do
				if v.ability.set == "Planet" and not (v.edition and v.edition.negative) then
					v:set_edition("e_negative")
				end
			end
		end
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "illusion_master",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 4,
		y = 1,
	},
	config = {
		extra = {
		},
	},
	requires = { "v_illusion" },
	
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		G.GAME.abn_guarantee_double_modif = true
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "forget_fossil",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 5,
		y = 1,
	},
	config = {
		extra = {
			ante = 2
		},
	},
	requires = { "v_petroglyph" },
	
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.ante } }
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		ease_ante(-cae.ante)
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "fan_edit",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 6,
		y = 1,
	},
	config = {
		extra = {
			cost = 5
		},
	},
	requires = { "v_retcon" },
	
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.cost } }
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		G.GAME.abn_boss_reroll_cost = cae.cost
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "industrial_brush",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 7,
		y = 1,
	},
	config = {
		extra = {
			inc = 2
		},
	},
	
	requires = { "v_paltte" },
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.inc } }
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		G.hand:change_size(cae.inc)
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "athame",
	atlas = "AbandoniaVouchers",
	pos = {
		x = 4,
		y = 2,
	},
	
})

SMODS.Voucher({
	key = "ink_and_quill",
	atlas = "AbandoniaVouchers",
	pos = {
		x = 5,
		y = 2,
	},
	
    
    abn_artist_credits = {
        artist = "0kronix",
    },
})

SMODS.Voucher({
	key = "fountain_pen",
	atlas = "AbandoniaVouchers",
	pos = {
		x = 6,
		y = 2,
	},
	
	requires = { "v_abn_ink_and_quill" },
    
    abn_artist_credits = {
        artist = "0kronix",
    },
})

SMODS.Voucher({
	key = "magnet",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 1,
		y = 3,
	},
	
})

SMODS.Voucher({
	key = "electromagnet",
	atlas = "AbandoniaVouchers",
	pos = {
		x = 2,
		y = 3,
	},
	
	requires = { "v_abn_magnet" },
})

SMODS.Voucher({
    key = "pattern",
    atlas = "AbandoniaVouchers",
    pos = {
        x = 3,
        y = 3,
    },
    

    calculate = function(self, card, context)
        if context.setting_blind then
            local most_used_key = nil
            local highest_uses = -1

            local profile_stats = nil
            if G.PROFILES and G.SETTINGS and G.SETTINGS.profile and G.PROFILES[G.SETTINGS.profile] then
                profile_stats = G.PROFILES[G.SETTINGS.profile].consumeable_usage
            elseif G.PROFILE then
                profile_stats = G.PROFILE.consumeable_usage
            end

            for _, center in pairs(G.P_CENTERS) do
                if center.set == "Tarot" or center.set == "Planet" then
                    local curr_uses = 0
                    if profile_stats and profile_stats[center.key] then
                        curr_uses = profile_stats[center.key].count or profile_stats[center.key] or 0
                    end

                    if curr_uses > highest_uses then
                        highest_uses = curr_uses
                        most_used_key = center.key
                    end
                end
            end

            if not most_used_key or highest_uses <= 0 then
                most_used_key = "c_fool"
            end

            local card_type = "Tarot"
            if G.P_CENTERS[most_used_key] and G.P_CENTERS[most_used_key].set then
                card_type = G.P_CENTERS[most_used_key].set
            end

            if #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
                G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.4,
                    func = function()
                        local new_card = create_card(card_type, G.consumeables, nil, nil, nil, nil, most_used_key, 'pattern_voucher')
                        new_card:add_to_deck()
                        G.consumeables:emplace(new_card)
                        G.GAME.consumeable_buffer = G.GAME.consumeable_buffer - 1
                        return true
                    end
                }))
            end
        end
    end,
})

SMODS.Voucher({
    key = "tesselation",
    atlas = "AbandoniaVouchers",
    pos = {
        x = 4,
        y = 3,
    },
    
    requires = {"v_abn_pattern"},

    calculate = function(self, card, context)
        if context.setting_blind then
            local first_key, second_key = nil, nil
            local first_uses, second_uses = -1, -1

            local profile_stats = nil
            if G.PROFILES and G.SETTINGS and G.SETTINGS.profile and G.PROFILES[G.SETTINGS.profile] then
                profile_stats = G.PROFILES[G.SETTINGS.profile].consumeable_usage
            elseif G.PROFILE then
                profile_stats = G.PROFILE.consumeable_usage
            end

            for _, center in pairs(G.P_CENTERS) do
                if center.consumeable then
                    local curr_uses = 0
                    if profile_stats and profile_stats[center.key] then
                        curr_uses = profile_stats[center.key].count or profile_stats[center.key] or 0
                    end

                    if curr_uses > first_uses then
                        second_uses = first_uses
                        second_key = first_key
                        first_uses = curr_uses
                        first_key = center.key
                    elseif curr_uses > second_uses then
                        second_uses = curr_uses
                        second_key = center.key
                    end
                end
            end

            if not first_key or first_uses <= 0 then
                first_key = "c_fool"
            end
            if not second_key or second_uses <= 0 then
                second_key = first_key
            end

            local keys_to_spawn = {first_key, second_key}

            for _, key in ipairs(keys_to_spawn) do
                local card_type = "Tarot"
                if G.P_CENTERS[key] and G.P_CENTERS[key].set then
                    card_type = G.P_CENTERS[key].set
                end

                if #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
                    G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.4,
                        func = function()
                            local new_card = create_card(card_type, G.consumeables, nil, nil, nil, nil, key, 'tesselation_voucher')
                            new_card:add_to_deck()
                            G.consumeables:emplace(new_card)
                            G.GAME.consumeable_buffer = G.GAME.consumeable_buffer - 1
                            return true
                        end
                    }))
                end
            end
        end
    end,
})

SMODS.Voucher({
    key = "silver_spoon",
    atlas = "AbandoniaVouchers",
	abn_rarity = 2,
    pos = {
        x = 5,
        y = 3,
    },
    
    
    redeem = function(self, card)
        G.GAME.silver_spoon_used = false
    end,

    calculate = function(self, card, context)
        local is_valid_purchase = (context.buying_card and context.card ~= card) or context.open_booster
        
        if is_valid_purchase and not G.GAME.silver_spoon_used then
            local target_item = context.card or context.to_open
            
            if target_item and target_item.config and target_item.config.center and target_item.config.center.key == "v_abn_silver_spoon" then
                return
            end

            local cost = target_item and target_item.cost or 0
            
            if cost > 0 then
                G.GAME.silver_spoon_used = true
                
                local refund = math.floor(cost * 0.5)
                if refund > 0 then
                    ease_dollars(refund)
                    card:juice_up(0.3, 0.3)
                end
            end
        end
        
        if context.starting_shop then
            G.GAME.silver_spoon_used = false
        end
    end,
})

SMODS.Voucher({
    key = "heirloom",
    atlas = "AbandoniaVouchers",
    pos = {
        x = 6,
        y = 3,
    },
    
    requires = { "v_abn_silver_spoon" },
    
    redeem = function(self, card)
        G.GAME.heirloom_ready = true
    end,

    calculate = function(self, card, context)
        local is_valid_purchase = (context.buying_card and context.card ~= card) or context.open_booster
        
        if is_valid_purchase and G.GAME.heirloom_ready then
            local target_item = context.card or context.to_open
            
            if target_item and target_item.config and target_item.config.center and target_item.config.center.key == "v_abn_heirloom" then
                return
            end

            ease_dollars(2)
        end
        
        if context.starting_shop then
            G.GAME.heirloom_ready = true
        end
		
		if context.ending_shop then
			G.GAME.heirloom_ready = false
		end
    end,
})

SMODS.Voucher({
    key = "empower",
    atlas = "AbandoniaVouchers",
    pos = {
        x = 1,
        y = 5,
    },
    
    in_pool = function(self, args)
		for _, area in ipairs(SMODS.get_card_areas("jokers")) do
			for __, joker in ipairs(area.cards) do
				if ABN.get_joker_enh(joker) then return true end
			end
		end
	end,

    abn_artist_credits = {
        artist = "Littlesamu",
    },
})

SMODS.Voucher({
    key = "power_rank",
    atlas = "AbandoniaVouchers",
    pos = {
        x = 0,
        y = 3,
    },
    
    requires = { "v_abn_empower" },

    abn_artist_credits = {
        artist = "0kronix",
    },
})

local function abn_enh_pool(is_vanilla)
	local pool = {}
	for _, key in ipairs(ABN.EnhStickerPool) do
		local sticker = ABN.EnhStickers[key]
		if sticker and (sticker.abn_vanilla and true or false) == is_vanilla then
			table.insert(pool, key)
		end
	end
	return pool
end
local old_set_cost = Card.set_cost
function Card:set_cost()
	old_set_cost(self)
	if self.ability and self.ability.abn_enh_cost then
		self.cost = self.cost + self.ability.abn_enh_cost
	end
end

local old_card_for_shop = create_card_for_shop
function create_card_for_shop(area)
	local card = old_card_for_shop(area)
	if card and card.ability and card.ability.set == "Joker" then
		local enh_sticker = nil
		local cost_increase = 0

		if G.GAME.used_vouchers["v_abn_power_rank"] then
			if SMODS.pseudorandom_probability(card, "v_abn_power_rank_nonvanilla", 1, 6) then
				enh_sticker = SMODS.poll_object({pool = abn_enh_pool(false), seed = "abn_power_rank_nonvanilla"})
			elseif SMODS.pseudorandom_probability(card, "v_abn_power_rank_vanilla", 1, 3) then
				enh_sticker = SMODS.poll_object({pool = abn_enh_pool(true), seed = "abn_power_rank_vanilla"})
			end
			cost_increase = 4
		elseif G.GAME.used_vouchers["v_abn_empower"] then
			if SMODS.pseudorandom_probability(card, "v_abn_empower", 1, 5) then
				enh_sticker = SMODS.poll_object({pool = abn_enh_pool(true), seed = "abn_empower_vanilla"})
			end
			cost_increase = 2
		end

		if enh_sticker then
			card:add_sticker(enh_sticker, true)
			card.ability.abn_enh_cost = cost_increase
			card:set_cost()
		end
	end

	return card
end

SMODS.Voucher({
    key = "bios_utility",
    atlas = "NewestiaVouchers",
    pos = {x = 3, y = 0},
    
    requires = { "v_hieroglyph" },
	config = {extra = {selection = 2, hand_size = 1, win_ante = 4}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_newestia_only", set = "Other"}
		return {vars = {voucher.ability.extra.selection, voucher.ability.extra.hand_size, voucher.ability.extra.win_ante}}
	end,
    in_pool = function(self, args)
		return G.GAME.abn_newestia and G.GAME.round_resets.ante % 2 == 0
	end,
    redeem = function(self, voucher)
        SMODS.change_play_limit(voucher.ability.extra.selection)
		SMODS.change_discard_limit(voucher.ability.extra.selection)
		G.hand:change_size(voucher.ability.extra.hand_size)
		G.GAME.win_ante = G.GAME.win_ante + voucher.ability.extra.win_ante
    end,
    abn_artist_credits = {
        artist = "Vega",
    },
})

SMODS.Voucher({
    key = "thorn_field",
    atlas = "NewestiaVouchers",
    pos = {x = 7, y = 0},
    
    requires = { "v_grabber" },
	config = {extra = {asc = 0.25, hand_min = 5, blind_size = 1.5, win_ante = 1}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_newestia_only", set = "Other"}
		return {vars = {voucher.ability.extra.asc, voucher.ability.extra.hand_min, voucher.ability.extra.blind_size, voucher.ability.extra.win_ante}}
	end,
    in_pool = function(self, args)
		return G.GAME.abn_newestia and G.GAME.abn_newestia_asc_hand_played --See ABN.calculate in main.lua
	end,
    redeem = function(self, voucher)
		G.GAME.starting_params.ante_scaling = G.GAME.starting_params.ante_scaling * voucher.ability.extra.blind_size
		G.GAME.win_ante = G.GAME.win_ante + voucher.ability.extra.win_ante
    end,
	calculate = function(self, voucher, context)
		if context.initial_scoring_step and #context.scoring_hand > voucher.ability.extra.hand_min then
			return {asc = voucher.ability.extra.asc * (#context.scoring_hand - voucher.ability.extra.hand_min)}
		end
	end,
    abn_artist_credits = {
        artist = "0kronix",
    },
})

SMODS.Voucher({
    key = "out_of_stock",
    atlas = "NewestiaVouchers",
    pos = {x = 6, y = 0},
    
    requires = { "v_overstock" },
	config = {extra = {add = 1}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_newestia_only", set = "Other"}
		return {vars = {voucher.ability.extra.add}}
	end,
    in_pool = function(self, args)
		return G.GAME.abn_newestia and G.GAME.abn_voucher_purchased_during_newestia --See ABN.calculate in main.lua
	end,
	calculate = function(self, voucher, context)
		if context.starting_shop then
			local voucher = SMODS.poll_object({
				type = "Voucher",
				seed = "v_abn_out_of_stock",
				filter = function(pool)
					local filtered = {}
					for _, obj in pairs(pool) do
						if G.P_CENTERS[obj.key] and G.P_CENTERS[obj.key].original_mod then
                        	table.insert(filtered, obj)
                    	end
					end
					if #filtered == 0 then filtered[1] = "v_blank" end --Prevents crash from returning an empty pool
					return filtered
				end
			})
			if voucher and voucher ~= "v_blank" then
				SMODS.add_voucher_to_shop(voucher, true)
			end
		end
	end,
    abn_artist_credits = {
        artist = "0kronix",
    },
})

SMODS.Voucher({
    key = "counterfeit_chip",
    atlas = "NewestiaVouchers",
    pos = {x = 0, y = 0},
    
    requires = { "v_magic_trick" },
	config = {extra = {blind_size = 1.3}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_newestia_only", set = "Other"}
		return {vars = {voucher.ability.extra.blind_size}}
	end,
    in_pool = function(self, args)
		return G.GAME.abn_newestia and G.GAME.abn_newestia_modded_suit_played --See ABN.calculate in main.lua
	end,
    redeem = function(self, voucher)
		G.GAME.starting_params.ante_scaling = G.GAME.starting_params.ante_scaling * voucher.ability.extra.blind_size
    end,
	calculate = function(self, voucher, context)
		if context.modify_booster_card or context.modify_shop_card then
			if ABN.is_modded_suit(context.card) or ABN.is_modded_rank(context.card) then
				abn_add_stamp(context.card)
			end
		end
	end,
    abn_artist_credits = {
        artist = "Vega",
    },
})

SMODS.Voucher({
    key = "earth_mover",
    atlas = "NewestiaVouchers",
    pos = {x = 5, y = 0},
    
    requires = { "v_telescope" },
	config = {extra = {xmult = 2, xchips = 2, win_ante = 1}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_newestia_only", set = "Other"}
		return {vars = {voucher.ability.extra.xmult, voucher.ability.extra.xchips, voucher.ability.extra.win_ante}}
	end,
    in_pool = function(self, args)
		return G.GAME.abn_newestia and G.GAME.abn_newestia_modded_planet_used --See ABN.calculate in main.lua
	end,
    redeem = function(self, voucher)
		G.GAME.win_ante = G.GAME.win_ante + voucher.ability.extra.win_ante
    end,
	calculate = function(self, voucher, context)
		if context.setting_blind then
			G.GAME.v_abn_earth_mover_first_modded_hand = false
			G.GAME.v_abn_earth_mover_first_vanilla_hand = false
		elseif context.final_scoring_step then
			local modded = ABN.is_modded_hand(context.scoring_name)
			if modded and not G.GAME.v_abn_earth_mover_first_modded_hand then
				G.GAME.v_abn_earth_mover_first_modded_hand = true
				return {x_mult = voucher.ability.extra.xmult}
			elseif not modded and not G.GAME.v_abn_earth_mover_first_vanilla_hand then
				G.GAME.v_abn_earth_mover_first_vanilla_hand = true
				return {x_chips = voucher.ability.extra.xchips}
			end
		end
	end,
    abn_artist_credits = {
        artist = "0kronix",
    },
})

SMODS.Voucher({
    key = "carbon_dating",
    atlas = "NewestiaVouchers",
    pos = {x = 2, y = 0},
    
    requires = { "v_crystal_ball" },
	config = {extra = {draw_bonus = 1}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_newestia_only", set = "Other"}
		return {vars = {voucher.ability.extra.draw_bonus}}
	end,
    in_pool = function(self, args)
		return G.GAME.abn_newestia and G.GAME.abn_newestia_small_blind_beaten_with_no_hands_discards_left --See ABN.calculate in main.lua
	end,
    redeem = function(self, voucher)
		if G.GAME.round_resets.blind_states.Small == "Upcoming" then
			G.GAME.abn_newestia_current_blinds.Small = ABN.new_newestia_boss("boss")
			G.GAME.abn_newestia_original_blinds.Small = ABN.new_vanilla_boss()
			G.GAME.round_resets.blind_choices.Small = (G.GAME.abn_newestia and G.GAME.abn_newestia_current_blinds or G.GAME.abn_newestia_original_blinds).Small
		end
    end,
	calculate = function(self, voucher, context)
		if context.drawing_cards then
			return {cards_to_draw = context.amount + voucher.ability.extra.draw_bonus}
		end
	end,
    abn_artist_credits = {
        artist = "Vega",
    },
})

SMODS.Voucher({
    key = "carnival_coupon",
    atlas = "NewestiaVouchers",
    pos = {x = 4, y = 0},
    
    requires = { "v_blank" },
	config = {extra = {joker_slots = 2, win_ante = 1}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_newestia_only", set = "Other"}
		return {vars = {voucher.ability.extra.joker_slots, voucher.ability.extra.win_ante}}
	end,
    in_pool = function(self, args)
		return G.GAME.abn_newestia and G.GAME.abn_newestia_big_blind_beaten_with_over_five_jokers --See ABN.calculate in main.lua
	end,
    redeem = function(self, voucher)
		G.jokers.config.card_limit = G.jokers.config.card_limit + voucher.ability.extra.joker_slots
		G.GAME.win_ante = G.GAME.win_ante + voucher.ability.extra.win_ante
		if G.GAME.round_resets.blind_states.Big == "Upcoming" then
			G.GAME.abn_newestia_current_blinds.Big = ABN.new_newestia_boss("showdown")
			G.GAME.abn_newestia_original_blinds.Big = ABN.new_vanilla_boss(true)
			G.GAME.round_resets.blind_choices.Big = (G.GAME.abn_newestia and G.GAME.abn_newestia_current_blinds or G.GAME.abn_newestia_original_blinds).Big
		end
    end,
    abn_artist_credits = {
        artist = "Okronix",
    },
})

SMODS.Voucher({
    key = "masterworks",
    atlas = "AbandoniaVouchers",
	abn_rarity = 2,
    pos = {
        x = 0,
        y = 4,
    },
    
    config = {
        extra = {
            set = "None",
        }
    },

    calculate = function(self, card, context)
        if G.GAME.blind and G.GAME.blind.boss and context.using_consumeable and context.consumeable and context.consumeable.ability and context.consumeable.ability.set then
            card.ability.extra.set = context.consumeable.ability.set
        end

        if context.starting_shop and card.ability.extra.set ~= "None" then
            local set_to_booster = {
                ["Tarot"]        = "p_abn_arcana_kiddy",
                ["Spectral"]     = "p_abn_spectral_kiddy",
                ["Planet"]       = "p_abn_celestial_kiddy",
                ["astro_cards"]  = "p_abn_astro_kiddy",
                ["sigils"]       = "p_abn_sigil_kiddy",
                ["weather_report"] = "p_abn_weather_kiddy",
                ["lexica"]       = "p_abn_lexica_kiddy",
                ["continent"]    = "p_abn_continent_kiddy",
                ["solid_state"]  = "p_abn_solid_state_kiddy",
                ["program_pack"] = "p_abn_program_kiddy",
                ["calligraphy"]  = "p_abn_calligraphy_kiddy",
                ["glyphs"]       = "p_abn_glyph_kiddy",
                ["calamity_cards"] = "p_abn_calamity_kiddy",
                ["illusion"]     = "p_abn_illusion_kiddy",
                ["crimson"]      = "p_abn_crimson_kiddy",
            }

            local pack_key = set_to_booster[card.ability.extra.set]

            if pack_key and G.P_CENTERS[pack_key] and G.shop_booster then
                local booster_card = Card(
                    G.shop_booster.T.x + G.shop_booster.T.w / 2,
                    G.shop_booster.T.y,
                    G.CARD_W * 1.27,
                    G.CARD_H * 1.27,
                    G.P_CARDS.empty,
                    G.P_CENTERS[pack_key],
                    { bypass_discovery_center = true, bypass_discovery_ui = true }
                )
                create_shop_card_ui(booster_card, 'Booster', G.shop_booster)
                booster_card.ability.booster_pos = #G.shop_booster.cards + 1
                booster_card:start_materialize()
                G.shop_booster:emplace(booster_card)
            end

            card.ability.extra.set = "None"
        end
    end,

    abn_artist_credits = {
        artist = "Superthing",
    },
})

SMODS.Voucher({
    key = "smelting",
    atlas = "AbandoniaVouchers",
    pos = {
        x = 7,
        y = 3,
    },
    
    requires = { "v_abn_masterworks" },
    config = {
        extra = {
            dollars = 2,
        }
    },
	
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.dollars } }
	end,

    update = function(self, card)
        if card.area == G.vouchers and G.consumeables then
            for _, _card in ipairs(G.consumeables.cards) do
                if not _card.ability.masterworked then
                    _card.ability.masterworked = true
                    _card.ability.extra_value = (_card.ability.extra_value or 0) + card.ability.extra.dollars
                    _card:set_cost()
                end
            end
        end
    end,

    calculate = function(self, card, context)
        if context.selling_card and context.card and context.card.ability and context.card.ability.consumeable then
            if context.card.edition and context.card.edition.key then
                local edition_donor = context.card.edition.key
                local valid_targets = {}

                for _, cons in ipairs(G.consumeables.cards) do
                    if cons ~= context.card and (not cons.edition or cons.edition.key ~= edition_to_transfer) then
                        table.insert(valid_targets, cons)
                    end
                end

                if #valid_targets > 0 then
                    local target = pseudorandom_element(valid_targets, pseudoseed('smelting_edition'))
                    target:set_edition(edition_donor, true)
                end
            end
        end
    end,

    abn_artist_credits = {
        artist = "Superthing",
    },
})

SMODS.Voucher({
    key = "forbidden_fruit",
    atlas = "AbandoniaVouchers",
    pos = {
        x = 2,
        y = 2,
    },
    

	redeem = function(self, card)
		G.GAME.abn_underhands_unlocked = true
	end,
    
    calculate = function(self, card, context)
        if context.setting_blind then
            local multiplier = 1 + (0.10 * (G.GAME.round_resets.ante or 1))
            G.GAME.blind.chips = math.floor(G.GAME.blind.chips * multiplier)
            G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
        end
    end,

    abn_artist_credits = {
        artist = "?",
    },
})

local get_return_ante = function(voucher)
	return voucher.ability.extra.return_ante + (G.GAME.abn_voucher_return_later or 0)
end

local redeem_return_ante = function(self, voucher)
	local ante_change = -G.GAME.round_resets.ante + get_return_ante(voucher)
	ease_ante(ante_change)
	G.GAME.round_resets.blind_ante = G.GAME.round_resets.blind_ante or G.GAME.round_resets.ante
	G.GAME.round_resets.blind_ante = G.GAME.round_resets.blind_ante + ante_change
end

SMODS.Voucher {
  key = 'executioner_switch',
  atlas = 'JimboStakeVouchers',
  pos = { x = 0, y = 0 },
  config = {extra = {return_ante = -1, mayhem = -1}},
  loc_vars = function(self, info_queue, voucher)
	info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
    return { vars = { get_return_ante(voucher), voucher.ability.extra.mayhem } }
  end,

  redeem = redeem_return_ante,
  calculate = function(self, voucher, context)
	if context.joker_type_destroyed and context.card.ability.set == "Joker" then
	  return {
		dollars = context.card.sell_cost,
		func = function()
		  ABN.mayhem(voucher.ability.extra.mayhem)
		end
	  }
	end
  end,

    in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

  abn_artist_credits = {
    artist = "0kronix",
  },
}

SMODS.Voucher {
	key = 'clockspin',
	atlas = 'JimboStakeVouchers',
	pos = { x = 1, y = 0 },
	config = {extra = {return_ante = -1, mayhem = -1}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		return { vars = { get_return_ante(voucher), voucher.ability.extra.mayhem } }
	end,

	redeem = redeem_return_ante,
	calculate = function(self, voucher, context)
		if context.end_of_round and context.main_eval and context.beat_boss and G.GAME.blind.boss and G.GAME.blind.config.blind.boss.showdown then
			local jokers = 0
			ABN.all_jokers(function() jokers = jokers + 1 end)
			if jokers > 0 then
				ABN.mayhem(-jokers, true)
			end
		elseif context.end_of_round and context.main_eval and not context.game_over and G.GAME.blind.big and not G.GAME.abn_second_big_blind then
			G.GAME.abn_second_big_blind = 1
			-- See lovely/repeat_blind.toml for how repeating the Big Blind works
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}

SMODS.Voucher {
	key = 'amperage_meter',
	atlas = 'JimboStakeVouchers',
	pos = { x = 3, y = 0 },
	config = {extra = {return_ante = -1, amp = 2, mayhem = 1.5}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		return { vars = { get_return_ante(voucher), voucher.ability.extra.amp, voucher.ability.extra.mayhem } }
	end,

	redeem = redeem_return_ante,
	calculate = function(self, voucher, context)
		if context.before then
			voucher.ability.extra.allow_scoring = true
		elseif context.after then
			voucher.ability.extra.allow_scoring = false
		elseif context.post_trigger and context.other_card.ability and context.other_card.ability.set == "Joker" and not context.other_card.config.center.original_mod and voucher.ability.extra.allow_scoring and not context.other_context.before and not context.other_context.after then
			ABN.mayhem(voucher.ability.extra.mayhem, true)
			SMODS.calculate_effect({amp = voucher.ability.extra.amp}, context.other_card)
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}


SMODS.Voucher {
	key = 'zero_hour',
	atlas = 'JimboStakeVouchers',
	pos = { x = 5, y = 0 },
	config = {extra = {return_ante = -1, ante_gain = 1, mayhem = 3}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		return { vars = { get_return_ante(voucher), voucher.ability.extra.ante_gain, voucher.ability.extra.mayhem } }
	end,

	redeem = redeem_return_ante,
	calculate = function(self, voucher, context)
		if context.ante_change then
			ABN.mayhem(voucher.ability.extra.mayhem, true)
			if G.GAME.round_resets.ante + context.ante_change <= get_return_ante(voucher) then
				G.GAME.abn_voucher_return_later = (G.GAME.abn_voucher_return_later or 0) + voucher.ability.extra.ante_gain
			end
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}

SMODS.Voucher {
	key = 'rare_vaccine',
	atlas = 'JimboStakeVouchers',
	pos = { x = 6, y = 0 },
	config = {extra = {return_ante = -1, mayhem_plague = -4, mayhem_virus = -8}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		return { vars = { get_return_ante(voucher), voucher.ability.extra.mayhem_plague, voucher.ability.extra.mayhem_virus } }
	end,

	redeem = redeem_return_ante,
	calculate = function(self, voucher, context)
		if context.before then
			voucher.ability.extra.allow_scoring = true
		elseif context.after then
			voucher.ability.extra.allow_scoring = false
		elseif context.post_trigger and context.other_card.ability and context.other_card.ability.set == "Joker" and voucher.ability.extra.allow_scoring and not context.other_context.before and not context.other_context.after then
			if context.other_card.config.center.rarity == "abn_VirusRare" then
				ABN.mayhem(voucher.ability.extra.mayhem_virus, true)
			elseif context.other_card.config.center.pools and context.other_card.config.center.pools.Plagued then
				ABN.mayhem(voucher.ability.extra.mayhem_plague, true)
			end
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}

SMODS.Voucher {
	key = 'pitch_machine',
	atlas = 'JimboStakeVouchers',
	pos = { x = 7, y = 0 },
	config = {extra = {return_ante = -1, van_amp = 1, van_may = 2, mod_mod = 1, mod_may = 3}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		local vae = voucher.ability.extra
		return { vars = { get_return_ante(voucher), vae.van_amp, vae.van_may, vae.mod_mod, vae.mod_may } }
	end,

	redeem = function(self, voucher)
		redeem_return_ante(self, voucher)
		for name, hand in pairs(G.GAME.hands) do
			if ABN.is_modded_hand(name) then
				hand.abn_modulate = hand.abn_modulate or 1
				hand.l_abn_modulate = hand.l_abn_modulate or voucher.ability.extra.mod_mod
				hand.s_abn_modulate = hand.s_abn_modulate or 1
			else
				hand.abn_amp = hand.abn_amp or 1
				hand.l_abn_amp = hand.l_abn_amp or voucher.ability.extra.van_amp
				hand.s_abn_amp = hand.s_abn_amp or 1
			end
		end
	end,
	calculate = function(self, voucher, context)
		if context.poker_hand_changed and context.old_level and context.new_level then
			local level_change = context.new_level - context.old_level
			if level_change == 0 then return end
			local hand = G.GAME.hands[context.scoring_name]
			--local vae = voucher.ability.extra
			if ABN.is_modded_hand(context.scoring_name) then
				--hand.abn_modulate = (hand.abn_modulate or 1) + vae.mod_mod
				hand.abn_mayhem = (hand.abn_mayhem or 0) + voucher.ability.extra.mod_may * level_change
			else
				--hand.abn_amp = (hand.abn_amp or 1) + vae.van_amp
				hand.abn_mayhem = (hand.abn_mayhem or 0) + voucher.ability.extra.van_may * level_change
			end
		elseif context.final_scoring_step and G.GAME.hands[context.scoring_name].abn_mayhem then
			ABN.mayhem(G.GAME.hands[context.scoring_name].abn_mayhem, true)
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}

local old_ui_current_hand = create_UIBox_current_hand_row
function create_UIBox_current_hand_row(handname, simple, in_collection)
	local ui = old_ui_current_hand(handname, simple, in_collection)
	if ui and not in_collection and G.GAME then
		local insert_nodes = {before = {}, after = {}}
		if G.GAME.hands[handname].abn_modulate and G.GAME.hands[handname].abn_modulate ~= 1 then
			table.insert(insert_nodes.before, {n=G.UIT.T, config={text = "X", scale = 0.25, colour = G.C.ABN_MODULATE}})
			table.insert(insert_nodes.before, {n=G.UIT.C, config={align = "cm", padding = 0.01, r = 0.1, colour = G.C.ABN_MODULATE, minw = 1.1}, nodes={
				{n=G.UIT.T, config={text = number_format(G.GAME.hands[handname].abn_modulate, 1000000), scale = 0.45, colour = G.C.UI.TEXT_LIGHT}},
				{n=G.UIT.B, config={w = 0.08, h = 0.01}}
			}})
		end
		if G.GAME.hands[handname].abn_amp and G.GAME.hands[handname].abn_amp ~= 1 then
			table.insert(insert_nodes.after, {n=G.UIT.T, config={text = "X", scale = 0.25, colour = G.C.ABN_AMPERAGE}})
			table.insert(insert_nodes.after, {n=G.UIT.C, config={align = "cm", padding = 0.01, r = 0.1, colour = G.C.ABN_AMPERAGE, minw = 1.1}, nodes={
				{n=G.UIT.T, config={text = number_format(G.GAME.hands[handname].abn_amp, 1000000), scale = 0.45, colour = G.C.UI.TEXT_LIGHT}},
				{n=G.UIT.B, config={w = 0.08, h = 0.01}}
			}})
		end
		if G.GAME.hands[handname].abn_mayhem and G.GAME.hands[handname].abn_mayhem ~= 0 then
			table.insert(insert_nodes.after, {n=G.UIT.T, config={text = "+", scale = 0.45, colour = G.C.UI.TEXT_LIGHT}})
			table.insert(insert_nodes.after, {n=G.UIT.C, config={align = "cm", padding = 0.01, r = 0.1, colour = G.C.ABN_MAYHEM_DARK, minw = 1.1}, nodes={
				{n=G.UIT.T, config={text = number_format(G.GAME.hands[handname].abn_mayhem, 1000000), scale = 0.45, colour = G.C.UI.TEXT_LIGHT}},
				{n=G.UIT.B, config={w = 0.08, h = 0.01}}
			}})
		end
		local count = #insert_nodes.before + #insert_nodes.after
		if count > 0 then
			ABN.iterate_edit_ui(ui, function(node)
				if node.config and node.config.colour == G.C.BLACK and not node.config.minw then
					local old_count = 0.1
					for _, n in ipairs(node.nodes) do
						if n.n == G.UIT.C then
							n.config.align = "cm"
							old_count = old_count + 1
							count = count + 1
						end
					end
					for _, n in ipairs(insert_nodes.before) do
						table.insert(node.nodes, 1, n)
					end
					for _, n in ipairs(insert_nodes.after) do
						table.insert(node.nodes, n)
					end
					for _, n in ipairs(node.nodes) do
						if n.config.minw then
							n.config.minw = n.config.minw * old_count / count
						end
					end
					return true
				end
			end)
		end
	end
	return ui
end

SMODS.Voucher {
	key = 'illegal_glove',
	atlas = 'JimboStakeVouchers',
	pos = { x = 5, y = 1 },
	config = {extra = {return_ante = -1, xmult = 1.5, mayhem = 5}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		return { vars = { get_return_ante(voucher), voucher.ability.extra.xmult, voucher.ability.extra.mayhem } }
	end,

	redeem = function(self, voucher)
		redeem_return_ante(self, voucher)
		G.GAME.abn_underhands_unlocked = true
	end,

	calculate = function(self, voucher, context)
		if context.final_scoring_step and Abandonia.get_underhand(context.full_hand) then
			ABN.mayhem(voucher.ability.extra.mayhem, true)
			return {x_mult = voucher.ability.extra.xmult}
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}

local backdoor_draw_return = false
SMODS.Voucher {
	key = 'backdoor_draw',
	atlas = 'JimboStakeVouchers',
	pos = { x = 6, y = 1 },
	config = {extra = {return_ante = -1, mayhem = 5, played_underhand = false}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		return { vars = { get_return_ante(voucher), voucher.ability.extra.mayhem } }
	end,

	redeem = redeem_return_ante,
	calculate = function(self, voucher, context)
		if context.setting_blind then
			voucher.ability.extra.played_underhand = false
		elseif context.after and Abandonia.get_underhand(context.full_hand) and not voucher.ability.extra.played_underhand then
			voucher.ability.extra.played_underhand = true
			ABN.mayhem(voucher.ability.extra.mayhem, true)
			backdoor_draw_return = true
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor and G.GAME.abn_underhands_unlocked
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}
local old_play_to_discard = G.FUNCS.draw_from_play_to_discard
G.FUNCS.draw_from_play_to_discard = function(e)
	if not backdoor_draw_return then
		old_play_to_discard(e)
		return
	end
	backdoor_draw_return = false
	local count = #G.play.cards + #G.hand.cards + #G.discard.cards
	local it = 1
	for _, area in ipairs({G.play, G.hand, G.discard}) do
		for k, v in ipairs(area.cards) do
			if (not v.shattered) and (not v.destroyed) then 
				draw_card(area,G.deck, it*100/count,'down', false, v)
				it = it + 1
			end
		end
	end
end

--[[
Currently disabled because it's infeasible
to prioritize cards that fit a specific hand type;
Sure, it works for smaller hands, but anything overly
specific would take way too long to search for

SMODS.Voucher {
	key = 'pheromone_perfume',
	atlas = 'JimboStakeVouchers',
	pos = { x = 7, y = 1 },
	config = {extra = {return_ante = -1, mayhem = 10}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		return { vars = { get_return_ante(voucher), voucher.ability.extra.mayhem } }
	end,

	redeem = redeem_return_ante,
	calculate = function(self, voucher, context)
		if context.setting_blind then
			ABN.mayhem(voucher.ability.extra.mayhem, true)
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}

local function try_for_hand(cards, handname)
	for a = 1, 1000 do
		local checking = {}
		local card_map = {}
		local tries = G.hand.config.card_limit * 2
		local b = 0
		while #checking < G.GAME.starting_params.play_limit and b < tries do
			b = b + 1
			local c = pseudorandom_element(cards, "v_abn_pheromone_perfume")
			if not card_map[c.sort_id] then
				table.insert(checking, c)
				card_map[c.sort_id] = true
			end
		end
		local hand_info = evaluate_poker_hand(checking)[handname][1]
		if hand_info and #hand_info > 0 then
			local hand_map = {}
			for _, card in ipairs(hand_info) do
				hand_map[card.sort_id] = true
			end
			return hand_map
		end
	end
end

local shuffle_ref = CardArea.shuffle
function CardArea:shuffle(_seed)
  local g = shuffle_ref(self, _seed)
  if next(SMODS.find_card("v_abn_pheromone_perfume")) and self == G.deck then
	local prio_map = try_for_hand(self.cards, ABN.highest_level_hand())
	if not prio_map then return g end
    local priorities = {}
    local others = {}
    for k, v in pairs(self.cards) do
      if prio_map[v.sort_id] then
        table.insert(priorities, v)
	  else
        table.insert(others, v)
      end
    end
    for _, card in ipairs(priorities) do
      table.insert(others, card)
    end
    self.cards = others
    self:set_ranks()
  end
  return g
end--]]

SMODS.Voucher {
	key = 'lever_frame',
	atlas = 'JimboStakeVouchers',
	pos = { x = 0, y = 1 },
	config = {extra = {return_ante = -1, mayhem = 2}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		return { vars = { get_return_ante(voucher), voucher.ability.extra.mayhem } }
	end,

	redeem = redeem_return_ante,

	calculate = function(self, voucher, context)
		if context.open_booster then
			G.GAME.abn_level_frame_prepare_booster = true
			G.GAME.abn_lever_frame_already_redrawn = false
			ABN.mayhem(voucher.ability.extra.mayhem, true)
		elseif context.ending_booster then
			--Just a failsafe, given that any accidental mass ABN.iterate_edit_ui usage might get laggy.
			G.GAME.abn_level_frame_prepare_booster = false
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}

local old_uibox_init = UIBox.init
function UIBox:init(args)
	if G.GAME and G.GAME.abn_level_frame_prepare_booster and args.definition then
		ABN.iterate_edit_ui(args.definition, function(node, nodes)
			if node.config and node.config.button == "skip_booster" then
				G.GAME.abn_level_frame_prepare_booster = false
				for i = 2, #nodes do
					if node.config and node.config.minh then
						node.config.minh = node.config.minh * (#nodes - 1) / #nodes
					end
				end
				table.insert(nodes, {n=G.UIT.R,config={align = "tm",padding = 0.2, minh = 1.2 * (#nodes - 1) / #nodes, minw = 1.8, r=0.15,colour = G.C.CHIPS, one_press = true, button = 'abn_lever_frame_redraw', hover = true,shadow = true, func = 'abn_lever_frame_can_redraw'}, nodes = {
                    {n=G.UIT.T, config={text = localize("k_abn_redraw_cards"), scale = 0.5, colour = G.C.WHITE, shadow = true, focus_args = {button = 'y', orientation = 'bm'}, func = 'set_button_pip'}}}})
				return true
			end
		end)
	end
	old_uibox_init(self, args)
end

G.FUNCS.abn_lever_frame_can_redraw = function(e)
	if G.pack_cards and (not (G.GAME.STOP_USE and G.GAME.STOP_USE > 0)) and not G.GAME.abn_lever_frame_already_redrawn and G.hand and #G.hand.cards > 0 then 
		e.config.colour = G.C.CHIPS
		e.config.button = 'abn_lever_frame_redraw'
	else
		e.config.colour = G.C.UI.BACKGROUND_INACTIVE
		e.config.button = nil
	end
end

G.FUNCS.abn_lever_frame_redraw = function(e)
	G.GAME.abn_lever_frame_already_redrawn = true
	G.FUNCS.draw_from_hand_to_discard()
	G.E_MANAGER:add_event(Event({
		trigger = "after",
		delay = 0.5,
		func = function()
			G.FUNCS.draw_from_deck_to_hand()
			return true
		end
	}))
end

SMODS.Voucher {
	key = 'pressure_gauge',
	atlas = 'JimboStakeVouchers',
	pos = { x = 1, y = 1 },
	config = {extra = {return_ante = -1, bs_ratio = 0.25, xpayout = 1.2, js_gain = 1}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		return { vars = { get_return_ante(voucher), voucher.ability.extra.bs_ratio, voucher.ability.extra.xpayout, voucher.ability.extra.js_gain } }
	end,

	redeem = redeem_return_ante,

	calculate = function(self, voucher, context)
		if context.setting_blind then
			G.GAME.blind.chips = G.GAME.blind.chips * (1 + voucher.ability.extra.bs_ratio * ABN.mayhem())
    		G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
			G.GAME.blind:set_text()
			G.GAME.blind:wiggle()
		elseif context.modify_final_cashout and context.amount ~= 0 then
			return {modify = context.amount * (voucher.ability.extra.xpayout - 1)}
		elseif context.blind_defeated and G.GAME.blind.boss and G.GAME.blind.config.blind.boss.hazard_blind then
			voucher.ability.extra.hazard_buffer = not voucher.ability.extra.hazard_buffer
			if not voucher.ability.extra.hazard_buffer then
				G.jokers.config.card_limit = G.jokers.config.card_limit + 1
			end
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}

SMODS.Voucher {
	key = 'esoteric_sign',
	atlas = 'JimboStakeVouchers',
	pos = { x = 2, y = 1 },
	config = {extra = {return_ante = -1, dark_amp = 1, dark_mayhem = 2, light_asc = 1, light_mayhem = 2}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		info_queue[#info_queue + 1] = ABN.suit_shade_tooltip("dark")
		info_queue[#info_queue + 1] = ABN.suit_shade_tooltip("light")
		local vae = voucher.ability.extra
		return { vars = { get_return_ante(voucher), vae.dark_amp, vae.dark_mayhem, vae.light_asc, vae.light_mayhem } }
	end,

	redeem = function(self, voucher)
		redeem_return_ante(self, voucher)
		G.GAME.abn_blind_edition_rate = (G.GAME.abn_blind_edition_rate or 0) + 0.2
	end,

	calculate = function(self, voucher, context)
		if context.individual and context.cardarea == G.play then
			local ret = nil
			if ABN.is_dark(context.other_card) then
				ABN.mayhem(voucher.ability.extra.dark_mayhem, true)
				ret = {amp = voucher.ability.extra.dark_amp}
			end
			if ABN.is_light(context.other_card) then
				ABN.mayhem(voucher.ability.extra.light_mayhem, true)
				ret = ret or {}
				ret.asc = voucher.ability.extra.light_asc
			end
			return ret
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}

local new_frontier_set_cost_ref = Card.set_cost
function Card:set_cost()
    new_frontier_set_cost_ref(self)

    if self.ability and G.jokers and G.GAME.used_vouchers then
        local has_new_frontier = G.GAME.used_vouchers.v_abn_new_frontier
        local has_dangerous_voyage = G.GAME.used_vouchers.v_abn_dangerous_voyage

        local is_planet = self.ability.set == "Planet"
        local is_celestial_pack = self.ability.set == "Booster"
            and self.config and self.config.center
            and self.config.center.kind == "Celestial"

        if is_planet or is_celestial_pack then
            if has_new_frontier then
                self.cost = self.cost * 2
            end

            if has_dangerous_voyage then
                self.cost = self.cost + 5
            end
        end
    end
end

local vanilla_editions = {
    "e_foil",
    "e_holo",
    "e_polychrome",
    "e_negative",
}

local function get_modded_editions()
    local editions = {}

    for _, edition in ipairs(G.P_CENTER_POOLS.Edition) do
        if edition.key ~= "e_foil"
            and edition.key ~= "e_holo"
            and edition.key ~= "e_polychrome"
            and edition.key ~= "e_negative"
            and edition.in_shop then
            editions[#editions + 1] = edition.key
        end
    end

    return editions
end

local function new_frontier_apply_edition(card, seed)
    if not card or card.edition or not G.GAME.used_vouchers then
        return
    end

    local dangerous_voyage = SMODS.find_card('v_abn_dangerous_voyage')[1]

    if dangerous_voyage then
        local modded_odds = dangerous_voyage.ability.extra.modded_odds
        local vanilla_odds = dangerous_voyage.ability.extra.vanilla_odds

        local roll = pseudorandom(seed)

        if roll < 1 / modded_odds then
            local modded_editions = get_modded_editions()

            if #modded_editions > 0 then
                local edition = SMODS.poll_edition({
                    key = seed .. '_modded',
                    guaranteed = true,
                    options = modded_editions,
                })

                if edition then
                    card:set_edition(edition, true, true)
                end
            end

        elseif roll < (1 / modded_odds) + (1 / vanilla_odds) then
            local edition = SMODS.poll_edition({
                key = seed .. '_vanilla',
                guaranteed = true,
                options = vanilla_editions,
            })

            if edition then
                card:set_edition(edition, true, true)
            end
        end

    else
        local new_frontier = SMODS.find_card('v_abn_new_frontier')[1]

        if new_frontier and SMODS.pseudorandom_probability(
            new_frontier,
            'new_frontier',
            1,
            new_frontier.ability.extra.odds,
            'new_frontier'
        ) then
            local edition = SMODS.poll_edition({
                key = seed .. '_vanilla',
                guaranteed = true,
                options = vanilla_editions,
            })

            if edition then
                card:set_edition(edition, true, true)
            end
        end
    end
end

local new_frontier_create_card_ref = create_card
function create_card(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
    local ret = new_frontier_create_card_ref(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)

    if ret and ret.ability and ret.ability.set == "Planet"
        and G.GAME.used_vouchers
        and G.GAME.used_vouchers.v_abn_new_frontier then

        new_frontier_apply_edition(ret, 'new_frontier_planet')
    end

    return ret
end

local new_frontier_create_shop_card_ui_ref = create_shop_card_ui
function create_shop_card_ui(card, type, area)
    if card and card.ability and card.ability.set == "Booster"
        and not card.edition
        and card.config and card.config.center
        and card.config.center.kind == "Celestial"
        and G.GAME.used_vouchers
        and G.GAME.used_vouchers.v_abn_new_frontier then

        new_frontier_apply_edition(card, 'new_frontier_pack')
    end

    return new_frontier_create_shop_card_ui_ref(card, type, area)
end


SMODS.Voucher {
    key = 'new_frontier',
    atlas = 'AbandoniaVouchers',
    pos = { x = 1, y = 4 },
    config = {
        extra = {
            odds = 6,
        }
    },

    loc_vars = function(self, info_queue, card)
        local numerator, denominator = SMODS.get_probability_vars(
            card, 1, card.ability.extra.odds, 'new_frontier'
        )

        return {
            vars = { numerator, denominator }
        }
    end,

    abn_artist_credits = {
        artist = "Littlesamu",
    },
}

SMODS.Voucher {
    key = 'dangerous_voyage',
    atlas = 'AbandoniaVouchers',
    pos = { x = 2, y = 4 },
    requires = { 'v_abn_new_frontier' },

    config = {
        extra = {
            cost = 5,
            vanilla_odds = 3,
            modded_odds = 6,
        }
    },

    loc_vars = function(self, info_queue, card)
        local vanilla_num, vanilla_den = SMODS.get_probability_vars(
            card, 1, card.ability.extra.vanilla_odds, 'dangerous_voyage_vanilla'
        )

        local modded_num, modded_den = SMODS.get_probability_vars(
            card, 1, card.ability.extra.modded_odds, 'dangerous_voyage_modded'
        )

        return {
            vars = {
                card.ability.extra.cost,
                vanilla_num,
                vanilla_den,
                modded_num,
                modded_den,
            }
        }
    end,

    abn_artist_credits = {
        artist = "Littlesamu",
    },
}

local perpetuity_set_cost_ref = Card.set_cost
function Card:set_cost()
    perpetuity_set_cost_ref(self)

    if self.ability and self.ability.set == "Voucher" and G.GAME and G.GAME.used_vouchers then
        if G.GAME.used_vouchers.v_abn_perpetuity then
            self.cost = math.max(1, math.floor(self.cost * (1 - G.P_CENTERS.v_abn_perpetuity.config.extra.discount / 100)))
        end
        if G.GAME.used_vouchers.v_abn_recursion then
            self.cost = math.max(1, math.floor(self.cost * (1 - G.P_CENTERS.v_abn_recursion.config.extra.discount / 100)))
        end
    end
end

function ABN.spawn_shop_vouchers(amount)
    if not G.shop_vouchers then return end
    G.shop_vouchers.config.card_limit = G.shop_vouchers.config.card_limit + amount

    for _ = 1, amount do
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                if not G.shop_vouchers then return true end
                local voucher_key = get_next_voucher_key()
                if G.GAME.current_round.voucher and G.GAME.current_round.voucher.spawn then
                    G.GAME.current_round.voucher.spawn[voucher_key] = true
                end

                local voucher_card = Card(G.shop_vouchers.T.x + G.shop_vouchers.T.w / 2, G.shop_vouchers.T.y,
                    G.CARD_W, G.CARD_H, G.P_CARDS.empty, G.P_CENTERS[voucher_key],
                    { bypass_discovery_center = true, bypass_discovery_ui = true })
                voucher_card.shop_voucher = true
                create_shop_card_ui(voucher_card, 'Voucher', G.shop_vouchers)
                voucher_card:start_materialize()
                G.shop_vouchers:emplace(voucher_card)
                return true
            end
        }))
    end
end

function ABN.reprice_shop_vouchers()
    if not G.shop_vouchers then return end
    for _, shop_card in ipairs(G.shop_vouchers.cards) do
        shop_card:set_cost()
    end
end

SMODS.Voucher {
    key = 'perpetuity',
    atlas = 'AbandoniaVouchers',
	abn_rarity = 2,
    pos = { x = 3, y = 4 },

    config = {
        extra = {
            discount = 25,
            vouchers = 1,
        }
    },

    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.discount,
                card.ability.extra.vouchers,
            }
        }
    end,

    redeem = function(self, card)
        G.E_MANAGER:add_event(Event({
            func = function()
                ABN.reprice_shop_vouchers()
                if G.shop_vouchers then
                    ABN.spawn_shop_vouchers(card.ability.extra.vouchers)
                end
                return true
            end
        }))
    end,

    calculate = function(self, card, context)
        if context.starting_shop then
            ABN.spawn_shop_vouchers(card.ability.extra.vouchers)
        end
    end,

    abn_artist_credits = {
        artist = "Littlesamu",
    },
}

SMODS.Voucher {
    key = 'recursion',
    atlas = 'AbandoniaVouchers',
	abn_rarity = 2,
    pos = { x = 4, y = 4 },

    requires = { 'v_abn_perpetuity' },

    config = {
        extra = {
            discount = 30,
            vouchers = 2,
        }
    },

    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.discount,
                card.ability.extra.vouchers,
            }
        }
    end,

    redeem = function(self, card)
        G.E_MANAGER:add_event(Event({
            func = function()
                ABN.reprice_shop_vouchers()
                return true
            end
        }))
    end,

    calculate = function(self, card, context)
        if context.reroll_shop and G.shop_vouchers and #G.shop_vouchers.cards == 0 then
            ABN.spawn_shop_vouchers(card.ability.extra.vouchers)
        end
    end,

    abn_artist_credits = {
        artist = "Littlesamu",
    },
}

SMODS.Voucher {
  key = "broken_abacus",
  atlas = "AbandoniaVouchers",
  pos = { x = 5, y = 4 },
  
  config = { extra = { extra_choices = 1, odds = 4, mayhem = 1 } },

  abn_artist_credits = {
    artist = "Littlesamu"
  },

  loc_vars = function(self, info_queue, card)
    local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "abn_broken_abacus")
    return {
      vars = {
        card.ability.extra.extra_choices,
        numerator,
        denominator,
        card.ability.extra.mayhem,
      }
    }
  end,

  redeem = function(self, card)
    G.GAME.abn_modded_pack_choices = (G.GAME.abn_modded_pack_choices or 0) + card.ability.extra.extra_choices
  end,

  calculate = function(self, card, context)
    if context.individual and context.cardarea == G.play
      and not ABN.is_vanilla_suit(context.other_card)
      and SMODS.pseudorandom_probability(card, "abn_broken_abacus", 1, card.ability.extra.odds, "abn_broken_abacus") then
      return {
        func = function()
          ABN.mayhem(card.ability.extra.mayhem, true)
        end
      }
    end
  end,
}


SMODS.Voucher {
  key = "calculation_error",
  atlas = "AbandoniaVouchers",
  abn_rarity = 3,
  pos = { x = 6, y = 4 },
  
  requires = { "v_abn_broken_abacus" },
  config = { extra = { odds = 6, mayhem = 1 } },

  abn_artist_credits = {
    artist = "Littlesamu"
  },

  loc_vars = function(self, info_queue, card)
    local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "abn_calculation_error")
    return { vars = { numerator, denominator, card.ability.extra.mayhem } }
  end,

  calculate = function(self, card, context)
    if context.individual and context.cardarea == G.play
      and SMODS.pseudorandom_probability(card, "abn_calculation_error", 1, card.ability.extra.odds, "abn_calculation_error") then
      return {
        func = function()
          ABN.mayhem(card.ability.extra.mayhem, true)
        end
      }
    end
  end,
}


local abn_vanilla_editions = {
  e_foil = true,
  e_holo = true,
  e_polychrome = true,
  e_negative = true,
}

local function abn_is_vanilla_blind_edition(blind_edition)
  return abn_vanilla_editions[blind_edition.counterpart] == true
end

local function abn_force_blind_editions(modded, force)
  for key, blind_edition in pairs(ABN.BlindEditions) do
    if abn_is_vanilla_blind_edition(blind_edition) ~= modded then
      ABN.force_blind_edition(key, false)
    else
      ABN.force_blind_edition(key, force)
    end
  end
end

local function abn_roll_pending_blind_editions()
  local blind_states = G.GAME.round_resets.blind_states or {}
  G.GAME.abn_blind_edition = G.GAME.abn_blind_edition or {}

  for _, blind_type in ipairs(G.GAME.round_resets.blind_order or {}) do
    local state = blind_states[blind_type]

    if (state == 'Select' or state == 'Upcoming') and not G.GAME.abn_blind_edition[blind_type] then
      ABN.add_edition_to_blind(blind_type)
    end
  end
end

local function abn_pick_edition(modded, seed)
  local options, total_weight = {}, 0

  for _, center in ipairs(G.P_CENTER_POOLS.Edition or {}) do
    if center.key ~= 'e_base' and (not modded) == (abn_vanilla_editions[center.key] == true) then
      local weight = center.weight or 1

      table.insert(options, {
        key = center.key,
        weight = weight
      })

      total_weight = total_weight + weight
    end
  end

  if #options == 0 then return nil end

  local roll = pseudorandom(seed) * total_weight

  for _, option in ipairs(options) do
    roll = roll - option.weight

    if roll <= 0 then
      return option.key
    end
  end

  return options[#options].key
end

local abn_old_cardarea_emplace = CardArea.emplace

function CardArea:emplace(card, location, stay_flipped)
  abn_old_cardarea_emplace(self, card, location, stay_flipped)

  if self ~= G.pack_cards or not card.ability or not card.ability.consumeable or card.edition then return end
  if not (G.GAME and G.GAME.used_vouchers) then return end

  local edition_key

  if G.GAME.used_vouchers.v_abn_industrial_generator then
    edition_key = abn_pick_edition(true, "abn_industrial_generator")

  elseif G.GAME.used_vouchers.v_abn_portable_generator then
    local odds = G.P_CENTERS.v_abn_portable_generator.config.extra.odds

    if SMODS.pseudorandom_probability(card, "abn_portable_generator", 1, odds, "abn_portable_generator") then
      edition_key = abn_pick_edition(false, "abn_portable_generator_edition")
    end
  end

  if edition_key then
    card:set_edition(edition_key, true, true)
  end
end

SMODS.Voucher {
  key = "portable_generator",
  atlas = "AbandoniaVouchers",
  abn_rarity = 3,
  pos = { x = 7, y = 4 },
  
  config = { extra = { odds = 3 } },

  abn_artist_credits = {
    artist = "Littlesamu"
  },

  loc_vars = function(self, info_queue, card)
    local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "abn_portable_generator")
    return {
      vars = { numerator, denominator }
    }
  end,

  redeem = function(self, card)
    abn_force_blind_editions(false, true)
    abn_roll_pending_blind_editions()
  end,
}

SMODS.Voucher {
  key = "industrial_generator",
  atlas = "AbandoniaVouchers",
  pos = { x = 0, y = 5 },
  
  requires = { "v_abn_portable_generator" },
  config = { extra = {} },

  abn_artist_credits = {
    artist = "Littlesamu"
  },

  redeem = function(self, card)
    abn_force_blind_editions(true, true)
    abn_roll_pending_blind_editions()
  end,
}

SMODS.Voucher {
    key = "ace_relic",
    atlas = "AbandoniaVouchers",
    abn_rarity = 2,
    pos = { x = 5, y = 5 },

    config = { extra = {} },

    in_pool = function(self, args)
        for _, card in ipairs(G.playing_cards or {}) do
            if SMODS.has_enhancement(card, "m_stone") then
                return true
            end
        end
        return false
    end,

    abn_artist_credits = {
        artist = "NiceCream"
    },
}

SMODS.Voucher {
  key = "antiquity_suits",
  atlas = "AbandoniaVouchers",
  pos = { x = 6, y = 5 },
  
  requires = { "v_abn_ace_relic" },
  config = { extra = { chips = 10, mult = 4 } },

  loc_vars = function(self, info_queue, card)
    return { vars = { card.ability.extra.chips, card.ability.extra.mult } }
  end,

  calculate = function(self, card, context)
    if context.individual and context.cardarea == G.play and context.other_card and ABN.is_rankless(context.other_card) then
      return {
        chips = card.ability.extra.chips,
        mult = card.ability.extra.mult,
      }
    end
  end,

  abn_artist_credits = {
    artist = "NiceCream"
  },
}

SMODS.Voucher {
  key = "ether_lightning",
  atlas = "AbandoniaVouchers",
  pos = { x = 0, y = 6 },
  
  config = { extra = { chance_bonus = 2 } },

  loc_vars = function(self, info_queue, card)
    return { vars = { card.ability.extra.chance_bonus } }
  end,

  calculate = function(self, card, context)
    if context.mod_probability and context.trigger_obj and context.trigger_obj.ability and context.trigger_obj.ability.set == "astro_cards" then
      return { numerator = context.numerator + card.ability.extra.chance_bonus }
    end
  end,

  abn_artist_credits = {
    artist = "Omicra"
  },
}

SMODS.Voucher {
  key = "ether_storm",
  atlas = "AbandoniaVouchers",
  pos = { x = 1, y = 6 },
  
  requires = { "v_abn_ether_lightning" },
  config = { extra = {} },

  redeem = function(self, card)
    G.GAME.abn_ether_storm_used = false
  end,

  calculate = function(self, card, context)
    if context.setting_blind then
      G.GAME.abn_ether_storm_used = false
    end

    if context.mod_probability and not G.GAME.abn_ether_storm_used and context.trigger_obj and context.trigger_obj.ability and context.trigger_obj.ability.set == "astro_cards" then
      return { numerator = context.denominator }
    end

    if context.using_consumeable and context.consumeable and context.consumeable.ability and context.consumeable.ability.set == "astro_cards" then
      G.GAME.abn_ether_storm_used = true
    end
  end,

  abn_artist_credits = {
    artist = "Omicra"
  },
}

SMODS.Voucher {
  key = 'sign_in_blood',
  atlas = "AbandoniaVouchers",
  abn_rarity = 2,
  pos = { x = 4, y = 5 },
  

  in_pool = function(self, args)
    for used_key, _ in pairs(G.GAME.consumeable_usage or {}) do
      local center = G.P_CENTERS[used_key]
      if center and center.set == 'Spectral' and not center.mod then
        return true
      end
    end
    return false
  end,

  abn_artist_credits = {
    artist = "b3nch",
  },
}

SMODS.Voucher({
    key = "outergod_sign",
    atlas = "AbandoniaVouchers",
    pos = { x = 7, y = 5 },
    
    requires = { "v_abn_sign_in_blood" },

    calculate = function(self, card, context)
        if context.using_consumeable and context.consumeable
            and context.consumeable.config and context.consumeable.config.center then

            local spectral_to_create = {
                c_sigil = "c_abn_paradox",
                c_trance = "c_abn_hypnosis",
                c_hex = "c_abn_exorcism",
                c_ectoplasm = "c_abn_soul_shift",
                c_familiar = "c_abn_conspire",
                c_ouija = "c_abn_fateseal",
                c_talisman = "c_abn_syncretism",
                c_grim = "c_abn_adapt",
                c_incantation = "c_abn_evoke",
                c_ankh = "c_abn_wither",
				c_black_hole = "c_abn_white_hole",
				c_wraith = "c_abn_cross",
            }

            local used_key = context.consumeable.config.center.key
            local create_key = spectral_to_create[used_key]

            if create_key then
                if pseudorandom("outergod_sign") < G.GAME.probabilities.normal / 7 then
                    if #G.consumeables.cards + G.GAME.consumeable_buffer
                        < G.consumeables.config.card_limit then

                        G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1

                        G.E_MANAGER:add_event(Event({
                            trigger = "after",
                            delay = 0.4,
                            func = function()
                                local new_card = create_card(
                                    "Spectral",
                                    G.consumeables,
                                    nil,
                                    nil,
                                    nil,
                                    nil,
                                    create_key,
                                    "outergod_sign"
                                )

                                new_card:add_to_deck()
                                G.consumeables:emplace(new_card)

                                G.GAME.consumeable_buffer = G.GAME.consumeable_buffer - 1
                                return true
                            end
                        }))
                    end
                else
                    card_eval_status_text(
                        context.consumeable,
                        "extra",
                        nil,
                        nil,
                        nil,
                        { message = localize('k_nope_ex'), colour = G.C.SECONDARY_SET.Tarot }
                    )
                end
            end
        end
    end,

    abn_artist_credits = {
        artist = "b3nch",
    },
})

SMODS.Voucher({
	key = "good_egg",
	atlas = "AbandoniaVouchers",
	pos = { x = 2, y = 7 }, 
	abn_rarity = 3,


	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = { set = "Other", key = "abn_counter_mult", vars = { ABN.Counters.mult.amount } }
		info_queue[#info_queue + 1] = { set = "Other", key = "abn_counter_chip", vars = { ABN.Counters.chip.amount } }
		return { vars = {} }
	end,
	
	calculate = function(self, card, context)
		if context.using_consumeable
			and context.consumeable.ability.set == "Tarot"
			and context.consumeable.ability.consumeable.suit_conv
		then
			for _, target in ipairs(G.hand.highlighted) do
				G.E_MANAGER:add_event(Event({
					func = function()
						if ABN.is_even(target) then
							target:abn_add_counter("mult", 1)
						elseif ABN.is_odd(target) then
							target:abn_add_counter("chip", 1)
						end
						return true
					end,
				}))
			end
		end
	end,
	
	abn_artist_credits = {
		artist = "Mintteavee",
	},
})

SMODS.Voucher({ 
	key = "retro_fever",
	atlas = "AbandoniaVouchers",
	pos = { x = 4, y = 7 },
	abn_rarity = 3,
	
	requires = { "v_abn_good_egg" },
	
	config = {
		extra = {
			amount = 2,
			counters = {
				"mult", "chip", "xmult", "xchips", "ascension",
				"modulate", "amp", "money", "retrigger",
			},
		},
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.amount } }
	end,
	calculate = function(self, card, context)
		local target
		if context.modify_booster_card then
			target = context.card
		end
		if not target or not target.ability or target.ability.abn_counter then return end

		local vanilla = false
		if target.ability.set == "Joker" then
			vanilla = not target.config.center.original_mod
		elseif target.ability.set == "Default" or target.ability.set == "Enhanced" then
			local suits = { Spades = true, Hearts = true, Clubs = true, Diamonds = true }
			local ranks = { ["2"] = true, ["3"] = true, ["4"] = true, ["5"] = true, ["6"] = true,
				["7"] = true, ["8"] = true, ["9"] = true, ["10"] = true,
				Jack = true, Queen = true, King = true, Ace = true }
			vanilla = not target.config.center.original_mod
				and suits[target.base.suit] and ranks[target.base.value]
		end

		if vanilla then
			local key = pseudorandom_element(card.ability.extra.counters, pseudoseed("abn_retro_fever"))
			target:abn_add_counter(key, card.ability.extra.amount)
		end
	end,
	abn_artist_credits = {
		artist = "Mintteavee",
	},
})

SMODS.Voucher({
	key = "nature_duality",
	atlas = "AbandoniaVouchers",
	pos = { x = 3, y = 7 },
	abn_rarity = 2,

	config = {
		extra = {
			even_mult = 4,
			even_chips = 10,
			odd_mult = 3,
			odd_chips = 12,
		},
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.even_mult, card.ability.extra.even_chips,
			card.ability.extra.odd_mult, card.ability.extra.odd_chips } }
	end,
	calculate = function(self, card, context)
		if context.individual and context.cardarea == G.play then
			local vanilla_enhancements = { m_bonus = true, m_mult = true, m_wild = true, m_glass = true,
				m_steel = true, m_stone = true, m_gold = true, m_lucky = true }
			if not vanilla_enhancements[context.other_card.config.center.key]
				or SMODS.has_no_rank(context.other_card) then
				return
			end

			if ABN.is_even(context.other_card) then
				return { mult = card.ability.extra.even_mult, chips = card.ability.extra.even_chips }
			elseif ABN.is_odd(context.other_card) then
				return { mult = card.ability.extra.odd_mult, chips = card.ability.extra.odd_chips }
			end
		end
	end,
	abn_artist_credits = {
		artist = "Mintteavee",
	},
})


local function convulsion_active()
    return G.GAME and G.GAME.used_vouchers and G.GAME.used_vouchers.v_abn_nature_convulsion
end

function ABN.convulse_edition(card)
    if not card.edition or card.edition.abn_doubled then return end
    local key = card.edition.key
    if key == "e_foil" then
        card.edition.chips = card.edition.chips * 2
    elseif key == "e_holo" then
        card.edition.mult = card.edition.mult * 2
    elseif key == "e_polychrome" then
        card.edition.x_mult = card.edition.x_mult * 2
    elseif key == "e_negative" then
        card.ability.card_limit = card.ability.card_limit + card.edition.card_limit
        card.edition.card_limit = card.edition.card_limit * 2
        if card.area and card.area.handle_card_limit then card.area:handle_card_limit() end
    else
        return
    end
    card.edition.abn_doubled = true
end

local set_edition_ref = Card.set_edition
function Card:set_edition(...)
    local ret = set_edition_ref(self, ...)
    if convulsion_active() then ABN.convulse_edition(self) end
    return ret
end

local function doubling(card, enhancement)
    return not ABN.convulsion_tooltip and convulsion_active() and card.config.center.key == enhancement
end

local get_chip_bonus_ref = Card.get_chip_bonus
function Card:get_chip_bonus(...)
    local ret = get_chip_bonus_ref(self, ...)
    if not self.debuff and (doubling(self, "m_bonus") or doubling(self, "m_stone")) then
        ret = ret + self.ability.bonus
    end
    return ret
end

local get_chip_mult_ref = Card.get_chip_mult
function Card:get_chip_mult(...)
    local ret = get_chip_mult_ref(self, ...)
    if (doubling(self, "m_mult") or doubling(self, "m_lucky")) and ret > (self.ability.perma_mult or 0) then
        ret = ret + self.ability.mult
    end
    return ret
end

local get_p_dollars_ref = Card.get_p_dollars
function Card:get_p_dollars(...)
    local ret = get_p_dollars_ref(self, ...)
    if doubling(self, "m_lucky") and ret >= self.ability.p_dollars then
        ret = ret + self.ability.p_dollars
    end
    return ret
end

local get_chip_x_mult_ref = Card.get_chip_x_mult
function Card:get_chip_x_mult(...)
    local ret = get_chip_x_mult_ref(self, ...)
    if not self.debuff and doubling(self, "m_glass") then ret = ret + self.ability.x_mult end
    return ret
end

local get_chip_h_x_mult_ref = Card.get_chip_h_x_mult
function Card:get_chip_h_x_mult(...)
    local ret = get_chip_h_x_mult_ref(self, ...)
    if not self.debuff and doubling(self, "m_steel") then ret = ret + self.ability.h_x_mult end
    return ret
end

local get_h_dollars_ref = Card.get_h_dollars
function Card:get_h_dollars(...)
    local ret = get_h_dollars_ref(self, ...)
    if not self.debuff and doubling(self, "m_gold") then ret = ret + self.ability.h_dollars end
    return ret
end

local ability_table_ref = Card.generate_UIBox_ability_table
function Card:generate_UIBox_ability_table(...)
    if ABN.convulsion_tooltip or not convulsion_active() then
        return ability_table_ref(self, ...)
    end

    local restore = {}
    local function double(t, field)
        if t and t[field] then
            restore[#restore + 1] = { t, field, t[field] }
            t[field] = t[field] * 2
        end
    end

    for key, field in pairs({ m_bonus = "bonus", m_stone = "bonus", m_mult = "mult", m_glass = "Xmult",
        m_steel = "h_x_mult", m_gold = "h_dollars", m_lucky = "mult" }) do
        double(G.P_CENTERS[key].config, field)
    end
    double(G.P_CENTERS.m_lucky.config, "p_dollars")
    double(G.P_CENTERS.e_foil.config, "chips")
    double(G.P_CENTERS.e_holo.config, "mult")
    double(G.P_CENTERS.e_polychrome.config, "x_mult")
    double(G.P_CENTERS.e_negative.config, "card_limit")

    local fields = ({ m_bonus = { "bonus" }, m_stone = { "bonus" }, m_mult = { "mult" }, m_glass = { "x_mult" },
        m_steel = { "h_x_mult" }, m_gold = { "h_dollars" }, m_lucky = { "mult", "p_dollars" } })[self.config.center.key]
    for _, field in ipairs(fields or {}) do double(self.ability, field) end

    local glass = G.P_CENTERS.m_glass.config
    ABN.convulsion_glass = glass.Xmult or glass.x_mult

    ABN.convulsion_tooltip = true
    local results = { pcall(ability_table_ref, self, ...) }
    ABN.convulsion_tooltip = nil
    for i = #restore, 1, -1 do restore[i][1][restore[i][2]] = restore[i][3] end

    if not results[1] then error(results[2], 0) end
    return unpack(results, 2, 4)
end

local localize_ref = localize
function localize(args, ...)
    if ABN.convulsion_tooltip and type(args) == "table" and args.key == "m_glass" and args.vars then
        local vars = {}
        for k, v in pairs(args.vars) do vars[k] = v end
        vars[1] = ABN.convulsion_glass
        args.vars = vars
    end
    return localize_ref(args, ...)
end

SMODS.Voucher({
    key = "nature_convulsion",
    atlas = "AbandoniaVouchers",
    pos = { x = 5, y = 7 },
	abn_rarity = 2,
	
	requires = { "v_abn_nature_duality" },
	
    redeem = function(self, card)
        G.E_MANAGER:add_event(Event({ func = function()
            for _, area in ipairs({ G.jokers, G.consumeables, G.shop_jokers, G.pack_cards }) do
                for _, owned in ipairs(area and area.cards or {}) do ABN.convulse_edition(owned) end
            end
            for _, owned in ipairs(G.playing_cards or {}) do ABN.convulse_edition(owned) end
            return true
        end }))
    end,
	
	abn_artist_credits = {
		artist = "Mintteavee",
	},
})

SMODS.Voucher {
    key = "chronovore",
    atlas = "AbandoniaVouchers",
    pos = { x = 6, y = 6 },
    abn_rarity = 2,

    redeem = function(self, card)
        ABN.enable_overscoring("chronovore", 4, 1)
    end,
	
    abn_artist_credits = {
        artist = "Omicra",
    },
}

SMODS.Voucher {
    key = "temporal_antiquity",
    atlas = "AbandoniaVouchers",
    pos = { x = 7, y = 6 },
    abn_rarity = 2,

    redeem = function(self, card)
        ABN.enable_overscoring("temporal_antiquity", 2, 2)
    end,
	
    abn_artist_credits = {
        artist = "Omicra",
    },
}

SMODS.Voucher({ -- Overstock Maximum
	key = "overstock_maximum",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 0,
		y = 0,
	},
	config = {
		extra = {
			inc = 1,
		},
	},
	
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.inc } }
	end,
	requires = { "v_overstock_plus" },
	redeem = function(self, card)
		local cae = card.ability.extra
		change_shop_size(cae.inc)
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({ -- Tarot Master
	key = "tarot_master",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 1,
		y = 0,
	},
	config = {
		extra = {},
	},
	
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
	end,
	requires = { "v_tarot_tycoon" },
	redeem = function(self, card)
		local cae = card.ability.extra
		G.GAME.modifiers.abn_tarot_odd = true
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "planet_master",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 2,
		y = 0,
	},
	config = {
		extra = {},
	},
	
	requires = { "v_planet_tycoon" },
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		G.GAME.modifiers.abn_planet_odd = true
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "money_master",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 3,
		y = 0,
	},
	config = {
		extra = {
			discount = 70,
		},
	},
	
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.discount } }
	end,
	requires = { "v_liquidation" },
	redeem = function(self, card)
		local cae = card.ability.extra
		G.GAME.discount_percent = cae.discount
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "glow_master",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 4,
		y = 0,
	},
	config = {
		extra = {
		},
	},
	requires = { "v_glow_up" },
	
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		G.GAME.modifiers.abn_all_edition = true
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "food_master",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 5,
		y = 0,
	},
	config = {
		extra = {
			lim = 1
		},
	},
	
	requires = { "v_nacho_tong" },
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.lim } }
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		SMODS.change_play_limit(cae.lim)
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})
SMODS.Voucher({
	key = "recycle_master",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 6,
		y = 0,
	},
	config = {
		extra = {
			lim = 1
		},
	},
	
	requires = { "v_recyclomancy" },
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.lim } }
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		SMODS.change_discard_limit(cae.lim)
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "negative_master",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 7,
		y = 0,
	},
	config = {
		extra = {
			lim = 2
		},
	},
	requires = { "v_antimatter" },
	
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.lim } }
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		G.jokers.config.card_limit = G.jokers.config.card_limit + cae.lim
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})
SMODS.Voucher({
	key = "reroll_master",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 0,
		y = 1,
	},
	config = {
		extra = {
		},
	},
	
	requires = { "v_reroll_glunt" },
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.lim } }
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		G.GAME.modifiers.abn_no_reroll_increase = true
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "gold_tree",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 1,
		y = 1,
	},
	config = {
		extra = {
			interest = 30
		},
	},
	
	requires = { "v_money_tree" },
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.interest } }
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		G.E_MANAGER:add_event(Event({
			func = function()
				G.GAME.interest_cap = cae.interest
				return true
			end
		}))
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "cataclysm_globe",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 2,
		y = 1,
	},
	config = {
		extra = {
			interest = 30
		},
	},
	
	requires = { "v_omen_globe" },
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.lim } }
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		G.GAME.modifiers.abn_guarantee_spectral_in_tarot = true
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "satellite",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 3,
		y = 1,
	},
	config = {
		extra = {
			interest = 30
		},
	},
	
	requires = { "v_observatory" },
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.lim } }
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
	end,
	calculate = function(self, card, context)
		if context.end_of_round and context.main_eval then
			for k, v in pairs(G.consumeables.cards) do
				if v.ability.set == "Planet" and not (v.edition and v.edition.negative) then
					v:set_edition("e_negative")
				end
			end
		end
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "illusion_master",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 4,
		y = 1,
	},
	config = {
		extra = {
		},
	},
	requires = { "v_illusion" },
	
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		G.GAME.abn_guarantee_double_modif = true
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "forget_fossil",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 5,
		y = 1,
	},
	config = {
		extra = {
			ante = 2
		},
	},
	requires = { "v_petroglyph" },
	
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.ante } }
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		ease_ante(-cae.ante)
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "fan_edit",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 6,
		y = 1,
	},
	config = {
		extra = {
			cost = 5
		},
	},
	requires = { "v_retcon" },
	
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.cost } }
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		G.GAME.abn_boss_reroll_cost = cae.cost
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "industrial_brush",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 7,
		y = 1,
	},
	config = {
		extra = {
			inc = 2
		},
	},
	
	requires = { "v_paltte" },
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.inc } }
	end,
	redeem = function(self, card)
		local cae = card.ability.extra
		G.hand:change_size(cae.inc)
	end,
    
    abn_artist_credits = {
        artist = "tarkandragonbird",
    },
})

SMODS.Voucher({
	key = "athame",
	atlas = "AbandoniaVouchers",
	pos = {
		x = 4,
		y = 2,
	},
	
})

SMODS.Voucher({
	key = "ink_and_quill",
	atlas = "AbandoniaVouchers",
	pos = {
		x = 5,
		y = 2,
	},
	
    
    abn_artist_credits = {
        artist = "0kronix",
    },
})

SMODS.Voucher({
	key = "fountain_pen",
	atlas = "AbandoniaVouchers",
	pos = {
		x = 6,
		y = 2,
	},
	
	requires = { "v_abn_ink_and_quill" },
    
    abn_artist_credits = {
        artist = "0kronix",
    },
})

SMODS.Voucher({
	key = "magnet",
	atlas = "AbandoniaVouchers",
	abn_rarity = 2,
	pos = {
		x = 1,
		y = 3,
	},
	
})

SMODS.Voucher({
	key = "electromagnet",
	atlas = "AbandoniaVouchers",
	pos = {
		x = 2,
		y = 3,
	},
	
	requires = { "v_abn_magnet" },
})

SMODS.Voucher({
    key = "pattern",
    atlas = "AbandoniaVouchers",
    pos = {
        x = 3,
        y = 3,
    },
    

    calculate = function(self, card, context)
        if context.setting_blind then
            local most_used_key = nil
            local highest_uses = -1

            local profile_stats = nil
            if G.PROFILES and G.SETTINGS and G.SETTINGS.profile and G.PROFILES[G.SETTINGS.profile] then
                profile_stats = G.PROFILES[G.SETTINGS.profile].consumeable_usage
            elseif G.PROFILE then
                profile_stats = G.PROFILE.consumeable_usage
            end

            for _, center in pairs(G.P_CENTERS) do
                if center.set == "Tarot" or center.set == "Planet" then
                    local curr_uses = 0
                    if profile_stats and profile_stats[center.key] then
                        curr_uses = profile_stats[center.key].count or profile_stats[center.key] or 0
                    end

                    if curr_uses > highest_uses then
                        highest_uses = curr_uses
                        most_used_key = center.key
                    end
                end
            end

            if not most_used_key or highest_uses <= 0 then
                most_used_key = "c_fool"
            end

            local card_type = "Tarot"
            if G.P_CENTERS[most_used_key] and G.P_CENTERS[most_used_key].set then
                card_type = G.P_CENTERS[most_used_key].set
            end

            if #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
                G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.4,
                    func = function()
                        local new_card = create_card(card_type, G.consumeables, nil, nil, nil, nil, most_used_key, 'pattern_voucher')
                        new_card:add_to_deck()
                        G.consumeables:emplace(new_card)
                        G.GAME.consumeable_buffer = G.GAME.consumeable_buffer - 1
                        return true
                    end
                }))
            end
        end
    end,
})

SMODS.Voucher({
    key = "tesselation",
    atlas = "AbandoniaVouchers",
    pos = {
        x = 4,
        y = 3,
    },
    
    requires = {"v_abn_pattern"},

    calculate = function(self, card, context)
        if context.setting_blind then
            local first_key, second_key = nil, nil
            local first_uses, second_uses = -1, -1

            local profile_stats = nil
            if G.PROFILES and G.SETTINGS and G.SETTINGS.profile and G.PROFILES[G.SETTINGS.profile] then
                profile_stats = G.PROFILES[G.SETTINGS.profile].consumeable_usage
            elseif G.PROFILE then
                profile_stats = G.PROFILE.consumeable_usage
            end

            for _, center in pairs(G.P_CENTERS) do
                if center.consumeable then
                    local curr_uses = 0
                    if profile_stats and profile_stats[center.key] then
                        curr_uses = profile_stats[center.key].count or profile_stats[center.key] or 0
                    end

                    if curr_uses > first_uses then
                        second_uses = first_uses
                        second_key = first_key
                        first_uses = curr_uses
                        first_key = center.key
                    elseif curr_uses > second_uses then
                        second_uses = curr_uses
                        second_key = center.key
                    end
                end
            end

            if not first_key or first_uses <= 0 then
                first_key = "c_fool"
            end
            if not second_key or second_uses <= 0 then
                second_key = first_key
            end

            local keys_to_spawn = {first_key, second_key}

            for _, key in ipairs(keys_to_spawn) do
                local card_type = "Tarot"
                if G.P_CENTERS[key] and G.P_CENTERS[key].set then
                    card_type = G.P_CENTERS[key].set
                end

                if #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
                    G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
                    G.E_MANAGER:add_event(Event({
                        trigger = 'after',
                        delay = 0.4,
                        func = function()
                            local new_card = create_card(card_type, G.consumeables, nil, nil, nil, nil, key, 'tesselation_voucher')
                            new_card:add_to_deck()
                            G.consumeables:emplace(new_card)
                            G.GAME.consumeable_buffer = G.GAME.consumeable_buffer - 1
                            return true
                        end
                    }))
                end
            end
        end
    end,
})

SMODS.Voucher({
    key = "silver_spoon",
    atlas = "AbandoniaVouchers",
	abn_rarity = 2,
    pos = {
        x = 5,
        y = 3,
    },
    
    
    redeem = function(self, card)
        G.GAME.silver_spoon_used = false
    end,

    calculate = function(self, card, context)
        local is_valid_purchase = (context.buying_card and context.card ~= card) or context.open_booster
        
        if is_valid_purchase and not G.GAME.silver_spoon_used then
            local target_item = context.card or context.to_open
            
            if target_item and target_item.config and target_item.config.center and target_item.config.center.key == "v_abn_silver_spoon" then
                return
            end

            local cost = target_item and target_item.cost or 0
            
            if cost > 0 then
                G.GAME.silver_spoon_used = true
                
                local refund = math.floor(cost * 0.5)
                if refund > 0 then
                    ease_dollars(refund)
                    card:juice_up(0.3, 0.3)
                end
            end
        end
        
        if context.starting_shop then
            G.GAME.silver_spoon_used = false
        end
    end,
})

SMODS.Voucher({
    key = "heirloom",
    atlas = "AbandoniaVouchers",
    pos = {
        x = 6,
        y = 3,
    },
    
    requires = { "v_abn_silver_spoon" },
    
    redeem = function(self, card)
        G.GAME.heirloom_ready = true
    end,

    calculate = function(self, card, context)
        local is_valid_purchase = (context.buying_card and context.card ~= card) or context.open_booster
        
        if is_valid_purchase and G.GAME.heirloom_ready then
            local target_item = context.card or context.to_open
            
            if target_item and target_item.config and target_item.config.center and target_item.config.center.key == "v_abn_heirloom" then
                return
            end

            ease_dollars(2)
        end
        
        if context.starting_shop then
            G.GAME.heirloom_ready = true
        end
		
		if context.ending_shop then
			G.GAME.heirloom_ready = false
		end
    end,
})

SMODS.Voucher({
    key = "empower",
    atlas = "AbandoniaVouchers",
    pos = {
        x = 1,
        y = 5,
    },
    
    in_pool = function(self, args)
		for _, area in ipairs(SMODS.get_card_areas("jokers")) do
			for __, joker in ipairs(area.cards) do
				if ABN.get_joker_enh(joker) then return true end
			end
		end
	end,

    abn_artist_credits = {
        artist = "Littlesamu",
    },
})

SMODS.Voucher({
    key = "power_rank",
    atlas = "AbandoniaVouchers",
    pos = {
        x = 0,
        y = 3,
    },
    
    requires = { "v_abn_empower" },

    abn_artist_credits = {
        artist = "0kronix",
    },
})

local function abn_enh_pool(is_vanilla)
	local pool = {}
	for _, key in ipairs(ABN.EnhStickerPool) do
		local sticker = ABN.EnhStickers[key]
		if sticker and (sticker.abn_vanilla and true or false) == is_vanilla then
			table.insert(pool, key)
		end
	end
	return pool
end
local old_set_cost = Card.set_cost
function Card:set_cost()
	old_set_cost(self)
	if self.ability and self.ability.abn_enh_cost then
		self.cost = self.cost + self.ability.abn_enh_cost
	end
end

local old_card_for_shop = create_card_for_shop
function create_card_for_shop(area)
	local card = old_card_for_shop(area)
	if card and card.ability and card.ability.set == "Joker" then
		local enh_sticker = nil
		local cost_increase = 0

		if G.GAME.used_vouchers["v_abn_power_rank"] then
			if SMODS.pseudorandom_probability(card, "v_abn_power_rank_nonvanilla", 1, 6) then
				enh_sticker = SMODS.poll_object({pool = abn_enh_pool(false), seed = "abn_power_rank_nonvanilla"})
			elseif SMODS.pseudorandom_probability(card, "v_abn_power_rank_vanilla", 1, 3) then
				enh_sticker = SMODS.poll_object({pool = abn_enh_pool(true), seed = "abn_power_rank_vanilla"})
			end
			cost_increase = 4
		elseif G.GAME.used_vouchers["v_abn_empower"] then
			if SMODS.pseudorandom_probability(card, "v_abn_empower", 1, 5) then
				enh_sticker = SMODS.poll_object({pool = abn_enh_pool(true), seed = "abn_empower_vanilla"})
			end
			cost_increase = 2
		end

		if enh_sticker then
			card:add_sticker(enh_sticker, true)
			card.ability.abn_enh_cost = cost_increase
			card:set_cost()
		end
	end

	return card
end

SMODS.Voucher({
    key = "bios_utility",
    atlas = "NewestiaVouchers",
    pos = {x = 3, y = 0},
    
    requires = { "v_hieroglyph" },
	config = {extra = {selection = 2, hand_size = 1, win_ante = 4}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_newestia_only", set = "Other"}
		return {vars = {voucher.ability.extra.selection, voucher.ability.extra.hand_size, voucher.ability.extra.win_ante}}
	end,
    in_pool = function(self, args)
		return G.GAME.abn_newestia and G.GAME.round_resets.ante % 2 == 0
	end,
    redeem = function(self, voucher)
        SMODS.change_play_limit(voucher.ability.extra.selection)
		SMODS.change_discard_limit(voucher.ability.extra.selection)
		G.hand:change_size(voucher.ability.extra.hand_size)
		G.GAME.win_ante = G.GAME.win_ante + voucher.ability.extra.win_ante
    end,
    abn_artist_credits = {
        artist = "Vega",
    },
})

SMODS.Voucher({
    key = "thorn_field",
    atlas = "NewestiaVouchers",
    pos = {x = 7, y = 0},
    
    requires = { "v_grabber" },
	config = {extra = {asc = 0.25, hand_min = 5, blind_size = 1.5, win_ante = 1}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_newestia_only", set = "Other"}
		return {vars = {voucher.ability.extra.asc, voucher.ability.extra.hand_min, voucher.ability.extra.blind_size, voucher.ability.extra.win_ante}}
	end,
    in_pool = function(self, args)
		return G.GAME.abn_newestia and G.GAME.abn_newestia_asc_hand_played --See ABN.calculate in main.lua
	end,
    redeem = function(self, voucher)
		G.GAME.starting_params.ante_scaling = G.GAME.starting_params.ante_scaling * voucher.ability.extra.blind_size
		G.GAME.win_ante = G.GAME.win_ante + voucher.ability.extra.win_ante
    end,
	calculate = function(self, voucher, context)
		if context.initial_scoring_step and #context.scoring_hand > voucher.ability.extra.hand_min then
			return {asc = voucher.ability.extra.asc * (#context.scoring_hand - voucher.ability.extra.hand_min)}
		end
	end,
    abn_artist_credits = {
        artist = "0kronix",
    },
})

SMODS.Voucher({
    key = "out_of_stock",
    atlas = "NewestiaVouchers",
    pos = {x = 6, y = 0},
    
    requires = { "v_overstock" },
	config = {extra = {add = 1}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_newestia_only", set = "Other"}
		return {vars = {voucher.ability.extra.add}}
	end,
    in_pool = function(self, args)
		return G.GAME.abn_newestia and G.GAME.abn_voucher_purchased_during_newestia --See ABN.calculate in main.lua
	end,
	calculate = function(self, voucher, context)
		if context.starting_shop then
			local voucher = SMODS.poll_object({
				type = "Voucher",
				seed = "v_abn_out_of_stock",
				filter = function(pool)
					local filtered = {}
					for _, obj in pairs(pool) do
						if G.P_CENTERS[obj.key] and G.P_CENTERS[obj.key].original_mod then
                        	table.insert(filtered, obj)
                    	end
					end
					if #filtered == 0 then filtered[1] = "v_blank" end --Prevents crash from returning an empty pool
					return filtered
				end
			})
			if voucher and voucher ~= "v_blank" then
				SMODS.add_voucher_to_shop(voucher, true)
			end
		end
	end,
    abn_artist_credits = {
        artist = "0kronix",
    },
})

SMODS.Voucher({
    key = "counterfeit_chip",
    atlas = "NewestiaVouchers",
    pos = {x = 0, y = 0},
    
    requires = { "v_magic_trick" },
	config = {extra = {blind_size = 1.3}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_newestia_only", set = "Other"}
		return {vars = {voucher.ability.extra.blind_size}}
	end,
    in_pool = function(self, args)
		return G.GAME.abn_newestia and G.GAME.abn_newestia_modded_suit_played --See ABN.calculate in main.lua
	end,
    redeem = function(self, voucher)
		G.GAME.starting_params.ante_scaling = G.GAME.starting_params.ante_scaling * voucher.ability.extra.blind_size
    end,
	calculate = function(self, voucher, context)
		if context.modify_booster_card or context.modify_shop_card then
			if ABN.is_modded_suit(context.card) or ABN.is_modded_rank(context.card) then
				abn_add_stamp(context.card)
			end
		end
	end,
    abn_artist_credits = {
        artist = "Vega",
    },
})

SMODS.Voucher({
    key = "earth_mover",
    atlas = "NewestiaVouchers",
    pos = {x = 5, y = 0},
    
    requires = { "v_telescope" },
	config = {extra = {xmult = 2, xchips = 2, win_ante = 1}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_newestia_only", set = "Other"}
		return {vars = {voucher.ability.extra.xmult, voucher.ability.extra.xchips, voucher.ability.extra.win_ante}}
	end,
    in_pool = function(self, args)
		return G.GAME.abn_newestia and G.GAME.abn_newestia_modded_planet_used --See ABN.calculate in main.lua
	end,
    redeem = function(self, voucher)
		G.GAME.win_ante = G.GAME.win_ante + voucher.ability.extra.win_ante
    end,
	calculate = function(self, voucher, context)
		if context.setting_blind then
			G.GAME.v_abn_earth_mover_first_modded_hand = false
			G.GAME.v_abn_earth_mover_first_vanilla_hand = false
		elseif context.final_scoring_step then
			local modded = ABN.is_modded_hand(context.scoring_name)
			if modded and not G.GAME.v_abn_earth_mover_first_modded_hand then
				G.GAME.v_abn_earth_mover_first_modded_hand = true
				return {x_mult = voucher.ability.extra.xmult}
			elseif not modded and not G.GAME.v_abn_earth_mover_first_vanilla_hand then
				G.GAME.v_abn_earth_mover_first_vanilla_hand = true
				return {x_chips = voucher.ability.extra.xchips}
			end
		end
	end,
    abn_artist_credits = {
        artist = "0kronix",
    },
})

SMODS.Voucher({
    key = "carbon_dating",
    atlas = "NewestiaVouchers",
    pos = {x = 2, y = 0},
    
    requires = { "v_crystal_ball" },
	config = {extra = {draw_bonus = 1}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_newestia_only", set = "Other"}
		return {vars = {voucher.ability.extra.draw_bonus}}
	end,
    in_pool = function(self, args)
		return G.GAME.abn_newestia and G.GAME.abn_newestia_small_blind_beaten_with_no_hands_discards_left --See ABN.calculate in main.lua
	end,
    redeem = function(self, voucher)
		if G.GAME.round_resets.blind_states.Small == "Upcoming" then
			G.GAME.abn_newestia_current_blinds.Small = ABN.new_newestia_boss("boss")
			G.GAME.abn_newestia_original_blinds.Small = ABN.new_vanilla_boss()
			G.GAME.round_resets.blind_choices.Small = (G.GAME.abn_newestia and G.GAME.abn_newestia_current_blinds or G.GAME.abn_newestia_original_blinds).Small
		end
    end,
	calculate = function(self, voucher, context)
		if context.drawing_cards then
			return {cards_to_draw = context.amount + voucher.ability.extra.draw_bonus}
		end
	end,
    abn_artist_credits = {
        artist = "Vega",
    },
})

SMODS.Voucher({
    key = "carnival_coupon",
    atlas = "NewestiaVouchers",
    pos = {x = 4, y = 0},
    
    requires = { "v_blank" },
	config = {extra = {joker_slots = 2, win_ante = 1}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_newestia_only", set = "Other"}
		return {vars = {voucher.ability.extra.joker_slots, voucher.ability.extra.win_ante}}
	end,
    in_pool = function(self, args)
		return G.GAME.abn_newestia and G.GAME.abn_newestia_big_blind_beaten_with_over_five_jokers --See ABN.calculate in main.lua
	end,
    redeem = function(self, voucher)
		G.jokers.config.card_limit = G.jokers.config.card_limit + voucher.ability.extra.joker_slots
		G.GAME.win_ante = G.GAME.win_ante + voucher.ability.extra.win_ante
		if G.GAME.round_resets.blind_states.Big == "Upcoming" then
			G.GAME.abn_newestia_current_blinds.Big = ABN.new_newestia_boss("showdown")
			G.GAME.abn_newestia_original_blinds.Big = ABN.new_vanilla_boss(true)
			G.GAME.round_resets.blind_choices.Big = (G.GAME.abn_newestia and G.GAME.abn_newestia_current_blinds or G.GAME.abn_newestia_original_blinds).Big
		end
    end,
    abn_artist_credits = {
        artist = "Okronix",
    },
})

SMODS.Voucher({
    key = "masterworks",
    atlas = "AbandoniaVouchers",
	abn_rarity = 2,
    pos = {
        x = 0,
        y = 4,
    },
    
    config = {
        extra = {
            set = "None",
        }
    },

    calculate = function(self, card, context)
        if G.GAME.blind and G.GAME.blind.boss and context.using_consumeable and context.consumeable and context.consumeable.ability and context.consumeable.ability.set then
            card.ability.extra.set = context.consumeable.ability.set
        end

        if context.starting_shop and card.ability.extra.set ~= "None" then
            local set_to_booster = {
                ["Tarot"]        = "p_abn_arcana_kiddy",
                ["Spectral"]     = "p_abn_spectral_kiddy",
                ["Planet"]       = "p_abn_celestial_kiddy",
                ["astro_cards"]  = "p_abn_astro_kiddy",
                ["sigils"]       = "p_abn_sigil_kiddy",
                ["weather_report"] = "p_abn_weather_kiddy",
                ["lexica"]       = "p_abn_lexica_kiddy",
                ["continent"]    = "p_abn_continent_kiddy",
                ["solid_state"]  = "p_abn_solid_state_kiddy",
                ["program_pack"] = "p_abn_program_kiddy",
                ["calligraphy"]  = "p_abn_calligraphy_kiddy",
                ["glyphs"]       = "p_abn_glyph_kiddy",
                ["calamity_cards"] = "p_abn_calamity_kiddy",
                ["illusion"]     = "p_abn_illusion_kiddy",
                ["crimson"]      = "p_abn_crimson_kiddy",
            }

            local pack_key = set_to_booster[card.ability.extra.set]

            if pack_key and G.P_CENTERS[pack_key] and G.shop_booster then
                local booster_card = Card(
                    G.shop_booster.T.x + G.shop_booster.T.w / 2,
                    G.shop_booster.T.y,
                    G.CARD_W * 1.27,
                    G.CARD_H * 1.27,
                    G.P_CARDS.empty,
                    G.P_CENTERS[pack_key],
                    { bypass_discovery_center = true, bypass_discovery_ui = true }
                )
                create_shop_card_ui(booster_card, 'Booster', G.shop_booster)
                booster_card.ability.booster_pos = #G.shop_booster.cards + 1
                booster_card:start_materialize()
                G.shop_booster:emplace(booster_card)
            end

            card.ability.extra.set = "None"
        end
    end,

    abn_artist_credits = {
        artist = "Superthing",
    },
})

SMODS.Voucher({
    key = "smelting",
    atlas = "AbandoniaVouchers",
    pos = {
        x = 7,
        y = 3,
    },
    
    requires = { "v_abn_masterworks" },
    config = {
        extra = {
            dollars = 2,
        }
    },
	
	loc_vars = function(self, info_queue, card)
		local cae = card.ability.extra
		return { vars = { cae.dollars } }
	end,

    update = function(self, card)
        if card.area == G.vouchers and G.consumeables then
            for _, _card in ipairs(G.consumeables.cards) do
                if not _card.ability.masterworked then
                    _card.ability.masterworked = true
                    _card.ability.extra_value = (_card.ability.extra_value or 0) + card.ability.extra.dollars
                    _card:set_cost()
                end
            end
        end
    end,

    calculate = function(self, card, context)
        if context.selling_card and context.card and context.card.ability and context.card.ability.consumeable then
            if context.card.edition and context.card.edition.key then
                local edition_donor = context.card.edition.key
                local valid_targets = {}

                for _, cons in ipairs(G.consumeables.cards) do
                    if cons ~= context.card and (not cons.edition or cons.edition.key ~= edition_to_transfer) then
                        table.insert(valid_targets, cons)
                    end
                end

                if #valid_targets > 0 then
                    local target = pseudorandom_element(valid_targets, pseudoseed('smelting_edition'))
                    target:set_edition(edition_donor, true)
                end
            end
        end
    end,

    abn_artist_credits = {
        artist = "Superthing",
    },
})

SMODS.Voucher({
    key = "forbidden_fruit",
    atlas = "AbandoniaVouchers",
    pos = {
        x = 2,
        y = 2,
    },
    

	redeem = function(self, card)
		G.GAME.abn_underhands_unlocked = true
	end,
    
    calculate = function(self, card, context)
        if context.setting_blind then
            local multiplier = 1 + (0.10 * (G.GAME.round_resets.ante or 1))
            G.GAME.blind.chips = math.floor(G.GAME.blind.chips * multiplier)
            G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
        end
    end,

    abn_artist_credits = {
        artist = "?",
    },
})

local get_return_ante = function(voucher)
	return voucher.ability.extra.return_ante + (G.GAME.abn_voucher_return_later or 0)
end

local redeem_return_ante = function(self, voucher)
	local ante_change = -G.GAME.round_resets.ante + get_return_ante(voucher)
	ease_ante(ante_change)
	G.GAME.round_resets.blind_ante = G.GAME.round_resets.blind_ante or G.GAME.round_resets.ante
	G.GAME.round_resets.blind_ante = G.GAME.round_resets.blind_ante + ante_change
end

SMODS.Voucher {
  key = 'executioner_switch',
  atlas = 'JimboStakeVouchers',
  pos = { x = 0, y = 0 },
  config = {extra = {return_ante = -1, mayhem = -1}},
  loc_vars = function(self, info_queue, voucher)
	info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
    return { vars = { get_return_ante(voucher), voucher.ability.extra.mayhem } }
  end,

  redeem = redeem_return_ante,
  calculate = function(self, voucher, context)
	if context.joker_type_destroyed and context.card.ability.set == "Joker" then
	  return {
		dollars = context.card.sell_cost,
		func = function()
		  ABN.mayhem(voucher.ability.extra.mayhem)
		end
	  }
	end
  end,

    in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

  abn_artist_credits = {
    artist = "0kronix",
  },
}

SMODS.Voucher {
	key = 'clockspin',
	atlas = 'JimboStakeVouchers',
	pos = { x = 1, y = 0 },
	config = {extra = {return_ante = -1, mayhem = -1}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		return { vars = { get_return_ante(voucher), voucher.ability.extra.mayhem } }
	end,

	redeem = redeem_return_ante,
	calculate = function(self, voucher, context)
		if context.end_of_round and context.main_eval and context.beat_boss and G.GAME.blind.boss and G.GAME.blind.config.blind.boss.showdown then
			local jokers = 0
			ABN.all_jokers(function() jokers = jokers + 1 end)
			if jokers > 0 then
				ABN.mayhem(-jokers, true)
			end
		elseif context.end_of_round and context.main_eval and not context.game_over and G.GAME.blind.big and not G.GAME.abn_second_big_blind then
			G.GAME.abn_second_big_blind = 1
			-- See lovely/repeat_blind.toml for how repeating the Big Blind works
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}

SMODS.Voucher {
	key = 'amperage_meter',
	atlas = 'JimboStakeVouchers',
	pos = { x = 3, y = 0 },
	config = {extra = {return_ante = -1, amp = 2, mayhem = 1.5}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		return { vars = { get_return_ante(voucher), voucher.ability.extra.amp, voucher.ability.extra.mayhem } }
	end,

	redeem = redeem_return_ante,
	calculate = function(self, voucher, context)
		if context.before then
			voucher.ability.extra.allow_scoring = true
		elseif context.after then
			voucher.ability.extra.allow_scoring = false
		elseif context.post_trigger and context.other_card.ability and context.other_card.ability.set == "Joker" and not context.other_card.config.center.original_mod and voucher.ability.extra.allow_scoring and not context.other_context.before and not context.other_context.after then
			ABN.mayhem(voucher.ability.extra.mayhem, true)
			SMODS.calculate_effect({amp = voucher.ability.extra.amp}, context.other_card)
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}


SMODS.Voucher {
	key = 'zero_hour',
	atlas = 'JimboStakeVouchers',
	pos = { x = 5, y = 0 },
	config = {extra = {return_ante = -1, ante_gain = 1, mayhem = 3}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		return { vars = { get_return_ante(voucher), voucher.ability.extra.ante_gain, voucher.ability.extra.mayhem } }
	end,

	redeem = redeem_return_ante,
	calculate = function(self, voucher, context)
		if context.ante_change then
			ABN.mayhem(voucher.ability.extra.mayhem, true)
			if G.GAME.round_resets.ante + context.ante_change <= get_return_ante(voucher) then
				G.GAME.abn_voucher_return_later = (G.GAME.abn_voucher_return_later or 0) + voucher.ability.extra.ante_gain
			end
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}

SMODS.Voucher {
	key = 'rare_vaccine',
	atlas = 'JimboStakeVouchers',
	pos = { x = 6, y = 0 },
	config = {extra = {return_ante = -1, mayhem_plague = -4, mayhem_virus = -8}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		return { vars = { get_return_ante(voucher), voucher.ability.extra.mayhem_plague, voucher.ability.extra.mayhem_virus } }
	end,

	redeem = redeem_return_ante,
	calculate = function(self, voucher, context)
		if context.before then
			voucher.ability.extra.allow_scoring = true
		elseif context.after then
			voucher.ability.extra.allow_scoring = false
		elseif context.post_trigger and context.other_card.ability and context.other_card.ability.set == "Joker" and voucher.ability.extra.allow_scoring and not context.other_context.before and not context.other_context.after then
			if context.other_card.config.center.rarity == "abn_VirusRare" then
				ABN.mayhem(voucher.ability.extra.mayhem_virus, true)
			elseif context.other_card.config.center.pools and context.other_card.config.center.pools.Plagued then
				ABN.mayhem(voucher.ability.extra.mayhem_plague, true)
			end
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}

SMODS.Voucher {
	key = 'pitch_machine',
	atlas = 'JimboStakeVouchers',
	pos = { x = 7, y = 0 },
	config = {extra = {return_ante = -1, van_amp = 1, van_may = 2, mod_mod = 1, mod_may = 3}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		local vae = voucher.ability.extra
		return { vars = { get_return_ante(voucher), vae.van_amp, vae.van_may, vae.mod_mod, vae.mod_may } }
	end,

	redeem = function(self, voucher)
		redeem_return_ante(self, voucher)
		for name, hand in pairs(G.GAME.hands) do
			if ABN.is_modded_hand(name) then
				hand.abn_modulate = hand.abn_modulate or 1
				hand.l_abn_modulate = hand.l_abn_modulate or voucher.ability.extra.mod_mod
				hand.s_abn_modulate = hand.s_abn_modulate or 1
			else
				hand.abn_amp = hand.abn_amp or 1
				hand.l_abn_amp = hand.l_abn_amp or voucher.ability.extra.van_amp
				hand.s_abn_amp = hand.s_abn_amp or 1
			end
		end
	end,
	calculate = function(self, voucher, context)
		if context.poker_hand_changed and context.old_level and context.new_level then
			local level_change = context.new_level - context.old_level
			if level_change == 0 then return end
			local hand = G.GAME.hands[context.scoring_name]
			--local vae = voucher.ability.extra
			if ABN.is_modded_hand(context.scoring_name) then
				--hand.abn_modulate = (hand.abn_modulate or 1) + vae.mod_mod
				hand.abn_mayhem = (hand.abn_mayhem or 0) + voucher.ability.extra.mod_may * level_change
			else
				--hand.abn_amp = (hand.abn_amp or 1) + vae.van_amp
				hand.abn_mayhem = (hand.abn_mayhem or 0) + voucher.ability.extra.van_may * level_change
			end
		elseif context.final_scoring_step and G.GAME.hands[context.scoring_name].abn_mayhem then
			ABN.mayhem(G.GAME.hands[context.scoring_name].abn_mayhem, true)
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}

local old_ui_current_hand = create_UIBox_current_hand_row
function create_UIBox_current_hand_row(handname, simple, in_collection)
	local ui = old_ui_current_hand(handname, simple, in_collection)
	if ui and not in_collection and G.GAME then
		local insert_nodes = {before = {}, after = {}}
		if G.GAME.hands[handname].abn_modulate and G.GAME.hands[handname].abn_modulate ~= 1 then
			table.insert(insert_nodes.before, {n=G.UIT.T, config={text = "X", scale = 0.25, colour = G.C.ABN_MODULATE}})
			table.insert(insert_nodes.before, {n=G.UIT.C, config={align = "cm", padding = 0.01, r = 0.1, colour = G.C.ABN_MODULATE, minw = 1.1}, nodes={
				{n=G.UIT.T, config={text = number_format(G.GAME.hands[handname].abn_modulate, 1000000), scale = 0.45, colour = G.C.UI.TEXT_LIGHT}},
				{n=G.UIT.B, config={w = 0.08, h = 0.01}}
			}})
		end
		if G.GAME.hands[handname].abn_amp and G.GAME.hands[handname].abn_amp ~= 1 then
			table.insert(insert_nodes.after, {n=G.UIT.T, config={text = "X", scale = 0.25, colour = G.C.ABN_AMPERAGE}})
			table.insert(insert_nodes.after, {n=G.UIT.C, config={align = "cm", padding = 0.01, r = 0.1, colour = G.C.ABN_AMPERAGE, minw = 1.1}, nodes={
				{n=G.UIT.T, config={text = number_format(G.GAME.hands[handname].abn_amp, 1000000), scale = 0.45, colour = G.C.UI.TEXT_LIGHT}},
				{n=G.UIT.B, config={w = 0.08, h = 0.01}}
			}})
		end
		if G.GAME.hands[handname].abn_mayhem and G.GAME.hands[handname].abn_mayhem ~= 0 then
			table.insert(insert_nodes.after, {n=G.UIT.T, config={text = "+", scale = 0.45, colour = G.C.UI.TEXT_LIGHT}})
			table.insert(insert_nodes.after, {n=G.UIT.C, config={align = "cm", padding = 0.01, r = 0.1, colour = G.C.ABN_MAYHEM_DARK, minw = 1.1}, nodes={
				{n=G.UIT.T, config={text = number_format(G.GAME.hands[handname].abn_mayhem, 1000000), scale = 0.45, colour = G.C.UI.TEXT_LIGHT}},
				{n=G.UIT.B, config={w = 0.08, h = 0.01}}
			}})
		end
		local count = #insert_nodes.before + #insert_nodes.after
		if count > 0 then
			ABN.iterate_edit_ui(ui, function(node)
				if node.config and node.config.colour == G.C.BLACK and not node.config.minw then
					local old_count = 0.1
					for _, n in ipairs(node.nodes) do
						if n.n == G.UIT.C then
							n.config.align = "cm"
							old_count = old_count + 1
							count = count + 1
						end
					end
					for _, n in ipairs(insert_nodes.before) do
						table.insert(node.nodes, 1, n)
					end
					for _, n in ipairs(insert_nodes.after) do
						table.insert(node.nodes, n)
					end
					for _, n in ipairs(node.nodes) do
						if n.config.minw then
							n.config.minw = n.config.minw * old_count / count
						end
					end
					return true
				end
			end)
		end
	end
	return ui
end

SMODS.Voucher {
	key = 'illegal_glove',
	atlas = 'JimboStakeVouchers',
	pos = { x = 5, y = 1 },
	config = {extra = {return_ante = -1, xmult = 1.5, mayhem = 5}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		return { vars = { get_return_ante(voucher), voucher.ability.extra.xmult, voucher.ability.extra.mayhem } }
	end,

	redeem = function(self, voucher)
		redeem_return_ante(self, voucher)
		G.GAME.abn_underhands_unlocked = true
	end,

	calculate = function(self, voucher, context)
		if context.final_scoring_step and Abandonia.get_underhand(context.full_hand) then
			ABN.mayhem(voucher.ability.extra.mayhem, true)
			return {x_mult = voucher.ability.extra.xmult}
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}

local backdoor_draw_return = false
SMODS.Voucher {
	key = 'backdoor_draw',
	atlas = 'JimboStakeVouchers',
	pos = { x = 6, y = 1 },
	config = {extra = {return_ante = -1, mayhem = 5, played_underhand = false}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		return { vars = { get_return_ante(voucher), voucher.ability.extra.mayhem } }
	end,

	redeem = redeem_return_ante,
	calculate = function(self, voucher, context)
		if context.setting_blind then
			voucher.ability.extra.played_underhand = false
		elseif context.after and Abandonia.get_underhand(context.full_hand) and not voucher.ability.extra.played_underhand then
			voucher.ability.extra.played_underhand = true
			ABN.mayhem(voucher.ability.extra.mayhem, true)
			backdoor_draw_return = true
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor and G.GAME.abn_underhands_unlocked
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}
local old_play_to_discard = G.FUNCS.draw_from_play_to_discard
G.FUNCS.draw_from_play_to_discard = function(e)
	if not backdoor_draw_return then
		old_play_to_discard(e)
		return
	end
	backdoor_draw_return = false
	local count = #G.play.cards + #G.hand.cards + #G.discard.cards
	local it = 1
	for _, area in ipairs({G.play, G.hand, G.discard}) do
		for k, v in ipairs(area.cards) do
			if (not v.shattered) and (not v.destroyed) then 
				draw_card(area,G.deck, it*100/count,'down', false, v)
				it = it + 1
			end
		end
	end
end

--[[
Currently disabled because it's infeasible
to prioritize cards that fit a specific hand type;
Sure, it works for smaller hands, but anything overly
specific would take way too long to search for

SMODS.Voucher {
	key = 'pheromone_perfume',
	atlas = 'JimboStakeVouchers',
	pos = { x = 7, y = 1 },
	config = {extra = {return_ante = -1, mayhem = 10}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		return { vars = { get_return_ante(voucher), voucher.ability.extra.mayhem } }
	end,

	redeem = redeem_return_ante,
	calculate = function(self, voucher, context)
		if context.setting_blind then
			ABN.mayhem(voucher.ability.extra.mayhem, true)
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}

local function try_for_hand(cards, handname)
	for a = 1, 1000 do
		local checking = {}
		local card_map = {}
		local tries = G.hand.config.card_limit * 2
		local b = 0
		while #checking < G.GAME.starting_params.play_limit and b < tries do
			b = b + 1
			local c = pseudorandom_element(cards, "v_abn_pheromone_perfume")
			if not card_map[c.sort_id] then
				table.insert(checking, c)
				card_map[c.sort_id] = true
			end
		end
		local hand_info = evaluate_poker_hand(checking)[handname][1]
		if hand_info and #hand_info > 0 then
			local hand_map = {}
			for _, card in ipairs(hand_info) do
				hand_map[card.sort_id] = true
			end
			return hand_map
		end
	end
end

local shuffle_ref = CardArea.shuffle
function CardArea:shuffle(_seed)
  local g = shuffle_ref(self, _seed)
  if next(SMODS.find_card("v_abn_pheromone_perfume")) and self == G.deck then
	local prio_map = try_for_hand(self.cards, ABN.highest_level_hand())
	if not prio_map then return g end
    local priorities = {}
    local others = {}
    for k, v in pairs(self.cards) do
      if prio_map[v.sort_id] then
        table.insert(priorities, v)
	  else
        table.insert(others, v)
      end
    end
    for _, card in ipairs(priorities) do
      table.insert(others, card)
    end
    self.cards = others
    self:set_ranks()
  end
  return g
end--]]

SMODS.Voucher {
	key = 'lever_frame',
	atlas = 'JimboStakeVouchers',
	pos = { x = 0, y = 1 },
	config = {extra = {return_ante = -1, mayhem = 2}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		return { vars = { get_return_ante(voucher), voucher.ability.extra.mayhem } }
	end,

	redeem = redeem_return_ante,

	calculate = function(self, voucher, context)
		if context.open_booster then
			G.GAME.abn_level_frame_prepare_booster = true
			G.GAME.abn_lever_frame_already_redrawn = false
			ABN.mayhem(voucher.ability.extra.mayhem, true)
		elseif context.ending_booster then
			--Just a failsafe, given that any accidental mass ABN.iterate_edit_ui usage might get laggy.
			G.GAME.abn_level_frame_prepare_booster = false
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}

local old_uibox_init = UIBox.init
function UIBox:init(args)
	if G.GAME and G.GAME.abn_level_frame_prepare_booster and args.definition then
		ABN.iterate_edit_ui(args.definition, function(node, nodes)
			if node.config and node.config.button == "skip_booster" then
				G.GAME.abn_level_frame_prepare_booster = false
				for i = 2, #nodes do
					if node.config and node.config.minh then
						node.config.minh = node.config.minh * (#nodes - 1) / #nodes
					end
				end
				table.insert(nodes, {n=G.UIT.R,config={align = "tm",padding = 0.2, minh = 1.2 * (#nodes - 1) / #nodes, minw = 1.8, r=0.15,colour = G.C.CHIPS, one_press = true, button = 'abn_lever_frame_redraw', hover = true,shadow = true, func = 'abn_lever_frame_can_redraw'}, nodes = {
                    {n=G.UIT.T, config={text = localize("k_abn_redraw_cards"), scale = 0.5, colour = G.C.WHITE, shadow = true, focus_args = {button = 'y', orientation = 'bm'}, func = 'set_button_pip'}}}})
				return true
			end
		end)
	end
	old_uibox_init(self, args)
end

G.FUNCS.abn_lever_frame_can_redraw = function(e)
	if G.pack_cards and (not (G.GAME.STOP_USE and G.GAME.STOP_USE > 0)) and not G.GAME.abn_lever_frame_already_redrawn and G.hand and #G.hand.cards > 0 then 
		e.config.colour = G.C.CHIPS
		e.config.button = 'abn_lever_frame_redraw'
	else
		e.config.colour = G.C.UI.BACKGROUND_INACTIVE
		e.config.button = nil
	end
end

G.FUNCS.abn_lever_frame_redraw = function(e)
	G.GAME.abn_lever_frame_already_redrawn = true
	G.FUNCS.draw_from_hand_to_discard()
	G.E_MANAGER:add_event(Event({
		trigger = "after",
		delay = 0.5,
		func = function()
			G.FUNCS.draw_from_deck_to_hand()
			return true
		end
	}))
end

SMODS.Voucher {
	key = 'pressure_gauge',
	atlas = 'JimboStakeVouchers',
	pos = { x = 1, y = 1 },
	config = {extra = {return_ante = -1, bs_ratio = 0.25, xpayout = 1.2, js_gain = 1}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		return { vars = { get_return_ante(voucher), voucher.ability.extra.bs_ratio, voucher.ability.extra.xpayout, voucher.ability.extra.js_gain } }
	end,

	redeem = redeem_return_ante,

	calculate = function(self, voucher, context)
		if context.setting_blind then
			G.GAME.blind.chips = G.GAME.blind.chips * (1 + voucher.ability.extra.bs_ratio * ABN.mayhem())
    		G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
			G.GAME.blind:set_text()
			G.GAME.blind:wiggle()
		elseif context.modify_final_cashout and context.amount ~= 0 then
			return {modify = context.amount * (voucher.ability.extra.xpayout - 1)}
		elseif context.blind_defeated and G.GAME.blind.boss and G.GAME.blind.config.blind.boss.hazard_blind then
			voucher.ability.extra.hazard_buffer = not voucher.ability.extra.hazard_buffer
			if not voucher.ability.extra.hazard_buffer then
				G.jokers.config.card_limit = G.jokers.config.card_limit + 1
			end
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}

SMODS.Voucher {
	key = 'esoteric_sign',
	atlas = 'JimboStakeVouchers',
	pos = { x = 2, y = 1 },
	config = {extra = {return_ante = -1, dark_amp = 1, dark_mayhem = 2, light_asc = 1, light_mayhem = 2}},
	loc_vars = function(self, info_queue, voucher)
		info_queue[#info_queue + 1] = {key = "abn_jimbo_only", set = "Other"}
		info_queue[#info_queue + 1] = ABN.suit_shade_tooltip("dark")
		info_queue[#info_queue + 1] = ABN.suit_shade_tooltip("light")
		local vae = voucher.ability.extra
		return { vars = { get_return_ante(voucher), vae.dark_amp, vae.dark_mayhem, vae.light_asc, vae.light_mayhem } }
	end,

	redeem = function(self, voucher)
		redeem_return_ante(self, voucher)
		G.GAME.abn_blind_edition_rate = (G.GAME.abn_blind_edition_rate or 0) + 0.2
	end,

	calculate = function(self, voucher, context)
		if context.individual and context.cardarea == G.play then
			local ret = nil
			if ABN.is_dark(context.other_card) then
				ABN.mayhem(voucher.ability.extra.dark_mayhem, true)
				ret = {amp = voucher.ability.extra.dark_amp}
			end
			if ABN.is_light(context.other_card) then
				ABN.mayhem(voucher.ability.extra.light_mayhem, true)
				ret = ret or {}
				ret.asc = voucher.ability.extra.light_asc
			end
			return ret
		end
	end,

	in_pool = function(self, args)
		return G.GAME.modifiers.Honor
	end,

	abn_artist_credits = {
		artist = "0kronix",
	},
}

local new_frontier_set_cost_ref = Card.set_cost
function Card:set_cost()
    new_frontier_set_cost_ref(self)

    if self.ability and G.jokers and G.GAME.used_vouchers then
        local has_new_frontier = G.GAME.used_vouchers.v_abn_new_frontier
        local has_dangerous_voyage = G.GAME.used_vouchers.v_abn_dangerous_voyage

        local is_planet = self.ability.set == "Planet"
        local is_celestial_pack = self.ability.set == "Booster"
            and self.config and self.config.center
            and self.config.center.kind == "Celestial"

        if is_planet or is_celestial_pack then
            if has_new_frontier then
                self.cost = self.cost * 2
            end

            if has_dangerous_voyage then
                self.cost = self.cost + 5
            end
        end
    end
end

local vanilla_editions = {
    "e_foil",
    "e_holo",
    "e_polychrome",
    "e_negative",
}

local function get_modded_editions()
    local editions = {}

    for _, edition in ipairs(G.P_CENTER_POOLS.Edition) do
        if edition.key ~= "e_foil"
            and edition.key ~= "e_holo"
            and edition.key ~= "e_polychrome"
            and edition.key ~= "e_negative"
            and edition.in_shop then
            editions[#editions + 1] = edition.key
        end
    end

    return editions
end

local function new_frontier_apply_edition(card, seed)
    if not card or card.edition or not G.GAME.used_vouchers then
        return
    end

    local dangerous_voyage = SMODS.find_card('v_abn_dangerous_voyage')[1]

    if dangerous_voyage then
        local modded_odds = dangerous_voyage.ability.extra.modded_odds
        local vanilla_odds = dangerous_voyage.ability.extra.vanilla_odds

        local roll = pseudorandom(seed)

        if roll < 1 / modded_odds then
            local modded_editions = get_modded_editions()

            if #modded_editions > 0 then
                local edition = SMODS.poll_edition({
                    key = seed .. '_modded',
                    guaranteed = true,
                    options = modded_editions,
                })

                if edition then
                    card:set_edition(edition, true, true)
                end
            end

        elseif roll < (1 / modded_odds) + (1 / vanilla_odds) then
            local edition = SMODS.poll_edition({
                key = seed .. '_vanilla',
                guaranteed = true,
                options = vanilla_editions,
            })

            if edition then
                card:set_edition(edition, true, true)
            end
        end

    else
        local new_frontier = SMODS.find_card('v_abn_new_frontier')[1]

        if new_frontier and SMODS.pseudorandom_probability(
            new_frontier,
            'new_frontier',
            1,
            new_frontier.ability.extra.odds,
            'new_frontier'
        ) then
            local edition = SMODS.poll_edition({
                key = seed .. '_vanilla',
                guaranteed = true,
                options = vanilla_editions,
            })

            if edition then
                card:set_edition(edition, true, true)
            end
        end
    end
end

local new_frontier_create_card_ref = create_card
function create_card(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
    local ret = new_frontier_create_card_ref(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)

    if ret and ret.ability and ret.ability.set == "Planet"
        and G.GAME.used_vouchers
        and G.GAME.used_vouchers.v_abn_new_frontier then

        new_frontier_apply_edition(ret, 'new_frontier_planet')
    end

    return ret
end

local new_frontier_create_shop_card_ui_ref = create_shop_card_ui
function create_shop_card_ui(card, type, area)
    if card and card.ability and card.ability.set == "Booster"
        and not card.edition
        and card.config and card.config.center
        and card.config.center.kind == "Celestial"
        and G.GAME.used_vouchers
        and G.GAME.used_vouchers.v_abn_new_frontier then

        new_frontier_apply_edition(card, 'new_frontier_pack')
    end

    return new_frontier_create_shop_card_ui_ref(card, type, area)
end


SMODS.Voucher {
    key = 'new_frontier',
    atlas = 'AbandoniaVouchers',
    pos = { x = 1, y = 4 },
    config = {
        extra = {
            odds = 6,
        }
    },

    loc_vars = function(self, info_queue, card)
        local numerator, denominator = SMODS.get_probability_vars(
            card, 1, card.ability.extra.odds, 'new_frontier'
        )

        return {
            vars = { numerator, denominator }
        }
    end,

    abn_artist_credits = {
        artist = "Littlesamu",
    },
}

SMODS.Voucher {
    key = 'dangerous_voyage',
    atlas = 'AbandoniaVouchers',
    pos = { x = 2, y = 4 },
    requires = { 'v_abn_new_frontier' },

    config = {
        extra = {
            cost = 5,
            vanilla_odds = 3,
            modded_odds = 6,
        }
    },

    loc_vars = function(self, info_queue, card)
        local vanilla_num, vanilla_den = SMODS.get_probability_vars(
            card, 1, card.ability.extra.vanilla_odds, 'dangerous_voyage_vanilla'
        )

        local modded_num, modded_den = SMODS.get_probability_vars(
            card, 1, card.ability.extra.modded_odds, 'dangerous_voyage_modded'
        )

        return {
            vars = {
                card.ability.extra.cost,
                vanilla_num,
                vanilla_den,
                modded_num,
                modded_den,
            }
        }
    end,

    abn_artist_credits = {
        artist = "Littlesamu",
    },
}

local perpetuity_set_cost_ref = Card.set_cost
function Card:set_cost()
    perpetuity_set_cost_ref(self)

    if self.ability and self.ability.set == "Voucher" and G.GAME and G.GAME.used_vouchers then
        if G.GAME.used_vouchers.v_abn_perpetuity then
            self.cost = math.max(1, math.floor(self.cost * (1 - G.P_CENTERS.v_abn_perpetuity.config.extra.discount / 100)))
        end
        if G.GAME.used_vouchers.v_abn_recursion then
            self.cost = math.max(1, math.floor(self.cost * (1 - G.P_CENTERS.v_abn_recursion.config.extra.discount / 100)))
        end
    end
end

function ABN.spawn_shop_vouchers(amount)
    if not G.shop_vouchers then return end
    G.shop_vouchers.config.card_limit = G.shop_vouchers.config.card_limit + amount

    for _ = 1, amount do
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                if not G.shop_vouchers then return true end
                local voucher_key = get_next_voucher_key()
                if G.GAME.current_round.voucher and G.GAME.current_round.voucher.spawn then
                    G.GAME.current_round.voucher.spawn[voucher_key] = true
                end

                local voucher_card = Card(G.shop_vouchers.T.x + G.shop_vouchers.T.w / 2, G.shop_vouchers.T.y,
                    G.CARD_W, G.CARD_H, G.P_CARDS.empty, G.P_CENTERS[voucher_key],
                    { bypass_discovery_center = true, bypass_discovery_ui = true })
                voucher_card.shop_voucher = true
                create_shop_card_ui(voucher_card, 'Voucher', G.shop_vouchers)
                voucher_card:start_materialize()
                G.shop_vouchers:emplace(voucher_card)
                return true
            end
        }))
    end
end

function ABN.reprice_shop_vouchers()
    if not G.shop_vouchers then return end
    for _, shop_card in ipairs(G.shop_vouchers.cards) do
        shop_card:set_cost()
    end
end

SMODS.Voucher {
    key = 'perpetuity',
    atlas = 'AbandoniaVouchers',
	abn_rarity = 2,
    pos = { x = 3, y = 4 },

    config = {
        extra = {
            discount = 25,
            vouchers = 1,
        }
    },

    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.discount,
                card.ability.extra.vouchers,
            }
        }
    end,

    redeem = function(self, card)
        G.E_MANAGER:add_event(Event({
            func = function()
                ABN.reprice_shop_vouchers()
                if G.shop_vouchers then
                    ABN.spawn_shop_vouchers(card.ability.extra.vouchers)
                end
                return true
            end
        }))
    end,

    calculate = function(self, card, context)
        if context.starting_shop then
            ABN.spawn_shop_vouchers(card.ability.extra.vouchers)
        end
    end,

    abn_artist_credits = {
        artist = "Littlesamu",
    },
}

SMODS.Voucher {
    key = 'recursion',
    atlas = 'AbandoniaVouchers',
	abn_rarity = 2,
    pos = { x = 4, y = 4 },

    requires = { 'v_abn_perpetuity' },

    config = {
        extra = {
            discount = 30,
            vouchers = 2,
        }
    },

    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.discount,
                card.ability.extra.vouchers,
            }
        }
    end,

    redeem = function(self, card)
        G.E_MANAGER:add_event(Event({
            func = function()
                ABN.reprice_shop_vouchers()
                return true
            end
        }))
    end,

    calculate = function(self, card, context)
        if context.reroll_shop and G.shop_vouchers and #G.shop_vouchers.cards == 0 then
            ABN.spawn_shop_vouchers(card.ability.extra.vouchers)
        end
    end,

    abn_artist_credits = {
        artist = "Littlesamu",
    },
}

SMODS.Voucher {
  key = "broken_abacus",
  atlas = "AbandoniaVouchers",
  pos = { x = 5, y = 4 },
  
  config = { extra = { extra_choices = 1, odds = 4, mayhem = 1 } },

  abn_artist_credits = {
    artist = "Littlesamu"
  },

  loc_vars = function(self, info_queue, card)
    local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "abn_broken_abacus")
    return {
      vars = {
        card.ability.extra.extra_choices,
        numerator,
        denominator,
        card.ability.extra.mayhem,
      }
    }
  end,

  redeem = function(self, card)
    G.GAME.abn_modded_pack_choices = (G.GAME.abn_modded_pack_choices or 0) + card.ability.extra.extra_choices
  end,

  calculate = function(self, card, context)
    if context.individual and context.cardarea == G.play
      and not ABN.is_vanilla_suit(context.other_card)
      and SMODS.pseudorandom_probability(card, "abn_broken_abacus", 1, card.ability.extra.odds, "abn_broken_abacus") then
      return {
        func = function()
          ABN.mayhem(card.ability.extra.mayhem, true)
        end
      }
    end
  end,
}


SMODS.Voucher {
  key = "calculation_error",
  atlas = "AbandoniaVouchers",
  abn_rarity = 3,
  pos = { x = 6, y = 4 },
  
  requires = { "v_abn_broken_abacus" },
  config = { extra = { odds = 6, mayhem = 1 } },

  abn_artist_credits = {
    artist = "Littlesamu"
  },

  loc_vars = function(self, info_queue, card)
    local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "abn_calculation_error")
    return { vars = { numerator, denominator, card.ability.extra.mayhem } }
  end,

  calculate = function(self, card, context)
    if context.individual and context.cardarea == G.play
      and SMODS.pseudorandom_probability(card, "abn_calculation_error", 1, card.ability.extra.odds, "abn_calculation_error") then
      return {
        func = function()
          ABN.mayhem(card.ability.extra.mayhem, true)
        end
      }
    end
  end,
}


local abn_vanilla_editions = {
  e_foil = true,
  e_holo = true,
  e_polychrome = true,
  e_negative = true,
}

local function abn_is_vanilla_blind_edition(blind_edition)
  return abn_vanilla_editions[blind_edition.counterpart] == true
end

local function abn_force_blind_editions(modded, force)
  for key, blind_edition in pairs(ABN.BlindEditions) do
    if abn_is_vanilla_blind_edition(blind_edition) ~= modded then
      ABN.force_blind_edition(key, false)
    else
      ABN.force_blind_edition(key, force)
    end
  end
end

local function abn_roll_pending_blind_editions()
  local blind_states = G.GAME.round_resets.blind_states or {}
  G.GAME.abn_blind_edition = G.GAME.abn_blind_edition or {}

  for _, blind_type in ipairs(G.GAME.round_resets.blind_order or {}) do
    local state = blind_states[blind_type]

    if (state == 'Select' or state == 'Upcoming') and not G.GAME.abn_blind_edition[blind_type] then
      ABN.add_edition_to_blind(blind_type)
    end
  end
end

local function abn_pick_edition(modded, seed)
  local options, total_weight = {}, 0

  for _, center in ipairs(G.P_CENTER_POOLS.Edition or {}) do
    if center.key ~= 'e_base' and (not modded) == (abn_vanilla_editions[center.key] == true) then
      local weight = center.weight or 1

      table.insert(options, {
        key = center.key,
        weight = weight
      })

      total_weight = total_weight + weight
    end
  end

  if #options == 0 then return nil end

  local roll = pseudorandom(seed) * total_weight

  for _, option in ipairs(options) do
    roll = roll - option.weight

    if roll <= 0 then
      return option.key
    end
  end

  return options[#options].key
end

local abn_old_cardarea_emplace = CardArea.emplace

function CardArea:emplace(card, location, stay_flipped)
  abn_old_cardarea_emplace(self, card, location, stay_flipped)

  if self ~= G.pack_cards or not card.ability or not card.ability.consumeable or card.edition then return end
  if not (G.GAME and G.GAME.used_vouchers) then return end

  local edition_key

  if G.GAME.used_vouchers.v_abn_industrial_generator then
    edition_key = abn_pick_edition(true, "abn_industrial_generator")

  elseif G.GAME.used_vouchers.v_abn_portable_generator then
    local odds = G.P_CENTERS.v_abn_portable_generator.config.extra.odds

    if SMODS.pseudorandom_probability(card, "abn_portable_generator", 1, odds, "abn_portable_generator") then
      edition_key = abn_pick_edition(false, "abn_portable_generator_edition")
    end
  end

  if edition_key then
    card:set_edition(edition_key, true, true)
  end
end

SMODS.Voucher {
  key = "portable_generator",
  atlas = "AbandoniaVouchers",
  abn_rarity = 3,
  pos = { x = 7, y = 4 },
  
  config = { extra = { odds = 3 } },

  abn_artist_credits = {
    artist = "Littlesamu"
  },

  loc_vars = function(self, info_queue, card)
    local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "abn_portable_generator")
    return {
      vars = { numerator, denominator }
    }
  end,

  redeem = function(self, card)
    abn_force_blind_editions(false, true)
    abn_roll_pending_blind_editions()
  end,
}

SMODS.Voucher {
  key = "industrial_generator",
  atlas = "AbandoniaVouchers",
  pos = { x = 0, y = 5 },
  
  requires = { "v_abn_portable_generator" },
  config = { extra = {} },

  abn_artist_credits = {
    artist = "Littlesamu"
  },

  redeem = function(self, card)
    abn_force_blind_editions(true, true)
    abn_roll_pending_blind_editions()
  end,
}

SMODS.Voucher {
    key = "ace_relic",
    atlas = "AbandoniaVouchers",
    abn_rarity = 2,
    pos = { x = 5, y = 5 },

    config = { extra = {} },

    in_pool = function(self, args)
        for _, card in ipairs(G.playing_cards or {}) do
            if SMODS.has_enhancement(card, "m_stone") then
                return true
            end
        end
        return false
    end,

    abn_artist_credits = {
        artist = "NiceCream"
    },
}

SMODS.Voucher {
  key = "antiquity_suits",
  atlas = "AbandoniaVouchers",
  pos = { x = 6, y = 5 },
  
  requires = { "v_abn_ace_relic" },
  config = { extra = { chips = 10, mult = 4 } },

  loc_vars = function(self, info_queue, card)
    return { vars = { card.ability.extra.chips, card.ability.extra.mult } }
  end,

  calculate = function(self, card, context)
    if context.individual and context.cardarea == G.play and context.other_card and ABN.is_rankless(context.other_card) then
      return {
        chips = card.ability.extra.chips,
        mult = card.ability.extra.mult,
      }
    end
  end,

  abn_artist_credits = {
    artist = "NiceCream"
  },
}

SMODS.Voucher {
  key = "ether_lightning",
  atlas = "AbandoniaVouchers",
  pos = { x = 0, y = 6 },
  
  config = { extra = { chance_bonus = 2 } },

  loc_vars = function(self, info_queue, card)
    return { vars = { card.ability.extra.chance_bonus } }
  end,

  calculate = function(self, card, context)
    if context.mod_probability and context.trigger_obj and context.trigger_obj.ability and context.trigger_obj.ability.set == "astro_cards" then
      return { numerator = context.numerator + card.ability.extra.chance_bonus }
    end
  end,

  abn_artist_credits = {
    artist = "Omicra"
  },
}

SMODS.Voucher {
  key = "ether_storm",
  atlas = "AbandoniaVouchers",
  pos = { x = 1, y = 6 },
  
  requires = { "v_abn_ether_lightning" },
  config = { extra = {} },

  redeem = function(self, card)
    G.GAME.abn_ether_storm_used = false
  end,

  calculate = function(self, card, context)
    if context.setting_blind then
      G.GAME.abn_ether_storm_used = false
    end

    if context.mod_probability and not G.GAME.abn_ether_storm_used and context.trigger_obj and context.trigger_obj.ability and context.trigger_obj.ability.set == "astro_cards" then
      return { numerator = context.denominator }
    end

    if context.using_consumeable and context.consumeable and context.consumeable.ability and context.consumeable.ability.set == "astro_cards" then
      G.GAME.abn_ether_storm_used = true
    end
  end,

  abn_artist_credits = {
    artist = "Omicra"
  },
}

SMODS.Voucher {
  key = 'sign_in_blood',
  atlas = "AbandoniaVouchers",
  abn_rarity = 2,
  pos = { x = 4, y = 5 },
  

  in_pool = function(self, args)
    for used_key, _ in pairs(G.GAME.consumeable_usage or {}) do
      local center = G.P_CENTERS[used_key]
      if center and center.set == 'Spectral' and not center.mod then
        return true
      end
    end
    return false
  end,

  abn_artist_credits = {
    artist = "b3nch",
  },
}

SMODS.Voucher({
    key = "outergod_sign",
    atlas = "AbandoniaVouchers",
    pos = { x = 7, y = 5 },
    
    requires = { "v_abn_sign_in_blood" },

    calculate = function(self, card, context)
        if context.using_consumeable and context.consumeable
            and context.consumeable.config and context.consumeable.config.center then

            local spectral_to_create = {
                c_sigil = "c_abn_paradox",
                c_trance = "c_abn_hypnosis",
                c_hex = "c_abn_exorcism",
                c_ectoplasm = "c_abn_soul_shift",
                c_familiar = "c_abn_conspire",
                c_ouija = "c_abn_fateseal",
                c_talisman = "c_abn_syncretism",
                c_grim = "c_abn_adapt",
                c_incantation = "c_abn_evoke",
                c_ankh = "c_abn_wither",
				c_black_hole = "c_abn_white_hole",
				c_wraith = "c_abn_cross",
            }

            local used_key = context.consumeable.config.center.key
            local create_key = spectral_to_create[used_key]

            if create_key then
                if pseudorandom("outergod_sign") < G.GAME.probabilities.normal / 7 then
                    if #G.consumeables.cards + G.GAME.consumeable_buffer
                        < G.consumeables.config.card_limit then

                        G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1

                        G.E_MANAGER:add_event(Event({
                            trigger = "after",
                            delay = 0.4,
                            func = function()
                                local new_card = create_card(
                                    "Spectral",
                                    G.consumeables,
                                    nil,
                                    nil,
                                    nil,
                                    nil,
                                    create_key,
                                    "outergod_sign"
                                )

                                new_card:add_to_deck()
                                G.consumeables:emplace(new_card)

                                G.GAME.consumeable_buffer = G.GAME.consumeable_buffer - 1
                                return true
                            end
                        }))
                    end
                else
                    card_eval_status_text(
                        context.consumeable,
                        "extra",
                        nil,
                        nil,
                        nil,
                        { message = localize('k_nope_ex'), colour = G.C.SECONDARY_SET.Tarot }
                    )
                end
            end
        end
    end,

    abn_artist_credits = {
        artist = "b3nch",
    },
})

SMODS.Voucher({
	key = "good_egg",
	atlas = "AbandoniaVouchers",
	pos = { x = 2, y = 7 }, 
	abn_rarity = 3,


	loc_vars = function(self, info_queue, card)
		info_queue[#info_queue + 1] = { set = "Other", key = "abn_counter_mult", vars = { ABN.Counters.mult.amount } }
		info_queue[#info_queue + 1] = { set = "Other", key = "abn_counter_chip", vars = { ABN.Counters.chip.amount } }
		return { vars = {} }
	end,
	
	calculate = function(self, card, context)
		if context.using_consumeable
			and context.consumeable.ability.set == "Tarot"
			and context.consumeable.ability.consumeable.suit_conv
		then
			for _, target in ipairs(G.hand.highlighted) do
				G.E_MANAGER:add_event(Event({
					func = function()
						if ABN.is_even(target) then
							target:abn_add_counter("mult", 1)
						elseif ABN.is_odd(target) then
							target:abn_add_counter("chip", 1)
						end
						return true
					end,
				}))
			end
		end
	end,
	
	abn_artist_credits = {
		artist = "Mintteavee",
	},
})

SMODS.Voucher({ 
	key = "retro_fever",
	atlas = "AbandoniaVouchers",
	pos = { x = 4, y = 7 },
	abn_rarity = 3,
	
	requires = { "v_abn_good_egg" },
	
	config = {
		extra = {
			amount = 2,
			counters = {
				"mult", "chip", "xmult", "xchips", "ascension",
				"modulate", "amp", "money", "retrigger",
			},
		},
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.amount } }
	end,
	calculate = function(self, card, context)
		local target
		if context.modify_booster_card then
			target = context.card
		end
		if not target or not target.ability or target.ability.abn_counter then return end

		local vanilla = false
		if target.ability.set == "Joker" then
			vanilla = not target.config.center.original_mod
		elseif target.ability.set == "Default" or target.ability.set == "Enhanced" then
			local suits = { Spades = true, Hearts = true, Clubs = true, Diamonds = true }
			local ranks = { ["2"] = true, ["3"] = true, ["4"] = true, ["5"] = true, ["6"] = true,
				["7"] = true, ["8"] = true, ["9"] = true, ["10"] = true,
				Jack = true, Queen = true, King = true, Ace = true }
			vanilla = not target.config.center.original_mod
				and suits[target.base.suit] and ranks[target.base.value]
		end

		if vanilla then
			local key = pseudorandom_element(card.ability.extra.counters, pseudoseed("abn_retro_fever"))
			target:abn_add_counter(key, card.ability.extra.amount)
		end
	end,
	abn_artist_credits = {
		artist = "Mintteavee",
	},
})

SMODS.Voucher({
	key = "nature_duality",
	atlas = "AbandoniaVouchers",
	pos = { x = 3, y = 7 },
	abn_rarity = 2,

	config = {
		extra = {
			even_mult = 4,
			even_chips = 10,
			odd_mult = 3,
			odd_chips = 12,
		},
	},
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.even_mult, card.ability.extra.even_chips,
			card.ability.extra.odd_mult, card.ability.extra.odd_chips } }
	end,
	calculate = function(self, card, context)
		if context.individual and context.cardarea == G.play then
			local vanilla_enhancements = { m_bonus = true, m_mult = true, m_wild = true, m_glass = true,
				m_steel = true, m_stone = true, m_gold = true, m_lucky = true }
			if not vanilla_enhancements[context.other_card.config.center.key]
				or SMODS.has_no_rank(context.other_card) then
				return
			end

			if ABN.is_even(context.other_card) then
				return { mult = card.ability.extra.even_mult, chips = card.ability.extra.even_chips }
			elseif ABN.is_odd(context.other_card) then
				return { mult = card.ability.extra.odd_mult, chips = card.ability.extra.odd_chips }
			end
		end
	end,
	abn_artist_credits = {
		artist = "Mintteavee",
	},
})


local function convulsion_active()
    return G.GAME and G.GAME.used_vouchers and G.GAME.used_vouchers.v_abn_nature_convulsion
end

function ABN.convulse_edition(card)
    if not card.edition or card.edition.abn_doubled then return end
    local key = card.edition.key
    if key == "e_foil" then
        card.edition.chips = card.edition.chips * 2
    elseif key == "e_holo" then
        card.edition.mult = card.edition.mult * 2
    elseif key == "e_polychrome" then
        card.edition.x_mult = card.edition.x_mult * 2
    elseif key == "e_negative" then
        card.ability.card_limit = card.ability.card_limit + card.edition.card_limit
        card.edition.card_limit = card.edition.card_limit * 2
        if card.area and card.area.handle_card_limit then card.area:handle_card_limit() end
    else
        return
    end
    card.edition.abn_doubled = true
end

local set_edition_ref = Card.set_edition
function Card:set_edition(...)
    local ret = set_edition_ref(self, ...)
    if convulsion_active() then ABN.convulse_edition(self) end
    return ret
end

local function doubling(card, enhancement)
    return not ABN.convulsion_tooltip and convulsion_active() and card.config.center.key == enhancement
end

local get_chip_bonus_ref = Card.get_chip_bonus
function Card:get_chip_bonus(...)
    local ret = get_chip_bonus_ref(self, ...)
    if not self.debuff and (doubling(self, "m_bonus") or doubling(self, "m_stone")) then
        ret = ret + self.ability.bonus
    end
    return ret
end

local get_chip_mult_ref = Card.get_chip_mult
function Card:get_chip_mult(...)
    local ret = get_chip_mult_ref(self, ...)
    if (doubling(self, "m_mult") or doubling(self, "m_lucky")) and ret > (self.ability.perma_mult or 0) then
        ret = ret + self.ability.mult
    end
    return ret
end

local get_p_dollars_ref = Card.get_p_dollars
function Card:get_p_dollars(...)
    local ret = get_p_dollars_ref(self, ...)
    if doubling(self, "m_lucky") and ret >= self.ability.p_dollars then
        ret = ret + self.ability.p_dollars
    end
    return ret
end

local get_chip_x_mult_ref = Card.get_chip_x_mult
function Card:get_chip_x_mult(...)
    local ret = get_chip_x_mult_ref(self, ...)
    if not self.debuff and doubling(self, "m_glass") then ret = ret + self.ability.x_mult end
    return ret
end

local get_chip_h_x_mult_ref = Card.get_chip_h_x_mult
function Card:get_chip_h_x_mult(...)
    local ret = get_chip_h_x_mult_ref(self, ...)
    if not self.debuff and doubling(self, "m_steel") then ret = ret + self.ability.h_x_mult end
    return ret
end

local get_h_dollars_ref = Card.get_h_dollars
function Card:get_h_dollars(...)
    local ret = get_h_dollars_ref(self, ...)
    if not self.debuff and doubling(self, "m_gold") then ret = ret + self.ability.h_dollars end
    return ret
end

local ability_table_ref = Card.generate_UIBox_ability_table
function Card:generate_UIBox_ability_table(...)
    if ABN.convulsion_tooltip or not convulsion_active() then
        return ability_table_ref(self, ...)
    end

    local restore = {}
    local function double(t, field)
        if t and t[field] then
            restore[#restore + 1] = { t, field, t[field] }
            t[field] = t[field] * 2
        end
    end

    for key, field in pairs({ m_bonus = "bonus", m_stone = "bonus", m_mult = "mult", m_glass = "Xmult",
        m_steel = "h_x_mult", m_gold = "h_dollars", m_lucky = "mult" }) do
        double(G.P_CENTERS[key].config, field)
    end
    double(G.P_CENTERS.m_lucky.config, "p_dollars")
    double(G.P_CENTERS.e_foil.config, "chips")
    double(G.P_CENTERS.e_holo.config, "mult")
    double(G.P_CENTERS.e_polychrome.config, "x_mult")
    double(G.P_CENTERS.e_negative.config, "card_limit")

    local fields = ({ m_bonus = { "bonus" }, m_stone = { "bonus" }, m_mult = { "mult" }, m_glass = { "x_mult" },
        m_steel = { "h_x_mult" }, m_gold = { "h_dollars" }, m_lucky = { "mult", "p_dollars" } })[self.config.center.key]
    for _, field in ipairs(fields or {}) do double(self.ability, field) end

    local glass = G.P_CENTERS.m_glass.config
    ABN.convulsion_glass = glass.Xmult or glass.x_mult

    ABN.convulsion_tooltip = true
    local results = { pcall(ability_table_ref, self, ...) }
    ABN.convulsion_tooltip = nil
    for i = #restore, 1, -1 do restore[i][1][restore[i][2]] = restore[i][3] end

    if not results[1] then error(results[2], 0) end
    return unpack(results, 2, 4)
end

local localize_ref = localize
function localize(args, ...)
    if ABN.convulsion_tooltip and type(args) == "table" and args.key == "m_glass" and args.vars then
        local vars = {}
        for k, v in pairs(args.vars) do vars[k] = v end
        vars[1] = ABN.convulsion_glass
        args.vars = vars
    end
    return localize_ref(args, ...)
end

SMODS.Voucher({
    key = "nature_convulsion",
    atlas = "AbandoniaVouchers",
    pos = { x = 5, y = 7 },
	abn_rarity = 2,
	
	requires = { "v_abn_nature_duality" },
	
    redeem = function(self, card)
        G.E_MANAGER:add_event(Event({ func = function()
            for _, area in ipairs({ G.jokers, G.consumeables, G.shop_jokers, G.pack_cards }) do
                for _, owned in ipairs(area and area.cards or {}) do ABN.convulse_edition(owned) end
            end
            for _, owned in ipairs(G.playing_cards or {}) do ABN.convulse_edition(owned) end
            return true
        end }))
    end,
	
	abn_artist_credits = {
		artist = "Mintteavee",
	},
})

SMODS.Voucher {
    key = "chronovore",
    atlas = "AbandoniaVouchers",
    pos = { x = 6, y = 6 },
    abn_rarity = 2,

    redeem = function(self, card)
        ABN.enable_overscoring("chronovore", 4, 1)
    end,
	
    abn_artist_credits = {
        artist = "Omicra",
    },
}

SMODS.Voucher {
    key = "temporal_antiquity",
    atlas = "AbandoniaVouchers",
    pos = { x = 7, y = 6 },
    abn_rarity = 2,

    redeem = function(self, card)
        ABN.enable_overscoring("temporal_antiquity", 2, 2)
    end,
	
    abn_artist_credits = {
        artist = "Omicra",
    },
}
local metalizing_gambler_create_card_ref = create_card
function create_card(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
  local ret = metalizing_gambler_create_card_ref(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)

  if _type ~= "Joker" or legendary or forced_key or _rarity == 4 then return ret end
  if not (ret and ret.ability and ret.ability.set == "Joker") then return ret end
  if not (G.GAME and G.GAME.used_vouchers and G.GAME.used_vouchers.v_abn_metalizing_gambler) then return ret end

  local voucher = SMODS.find_card("v_abn_metalizing_gambler")[1]
  if not voucher then return ret end

  if SMODS.pseudorandom_probability(voucher, "abn_metalizing_gambler", 1, voucher.ability.extra.odds, "abn_metalizing_gambler") then
    ret:remove()
    return metalizing_gambler_create_card_ref(_type, area, true, nil, skip_materialize, nil, nil, key_append)
  end

  G.E_MANAGER:add_event(Event({
    trigger = "after",
    delay = 0.5,
    func = function()
      if ret.area and not ret.removed then
        card_eval_status_text(ret, "extra", nil, nil, nil, {
          message = localize("k_nope_ex"),
          colour = G.C.SECONDARY_SET.Tarot,
        })
      end
      return true
    end,
  }))

  return ret
end

SMODS.Voucher({ 
  key = "metalizing_gambler",
  atlas = "MetalizingGambler",
  pos = { x = 0, y = 0 },
  abn_rarity = 3,

  config = { extra = { odds = 15 } },

  loc_vars = function(self, info_queue, card)
    local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, "abn_metalizing_gambler")
    return { vars = { numerator, denominator } }
  end,
  
  redeem = function(self, card)
	G.GAME.abn_MetallicVouchersEnabled = true
  end,

  abn_artist_credits = {
    artist = "Comykel",
  },
})