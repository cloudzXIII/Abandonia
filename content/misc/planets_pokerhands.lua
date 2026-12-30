local function add_planet(key, pos, hand, artist, set_card_type_badge)
	SMODS.Consumable {
		key = key,
		set = "Planet",
		cost = 4,
		atlas = "AbandoniaPlanets",
		pos = pos,
		config = { hand_type = hand, softlock = true },
		loc_vars = function(self, info_queue, card)
			return {
				vars = {
					G.GAME.hands[card.ability.hand_type].level,
					localize(card.ability.hand_type, 'poker_hands'),
					G.GAME.hands[card.ability.hand_type].l_mult,
					G.GAME.hands[card.ability.hand_type].l_chips,
					colours = { (G.GAME.hands[card.ability.hand_type].level == 1 and G.C.UI.TEXT_DARK or G.C.HAND_LEVELS[math.min(7, G.GAME.hands[card.ability.hand_type].level)]) }
				}
			}
		end,
		set_card_type_badge = set_card_type_badge,
		abn_artist_credits = {
			artist = artist
		},
	}
end

add_planet("grandcross", {x = 4, y = 5}, "abn_6oak", "Dallan")
add_planet("queaor", {x = 4, y = 3}, "abn_double_triple", "Bunnet")
add_planet("supernova", {x = 5, y = 5}, "abn_triple_pair", "Dallan")
add_planet("korim", {x = 0, y = 5}, "abn_Spectrum", "Bunnet")
add_planet("malin", {x = 0, y = 6}, "abn_Straight Spectrum", "Bunnet")
add_planet("thaeton", {x = 5, y = 2}, "abn_Spectrum House", "Bunnet")
add_planet("muroth", {x = 0, y = 3}, "abn_Spectrum Five", "Bunnet")
add_planet("itea", {x = 1, y = 3}, "abn_Specflush", "Bunnet")
add_planet("zakerna", {x = 2, y = 3}, "abn_Specflush Five", "Bunnet")
add_planet("veuv", {x = 3, y = 3}, "abn_Specflush Six", "Bunnet")
add_planet("numa", {x = 5, y = 3}, "abn_Empty Throne", "Feli", function(self, card, badges)
	badges[#badges + 1] = create_badge(localize("k_abn_asteroid"), get_type_colour(card.config.center or card.config, card), SMODS.ConsumableTypes.Planet.text_colour, 1.2)
end)
add_planet("felix", {x = 1, y = 4}, "abn_Inverse Spectrum", "Feli", function(self, card, badges)
	badges[#badges + 1] = create_badge(localize("k_abn_satellite"), get_type_colour(card.config.center or card.config, card), SMODS.ConsumableTypes.Planet.text_colour, 1.2)
end)
add_planet("nikos", {x = 0, y = 4}, "abn_Abyss", "Feli")
add_planet("suzuho", {x = 2, y = 4}, "abn_Divider Conquered", "Feli", function(self, card, badges)
	badges[#badges + 1] = create_badge(localize("k_abn_split"), get_type_colour(card.config.center or card.config, card), SMODS.ConsumableTypes.Planet.text_colour, 1.2)
end)
add_planet("arret", {x = 3, y = 4}, "abn_Haunted Mansion", "Feli", function(self, card, badges)
	badges[#badges + 1] = create_badge(localize("k_abn_tenalp"), get_type_colour(card.config.center or card.config, card), SMODS.ConsumableTypes.Planet.text_colour, 1.2)
end)
add_planet("korobos", {x = 4, y = 4}, "abn_Twilight Distillation", "Feli")
add_planet("myrios", {x = 5, y = 4}, "abn_Void Space", "Feli")
add_planet("rao", {x = 2, y = 7}, "abn_Royal Flush", "Astellars")
add_planet("super_earth", {x = 1, y = 6}, "abn_Mansion", "TriangleSnack")
add_planet("strontia", {x = 0, y = 8}, "abn_Skeet Straight", "Baggute")
add_planet("sakaar", {x = 1, y = 8}, "abn_Skeet Spectrum", "Baggute")
add_planet("kul_ma", {x = 2, y = 6}, "abn_Flush Mansion", "Astellars")
add_planet("oxima", {x = 3, y = 6}, "abn_Emperium Flush", "Astellars")
add_planet("quamari", {x = 2, y = 5}, "abn_Straight Specflush", "Astellars")
add_planet("kuyndu", {x = 1, y = 5}, "abn_Specflush House", "Astellars")
add_planet("dbari", {x = 1, y = 10}, "abn_Slate Five of a Kind", "SuberbThing")
add_planet("contraxia", {x = 0, y = 10}, "abn_Slate Straight", "SuberbThing")
add_planet("earfk", {x = 2, y = 10}, "abn_Slate House", "SuberbThing")
add_planet("fandiar", {x = 3, y = 10}, "abn_Slate Spectrum", "SuberbThing")
add_planet("aegir", {x = 5, y = 8}, "abn_Down", "NiceCream")
add_planet("dimidium", {x = 4, y = 9}, "abn_Down House", "NiceCream")
add_planet("smertrios", {x = 3, y = 9}, "abn_Straight Down", "NiceCream")
add_planet("xanth", {x = 2, y = 9}, "abn_Down Five", "NiceCream")
add_planet("taal", {x = 5, y = 9}, "abn_Down Spectrum", "NiceCream")


