local function peel_off_can_remove(key)
  local sticker = SMODS.Stickers[key]
  if not sticker then return false end
  if ABN.EnhStickers[key] then return false end
  if sticker.set == "aura" then return false end
  return true
end

SMODS.Joker {
  key = 'peel_off',

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.x_mult,
        card.ability.extra.x_mult_gain
      }
    }
  end,

  rarity = 2,
  atlas = 'ABNJokerSheet3',
  pos = { x = 5, y = 0 },
  cost = 6,
  discovered = false,
  blueprint_compat = true,

  config = {
    extra = {
      x_mult = 1,
      x_mult_gain = 0.1
    },
  },

  calculate = function(self, card, context)
    if context.setting_blind and not context.blueprint then
      local removed_count = 0

      ABN.all_jokers(function(v)
        local removed_here = false
        for key, _ in pairs(SMODS.Stickers) do
          if v.ability[key] and peel_off_can_remove(key) then
            v:remove_sticker(key)
            removed_count = removed_count + 1
            removed_here = true
          end
        end
        if removed_here then v:juice_up() end
      end)

      if removed_count > 0 then
        SMODS.scale_card(card, {
          ref_table = card.ability.extra,
          ref_value = 'x_mult',
          scalar_value = 'x_mult_gain',
          operation = function(ref_table, ref_value, initial, change)
            ref_table[ref_value] = initial + (removed_count * change)
          end,
          message_key = "a_xmult"
        })
      end
    end

    if context.joker_main then
      return {
        xmult = card.ability.extra.x_mult
      }
    end
  end,

  abn_artist_credits = {
    artist = "BlackATM"
  },

  in_pool = function(self, args)
    for _, joker in ipairs(G.jokers and G.jokers.cards or {}) do
      for key, _ in pairs(SMODS.Stickers) do
        if joker.ability[key] and peel_off_can_remove(key) then
          return true
        end
      end
    end
    return false
  end
}