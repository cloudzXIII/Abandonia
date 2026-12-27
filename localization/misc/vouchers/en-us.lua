local jimbo_voucher_return_to_ante = "Return to Ante {C:attention}#1#"

return {
  descriptions = {
    Voucher = {
      v_abn_overstock_maximum = {
        name = "Overstock Maximum",
        text = {
          "{C:attention}+#1#{} card slot",
          "available in shop"
        }
      },
      v_abn_tarot_master = {
        name = "Tarot Master",
        text = {
          "{C:green}1 in 6{} chance for",
          "used {C:tarot}Tarots{} to",
          "not get consumed"
        }
      },
      v_abn_planet_master = {
        name = "Planet Master",
        text = {
          "{C:green}1 in 6{} chance for",
          "used {C:planet}Planets{} to",
          "not get consumed"
        }
      },
      v_abn_money_master = {
        name = "Money Master",
        text = {
          "All cards and packs in",
          "shop are {C:attention}#1#%{} off"
        }
      },
      v_abn_glow_master = {
        name = "Glow Master",
        text = {
          "All {C:attention}Jokers",
          "have editions"
        }
      },
      v_abn_food_master = {
        name = "Food Master",
        text = {
          "{C:blue}+#1#{} hand selection"
        }
      },
      v_abn_recycle_master = {
        name = "Recycle Master",
        text = {
          "{C:red}+#1#{} discard selection"
        }
      },
      v_abn_negative_master = {
        name = "Negative Master",
        text = {
          "{C:dark_edition}+#1#{} Joker slots"
        }
      },
      v_abn_reroll_master = {
        name = "Reroll Master",
        text = {
          "Reroll cost",
          "does not increase"
        }
      },
      v_abn_gold_tree = {
        name = "Gold Tree",
        text = {
          "Raise the cap on",
          "interest earned in",
          "each round to {C:money}$#1#{}"
        }
      },
      v_abn_cataclysm_globe = {
        name = "Cataclysm Globe",
        text = {
          "{C:spectral}Spectral{} cards {C:attention}always",
          "appear in any of",
          "the {C:attention}Arcana Packs",
        }
      },
      v_abn_satellite = {
        name = "Satellite",
        text = {
          "{C:planet}Planet{} cards in possession",
          "turn {C:dark_edition}Negative{} at",
          "the end of the round"
        }
      },
      v_abn_illusion_master = {
        name = "Illusion Master",
        text = {
          "{C:attention}Playing cards{} in shop",
          "are guaranteed to spawn",
          "with either an {C:dark_edition}Edition{} and",
          "{C:attention}Seal{} or {C:attention}Enhancement{}"
        }
      },
      v_abn_forget_fossil = {
        name = "Forget Fossil",
        text = {
          "{C:attention}-#1#{} antes"
        }
      },
      v_abn_fan_edit = {
        name = "Fan Edit",
        text = {
          "Boss Rerolls",
          "cost {C:money}$#1#{}"
        }
      },
      v_abn_industrial_brush = {
        name = "Industrial Brush",
        text = {
          "{C:attention}+#1#{} hand size"
        }
      },
      v_abn_chaos = {
        name = "Pendulum of Chaos",
        text = {
          "{C:sigils}Sigil{}, {C:astro_cards}Astro{}, {C:solid_state}Solid State{},",
          "{C:nightshift_cards}Nightshift{}, {C:calamity_cards}Calamity{}, and {C:lexica}Lexica{}",
          "cards may appear in any of",
          "the {C:attention}Arcana Packs",
        }
      },
      v_abn_invasion = {
        name = "Parallel Invasion",
        text = {
          "{C:sigils}Sigil{}, {C:astro_cards}Astro{},",
          "{C:solid_state}Solid State{}, {C:nightshift_cards}Nightshift{},",
          "and {C:calamity_cards}Calamity{} cards",
          "may appear in the shop",
        }
      },
      v_abn_athame = {
        name = "Athame",
        text = {
          "{C:sigils}Sigil Packs{} always contain",
          "the {C:sigils}Sigil{} card for your",
          "{C:attention}most played poker hand{}",
        }
      },
      v_abn_ink_and_quill = {
        name = "Ink & Quill",
        text = {
          "{C:calligraphy}Calligraphy{} cards can now",
          "be used during {C:attention}Blinds{}",
        }
      },
      v_abn_fountain_pen = {
        name = "Fountain Pen",
        text = {
          "You may choose {C:attention}1{} more",
          "card from {C:calligraphy}Calligraphy Packs{}",
        }
      },
      v_abn_magnet = {
        name = "Magnet",
        text = {
          "Your {C:attention}most played{} card",
          "this run is always drawn",
          "to hand at {C:attention}start of round{}",
        }
      },
      v_abn_electromagnet = {
        name = "Electromagnet",
        text = {
          "Your {C:attention}3 most played{} cards",
          "this run are always drawn",
          "to hand at {C:attention}start of round{}",
        }
      },
      v_abn_pattern = {
        name = "Pattern",
        text = {
          "When {C:attention}Blind{} is selected,",
          "creates your all time {C:attention}most{}",
          "{C:attention}used{} {C:tarot}Tarot{} or {C:planet}Planet{} card",
          "{C:inactive}(Must have room)",
        }
      },
      v_abn_tesselation = {
        name = "Tesselation",
        text = {
          "When {C:attention}Blind{} is selected,",
          "creates {C:attention}2{} of your all time",
          "{C:attention}most used{} Consumables",
          "{C:inactive}(Must have room)",
        }
      },
      v_abn_silver_spoon = {
        name = "Silver Spoon",
        text = {
          "{C:money}Refund{} {C:attention}50%{} of your",
          "{C:attention}first{} purchase each round",
        }
      },
      v_abn_heirloom = {
        name = "Heirloom",
        text = {
          "Earn {C:money}$2{} on every purchase",
        }
      },
	  v_abn_empower = {
        name = "Empower",
        text = {
          "{C:green}1 in 5{} Jokers in the shop have a {C:attention}Vanilla Enhancement{}",
          "their {C:money}cost{} is {C:attention}increased{} by {C:money}$2{}",
        }
      },
      v_abn_power_rank = {
        name = "Power Rank",
        text = {
          "{C:green}1 in 3{} Jokers in the shop have a {C:attention}Vanilla{} {C:dark_edition}Enhancement{}",
		  "{C:green}1 in 6{} have a {C:attention}Modded{} {C:dark_edition}Enhancement{}",
          "their {C:money}cost{} is {C:attention}increased{} by {C:money}$4{}",
        }
      },
      --#region Newestia
      v_abn_bios_utility = {
        name = "BIOS Utility",
        text = {
          "{C:attention}+#1#{} card selection limit",
          "{C:blue}+#2#{} hand size",
          "{C:red}+#3# winning Ante",
        }
      },
      v_abn_thorn_field = {
        name = "Thorn Field",
        text = {
          "{C:gold}+#1#{} Ascension Power per scoring",
          "card past {C:attention}#2#{} in played hand",
          "{C:red}X#3# Blind size, +#4# winning Ante"
        }
      },
      v_abn_out_of_stock = {
        name = "Out of Stock",
        text = {
          "{C:attention}+#1# {C:dark_edition}Modded{} Voucher",
          "offered per shop visit"
        }
      },
      v_abn_counterfeit_chip = {
        name = "Counterfeit Chip",
        text = {
          "{C:attention}Playing cards{} available in",
          "{C:attention}shops and packs{} always come",
          "with {C:attention}Stamps{} if they have",
          "a modded suit or rank",
          "{C:red}X#1# Blind size"
        }
      },
      v_abn_earth_mover = {
        name = "Earth Mover",
        text = {
          "First {C:dark_edition}modded{} hand each",
          "round gives {X:mult,C:white}X#1#{} Mult",
          "First {C:inactive}vanilla{} hand each",
          "round gives {X:chips,C:white}X#2#{} Chips",
          "{C:red}+#3# winning Ante"
        }
      },
      v_abn_carbon_dating = {
        name = "Carbon Dating",
        text = {
          "{C:attention}+#1#{} card drawn each",
          "time cards are drawn",
          "{C:red}Small Blinds become Boss Blinds"
        }
      },
      v_abn_carnival_coupon = {
        name = "Carnival Coupon",
        text = {
          "{C:attention}+#1#{} Joker slots",
          "{C:red}+#2# winning Ante",
          "{C:red}Big Blinds become",
          "{C:red}Showdown Blinds"
        }
      },
      v_abn_masterworks = {
        name = "Masterworks",
        text = {
          "If a consumable is used during the {C:attention}Boss Blind{},",
          "the next {C:green}shop{} will have an additional",
          "{C:attention}Kiddy Pack{} corresponding the your {C:attention}last used{} consumable",
        }
      },
      v_abn_smelting = {
        name = "Smelting",
        text = {
          {
            "All {C:attention}consumables{} sell",
            "for {C:money}$#1#{} more"
          },
          {
            "When a {C:attention}consumable{} with an {C:dark_edition}Edition{}",
            "is sold give that {C:dark_edition}Edition{}",
            "to another held {C:attention}consumable{}",
          }
        }
      },
	  v_abn_skullduggery = {
        name = "Skullduggery",
        text = {
          "Unlock {C:dark_edition}Underhands",
		  "Raise all {C:attention}Blind Requirements{} by {C:attention}10%{} per {C:attention}Ante{}",
        }
      },
	  v_abn_clandestine = {
        name = "Clandestine",
        text = {
          "Up to {C:attention}2{} {C:dark_edition}Underhands{} can be active at once",
		  "Raise all {C:attention}Blind Requirements{} by {C:attention}40%{}"
        }
      },
	  v_abn_new_frontier = {
        name = "New Frontier",
        text = {
          "Unlock {C:attention}Planet Transfer",
		  "{C:planet}Planets{} and {C:planet}Planet{} Packs cost {C:attention}twice{} as much",
		  "{C:green}#1# in #2#{} for them to have {C:attention}Vanilla{} {C:dark_edition}Editions{}",
        }
      },
	  v_abn_dangerous_voyage = {
        name = "Dangerous Voyage",
        text = {
          "Increases the {C:money}cost{} of all {C:planet}Planet{} cards and {C:planet}Planet{} packs by {C:money}$#1#{}",
		  "{C:green}#2# in #3#{} have {C:attention}Modded{} {C:dark_edition}Editions{} and {C:green}#4# in #5#{} have {C:attention}Vanilla{} {C:dark_edition}Editions{}",
        }
      },
	  v_abn_perpetuity = {
        name = "Perpetuity",
        text = {
          "Reduce the {C:money}price{} of all Vouchers by {C:attention}#1#%{}",
		  "add {C:attention}1{} extra Voucher Slot to the shop",
        }
      },
	  v_abn_recursion = {
        name = "Recursion",
        text = {
          "Reduce the {C:money}price{} of all Vouchers by {C:attention}#1#%{}",
		  "after shop is {C:green}rerolled{} with no Vouchers spawn {C:attention}#2#{} Vouchers",
        }
      },
	  v_abn_broken_abacus = {
        name = "Broken Abacus",
        text = {
          "{C:attention}+#1#{} pick to all {C:attention}modded{} packs",
		  "{C:green}#2# in #3#{} chance for {C:attention}modded suits{} to",
		  "give {C:green}+#4#{} Mayhem upon scoring",
        }
      },
	  v_abn_calculation_error = {
        name = "Calculation Error",
        text = {
          "{C:attention}Reroll{} the contents of {C:attention}Booster Packs{}",
		  "{C:attention}1{} time per pack",
		  "{C:green}#1# in #2#{} chance for any {C:attention}scoring{} card",
		  "to give {C:green}+#3#{} Mayhem",
        }
      },
	  v_abn_portable_generator = {
        name = "Portable Generator",
        text = {
          "All {C:attention}Blinds{} gain {C:attention}Vanilla{} {C:dark_edition}Editions{}",
		  "{C:attention}Consumables{} in {C:attention}Booster Packs{} have a",
		  "{C:green}#1# in #2#{} chance to appear with {C:attention}Vanilla{} {C:dark_edition}Editions{}",
        }
      },
	  v_abn_industrial_generator = {
        name = "Industrial Generator",
        text = {
          "All {C:attention}Blinds{} gain {C:attention}Modded{} {C:dark_edition}Editions{}",
		  "All {C:attention}consumables{} in {C:attention}Booster Packs{}",
		  "will appear with {C:attention}Modded{} {C:dark_edition}Editions{}",
        }
      },
	  
      --#endregion

	  --#region Jimbo Stakes
      v_abn_executioner_switch = {
        name = "Executioner Switch",
        text = {
          jimbo_voucher_return_to_ante,
          "Whenever a joker is destroyed,",
          "gain {C:money}${} equal to its sell value",
          "and lower Mayhem by {C:abn_mayhem_dark}#2#"
        }
      },
      v_abn_clockspin = {
        name = "Clockspin",
        text = {
          jimbo_voucher_return_to_ante,
          "Decrease {C:abn_mayhem_dark}Mayhem{} when a {C:attention}shownown blind{} is",
          "defeated, equal to number of owned {C:attention}jokers",
          "Each {C:attention}Big Blind{} must be defeated twice"
        }
      },
      v_abn_amperage_meter = {
        name = "Amperage Meter",
        text = {
          jimbo_voucher_return_to_ante,
          "{C:abn_amperage}+#2#{} Amperage and {C:abn_mayhem_dark}+#3#{} Mayhem",
          "when a {C:inactive}vanilla{} joker triggers"
        }
      },
      v_abn_zero_hour = {
        name = "Zero Hour",
        text = {
          jimbo_voucher_return_to_ante,
          "Each time you return to Ante {C:attention}#1#",
		  "future vouchers that return you there",
		  "will instead place you {C:attention}#2#{} Ante further",
		  "{C:abn_mayhem_dark}+#3#{} Mayhem per Ante change"
        }
      },
      v_abn_rare_vaccine = {
        name = "Rare Vaccine",
        text = {
          jimbo_voucher_return_to_ante,
		  "{C:abn_mayhem_dark}#2#{} Mayhem per scoring {C:abn_plagued}Plagued{} joker",
		  "{C:abn_virusrare}Virus Rare{} jokers instead give {C:abn_mayhem_dark}#3#{} Mayhem"
        }
      },
      v_abn_pitch_machine = {
        name = "Pitch Machine",
        text = {
          jimbo_voucher_return_to_ante,
		  "Levelling {C:inactive}Vanilla{} hands gain",
		  "{C:abn_amperage}+#2#{} Amperage and {C:abn_mayhem_dark}+#3#{} Mayhem",
		  "Levelling {C:attention}Modded{} hands gain",
		  "{C:abn_modulate}+#4#{} Modulate and {C:abn_mayhem_dark}+#5#{} Mayhem",
        }
      },
      v_abn_illegal_glove = {
        name = "Illegal Glove",
        text = {
          jimbo_voucher_return_to_ante,
          "Unlock {C:dark_edition}Underhands",
          "Each played {C:dark_edition}Underhand{} gives",
          "{X:mult,C:white}X#2#{} Mult and {C:abn_mayhem_dark}+#3#{} Mayhem",
        }
      },
      v_abn_backdoor_draw = {
        name = "Backdoor Draw",
        text = {
          jimbo_voucher_return_to_ante,
          "Each round, after your first",
          "played {C:dark_edition}Underhand{}, return all cards",
          "to the deck and gain {C:abn_mayhem_dark}+#2#{} Mayhem",
        }
      },
      v_abn_pheromone_perfume = {
        name = "Pheromone Perfume",
        text = {
          jimbo_voucher_return_to_ante,
          "At the start of each round,",
          "Gain {C:abn_mayhem_dark}+#2#{} Mayhem and draw",
          "your highest level hand",
          "{C:inactive}(If possible)"
        }
      },
      v_abn_lever_frame = {
        name = "Lever Frame",
        text = {
          jimbo_voucher_return_to_ante,
          "Once per opened {C:attention}Booster Pack{},",
		  "you may discard drawn playing",
		  "cards and draw a new set",
		  "{C:abn_mayhem_dark}+#2#{} Mayhem per opened {C:attention}Booster"
        }
      },
      v_abn_pressure_gauge = {
        name = "Pressure Gauge",
        text = {
          jimbo_voucher_return_to_ante,
          "Increases {C:attention}Blind Size{} by",
		  "{X:attention,C:white}X#2#{} per unit of {C:abn_mayhem_dark}Mayhem",
		  "{X:money,C:white}X#3#{} to money earned from {C:money}Payouts",
		  "{C:attention}+#4#{} Joker Slot with every",
		  "second {C:abn_hazard}Hazard Blind{} beaten"
        }
      },
      v_abn_esoteric_sign = {
        name = "Esoteric Sign",
        text = {
          jimbo_voucher_return_to_ante,
          "{C:attention}Blinds{} may have {C:dark_edition}Editions{} which",
		  "offer many detrimental effects,",
		  "{C:abn_amperage}+#2#{} Amperage and {C:abn_mayhem_dark}+#3#{} Mayhem per",
		  "scoring card with a {C:spades}dark suit{},",
		  "{C:gold}+#4#{} Ascension Power and {C:abn_mayhem_dark}+#5#{} Mayhem per",
		  "scoring card with a {C:diamonds}light suit",
        }
      },
	  v_abn_ace_relic = {
        name = "Ace Relic",
        text = {
          "{C:attention}Stone{} cards retain their",
		  "{C:attention}suits{} and {C:attention}ranks{}"
        }
      },
	  v_abn_antiquity_suits = {
        name = "Antiquity Suits",
        text = {
          "All {C:attention}Rankless{} cards retain their {C:attention}suits{} and {C:attention}ranks{}",
		  "and give {C:chips}+#1#{} Chips and {C:mult}+#2#{} Mult",
        }
      },
	  v_abn_ether_lightning = {
        name = "Ether Lightning",
        text = {
          "Increase the {C:green}probability{} of {C:attention}success{}",
		  "in {C:astro_cards}Astro{} cards by {C:attention}+#1#{}",
        }
      },
	  v_abn_ether_storm = {
        name = "Ether Storm",
        text = {
          "The first used {C:astro_cards}Astro{} card",
		  "each round always {C:attention}success{}",
        }
      },
	  v_abn_sign_in_blood = {
        name = "Sign in Blood",
        text = {
          "{C:charnel}Charnel Spectrals{} and {C:zenet}Zenet Spectrals{}",
		  "can appear in packs",
        }
      },
	  v_abn_outergod_sign = {
        name = "Outergod Sign",
        text = {
          "Powers beyond mortal comprehension fill your mind",
        }
      },
	  v_abn_good_egg = {
        name = "Good Egg",
        text = {
          "When a {C:attention}Suit-Changing{} {C:tarot}Tarot{} is used",
		  "on an {C:attention}even{} card it gains {C:attention}1{} {C:mult}Mult Counter{}",
		  "if its used on an {C:attention}odd{} card it gains {C:attention}1{} {C:chips}Chip Counter{}",
        }
      },
	  v_abn_retro_fever = {
        name = "Retro Fever",
        text = {
          "Vanilla {C:attention}Jokers{} and {C:attention}playing cards{}",
		  "in packs have {C:attention}#1#{} of a random {C:attention}Counter{}",
        }
      },
	  v_abn_nature_duality = {
        name = "Nature Duality",
        text = {
          {
			"Scored {C:attention}Even{} cards with a {C:attention}Vanilla{} {C:dark_edition}Enhancements{}",
			"give {C:mult}+#1#{} Mult and {C:chips}+#2#{} Chips",
		  },
		  {
			"Scored {C:attention}Odd{} cards with a {C:attention}Vanilla{} {C:dark_edition}Enhancements{}",
			"give {C:mult}+#3#{} Mult and {C:chips}+#4#{} Chips",
		  },
        }
      },
	  v_abn_nature_convulsion = {
        name = "Nature Convulsion",
        text = {
          "{C:attention}Double{} the values of all {C:attention}vanilla{}",
          "{C:attention}Editions{} and {C:attention}Enhancements{}",
        }
      },
	  v_abn_chronovore = {
        name = "chronovore",
        text = {
          "Unlocks {C:attention}Overscoring 4{}",
          "Beating a {C:attention}Boss Blind{} with {C:attention}4X{} its requirement",
          "increases blind scaling by {C:attention}1{} ante",
          "increases blind {C:money}payouts{}",
          "and raises the {C:attention}Win Ante{} by {C:attention}1{}",
        }
      },
	  v_abn_temporal_antiquity = {
        name = "Temporal Antiquity",
        text = {
          "Unlocks {C:attention}Overscoring 2{}",
          "Beating a {C:attention}Boss Blind{} with {C:attention}2X{} its requirement",
          "increases blind scaling by {C:attention}2{} antes",
          "increases blind {C:money}payouts{}",
          "and raises the {C:attention}Win Ante{} by {C:attention}2{}",
        }
      },
	  v_abn_metalizing_gambler = {
        name = "Metalizing Gambler",
        text = {
		  "Jokers have a {C:green}#1# in #2#{} chance to be replaced by a {C:legendary}Legendary{} Joker when created",
          "Allows for {C:attention}Metallic Vouchers{} to appear in the {C:green}shop{}",
        }
      },
	  --#endregion
    },
  },
}