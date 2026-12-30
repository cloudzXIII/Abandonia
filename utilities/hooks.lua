local start_run_old = Game.start_run
function Game:start_run(args)
  start_run_old(self, args)
  if G.jokers and G.jokers.config then
    G.jokers.config.highlighted_limit = G.jokers.config.highlighted_limit + 1
  end
end

local create_card_old = create_card
function create_card(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
  if _type == "Joker" and G.GAME and G.GAME.abn_legendary_rate and G.GAME.abn_legendary_rate > 0 and not legendary then
    if pseudorandom("abn_legendary") < (G.GAME.abn_legendary_rate or 0) then
      legendary = true
      _rarity = 4
    end
  elseif _type == "Joker" and G.GAME and G.GAME.abn_superrare_rate and G.GAME.abn_superrare_rate > 0 then
    if pseudorandom("abn_superrare") < (G.GAME.abn_superrare_rate or 0) then
      legendary = false
      _rarity = "abn_SuperRare"
    end
  elseif _type == "Joker" and G.GAME and G.GAME.abn_parallelrare_rate and G.GAME.abn_parallelrare_rate > 0 then
    if pseudorandom("abn_parallelrare") < (G.GAME.abn_parallelrare_rate or 0) then
      legendary = false
      _rarity = "abn_ParallelRare"
    end
  elseif _type == "Joker" and G.GAME and G.GAME.abn_virusrare_rate and G.GAME.abn_virusrare_rate > 0 then
    if pseudorandom("abn_virusrare") < (G.GAME.abn_virusrare_rate or 0) and (G.GAME.modifiers.Toxic or G.GAME.modifiers.Menacing or G.GAME.modifiers.Honor) then
      legendary = false
      _rarity = "abn_VirusRare"
    end
  end

  local ret = create_card_old(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)

  if not ret.edition and G.GAME.modifiers.abn_all_edition and ret.ability and ret.ability.set == "Joker" then
    ret:set_edition(poll_edition(nil, nil, nil, true))
  end

  G.E_MANAGER:add_event(Event({
    trigger = "after",
    delay = 0.1,
    func = function()
      if SMODS.OPENED_BOOSTER and SMODS.OPENED_BOOSTER.config.center.kind == "Arcana" and G.GAME.modifiers.abn_guarantee_spectral_in_tarot then
        local go, av = true, 0
        for k, v in pairs(G.pack_cards and G.pack_cards.cards or {}) do
          if v.ability.set == "Spectral" then
            go = false
          end
        end

        local to_replace = pseudorandom_element(G.pack_cards and G.pack_cards.cards or {}, pseudoseed("brr"))
        if go and to_replace then
          if #SMODS.get_clean_pool("Spectral") > 0 then
            to_replace:set_ability(
              pseudorandom_element(SMODS.get_clean_pool("Spectral"), pseudoseed("brr"))
            )
          end
        end
      end
      return true
    end,
  }))

  if G.GAME.abn_guarantee_double_modif and (ret.ability.set == "Default" or ret.ability.set == "Enhanced") then
    local a = pseudorandom_element({ 1, 2 }, pseudoseed("shuf"))
    if a == 1 then
      ret:set_seal(SMODS.poll_seal({ guaranteed = true }))
      ret:set_edition(poll_edition(nil, nil, nil, true))
    else
      ret:set_ability(SMODS.poll_enhancement({ guaranteed = true }))
      ret:set_edition(poll_edition(nil, nil, nil, true))
    end
  end

  return ret
end

local calc_reroll_cost_old = calculate_reroll_cost
function calculate_reroll_cost(skip_increment)
  if G.GAME.modifiers.abn_no_reroll_increase then
    calc_reroll_cost_old(true)
  else
    calc_reroll_cost_old(skip_increment)
  end
end

local get_chip_bonus_old = Card.get_chip_bonus
function Card:get_chip_bonus()
  if self.ability.extra_enhancement then return self.ability.bonus end

  if SMODS.has_playing_card_property(self, 'replace_base_card') then
    return self.ability.bonus + (self.ability.perma_bonus or 0)
  end
  if G.GAME.blind.config.blind.key == "bl_abn_azure_circle" then
    return (self.base.nominal + self.ability.bonus + (self.ability.perma_bonus or 0)) / 4
  elseif G.GAME.blind.config.blind.key == "bl_abn_hazard_crown" and self:is_face() then
    return (self.base.nominal + self.ability.bonus + (self.ability.perma_bonus or 0)) / 2
  elseif G.GAME.blind.config.blind.key == "bl_abn_hazard_circle" then
    return 0
  else
    return get_chip_bonus_old(self)
  end
end

local cardSetCostHook = Card.set_cost
function Card:set_cost()
  local ret = cardSetCostHook(self)
  if next(SMODS.find_card("j_abn_baba_joker")) and self.config.center.consumeable and self.config.center.set == "weather_report" then
    self.sell_cost = 5
  end
  return ret
end

local get_blind_amount_ref = get_blind_amount
function get_blind_amount(ante)
  local amount = get_blind_amount_ref(ante)
  return ABN:calculate_blind_size_modify(amount, ante)
end

local card_can_sell_card_ref = Card.can_sell_card
function Card:can_sell_card(context, ...)
  local ret = card_can_sell_card_ref(self, context, ...)

  if next(SMODS.find_card("j_abn_golden_apple")) and SMODS.is_eternal(self, { from_sell = true }) and self.area and self.area.config.type == 'joker' then
    return true
  end

  return ret
end

-- Remove use button from continent cards, weather cards or lexica cards where necessary
local use_and_sell_ref = G.UIDEF.use_and_sell_buttons
function G.UIDEF.use_and_sell_buttons(card)
  local buttons = use_and_sell_ref(card)
  if card.ability and (card.ability.set == "ram" or card.ability.set == "continent" or card.ability.set == "weather_report" or card.ability.set == "lexica" or card.ability.set == "periodic" or card.ability.set == "cassette") and not card.config.center.use and card.area == G.pack_cards and G.pack_cards then
    return {
      n = G.UIT.ROOT,
      config = { padding = 0, colour = G.C.CLEAR },
      nodes = {
        {
          n = G.UIT.R,
          config = { ref_table = card, r = 0.08, padding = 0.1, align = "bm", minw = 0.5 * card.T.w - 0.15, maxw = 0.9 * card.T.w - 0.15, minh = 0.3 * card.T.h, hover = true, shadow = true, colour = G.C.UI.BACKGROUND_INACTIVE, one_press = true, button = 'use_card', func = 'can_select_from_booster' },
          nodes = {
            { n = G.UIT.T, config = { text = localize('b_select'), colour = G.C.UI.TEXT_LIGHT, scale = 0.45, shadow = true } }
          }
        },
      }
    }
  end
  if card.ability and (card.ability.set == "continent" or card.ability.set == "weather_report" or card.ability.set == "lexica" or card.ability.set == "periodic" or card.ability.set == "cassette") and not card.config.center.use then
    local sell = {
      n = G.UIT.ROOT,
      config = { padding = 0, colour = G.C.CLEAR },
      nodes = {
        {
          n = G.UIT.C,
          config = { padding = 0.15, align = 'cl' },
          nodes = {
            buttons.nodes[1].nodes[1]
          }
        },
      }
    }
    return sell
  end

  return buttons
end

-- Credits under card
local card_h_popup_ref = G.UIDEF.card_h_popup
function G.UIDEF.card_h_popup(card, ...)
  local ret = card_h_popup_ref(card, ...)
  if ABN.config.show_credits and card.config and card.config.center then
    local credits = nil
    if card.config.center.abn_artist_credits then
      credits = card.config.center.abn_artist_credits
    elseif card.ability.abn_artist_credits then
      credits = card.ability.abn_artist_credits
    end

    if credits then
      table.insert(ret.nodes[1].nodes[1].nodes, {
        n = G.UIT.R,
        config = { align = "cm", padding = 0.03 },
        nodes = {
          { n = G.UIT.T, config = { colour = G.C.UI.TEXT_DARK, scale = 0.3, text = "Art by " } },
          { n = G.UIT.T, config = { colour = credits.colour or G.C.UI.TEXT_DARK, scale = 0.3, text = credits.artist } }
        }
      })
    end
  end
  return ret
end

-- Add info tooltip on Plagued Jokers
local generate_card_ui_ref = generate_card_ui
function generate_card_ui(_c, full_UI_table, specific_vars, card_type, badges, hide_desc, main_start, main_end, card)
  local UI_table = generate_card_ui_ref(_c, full_UI_table, specific_vars, card_type, badges, hide_desc, main_start,
    main_end, card)

  if card and card.config and card.config.center and card.config.center.pools and card.config.center.pools["Plagued"] then
    generate_card_ui_ref({ key = "abn_plagued_joker_info", set = "Other" }, UI_table)
  end
  if card and card.ability and card.ability.set == "calligraphy" then
    generate_card_ui_ref({ key = "abn_calligraphy_info", set = "Other" }, UI_table)
  end
  if card and card.ability and card.ability.set == "crimson" then
    generate_card_ui_ref({ key = "abn_crimson_info", set = "Other" }, UI_table)
  end
  if card and card.ability and card.ability.set == "weather_report" then
    generate_card_ui_ref({ key = "abn_weather_info", set = "Other" }, UI_table)
  end

  return UI_table
end

-- Save last used consumable for every set
local scu = set_consumeable_usage
function set_consumeable_usage(card)
  local ret = scu(card)
  if card.config.center.set then
    G.E_MANAGER:add_event(Event({
      trigger = 'immediate',
      func = function()
        G.E_MANAGER:add_event(Event({
          trigger = 'immediate',
          func = function()
            G.GAME.abn.last_consumable_used[card.config.center.set] = card.config.center.key
            return true
          end
        }))
        return true
      end
    }))
  end
  return ret
end

-- thx for Toga's Stuff
-- Allow cards to be saved from booster packs (for Sticky Fingers)
local cardselarearef = SMODS.card_select_area
function SMODS.card_select_area(card, pack)
  local sa, cau = cardselarearef(card, pack)
  if card and card.ability and card.ability.set and not sa then
    if (card.ability.set == 'Planet' or
      card.ability.set == 'Tarot' or
      card.ability.set == 'Spectral') and
    next(SMODS.find_card('j_abn_sticky_fingers')) then
      sa = "consumeables"; cau = true
    end
  end
  return sa, cau
end

-- Prevents dragging of jokers in a way that is guaranteed to persist
-- both between reloads, and when removing one source while another still exists
local original_game_update = Game.update
function Game:update(dt)
  original_game_update(self, dt)

  if G.STAGE ~= G.STAGES.RUN then return end

  if G.jokers and G.jokers.cards and (next(SMODS.find_card('j_abn_the_joker_dance')) or (not G.GAME.blind.disabled and G.GAME.blind.config.blind.key == "bl_abn_new_golden_nut")) then
    ABN.all_jokers(function(j)
      j.states.drag.can = false
    end)
  end
end

--Custom context for dragging and releasing playing cards
local cardarea_order_cache = {}
local cardarea_order_types = {
	hand = "abn_playing_cards_rearranged",
	consumeables = "abn_consumeables_rearranged",
	jokers = "abn_jokers_rearranged",
}

local old_click_card = Controller.L_cursor_press
function Controller:L_cursor_press(x, y)
  old_click_card(self, x, y)
  for areatype in pairs(cardarea_order_types) do
    if G[areatype] and G[areatype].cards then
      cardarea_order_cache[areatype] = {}
      for i, card in ipairs(G[areatype].cards) do
        cardarea_order_cache[areatype][i] = card
      end
    end
  end
end

local old_release_card = Controller.L_cursor_release
function Controller:L_cursor_release(x, y)
  old_release_card(self, x, y)
  for areatype, context in pairs(cardarea_order_types) do
    if G[areatype] and G[areatype].cards and cardarea_order_cache[areatype] then
      for i, card in ipairs(G[areatype].cards) do
        if cardarea_order_cache[areatype][i] ~= card then
          SMODS.calculate_context({
            [context] = true,
            cardarea = G[areatype],
            old_order = cardarea_order_cache[areatype],
            new_order = G[areatype].cards
          })
          break
        end
      end
    end
  end
end

--Conditional boss replacements for Newestia Mode, Jimbo Stakes, or both at once.
local smods_get_old_blind = SMODS.get_new_blind
function SMODS.get_new_blind(blind_type)
  if blind_type == "boss" and ABN.is_hazard_ante() then
    return ABN.new_hazard_boss()
  else
    return smods_get_old_blind(blind_type)
  end
end

local old_reset_blind_choices = SMODS.reset_blind_choices
function SMODS.reset_blind_choices(choices)
  old_reset_blind_choices(choices)
  G.GAME.abn_newestia_original_blinds = G.GAME.abn_newestia_original_blinds or {}
  G.GAME.abn_newestia_current_blinds = G.GAME.abn_newestia_current_blinds or {}
  local final_showdown = next(SMODS.find_card("j_abn_final_showdown"))
  for _, k in ipairs(G.GAME.round_resets.blind_order) do
    local rep_k = k
	if k == "Small" and G.GAME.selected_back.effect.center.key == "b_abn_untamed" then
	  rep_k = "Big"
	end
    if (k == "Small" and G.GAME.used_vouchers.v_abn_carbon_dating) or (k == "Big" and G.GAME.used_vouchers.v_abn_carnival_coupon) then
      rep_k = "Boss"
    end
    if rep_k == "Small" or rep_k == "Big" then
	  if k ~= rep_k then
		choices[k] = "bl_"..rep_k:lower()
	  end
      G.GAME.abn_newestia_original_blinds[k] = choices[rep_k]
      G.GAME.abn_newestia_current_blinds[k] = "bl_abn_new_" .. rep_k:lower()
    elseif rep_k == "Boss" then
      if k == "Boss" and final_showdown then
        choices[k] = ABN.new_vanilla_boss(true)
      end
      G.GAME.abn_newestia_original_blinds[k] = k == "Boss" and choices[k] or ABN.new_vanilla_boss(k == "Big")
      G.GAME.abn_newestia_current_blinds[k] = ABN.new_newestia_boss((k == "Small" and "boss") or
        ((k == "Big" or final_showdown) and "showdown"))
    end
  end
  if G.GAME.abn_newestia then
    for _, k in ipairs(G.GAME.round_resets.blind_order) do
      choices[k] = G.GAME.abn_newestia_current_blinds[k] or choices[k]
    end
  else
    if G.GAME.used_vouchers.v_abn_carbon_dating and choices.Small then
      choices.Small = G.GAME.abn_newestia_original_blinds.Small
    end
    if G.GAME.used_vouchers.v_abn_carnival_coupon and choices.Big then
      choices.Big = G.GAME.abn_newestia_original_blinds.Big
    end
  end
end

local get_old_boss = get_new_boss
function get_new_boss()
  local final_showdown = next(SMODS.find_card("j_abn_final_showdown"))
  local boss = nil
  if G.GAME.abn_newestia then
    boss = ABN.new_newestia_boss(final_showdown and "showdown")
    G.GAME.abn_newestia_current_blinds.Boss = boss
  else
    if ABN.is_hazard_ante() then
      boss = ABN.new_hazard_boss()
    else
      boss = final_showdown and ABN.new_vanilla_boss(true) or get_old_boss()
    end
    G.GAME.abn_newestia_original_blinds.Boss = boss
  end
  return boss
end

--Prevent specific kinds of card modifications from scoring based on Newestia Hazard Blind
--Also see lovely/newestia_hazard_blinds.toml for some vanilla card modifiers that ignore these functions
local old_calculate_enhancement = Card.calculate_enhancement
function Card:calculate_enhancement(context)
  if G.GAME.blind.disabled or not (G.GAME.blind.config and G.GAME.blind.config.blind.abn_disable_enhancements) then
    return old_calculate_enhancement(self, context)
  end
end

local old_calculate_edition = Card.calculate_edition
function Card:calculate_edition(context)
  if G.GAME.blind.disabled or not (G.GAME.blind.config and G.GAME.blind.config.blind.abn_disable_editions) then
    return old_calculate_edition(self, context)
  end
end

local old_calculate_seal = Card.calculate_seal
function Card:calculate_seal(context)
  if G.GAME.blind.disabled or not (G.GAME.blind.config and G.GAME.blind.config.blind.abn_disable_seals) then
    return old_calculate_seal(self, context)
  end
end

local old_calculate_sticker = Card.calculate_sticker

function Card:calculate_sticker(context, sticker)
  local blind = G.GAME and G.GAME.blind
  local blind_config = blind and blind.config and blind.config.blind

  if not blind_config or blind.disabled then
    return old_calculate_sticker(self, context, sticker)
  end

  local disable_stamp = blind_config.abn_disable_stamps
      and ABN_is_stamp(sticker)

  local disable_enhancement = blind_config.abn_disable_enhancements
      and ABN.EnhStickers
      and ABN.EnhStickers[sticker]

  if disable_stamp or disable_enhancement then
    return
  end

  return old_calculate_sticker(self, context, sticker)
end

--Modify card bonuses depending on Newestia Boss
local old_card_chips = Card.get_chip_bonus
function Card:get_chip_bonus()
  local chips = old_card_chips(self)
  if not G.GAME.blind.disabled and G.GAME.blind.config.blind.abn_disable_enhancements then
    chips = chips - self.ability.bonus
  end
  local only_suit = G.GAME.blind.config.blind.abn_newestia_only_suit
  if only_suit and not G.GAME.blind.disabled then
    if self:is_suit(only_suit) then
      chips = chips * 2
    else
      chips = 1
    end
  end
  return chips
end

local old_card_mult = Card.get_chip_mult
function Card:get_chip_mult()
  local mult = old_card_mult(self)
  if not G.GAME.blind.disabled and G.GAME.blind.config.blind.abn_disable_enhancements and self.ability.effect ~= "Lucky Card" then
    mult = mult - self.ability.mult
  end
  return mult
end

local other_bonuses = {
  chip_h_mult = "h_mult",
  chip_h_bonus = "h_chips",
  h_dollars = "h_dollars"
}

local other_bonuses_x = {
  chip_x_mult = "x_mult",
  chip_h_x_mult = "h_x_mult",
  chip_x_bonus = "x_chips",
  chip_h_x_bonus = "h_x_chips"
}

for f, v in pairs(other_bonuses) do
  local ref = Card["get_" .. f]
  Card["get_" .. f] = function(self)
    local r = ref(self)
    if G.GAME.blind and not G.GAME.blind.disabled and G.GAME.blind.config.blind.abn_disable_enhancements then
      r = r - self.ability[v]
    end
    return r
  end
end

for f, v in pairs(other_bonuses_x) do
  local ref = Card["get_" .. f]
  Card["get_" .. f] = function(self)
    local r = ref(self)
    if G.GAME.blind and not G.GAME.blind.disabled and G.GAME.blind.config.blind.abn_disable_enhancements then
      r = SMODS.multiplicative_stacking(r, -self.ability[v])
    end
    return r
  end
end

local old_generate_ui = generate_card_ui
function generate_card_ui(_c, full_UI_table, specific_vars, card_type, badges, hide_desc, main_start, main_end, card)
  local only_suit = G.GAME and G.GAME.blind and G.GAME.blind.config and G.GAME.blind.config.blind and
      G.GAME.blind.config.blind.abn_newestia_only_suit
  if specific_vars and specific_vars.nominal_chips and only_suit and not G.GAME.blind.disabled then
    local new_vars = {}
    for k, var in pairs(specific_vars) do
      if k == "nominal_chips" then
        if card and card:is_suit(only_suit) then
          new_vars[k] = var * 2
        else
          new_vars[k] = 1
        end
      elseif k == "bonus_chips" then
        if card and card:is_suit(only_suit) then
          new_vars[k] = var * 2
        elseif SMODS.has_playing_card_property(self, 'replace_base_card') then
          new_vars[k] = 1
        else
          new_vars[k] = 0
        end
      else
        new_vars[k] = var
      end
    end
    specific_vars = new_vars
  end

  return old_generate_ui(_c, full_UI_table, specific_vars, card_type, badges, hide_desc, main_start, main_end, card)
end

-- Custom contexts for cards changing in various ways
local old_set_edition = Card.set_edition
function Card:set_edition(edition, immediate, silent, delay)
  if self.edition and edition and self.edition.key ~= edition then
    SMODS.calculate_context({
      abn_changing_edition = true,
      card = self,
      old_edition = self.edition.key,
      new_edition =
          edition
    })
  end
  return old_set_edition(self, edition, immediate, silent, delay)
end

local old_set_seal = Card.set_seal
function Card:set_seal(_seal, silent, immediate)
  if self.seal and _seal and self.seal ~= _seal then
    SMODS.calculate_context({ abn_changing_seal = true, card = self, old_seal = self.seal, new_seal = _seal })
  end
  return old_set_seal(self, _seal, silent, immediate)
end

local old_set_ability = Card.set_ability
function Card:set_ability(center, initial, delay_sprites)
  local center_key = type(center) == "table" and center.key or center
  if self.ability and self.ability.set == "Enhanced" and center_key and self.config.center.key ~= center_key then
    SMODS.calculate_context({
      abn_changing_enhancement = true,
      card = self,
      old_enhancement = self.config.center.key,
      new_enhancement =
          center_key
    })
  end
  return old_set_ability(self, center, initial, delay_sprites)
end

local old_set_base = Card.set_base
function Card:set_base(base, initial, manual_sprites)
  if self.base and self.base.suit and not SMODS.has_no_suit(self) and base and base.suit and self.base.suit ~= base.suit then
    SMODS.calculate_context({ abn_changing_suit = true, card = self, old_suit = self.base.suit, new_suit = base.suit })
  end
  return old_set_base(self, base, initial, manual_sprites)
end

--Custom Contexts for specific types of scoring effects
local inf_loop_protection = false
local old_calculate_effect = SMODS.calculate_effect
function SMODS.calculate_effect(effect, scored_card, from_edition, pre_jokers)
	if inf_loop_protection then return old_calculate_effect(effect, scored_card, from_edition, pre_jokers) end
	inf_loop_protection = true
	SMODS.calculate_context({ abn_alter_effect = effect, card = scored_card, from_edition = from_edition, pre_jokers = pre_jokers })
	local ret = old_calculate_effect(effect, scored_card, from_edition, pre_jokers)
	SMODS.calculate_context({ abn_post_effect = effect, card = scored_card, from_edition = from_edition, pre_jokers = pre_jokers })
	inf_loop_protection = false
	return ret
end

local old_uibox_blind_choices = create_UIBox_blind_choice
function create_UIBox_blind_choice(type, run_info)
	local ty = type or "Small"
	if G.GAME.abn_blind_edition[ty] then
		G.GAME.abn_draw_blind_edition = G.GAME.abn_blind_edition[ty].shader
	end
	local t = old_uibox_blind_choices(type, run_info)
	if G.GAME.abn_blind_edition[ty] and (G.GAME.abn_blind_edition[ty].config.add_dollars or 0) > 0 then
		ABN.iterate_edit_ui(t, function(node)
			if node.config and node.config.text and node.config.text == string.rep(localize("$"), node.config.text:len()-1).."+" then
				node.config.text = string.rep(localize("$"), G.GAME.abn_blind_edition[ty].config.add_dollars)..node.config.text
				return true
			end
		end)
	end
	ABN.shorten_money_text(t)
	return t
end

-- Enable cards with specific enhancements to retain their ranks and suits while specific jokers/vouchers are owned.

ABN.property_ref = SMODS.has_playing_card_property

ABN.is_rankless = function(card)
  if not (card and card.config and card.config.center) then return false end
  return ABN.property_ref(card, "no_rank") and true or false
end

function ABN.is_null_card(card)
	if not card or not card.config or not card.config.center then return false end
	if G.GAME and G.GAME.used_vouchers then
		if G.GAME.used_vouchers.v_abn_antiquity_suits then
			return ABN.is_rankless(card)
		elseif G.GAME.used_vouchers.v_abn_ace_relic and SMODS.has_enhancement(card, "m_stone") then
			return true
		end
	end
	return ABN.all_jokers(function(joker)
		local retains = joker.config.center.abn_retain_card_base or {}
		if type(retains) ~= "table" then retains = {retains} end
		for _, enh in ipairs(retains) do
			if SMODS.has_enhancement(card, enh) then
				return true
			end
		end
	end)
end

function SMODS.has_playing_card_property(card, key)
	if card and card.config and card.config.center and (key == "replace_base_card" or key == "should_hide_front" or key == "no_suit" or key == "no_rank") and ABN.is_null_card(card) then
		return false
	end
	return ABN.property_ref(card, key)
end

local generate_old_ui = generate_card_ui
function generate_card_ui(_c, full_UI_table, specific_vars, card_type, badges, hide_desc, main_start, main_end, card)
	if ABN.is_null_card(card) then
		if _c.key == "m_abn_polkadot" then
			specific_vars.bonus_chips = nil
		end
		local original_c = _c
		_c = setmetatable({}, {
			__index = function(self, key)
				if (key == "name" or key == "effect") and original_c[key] == "Stone Card" then
					return "Stone_Card"
				elseif key == "key" then
					if original_c.key == "m_stone" then
						return "m_abn_stone_retained"
					elseif G.localization.descriptions[original_c.set or "Other"][original_c.key.."_retained"] then
						return original_c.key.."_retained"
					else
						return original_c.key
					end
				elseif key == "replace_base_card" or key == "should_hide_front" or key == "no_suit" or key == "no_rank" then
					return false
				else
					return original_c[key]
				end
			end
		})
	end
	return generate_old_ui(_c, full_UI_table, specific_vars, card_type, badges, hide_desc, main_start, main_end, card)
end

function ABN.update_slate_card_sprites(self)
	if self and self.config and self.config.center and self.config.center.abn_retain_card_base and G.playing_cards then
		local retains = self.config.center.abn_retain_card_base or {}
		if type(retains) ~= "table" then retains = {retains} end
		for _, card in ipairs(G.playing_cards) do
			for _, enh in ipairs(retains) do
				if SMODS.has_enhancement(card, enh) then
					card:set_sprites(card.config.center, card.config.card)
					break
				end
			end
		end
	end
end

local ref_atd = Card.add_to_deck
function Card:add_to_deck(from_debuff)
	ref_atd(self, from_debuff)
	ABN.update_slate_card_sprites(self)
end

local ref_frd = Card.remove_from_deck
function Card:remove_from_deck(from_debuff)
	ref_frd(self, from_debuff)
	ABN.update_slate_card_sprites(self)
end

--Too little space in Blind HUD area to support mod badge + Overscore UI at the same time
local old_hud_blind_badge = G.FUNCS.HUD_blind_badge
function G.FUNCS.HUD_blind_badge(e)
	if not G.GAME.overscoring_enabled then
		return old_hud_blind_badge(e)
	end
end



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
		if G.GAME.hands[handname].abn_asc and G.GAME.hands[handname].abn_asc ~= 0 then
			table.insert(insert_nodes.after, {n=G.UIT.T, config={text = "+", scale = 0.45, colour = G.C.YELLOW}})
			table.insert(insert_nodes.after, {n=G.UIT.C, config={align = "cm", padding = 0.01, r = 0.1, colour = G.C.BLACK, minw = 1.1}, nodes={
				{n=G.UIT.T, config={text = number_format(G.GAME.hands[handname].abn_asc, 1000000), scale = 0.45, colour = G.C.YELLOW}},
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
