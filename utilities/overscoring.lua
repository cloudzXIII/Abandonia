ABN = ABN or {}

local abn_mod_config = SMODS.current_mod.config or {}

ABN.overscoring = {
    threshold_antes = 10,
    search_growth = 1.1,
    curve = 0.6,
    min_share = 0.5,
}

local abn_get_blind_amount_ref = get_blind_amount
function get_blind_amount(ante)
    return abn_get_blind_amount_ref(ante + (G.GAME and G.GAME.abn_overscore_antes or 0))
end

function ABN.overscore_threshold()
    return get_blind_amount(G.GAME.round_resets.ante + ABN.overscoring.threshold_antes)
end

function ABN.get_overscore_penalty()
    local big = to_big or function(x) return x end
    local excess = big(G.GAME.chips) - big(G.GAME.blind.chips)
    if excess < big(ABN.overscore_threshold()) then
        return 0
    end

    local steps, inc, reached = 0, 1, big(0)
    for _ = 1, 500 do
        if not (reached < excess) then break end
        steps = math.floor(steps + inc)
        inc = inc * ABN.overscoring.search_growth
        reached = big(get_blind_amount(steps + G.GAME.round_resets.ante))
    end

    return math.ceil(math.max(steps ^ ABN.overscoring.curve, steps * ABN.overscoring.min_share))
end

local abn_ease_ante_ref = ease_ante
function ease_ante(mod, ...)
    local blind = G.GAME.blind
    local gain = to_number and to_number(mod) or mod
    if abn_mod_config.overscoring ~= false
        and gain > 0
        and blind and blind.boss and blind.chips and G.GAME.chips
        and G.GAME.abn_overscore_round ~= G.GAME.round
    then
        G.GAME.abn_overscore_round = G.GAME.round
        local penalty = ABN.get_overscore_penalty()
        if penalty > 0 then
            G.GAME.abn_overscore_antes = (G.GAME.abn_overscore_antes or 0) + penalty
            G.E_MANAGER:add_event(Event({
                func = function()
                    play_sound("timpani")
                    attention_text({
                        scale = 1,
                        text = "Overscored! Blinds +" .. penalty .. (penalty == 1 and " Ante" or " Antes"),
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
    end
    return abn_ease_ante_ref(mod, ...)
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
        if G.GAME.blind.boss and abn_mod_config.overscoring ~= false then
            G.GAME.blind.abn_overscore_text = "Overscoring at "
                .. number_format(G.GAME.blind.chips + ABN.overscore_threshold())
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