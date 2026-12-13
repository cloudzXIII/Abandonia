local VOUCHER_RARITY_ODDS = {
    [1] = 1,
    [2] = 1/2,
    [3] = 1/4,
    abn_SuperRare = 1/8,
    abn_ParalellRare = 1/12,
    [4] = 1/20,
}

local PER_ROW = 4
local ROWS = 2

---------------------------------------------------------------- shop odds
local get_current_pool_ref = get_current_pool
function get_current_pool(_type, _rarity, _legendary, _append, ...)
    local pool, pool_key = get_current_pool_ref(_type, _rarity, _legendary, _append, ...)
    if _type ~= "Voucher" or next(SMODS.find_mod("BetmmaVouchers")) then
        return pool, pool_key
    end

    local filtered, available = {}, 0
    for i, key in ipairs(pool) do
        local center = G.P_CENTERS[key]
        local odds = center and VOUCHER_RARITY_ODDS[center.abn_rarity or 1] or 1
        if key ~= "UNAVAILABLE" and (odds >= 1 or pseudorandom("abn_voucher_rarity_" .. key) < odds) then
            filtered[i] = key
            available = available + 1
        else
            filtered[i] = "UNAVAILABLE"
        end
    end

    local needed = G.GAME.starting_params.vouchers_in_shop + (G.GAME.modifiers.extra_vouchers or 0)
    if available < math.max(1, needed) then
        return pool, pool_key
    end
    return filtered, pool_key
end

local create_mod_badges_ref = SMODS.create_mod_badges
function SMODS.create_mod_badges(obj, badges, ...)
    if obj and obj.set == "Voucher" and not next(SMODS.find_mod("BetmmaVouchers")) then
        local rarity = obj.abn_rarity or 1
        badges[#badges + 1] = create_badge(SMODS.Rarity:get_rarity_badge(rarity), G.C.RARITY[rarity], nil, 1.2)
    end
    return create_mod_badges_ref(obj, badges, ...)
end

-- rarity cost
local VOUCHER_RARITY_COSTS = {
    [1] = 10,
    [2] = 12,
    [3] = 14,
    abn_SuperRare = 16,
    abn_ParallelRare = 18,
    [4] = 20,
}
local this_mod = SMODS.current_mod

local init_game_object_ref = Game.init_game_object
function Game:init_game_object(...)
    for _, center in ipairs(G.P_CENTER_POOLS.Voucher) do
        if center.abn_rarity or center.mod == this_mod then
            center.cost = VOUCHER_RARITY_COSTS[center.abn_rarity or 1] or center.cost
            if center.abn_rarity and next(SMODS.find_mod("BetmmaVouchers")) then
                center.config.rarity = type(center.abn_rarity) == "number" and center.abn_rarity or 3
            end
        end
    end
    return init_game_object_ref(self, ...)
end

----------------------------------------------
------------VOUCHER TAB----------------------

local function redeemed_voucher_groups()
    local groups, by_root = {}, {}
    for _, center in ipairs(G.P_CENTER_POOLS.Voucher) do
        if G.GAME.used_vouchers[center.key] then
            local root, seen = center, {}
            while root.requires and G.P_CENTERS[root.requires[1]] and not seen[root.key] do
                seen[root.key] = true
                root = G.P_CENTERS[root.requires[1]]
            end
            if not by_root[root.key] then
                by_root[root.key] = {}
                groups[#groups + 1] = by_root[root.key]
            end
            table.insert(by_root[root.key], center)
        end
    end
    return groups
end

G.FUNCS.abn_voucher_page = function(args)
    if not args or not args.cycle_config then return end
    local groups = redeemed_voucher_groups()
    local offset = (args.cycle_config.current_option - 1) * PER_ROW * ROWS
    local silent = false

    for i, area in ipairs(G.abn_voucher_areas) do
        for j = #area.cards, 1, -1 do
            local old = area:remove_card(area.cards[j])
            old:remove()
        end
        for _, center in ipairs(groups[offset + i] or {}) do
            local card = Card(area.T.x + area.T.w/2, area.T.y, G.CARD_W, G.CARD_H, nil, center,
                { bypass_discovery_center = true, bypass_discovery_ui = true, bypass_lock = true })
            card.ability.order = center.order
            card:start_materialize(nil, silent)
            silent = true
            area:emplace(card)
        end
    end
end

function G.UIDEF.used_vouchers()
    local groups = redeemed_voucher_groups()
    if #groups == 0 then
        return {n=G.UIT.ROOT, config={align = "cm", colour = G.C.CLEAR}, nodes={
            {n=G.UIT.O, config={object = DynaText({string = {localize('ph_no_vouchers')}, colours = {G.C.UI.TEXT_LIGHT}, bump = true, scale = 0.6})}}
        }}
    end

    local per_page = PER_ROW * ROWS
    local rows = {}
    G.abn_voucher_areas = {}
    for i = 1, math.min(#groups, per_page) do
        local area = CardArea(G.ROOM.T.x + 0.2*G.ROOM.T.w/2, G.ROOM.T.h, 1.33*G.CARD_W, 1.07*G.CARD_H,
            { card_limit = 2, type = 'voucher', highlight_limit = 0 })
        G.abn_voucher_areas[i] = area
        local r = math.ceil(i / PER_ROW)
        rows[r] = rows[r] or {n=G.UIT.R, config={align = "cm", padding = 0, no_fill = true}, nodes={}}
        table.insert(rows[r].nodes, {n=G.UIT.C, config={align = "cm", padding = 0, no_fill = true}, nodes={
            {n=G.UIT.O, config={object = area}}
        }})
    end
    G.FUNCS.abn_voucher_page({ cycle_config = { current_option = 1 } })

    local nodes = {
        {n=G.UIT.R, config={align = "cm"}, nodes={
            {n=G.UIT.O, config={object = DynaText({string = {localize('ph_vouchers_redeemed')}, colours = {G.C.UI.TEXT_LIGHT}, bump = true, scale = 0.6})}}
        }},
        {n=G.UIT.R, config={align = "cm", minh = 0.5}, nodes={}},
        {n=G.UIT.R, config={align = "cm", colour = G.C.BLACK, r = 1, padding = 0.15, emboss = 0.05}, nodes={
            {n=G.UIT.R, config={align = "cm"}, nodes=rows},
        }},
    }

    local pages = math.ceil(#groups / per_page)
    if pages > 1 then
        local options = {}
        for i = 1, pages do
            options[i] = localize('k_page') .. ' ' .. i .. '/' .. pages
        end
        nodes[#nodes + 1] = {n=G.UIT.R, config={align = "cm"}, nodes={
            create_option_cycle({ options = options, w = 4.5, cycle_shoulders = true, opt_callback = 'abn_voucher_page',
                current_option = 1, colour = G.C.RED, no_pips = true, focus_args = { snap_to = true, nav = 'wide' } })
        }}
    end

    return {n=G.UIT.ROOT, config={align = "cm", colour = G.C.CLEAR}, nodes=nodes}
end