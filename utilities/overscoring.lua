ABN = ABN or {}

local abn_mod_config = SMODS.current_mod.config or {}

ABN.overscoring = {
    boss_only = true,
    max_tier = 7,
    tiers = {
        [2] = { money = 2.5, finish = 1 },
        [3] = { money = 3.5, finish = 1 },
        [4] = { money = 4.5, finish = 2 },
        [5] = { money = 5.0, finish = 2 },
        [6] = { money = 5.5, finish = 3 },
        [7] = { money = 6.0, finish = 3 },
    },
}

local abn_get_blind_amount_ref = get_blind_amount
function get_blind_amount(ante)
    return abn_get_blind_amount_ref(ante + (G.GAME and G.GAME.abn_overscore_antes or 0))
end

function ABN.enable_overscoring(id, start_tier, antes)
    G.GAME.overscoring_enabled = true
    G.GAME.overscoring_sources = G.GAME.overscoring_sources or {}
    G.GAME.overscoring_sources[id] = { start_tier = start_tier, antes = antes }
end

function ABN.disable_overscoring(id)
    if not G.GAME.overscoring_sources then return end
    G.GAME.overscoring_sources[id] = nil
    if next(G.GAME.overscoring_sources) == nil then
        G.GAME.overscoring_enabled = false
    end
end

function ABN.overscore_tier()
    if abn_mod_config.overscoring == false or not G.GAME.overscoring_enabled then return nil end
    local start
    for _, source in pairs(G.GAME.overscoring_sources or {}) do
        start = math.min(start or source.start_tier, source.start_tier)
    end
    if not start then return nil end
    return math.max(G.GAME.abn_overscore_tier or start, start)
end

function ABN.try_overscore()
    local blind = G.GAME and G.GAME.blind
    local tier = G.GAME and ABN.overscore_tier()
    if not tier or not blind or not blind.chips or not G.GAME.chips then return end
    if ABN.overscoring.boss_only and not blind.boss then return end
    if G.GAME.abn_overscore_round == G.GAME.round then return end

    local big = to_big or function(x) return x end
    if big(blind.chips) <= big(0) or big(G.GAME.chips) < big(blind.chips) * tier then return end

    local antes = 0
    for _, source in pairs(G.GAME.overscoring_sources) do
        if big(G.GAME.chips) >= big(blind.chips) * source.start_tier then
            antes = antes + source.antes
        end
    end

    local reward = ABN.overscoring.tiers[tier]
    G.GAME.abn_overscore_round = G.GAME.round
    G.GAME.abn_overscore_tier = math.min(tier + 1, ABN.overscoring.max_tier)
    G.GAME.abn_overscore_antes = (G.GAME.abn_overscore_antes or 0) + antes
    G.GAME.win_ante = G.GAME.win_ante + reward.finish
    G.GAME.abn_payout_mult = reward.money
    blind.dollars = math.floor((blind.abn_base_dollars or blind.dollars or 0) * reward.money)

    G.E_MANAGER:add_event(Event({
        func = function()
            play_sound("timpani")
            attention_text({
                scale = 0.8,
                text = "Overscoring!",
                hold = 2 * math.max(G.SETTINGS.GAMESPEED / 2, 1),
                colour = G.C.RED,
                align = "cm",
                offset = { x = 0, y = -2.7 },
                major = G.play,
            })
            return true
        end,
    }))
end

local abn_set_blind_ref = Blind.set_blind
function Blind:set_blind(blind, reset, silent)
    abn_set_blind_ref(self, blind, reset, silent)
    if not reset and blind and G.GAME and G.GAME.abn_payout_mult then
        self.abn_base_dollars = self.dollars
        self.dollars = math.floor(self.dollars * G.GAME.abn_payout_mult)
    end
end

local abn_end_round_ref = end_round
function end_round(...)
    ABN.try_overscore()
    return abn_end_round_ref(...)
end

local function abn_effective_ante_text()
    local offset = G.GAME.abn_overscore_antes or 0
    if offset == 0 then return " " end
    return "(" .. number_format(G.GAME.round_resets.ante + offset) .. ")"
end

local abn_game_update_ref = Game.update
function Game:update(dt)
    abn_game_update_ref(self, dt)
    if G.STAGE == G.STAGES.RUN and G.GAME.blind and G.GAME.round_resets then
        G.GAME.round_resets.abn_ante_disp = abn_effective_ante_text()
        local tier = ABN.overscore_tier()
        if tier and G.GAME.blind.chips and (G.GAME.blind.boss or not ABN.overscoring.boss_only) then
            G.GAME.blind.abn_overscore_text = "Overscoring at "
                .. number_format(G.GAME.blind.chips * tier)
        else
            G.GAME.blind.abn_overscore_text = ""
        end
    end
end

local abn_hud_blind_ref = create_UIBox_HUD_blind
function create_UIBox_HUD_blind(...)
    local ret = abn_hud_blind_ref(...)
    local node = ret.nodes[2]
    node.nodes[#node.nodes + 1] = {
        n = G.UIT.R,
        config = { align = "cm", minh = 0.6, r = 0.1, emboss = 0.05, colour = G.C.DYN_UI.MAIN },
        nodes = {
            {
                n = G.UIT.C,
                config = { align = "cm", minw = 3 },
                nodes = {
                    {
                        n = G.UIT.O,
                        config = {
                            object = DynaText({
                                string = { { ref_table = G.GAME.blind, ref_value = "abn_overscore_text" } },
                                colours = { G.C.UI.TEXT_LIGHT },
                                shadow = true,
                                float = true,
                                scale = 0.27,
                                y_offset = -4,
                            }),
                        },
                    },
                },
            },
        },
    }
    return ret
end

local abn_hud_ref = create_UIBox_HUD
function create_UIBox_HUD(...)
    local ret = abn_hud_ref(...)
    G.GAME.round_resets.abn_ante_disp = abn_effective_ante_text()

    local function add_to(node)
        for i, child in ipairs(node.nodes or {}) do
            if child.config and child.config.id == "ante_UI_count" then
                local text_node = {
                    n = G.UIT.T,
                    config = {
                        ref_table = G.GAME.round_resets,
                        ref_value = "abn_ante_disp",
                        scale = 0.6,
                        colour = G.C.WHITE,
                        shadow = true,
                    },
                }
                local after = node.nodes[i + 1]
                if after and after.config and after.config.text == " " then
                    node.nodes[i + 1] = text_node
                else
                    table.insert(node.nodes, i + 1, text_node)
                end
                return true
            end
            if add_to(child) then return true end
        end
        return false
    end

    add_to(ret)
    return ret
end