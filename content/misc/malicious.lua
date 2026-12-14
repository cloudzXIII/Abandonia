--#region Setup
G.FUNCS.abn_malicious_tags = function(e)
  G.GAME.abn_malicious_tag_tab = not G.GAME.abn_malicious_tag_tab
  G.GAME.abn_hazard_tag_tab = false
end

local abn_game_init_game_object_ref = Game.init_game_object
function Game:init_game_object()
  local t = abn_game_init_game_object_ref(self)
  t.abn_malicious_tag_tab = false
  t.previous_abn_malicious_tag_tab = false
  return t
end
--#endregion

local abn_create_sprite_ref = SMODS.create_sprite
function SMODS.create_sprite(X, Y, W, H, atlas, pos, sprite_args)
  if type(pos) == "table" and pos.abn_atlas then
    atlas = pos.abn_atlas
  end
  return abn_create_sprite_ref(X, Y, W, H, atlas, pos, sprite_args)
end

ABN.MaliciousTags = {}
ABN.MaliciousTagPool = {}
ABN.MaliciousTag = SMODS.Tag:extend({
	atlas = "abn_AbandoniaMaliciousTags",
	abn_malicious_tag = true,

	inject = function(self)
		ABN.MaliciousTag.super.inject(self)
		ABN.MaliciousTags[self.key] = self
		table.insert(ABN.MaliciousTagPool, self.key)
	end,

	in_pool = function(self, args)
		return false
	end,
})

ABN.MaliciousTag {
  key = "common_malice",
  pos = { x = 0, y = 0 },
  apply = function(self, tag, context)
    if context.type == 'immediate' then
      local lock = tag.ID
      G.CONTROLLER.locks[lock] = true
      tag:yep('-', G.C.RED, function()
        local to_destroy = {}
        if G.jokers then
          for _, joker in ipairs(G.jokers.cards) do
            if joker.config.center.rarity == 1 and not joker.ability.abn_immortal then
              table.insert(to_destroy, joker)
            end
          end
        end
        if #to_destroy > 0 then
          SMODS.destroy_cards(to_destroy, true)
        end
        G.CONTROLLER.locks[lock] = nil
        return true
      end)
      tag.triggered = true
      return true
    end
  end
}

ABN.MaliciousTag {
  key = "uncommon_illness",
  pos = { x = 1, y = 0 },
  apply = function(self, tag, context)
    if context.type == 'immediate' then
      local lock = tag.ID
      G.CONTROLLER.locks[lock] = true
      tag:yep('-', G.C.RED, function()
        local to_destroy = {}
        if G.jokers then
          for _, joker in ipairs(G.jokers.cards) do
            if joker.config.center.rarity == 2 and not joker.ability.abn_immortal then
              table.insert(to_destroy, joker)
            end
          end
        end
        if #to_destroy > 0 then
          SMODS.destroy_cards(to_destroy, true)
        end
        G.CONTROLLER.locks[lock] = nil
        return true
      end)
      tag.triggered = true
      return true
    end
  end
}

ABN.MaliciousTag {
  key = "rare_disease",
  pos = { x = 2, y = 0 },
  apply = function(self, tag, context)
    if context.type == 'immediate' then
      local lock = tag.ID
      G.CONTROLLER.locks[lock] = true
      tag:yep('-', G.C.RED, function()
        local to_destroy = {}
        if G.jokers then
          for _, joker in ipairs(G.jokers.cards) do
            if joker.config.center.rarity == 3 and not joker.ability.abn_immortal then
              table.insert(to_destroy, joker)
            end
          end
        end
        if #to_destroy > 0 then
          SMODS.destroy_cards(to_destroy, true)
        end
        G.CONTROLLER.locks[lock] = nil
        return true
      end)
      tag.triggered = true
      return true
    end
  end
}

ABN.MaliciousTag {
  key = "foreign_exchange",
  pos = { x = 3, y = 0 },
  config = { dollars = -20 },
  loc_vars = function(self, info_queue, tag)
    return { vars = { math.abs(tag.config.dollars) } }
  end,
  apply = function(self, tag, context)
    if context.type == 'eval' then
      if G.GAME.last_blind and G.GAME.last_blind.boss then
        tag.triggered = true
        G.E_MANAGER:add_event(Event({
          trigger = 'after',
          delay = 1.0,
          func = function()
            tag:yep('-', G.C.RED, function()
              return true
            end)
            return true
          end
        }))
        return {
          dollars = tag.config.dollars,
          condition = localize('ph_defeat_the_boss'),
          pos = { x = tag.pos.x, y = tag.pos.y, abn_atlas = G.P_TAGS[tag.key].atlas },
          tag = tag
        }
      end
    end
  end
}

ABN.MaliciousTag {
  key = "nuclear_meltdown",
  pos = { x = 4, y = 0 },
  config = { xmult = 1.5 },
  loc_vars = function(self, info_queue, tag)
    return { vars = { tag.config.xmult } }
  end,
  apply = function(self, tag, context)
    if context.type == 'round_start_bonus' then
      local joker_count = G.jokers and #G.jokers.cards or 0
      tag:yep('-', G.C.RED, function()
        if joker_count > 0 and G.GAME.blind then
          G.GAME.blind.chips = G.GAME.blind.chips * (tag.config.xmult * joker_count)
          G.GAME.blind.chip_text = number_format(G.GAME.blind.chips)
        end
        return true
      end)
      tag.triggered = true
      return true
    end
  end
}

ABN.MaliciousTag {
  key = "debuffer",
  pos = { x = 0, y = 1 },
  apply = function(self, tag, context)
    if context.type == 'immediate' then
      local lock = tag.ID
      G.CONTROLLER.locks[lock] = true
      tag:yep('-', G.C.RED, function()
        local pool = {}
        for _, playing_card in ipairs(G.playing_cards or {}) do
          table.insert(pool, playing_card)
        end
        pseudoshuffle(pool, pseudoseed('abn_debuffer'))
        local count = math.min(2 * (G.jokers and #G.jokers.cards or 0), #pool)
        for i = 1, count do
          pool[i].ability.perma_debuff = true
          pool[i]:set_debuff(true)
          pool[i]:juice_up()
        end
        G.CONTROLLER.locks[lock] = nil
        return true
      end)
      tag.triggered = true
      return true
    end
  end
}

ABN.MaliciousTag {
  key = "divide",
  pos = { x = 1, y = 1 },
  apply = function(self, tag, context)
    if context.type == 'immediate' then
      local lock = tag.ID
      G.CONTROLLER.locks[lock] = true
      tag:yep('-', G.C.RED, function()
        local pool = {}
        for _, playing_card in ipairs(G.playing_cards or {}) do
          table.insert(pool, playing_card)
        end
        pseudoshuffle(pool, pseudoseed('abn_divide'))
        local count = math.min(2 * (G.jokers and #G.jokers.cards or 0), #pool)
        for i = 1, count do
          pool[i].base.nominal = 1
          pool[i]:juice_up()
        end
        G.CONTROLLER.locks[lock] = nil
        return true
      end)
      tag.triggered = true
      return true
    end
  end
}

ABN.MaliciousTag {
  key = "bloody_eternity",
  pos = { x = 2, y = 1 },
  loc_vars = function(self, info_queue, center)
	info_queue[#info_queue + 1] = { key = "eternal", set = "Other", vars = { 5 } }
	info_queue[#info_queue + 1] = { key = "rental", set = "Other", vars = { 3 } }
	info_queue[#info_queue + 1] = { key = "abn_eraser", set = "Other", vars = { 5 } }
	return {vars = {}}
  end,
  
  apply = function(self, tag, context)
    if context.type == 'immediate' then
      local lock = tag.ID
      G.CONTROLLER.locks[lock] = true
      tag:yep('-', G.C.RED, function()
        if G.jokers then
          for _, joker in ipairs(G.jokers.cards) do
            joker:add_sticker("eternal", true)
            joker:add_sticker("rental", true)
            joker:add_sticker("abn_eraser", true)
            joker:juice_up()
          end
        end
        G.CONTROLLER.locks[lock] = nil
        return true
      end)
      tag.triggered = true
      return true
    end
  end
}

ABN.MaliciousTag {
  key = "combustible",
  pos = { x = 3, y = 1 },
  apply = function(self, tag, context)
    if context.type == 'immediate' then
      local lock = tag.ID
      G.CONTROLLER.locks[lock] = true
      tag:yep('-', G.C.RED, function()
        local to_destroy = {}
        local total_sell_value = 0
        if G.consumeables then
          for _, consumable in ipairs(G.consumeables.cards) do
            table.insert(to_destroy, consumable)
            total_sell_value = total_sell_value + consumable.sell_cost
          end
        end
        if #to_destroy > 0 then
          SMODS.destroy_cards(to_destroy, true)
          ease_dollars(-2 * total_sell_value)
        end
        G.CONTROLLER.locks[lock] = nil
        return true
      end)
      tag.triggered = true
      return true
    end
  end
}

ABN.MaliciousTag {
  key = "binary",
  pos = { x = 0, y = 2 },
  apply = function(self, tag, context)
    if context.type == 'immediate' then
      local lock = tag.ID
      G.CONTROLLER.locks[lock] = true
      tag:yep('-', G.C.RED, function()
        local pool = {}
        for tag_key, tag_center in pairs(G.P_TAGS) do
          if tag_center.atlas == G.P_TAGS[tag.key].atlas and tag_key ~= tag.key then
            table.insert(pool, tag_key)
          end
        end
        table.sort(pool)
        for _ = 1, 2 do
          add_tag(Tag(pseudorandom_element(pool, pseudoseed('abn_binary'))))
        end
        G.CONTROLLER.locks[lock] = nil
        return true
      end)
      tag.triggered = true
      return true
    end
  end
}

ABN.MaliciousTag {
  key = "foil_minus",
  pos = { x = 2, y = 2 },
  apply = function(self, tag, context)
    if context.type == 'immediate' then
      local lock = tag.ID
      G.CONTROLLER.locks[lock] = true
      tag:yep('-', G.C.RED, function()
        local editions = {
          e_foil = true,
          e_abn_gloss = true,
          e_abn_glitter = true,
        }
        local jokers_to_destroy = {}
        local cards_to_destroy = {}
        local picked = {}
        if G.jokers then
          for _, joker in ipairs(G.jokers.cards) do
            if joker.edition and editions[joker.edition.key] and not joker.ability.abn_immortal then
              table.insert(jokers_to_destroy, joker)
              local matches = {}
              for _, playing_card in ipairs(G.playing_cards or {}) do
                if playing_card.edition and playing_card.edition.key == joker.edition.key and not picked[playing_card] then
                  table.insert(matches, playing_card)
                end
              end
              pseudoshuffle(matches, pseudoseed('abn_foil_minus'))
              for i = 1, math.min(2, #matches) do
                picked[matches[i]] = true
                table.insert(cards_to_destroy, matches[i])
              end
            end
          end
        end
        if #jokers_to_destroy > 0 then
          SMODS.destroy_cards(jokers_to_destroy, true)
        end
        if #cards_to_destroy > 0 then
          SMODS.destroy_cards(cards_to_destroy, true)
        end
        G.CONTROLLER.locks[lock] = nil
        return true
      end)
      tag.triggered = true
      return true
    end
  end
}

ABN.MaliciousTag {
  key = "holographic_minus",
  pos = { x = 3, y = 2 },
  apply = function(self, tag, context)
    if context.type == 'immediate' then
      local lock = tag.ID
      G.CONTROLLER.locks[lock] = true
      tag:yep('-', G.C.RED, function()
        local editions = {
          e_holo = true,
          e_abn_rgb = true,
          e_abn_fractured = true,
          e_abn_pearlescent = true,
        }
        local jokers_to_destroy = {}
        local cards_to_destroy = {}
        local picked = {}
        if G.jokers then
          for _, joker in ipairs(G.jokers.cards) do
            if joker.edition and editions[joker.edition.key] and not joker.ability.abn_immortal then
              table.insert(jokers_to_destroy, joker)
              local matches = {}
              for _, playing_card in ipairs(G.playing_cards or {}) do
                if playing_card.edition and playing_card.edition.key == joker.edition.key and not picked[playing_card] then
                  table.insert(matches, playing_card)
                end
              end
              pseudoshuffle(matches, pseudoseed('abn_holographic_minus'))
              for i = 1, math.min(2, #matches) do
                picked[matches[i]] = true
                table.insert(cards_to_destroy, matches[i])
              end
            end
          end
        end
        if #jokers_to_destroy > 0 then
          SMODS.destroy_cards(jokers_to_destroy, true)
        end
        if #cards_to_destroy > 0 then
          SMODS.destroy_cards(cards_to_destroy, true)
        end
        G.CONTROLLER.locks[lock] = nil
        return true
      end)
      tag.triggered = true
      return true
    end
  end
}

ABN.MaliciousTag {
  key = "polychrome_minus",
  pos = { x = 4, y = 2 },
  apply = function(self, tag, context)
    if context.type == 'immediate' then
      local lock = tag.ID
      G.CONTROLLER.locks[lock] = true
      tag:yep('-', G.C.RED, function()
        local editions = {
          e_polychrome = true,
          e_abn_ultraviolet = true,
          e_abn_reel = true,
          e_abn_bit_rot = true,
          e_abn_chromatic = true,
        }
        local jokers_to_destroy = {}
        local cards_to_destroy = {}
        local picked = {}
        if G.jokers then
          for _, joker in ipairs(G.jokers.cards) do
            if joker.edition and editions[joker.edition.key] and not joker.ability.abn_immortal then
              table.insert(jokers_to_destroy, joker)
              local matches = {}
              for _, playing_card in ipairs(G.playing_cards or {}) do
                if playing_card.edition and playing_card.edition.key == joker.edition.key and not picked[playing_card] then
                  table.insert(matches, playing_card)
                end
              end
              pseudoshuffle(matches, pseudoseed('abn_polychrome_minus'))
              for i = 1, math.min(2, #matches) do
                picked[matches[i]] = true
                table.insert(cards_to_destroy, matches[i])
              end
            end
          end
        end
        if #jokers_to_destroy > 0 then
          SMODS.destroy_cards(jokers_to_destroy, true)
        end
        if #cards_to_destroy > 0 then
          SMODS.destroy_cards(cards_to_destroy, true)
        end
        G.CONTROLLER.locks[lock] = nil
        return true
      end)
      tag.triggered = true
      return true
    end
  end
}

ABN.MaliciousTag {
  key = "negative_minus",
  pos = { x = 1, y = 2 },
  apply = function(self, tag, context)
    if context.type == 'immediate' then
      local lock = tag.ID
      G.CONTROLLER.locks[lock] = true
      tag:yep('-', G.C.RED, function()
        local editions = {
          e_negative = true,
          e_abn_vintage = true,
          e_abn_abandond = true,
          e_abn_opaque = true,
          e_abn_bright = true,
        }
        local jokers_to_destroy = {}
        local cards_to_destroy = {}
        local picked = {}
        if G.jokers then
          for _, joker in ipairs(G.jokers.cards) do
            if joker.edition and editions[joker.edition.key] and not joker.ability.abn_immortal then
              table.insert(jokers_to_destroy, joker)
              -- 2 deck cards with the same edition as this Joker
              local matches = {}
              for _, playing_card in ipairs(G.playing_cards or {}) do
                if playing_card.edition and playing_card.edition.key == joker.edition.key and not picked[playing_card] then
                  table.insert(matches, playing_card)
                end
              end
              pseudoshuffle(matches, pseudoseed('abn_negative_minus'))
              for i = 1, math.min(2, #matches) do
                picked[matches[i]] = true
                table.insert(cards_to_destroy, matches[i])
              end
            end
          end
        end
        if #jokers_to_destroy > 0 then
          SMODS.destroy_cards(jokers_to_destroy, true)
        end
        if #cards_to_destroy > 0 then
          SMODS.destroy_cards(cards_to_destroy, true)
        end
        G.CONTROLLER.locks[lock] = nil
        return true
      end)
      tag.triggered = true
      return true
    end
  end
}

ABN.MaliciousTag {
  key = "voucherless",
  pos = { x = 0, y = 3 },
  apply = function(self, tag, context)
    if context.type == 'immediate' then
      local lock = tag.ID
      G.CONTROLLER.locks[lock] = true
      tag:yep('-', G.C.RED, function()
        local ante_vouchers = G.GAME.current_round.voucher
        if type(ante_vouchers) == "table" and ante_vouchers.spawn then
          for voucher_key in pairs(ante_vouchers.spawn) do
            ante_vouchers.spawn[voucher_key] = false
          end
        end
        if G.shop_vouchers and G.shop_vouchers.cards then
          for i = #G.shop_vouchers.cards, 1, -1 do
            G.shop_vouchers.cards[i]:start_dissolve()
          end
        end
        G.CONTROLLER.locks[lock] = nil
        return true
      end)
      tag.triggered = true
      return true
    end
  end
}

ABN.MaliciousTag {
  key = "putrid",
  pos = { x = 1, y = 3 },
  loc_vars = function(self, info_queue, center)
	info_queue[#info_queue + 1] = { key = "abn_platano", set = "Other", vars = { 2, 1, 4, } }
	return {vars = {}}
  end,
  
  apply = function(self, tag, context)
    if context.type == 'immediate' then
      local lock = tag.ID
      G.CONTROLLER.locks[lock] = true
      tag:yep('-', G.C.RED, function()
        if G.jokers then
          for _, joker in ipairs(G.jokers.cards) do
            joker:add_sticker("abn_platano", true)
            joker:juice_up()
          end
        end
        G.CONTROLLER.locks[lock] = nil
        return true
      end)
      tag.triggered = true
      return true
    end
  end
}

ABN.MaliciousTag {
  key = "caution",
  pos = { x = 2, y = 3 },
  apply = function(self, tag, context)
    if context.type == 'immediate' then
      local lock = tag.ID
      G.CONTROLLER.locks[lock] = true
      tag:yep('-', G.C.RED, function()
        local hazard_blind_key = ABN.new_hazard_boss()
        local ante = G.GAME.round_resets.ante
        G.GAME.perscribed_bosses = G.GAME.perscribed_bosses or {}
        if G.GAME.facing_blind and G.GAME.blind and G.GAME.blind.boss then
          G.GAME.perscribed_bosses[ante + 1] = hazard_blind_key
        elseif G.blind_select then
          local original_get_new_boss = get_new_boss
          get_new_boss = function()
            return hazard_blind_key
          end
          G.from_boss_tag = true
          G.FUNCS.reroll_boss()
          G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.5,
            blocking = false,
            func = function()
              get_new_boss = original_get_new_boss
              return true
            end
          }))
        else
          G.GAME.round_resets.blind_choices.Boss = hazard_blind_key
        end
        G.CONTROLLER.locks[lock] = nil
        return true
      end)
      tag.triggered = true
      return true
    end
  end
}

ABN.MaliciousTag {
  key = "death",
  pos = { x = 3, y = 3 },
  apply = function(self, tag, context)
    if context.type == 'immediate' then
      local lock = tag.ID
      G.CONTROLLER.locks[lock] = true
      tag:yep('-', G.C.RED, function()
        local pool = {}
        for _, playing_card in ipairs(G.playing_cards or {}) do
          table.insert(pool, playing_card)
        end
        pseudoshuffle(pool, pseudoseed('abn_death'))
        local count = math.min(2 * (G.jokers and #G.jokers.cards or 0), #pool)
        local to_destroy = {}
        for i = 1, count do
          table.insert(to_destroy, pool[i])
        end
        if #to_destroy > 0 then
          SMODS.destroy_cards(to_destroy, true)
        end
        G.CONTROLLER.locks[lock] = nil
        return true
      end)
      tag.triggered = true
      return true
    end
  end
}

ABN.MaliciousTag {
  key = "voltage",
  pos = { x = 4, y = 3 },
  apply = function(self, tag, context)
    if context.type == 'round_start_bonus' then
      tag:yep('-', G.C.RED, function()
        return true
      end)
      ease_discard(-G.GAME.current_round.discards_left)
      tag.triggered = true
      return true
    end
  end
}
