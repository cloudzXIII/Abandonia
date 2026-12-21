local abn_joa_set_ability_ref = Card.set_ability
function Card:set_ability(center, initial, delay_sprites)
  local old_center = self.config and self.config.center
  local was_enhanced = (self.ability and self.ability.abn_ever_enhanced) or (old_center and old_center.set == "Enhanced")
  local had_edition = self.ability and self.ability.abn_ever_edition

  local ret = abn_joa_set_ability_ref(self, center, initial, delay_sprites)

  if self.ability then
    if had_edition then self.ability.abn_ever_edition = true end
    if was_enhanced then self.ability.abn_ever_enhanced = true end
  end

  local new_center = self.config and self.config.center
  if self.ability and new_center and new_center.set == "Enhanced" then
    self.ability.abn_ever_enhanced = true
    if not was_enhanced and not initial and self.playing_card and G.GAME and G.STAGE == G.STAGES.RUN then
      SMODS.calculate_context({ abn_enhancement_placed = true, other_card = self, enhancement = new_center.key })
    end
  end
  return ret
end

local abn_joa_set_edition_ref = Card.set_edition
function Card:set_edition(edition, immediate, silent, delay)
  local had_before = self.edition ~= nil or (self.ability and self.ability.abn_ever_edition)
  local ret = abn_joa_set_edition_ref(self, edition, immediate, silent, delay)
  if self.ability and self.edition then
    self.ability.abn_ever_edition = true
    if not had_before and self.ability.set == "Joker" and self.area == G.jokers and G.GAME then
      SMODS.calculate_context({ abn_joker_edition_added = true, other_card = self, edition = self.edition.key })
    end
  end
  return ret
end

local function abn_joa_sticker_for(enhancement_key)
  local center = G.P_CENTERS[enhancement_key]
  if center and center.abn_sticker and SMODS.Stickers[center.abn_sticker] then
    return center.abn_sticker
  end
  local name = (enhancement_key:gsub("^m_abn_", "")):gsub("^m_", "")
  local sticker_key = "abn_stk_" .. name
  if SMODS.Stickers[sticker_key] then return sticker_key end
end

SMODS.Joker {
  key = 'joker_once_again',

  rarity = 3,
  atlas = 'ABNJokerSheet7',
  pos = { x = 9, y = 3 },
  cost = 8,
  discovered = false,
  blueprint_compat = false,
  config = { extra = {} },
  loc_vars = function(self, info_queue, card)
    return { vars = {} }
  end,

  calculate = function(self, card, context)
    if context.blueprint then return end

    if context.abn_enhancement_placed then
      local sticker_key = abn_joa_sticker_for(context.enhancement)
      local target = G.jokers.cards[1]
      if sticker_key and target then
        target:add_sticker(sticker_key, true)
        target:juice_up(0.3, 0.3)
        return { message = localize('k_upgrade_ex') }
      end
    end

    if context.abn_joker_edition_added then
      local target = G.hand and G.hand.cards[1]
      if target then
        target:set_edition(context.edition, true)
        return { message = localize('k_upgrade_ex') }
      end
    end
  end,

  abn_artist_credits = {
    artist = "Bunnet & Smolicon",
  },
}