Abandonia = SMODS.current_mod

local function five_unique(cards, getter)
    if #cards ~= 5 then return false end
    local seen = {}
    for _, c in ipairs(cards) do
        local v = getter(c)
        if not v or seen[v] then return false end
        seen[v] = true
    end
    return true
end

local function copy_into(c, src)
    c[1], c[2], c[3], c[4] = src[1], src[2], src[3], src[4] or 1
end

local function get_stamp(c)
    if not c.ability then return nil end
    for key, obj in pairs(SMODS.Stickers) do
        if obj.set == "stamp" and c.ability[key] then return key end
    end
    return nil
end

local RAINBOW = {
    { 0.95, 0.30, 0.30 }, { 1.00, 0.65, 0.20 }, { 1.00, 0.90, 0.30 }, { 0.40, 0.85, 0.40 },
    { 0.30, 0.85, 0.95 }, { 0.40, 0.50, 1.00 }, { 0.70, 0.40, 0.95 }, { 1.00, 0.45, 0.75 },
}


Abandonia.Underhands = {
    abn_uh_starlight = {
        name = "Starlight",
        priority = 1,
        paint = function(c) copy_into(c, G.C.GOLD) end,
        x_mult = 1.10, x_chips = 1.10,
        l_mult = 0.05, l_chips = 0.05,
        check_hand = function(cards)
            if #cards ~= 5 then return false end
            for _, c in ipairs(cards) do
                if not ABN.is_light(c) then return false end
            end
            return true
        end,
    },
    abn_uh_darksky = {
        name = "Darksky",
        priority = 1,
        paint = function(c) copy_into(c, G.C.PURPLE) end,
        x_mult = 1.10, x_chips = 1.10,
        l_mult = 0.05, l_chips = 0.05,
        check_hand = function(cards)
            if #cards ~= 5 then return false end
            for _, c in ipairs(cards) do
                if not ABN.is_dark(c) then return false end
            end
            return true
        end,
    },

    abn_uh_humble = {
        name = "Humble",
        priority = 1,
        paint = function(c) copy_into(c, G.C.BLUE) end,
        x_mult = 1.10, x_chips = 1.10,
        l_mult = 0.05, l_chips = 0.05,
        check_hand = function(cards)
            if #cards ~= 5 then return false end
            for _, c in ipairs(cards) do
                if not (c.base and c.base.nominal < 6) then return false end
            end
            return true
        end,
    },

    abn_uh_lofty = {
        name = "Lofty",
        priority = 1,
        paint = function(c) copy_into(c, G.C.RED) end,
        x_mult = 1.10, x_chips = 1.10,
        l_mult = 0.05, l_chips = 0.05,
        check_hand = function(cards)
            if #cards ~= 5 then return false end
            for _, c in ipairs(cards) do
                if not (c.base and c.base.nominal >= 7) then return false end
            end
            return true
        end,
    },

    abn_uh_augmentation = {
        name = "Augmentation",
        priority = 2,
        paint = function(c, i)
            local col = RAINBOW[(i - 1) % #RAINBOW + 1]
            c[1], c[2], c[3], c[4] = col[1], col[2], col[3], 1
        end,
        x_mult = 1.15, x_chips = 1.15,
        l_mult = 0.05, l_chips = 0.05,
        check_hand = function(cards)
            return five_unique(cards, function(c)
                local key = c.config and c.config.center_key
                if not key or key == "c_base" then return nil end
                return key
            end)
        end,
    },

    abn_uh_instefication = {
        name = "Instefication",
        priority = 2,
        paint = function(c, i, t)
            local p = t * 2 - i * 0.6
            c[1] = 0.65 + 0.35 * math.sin(p)
            c[2] = 0.65 + 0.35 * math.sin(p + 2.1)
            c[3] = 0.65 + 0.35 * math.sin(p + 4.2)
            c[4] = 1
        end,
        x_mult = 1.15, x_chips = 1.15,
        l_mult = 0.05, l_chips = 0.05,
        check_hand = function(cards)
            return five_unique(cards, function(c) return c.seal end)
        end,
    },

    abn_uh_incrementation = {
        name = "Incrementation",
        priority = 2,
        paint = function(c, i, t)
            local k = 0.5 + 0.5 * math.sin(t * 3 - i * 0.7) 
            c[1] = 0.45 + 0.55 * k
            c[2] = 0.75 + 0.25 * k
            c[3] = 1
            c[4] = 1
        end,
        x_mult = 1.15, x_chips = 1.15,
        l_mult = 0.05, l_chips = 0.05,
        check_hand = function(cards)
            return five_unique(cards, function(c)
                return c.edition and (c.edition.key or c.edition.type)
            end)
        end,
    },

    abn_uh_circumnavigation = {
        name = "Circumnavigation",
        priority = 2,
        paint = function(c, i, t)
            local k = 0.5 + 0.5 * math.sin(t * 2 + i * 0.8)
            c[1] = 0.25 + 0.2 * k
            c[2] = 0.60 + 0.30 * k
            c[3] = 0.85 + 0.15 * k
            c[4] = 1
        end,
        x_mult = 1.15, x_chips = 1.15,
        l_mult = 0.05, l_chips = 0.05,
        check_hand = function(cards)
            -- cards with no stamp return nil, which five_unique rejects
            return five_unique(cards, get_stamp)
        end,
    },
	
	    abn_uh_cliptomania = {
        name = "Cliptomania",
        priority = 2,
        paint = function(c, i, t)
            local k = 0.5 + 0.5 * math.sin(t * 2.5 - i * 0.7)
            c[1] = 0.35 + 0.20 * k
            c[2] = 0.30 + 0.55 * k
            c[3] = 0.82 - 0.50 * k
            c[4] = 1
        end,
        x_mult = 1.15, x_chips = 1.15,
        l_mult = 0.05, l_chips = 0.05,
        check_hand = function(cards)
            if not (PB_UTIL and PB_UTIL.has_paperclip) then return false end
            return five_unique(cards, function(c)
                return PB_UTIL.has_paperclip(c) or nil
            end)
        end,
    },

    abn_uh_bastard = {
        name = "Bastard",
        priority = 3,
        paint = function(c, i)
            if i % 2 == 1 then
                c[1], c[2], c[3], c[4] = 0.15, 0.45, 1.00, 1
            else
                c[1], c[2], c[3], c[4] = 0.95, 0.15, 0.15, 1
            end
        end,
        x_mult = 1.15, x_chips = 1.15,
        l_mult = 0.05, l_chips = 0.05,
        check_hand = function(cards)
            return five_unique(cards, function(c)
                return c.ability and c.ability.abn_counter and c.ability.abn_counter.key
            end)
        end,
    },

    abn_uh_psychosphere = {
        name = "Psychosphere",
        priority = 4,
        paint = function(c, i, t)
            local glare = math.max(0, math.sin(t * 2.5 - i * math.pi / 4)) ^ 6
            local depth = 0.5 + 0.5 * math.sin(t * 1.2 - i * math.pi / 4)
            c[1] = 1
            c[2] = (0.30 + 0.20 * depth) * (1 - glare) + 0.96 * glare
            c[3] = (0.66 + 0.16 * depth) * (1 - glare) + 0.99 * glare
            c[4] = 1
        end,
        x_mult = 1.15, x_chips = 1.15,
        l_mult = 0.05, l_chips = 0.05,
        check_hand = function(cards)
            return five_unique(cards, function(c)
                if not c.ability then return nil end
                for key, obj in pairs(SMODS.Stickers) do
                    if obj.set == "aura" and c.ability[key] then return key end
                end
                return nil
            end)
        end,
    },

    abn_uh_abhorrent = {
        name = "Abhorrent",
        priority = 5,
        paint = function(c, i, t)
            local a = math.max(0, math.sin(t * 2.2 - i * math.pi / 4)) ^ 10
            local b = math.max(0, math.sin(t * 3.7 + i * math.pi / 2)) ^ 16
            local glint = math.min(1, a + 0.6 * b)
            c[1] = 0.05 + 0.70 * glint
            c[2] = 0.04 + 0.64 * glint
            c[3] = 0.07 + 0.83 * glint
            c[4] = 1
        end,
        x_mult = 1.15, x_chips = 1.15,
        l_mult = 0.05, l_chips = 0.05,
        check_hand = function(cards)
            return five_unique(cards, function(c)
                local center = c.config and c.config.center
                return center and center.returnia_pernicious and center.key or nil
            end)
        end,
    },
}

local igo = Game.init_game_object
function Game:init_game_object(...)
    local ret = igo(self, ...)
    ret.abn_underhands = ret.abn_underhands or {}
    for key in pairs(Abandonia.Underhands) do
        ret.abn_underhands[key] = ret.abn_underhands[key] or { level = 1 }
    end
    return ret
end

function Abandonia.get_underhands(cards)
    if not G.GAME or not G.GAME.abn_underhands_unlocked then return {} end
    local found = {}
    for key, uh in pairs(Abandonia.Underhands) do
        if uh.check_hand(cards) then found[#found + 1] = key end
    end
    table.sort(found, function(a, b)
        local pa = Abandonia.Underhands[a].priority or 0
        local pb = Abandonia.Underhands[b].priority or 0
        if pa ~= pb then return pa > pb end
        return a < b 
    end)
    for i = #found, (G.GAME.abn_underhand_limit or 1) + 1, -1 do
        found[i] = nil
    end
    return found
end

function Abandonia.get_underhand(cards)
    return Abandonia.get_underhands(cards)[1]
end

function Abandonia.get_uh_colours()
    if not G.C.ABN_UH_LIST then
        G.C.ABN_UH_LIST = {}
        for i = 1, 8 do G.C.ABN_UH_LIST[i] = { 1, 1, 1, 1 } end
    end
    return G.C.ABN_UH_LIST
end

local old_get_hand_info = G.FUNCS.get_poker_hand_info
function G.FUNCS.get_poker_hand_info(_cards)
    local text, loc_disp_text, poker_hands, scoring_hand, disp_text = old_get_hand_info(_cards)
    local hand = G.GAME.current_round.current_hand
    if not hand then return text, loc_disp_text, poker_hands, scoring_hand, disp_text end

    local keys = Abandonia.get_underhands(_cards)
    hand.abn_underhand_list = keys
    hand.abn_underhand = keys[1]

    local names = {}
    for i, key in ipairs(keys) do names[i] = Abandonia.Underhands[key].name end
    hand.abn_underhand_text = table.concat(names, " + ")
    return text, loc_disp_text, poker_hands, scoring_hand, disp_text
end

G.FUNCS.abn_uh_UI_set = function(e)
    local hand = G.GAME.current_round.current_hand
    if not hand then return end
    local keys = hand.abn_underhand_list
    if keys and #keys > 0 then
        local t = G.TIMERS and G.TIMERS.REAL or 0
        local uh = Abandonia.Underhands[keys[math.floor(t / 1.5) % #keys + 1]]
        if uh and uh.paint then
            for i, c in ipairs(Abandonia.get_uh_colours()) do uh.paint(c, i, t) end
        end
    end
    e.config.object:update_text()
end

local evaluate_round_ref = G.FUNCS.evaluate_round
function G.FUNCS.evaluate_round()
    evaluate_round_ref()
    local hand = G.GAME.current_round.current_hand
    if hand then
        hand.abn_underhand = nil
        hand.abn_underhand_list = nil
        hand.abn_underhand_text = ""
    end
end


function Abandonia.get_underhand_value(original, value_type)
    local hand = G.GAME.current_round.current_hand
    local value = original

    for _, key in ipairs(hand and hand.abn_underhand_list or {}) do
        local uh = Abandonia.Underhands[key]
        local state = G.GAME.abn_underhands and G.GAME.abn_underhands[key]
        local lvl = (state and state.level or 1) - 1

        if value_type == "mult" then
            value = value * (uh.x_mult + uh.l_mult * lvl)
        elseif value_type == "chips" then
            value = value * (uh.x_chips + uh.l_chips * lvl)
        end
    end
    return value
end