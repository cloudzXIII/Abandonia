ABN = ABN or {}

local abn_mod_config = SMODS.current_mod.config or {}

ABN.hand_buffs = {
    m_bonus = { title = "EXTRA", colour = G.C.CHIPS,
        score = function(n) return { xchips = (1 + n) ^ 1.25 } end },
    m_mult = { title = "MULTI", colour = G.C.MULT,
        score = function(n) return { xmult = (1 + n) ^ 1.25 } end },
    m_wild = { title = "WILD", colour = mix_colours(G.C.RED, G.C.MONEY, 0.5),
        score = function(n, cards)
            local pool = { "m_bonus", "m_mult", "m_gold", "m_lucky", "m_glass", "m_steel", "m_stone" }
            return SMODS.merge_effects({
                ABN.hand_buffs[pseudorandom_element(pool, pseudoseed("abn_wild_buff"))].score(n, cards),
                ABN.hand_buffs[pseudorandom_element(pool, pseudoseed("abn_wild_buff"))].score(n, cards),
            })
        end },
    m_gold = { title = "GILDED", colour = G.C.MONEY,
        score = function(n) return { dollars = math.ceil((3 + n) ^ 1.1) } end },
    m_lucky = { title = "CHANCE", colour = G.C.GREEN,
        score = function(n)
            n = n + 1
            return {
                chips = pseudorandom("abn_chance", 1, math.floor(n ^ 2)),
                mult = pseudorandom("abn_chance", 1, math.floor(n ^ 2)),
                xchips = pseudorandom("abn_chance", 1, math.floor(n ^ 0.5)),
                xmult = pseudorandom("abn_chance", 1, math.floor(n ^ 0.5)),
            }
        end },
    m_glass = { title = "SHATTERED", colour = G.C.WHITE,
        score = function(n) return { emult = (n + 1) ^ 1.15 } end },
    m_steel = { title = "FORGED", colour = G.C.GREY,
        score = function(n) return { emult = (n + 3) ^ 1.05 } end },
    m_stone = { title = "CRACKED", colour = darken(G.C.GREY, 0.3),
        score = function(n) return { echips = 1 + ((n ^ 0.7) / 2) } end },
}

function ABN.add_hand_buff(key, title, colour, score)
    ABN.hand_buffs[key] = { title = title, colour = colour, score = score }
end

function ABN.get_hand_buff(key)
    if ABN.hand_buffs[key] then return ABN.hand_buffs[key] end
    local center = G.P_CENTERS[key]
    if not center or center.set ~= "Enhanced" then return nil end
    local custom = center.abn_hand_buff
    if custom then
        ABN.add_hand_buff(key, custom.title, custom.colour, custom.score)
    else
        ABN.add_hand_buff(key, "FAR-FLUNG", HEX("ABCDEF"), function(n)
            local ratio = (n + 4) / 5
            return {
                chips = pseudorandom("abn_far_flung", 1, n ^ 2),
                mult = pseudorandom("abn_far_flung", 1, n ^ 2),
                xchips = 1 + math.floor(pseudorandom("abn_far_flung") * ratio * 100) / 100,
                xmult = 1 + math.floor(pseudorandom("abn_far_flung") * ratio * 100) / 100,
                dollars = pseudorandom("abn_far_flung", 1, n),
            }
        end)
    end
    return ABN.hand_buffs[key]
end

ABN.vanilla_buff_keys = {
    m_bonus = true, m_mult = true, m_wild = true, m_gold = true,
    m_lucky = true, m_glass = true, m_steel = true, m_stone = true,
}

function ABN.unlock_hand_buffs(id, group)
    G.GAME.abn_buff_sources = G.GAME.abn_buff_sources or {}
    G.GAME.abn_buff_sources[id] = group
end

function ABN.lock_hand_buffs(id)
    if G.GAME.abn_buff_sources then G.GAME.abn_buff_sources[id] = nil end
end

function ABN.hand_buff_unlocked(key)
    local is_vanilla = ABN.vanilla_buff_keys[key]
    for _, group in pairs(G.GAME.abn_buff_sources or {}) do
        if group == "all" or (group == "vanilla" and is_vanilla) or (group == "modded" and not is_vanilla) then
            return true
        end
    end
    return false
end

function ABN.get_applied_buffs(cards)
    local counts = {}
    for _, card in ipairs(cards or {}) do
        for key in pairs(SMODS.get_enhancements(card)) do
            counts[key] = (counts[key] or 0) + 1
        end
    end
    for key, power in pairs(G.GAME.abn_buff_power or {}) do
        counts[key] = (counts[key] or 0) + power
    end

    local applied = {}
    for key, count in pairs(counts) do
        local power = count - ((G.GAME.abn_buff_requirement or 5) - 1)
        if power > 0 and ABN.hand_buff_unlocked(key) and ABN.get_hand_buff(key) then
            applied[#applied + 1] = { key = key, power = power }
        end
    end
    table.sort(applied, function(a, b) return a.key < b.key end)
    return applied
end

local function abn_show_buffs(applied)
    local str = ""
    for _, buff in ipairs(applied) do
        str = str .. " + " .. (buff.power > 1 and (buff.power .. "x") or "") .. ABN.hand_buffs[buff.key].title
    end
    local changed = str ~= G.GAME.abn_buff_text
    G.GAME.abn_buff_text = str
    local text = G.HUD and G.HUD:get_UIE_by_ID("abn_buff_text")
    if text and applied[1] then
        text.config.colour = ABN.hand_buffs[applied[1].key].colour
        if changed then text:juice_up() end
    end
end

local abn_update_hand_text_ref = update_hand_text
function update_hand_text(config, vals)
    abn_update_hand_text_ref(config, vals)
    if abn_mod_config.hand_buffs == false or not (G.hand and G.play) then return end
    local applied = ABN.get_applied_buffs(#G.hand.highlighted > 0 and G.hand.highlighted or G.play.cards)
    G.E_MANAGER:add_event(Event({
        trigger = "before",
        blockable = not config.immediate,
        delay = config.delay or 0.8,
        func = function()
            abn_show_buffs(applied)
            return true
        end,
    }))
end

local abn_calculate_context_ref = SMODS.calculate_context
function SMODS.calculate_context(context, ...)
    if abn_mod_config.hand_buffs ~= false and G.GAME then
        if context.before and context.full_hand then
            G.GAME.abn_applied_buffs = ABN.get_applied_buffs(context.full_hand)
        end
    end

    local ret = { abn_calculate_context_ref(context, ...) }

    if abn_mod_config.hand_buffs ~= false and G.GAME and context.final_scoring_step then
        for _, buff in ipairs(G.GAME.abn_applied_buffs or {}) do
            local effect = ABN.get_hand_buff(buff.key).score(buff.power, G.play.cards)
            if effect then SMODS.calculate_effect(effect, G.play.cards[1] or G.deck) end
        end
        G.GAME.abn_applied_buffs = nil
    end

    return unpack(ret)
end

local abn_buff_hud_ref = create_UIBox_HUD
function create_UIBox_HUD(...)
    local ret = abn_buff_hud_ref(...)
    G.GAME.abn_buff_text = G.GAME.abn_buff_text or ""

    local function find(node)
        if node.config and node.config.id == "hand_text_area" then return node end
        for _, child in ipairs(node.nodes or {}) do
            local found = find(child)
            if found then return found end
        end
    end

    local area = find(ret)
    if area and area.nodes and area.nodes[1] and area.nodes[1].nodes then
        table.insert(area.nodes[1].nodes, {
            n = G.UIT.R,
            config = { align = "cm", minh = 0.3 },
            nodes = {
                { n = G.UIT.T, config = { id = "abn_buff_text", ref_table = G.GAME, ref_value = "abn_buff_text",
                    scale = 0.3, colour = G.C.WHITE, shadow = true } },
            },
        })
    end
    return ret
end