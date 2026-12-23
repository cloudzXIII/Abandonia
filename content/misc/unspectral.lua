loc_colour()
G.C.UNSPECTRAL = HEX("97835e")
G.C.UNSPECTRAL_SECONDARY = HEX("97835e")
G.ARGS.LOC_COLOURS["abn_Unspectral"] = G.C.UNSPECTRAL

SMODS.ConsumableType {
  key = "unspectral",
  collection_rows = { 5, 5 },
  shop_rate = 0.3,
  primary_colour = G.C.UNSPECTRAL,
  secondary_colour = G.C.UNSPECTRAL_SECONDARY,
}

SMODS.Consumable {
  key = "unfamiliar",
  set = "unspectral",
  config = { extra = { cards = 3, amount = 3, counters = { "mult", "chip", "xmult", "xchips", "ascension", "modulate", "amp", "money", "retrigger" } } },
  pos = { x = 0, y = 0 },
  atlas = "AbandoniaUnspectral",
  cost = 4,
  discovered = false,

  in_pool = function(self, args)
    return G.GAME.abn_inverse and true or false
  end,

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.cards,
        card.ability.extra.amount,
      }
    }
  end,

  can_use = function(self, card)
    if not G.hand or #G.hand.highlighted ~= 1 then return false end
    local selected = G.hand.highlighted[1]
    local suit = SMODS.Suits[selected.base.suit]
    return suit ~= nil and not suit.original_mod
  end,

  use = function(self, card, area, copier)
    local selected = G.hand.highlighted[1]
    local rank_key = selected.base.value
    local modded_suits = {}
    for suit_key, suit in pairs(SMODS.Suits) do
      if suit.original_mod and suit_key ~= "abn_suitless" then
        table.insert(modded_suits, suit_key)
      end
    end
    table.sort(modded_suits)

    G.E_MANAGER:add_event(Event({
      trigger = 'after',
      delay = 0.4,
      func = function()
        card:juice_up(0.3, 0.5)
        play_sound('tarot1')
        if #modded_suits > 0 then
          local pool = {}
          local new_cards = {}
          for i = 1, card.ability.extra.cards do
            if #pool == 0 then
              for _, suit_key in ipairs(modded_suits) do table.insert(pool, suit_key) end
            end
            local suit_key = table.remove(pool, pseudorandom(self.key .. '_suit', 1, #pool))
            local front = G.P_CARDS[SMODS.Suits[suit_key].card_key .. '_' .. SMODS.Ranks[rank_key].card_key]
            if front then
              local new_card = create_playing_card({ front = front, center = G.P_CENTERS.c_base }, G.hand, nil, i ~= 1, { G.C.SECONDARY_SET.Spectral })
              local counter_key = pseudorandom_element(card.ability.extra.counters, pseudoseed(self.key .. '_counter'))
              new_card:abn_add_counter(counter_key, card.ability.extra.amount)
              table.insert(new_cards, new_card)
            end
          end
          playing_card_joker_effects(new_cards)
        end
        SMODS.destroy_cards(selected)
        return true
      end
    }))
    delay(0.5)
  end,

  abn_artist_credits = {
    artist = "NiceCream",
  },
}

SMODS.Consumable {
  key = "unhex",
  set = "unspectral",
  config = { extra = { ascension_counter = "ascension", ascension_amount = 4, stunt_counter = "stun", stunt_amount = 2 } },
  pos = { x = 1, y = 0 },
  atlas = "AbandoniaUnspectral",
  cost = 4,
  discovered = false,

  in_pool = function(self, args)
    return G.GAME.abn_inverse and true or false
  end,

  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = { set = "Other", key = "abn_counter_" .. card.ability.extra.ascension_counter, vars = { ABN.Counters[card.ability.extra.ascension_counter].amount } }
    info_queue[#info_queue + 1] = { set = "Other", key = "abn_counter_" .. card.ability.extra.stunt_counter, vars = { ABN.Counters[card.ability.extra.stunt_counter].amount } }
    return {
      vars = {
        card.ability.extra.ascension_amount,
        card.ability.extra.stunt_amount,
      }
    }
  end,

  can_use = function(self, card)
    return G.jokers and #G.jokers.highlighted == 1
  end,

  use = function(self, card, area, copier)
    local selected = G.jokers.highlighted[1]
    G.E_MANAGER:add_event(Event({
      trigger = 'after',
      delay = 0.4,
      func = function()
        play_sound('tarot1')
        card:juice_up(0.3, 0.5)
        for _, joker in ipairs(G.jokers.cards) do
          joker:juice_up(0.8, 0.5)
          if joker == selected then
            joker:abn_add_counter(card.ability.extra.ascension_counter, card.ability.extra.ascension_amount)
          else
            joker:abn_add_counter(card.ability.extra.stunt_counter, card.ability.extra.stunt_amount)
          end
        end
        return true
      end
    }))
    delay(0.5)
  end,

  abn_artist_credits = {
    artist = "NiceCream",
  },
}

SMODS.Consumable {
  key = "unsigil",
  set = "unspectral",
  config = { extra = { counter = "xmult" } },
  pos = { x = 2, y = 0 },
  atlas = "AbandoniaUnspectral",
  cost = 4,
  discovered = false,

  in_pool = function(self, args)
    return G.GAME.abn_inverse and true or false
  end,

  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = { set = "Other", key = "abn_counter_" .. card.ability.extra.counter, vars = { ABN.Counters[card.ability.extra.counter].amount } }
    return { vars = {} }
  end,

  can_use = function(self, card)
    return G.hand and #G.hand.cards > 0
  end,

  use = function(self, card, area, copier)
    local suit_counts = {}
    for _, hand_card in ipairs(G.hand.cards) do
      suit_counts[hand_card.base.suit] = (suit_counts[hand_card.base.suit] or 0) + 1
    end
    G.E_MANAGER:add_event(Event({
      trigger = 'after',
      delay = 0.4,
      func = function()
        play_sound('tarot1')
        card:juice_up(0.3, 0.5)
        for _, hand_card in ipairs(G.hand.cards) do
          hand_card:juice_up(0.8, 0.5)
          hand_card:abn_add_counter(card.ability.extra.counter, suit_counts[hand_card.base.suit])
        end
        return true
      end
    }))
    delay(0.5)
  end,

  abn_artist_credits = {
    artist = "NiceCream",
  },
}

SMODS.Consumable {
  key = "ungrim",
  set = "unspectral",
  config = { extra = { counter = "xchips", amount = 2, ranks = { "abn_11", "abn_12", "abn_13", "abn_14" } } },
  pos = { x = 3, y = 0 },
  atlas = "AbandoniaUnspectral",
  cost = 4,
  discovered = false,

  in_pool = function(self, args)
    return G.GAME.abn_inverse and true or false
  end,

  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = { set = "Other", key = "abn_counter_" .. card.ability.extra.counter, vars = { ABN.Counters[card.ability.extra.counter].amount } }
    return {
      vars = {
        card.ability.extra.amount,
      }
    }
  end,

  can_use = function(self, card)
    return G.hand and #G.hand.highlighted == 1 and G.hand.highlighted[1].base.value == "Ace"
  end,

  use = function(self, card, area, copier)
    local selected = G.hand.highlighted[1]
    local suit_key = selected.base.suit
    G.E_MANAGER:add_event(Event({
      trigger = 'after',
      delay = 0.4,
      func = function()
        play_sound('tarot1')
        card:juice_up(0.3, 0.5)
        local new_cards = {}
        for i, rank_key in ipairs(card.ability.extra.ranks) do
          local front = SMODS.Ranks[rank_key] and G.P_CARDS[SMODS.Suits[suit_key].card_key .. '_' .. SMODS.Ranks[rank_key].card_key]
          if front then
            local new_card = create_playing_card({ front = front, center = G.P_CENTERS.c_base }, G.hand, nil, i ~= 1, { G.C.SECONDARY_SET.Spectral })
            new_card:abn_add_counter(card.ability.extra.counter, card.ability.extra.amount)
            table.insert(new_cards, new_card)
          end
        end
        playing_card_joker_effects(new_cards)
        SMODS.destroy_cards(selected)
        return true
      end
    }))
    delay(0.5)
  end,

  abn_artist_credits = {
    artist = "NiceCream",
  },
}

SMODS.Consumable {
  key = "uncantation",
  set = "unspectral",
  config = { extra = { cards = 4, counter = "retrigger", amount = 2 } },
  pos = { x = 4, y = 0 },
  atlas = "AbandoniaUnspectral",
  cost = 4,
  discovered = false,

  in_pool = function(self, args)
    return G.GAME.abn_inverse and true or false
  end,

  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = { set = "Other", key = "abn_counter_" .. card.ability.extra.counter, vars = { ABN.Counters[card.ability.extra.counter].amount } }
    return {
      vars = {
        card.ability.extra.cards,
        card.ability.extra.amount,
      }
    }
  end,

  can_use = function(self, card)
    return G.hand and #G.hand.highlighted == 1
  end,

  use = function(self, card, area, copier)
    local selected = G.hand.highlighted[1]
    local suit_key = selected.base.suit
    local old_rank = selected.base.value
    G.E_MANAGER:add_event(Event({
      trigger = 'after',
      delay = 0.4,
      func = function()
        play_sound('tarot1')
        card:juice_up(0.3, 0.5)
        local rank_pool = {}
        for rank_key, rank in pairs(SMODS.Ranks) do
          if rank_key ~= old_rank and G.P_CARDS[SMODS.Suits[suit_key].card_key .. '_' .. rank.card_key] then
            table.insert(rank_pool, rank_key)
          end
        end
        table.sort(rank_pool)
        local new_cards = {}
        for i = 1, card.ability.extra.cards do
          if #rank_pool == 0 then break end
          local rank_key = table.remove(rank_pool, pseudorandom(self.key .. '_rank', 1, #rank_pool))
          local front = G.P_CARDS[SMODS.Suits[suit_key].card_key .. '_' .. SMODS.Ranks[rank_key].card_key]
          local new_card = create_playing_card({ front = front, center = G.P_CENTERS.c_base }, G.hand, nil, i ~= 1, { G.C.SECONDARY_SET.Spectral })
          new_card:abn_add_counter(card.ability.extra.counter, card.ability.extra.amount)
          table.insert(new_cards, new_card)
        end
        playing_card_joker_effects(new_cards)
        SMODS.destroy_cards(selected)
        return true
      end
    }))
    delay(0.5)
  end,

  abn_artist_credits = {
    artist = "NiceCream",
  },
}

SMODS.Consumable {
  key = "untalisman",
  set = "unspectral",
  config = { extra = { counter = "amp", amount = 2 } },
  pos = { x = 5, y = 0 },
  atlas = "AbandoniaUnspectral",
  cost = 4,
  discovered = false,

  in_pool = function(self, args)
    return G.GAME.abn_inverse and true or false
  end,

  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = { set = "Other", key = "abn_counter_" .. card.ability.extra.counter, vars = { ABN.Counters[card.ability.extra.counter].amount } }
    return {
      vars = {
        card.ability.extra.amount,
      }
    }
  end,

  can_use = function(self, card)
    return G.hand and #G.hand.highlighted == 1
  end,

  use = function(self, card, area, copier)
    local selected = G.hand.highlighted[1]
    G.E_MANAGER:add_event(Event({
      trigger = 'after',
      delay = 0.4,
      func = function()
        play_sound('tarot1')
        card:juice_up(0.3, 0.5)
        selected:juice_up(0.8, 0.5)
        selected:abn_add_counter(card.ability.extra.counter, card.ability.extra.amount)
        if selected.seal then
          local same_seal = {}
          for _, deck_card in ipairs(G.playing_cards) do
            if deck_card ~= selected and deck_card.seal == selected.seal then
              table.insert(same_seal, deck_card)
            end
          end
          if #same_seal > 0 then
            local other = pseudorandom_element(same_seal, pseudoseed(self.key .. '_seal'))
            other:juice_up(0.8, 0.5)
            other:abn_add_counter(card.ability.extra.counter, card.ability.extra.amount)
          end
        end
        return true
      end
    }))
    delay(0.5)
  end,

  abn_artist_credits = {
    artist = "NiceCream",
  },
}