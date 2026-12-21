local function abn_gallows_sticker_key(card)
  for key in pairs(ABN.EnhStickers or {}) do
    if card.ability[key] then return key end
  end
end

local function abn_gallows_enhancement_for(sticker_key)
  local name = sticker_key:gsub("^abn_stk_", "")
  name = name:gsub("^monitor_.+$", "monitor")
  for _, enhancement_key in ipairs({ "m_" .. name, "m_abn_" .. name }) do
    local center = G.P_CENTERS[enhancement_key]
    if center and center.set == "Enhanced" then return center end
  end
end

local function abn_gallows_random_front()
  local deck_suits, seen = {}, {}
  for _, playing_card in ipairs(G.playing_cards or {}) do
    local suit = playing_card.base and playing_card.base.suit
    if suit and not seen[suit] then
      seen[suit] = true
      deck_suits[#deck_suits + 1] = suit
    end
  end

  local fronts_by_suit, valid_suits = {}, {}
  for _, front in pairs(G.P_CARDS) do
    if seen[front.suit] then
      if not fronts_by_suit[front.suit] then
        fronts_by_suit[front.suit] = {}
        valid_suits[#valid_suits + 1] = front.suit
      end
      table.insert(fronts_by_suit[front.suit], front)
    end
  end
  if #valid_suits == 0 then return nil end

  table.sort(valid_suits)
  local suit = pseudorandom_element(valid_suits, pseudoseed('abn_gallows_suit'))
  table.sort(fronts_by_suit[suit], function(a, b) return a.name < b.name end)
  return pseudorandom_element(fronts_by_suit[suit], pseudoseed('abn_gallows_rank'))
end

SMODS.Joker {
  key = 'gallows_joker',
  rarity = 1,
  atlas = 'ABNJokerSheet1',
  pos = { x = 8, y = 3 },
  cost = 4,
  discovered = false,
  blueprint_compat = true,
  config = { extra = {} },

  loc_vars = function(self, info_queue, card)
    return { vars = {} }
  end,
  
  in_pool = function(self, args)
    for _, joker in ipairs(G.jokers and G.jokers.cards or {}) do
      if joker.edition or abn_gallows_sticker_key(joker) then return true end
    end
    return false
  end,

  calculate = function(self, card, context)
    if context.joker_type_destroyed and context.card and context.card.ability.set == "Joker" then
      local edition_key = context.card.edition and context.card.edition.key
      local sticker_key = abn_gallows_sticker_key(context.card)
      local enhancement_center = sticker_key and abn_gallows_enhancement_for(sticker_key)
      if not edition_key and not enhancement_center then return end

      local front = abn_gallows_random_front()
      if not front then return end

      G.E_MANAGER:add_event(Event({
        func = function()
          local new_card = create_playing_card(
            { front = front, center = enhancement_center or G.P_CENTERS.c_base },
            G.deck, nil, nil, { G.C.SECONDARY_SET.Enhanced }
          )
          if edition_key then new_card:set_edition(edition_key, true) end
          playing_card_joker_effects({ new_card })
          return true
        end
      }))
      return { message = localize('k_copied_ex') }
    end
  end,


  abn_artist_credits = {
    artist = "lolhappy909_lol"
  },
}