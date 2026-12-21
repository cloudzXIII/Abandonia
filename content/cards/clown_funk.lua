-- Rip destroyed joker tracking from fortlatro
local start_dissolve_original = Card.start_dissolve

function Card:start_dissolve(...)
  -- Only track if it's a Joker
  if self.config and self.config.center and self.config.center.set == "Joker" then
    -- Check if this joker has an edition
    if self.edition then
      -- Find all instances of j_abn_clown_funk on the board
      local clown_funks = SMODS.find_card('j_abn_clown_funk')
      for _, clown in ipairs(clown_funks) do
        -- If at least one Clown Funk has an edition, block destruction entirely
        if clown.edition then
          return
        end
      end
    end

    G.GAME.destroyed_jokers = G.GAME.destroyed_jokers or {}
    local key = self.config.center.key

    local already_added = false
    for _, stored_key in ipairs(G.GAME.destroyed_jokers) do
      if stored_key == key then
        already_added = true
        break
      end
    end

    if not already_added then
      table.insert(G.GAME.destroyed_jokers, key)
    end
  end

  -- Call original method
  return start_dissolve_original(self, ...)
end

SMODS.Joker {
  key = 'clown_funk',
  rarity = 3,
  atlas = 'ABNJokerSheet14',
  pos = { x = 0, y = 4 },
  cost = 10,
  blueprint_compat = true,
  config = {extra = {chips = 0, asc = 0.25}},

  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = G.P_CENTERS.e_abn_gloss
    info_queue[#info_queue + 1] = G.P_CENTERS.e_abn_pearlescent
    info_queue[#info_queue + 1] = G.P_CENTERS.e_abn_iridescent
    info_queue[#info_queue + 1] = G.P_CENTERS.e_abn_chromatic
    return {vars = {card.ability.extra.chips, card.ability.extra.asc}}
  end,

  in_pool = function(self, args)
    return G.GAME.abn_underhands_unlocked and ABN.has_planet_transfer()
  end,

  calculate = function(self, card, context)
    if context.before and not context.blueprint then
      card.ability.extra.chips_gain = G.GAME.hands[context.scoring_name].mult
      SMODS.scale_card(card, {
        ref_table = card.ability.extra,
        ref_value = "chips",
        scalar_value = "chips_gain",
        message_colour = G.C.CHIPS
      })
      if #context.scoring_hand < 5 then return end
      local spanish_suits = {
        abn_Chalice = {count = 0, edi = "e_abn_gloss", mode = "l"},
        abn_Coin = {count = 0, edi = "e_abn_pearlescent", mode = "r"},
        abn_Baton = {count = 0, edi = "e_abn_iridescent", mode = "l"},
        abn_Sword = {count = 0, edi = "e_abn_chromatic", mode = "r"}
      }
      for _, c in ipairs(context.scoring_hand) do
        for suit, data in pairs(spanish_suits) do
          if c:is_suit(suit) then
             data.count = data.count + 1
          end
        end
      end
      local editions = {}
      for suit, data in pairs(spanish_suits) do
        if data.count >= 5 then
          table.insert(editions, data)
        end
      end
      local effect = pseudorandom_element(editions, self.key)
      if not effect then return end
      local target = context.scoring_hand[effect.mode == "l" and 1 or #context.scoring_hand]
      target:set_edition(effect.edi)
    elseif context.joker_main then
      return {chips = card.ability.extra.chips}
    elseif context.after and card.edition and G.GAME.chips + SMODS.last_hand_score >= G.GAME.blind.chips then
      local planet = nil
      for key, data in pairs(G.P_CENTERS) do
        if data.set == "Planet" and data.config and data.config.hand_type == context.scoring_name then
          planet = key
          break
        end
      end
      planet = planet and {key = planet} or {set = "Planet"}
      planet.edition = card.edition.key
      SMODS.add_card(planet)
      return {message = localize("k_plus_planet"), colour = G.C.SECONDARY_SET.Planet}
    end
  end,
  abn_artist_credits = {
    artist = "Comykel",
  },
}
