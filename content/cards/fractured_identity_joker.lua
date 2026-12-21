SMODS.Joker {
  key = 'fractured_identity_joker',

  set_badges = function(self, card, badges)
    badges[#badges + 1] = create_badge(localize("k_abn_plagued"), G.C.ABN_PLAGUED, G.C.WHITE, 1.0)
  end,

  rarity = 3,
  atlas = 'ABNJokerSheet12',
  pos = { x = 7, y = 0 },
  cost = 10,
  discovered = false,
  blueprint_compat = true,

  config = { extra = { multechips = 1.7, glassemult = 1.4, steelechips = 1.7, stoneemult = 1.4 } },
  pools = { ["Plagued"] = true, },

  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = G.P_CENTERS.m_mult
    info_queue[#info_queue + 1] = G.P_CENTERS.m_glass
    info_queue[#info_queue + 1] = G.P_CENTERS.m_steel
    info_queue[#info_queue + 1] = G.P_CENTERS.m_stone
    return {
      vars = {
        card.ability.extra.multechips,
        card.ability.extra.glassemult,
        card.ability.extra.steelechips,
        card.ability.extra.stoneemult,
      }
    }
  end,

  in_pool = function(self)
    -- is jimbo stake?
    if not G.GAME.modifiers.Honor then return false end

    -- do we have any of the cards for it?
    for _, enh in ipairs({"m_mult", "m_glass", "m_steel", "m_stone"}) do
      if ABN.deck_state("enhancements", enh) > 0 then return true end -- Both conditions met!
    end
    return false
  end,

  calculate = function(self, card, context)
    if context.individual and context.cardarea == G.play then
      local target_card = context.other_card

      if target_card.config.center == G.P_CENTERS.m_mult then
        return {
          echips = card.ability.extra.multechips
        }
      elseif target_card.config.center == G.P_CENTERS.m_glass then
        return {
          emult = card.ability.extra.glassemult
        }
      elseif target_card.config.center == G.P_CENTERS.m_steel then
        return {
          echips = card.ability.extra.steelechips
        }
      elseif target_card.config.center == G.P_CENTERS.m_stone then
        return {
          emult = card.ability.extra.stoneemult
        }
      end
    end
  end,
  abn_artist_credits = {
    artist = "Grassy & Vega",
  },
}
