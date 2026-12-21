SMODS.Joker {
  key = 'monkey_buisness',
  rarity = 1,
  atlas = 'ABNJokerSheet13',
  pos = { x = 6, y = 1 },
  cost = 4,
  discovered = false,
  blueprint_compat = true,

  in_pool = function(self, args)
    for _, consumable in ipairs(G.consumeables and G.consumeables.cards or {}) do
      if consumable.edition then return true end
    end
    return false
  end,
  
  calculate = function(self, card, context)
    if context.setting_blind then
      local targets = {}
      for _, consumable in ipairs(G.consumeables.cards) do
        if consumable.edition then targets[#targets + 1] = consumable end
      end
      if #targets == 0 then return end

      for _, consumable in ipairs(targets) do
        G.E_MANAGER:add_event(Event({
          trigger = 'after',
          delay = 0.2,
          func = function()
            consumable:set_edition(poll_edition('abn_monkey_business', nil, false, true), true)
            consumable:juice_up(0.3, 0.3)
            return true
          end
        }))
      end
    end
  end,

  abn_artist_credits = {
    artist = "Crazy Dave",
  },
}