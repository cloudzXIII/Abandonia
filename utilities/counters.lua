ABN = ABN or {}


ABN.Counters = {
    mult = { label = "MULT", colour = HEX("ed1c24"), cap = 99, amount = 1,
        score = function(card, num) card:abn_tick_counter(-1) return { mult = num } end,
        text = { "Gives {C:mult}+#1#{} Mult", "per counter" } },
    chip = { label = "CHIP", colour = HEX("1e90ff"), cap = 99, amount = 10,
        score = function(card, num) card:abn_tick_counter(-1) return { chips = 10 * num } end,
        text = { "Gives {C:chips}+#1#{} Chips", "per counter" } },
    xmult = { label = "XMULT", colour = HEX("a3142b"), cap = 99, amount = 0.1,
        score = function(card, num) card:abn_tick_counter(-1) return { xmult = 1 + 0.1 * num } end,
        text = { "Gives {X:mult,C:white}X#1#{} Mult", "per counter" } },
    xchips = { label = "XCHIP", name = "XChips", colour = HEX("0b2a85"), cap = 99, amount = 0.1,
        score = function(card, num) card:abn_tick_counter(-1) return { xchips = 1 + 0.1 * num } end,
        text = { "Gives {X:chips,C:white}X#1#{} Chips", "per counter" } },
    ascension = { label = "ASC", name = "Ascension Power", colour = HEX("eac058"), cap = 99, amount = 0.25,
        score = function(card, num) card:abn_tick_counter(-1) return { plus_asc = 0.25 * num } end,
        text = { "Gives {C:gold}+#1#{} Ascension Power", "per counter" } },
    modulate = { label = "MOD", name = "Modulate", colour = HEX("8f3fd9"), cap = 99, amount = 0.3,
        score = function(card, num) card:abn_tick_counter(-1) return { modulate = 0.3 * num } end,
        text = { "Gives {C:abn_modulate}+#1#{} Modulate", "per counter" } },
    amp = { label = "AMP", name = "Amperage", colour = HEX("ff77a8"), cap = 99, amount = 0.3,
        score = function(card, num) card:abn_tick_counter(-1) return { amp = 0.3 * num } end,
        text = { "Gives {C:abn_amperage}+#1#{} Amperage", "per counter" } },
    minus_xchips = { label = "-XCHIP", name = "-XChips", colour = HEX("b35400"), cap = 9, amount = 0.1,
        score = function(card, num) card:abn_tick_counter(-1) return { xchips = 1 - 0.1 * num } end,
        text = { "Lose {X:chips,C:white}X#1#{} Chips", "per counter" } },
    minus_xmult = { label = "-XMULT", name = "-XMult", colour = HEX("14532d"), cap = 9, amount = 0.1,
        score = function(card, num) card:abn_tick_counter(-1) return { xmult = 1 - 0.1 * num } end,
        text = { "Lose {X:mult,C:white}X#1#{} Mult", "per counter" } },
    brown = { label = "BRWN", colour = HEX("6b3f1d"), cap = 9, amount = 1,
        -- playing card: mark every scoring card of its suit, itself included
        score = function(card, num, context)
            if card.ability.set == "Joker" then return end
            card.abn_doomed = true
            if not SMODS.has_no_suit(card) then
                for _, other in ipairs(context.scoring_hand) do
                    if other:is_suit(card.base.suit, true) then other.abn_doomed = true end
                end
            end
            card:abn_tick_counter(-1)
        end,
        -- Joker: destroy every Joker of its rarity after scoring, itself included
        after = function(card, num)
            if card.ability.set ~= "Joker" or card.debuff or card.getting_sliced then return end
            local targets = {}
            for _, other in ipairs(G.jokers.cards) do
                if other.config.center.rarity == card.config.center.rarity then targets[#targets + 1] = other end
            end
            card:abn_tick_counter(-1)
            SMODS.destroy_cards(targets) -- Eternal Jokers survive
        end,
        text = { "After scoring {C:mult}destroy{} all", "scoring cards of this suit", "or jokers of this rarity" } },
    silver = { label = "SLVR", colour = HEX("9aa6b2"), cap = 9, amount = 1,
        after = function(card, num)
            card:abn_tick_counter(-1)
            ABN.refresh_silver()
        end,
        text = { "Debuffs all cards of this suit", "or Jokers of this rarity", "Ticks down after each hand" } },
    money = { label = "CASH", colour = HEX("e0a100"), cap = 9, amount = 1,
        score = function(card, num) card:abn_tick_counter(-1) return { dollars = num } end,
        text = { "Earn {C:money}$#1#{}", "per counter" } },
    investment = { label = "INVEST", colour = HEX("8a6d1d"), cap = 9, amount = 1,
        on_add = function(card, amount) ease_dollars(-amount) end,
        score = function(card, num) card:abn_tick_counter(-1) return { dollars = num } end,
        text = { "Costs {C:money}$#1#{} per counter added", "Earn {C:money}$#1#{} per counter" } },
    retrigger = { label = "AGAIN", colour = HEX("ff7a1a"), cap = 9, amount = 1,
        text = { "Retrigger {C:attention}#1#{} time", "per counter" } },
    debt = { label = "DEBT", colour = HEX("7b4fa8"), cap = 9, amount = 1,
        score = function(card, num) card:abn_tick_counter(-1) return { dollars = -num } end,
        text = { "Lose {C:money}$#1#{}", "per counter" } },
    poison = { label = "PSN", colour = HEX("3f9b45"), cap = 9, amount = 5,
        score = function(card, num)
            card:abn_tick_counter(-1)
            return { x_chips = 1 - 0.05 * num, xmult = 1 - 0.05 * num }
        end,
        text = { "Lose {C:attention}#1#%{} of Chips", "and Mult per counter" } },
    stun = { label = "STUN", colour = HEX("7d8285"), cap = 99, amount = 1, debuff = true,
        after = function(card, num) card:abn_tick_counter(-1) end,
        text = { "Debuffed", "Ticks down after each hand" } },
    frost = { label = "FRST", colour = HEX("4fc3d9"), cap = 10, amount = 50,
        score = function(card, num) card:abn_tick_counter(-1) end,
        text = { "Scoring is cut by", "{C:attention}#1#%{}" } },
    burn = { label = "BURN", colour = HEX("c4500f"), cap = 99, amount = 10,
        score = function(card, num)
            if not SMODS.pseudorandom_probability(card, "abn_burn", num, 10) then
                card:abn_tick_counter(1)
            elseif card.ability.set == "Joker" then
                SMODS.destroy_cards(card)
            else
                card.abn_doomed = true
            end
        end,
        text = { "{C:green}1 in #1#{} chance per counter", "to be destroyed", "Ticks {C:attention}up{}" } },
    paralysis = { label = "PARA", colour = HEX("c9c21a"), cap = 10, amount = 10,
        before = function(card, num)
            if SMODS.pseudorandom_probability(card, "abn_paralysis", num, 10) then
                SMODS.debuff_card(card, true, "abn_paralysis")
                card_eval_status_text(card, "extra", nil, nil, nil, { message = "Paralyzed!", colour = G.C.MONEY })
            end
        end,
        after = function(card, num)
            SMODS.debuff_card(card, false, "abn_paralysis")
            card:abn_tick_counter(-1)
        end,
        text = { "{C:green}1 in #1#{} chance per counter", "to be debuffed for a hand" } },
    sleep = { label = "SLP", colour = HEX("2b2f5c"), cap = 10, amount = 1, debuff = true,
        after = function(card, num)
            if SMODS.pseudorandom_probability(card, "abn_sleep", 1, num) then
                card:abn_remove_counter()
            else
                card:abn_tick_counter(-1)
            end
        end,
        text = { "Debuffed", "{C:green}1 in (counters){} chance to wake", "after each hand" } },
    drowsy = { label = "DRWS", colour = HEX("8f8fc4"), cap = 10, amount = 10,
        score = function(card, num)
            if SMODS.pseudorandom_probability(card, "abn_drowsy", num, 10) then
                card:abn_add_counter("sleep", num)
            else
                card:abn_tick_counter(1)
            end
        end,
        text = { "{C:green}1 in #1#{} chance per counter", "to turn into Sleep", "Ticks {C:attention}up{}" } },
}


function ABN.refresh_silver()
    if not (G.playing_cards and G.jokers) then return end
    local suits, rarities = {}, {}
    for _, card in ipairs(G.playing_cards) do
        if card.ability.abn_counter and card.ability.abn_counter.key == "silver" and not SMODS.has_no_suit(card) then
            suits[card.base.suit] = true
        end
    end
    for _, card in ipairs(G.jokers.cards) do
        if card.ability.abn_counter and card.ability.abn_counter.key == "silver" then
            rarities[card.config.center.rarity] = true
        end
    end

    local function set_debuff(card, hit)
        hit = hit or (card.ability.abn_counter and card.ability.abn_counter.key == "silver") or nil
        if (card.ability.debuff_sources or {}).abn_silver ~= hit then
            SMODS.debuff_card(card, hit, "abn_silver")
        end
    end
    for _, card in ipairs(G.playing_cards) do
        local hit
        for suit in pairs(suits) do
            if card:is_suit(suit, true) then hit = true end
        end
        set_debuff(card, hit)
    end
    for _, card in ipairs(G.jokers.cards) do
        set_debuff(card, rarities[card.config.center.rarity])
    end
end

-- a destroyed or sold silver card must let go of the others
local remove_ref = Card.remove
function Card:remove(...)
    local silver = self.ability and self.ability.abn_counter and self.ability.abn_counter.key == "silver"
    local ret = remove_ref(self, ...)
    if silver and G.STAGE == G.STAGES.RUN then
        G.E_MANAGER:add_event(Event({ func = function() ABN.refresh_silver() return true end }))
    end
    return ret
end

local function show_count(card)
    local counter = card.ability.abn_counter
    local num = counter.num
    G.E_MANAGER:add_event(Event({ func = function()
        counter.shown = num
        card:juice_up()
        return true
    end }))
end

function Card:abn_add_counter(key, amount)
    local def = assert(ABN.Counters[key], "unknown counter: " .. tostring(key))
    amount = amount or 1
    if not self.ability.abn_counter or self.ability.abn_counter.key ~= key then
        self:abn_remove_counter()
        self.ability.abn_counter = { key = key, num = 0, shown = 0 }
    end
    self.ability.abn_counter.num = math.min(self.ability.abn_counter.num + amount, def.cap)
    show_count(self)
    if def.debuff then SMODS.debuff_card(self, true, "abn_counter") end
    if def.on_add then def.on_add(self, amount) end
    if key == "silver" then ABN.refresh_silver() end
    SMODS.calculate_context({ abn_counter_added = true, other_card = self, counter = key, amount = amount })
end

function Card:abn_tick_counter(amount)
    if not self.ability.abn_counter then return end
    local def = ABN.Counters[self.ability.abn_counter.key]
    self.ability.abn_counter.num = math.min(self.ability.abn_counter.num + amount, def.cap)
    if self.ability.abn_counter.num <= 0 then
        self:abn_remove_counter()
    else
        show_count(self)
    end
end

function Card:abn_remove_counter()
    if not self.ability.abn_counter then return end
    local key, amount = self.ability.abn_counter.key, self.ability.abn_counter.num
    self.ability.abn_counter = nil
    if ABN.Counters[key].debuff then SMODS.debuff_card(self, false, "abn_counter") end
    if key == "paralysis" then SMODS.debuff_card(self, false, "abn_paralysis") end
    if key == "silver" then ABN.refresh_silver() end
    SMODS.calculate_context({ abn_counter_removed = true, other_card = self, counter = key, amount = amount })
end

-- changing enhancement doesn't wipe the counter
local set_ability_ref = Card.set_ability
function Card:set_ability(center, ...)
    local counter = self.ability and self.ability.abn_counter
    local ret = set_ability_ref(self, center, ...)
    if counter then
        self.ability.abn_counter = counter
        if ABN.Counters[counter.key].debuff then SMODS.debuff_card(self, true, "abn_counter") end
        if counter.key == "silver" then ABN.refresh_silver() end
    end
    return ret
end

-- Frost: halve whatever the card itself was about to give
local function frost(effect)
    if type(effect) ~= "table" then return end
    for old, new in pairs({ chip_mod = "chips", mult_mod = "mult", Xmult_mod = "xmult" }) do
        if effect[old] then
            effect[new], effect[old], effect.message = effect[old], nil, nil
        end
    end
    for _, k in ipairs({ "chips", "mult", "h_chips", "h_mult", "dollars", "p_dollars", "plus_asc", "modulate", "amp" }) do
        if effect[k] then effect[k] = effect[k] * 0.5 end
    end
    for _, k in ipairs({ "xmult", "x_mult", "Xmult", "xchips", "x_chips" }) do
        if effect[k] then effect[k] = 1 + (effect[k] - 1) * 0.5 end
    end
    frost(effect.extra)
end

local eval_card_ref = eval_card
function eval_card(card, context)
    local ret, post = eval_card_ref(card, context)
    if context.destroy_card == card and card.abn_doomed then
        ret.playing_card = SMODS.merge_effects({ ret.playing_card or {}, { remove = true } })
        return ret, post
    end
    if not (card.ability and card.ability.abn_counter) then return ret, post end

    local key = card.ability.abn_counter.key
    local num = card.ability.abn_counter.num
    local def = ABN.Counters[key]
    local is_joker = card.ability.set == "Joker"
    local slot = is_joker and "jokers" or "playing_card"
    local effect

    if context.before and not context.retrigger_joker then
        if def.before and not card.debuff then def.before(card, num) end
    elseif context.after and not context.retrigger_joker then
        if def.after then def.after(card, num) end
    elseif card.debuff then
        return ret, post
    elseif key == "retrigger" and context.repetition and context.cardarea == G.play and not is_joker then
        card:abn_tick_counter(-1)
        effect = { repetitions = num, message = localize("k_again_ex") }
    elseif key == "retrigger" and is_joker and context.retrigger_joker_check
        and context.other_card == card and context.other_context and context.other_context.joker_main then
        card:abn_tick_counter(-1)
        effect = { repetitions = num, message = localize("k_again_ex") }
    elseif (is_joker and context.joker_main)
        or (not is_joker and context.main_scoring and context.cardarea == G.play) then
        if key == "frost" then
            for _, v in pairs(ret) do frost(v) end
        end
        if def.score then effect = def.score(card, num, context) end
    end

    if effect then
        ret[slot] = SMODS.merge_effects({ ret[slot] or {}, effect })
    end
    return ret, post
end

-- triangle sprite thing
local TRI_TOP = 52
local TRI_RIGHT = 56
local TEXT_X, TEXT_Y = 18, 82

local DETAIL = 4
local NUMBER_HEIGHT = 10
local NUMBER_WEIGHT = 1.3

local DIGITS = {
    ["0"] = { { 1,0, 3,0, 4,1, 4,6, 3,7, 1,7, 0,6, 0,1, 1,0 } },
    ["1"] = { { 0.5,1.5, 2.5,0, 2.5,7 }, { 0.5,7, 4,7 } },
    ["2"] = { { 0,1, 1,0, 3,0, 4,1, 4,2.5, 0,7, 4,7 } },
    ["3"] = { { 0,0.5, 1,0, 3,0, 4,1, 4,2.5, 3,3.5, 1.5,3.5 }, { 3,3.5, 4,4.5, 4,6, 3,7, 1,7, 0,6.5 } },
    ["4"] = { { 3,7, 3,0, 0,5, 4,5 } },
    ["5"] = { { 4,0, 0,0, 0,3, 3,3, 4,4, 4,6, 3,7, 1,7, 0,6 } },
    ["6"] = { { 3.5,0, 1,0, 0,2, 0,6, 1,7, 3,7, 4,6, 4,4.5, 3,3.5, 0,3.5 } },
    ["7"] = { { 0,0, 4,0, 1.5,7 } },
    ["8"] = { { 1,0, 3,0, 4,1, 4,2.5, 3,3.5, 1,3.5, 0,2.5, 0,1, 1,0 }, { 1,3.5, 0,4.5, 0,6, 1,7, 3,7, 4,6, 4,4.5, 3,3.5 } },
    ["9"] = { { 4,3.5, 1,3.5, 0,2.5, 0,1, 1,0, 3,0, 4,1, 4,5, 3,7, 0.5,7 } },
    ["."] = { { 2,7, 2,8, 3,8, 3,7} },
}

local function distance_to_segment(x, y, x1, y1, x2, y2)
    local dx, dy = x2 - x1, y2 - y1
    local t = math.max(0, math.min(1, ((x - x1) * dx + (y - y1) * dy) / (dx * dx + dy * dy)))
    return math.sqrt((x - x1 - t * dx) ^ 2 + (y - y1 - t * dy) ^ 2)
end

local function coverage(inside_by)
    return math.max(0, math.min(1, inside_by * DETAIL + 0.5))
end

local function number_strokes(text)
    local strokes = {}
    local k = NUMBER_HEIGHT / 7
    local step = 4 * k + 2.5
    local left = TEXT_X - (#text * step - 2.5) / 2
    for i = 1, #text do
        for _, line in ipairs(DIGITS[text:sub(i, i)] or {}) do
            for p = 1, #line - 3, 2 do
                local y1, y2 = TEXT_Y + (line[p + 1] - 3.5) * k, TEXT_Y + (line[p + 3] - 3.5) * k
                strokes[#strokes + 1] = {
                    left + (i - 1) * step + line[p] * k + (TEXT_Y - y1) * 0.22, y1,
                    left + (i - 1) * step + line[p + 2] * k + (TEXT_Y - y2) * 0.22, y2,
                }
            end
        end
    end
    return strokes
end

local counter_sprites = {}

local function counter_sprite(key, num)
    local name = "abn_counter_" .. key .. "_" .. num
    if counter_sprites[name] and not counter_sprites[name].REMOVED then return counter_sprites[name] end

    local image_data = love.image.newImageData(71 * DETAIL, 95 * DETAIL)
    local colour = ABN.Counters[key].colour
    local slope = (94 - TRI_TOP) / (TRI_RIGHT - 1)
    local length = math.sqrt(1 + slope * slope)
    local strokes = number_strokes(tostring(num))

    for px = DETAIL, TRI_RIGHT * DETAIL do
        local column = math.floor(px / DETAIL)
        local bottom = column == 1 and 91 or column <= 3 and 93 or 94
        for py = (TRI_TOP - 2) * DETAIL, bottom * DETAIL - 1 do
            local x, y = (px + 0.5) / DETAIL, (py + 0.5) / DETAIL
            local depth = (y - TRI_TOP - (x - 1) * slope) / length
            local alpha = coverage(depth)
            if alpha > 0 then
                local fill = coverage(depth - 0.9)
                local nearest = math.huge
                for _, line in ipairs(strokes) do
                    nearest = math.min(nearest, distance_to_segment(x, y, line[1], line[2], line[3], line[4]))
                end
                local white = coverage(NUMBER_WEIGHT - nearest)
                image_data:setPixel(px, py,
                    colour[1] * fill * (1 - white) + white,
                    colour[2] * fill * (1 - white) + white,
                    colour[3] * fill * (1 - white) + white,
                    alpha)
            end
        end
    end

    local image = love.graphics.newImage(image_data, { mipmaps = true, dpiscale = DETAIL })
    image:setFilter("linear", "linear")
    G.ASSET_ATLAS[name] = { name = name, image = image, px = 71, py = 95 }
    counter_sprites[name] = Sprite(0, 0, G.CARD_W, G.CARD_H, G.ASSET_ATLAS[name], { x = 0, y = 0 })
    return counter_sprites[name]
end

SMODS.DrawStep {
    key = "abn_counter",
    order = 71,
    func = function(card)
        if not card.ability.abn_counter or card.ability.abn_counter.shown <= 0 then return end
        local sprite = counter_sprite(card.ability.abn_counter.key, card.ability.abn_counter.shown)
        sprite.role.draw_major = card
        sprite:draw_shader("dissolve", nil, nil, nil, card.children.center)
    end,
    conditions = { vortex = false, facing = "front" },
}

-- tooltips
local ability_table_ref = Card.generate_UIBox_ability_table
function Card:generate_UIBox_ability_table(...)
    local ret = ability_table_ref(self, ...)
    if self.ability.abn_counter and type(ret) == "table" then
        local key = self.ability.abn_counter.key
        generate_card_ui({ set = "Other", key = "abn_counter_" .. key, vars = { ABN.Counters[key].amount } }, ret)
    end
    return ret
end

local process_loc_text_ref = SMODS.current_mod.process_loc_text
SMODS.current_mod.process_loc_text = function(...)
    if process_loc_text_ref then process_loc_text_ref(...) end
    for key, def in pairs(ABN.Counters) do
        G.localization.descriptions.Other["abn_counter_" .. key] = {
            name = (def.name or key:sub(1, 1):upper() .. key:sub(2)) .. " Counter",
            text = def.text,
        }
    end
end

---------------------------------------------------------------- collection tab
local ORDER = { "mult", "chip", "xmult", "xchips", "ascension", "modulate", "amp", "money", "investment", "retrigger", "debt",
    "poison", "stun", "frost", "burn", "paralysis", "sleep", "drowsy",
    "minus_xchips", "minus_xmult", "brown", "silver" }
local this_mod = SMODS.current_mod

local function counter_collection()
    local pool = {}
    for _, key in ipairs(ORDER) do
        pool[#pool + 1] = { key = key, mod = this_mod }
    end
    return SMODS.card_collection_UIBox(pool, { 5, 5, 5 }, {
        center = "c_base",
        no_materialize = true,
        h_mod = 0.95,
        hide_single_page = true,
        back_func = "your_collection_other_gameobjects",
        modify_card = function(card, entry)
            card.ability.abn_counter = { key = entry.key, num = 1, shown = 1 }
        end,
    })
end

G.FUNCS.your_collection_abn_counters = function()
    G.SETTINGS.paused = true
    G.FUNCS.overlay_menu({ definition = counter_collection() })
end

local collection_tabs_ref = this_mod.custom_collection_tabs
this_mod.custom_collection_tabs = function()
    local tabs = collection_tabs_ref and collection_tabs_ref() or {}
    tabs[#tabs + 1] = UIBox_button({ button = "your_collection_abn_counters", id = "your_collection_abn_counters",
        label = { "Counters" }, minw = 5, minh = 1, focus_args = { snap_to = true } })
    return tabs
end