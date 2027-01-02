SMODS.ConsumableType {
    key = "crepuscular",
    primary_colour = HEX("547799"),
    secondary_colour = HEX("547799"),
    text_colour = HEX("0f1725"),
    collection_rows = { 6, 6 },
    shop_rate = 4,
}

SMODS.UndiscoveredSprite {
    key = 'crepuscular',
    atlas = 'abn_AbandoniaUndiscovered',
    pos = { x = 3, y = 3 },
}

SMODS.Consumable {
    key = "sailboat",
    set = 'crepuscular',
    cost = 4,
    atlas = "AbandoniaCrepuscular",
    pos = { x = 7, y = 0 },
    config = { max_highlighted = 2, mod_conv = 'm_abn_ocean' },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.max_highlighted, localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv } } }
    end,
    abn_artist_credits = {
        artist = "SmoliconBoi",
    },
}

SMODS.Consumable {
    key = "stone_of_destiny",
    set = 'crepuscular',
    cost = 4,
    atlas = "AbandoniaCrepuscular",
    pos = { x = 2, y = 1 },
    config = { max_highlighted = 2, mod_conv = 'm_abn_kinship' },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.max_highlighted, localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv } } }
    end,
    abn_artist_credits = {
        artist = "SmoliconBoi",
    },
}

SMODS.Consumable {
    key = "life",
    set = 'crepuscular',
    cost = 4,
    atlas = "AbandoniaCrepuscular",
    pos = { x = 5, y = 1 },
    config = { max_highlighted = 1, mod_conv = 'm_abn_flypaper' },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.max_highlighted, localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv } } }
    end,
    use = function(self, card, area, copier)
        local target = G.hand.highlighted[1]
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                local new_card = SMODS.copy_card(target)
                new_card:set_ability(G.P_CENTERS[card.ability.mod_conv])
                return true
            end
        }))
    end,
    abn_artist_credits = {
        artist = "SmoliconBoi",
    },
}

SMODS.Consumable {
    key = "vassal",
    set = 'crepuscular',
    cost = 4,
    atlas = "AbandoniaCrepuscular",
    pos = { x = 3, y = 0 },
    config = { max_highlighted = 2, mod_conv = 'm_abn_discontinued' },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.max_highlighted, localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv } } }
    end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                for i = 1, #G.hand.highlighted do
                    local highlighted_card = G.hand.highlighted[i]
                    highlighted_card:set_ability(G.P_CENTERS[card.ability.mod_conv])
                    highlighted_card:juice_up()
                end
                return true
            end
        }))
    end,
    abn_artist_credits = {
        artist = "Vega",
    },
}

SMODS.Consumable {
    key = "serf",
    set = 'crepuscular',
    cost = 4,
    atlas = "AbandoniaCrepuscular",
    pos = { x = 4, y = 0 },
    config = { max_highlighted = 1, mod_conv = 'm_abn_plank', odds = 4, cards = 2, },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return {
            vars = {
                card.ability.max_highlighted,
                localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv },
                G.GAME.probabilities.normal,
                card.ability.odds,
                card.ability.cards
            }
        }
    end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                for i = 1, #G.hand.highlighted do
                    local highlighted_card = G.hand.highlighted[i]
                    highlighted_card:set_ability(G.P_CENTERS[card.ability.mod_conv])
                    highlighted_card:juice_up()
                end
                return true
            end
        }))

        if pseudorandom('serf') < G.GAME.probabilities.normal / card.ability.odds then
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    local cards_to_create = math.min(card.ability.cards,
                        G.consumeables.config.card_limit - #G.consumeables.cards)
                    for i = 1, cards_to_create do
                        local new_card = create_card('crepuscular', G.consumeables, nil, nil, nil, nil, nil, 'serf')
                        new_card:add_to_deck()
                        G.consumeables:emplace(new_card)
                    end
                    return true
                end
            }))
        end
    end,
    abn_artist_credits = {
        artist = "Vega",
    },
}

SMODS.Consumable {
    key = "mountebank",
    set = 'crepuscular',
    cost = 4,
    atlas = "AbandoniaCrepuscular",
    pos = { x = 5, y = 0 },
    config = { max_highlighted = 2, mod_conv = 'm_abn_papermache' },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.max_highlighted, localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv } } }
    end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                for i = 1, #G.hand.highlighted do
                    local highlighted_card = G.hand.highlighted[i]
                    highlighted_card:set_ability(G.P_CENTERS[card.ability.mod_conv])
                    highlighted_card:juice_up()
                end
                return true
            end
        }))
    end,
    abn_artist_credits = {
        artist = "Vega",
    },
}

SMODS.Consumable {
    key = "trollop",
    set = 'crepuscular',
    cost = 4,
    atlas = "AbandoniaCrepuscular",
    pos = { x = 6, y = 0 },
    config = { max_highlighted = 1, mod_conv = 'm_abn_honey' },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.max_highlighted, localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv } } }
    end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                for i = 1, #G.hand.highlighted do
                    local highlighted_card = G.hand.highlighted[i]
                    highlighted_card:set_ability(G.P_CENTERS[card.ability.mod_conv])
                    highlighted_card:juice_up()
                end
                return true
            end
        }))
    end,
    abn_artist_credits = {
        artist = "Vega",
    },
}

SMODS.Consumable {
    key = "below",
    set = 'crepuscular',
    cost = 4,
    atlas = "AbandoniaCrepuscular",
    pos = { x = 0, y = 2 },
    config = { max_highlighted = 1, mod_conv = 'm_abn_bramble' },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.max_highlighted, localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv } } }
    end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                for i = 1, #G.hand.highlighted do
                    local highlighted_card = G.hand.highlighted[i]
                    highlighted_card:set_ability(G.P_CENTERS[card.ability.mod_conv])
                    highlighted_card:juice_up()
                end
                return true
            end
        }))
    end,
    abn_artist_credits = {
        artist = "SmoliconBoi",
    },
}

SMODS.Consumable {
    key = "bathypelagic",
    set = 'crepuscular',
    cost = 4,
    atlas = "AbandoniaCrepuscular",
    pos = { x = 1, y = 2 },
    config = { max_highlighted = 3, mod_conv = 'm_abn_bubble' },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.max_highlighted, localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv } } }
    end,
    use = function(self, card, area, copier)
        local valid_suits = {}
        for k, v in pairs(SMODS.Suits) do
            if v.mod and v.mod.id then
                valid_suits[#valid_suits + 1] = k
            end
        end

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                for i = 1, #G.hand.highlighted do
                    local highlighted_card = G.hand.highlighted[i]

                    highlighted_card:set_ability(G.P_CENTERS[card.ability.mod_conv])

                    if #valid_suits > 0 then
                        local chosen_suit = pseudorandom_element(valid_suits, pseudoseed('bathypelagic'))
                        highlighted_card:change_suit(chosen_suit)
                    end

                    highlighted_card:juice_up()
                end
                return true
            end
        }))
    end,
    abn_artist_credits = {
        artist = "SmoliconBoi",
    },
}

SMODS.Consumable {
    key = "blacksmith",
    set = 'crepuscular',
    cost = 4,
    atlas = "AbandoniaCrepuscular",
    pos = { x = 1, y = 0 },
    config = { max_highlighted = 2, mod_conv = 'm_abn_kintsugi' },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.max_highlighted, localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv } } }
    end,
    abn_artist_credits = {
        artist = "Vega",
    },
}

SMODS.Consumable {
    key = "scholar",
    set = 'crepuscular',
    cost = 4,
    atlas = "AbandoniaCrepuscular",
    pos = { x = 2, y = 0 },
    config = { max_highlighted = 2, mod_conv = 'm_abn_mountain' },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.max_highlighted, localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv } } }
    end,
    use = function(self, card, area, copier)
        local targets = {}
        local planet_keys = {}
        for _, highlighted_card in ipairs(G.hand.highlighted) do
            targets[#targets + 1] = highlighted_card
            if not SMODS.has_no_rank(highlighted_card) then
                for _, planet_def in ipairs(ABN.rank_planets) do
                    if planet_def.rank == highlighted_card.base.value then
                        planet_keys[#planet_keys + 1] = "c_abn_" .. planet_def.key
                        break
                    end
                end
            end
        end

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                for _, target in ipairs(targets) do
                    target:set_ability(G.P_CENTERS[card.ability.mod_conv])
                    target:juice_up()
                end
                return true
            end
        }))

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                for _, planet_key in ipairs(planet_keys) do
                    if #G.consumeables.cards < G.consumeables.config.card_limit then
                        SMODS.add_card({ key = planet_key })
                    end
                end
                return true
            end
        }))
    end,
    abn_artist_credits = {
        artist = "Vega",
    },
}

SMODS.Consumable {
    key = "roysterer",
    set = 'crepuscular',
    cost = 4,
    atlas = "AbandoniaCrepuscular",
    pos = { x = 1, y = 1 },
    config = { max_highlighted = 1, mod_conv = 'm_abn_amplitude', extra = { odds = 4 } },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'abn_roysterer')
        return {
            vars = {
                card.ability.max_highlighted,
                localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv },
                numerator, denominator,
            }
        }
    end,
    use = function(self, card, area, copier)
        local targets = {}
        for _, highlighted_card in ipairs(G.hand.highlighted) do targets[#targets + 1] = highlighted_card end

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                for _, target in ipairs(targets) do
                    target:set_ability(G.P_CENTERS[card.ability.mod_conv])
                    target:juice_up()
                end
                return true
            end
        }))

        if #G.jokers.cards > 0 and SMODS.pseudorandom_probability(card, 'abn_roysterer', 1, card.ability.extra.odds, 'abn_roysterer') then
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.4,
                func = function()
                    local chosen_joker = pseudorandom_element(G.jokers.cards, pseudoseed('abn_roysterer_joker'))
                    chosen_joker.ability.extra_value = (chosen_joker.ability.extra_value or 0) + chosen_joker.sell_cost
                    chosen_joker:set_cost()
                    chosen_joker:juice_up(0.5, 0.5)
                    card_eval_status_text(chosen_joker, 'extra', nil, nil, nil,
                        { message = localize('k_val_up'), colour = G.C.MONEY })
                    return true
                end
            }))
        else
            card_eval_status_text(card, 'extra', nil, nil, nil, {
                message = localize('k_nope_ex'),
                colour = G.C.SECONDARY_SET.Tarot,
            })
        end
    end,
    abn_artist_credits = {
        artist = "Vega",
    },
}

SMODS.Consumable {
    key = "ignorance",
    set = 'crepuscular',
    cost = 4,
    atlas = "AbandoniaCrepuscular",
    pos = { x = 4, y = 2 },
    config = { max_highlighted = 1, mod_conv = 'm_abn_first_aid' },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.max_highlighted, localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv } } }
    end,
    use = function(self, card, area, copier)
        local targets = {}
        for _, highlighted_card in ipairs(G.hand.highlighted) do targets[#targets + 1] = highlighted_card end

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                for _, target in ipairs(targets) do
                    target:set_ability(G.P_CENTERS[card.ability.mod_conv])
                    target:juice_up()
                end
                return true
            end
        }))

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                local candidate_jokers = {}
                for _, joker in ipairs(G.jokers.cards) do
                    local available_stickers = {}
                    for sticker_key, sticker in pairs(SMODS.Stickers) do
                        if sticker.mod and not joker.ability[sticker_key] then
                            available_stickers[#available_stickers + 1] = sticker_key
                        end
                    end
                    if #available_stickers > 0 then
                        table.sort(available_stickers)
                        candidate_jokers[#candidate_jokers + 1] = { joker = joker, stickers = available_stickers }
                    end
                end

                if #candidate_jokers > 0 then
                    local chosen = pseudorandom_element(candidate_jokers, pseudoseed('abn_ignorance'))
                    local sticker_key = pseudorandom_element(chosen.stickers, pseudoseed('abn_ignorance_sticker'))
                    SMODS.Stickers[sticker_key]:apply(chosen.joker, true)
                    chosen.joker:juice_up(0.5, 0.5)
                end
                return true
            end
        }))
    end,
    abn_artist_credits = {
        artist = "Camostar",
    },
}


SMODS.Consumable {
    key = "weakness",
    set = 'crepuscular',
    cost = 4,
    atlas = "AbandoniaCrepuscular",
    pos = { x = 3, y = 1 },
    config = { max_highlighted = 2, mod_conv = 'm_abn_flux', extra = { dec = 1 } },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.max_highlighted, localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv }, card.ability.extra.dec } }
    end,
    use = function(self, card, area, copier)
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        for i = 1, #G.hand.highlighted do
            local percent = 1.15 - (i - 0.999) / (#G.hand.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.hand.highlighted[i]:flip()
                    play_sound('card1', percent)
                    G.hand.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.hand.highlighted do
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.1,
                func = function()
                    assert(SMODS.modify_rank(G.hand.highlighted[i], -card.ability.extra.dec))
                    G.hand.highlighted[i]:set_ability(G.P_CENTERS[card.ability.mod_conv])
                    return true
                end
            }))
        end
        for i = 1, #G.hand.highlighted do
            local percent = 0.85 + (i - 0.999) / (#G.hand.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.hand.highlighted[i]:flip()
                    play_sound('tarot2', percent, 0.6)
                    G.hand.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
        delay(0.5)
    end,
    abn_artist_credits = {
        artist = "Lizzy",
    },
}

SMODS.Consumable {
    key = "executioner",
    set = 'crepuscular',
    cost = 4,
    atlas = "AbandoniaCrepuscular",
    pos = { x = 4, y = 1 },
    config = { max_highlighted = 2, min_highlighted = 2 },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.max_highlighted } }
    end,
    use = function(self, card, area, copier)
        local mult_to_add = 0
        local leftmost = G.hand.highlighted[1]
        for i = 1, #G.hand.highlighted do
            if G.hand.highlighted[i].T.x < leftmost.T.x then
                leftmost = G.hand.highlighted[i]
                mult_to_add = leftmost:get_id()
                SMODS.destroy_cards(leftmost)
            end
        end
        for i = 1, #G.hand.highlighted do
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.1,
                func = function()
                    G.hand.highlighted[i].ability.perma_mult = G.hand.highlighted[i].ability.perma_mult + mult_to_add
                    return true
                end
            }))
        end
        for i = 1, #G.hand.highlighted do
            local percent = 0.85 + (i - 0.999) / (#G.hand.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    play_sound('tarot2', percent, 0.6)
                    if G.hand.highlighted[i] then
                        G.hand.highlighted[i]:juice_up(0.3, 0.3)
                    end
                    return true
                end
            }))
        end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
        delay(0.5)
    end,
    abn_artist_credits = {
        artist = "Vega",
    },
}


SMODS.Consumable {
    key = "angel",
    set = 'crepuscular',
    cost = 4,
    atlas = "AbandoniaCrepuscular",
    pos = { x = 7, y = 1 },
    config = { max_highlighted = 1, mod_conv = 'm_abn_reinforcement' },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.max_highlighted, localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv } } }
    end,
    abn_artist_credits = {
        artist = "Vega",
    },
}


SMODS.Consumable {
    key = "photic",
    set = 'crepuscular',
    cost = 4,
    atlas = "AbandoniaCrepuscular",
    pos = { x = 2, y = 2 },
    config = { max_highlighted = 3, mod_conv = 'm_abn_wallpaper'},

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = { card.ability.max_highlighted, localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv } } }
    end,
    use = function(self, card, area, copier)
        local modded_suits = {}
        for k, v in pairs(SMODS.Suits) do
            if v.mod then
                modded_suits[#modded_suits+1] = v.key
            end
        end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                play_sound('tarot1')
                card:juice_up(0.3, 0.5)
                return true
            end
        }))
        for i = 1, #G.hand.highlighted do
            local percent = 1.15 - (i - 0.999) / (#G.hand.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.hand.highlighted[i]:flip()
                    play_sound('card1', percent)
                    G.hand.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #G.hand.highlighted do
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.1,
                func = function()
                    assert(SMODS.change_base(G.hand.highlighted[i], pseudorandom_element(modded_suits, pseudoseed("abn_photic")),nil, true))
                    G.hand.highlighted[i]:set_ability(G.P_CENTERS[card.ability.mod_conv])
                    return true
                end
            }))
        end
        for i = 1, #G.hand.highlighted do
            local percent = 0.85 + (i - 0.999) / (#G.hand.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    G.hand.highlighted[i]:flip()
                    play_sound('tarot2', percent, 0.6)
                    G.hand.highlighted[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
        delay(0.5)
    end,
    abn_artist_credits = {
        artist = "Lizzy",
    },
}
