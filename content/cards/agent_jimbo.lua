local card_cost_ref = Card.set_cost
function Card:set_cost()
	card_cost_ref(self)

	if self.ability.consumeable and self.edition and #SMODS.find_card("j_abn_agent_jimbo") > 0 then
		--Delaying helps counter other set_cost hooks so the price cap takes priority.
		G.E_MANAGER:add_event(Event({
			func = function()
				self.cost = math.min(self.cost, self.base_cost)
				return true
			end
		}))
	end
end

SMODS.Joker {
    key = 'agent_jimbo',
    rarity = 2,
    atlas = 'ABNJokerSheet9',
    pos = { x = 6, y = 0 },
    cost = 6,
    discovered = false,
    blueprint_compat = true,
    config = {
        extra = {
            xchips = 1,
            xchipsadd = 1,
        }
    },

    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.xchips,
                card.ability.extra.xchipsadd,
            }
        }
    end,

	add_to_deck = function(self, card, from_debuff)
		G.E_MANAGER:add_event(Event({
			func = function()
				for _, c in ipairs(G.shop_jokers.cards) do
					c:set_cost()
				end
				return true
			end
		}))
	end,

	remove_from_deck = function(self, card, from_debuff)
		G.E_MANAGER:add_event(Event({
			func = function()
				for _, c in ipairs(G.shop_jokers.cards) do
					c:set_cost()
				end
				return true
			end
		}))
	end,

    calculate = function(self, card, context)
        if context.modify_shop_card and not context.blueprint and context.card.ability.consumeable then
            context.card:set_cost()
        end

        if context.individual and context.cardarea == G.play and not context.blueprint then
            if context.other_card:get_id() == 6 then
                
                local unique_sets = {}
                local unique_count = 0
                
                if G.consumeables and G.consumeables.cards then
                    for _, c in ipairs(G.consumeables.cards) do
                        if c.ability and c.ability.set and c.edition and c.ability.set ~= "Joker" then
                            if not unique_sets[c.ability.set] then
                                unique_sets[c.ability.set] = true
                                unique_count = unique_count + 1
                            end
                        end
                    end
                end

                if unique_count > 0 then
					SMODS.scale_card(card, {
						ref_table = card.ability.extra,
						ref_value = "xchips",
						scalar_value = "xchipsadd",
						message_colour = G.C.CHIPS,
						operation = function(ref_table, ref_value, initial, change)
							ref_table[ref_value] = initial + unique_count*change
						end
					})
                end
            end
        end
        
        if context.joker_main then
            return {
                xchips = card.ability.extra.xchips,
            }
        end
    end,
	
	in_pool = function(self)
		for _, c in ipairs(G.consumeables.cards) do
			if c.ability and c.ability.set and c.edition and c.ability.set ~= "Joker" then
				return true
			end
		end
		return false
	end,
    
    abn_artist_credits = {
        artist = "IPreferCheddar",
    },
}
