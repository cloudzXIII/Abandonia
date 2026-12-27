SMODS.Joker {
    key = 'littlesamu',
    rarity = 3,
    atlas = 'AbandoniaTeamJokers',
    pos = { x = 9, y = 0 },
    cost = 6,
    discovered = false,
    blueprint_compat = true,

    config = { extra = { uses = 1, uses_add = 1 } },

    abn_use_config = { colour = G.C.ORANGE, text = "USE" },

    abn_get_samu = function(self, card)
        if not (G.jokers and G.jokers.highlighted) then return end

        local selected = {}
        for _, joker in ipairs(G.jokers.highlighted) do
            if joker ~= card then selected[#selected + 1] = joker end
        end
        if #selected ~= 1 then return end

        local pool = G.P_CENTER_POOLS.Joker
        for i, center in ipairs(pool) do
            if center.key == selected[1].config.center_key then
                local n = i + 1
                while pool[n] and (pool[n].no_collection or pool[n].no_doe) do
                    n = n + 1
                end
                return selected[1], pool[n]
            end
        end
    end,

    loc_vars = function(self, info_queue, card)
        local _, next_center = self:abn_get_samu(card)
        local next_name = "None"
        if next_center then
            next_name = localize { type = 'name_text', set = 'Joker', key = next_center.key }
            if next_center.key ~= self.key then
                info_queue[#info_queue + 1] = next_center
            end
        end
        return { vars = { card.ability.extra.uses, card.ability.extra.uses_add, next_name } }
    end,


    can_use = function(self, card)
        local target, next_center = self:abn_get_samu(card)
        return target ~= nil and next_center ~= nil
            and card.ability.extra.uses > 0
            and not card.abn_transforming
            and not card.debuff
            and G.STATE ~= G.STATES.HAND_PLAYED
            and G.STATE ~= G.STATES.DRAW_TO_HAND
    end,

    use = function(self, card)
        local target, next_center = self:abn_get_samu(card)
        if not (target and next_center) then return end

        card.ability.extra.uses = card.ability.extra.uses - 1
        card.abn_transforming = true

        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                target:flip()
                play_sound('card1')
                return true
            end,
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.5,
            func = function()
                target:set_ability(next_center)
                return true
            end,
        }))
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.4,
            func = function()
                target:flip()
                target:juice_up(0.3, 0.3)
                play_sound('tarot2', 1, 0.6)
                G.jokers:unhighlight_all()
                card.abn_transforming = nil
                return true
            end,
        }))
    end,

    calculate = function(self, card, context)
        if context.open_booster and context.booster and context.booster.kind == 'Arcana' then
            G.E_MANAGER:add_event(Event({
                blocking = false,
                blockable = false,
                func = function()
                    if not (G.pack_cards and G.pack_cards.cards and G.pack_cards.cards[1]) then
                        return false
                    end
                    local extra_card = SMODS.create_card({
                        set = 'Consumeables',
                        area = G.pack_cards,
                        key_append = 'abn_littlesamu',
                    })
                    G.pack_cards:emplace(extra_card)
                    return true
                end,
            }))
            return {
                message = "+1",
                colour = G.C.SECONDARY_SET.Tarot,
            }
        end

        if context.end_of_round and context.main_eval and not context.game_over and not context.blueprint and G.GAME.blind.boss then
            card.ability.extra.uses = card.ability.extra.uses + card.ability.extra.uses_add
            return {
                message = localize('k_upgrade_ex'),
            }
        end
    end,

    abn_artist_credits = {
        artist = "Comykel",
    },
}