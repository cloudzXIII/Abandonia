SMODS.Joker {
  key = 'inferno_comedian',

  loc_vars = function(self, info_queue, card)
	if not card.edition or card.edition.key ~= "e_abn_sunscourge" then
    	info_queue[#info_queue + 1] = G.P_CENTERS.e_abn_sunscourge
	end
    info_queue[#info_queue + 1] = G.P_CENTERS.m_abn_oilfire 
    return { vars = { card.ability.extra.xmult, card.ability.extra.mult } }
  end,

  set_badges = function(self, card, badges)
    badges[#badges + 1] = create_badge(localize("k_abn_comedian"), G.C.ORANGE, G.C.WHITE, 1.0)
  end,

  rarity = "abn_SuperRare",
  atlas = 'ABNJokerSheet4',
  pos = { x = 1, y = 2 },
  cost = 20,
  discovered = false,
  blueprint_compat = true,
  abn_retain_card_base = "m_abn_oilfire",

  config = { extra = { xmult = 1.7, mult = 0 } },
  pools = { ["Comedians"] = true },

  update = function(self, card)
    if card.area == G.shop_jokers then
      card.cost = 30
    end
  end,

  calculate = function(self, card, context)
    if context.individual and context.cardarea == G.play then
      return {xmult = card.ability.extra.xmult}
    end
	
    if context.joker_main then
      return {mult = card.ability.extra.mult}
    end

    if context.remove_playing_cards and not context.blueprint then
      local gained_mult = 0
      for _, removed_card in ipairs(context.removed) do
        if removed_card.config.center == G.P_CENTERS.m_abn_oilfire then
          local card_value = (not SMODS.has_no_rank(removed_card)) and removed_card.base.nominal or 0
          gained_mult = gained_mult + card_value
        end
      end
      if gained_mult > 0 then
		card.ability.extra.gained_mult = gained_mult
		SMODS.scale_card(card, {
		  ref_table = card.ability.extra,
		  ref_value = "mult",
		  scalar_value = "gained_mult"
		})
      end
    end

    if context.after and not context.repetition and not context.blueprint and SMODS.last_hand_oneshot then
	  local upgraded = false
      if #G.hand.cards > 0 then
        for _, h_card in ipairs(G.hand.cards) do
          if not SMODS.has_enhancement(h_card, "m_abn_oilfire") or not h_card.edition or h_card.edition.key ~= "e_abn_sunscourge" then
            G.E_MANAGER:add_event(Event({
              func = function()
		        h_card:set_edition({abn_sunscourge = true}, true)
		        h_card:set_ability(G.P_CENTERS.m_abn_oilfire)
		        h_card:juice_up()
                return true
              end
            }))
            upgraded = true
          end
        end

        local eligible_jokers = {}
        ABN.all_jokers(function(joker)
		  if not joker.edition or joker.edition.key ~= "e_abn_sunscourge" then
            table.insert(eligible_jokers, joker)
          end
		end)
		local joker = pseudorandom_element(eligible_jokers, self.key)
		if joker then
          G.E_MANAGER:add_event(Event({
            func = function()
		      joker:set_edition({abn_sunscourge = true}, true)
              joker:juice_up()
              return true
            end
          }))
		  upgraded = true
		end

		if upgraded then
		  return {message = localize('k_upgrade_ex')}
		end
      end
    end
  end,

  abn_artist_credits = {
    artist = "Toyrapple",
  },
}
