return {
  descriptions = {
    Stake = {
      stake_abn_honor = {
        name = "Honor Jimbo",
        text = {
          "Finish at Ante {C:attention}9",
          "Antes {C:attention}4{}, {C:attention}8{}, and {C:attention}9{} are {C:abn_hazard}Hazard Blinds",
		  "Store prices increase by {C:money}$2{} each Ante",
		  "Many more actions increase {C:abn_mayhem_dark}Mayhem"
        },
      },
      stake_abn_menacing = {
        name = "Menacing Jimbo",
        text = {
          "Finish at Ante {C:attention}10",
          "Antes {C:attention}5{} and {C:attention}10{} are {C:abn_hazard}Hazard Blinds",
		  "Rerolling the shop has a {C:green}#1# in #2#{} failure chance",
          "{s:0.8}Applies {C:attention,s:0.8}Honor Jimbo",
        },
      },
      stake_abn_toxic = {
        name = "Toxic Jimbo",
        text = {
          "Finish at Ante {C:attention}11",
          "{s:0.8,C:attention}Jokers {s:0.8}can be {C:attention,s:0.8}flipped",
          "{s:0.8,C:attention}Jokers {s:0.8}can have {C:attention,s:0.8}stickers",
          "Antes {C:attention}6{} and {C:attention}11{} are {C:abn_hazard}Hazard Blinds",
		  "After Finisher Blind is defeated,",
		  "increase Blind sizes by {C:attention}5%",
          "{s:0.8}Applies {C:attention,s:0.8}Menacing Jimbo",
        },
      },
      stake_abn_noxious = {
        name = "Noxious Jimbo",
        text = {
          "Finish at Ante {C:attention}12",
          "Ante {C:attention}7{} is a {C:abn_hazard}Hazard Blind",
		  "{C:green}#1# in #2#{} chance for opened",
		  "booster to contain only {C:attention}1{} card",
		  "{C:green}#3# in #4#{} to send you into",
		  "a Blind you attempt to skip",
          "{s:0.8}Applies {C:attention,s:0.8}Toxic Jimbo",
        },
      },
      stake_abn_lethal = {
        name = "Lethal Jimbo",
        text = {
          "Finish at Ante {C:attention}13",
          "Ante {C:attention}12{} is a {C:abn_hazard}Hazard Blind",
		  "{C:green}#1# in #2#{} to get no Tag",
		  "from skipping a Blind",
          "{s:0.8}Applies {C:attention,s:0.8}Noxious Jimbo",
        },
      },
      stake_abn_baneful = {
        name = "Baneful Jimbo",
        text = {
          "Finish at Ante {C:attention}14",
          "Ante {C:attention}13{} is a {C:abn_hazard}Hazard Blind",
		  "Each reroll increases shop prices by {C:money}2%",
          "{s:0.8}Applies {C:attention,s:0.8}Lethal Jimbo",
        },
      },
      stake_abn_malicious = {
        name = "Malicious Jimbo",
        text = {
          "Finish at Ante {C:attention}15",
          "Ante {C:attention}14{} is a {C:abn_hazard}Hazard Blind",
		  "Each Joker in shop has a {C:green}#1# in #2#",
		  "chance to have double the price",
          "{s:0.8}Applies {C:attention,s:0.8}Baneful Jimbo",
        },
      },
      stake_abn_malignant = {
        name = "Malignant Jimbo",
        text = {
          "Finish at Ante {C:attention}16",
          "One random {C:attention}joker {C:red}destroyed{} upon",
          "the defeat of any {C:abn_hazard}Hazard Blind",
          "{s:0.8}Applies {C:attention,s:0.8}Malicious Jimbo",
        },
      },
      stake_abn_inhospitable = {
        name = "Inhospitable Jimbo",
        text = {
          "Finish at Ante {C:attention}17",
          "{C:green}#1# in #2#{} chance to {C:red}level down",
          "played hand before scoring",
          "{s:0.8}Applies {C:attention,s:0.8}Malignant Jimbo",
        },
      },
      stake_abn_unendurable = {
        name = "Unendurable Jimbo",
        text = {
          "Finish at Ante {C:attention}18",
          "Each {C:attention}consumable{} in the shop costs",
          "{C:money}+$2{} extra to buy per owned {C:attention}Joker",
          "{s:0.8}Applies {C:attention,s:0.8}Inhospitable Jimbo",
        },
      },
      stake_abn_torturous = {
        name = "Torturous Jimbo",
        text = {
          "Finish at Ante {C:attention}19",
          "{C:money}-$3{} at the end of each round",
          "{s:0.8}Applies {C:attention,s:0.8}Unendurable Jimbo",
        },
      },
      stake_abn_wretched = {
        name = "Wretched Jimbo",
        text = {
          "Finish at Ante {C:attention}20",
          "{X:black,C:white}+10%{C:attention} Blind Requirements",
          "per {C:dark_edition}modded {C:attention}Joker{} owned",
          "{s:0.8}Applies {C:attention,s:0.8}Torturous Jimbo",
        },
      },
      stake_abn_agonizing = {
        name = "Agonizing Jimbo",
        text = {
          "Each {C:attention}Voucher{} costs {C:money}$2{} extra",
          "for each other {C:attention}Voucher{} you own",
          "Finish at Ante {C:attention}21",
          "{s:0.8}Applies {C:attention,s:0.8}Wretched Jimbo",
        },
      },
      stake_abn_deplorable = {
        name = "Deplorable Jimbo",
        text = {
          "{C:attention}Blinds{} cannot be {C:red}disabled",
          "Finish at Ante {C:attention}22",
          "{s:0.8}Applies {C:attention,s:0.8}Agonizing Jimbo",
        },
      },
      stake_abn_vile = {
        name = "Vile Jimbo",
        text = {
          "{X:black,C:white}X3{} {C:red}Newestia {C:attention}Blind{} requirements",
          "Finish at Ante {C:attention}23",
          "{s:0.8}Applies {C:attention,s:0.8}Deplorable Jimbo",
        },
      },
      stake_abn_revolting = {
        name = "Revolting Jimbo",
        text = {
          "Each {C:inactive}vanilla {C:attention}joker{} in shop slots costs",
          "{C:money}$2{} extra for each {C:dark_edition}modded {C:attention}joker{} you own",
          "Finish at Ante {C:attention}24",
          "{s:0.8}Applies {C:attention,s:0.8}Vile Jimbo",
        },
      },
      stake_abn_heinous = {
        name = "Heinous Jimbo",
        text = {
          "{X:black,C:white}X4{} {C:attention}Big Blind{} requirements",
          "Finish at Ante {C:attention}25",
          "{s:0.8}Applies {C:attention,s:0.8}Revolting Jimbo",
        },
      },
      stake_abn_abhorent = {
        name = "Abhorrent Jimbo",
        text = {
          "First {C:red}discard{} of round costs",
          "{C:money}$2{} per owned {C:dark_edition}modded {C:attention}joker",
          "Finish at Ante {C:attention}26",
          "{s:0.8}Applies {C:attention,s:0.8}Heinous Jimbo",
        },
      },
      stake_abn_bloodcurdling = {
        name = "Bloodcurdling Jimbo",
        text = {
          "First {C:blue}hand{} of round costs",
          "{C:money}$2{} per owned {C:dark_edition}modded {C:attention}joker",
          "Finish at Ante {C:attention}27",
          "{s:0.8}Applies {C:attention,s:0.8}Abhorrent Jimbo",
        },
      },
      stake_abn_repulsive = {
        name = "Repulsive Jimbo",
        text = {
          "All {C:inactive}vanilla {C:attention}jokers{} come",
          "with {C:inactive}Fragile{} stickers",
          "Finish at Ante {C:attention}28",
          "{s:0.8}Applies {C:attention,s:0.8}Bloodcurdling Jimbo",
        },
      },
      stake_abn_hazard = {
        name = "Hazard Jimbo",
        text = {
          "{s:3,X:000000,C:red}DANGER!",
          "Finish at Ante {C:attention}29",
          "{s:0.8}Applies {C:attention,s:0.8}Repulsive Jimbo",
        },
      },
    },
  },
}
