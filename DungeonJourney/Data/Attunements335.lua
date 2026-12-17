local _, DJ = ...
DJ.Attunements = {dataset = "wotlk_335", list = {}, byID = {}, itemNames = {}}
local A = DJ.Attunements
local function N(id, name, dep, extra)
    local n = {id = id, name = name, dep = dep}
    for k, v in pairs(extra or {}) do n[k] = v end
    return n
end
local function NEXT(id) return {type = "NEXT", id = id} end
local function ALL_OF(...) return {type = "ALL_OF", ids = {...}} end
local function add(def) def.dataset = "wotlk_335"; A.list[#A.list + 1] = def; A.byID[def.id] = def end

A.itemNames[6893] = "Workshop Key"
add({
    id = "gnomeregan",
    expansion = "classic",
    category = "DUNGEON_ATTUNEMENT",
    instanceName = "Gnomeregan",
    instanceType = "Dungeon",
    dungeonKey = "gnomeregan", artKey = "gnomeregan",
    attunementName = "Workshop Key",
    accessType = "GROUP_KEY",
    minLevel = 19,
    keyItem = 6893, keyName = "Workshop Key",
    source = "Drops from Electrocutioner 6000 inside Gnomeregan. Opens the back workshop entrance.",
    paths = {
        Both = {
            nodes = {

            },
            completion = {type = "QUEST", ids = {}},
        }
    }
})

A.itemNames[7146] = "The Scarlet Key"
add({
    id = "scarlet_key",
    expansion = "classic",
    category = "DUNGEON_ATTUNEMENT",
    instanceName = "Scarlet Monastery",
    instanceType = "Dungeon",
    dungeonKey = "scarlet_armory", artKey = "scarlet_armory",
    attunementName = "The Scarlet Key",
    accessType = "GROUP_KEY",
    minLevel = 20,
    keyItem = 7146, keyName = "The Scarlet Key",
    source = "Looted from Doan's Strongbox behind Arcanist Doan in Scarlet Monastery - Library. Opens Armory, Cathedral, and Stratholme Live Scarlet Bastion.",
    paths = {
        Both = {
            nodes = {

            },
            completion = {type = "QUEST", ids = {}},
        }
    }
})

A.itemNames[11000] = "Shadowforge Key"
add({
    id = "brd_shadowforge",
    expansion = "classic",
    category = "DUNGEON_ATTUNEMENT",
    instanceName = "Blackrock Depths",
    instanceType = "Dungeon",
    dungeonKey = "blackrock_depths", artKey = "blackrock_depths",
    attunementName = "Shadowforge Key",
    accessType = "GROUP_KEY",
    minLevel = 48,
    keyItem = 11000, keyName = "Shadowforge Key",
    note = "Speak to Franclorn Forgewright at the center monument of Blackrock Mountain WHILE DEAD (as a ghost) to start Dark Iron Legacy.",
    paths = {
        Both = {
            nodes = {
            N(3801,"Dark Iron Legacy",nil,{start="Franclorn Forgewright",startZone="Burning Steppes",finish="Franclorn Forgewright",finishZone="Burning Steppes",objective="Speak with Franclorn Forgewright at Forgewright's Tomb in Blackrock Mountain if you are interested in obtaining a key to the city major.",minLevel=48}),
            N(3802,"Dark Iron Legacy",NEXT(3801),{start="Franclorn Forgewright",startZone="Burning Steppes",finish="Monument of Franclorn Forgewright",finishZone="Blackrock Depths",objective="Slay Fineous Darkvire and recover the great hammer, Ironfel. Take Ironfel to the Shrine of Thaurissan and place it on the statue of Franclorn Forgewright.",minLevel=48})
            },
            completion = {type = "QUEST", ids = {3802}},
        }
    }
})

A.itemNames[18249] = "Crescent Key"
add({
    id = "dire_maul_key",
    expansion = "classic",
    category = "DUNGEON_ATTUNEMENT",
    instanceName = "Dire Maul",
    instanceType = "Dungeon",
    dungeonKey = "dire_maul_west", artKey = "dire_maul_west",
    attunementName = "Crescent Key",
    accessType = "GROUP_KEY",
    minLevel = 45,
    keyItem = 18249, keyName = "Crescent Key",
    source = "Chase and defeat Pusillin in Dire Maul - East. Opens Dire Maul West and North.",
    paths = {
        Both = {
            nodes = {

            },
            completion = {type = "QUEST", ids = {}},
        }
    }
})

A.itemNames[12382] = "Key to the City"
add({
    id = "stratholme_key",
    expansion = "classic",
    category = "DUNGEON_ATTUNEMENT",
    instanceName = "Stratholme",
    instanceType = "Dungeon",
    dungeonKey = "stratholme_dead", artKey = "stratholme_dead",
    attunementName = "Key to the City",
    accessType = "GROUP_KEY",
    minLevel = 45,
    keyItem = 12382, keyName = "Key to the City",
    source = "Drops from Magistrate Barthilas in Stratholme. Opens the Undead Service Entrance.",
    paths = {
        Both = {
            nodes = {

            },
            completion = {type = "QUEST", ids = {}},
        }
    }
})

A.itemNames[13704] = "Skeleton Key"
add({
    id = "scholomance",
    expansion = "classic",
    category = "DUNGEON_ATTUNEMENT",
    instanceName = "Scholomance",
    instanceType = "Dungeon",
    dungeonKey = "scholomance", artKey = "scholomance",
    attunementName = "Skeleton Key",
    accessType = "GROUP_KEY",
    minLevel = 50,
    keyItem = 13704, keyName = "Skeleton Key",
    paths = {
        Alliance = {
            nodes = {
            N(5092,"Clear the Way",nil,{start="Commander Ashlam Valorfist",startZone="Western Plaguelands",finish="Commander Ashlam Valorfist",finishZone="Western Plaguelands",objective="Kill 10 Skeletal Flayers and 10 Slavering Ghouls in Sorrow Hill. Return to Commander Ashlam Valorfist at Chillwind Camp, Western Plaguelands.",minLevel=50}),
            N(5097,"All Along the Watchtowers",NEXT(5092),{start="Commander Ashlam Valorfist",startZone="Western Plaguelands",finish="Commander Ashlam Valorfist",finishZone="Western Plaguelands",objective="Using the Beacon Torch, mark each tower in Andorhal; you will need to stand in the doorway of the tower to successfully mark it. Once all four towers are marked, return the Beacon Torch to Commander Ashlam Valorfist in Chillwind Camp, Western Plaguelands.",minLevel=50}),
            N(5533,"Scholomance",NEXT(5097),{start="Commander Ashlam Valorfist",startZone="Western Plaguelands",finish="Alchemist Arbington",finishZone="Western Plaguelands",objective="Speak with Alchemist Arbington at Chillwind Point, Western Plaguelands.",minLevel=55}),
            N(5537,"Skeletal Fragments",NEXT(5533),{start="Alchemist Arbington",startZone="Western Plaguelands",finish="Alchemist Arbington",finishZone="Western Plaguelands",objective="Bring 15 Skeletal Fragments to Alchemist Arbington at Chillwind Point, Western Plaguelands.",minLevel=55}),
            N(5538,"Mold Rhymes With...",NEXT(5537),{start="Alchemist Arbington",startZone="Western Plaguelands",finish="Krinkle Goodsteel",finishZone="Tanaris",objective="Bring the Imbued Skeletal Fragments and 15 gold coins to Krinkle Goodsteel in Gadgetzan.",minLevel=55}),
            N(5801,"Fire Plume Forged",NEXT(5538),{start="Krinkle Goodsteel",startZone="Tanaris",finish="Alchemist Arbington",finishZone="Western Plaguelands",objective="Take the Skeleton Key Mold and 2 Thorium Bars to the top of Fire Plume Ridge in Un'Goro Crater. Use the Skeleton Key Mold by the lava lake to forge the Unfinished Skeleton Key. Bring the Unfinished Skeleton Key to Alchemist Arbington at Chillwind Point, Western Plaguelands.",minLevel=55}),
            N(5803,"Araj's Scarab",NEXT(5801),{start="Alchemist Arbington",startZone="Western Plaguelands",finish="Alchemist Arbington",finishZone="Western Plaguelands",objective="Destroy Araj the Summoner and bring Araj's Scarab to Alchemist Arbington at Chillwind Point, Western Plaguelands.",minLevel=55}),
            N(5505,"The Key to Scholomance",NEXT(5803),{start="Commander Ashlam Valorfist",startZone="Western Plaguelands",finish="Commander Ashlam Valorfist",finishZone="Western Plaguelands",minLevel=55})
            },
            completion = {type = "QUEST", ids = {5505}},
        },
        Horde = {
            nodes = {
            N(5096,"Scarlet Diversions",nil,{start="High Executor Derrington",startZone="Tirisfal Glades",finish="High Executor Derrington",finishZone="Tirisfal Glades",objective="Proceed to the Scarlet Crusade's base camp between Felstone Field and Dalson's Tears and destroy their command tent. Place the Scourge banner at the camp, and then return to High Executor Derrington at the Bulwark, Western Plaguelands.",minLevel=50}),
            N(5098,"All Along the Watchtowers",NEXT(5096),{start="High Executor Derrington",startZone="Tirisfal Glades",finish="High Executor Derrington",finishZone="Tirisfal Glades",objective="Using the Beacon Torch, mark each tower in Andorhal; you will need to stand in the doorway of the tower to successfully mark it. Once all four towers are marked, return the Beacon Torch to High Executor Derrington at the Bulwark, Western Plaguelands.",minLevel=50}),
            N(838,"Scholomance",NEXT(5098),{start="High Executor Derrington",startZone="Tirisfal Glades",finish="Apothecary Dithers",finishZone="Tirisfal Glades",objective="Speak with Apothecary Dithers at the Bulwark, Western Plaguelands.",minLevel=55}),
            N(964,"Skeletal Fragments",NEXT(838),{start="Apothecary Dithers",startZone="Tirisfal Glades",finish="Apothecary Dithers",finishZone="Tirisfal Glades",objective="Bring 15 Skeletal Fragments to Apothecary Dithers at the Bulwark, Western Plaguelands.",minLevel=55}),
            N(5514,"Mold Rhymes With...",NEXT(964),{start="Apothecary Dithers",startZone="Tirisfal Glades",finish="Krinkle Goodsteel",finishZone="Tanaris",objective="Bring the Imbued Skeletal Fragments and 15 gold coins to Krinkle Goodsteel in Gadgetzan.",minLevel=55}),
            N(5802,"Fire Plume Forged",NEXT(5514),{start="Krinkle Goodsteel",startZone="Tanaris",finish="Apothecary Dithers",finishZone="Tirisfal Glades",objective="Take the Skeleton Key Mold and 2 Thorium Bars to the top of Fire Plume Ridge in Un'Goro Crater. Use the Skeleton Key Mold by the lava lake to forge the Unfinished Skeleton Key. Bring the Unfinished Skeleton Key to Apothecary Dithers at the Bulwark, Western Plaguelands.",minLevel=55}),
            N(5804,"Araj's Scarab",NEXT(5802),{start="Apothecary Dithers",startZone="Tirisfal Glades",finish="Apothecary Dithers",finishZone="Tirisfal Glades",objective="Destroy Araj the Summoner and bring Araj's Scarab to Apothecary Dithers at the Bulwark, Western Plaguelands.",minLevel=55}),
            N(5511,"The Key to Scholomance",NEXT(5804),{start="High Executor Derrington",startZone="Tirisfal Glades",finish="High Executor Derrington",finishZone="Tirisfal Glades",minLevel=55})
            },
            completion = {type = "QUEST", ids = {5511}},
        }
    }
})

A.itemNames[12344] = "Seal of Ascension"
add({
    id = "ubrs",
    expansion = "classic",
    category = "DUNGEON_ATTUNEMENT",
    instanceName = "Upper Blackrock Spire",
    instanceType = "Dungeon",
    dungeonKey = "upper_blackrock_spire", artKey = "upper_blackrock_spire",
    attunementName = "Seal of Ascension",
    accessType = "GROUP_KEY",
    minLevel = 55,
    keyItem = 12344, keyName = "Seal of Ascension",
    paths = {
        Both = {
            nodes = {
            N(4742,"Seal of Ascension",nil,{start="Vaelan",startZone="Blackrock Spire",finish="Vaelan",finishZone="Blackrock Spire",objective="Find the three gemstones of command: The Gemstone of Smolderthorn, Gemstone of Spirestone, and Gemstone of Bloodaxe. Return them, along with the Unadorned Seal of Ascension, to Vaelan. The Generals, as told to you by Vaelan, are: War Master Voone of the Smolderthorn; Highlord Omokk of the Spirestone; and Overlord Wyrmthalak of the Bloodaxe.",minLevel=57}),
            N(4743,"Seal of Ascension",NEXT(4742),{start="Vaelan",startZone="Blackrock Spire",finish="Vaelan",finishZone="Blackrock Spire",objective="Travel to the Wyrmbog in Dustwallow Marsh. Find the ancient drake, Emberstrife and beat him without mercy until his will is broken. It is at that moment which you must place the Unforged Seal of Ascension before the great beast. You must then be quick to use the Orb of Draconic Energy on his weakened form and claim dominion over his mental faculties. Control the beast and force the Flames of the Black Dragonflight upon the Unforged Seal of Ascension!",minLevel=57})
            },
            completion = {type = "QUEST", ids = {4743}},
        }
    }
})

add({
    id = "molten_core",
    expansion = "classic",
    category = "RAID_ATTUNEMENT",
    instanceName = "Molten Core",
    instanceType = "Raid",
    dungeonKey = "molten_core", artKey = "molten_core",
    attunementName = "Attunement to the Core",
    accessType = "PERSONAL",
    minLevel = 55,
    note = "Unlocks the shortcut teleport via Lothos Riftwalker at the bottom of Blackrock Mountain.",
    paths = {
        Alliance = {
            nodes = {
            N(7848,"Attunement to the Core",nil,{start="Lothos Riftwaker",startZone="Searing Gorge",finish="Lothos Riftwaker",finishZone="Searing Gorge",objective="Venture to the Molten Core entry portal in Blackrock Depths and recover a Core Fragment. Return to Lothos Riftwaker in Blackrock Mountain when you have recovered the Core Fragment.",minLevel=55})
            },
            completion = {type = "QUEST", ids = {7848}},
        },
        Horde = {
            nodes = {
            N(7487,"Attunement to the Core",nil,{start="Lothos Riftwaker",startZone="Searing Gorge",finish="Lothos Riftwaker",finishZone="Searing Gorge",objective="Venture to the Molten Core entry portal in Blackrock Depths and recover a Core Fragment. Return to Lothos Riftwaker in Blackrock Mountain when you have recovered the Core Fragment.",minLevel=55})
            },
            completion = {type = "QUEST", ids = {7487}},
        },
    }
})

add({
    id = "blackwing_lair",
    expansion = "classic",
    category = "RAID_ATTUNEMENT",
    instanceName = "Blackwing Lair",
    instanceType = "Raid",
    dungeonKey = "blackwing_lair", artKey = "blackwing_lair",
    attunementName = "Blackhand's Command",
    accessType = "PERSONAL",
    minLevel = 55,
    note = "Loot Blackhand's Command from Scarshield Quartermaster outside UBRS and touch the Orb of Command behind General Drakkisath.",
    paths = {
        Both = {
            nodes = {
            N(7761,"Blackhand's Command",nil,{start="Blackhand's Command",startZone="Blackrock Spire",finish="Drakkisath's Brand",finishZone="Blackrock Spire",objective="That is one stupid orc. It would appear as if you need to find this brand and gain the Mark of Drakkisath in order to access the Orb of Command. The letter indicates that General Drakkisath guards the brand. Perhaps you should investigate.",minLevel=55,startItem=18987,itemName="Blackhand's Command"})
            },
            completion = {type = "QUEST", ids = {7761}},
        }
    }
})

A.itemNames[30622] = "Flamewrought Key"
A.itemNames[30637] = "Flamewrought Key"
add({
    id = "tbc_hfc_heroic",
    expansion = "tbc",
    category = "DUNGEON_ATTUNEMENT",
    instanceName = "Hellfire Citadel (Heroic)",
    instanceType = "Dungeon",
    dungeonKey = "hellfire_ramparts", artKey = "hellfire_ramparts",
    attunementName = "Flamewrought Key",
    accessType = "PERSONAL",
    minLevel = 70,
    keyItem = 30622, keyName = "Flamewrought Key",
    keyItemByFaction = {Alliance = 30622, Horde = 30637},
    source = "Purchased from Honor Hold (Alliance) or Thrallmar (Horde) Quartermaster at Honored reputation. Unlocks Heroic Ramparts, Blood Furnace, and Shattered Halls.",
    reputationByFaction = {Alliance = {factionID = 946, name = "Honor Hold", standing = 6, standingName = "Honored"}, Horde = {factionID = 947, name = "Thrallmar", standing = 6, standingName = "Honored"}},
    paths = {
        Both = {
            nodes = {

            },
            completion = {type = "QUEST", ids = {}},
        }
    }
})

A.itemNames[30623] = "Reservoir Key"
add({
    id = "tbc_cfr_heroic",
    expansion = "tbc",
    category = "DUNGEON_ATTUNEMENT",
    instanceName = "Coilfang Reservoir (Heroic)",
    instanceType = "Dungeon",
    dungeonKey = "slave_pens", artKey = "slave_pens",
    attunementName = "Reservoir Key",
    accessType = "PERSONAL",
    minLevel = 70,
    keyItem = 30623, keyName = "Reservoir Key",
    source = "Purchased from Fedryen Swiftspear in Zangarmarsh at Honored with Cenarion Expedition.",
    reputation = {factionID = 942, name = "Cenarion Expedition", standing = 6, standingName = "Honored"},
    paths = {
        Both = {
            nodes = {

            },
            completion = {type = "QUEST", ids = {}},
        }
    }
})

A.itemNames[30633] = "Auchenai Key"
add({
    id = "tbc_auch_heroic",
    expansion = "tbc",
    category = "DUNGEON_ATTUNEMENT",
    instanceName = "Auchindoun (Heroic)",
    instanceType = "Dungeon",
    dungeonKey = "mana_tombs", artKey = "mana_tombs",
    attunementName = "Auchenai Key",
    accessType = "PERSONAL",
    minLevel = 70,
    keyItem = 30633, keyName = "Auchenai Key",
    source = "Purchased from Nakodu in Shattrath Lower City at Honored with Lower City.",
    reputation = {factionID = 1011, name = "Lower City", standing = 6, standingName = "Honored"},
    paths = {
        Both = {
            nodes = {

            },
            completion = {type = "QUEST", ids = {}},
        }
    }
})

A.itemNames[30635] = "Key of Time"
add({
    id = "tbc_cot_heroic",
    expansion = "tbc",
    category = "DUNGEON_ATTUNEMENT",
    instanceName = "Caverns of Time (Heroic)",
    instanceType = "Dungeon",
    dungeonKey = "old_hillsbrad", artKey = "old_hillsbrad",
    attunementName = "Key of Time",
    accessType = "PERSONAL",
    minLevel = 70,
    keyItem = 30635, keyName = "Key of Time",
    source = "Purchased from Alurmi in Caverns of Time at Honored with Keepers of Time.",
    reputation = {factionID = 989, name = "Keepers of Time", standing = 6, standingName = "Honored"},
    paths = {
        Both = {
            nodes = {

            },
            completion = {type = "QUEST", ids = {}},
        }
    }
})

A.itemNames[30634] = "Warpforged Key"
add({
    id = "tbc_tk_heroic",
    expansion = "tbc",
    category = "DUNGEON_ATTUNEMENT",
    instanceName = "Tempest Keep (Heroic)",
    instanceType = "Dungeon",
    dungeonKey = "mechanar", artKey = "mechanar",
    attunementName = "Warpforged Key",
    accessType = "PERSONAL",
    minLevel = 70,
    keyItem = 30634, keyName = "Warpforged Key",
    source = "Purchased from Almaador in Shattrath Terrace of Light at Honored with The Sha'tar.",
    reputation = {factionID = 935, name = "The Sha'tar", standing = 6, standingName = "Honored"},
    paths = {
        Both = {
            nodes = {

            },
            completion = {type = "QUEST", ids = {}},
        }
    }
})

A.itemNames[27991] = "Shadow Labyrinth Key"
add({
    id = "shadow_labyrinth_key",
    expansion = "tbc",
    category = "DUNGEON_ATTUNEMENT",
    instanceName = "Shadow Labyrinth",
    instanceType = "Dungeon",
    dungeonKey = "shadow_labyrinth", artKey = "shadow_labyrinth",
    attunementName = "Shadow Labyrinth Key",
    accessType = "GROUP_KEY",
    minLevel = 65,
    keyItem = 27991, keyName = "Shadow Labyrinth Key",
    source = "Looted from The Talon King's Coffer after defeating Talon King Ikiss in Sethekk Halls.",
    paths = {
        Both = {
            nodes = {

            },
            completion = {type = "QUEST", ids = {}},
        }
    }
})

A.itemNames[28395] = "Shattered Halls Key"
add({
    id = "shattered_halls_key",
    expansion = "tbc",
    category = "DUNGEON_ATTUNEMENT",
    instanceName = "The Shattered Halls",
    instanceType = "Dungeon",
    dungeonKey = "shattered_halls", artKey = "shattered_halls",
    attunementName = "Shattered Halls Key",
    accessType = "GROUP_KEY",
    minLevel = 68,
    keyItem = 28395, keyName = "Shattered Halls Key",
    note = "Starts from Primed Key Mold dropped by Smith Gorlunk outside Black Temple in Shadowmoon Valley.",
    paths = {
        Alliance = {
            nodes = {
            N(10754,"Entry Into the Citadel",nil,{start="Primed Key Mold",startZone="Hellfire Peninsula",finish="Force Commander Danath Trollbane",finishZone="Hellfire Peninsula",objective="Bring the Primed Key Mold to Force Commander Danath at Honor Hold in Hellfire Peninsula.",minLevel=68,startItem=31239,itemName="Primed Key Mold"}),
            N(10762,"Grand Master Dumphry",NEXT(10754),{start="Force Commander Danath Trollbane",startZone="Hellfire Peninsula",finish="Dumphry",finishZone="Hellfire Peninsula",objective="Bring the Primed Key Mold to Dumphry in Honor Hold.",minLevel=68}),
            N(10763,"Dumphry's Request",NEXT(10762),{start="Dumphry",startZone="Hellfire Peninsula",finish="Dumphry",finishZone="Hellfire Peninsula",objective="Bring 4 Fel Iron Bars, 2 Arcane Dust and 4 Motes of Fire to Dumphry at Honor Hold in Hellfire Peninsula.",minLevel=68}),
            N(10764,"Hotter than Hell",NEXT(10763),{start="Dumphry",startZone="Hellfire Peninsula",finish="Dumphry",finishZone="Hellfire Peninsula",objective="Destroy a Fel Reaver in Hellfire Peninsula and plunge the Unfired Key Mold into its remains. Bring the Charred Key Mold to Dumphry in Honor Hold.",minLevel=68})
            },
            completion = {type = "QUEST", ids = {10764}},
        },
        Horde = {
            nodes = {
            N(10755,"Entry Into the Citadel",nil,{start="Primed Key Mold",startZone="Hellfire Peninsula",finish="Nazgrel",finishZone="Hellfire Peninsula",objective="Bring the Primed Key Mold to Nazgrel at Thrallmar in Hellfire Peninsula.",minLevel=68,startItem=31241,itemName="Primed Key Mold"}),
            N(10756,"Grand Master Rohok",NEXT(10755),{start="Nazgrel",startZone="Hellfire Peninsula",finish="Rohok",finishZone="Hellfire Peninsula",objective="Bring the Primed Key Mold to Rohok at Thrallmar in Hellfire Peninsula.",minLevel=68}),
            N(10757,"Rohok's Request",NEXT(10756),{start="Rohok",startZone="Hellfire Peninsula",finish="Rohok",finishZone="Hellfire Peninsula",objective="Bring 4 Fel Iron Bars, 2 Arcane Dust and 4 Motes of Fire to Rohok at Thrallmar in Hellfire Peninsula.",minLevel=68}),
            N(10758,"Hotter than Hell",NEXT(10757),{start="Rohok",startZone="Hellfire Peninsula",finish="Rohok",finishZone="Hellfire Peninsula",objective="Destroy a Fel Reaver in Hellfire Peninsula and plunge the Unfired Key Mold into its remains. Bring the Charred Key Mold to Rohok in Thrallmar.",minLevel=68})
            },
            completion = {type = "QUEST", ids = {10758}},
        }
    }
})

add({
    id = "cot_black_morass",
    expansion = "tbc",
    category = "DUNGEON_ATTUNEMENT",
    instanceName = "The Black Morass",
    instanceType = "Dungeon",
    dungeonKey = "black_morass", artKey = "black_morass",
    attunementName = "Opening the Dark Portal",
    accessType = "PERSONAL",
    minLevel = 66,
    paths = {
        Both = {
            nodes = {
            N(10279,"To The Master's Lair",nil,{start="Steward of Time",startZone="Tanaris",finish="Andormu",finishZone="Tanaris",objective="Speak to Andormu at the Caverns of Time.",minLevel=66}),
            N(10277,"The Caverns of Time",NEXT(10279),{start="Andormu",startZone="Tanaris",finish="Andormu",finishZone="Tanaris",objective="Andormu at the Caverns of Time has asked that you follow the Custodian of Time around the cavern.",minLevel=66}),
            N(10282,"Old Hillsbrad",NEXT(10277),{start="Andormu",startZone="Tanaris",finish="Erozion",finishZone="Old Hillsbrad Foothills",objective="Andormu at the Caverns of Time has asked that you venture to Old Hillsbrad and speak with Erozion.",minLevel=66}),
            N(10283,"Taretha's Diversion",NEXT(10282),{start="Erozion",startZone="Old Hillsbrad Foothills",finish="Thrall",finishZone="Old Hillsbrad Foothills",objective="Travel to Durnholde Keep and set 5 incendiary charges at the barrels located inside each of the internment lodges using the Pack of Incendiary Bombs given to you by Erozion. Speak to Thrall in the basement prison of Durnholde Keep when you have the Internment Lodges Set Ablaze.",minLevel=66}),
            N(10284,"Escape from Durnholde",NEXT(10283),{start="Thrall",startZone="Old Hillsbrad Foothills",finish="Erozion",finishZone="Old Hillsbrad Foothills",objective="When you are ready to proceed, let Thrall know. Follow Thrall out of Durnholde Keep and help him free Taretha and fulfill his destiny. Speak with Erozion in Old Hillsbrad should you complete this task.",minLevel=66}),
            N(10285,"Return to Andormu",NEXT(10284),{start="Erozion",startZone="Old Hillsbrad Foothills",finish="Andormu",finishZone="Tanaris",objective="Return to the child Andormu at the Caverns of Time in the Tanaris desert.",minLevel=66})
            },
            completion = {type = "QUEST", ids = {10285}},
        }
    }
})

A.itemNames[31084] = "Key to the Arcatraz"
add({
    id = "arcatraz_key",
    expansion = "tbc",
    category = "DUNGEON_ATTUNEMENT",
    instanceName = "The Arcatraz",
    instanceType = "Dungeon",
    dungeonKey = "arcatraz", artKey = "arcatraz",
    attunementName = "Key to the Arcatraz",
    accessType = "GROUP_KEY",
    minLevel = 68,
    keyItem = 31084, keyName = "Key to the Arcatraz",
    paths = {
        Both = {
            nodes = {
            N(10265,"Consortium Crystal Collection",nil,{start="Nether-Stalker Khay'ji",startZone="Netherstorm",finish="Nether-Stalker Khay'ji",finishZone="Netherstorm",objective="Obtain an Arklon Crystal Artifact and return it to Nether-Stalker Khay'ji at Area 52 in the Netherstorm.",minLevel=67}),
            N(10262,"A Heap of Ethereals",NEXT(10265),{start="Nether-Stalker Khay'ji",startZone="Netherstorm",finish="Nether-Stalker Khay'ji",finishZone="Netherstorm",objective="Collect 10 Zaxxis Insignias and return them to Nether-Stalker Khay'ji at Area 52 in the Netherstorm.",minLevel=67}),
            N(10205,"Warp-Raider Nesaad",NEXT(10262),{start="Nether-Stalker Khay'ji",startZone="Netherstorm",finish="Nether-Stalker Khay'ji",finishZone="Netherstorm",objective="Kill Warp-Raider Nesaad and then return to Nether-Stalker Khay'ji at Area 52 in the Netherstorm.",minLevel=67}),
            N(10266,"Request for Assistance",NEXT(10205),{start="Nether-Stalker Khay'ji",startZone="Netherstorm",finish="Gahruj",finishZone="Netherstorm",objective="Seek out and offer your services to Gahruj. He is located at the Midrealm Post inside Eco-Dome Midrealm in the Netherstorm.",minLevel=67}),
            N(10267,"Rightful Repossession",NEXT(10266),{start="Gahruj",startZone="Netherstorm",finish="Gahruj",finishZone="Netherstorm",objective="Collect 10 Boxes of Surveying Equipment and return them to Gahruj at the Midrealm Post inside Eco-Dome Midrealm in the Netherstorm.",minLevel=67}),
            N(10268,"An Audience with the Prince",NEXT(10267),{start="Gahruj",startZone="Netherstorm",finish="Image of Nexus-Prince Haramad",finishZone="Netherstorm",objective="Deliver the Surveying Equipment to the Image of Nexus-Prince Haramad at the Stormspire in the Netherstorm.",minLevel=67}),
            N(10269,"Triangulation Point One",NEXT(10268),{start="Image of Nexus-Prince Haramad",startZone="Netherstorm",finish="Dealer Hazzin",finishZone="Netherstorm",objective="Use the Triangulation Device to point your way toward the first triangulation point. Once you have found it, report the location to Dealer Hazzin at the Protectorate Watchpost on the Manaforge Ultris island in the Netherstorm.",minLevel=67}),
            N(10275,"Triangulation Point Two",NEXT(10269),{start="Dealer Hazzin",startZone="Netherstorm",finish="Wind Trader Tuluman",finishZone="Netherstorm",objective="Use the Triangulation Device to point your way toward the second triangulation point. Once you have found it, report the location to Wind Trader Tuluman at Tuluman's Landing, just on the other side of the bridge from the Manaforge Ara island in the Netherstorm.",minLevel=67}),
            N(10276,"Full Triangle",NEXT(10275),{start="Wind Trader Tuluman",startZone="Netherstorm",finish="Image of Nexus-Prince Haramad",finishZone="Netherstorm",objective="Recover the Ata'mal Crystal and deliver it to the Image of Nexus-Prince Haramad at the Stormspire in the Netherstorm.",minLevel=67}),
            N(10280,"Special Delivery to Shattrath City",NEXT(10276),{start="Image of Nexus-Prince Haramad",startZone="Netherstorm",finish="A'dal",finishZone="Shattrath City",objective="Deliver the Ata'mal Crystal to A'dal on the Terrace of Light in Shattrath City.",minLevel=67}),
            N(10704,"How to Break Into the Arcatraz",NEXT(10280),{start="A'dal",startZone="Shattrath City",finish="A'dal",finishZone="Shattrath City",objective="A'dal has tasked you with the recovery of the Top and Bottom Shards of the Arcatraz Key. Return them to him, and he will fashion them into the Key to the Arcatraz for you.",minLevel=67})
            },
            completion = {type = "QUEST", ids = {10704}},
        }
    }
})

add({
    id = "magisters_terrace_heroic",
    expansion = "tbc",
    category = "DUNGEON_ATTUNEMENT",
    instanceName = "Magisters' Terrace (Heroic)",
    instanceType = "Dungeon",
    dungeonKey = "magisters_terrace", artKey = "magisters_terrace",
    attunementName = "Hard to Kill",
    accessType = "PERSONAL",
    minLevel = 70,
    paths = {
        Both = {
            nodes = {
            N(11488,"Magisters' Terrace",nil,{start="Exarch Larethor",startZone="Isle of Quel'Danas",finish="Tyrith",finishZone="Magisters' Terrace",objective="Exarch Larethor at the Shattered Sun Staging Area wants you to search Magisters' Terrace and find Tyrith, a blood elf spy.",minLevel=70}),
            N(11490,"The Scryer's Scryer",NEXT(11488),{start="Tyrith",startZone="Magisters' Terrace",finish="Kalecgos",finishZone="Magisters' Terrace",objective="Tyrith wants you to use the orb on the balcony in Magisters' Terrace.",minLevel=70}),
            N(11492,"Hard to Kill",NEXT(11490),{start="Kalecgos",startZone="Magisters' Terrace",finish="Exarch Larethor",finishZone="Isle of Quel'Danas",objective="Kalecgos has asked you to defeat Kael'thas in Magisters' Terrace. You are to take Kael's head and report back to Larethor at the Shattered Sun Staging Area.",minLevel=70})
            },
            completion = {type = "QUEST", ids = {11492}},
        }
    }
})

A.itemNames[24490] = "The Master's Key"
add({
    id = "karazhan_key",
    expansion = "tbc",
    category = "RAID_ATTUNEMENT",
    instanceName = "Karazhan",
    instanceType = "Raid",
    dungeonKey = "karazhan", artKey = "karazhan",
    attunementName = "The Master's Key",
    accessType = "GROUP_KEY",
    minLevel = 68,
    keyItem = 24490, keyName = "The Master's Key",
    paths = {
        Both = {
            nodes = {
            N(9824,"Arcane Disturbances",nil,{start="Archmage Alturus",startZone="Deadwind Pass",finish="Archmage Alturus",finishZone="Deadwind Pass",objective="Use the Violet Scrying Crystal near underground sources of water in the Master's Cellar and return to Archmage Alturus outside of Karazhan.",minLevel=68}),
            N(9825,"Restless Activity",NEXT(9824),{start="Archmage Alturus",startZone="Deadwind Pass",finish="Archmage Alturus",finishZone="Deadwind Pass",objective="Bring 10 Ghostly Essences to Archmage Alturus outside of Karazhan.",minLevel=68}),
            N(9826,"Contact from Dalaran",NEXT(9825),{start="Archmage Alturus",startZone="Deadwind Pass",finish="Archmage Cedric",finishZone="Alterac Mountains",objective="Bring Alturus's Report to Archmage Cedric in the outskirts of Dalaran Crater.",minLevel=68}),
            N(9829,"Khadgar",NEXT(9826),{start="Archmage Cedric",startZone="Alterac Mountains",finish="Khadgar",finishZone="Shattrath City",objective="Deliver Alturus's Report to Khadgar in Shattrath City in Terokkar Forest.",minLevel=68}),
            N(9831,"Entry Into Karazhan",NEXT(9829),{start="Khadgar",startZone="Shattrath City",finish="Khadgar",finishZone="Shattrath City",objective="Khadgar wants you to enter the Shadow Labyrinth at Auchindoun and retrieve the First Key Fragment from an Arcane Container hidden there.",minLevel=68}),
            N(9832,"The Second and Third Fragments",NEXT(9831),{start="Khadgar",startZone="Shattrath City",finish="Khadgar",finishZone="Shattrath City",objective="Obtain the Second Key Fragment from an Arcane Container inside Coilfang Reservoir and the Third Key Fragment from an Arcane Container inside Tempest Keep. Return to Khadgar in Shattrath City after you've completed this task.",minLevel=68}),
            N(9836,"The Master's Touch",NEXT(9832),{start="Khadgar",startZone="Shattrath City",finish="Medivh",finishZone="The Black Morass",objective="Go into the Caverns of Time and convince Medivh to enable your Restored Apprentice's Key.",minLevel=68}),
            N(9837,"Return to Khadgar",NEXT(9836),{start="Medivh",startZone="The Black Morass",finish="Khadgar",finishZone="Shattrath City",objective="Return to Khadgar in Shattrath City and show him the Master's Key.",minLevel=68})
            },
            completion = {type = "QUEST", ids = {9837}},
        }
    }
})

A.itemNames[42482] = "The Violet Hold Key"
add({
    id = "violet_hold_key",
    expansion = "wotlk",
    category = "DUNGEON_ATTUNEMENT",
    instanceName = "The Violet Hold",
    instanceType = "Dungeon",
    dungeonKey = "violet_hold", artKey = "violet_hold",
    attunementName = "The Violet Hold Key",
    accessType = "GROUP_KEY",
    minLevel = 75,
    keyItem = 42482, keyName = "The Violet Hold Key",
    paths = {
        Both = {
            nodes = {
            N(13158,"Discretion is Key",nil,{start="Rhonin",startZone="Dalaran",finish="Warden Alturas",finishZone="Dalaran",objective="Rhonin wants you to go to the Violet Hold in Dalaran and speak with Warden Alturas.",minLevel=75}),
            N(13159,"Containment",NEXT(13158),{start="Warden Alturas",startZone="Dalaran",finish="Warden Alturas",finishZone="Dalaran",objective="Warden Alturas wants you to enter the Violet Hold and put and end to the blue dragon invasion force. You are to report back to him once Cyanigosa is slain.",minLevel=75})
            },
            completion = {type = "QUEST", ids = {13159}},
        }
    }
})

add({
    id = "frozen_halls_unlock",
    expansion = "wotlk",
    category = "DUNGEON_ATTUNEMENT",
    instanceName = "Pit of Saron & Halls of Reflection",
    instanceType = "Dungeon",
    dungeonKey = "halls_of_reflection", artKey = "halls_of_reflection",
    attunementName = "Inside the Frozen Citadel",
    accessType = "PERSONAL",
    minLevel = 80,
    note = "Mandatory WotLK 3.3.5a progression chain through The Forge of Souls and Pit of Saron to unlock Pit of Saron and Halls of Reflection.",
    paths = {
        Alliance = {
            nodes = {
            N(24510,"Inside the Frozen Citadel",nil,{start="Apprentice Nelphi",startZone="Dalaran",finish="Lady Jaina Proudmoore",finishZone="The Forge of Souls",objective="Enter The Forge of Souls from the side of Icecrown Citadel and find Lady Jaina Proudmoore.",minLevel=78}),
            N(24499,"Echoes of Tortured Souls",NEXT(24510),{start="Lady Jaina Proudmoore",startZone="The Forge of Souls",finish="Lady Jaina Proudmoore",finishZone="The Forge of Souls",objective="Kill Bronjahm and the Devourer of Souls to secure access to the Pit of Saron.",minLevel=78}),
            N(24683,"The Pit of Saron",NEXT(24499),{start="Lady Jaina Proudmoore",startZone="Pit of Saron",finish="Lady Jaina Proudmoore",finishZone="Pit of Saron",objective="Meet Lady Jaina Proudmoore just inside the Pit of Saron.",minLevel=78}),
            N(24498,"The Path to the Citadel",NEXT(24683),{start="Lady Jaina Proudmoore",startZone="Pit of Saron",finish="Martin Victus",finishZone="Pit of Saron",objective="Free 15 Alliance Slaves and kill Forgemaster Garfrost.",minLevel=78}),
            N(24710,"Deliverance from the Pit",NEXT(24498),{start="Martin Victus",startZone="Pit of Saron",finish="Lady Jaina Proudmoore",finishZone="Pit of Saron",objective="Kill Scourgelord Tyrannus.",minLevel=78}),
            N(24711,"Frostmourne",NEXT(24710),{start="Lady Jaina Proudmoore",startZone="Halls of Reflection",finish="Lady Jaina Proudmoore",finishZone="Halls of Reflection",objective="Meet Lady Jaina Proudmoore at the entrance to the Halls of Reflection.",minLevel=78})
            },
            completion = {type = "QUEST", ids = {24711}},
        },
        Horde = {
            nodes = {
            N(24506,"Inside the Frozen Citadel",nil,{start="Dark Ranger Vorel",startZone="Dalaran",finish="Lady Sylvanas Windrunner",finishZone="The Forge of Souls",objective="Enter The Forge of Souls from the side of Icecrown Citadel and locate Lady Sylvanas Windrunner.",minLevel=78}),
            N(24511,"Echoes of Tortured Souls",NEXT(24506),{start="Lady Sylvanas Windrunner",startZone="The Forge of Souls",finish="Lady Sylvanas Windrunner",finishZone="The Forge of Souls",objective="Kill Bronjahm and the Devourer of Souls to secure access to the Pit of Saron.",minLevel=78}),
            N(24682,"The Pit of Saron",NEXT(24511),{start="Lady Sylvanas Windrunner",startZone="Pit of Saron",finish="Lady Sylvanas Windrunner",finishZone="Pit of Saron",objective="Meet Lady Sylvanas Windrunner inside the entrace to the Pit of Saron.",minLevel=78}),
            N(24507,"The Path to the Citadel",NEXT(24682),{start="Lady Sylvanas Windrunner",startZone="Pit of Saron",finish="Gorkun Ironskull",finishZone="Pit of Saron",objective="Free 15 Horde Slaves and kill Forgemaster Garfrost.",minLevel=78}),
            N(24712,"Deliverance from the Pit",NEXT(24507),{start="Gorkun Ironskull",startZone="Pit of Saron",finish="Lady Sylvanas Windrunner",finishZone="Pit of Saron",objective="Kill Scourgelord Tyrannus.",minLevel=78}),
            N(24713,"Frostmourne",NEXT(24712),{start="Lady Sylvanas Windrunner",startZone="Halls of Reflection",finish="Lady Sylvanas Windrunner",finishZone="Halls of Reflection",objective="Meet Lady Sylvanas Windrunner inside the entrance to the Halls of Reflection.",minLevel=78})
            },
            completion = {type = "QUEST", ids = {24713}},
        }
    }
})

A.itemNames[44582] = "Key to the Focusing Iris"
add({
    id = "eoe_key_10",
    expansion = "wotlk",
    category = "RAID_ATTUNEMENT",
    instanceName = "The Eye of Eternity (10)",
    instanceType = "Raid",
    dungeonKey = "eye_of_eternity", artKey = "eye_of_eternity",
    attunementName = "Key to the Focusing Iris",
    accessType = "GROUP_KEY",
    minLevel = 80,
    keyItem = 44582, keyName = "Key to the Focusing Iris",
    note = "Drops from Sapphiron in 10-player Naxxramas. Only one raid member needs the key to activate the Focusing Iris and summon Malygos.",
    paths = {
        Both = {
            nodes = {
            N(13372,"The Key to the Focusing Iris",nil,{start="Key to the Focusing Iris",startZone="Dragonblight",finish="Alexstrasza the Life-Binder",finishZone="Dragonblight",objective="Deliver the Key to the Focusing Iris to Alexstrasza the Life-Binder atop Wyrmrest Temple in the Dragonblight.",minLevel=80,startItem=44569,itemName="Key to the Focusing Iris"})
            },
            completion = {type = "QUEST", ids = {13372}},
        }
    }
})

A.itemNames[44581] = "Heroic Key to the Focusing Iris"
add({
    id = "eoe_key_25",
    expansion = "wotlk",
    category = "RAID_ATTUNEMENT",
    instanceName = "The Eye of Eternity (25)",
    instanceType = "Raid",
    dungeonKey = "eye_of_eternity", artKey = "eye_of_eternity",
    attunementName = "Heroic Key to the Focusing Iris",
    accessType = "GROUP_KEY",
    minLevel = 80,
    keyItem = 44581, keyName = "Heroic Key to the Focusing Iris",
    note = "Drops from Sapphiron in 25-player Naxxramas. Allows summoning Malygos on both 10-player and 25-player.",
    paths = {
        Both = {
            nodes = {
            N(13375,"The Heroic Key to the Focusing Iris",nil,{start="Heroic Key to the Focusing Iris",startZone="Dragonblight",finish="Alexstrasza the Life-Binder",finishZone="Dragonblight",objective="Deliver the Heroic Key to the Focusing Iris to Alexstrasza the Life-Binder atop Wyrmrest Temple in the Dragonblight.",minLevel=80,startItem=44577,itemName="Heroic Key to the Focusing Iris"})
            },
            completion = {type = "QUEST", ids = {13375}},
        }
    }
})

A.itemNames[45796] = "Celestial Planetarium Key"
add({
    id = "ulduar_algalon_10",
    expansion = "wotlk",
    category = "RAID_ATTUNEMENT",
    instanceName = "Ulduar — Algalon (10)",
    instanceType = "Raid",
    dungeonKey = "ulduar", artKey = "ulduar",
    attunementName = "Celestial Planetarium Key",
    accessType = "GROUP_KEY",
    minLevel = 80,
    keyItem = 45796, keyName = "Celestial Planetarium Key",
    note = "Starts from Archivum Data Disc dropped by Assembly of Iron (Hard Mode, 10-player) and requires all four Watcher sigils (Hodir, Thorim, Freya, Mimiron Hard Modes).",
    paths = {
        Both = {
            nodes = {
            N(13604,"Archivum Data Disc",nil,{start="Archivum Data Disc",startZone="Ulduar",finish="Archivum Console",finishZone="Ulduar",objective="Bring the Archivum Data Disc to the Archivum Console in Ulduar.",minLevel=80,startItem=45506,itemName="Archivum Data Disc"}),
            N(13607,"The Celestial Planetarium",NEXT(13604),{start="Prospector Doren",startZone="Ulduar",finish="Prospector Doren",finishZone="Ulduar",objective="Prospector Doren at the Archivum in Ulduar wants you to locate the entrance to the Celestial Planetarium.",minLevel=80}),
            N(13606,"Freya's Sigil",NEXT(13607),{start="Prospector Doren",startZone="Ulduar",finish="Prospector Doren",finishZone="Ulduar",objective="Prospector Doren at the Archivum in Ulduar wants you to obtain Freya's Sigil. For more information on obtaining Freya's Sigil consult the Archivum Console.",minLevel=80}),
            N(13609,"Hodir's Sigil",NEXT(13607),{start="Prospector Doren",startZone="Ulduar",finish="Prospector Doren",finishZone="Ulduar",objective="Prospector Doren at the Archivum in Ulduar wants you to obtain Hodir's Sigil. For more information on obtaining Hodir's Sigil, consult the Archivum Console.",minLevel=80}),
            N(13610,"Thorim's Sigil",NEXT(13607),{start="Prospector Doren",startZone="Ulduar",finish="Prospector Doren",finishZone="Ulduar",objective="Prospector Doren at the Archivum in Ulduar wants you to obtain Thorim's Sigil. For more information on obtaining Thorim's Sigil consult the Archivum Console.",minLevel=80}),
            N(13611,"Mimiron's Sigil",NEXT(13607),{start="Prospector Doren",startZone="Ulduar",finish="Prospector Doren",finishZone="Ulduar",objective="Prospector Doren at the Ulduar Archivum wants you to obtain Mimiron's Sigil. For more information on obtaining Mimiron's Sigil consult the Archivum Console.",minLevel=80}),
            N(13614,"Algalon",ALL_OF(13606,13609,13610,13611),{start="Prospector Doren",startZone="Ulduar",finish="Archivum Console",finishZone="Ulduar",objective="Bring the Sigils of the Watchers to the Archivum Console in Ulduar.",minLevel=80})
            },
            completion = {type = "QUEST", ids = {13614}},
        }
    }
})

A.itemNames[45798] = "Heroic Celestial Planetarium Key"
add({
    id = "ulduar_algalon_25",
    expansion = "wotlk",
    category = "RAID_ATTUNEMENT",
    instanceName = "Ulduar — Algalon (25)",
    instanceType = "Raid",
    dungeonKey = "ulduar", artKey = "ulduar",
    attunementName = "Heroic Celestial Planetarium Key",
    accessType = "GROUP_KEY",
    minLevel = 80,
    keyItem = 45798, keyName = "Heroic Celestial Planetarium Key",
    note = "Starts from Archivum Data Disc dropped by Assembly of Iron (Hard Mode, 25-player) and requires all four 25-player Hard Mode Watcher sigils.",
    paths = {
        Both = {
            nodes = {
            N(13817,"Heroic: Archivum Data Disc",nil,{start="Archivum Data Disc",startZone="Ulduar",finish="Archivum Console",finishZone="Ulduar",objective="Bring the Archivum Data Disc to the Archivum Console in Ulduar.",minLevel=80,startItem=45857,itemName="Archivum Data Disc"}),
            N(13816,"Heroic: The Celestial Planetarium",NEXT(13817),{start="Prospector Loren",startZone="Ulduar",finish="Prospector Loren",finishZone="Ulduar",objective="Prospector Loren at the Archivum in Ulduar wants you to locate the entrance to the Celestial Planetarium.",minLevel=80}),
            N(13821,"Heroic: Freya's Sigil",NEXT(13816),{start="Prospector Loren",startZone="Ulduar",finish="Prospector Loren",finishZone="Ulduar",objective="Prospector Loren at the Archivum in Ulduar wants you to obtain Freya's Sigil. For more information on obtaining Freya's Sigil consult the Archivum Console.",minLevel=80}),
            N(13822,"Heroic: Hodir's Sigil",NEXT(13816),{start="Prospector Loren",startZone="Ulduar",finish="Prospector Loren",finishZone="Ulduar",objective="Prospector Loren at the Archivum in Ulduar wants you to obtain Hodir's Sigil. For more information on obtaining Hodir's Sigil, consult the Archivum Console.",minLevel=80}),
            N(13823,"Heroic: Thorim's Sigil",NEXT(13816),{start="Prospector Loren",startZone="Ulduar",finish="Prospector Loren",finishZone="Ulduar",objective="Prospector Loren at the Archivum in Ulduar wants you to obtain Thorim's Sigil. For more information on obtaining Thorim's Sigil consult the Archivum Console.",minLevel=80}),
            N(13824,"Heroic: Mimiron's Sigil",NEXT(13816),{start="Prospector Loren",startZone="Ulduar",finish="Prospector Loren",finishZone="Ulduar",objective="Prospector Loren at the Ulduar Archivum wants you to obtain Mimiron's Sigil. For more information on obtaining Mimiron's Sigil consult the Archivum Console.",minLevel=80}),
            N(13818,"Heroic: Algalon",ALL_OF(13821,13822,13823,13824),{start="Prospector Loren",startZone="Ulduar",finish="Archivum Console",finishZone="Ulduar",objective="Bring the Sigils of the Watchers to the Archivum Console in Ulduar.",minLevel=80})
            },
            completion = {type = "QUEST", ids = {13818}},
        }
    }
})
