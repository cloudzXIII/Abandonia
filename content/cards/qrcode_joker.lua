ABN = ABN or {}

function ABN.get_last_used_consumable()
  return G.GAME and G.GAME.abn_last_used_consumable
end

local abn_last_used_use_consumeable_ref = Card.use_consumeable
function Card:use_consumeable(area, copier)
  if G.GAME and not copier and self.config and self.config.center and self.config.center.key then
    G.GAME.abn_last_used_consumable = self.config.center.key
  end
  return abn_last_used_use_consumeable_ref(self, area, copier)
end


SMODS.Joker {
  key = 'qrcode_joker',

  loc_vars = function(self, info_queue, card)
    return { vars = { card.ability.extra.mult_multiplier, card.ability.extra.mult } }
  end,

  rarity = 2,
  atlas = 'ABNJokerSheet2',
  pos = { x = 1, y = 3 },
  pixel_size = { h = 95 / 1.2 },
  cost = 6,
  discovered = false,
  blueprint_compat = true,

  config = { extra = { mult = 0, mult_multiplier = 2 } },
  calculate = function(self, card, context)
    if context.buying_card and context.card ~= card and context.card.ability.set == "Joker" and context.card.edition then
      local consumable_key = ABN.get_last_used_consumable()
      if not consumable_key or not G.P_CENTERS[consumable_key] then return end

      local edition_key = context.card.edition.key
      local is_negative = edition_key == "e_negative"
      local has_space = #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit

      if is_negative or has_space then
        if not is_negative then
          G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
        end
        G.E_MANAGER:add_event(Event({
          func = function()
            local new_consumable = SMODS.add_card {
              key = consumable_key,
              area = G.consumeables,
              edition = edition_key,
              key_append = 'abn_qrcode',
            }
            if not is_negative then
              G.GAME.consumeable_buffer = G.GAME.consumeable_buffer - 1
            end

            if new_consumable and not context.blueprint and card.edition and card.edition.key == edition_key then
              new_consumable:set_cost()
              card.ability.extra.mult = card.ability.extra.mult + card.ability.extra.mult_multiplier * new_consumable.sell_cost
              SMODS.calculate_effect({
                message = localize('k_upgrade_ex'),
                colour = G.C.MULT,
              }, card)
            end
            return true
          end
        }))
        return nil, true
      end
    end

    if context.joker_main and card.ability.extra.mult > 0 then
      return { mult = card.ability.extra.mult }
    end
  end,
  abn_artist_credits = {
    artist = "CubeGetsReal",
  },
}