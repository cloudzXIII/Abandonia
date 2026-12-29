loc_colour()
G.C.CHARNEL = HEX("5e7297")
G.C.CHARNEL_SECONDARY = HEX("5e7297")
G.ARGS.LOC_COLOURS["abn_Artistry"] = G.C.CHARNEL

SMODS.ConsumableType {
  key = "charnel",
  collection_rows = { 5, 5 },
  shop_rate = 0.0,
  primary_colour = G.C.CHARNEL,
  secondary_colour = G.C.CHARNEL_SECONDARY,
}


SMODS.Consumable {
  key = 'conspire',
  set = 'charnel',
  atlas = "AbandoniaCharnelSpectrals",
  pos = { x = 4, y = 0 },
  hidden = true,
  soul_set = 'Spectral',
  soul_rate = 0.003,
  in_pool = function(self, args)
    return next(SMODS.find_card('v_abn_sign_in_blood')) ~= nil
  end,

  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = G.P_CENTERS.m_abn_fossil
    info_queue[#info_queue + 1] = G.P_SEALS.Red
    info_queue[#info_queue + 1] = { key = 'abn_stk_kintsugi', set = 'Other', vars = { 1, 1, 1, 1, 7, 1, 9, } }
    info_queue[#info_queue + 1] = { key = 'abn_weight', set = 'Other', vars = { 2 } }
    return { vars = {} }
  end,
  
  can_use = function(self, card)
    if G.jokers and #G.jokers.cards > 0 then return true end
    if G.hand and G.hand.cards then
      for _, playing_card in ipairs(G.hand.cards) do
        if playing_card:is_face() then return true end
      end
    end
    return false
  end,

  use = function(self, card, area, copier)
    local targets = {}
    for _, playing_card in ipairs(G.hand.cards) do
      if playing_card:is_face() then
        targets[#targets + 1] = playing_card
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

    for i, target in ipairs(targets) do
      local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
          target:flip()
          play_sound('card1', percent)
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.2)

    for _, target in ipairs(targets) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.1,
        func = function()
          target:set_ability(G.P_CENTERS.m_abn_fossil, nil, true)
          target:set_seal('Red', nil, true)
          return true
        end
      }))
    end

    for i, target in ipairs(targets) do
      local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
          target:flip()
          play_sound('tarot2', percent, 0.6)
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.3)

    for _, joker in ipairs(G.jokers.cards) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.2,
        func = function()
          joker:add_sticker("abn_weight", true)
          joker:add_sticker("abn_stk_kintsugi", true)
          play_sound('card1')
          joker:juice_up(0.5, 0.5)
          return true
        end
      }))
    end
    delay(0.5)
  end,
  
  abn_artist_credits = {
    artist = "LittleSamu",
  },
  
}

SMODS.Consumable {
  key = 'fateseal',
  set = 'charnel',
  atlas = "AbandoniaCharnelSpectrals",
  pos = { x = 5, y = 0 },
  hidden = true,
  soul_set = 'Spectral',
  soul_rate = 0.003,
  in_pool = function(self, args)
    return next(SMODS.find_card('v_abn_sign_in_blood')) ~= nil
  end,

  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = G.P_CENTERS.m_abn_mountain 
    info_queue[#info_queue + 1] = G.P_CENTERS.m_abn_ocean
    info_queue[#info_queue + 1] = G.P_CENTERS.e_abn_fragmented
    info_queue[#info_queue + 1] = { key = 'abn_stk_hazard', set = 'Other', vars = { 2, 0.25, 1, 10, 1.1 } }
    return { vars = {} }
  end,
  
  can_use = function(self, card)
    if G.jokers and #G.jokers.cards > 0 then return true end
    if G.hand and G.hand.cards then
      for _, playing_card in ipairs(G.hand.cards) do
        if ABN.is_even(playing_card) or ABN.is_odd(playing_card) then return true end
      end
    end
    return false
  end,

  use = function(self, card, area, copier)
    local evens, odds, targets = {}, {}, {}
    for _, playing_card in ipairs(G.hand.cards) do
      if ABN.is_even(playing_card) then
        evens[#evens + 1] = playing_card
        targets[#targets + 1] = playing_card
      elseif ABN.is_odd(playing_card) then
        odds[#odds + 1] = playing_card
        targets[#targets + 1] = playing_card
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

    for i, target in ipairs(targets) do
      local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
          target:flip()
          play_sound('card1', percent)
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.2)

    for _, target in ipairs(evens) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.1,
        func = function()
          target:set_ability(G.P_CENTERS.m_abn_mountain, nil, true)
          target:set_edition('e_abn_fragmented', true, true)
          return true
        end
      }))
    end
    for _, target in ipairs(odds) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.1,
        func = function()
          target:set_ability(G.P_CENTERS.m_abn_ocean, nil, true)
          target:set_edition('e_abn_fragmented', true, true)
          return true
        end
      }))
    end

    for i, target in ipairs(targets) do
      local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
          target:flip()
          play_sound('tarot2', percent, 0.6)
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.3)

    for _, joker in ipairs(G.jokers.cards) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.2,
        func = function()
          joker:add_sticker("abn_stk_hazard", true)
          play_sound('card1')
          joker:juice_up(0.5, 0.5)
          return true
        end
      }))
    end
    delay(0.5)
  end,
  
  abn_artist_credits = {
    artist = "LittleSamu",
  },
}

SMODS.Consumable {
  key = 'syncretism',
  set = 'charnel',
  atlas = "AbandoniaCharnelSpectrals",
  pos = { x = 6, y = 0 },
  hidden = true,
  soul_set = 'Spectral',
  soul_rate = 0.003,
  in_pool = function(self, args)
    return next(SMODS.find_card('v_abn_sign_in_blood')) ~= nil
  end,

  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = G.P_CENTERS.e_abn_bright
    info_queue[#info_queue + 1] = G.P_CENTERS.e_abn_opaque
    info_queue[#info_queue + 1] = { key = 'abn_stk_lightner', set = 'Other', vars = { 5, 2, 2 } }
    info_queue[#info_queue + 1] = { key = 'abn_stk_darkner', set = 'Other', vars = { 5, 2, 2 } }
    info_queue[#info_queue + 1] = { key = 'eternal', set = 'Other' }
    return { vars = {} }
  end,

  can_use = function(self, card)
    if G.jokers and #G.jokers.cards > 0 then return true end
    if G.hand and G.hand.cards then
      for _, playing_card in ipairs(G.hand.cards) do
        if ABN.is_light(playing_card) or ABN.is_dark(playing_card) then return true end
      end
    end
    return false
  end,

  use = function(self, card, area, copier)
    local lights, darks, targets = {}, {}, {}
    for _, playing_card in ipairs(G.hand.cards) do
      if ABN.is_light(playing_card) then
        lights[#lights + 1] = playing_card
        targets[#targets + 1] = playing_card
      elseif ABN.is_dark(playing_card) then
        darks[#darks + 1] = playing_card
        targets[#targets + 1] = playing_card
      end
    end
    local light_levels = 2 + #lights
    local dark_levels = 2 + #darks

    G.E_MANAGER:add_event(Event({
      trigger = 'after',
      delay = 0.4,
      func = function()
        play_sound('tarot1')
        card:juice_up(0.3, 0.5)
        return true
      end
    }))

    for i, target in ipairs(targets) do
      local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
          target:flip()
          play_sound('card1', percent)
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.2)

    for _, target in ipairs(lights) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.1,
        func = function()
          target:set_edition('e_abn_bright', true, true)
          local rank = target.base.value
          if G.GAME.abn_rank_upgrades[rank] then
            ABN.level_up_rank(card, rank, light_levels, true)
          end
          return true
        end
      }))
    end
    for _, target in ipairs(darks) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.1,
        func = function()
          target:set_edition('e_abn_opaque', true, true)
          local rank = target.base.value
          if G.GAME.abn_rank_upgrades[rank] then
            ABN.level_up_rank(card, rank, dark_levels, true)
          end
          return true
        end
      }))
    end

    for i, target in ipairs(targets) do
      local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
          target:flip()
          play_sound('tarot2', percent, 0.6)
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.3)

    G.E_MANAGER:add_event(Event({
      trigger = 'after',
      delay = 0.2,
      func = function()
        local leftmost = G.jokers.cards[1]
        if leftmost then
          leftmost:add_sticker("abn_stk_lightner", true)
          leftmost:add_sticker("eternal", true)
          play_sound('card1')
          leftmost:juice_up(0.5, 0.5)
        end
        return true
      end
    }))

    G.E_MANAGER:add_event(Event({
      trigger = 'after',
      delay = 0.2,
      func = function()
        local rightmost = G.jokers.cards[#G.jokers.cards]
        if rightmost then
          rightmost:add_sticker("abn_stk_darkner", true)
          rightmost:add_sticker("eternal", true)
          play_sound('card1')
          rightmost:juice_up(0.5, 0.5)
        end
        return true
      end
    }))
    delay(0.5)
  end,
  
  abn_artist_credits = {
    artist = "LittleSamu",
  },
}

SMODS.Consumable {
  key = 'adapt',
  set = 'charnel',
  atlas = "AbandoniaCharnelSpectrals",
  pos = { x = 7, y = 0 },
  hidden = true,
  soul_set = 'Spectral',
  soul_rate = 0.003,
  in_pool = function(self, args)
    return next(SMODS.find_card('v_abn_sign_in_blood')) ~= nil
  end,

  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = G.P_CENTERS.m_abn_mercurial
    info_queue[#info_queue + 1] = G.P_CENTERS.e_foil
    return { vars = {} }
  end,

  can_use = function(self, card)
    if G.jokers and #G.jokers.cards > 0 then return true end
    return G.hand and G.hand.cards and #G.hand.cards > 0
  end,

  use = function(self, card, area, copier)
    local targets = {}
    for _, playing_card in ipairs(G.hand.cards) do
      targets[#targets + 1] = playing_card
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

    for i, target in ipairs(targets) do
      local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
          target:flip()
          play_sound('card1', percent)
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.2)

    for _, target in ipairs(targets) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.1,
        func = function()
          target:set_ability(G.P_CENTERS.m_abn_mercurial, nil, true)
          target:set_edition('e_foil', true, true)
          return true
        end
      }))
    end

    for i, target in ipairs(targets) do
      local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
          target:flip()
          play_sound('tarot2', percent, 0.6)
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.3)

    for _, joker in ipairs(G.jokers.cards) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.2,
        func = function()
          joker:add_sticker("abn_stk_mercurial", true)
          joker:set_edition('e_foil', true, true)
          play_sound('card1')
          joker:juice_up(0.5, 0.5)
          return true
        end
      }))
    end
    delay(0.5)
  end,
  
  abn_artist_credits = {
    artist = "LittleSamu",
  },
}

SMODS.Consumable {
  key = 'evoke',
  set = 'charnel',
  atlas = "AbandoniaCharnelSpectrals",
  pos = { x = 8, y = 0 },
  hidden = true,
  soul_set = 'Spectral',
  soul_rate = 0.003,
  in_pool = function(self, args)
    return next(SMODS.find_card('v_abn_sign_in_blood')) ~= nil
  end,

  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = G.P_SEALS.abn_skyblue
    info_queue[#info_queue + 1] = G.P_CENTERS.e_polychrome
    info_queue[#info_queue + 1] = { key = 'abn_stk_zen', set = 'Other', vars = { 2, 1 } }
    info_queue[#info_queue + 1] = { key = 'abn_bullseye', set = 'Other', vars = { 100 } }
    return { vars = {} }
  end,

  can_use = function(self, card)
    if G.jokers and #G.jokers.cards > 0 then return true end
    return G.hand and G.hand.cards and #G.hand.cards > 0
  end,

  use = function(self, card, area, copier)
    local targets = {}
    for _, playing_card in ipairs(G.hand.cards) do
      targets[#targets + 1] = playing_card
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

    for i, target in ipairs(targets) do
      local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
          target:flip()
          play_sound('card1', percent)
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.2)

    for _, target in ipairs(targets) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.1,
        func = function()
          target:set_seal('abn_skyblue', nil, true)
          target:set_edition('e_polychrome', true, true)
          return true
        end
      }))
    end

    for i, target in ipairs(targets) do
      local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
          target:flip()
          play_sound('tarot2', percent, 0.6)
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.3)

    for _, joker in ipairs(G.jokers.cards) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.2,
        func = function()
          joker:add_sticker("abn_stk_zen", true)
          joker:add_sticker("abn_bullseye", true)
          play_sound('card1')
          joker:juice_up(0.5, 0.5)
          return true
        end
      }))
    end
    delay(0.5)
  end,
  
  abn_artist_credits = {
    artist = "LittleSamu",
  },
}

SMODS.Consumable {
  key = 'wither',
  set = 'charnel',
  atlas = "AbandoniaCharnelSpectrals",
  pos = { x = 9, y = 0 }, 
  hidden = true,
  soul_set = 'Spectral',
  soul_rate = 0.003,
  in_pool = function(self, args)
    return next(SMODS.find_card('v_abn_sign_in_blood')) ~= nil
  end,

  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = G.P_CENTERS.m_abn_kintsugi 
    info_queue[#info_queue + 1] = G.P_CENTERS.e_holo
    info_queue[#info_queue + 1] = { key = 'abn_stk_fossil', set = 'Other', vars = { 3, 10, 1, 2 } }
    info_queue[#info_queue + 1] = { key = 'abn_immortal', set = 'Other' }
    return { vars = {} }
  end,

  can_use = function(self, card)
    if G.jokers and #G.jokers.cards > 0 then return true end
    return G.hand and G.hand.cards and #G.hand.cards > 0
  end,

  use = function(self, card, area, copier)
    local targets = {}
    for _, playing_card in ipairs(G.hand.cards) do
      targets[#targets + 1] = playing_card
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

    for i, target in ipairs(targets) do
      local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
          target:flip()
          play_sound('card1', percent)
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.2)

    for _, target in ipairs(targets) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.1,
        func = function()
          target:set_ability(G.P_CENTERS.m_abn_kintsugi, nil, true)
          target:set_edition('e_holo', true, true)
          return true
        end
      }))
    end

    for i, target in ipairs(targets) do
      local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
          target:flip()
          play_sound('tarot2', percent, 0.6)
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.3)

    for _, joker in ipairs(G.jokers.cards) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.2,
        func = function()
          joker:add_sticker("abn_stk_fossil", true)
          joker:add_sticker("abn_immortal", true)
          play_sound('card1')
          joker:juice_up(0.5, 0.5)
          return true
        end
      }))
    end
    delay(0.5)
  end,
  
  abn_artist_credits = {
    artist = "LittleSamu",
  },
}

SMODS.Consumable {
  key = 'paradox',
  set = 'charnel',
  atlas = "AbandoniaCharnelSpectrals",
  pos = { x = 0, y = 0 },
  hidden = true,
  soul_set = 'Spectral',
  soul_rate = 0.003,
  in_pool = function(self, args)
    return next(SMODS.find_card('v_abn_sign_in_blood')) ~= nil
  end,

  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = G.P_CENTERS.m_glass
    info_queue[#info_queue + 1] = G.P_SEALS.abn_oxidized
    info_queue[#info_queue + 1] = { key = 'abn_stk_first_aid', set = 'Other', vars = { 0, 10, 0, 10 } }
    return { vars = { 3 } }
  end,

  can_use = function(self, card)
    return G.jokers and #G.jokers.cards > 0
  end,

  use = function(self, card, area, copier)
    local joker_count = #G.jokers.cards
    local amount = math.min(3 * joker_count, #G.deck.cards)

    local pool = {}
    for _, playing_card in ipairs(G.deck.cards) do
      pool[#pool + 1] = playing_card
    end
    pseudoshuffle(pool, pseudoseed('abn_paradox'))
    local targets = {}
    for i = 1, amount do
      targets[#targets + 1] = pool[i]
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

    for _, joker in ipairs(G.jokers.cards) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.2,
        func = function()
          joker:add_sticker("abn_stk_first_aid", true)
          play_sound('card1')
          joker:juice_up(0.5, 0.5)
          return true
        end
      }))
    end
    delay(0.3)

    for _, target in ipairs(targets) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.1,
        func = function()
          target:set_ability(G.P_CENTERS.m_glass, nil, true)
          target:set_seal('abn_oxidized', nil, true)
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.5)
  end,
  
  abn_artist_credits = {
    artist = "LittleSamu",
  },
}

SMODS.Consumable {
  key = 'hypnosis',
  set = 'charnel',
  atlas = "AbandoniaCharnelSpectrals",
  pos = { x = 1, y = 0 },
  hidden = true,
  soul_set = 'Spectral',
  soul_rate = 0.003,
  in_pool = function(self, args)
    return next(SMODS.find_card('v_abn_sign_in_blood')) ~= nil
  end,

  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = { key = "abn_flipped_card", set = "Other" }
    info_queue[#info_queue + 1] = G.P_CENTERS.e_negative
    info_queue[#info_queue + 1] = G.P_CENTERS.m_abn_polkadot
    info_queue[#info_queue + 1] = G.P_CENTERS.m_stone
    info_queue[#info_queue + 1] = { key = 'abn_stk_lucky', set = 'Other', vars = { 1, 4, 20, 1, 15, 20 } }
    info_queue[#info_queue + 1] = { key = 'abn_x', set = 'Other', vars = { 5 } }
    return { vars = {} }
  end,

  can_use = function(self, card)
    if G.jokers and #G.jokers.cards > 0 then return true end
    return G.hand and G.hand.cards and #G.hand.cards > 0
  end,

  use = function(self, card, area, copier)
    local targets = {}
    for _, playing_card in ipairs(G.hand.cards) do
      targets[#targets + 1] = playing_card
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

    for _, target in ipairs(targets) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.1,
        func = function()
          if ABN.is_even(target) then
            target:set_ability(G.P_CENTERS.m_abn_polkadot, nil, true)
          elseif ABN.is_odd(target) then
            target:set_ability(G.P_CENTERS.m_stone, nil, true)
          end
          target:set_edition('e_negative', true, true)
          if target.facing == 'front' then
            target:flip()
          end
          target.ability.abn_perma_flipped = true
          play_sound('card1')
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.3)

    for _, joker in ipairs(G.jokers.cards) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.2,
        func = function()
          joker:add_sticker("abn_stk_lucky", true)
          joker:add_sticker("abn_x", true)
          play_sound('card1')
          joker:juice_up(0.5, 0.5)
          return true
        end
      }))
    end
    delay(0.5)
  end,
  
  abn_artist_credits = {
    artist = "LittleSamu",
  },
}

SMODS.Consumable {
  key = 'exorcism',
  set = 'charnel',
  atlas = "AbandoniaCharnelSpectrals",
  pos = { x = 2, y = 0 },
  hidden = true,
  soul_set = 'Spectral',
  soul_rate = 0.003,
  in_pool = function(self, args)
    return next(SMODS.find_card('v_abn_sign_in_blood')) ~= nil
  end,

  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = G.P_CENTERS.m_abn_infra
    info_queue[#info_queue + 1] = G.P_CENTERS.e_abn_chthonian
    info_queue[#info_queue + 1] = { key = 'abn_tnt', set = 'Other', vars = { 2 } }
    info_queue[#info_queue + 1] = { key = 'abn_cigarettes', set = 'Other' }
    return { vars = {} }
  end,

  can_use = function(self, card)
    if G.jokers and #G.jokers.cards > 0 then return true end
    return G.hand and G.hand.cards and #G.hand.cards > 0
  end,

  use = function(self, card, area, copier)
    local targets = {}
    for _, playing_card in ipairs(G.hand.cards) do
      targets[#targets + 1] = playing_card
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

    for i, target in ipairs(targets) do
      local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
          target:flip()
          play_sound('card1', percent)
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.2)

    for _, target in ipairs(targets) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.1,
        func = function()
          target:set_ability(G.P_CENTERS.m_abn_infra, nil, true)
          target:set_edition('e_abn_chthonian', true, true)
          return true
        end
      }))
    end

    for i, target in ipairs(targets) do
      local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
          target:flip()
          play_sound('tarot2', percent, 0.6)
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.3)

    for _, joker in ipairs(G.jokers.cards) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.2,
        func = function()
          joker:add_sticker("abn_stk_infra", true)
          joker:add_sticker("abn_tnt", true)
          joker:add_sticker("abn_cigarettes", true)
          play_sound('card1')
          joker:juice_up(0.5, 0.5)
          return true
        end
      }))
    end
    delay(0.5)
  end,
  
  abn_artist_credits = {
    artist = "LittleSamu",
  },
}

SMODS.Consumable {
  key = 'soul_shift',
  set = 'charnel',
  atlas = "AbandoniaCharnelSpectrals",
  pos = { x = 3, y = 0 },
  hidden = true,
  soul_set = 'Spectral',
  soul_rate = 0.003,
  in_pool = function(self, args)
    return next(SMODS.find_card('v_abn_sign_in_blood')) ~= nil
  end,

  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = G.P_SEALS.abn_duality
    info_queue[#info_queue + 1] = G.P_CENTERS.m_abn_tile
    info_queue[#info_queue + 1] = { key = 'abn_stk_wallpaper', set = 'Other', vars = { 0, 1, 0, 2 } }
    return { vars = {} }
  end,

  can_use = function(self, card)
    if G.jokers and #G.jokers.cards > 0 then return true end
    return G.hand and G.hand.cards and #G.hand.cards > 0
  end,

  use = function(self, card, area, copier)
    local targets = {}
    for _, playing_card in ipairs(G.hand.cards) do
      targets[#targets + 1] = playing_card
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

    for i, target in ipairs(targets) do
      local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
          target:flip()
          play_sound('card1', percent)
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.2)

    for _, target in ipairs(targets) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.1,
        func = function()
          target:set_ability(G.P_CENTERS.m_abn_tile, nil, true)
          target:set_seal('abn_duality', nil, true)
          return true
        end
      }))
    end

    for i, target in ipairs(targets) do
      local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
          target:flip()
          play_sound('tarot2', percent, 0.6)
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.3)

    for _, joker in ipairs(G.jokers.cards) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.2,
        func = function()
          joker:add_sticker("abn_stk_wallpaper", true)
          play_sound('card1')
          joker:juice_up(0.5, 0.5)
          return true
        end
      }))
    end
    delay(0.5)
  end,
  
  abn_artist_credits = {
    artist = "LittleSamu",
  },
}

SMODS.Consumable {
  key = 'white_hole',
  set = 'charnel',
  atlas = "AbandoniaCharnelSpectrals",
  pos = { x = 6, y = 1 },
  hidden = true,
  soul_set = 'Spectral',
  soul_rate = 0.003,
  in_pool = function(self, args)
    return next(SMODS.find_card('v_abn_sign_in_blood')) ~= nil
  end,

  loc_vars = function(self, info_queue, card)
    local jokers = G.jokers and #G.jokers.cards or 0
    info_queue[#info_queue + 1] = G.P_CENTERS.m_abn_hot_iron
    info_queue[#info_queue + 1] = G.P_SEALS.abn_orange
    info_queue[#info_queue + 1] = G.P_CENTERS.e_abn_vintage
    info_queue[#info_queue + 1] = { key = 'abn_stk_papermache', set = 'Other', vars = { 1.5, 1.5 } }
    return { vars = { jokers } }
  end,

  can_use = function(self, card)
    return true
  end,

  use = function(self, card, area, copier)
    local levels = G.jokers and #G.jokers.cards or 0
    local targets = {}
    for _, playing_card in ipairs(G.hand.cards) do
      targets[#targets + 1] = playing_card
    end

    if levels > 0 then
      update_hand_text({ sound = 'button', volume = 0.7, pitch = 0.8, delay = 0.3 },
        { handname = localize('k_all_hands'), chips = '...', mult = '...', level = '' })
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.2,
        func = function()
          play_sound('tarot1')
          card:juice_up(0.8, 0.5)
          G.TAROT_INTERRUPT_PULSE = true
          return true
        end
      }))
      update_hand_text({ delay = 0 }, { mult = '+', StatusText = true })
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.9,
        func = function()
          play_sound('tarot1')
          card:juice_up(0.8, 0.5)
          return true
        end
      }))
      update_hand_text({ delay = 0 }, { chips = '+', StatusText = true })
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.9,
        func = function()
          play_sound('tarot1')
          card:juice_up(0.8, 0.5)
          G.TAROT_INTERRUPT_PULSE = nil
          return true
        end
      }))
      update_hand_text({ sound = 'button', volume = 0.7, pitch = 0.9, delay = 0 }, { level = '+' .. levels })
      delay(1.3)
      for hand_key, _ in pairs(G.GAME.hands) do
        level_up_hand(card, hand_key, true, levels)
      end
      update_hand_text({ sound = 'button', volume = 0.7, pitch = 1.1, delay = 0 },
        { mult = 0, chips = 0, handname = '', level = '' })
    end

    for i, target in ipairs(targets) do
      local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
          target:flip()
          play_sound('card1', percent)
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.2)

    for _, target in ipairs(targets) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.1,
        func = function()
          target:set_ability(G.P_CENTERS.m_abn_hot_iron, nil, true)
          target:set_seal('abn_orange', nil, true)
          return true
        end
      }))
    end

    for i, target in ipairs(targets) do
      local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
          target:flip()
          play_sound('tarot2', percent, 0.6)
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.3)

    for _, joker in ipairs(G.jokers.cards) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.2,
        func = function()
          joker:set_edition('e_abn_vintage', true, true)
          joker:add_sticker("abn_stk_papermache", true)
          play_sound('card1')
          joker:juice_up(0.5, 0.5)
          return true
        end
      }))
    end
    delay(0.5)
  end,
  
  abn_artist_credits = {
    artist = "Shepcicle",
  },
}

SMODS.Consumable {
  key = 'cross',
  set = 'charnel',
  atlas = "AbandoniaCharnelSpectrals",
  pos = { x = 0, y = 1 },
  hidden = true,
  soul_set = 'Spectral',
  soul_rate = 0.003,
  in_pool = function(self, args)
    return next(SMODS.find_card('v_abn_sign_in_blood')) ~= nil
  end,

  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = G.P_CENTERS.m_abn_teatag
    info_queue[#info_queue + 1] = G.P_CENTERS.e_abn_gloss
    info_queue[#info_queue + 1] = { key = 'abn_stk_bramble', set = 'Other' }
    return { vars = {} }
  end,

  can_use = function(self, card)
    if G.jokers and #G.jokers.cards > 0 then return true end
    return G.hand and G.hand.cards and #G.hand.cards > 0
  end,

  use = function(self, card, area, copier)
    local targets = {}
    for _, playing_card in ipairs(G.hand.cards) do
      targets[#targets + 1] = playing_card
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

    for i, target in ipairs(targets) do
      local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
          target:flip()
          play_sound('card1', percent)
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.2)

    for _, target in ipairs(targets) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.1,
        func = function()
          target:set_ability(G.P_CENTERS.m_abn_teatag, nil, true)
          target:set_edition('e_abn_gloss', true, true)
          return true
        end
      }))
    end

    for i, target in ipairs(targets) do
      local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
          target:flip()
          play_sound('tarot2', percent, 0.6)
          target:juice_up(0.3, 0.3)
          return true
        end
      }))
    end
    delay(0.3)

    for _, joker in ipairs(G.jokers.cards) do
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.2,
        func = function()
          joker:add_sticker("abn_stk_bramble", true)
          play_sound('card1')
          joker:juice_up(0.5, 0.5)
          return true
        end
      }))
    end
    delay(0.5)
  end,

  abn_artist_credits = {
    artist = "Baggute",
  },
}
