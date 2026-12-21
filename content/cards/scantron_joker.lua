SMODS.Joker {
  key = 'scantron_joker',

  set_badges = function(self, card, badges)
    badges[#badges + 1] = create_badge(localize("k_abn_plagued"), G.C.ABN_PLAGUED, G.C.WHITE, 1.0)
  end,

  rarity = 3,
  atlas = 'ABNJokerSheet12',
  pos = { x = 8, y = 0 },
  cost = 10,
  discovered = false,
  blueprint_compat = true,

  config = { extra = { echips = 1.7, emult = 1.4, } },
  pools = { ["Plagued"] = true, },

  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = G.P_CENTERS.m_lucky
    info_queue[#info_queue + 1] = G.P_CENTERS.m_bonus
    info_queue[#info_queue + 1] = G.P_CENTERS.m_gold
    info_queue[#info_queue + 1] = G.P_CENTERS.m_wild
    return {
      vars = {
        card.ability.extra.echips,
        card.ability.extra.emult,
      }
    }
  end,

  in_pool = function(self)
    if not G.GAME.modifiers.Honor then return false end
    for _, enh in ipairs({"m_lucky", "m_gold", "m_wild", "m_bonus"}) do
      if ABN.deck_state("enhancements", enh) > 0 then
        return true
      end
    end
    return false
  end,

  calculate = function(self, card, context)
    if context.individual and context.cardarea == G.play then
      local ret = {}
      if SMODS.has_enhancement(context.other_card, "m_lucky") or SMODS.has_enhancement(context.other_card, "m_gold") then
        return {
          echips = card.ability.extra.echips
        }
      end

      if SMODS.has_enhancement(context.other_card, "m_bonus") or SMODS.has_enhancement(context.other_card, "m_wild") then
        return {
          emult = card.ability.extra.emult
        }
      end
    end
  end,
  abn_artist_credits = {
    artist = "Inky",
  },
}
