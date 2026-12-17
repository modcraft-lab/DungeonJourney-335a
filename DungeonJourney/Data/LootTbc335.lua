local _, DJ = ...
local D = DJ.Data
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Watchkeeper Gargolmar",npcID=17306,level="62",lootByMode={["normal"]={
  {itemID=24024,name="Pauldrons of Arcane Rage",quality=3,slot="Shoulder, Cloth",dropRate="14.69%",armorKey="CLOTH"},
  {itemID=24023,name="Bracers of Finesse",quality=3,slot="Wrist, Leather",dropRate="13.29%",armorKey="LEATHER"},
  {itemID=24022,name="Scale Leggings of the Skirmisher",quality=3,slot="Legs, Mail",dropRate="14.38%",armorKey="MAIL"},
  {itemID=24021,name="Light-Touched Breastplate",quality=3,slot="Chest, Plate",dropRate="13.03%",armorKey="PLATE"},
  {itemID=24020,name="Shadowrend Longblade",quality=3,slot="One-Hand, Sword",dropRate="13.09%",weaponKey="SWORD_1H"},
  {itemID=23881,name="Gargolmar's Hand",quality=1,slot="Quest Item",dropRate="100%"}
},["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30593,name="Iridescent Fire Opal",quality=4,slot="Gem",dropRate="11.11%"},
  {itemID=30594,name="Effulgent Chrysoprase",quality=4,slot="Gem",dropRate="12.35%"},
  {itemID=30592,name="Steady Chrysoprase",quality=4,slot="Gem",dropRate="8.64%"},
  {itemID=27448,name="Cloak of the Everliving",quality=3,slot="Back",dropRate="28.37%",equipLoc="INVTYPE_CLOAK"},
  {itemID=27451,name="Boots of the Darkwalker",quality=3,slot="Feet, Cloth",dropRate="16.61%",armorKey="CLOTH"},
  {itemID=27450,name="Wild Stalker Boots",quality=3,slot="Feet, Mail",dropRate="14.19%",armorKey="MAIL"},
  {itemID=27447,name="Bracers of Just Rewards",quality=3,slot="Wrist, Plate",dropRate="13.84%",armorKey="PLATE"},
  {itemID=27449,name="Blood Knight Defender",quality=3,slot="Shield",dropRate="13.15%",armorKey="SHIELD"},
  {itemID=23881,name="Gargolmar's Hand",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Omor the Unscarred",npcID=17308,level="62",lootByMode={["heroic"]={
  {itemID=27465,name="Mana-Etched Gloves",quality=3,slot="Hands, Cloth",dropRate="11.74%",armorKey="CLOTH"},
  {itemID=27466,name="Headdress of Alacrity",quality=3,slot="Head, Cloth",dropRate="12.10%",armorKey="CLOTH"},
  {itemID=27462,name="Crimson Bracers of Gloom",quality=3,slot="Wrist, Cloth",dropRate="7.12%",armorKey="CLOTH"},
  {itemID=27467,name="Silent-Strider Kneeboots",quality=3,slot="Feet, Leather",dropRate="16.37%",armorKey="LEATHER"},
  {itemID=27478,name="Girdle of the Blasted Reaches",quality=3,slot="Waist, Mail",dropRate="14.59%",armorKey="MAIL"},
  {itemID=27539,name="Justice Bearer's Pauldrons",quality=3,slot="Shoulder, Plate",dropRate="8.90%",armorKey="PLATE"},
  {itemID=27906,name="Crimsonforge Breastplate",quality=3,slot="Chest, Plate",dropRate="12.10%",armorKey="PLATE"},
  {itemID=27464,name="Omor's Unyielding Will",quality=3,slot="Neck",dropRate="13.52%"},
  {itemID=27895,name="Band of Many Prisms",quality=3,slot="Ring",dropRate="11.74%"},
  {itemID=27477,name="Faol's Signet of Cleansing",quality=3,slot="Held in Off-Hand",dropRate="10.32%"},
  {itemID=27463,name="Terror Flame Dagger",quality=3,slot="One-Hand, Dagger",dropRate="8.90%",weaponKey="DAGGER"},
  {itemID=27476,name="Truncheon of Five Hells",quality=3,slot="One-Hand, Mace",dropRate="9.25%",weaponKey="MACE_1H"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30593,name="Iridescent Fire Opal",quality=4,slot="Gem",dropRate="11.11%"},
  {itemID=30594,name="Effulgent Chrysoprase",quality=4,slot="Gem",dropRate="12.35%"},
  {itemID=30592,name="Steady Chrysoprase",quality=4,slot="Gem",dropRate="8.64%"}
},["normal"]={
  {itemID=24090,name="Bloodstained Ravager Gauntlets",quality=3,slot="Hands, Mail",dropRate="12.14%",armorKey="MAIL"},
  {itemID=24091,name="Tenacious Defender",quality=3,slot="Waist, Plate",dropRate="12.67%",armorKey="PLATE"},
  {itemID=24073,name="Garotte-String Necklace",quality=3,slot="Neck",dropRate="11.60%"},
  {itemID=24096,name="Heartblood Prayer Beads",quality=3,slot="Neck",dropRate="11.15%"},
  {itemID=24094,name="Heart Fire Warhammer",quality=3,slot="Two-Hand, Mace",dropRate="14.76%",weaponKey="MACE_2H"},
  {itemID=24069,name="Crystalfire Staff",quality=3,slot="Staff",dropRate="12.43%",weaponKey="STAFF"},
  {itemID=23886,name="Omor's Hoof",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Vazruden",npcID=17537,level="62",lootByMode={["normal"]={
  {itemID=24150,name="Mok'Nathal Wildercloak",quality=3,slot="Back",dropRate="15.65%",equipLoc="INVTYPE_CLOAK"},
  {itemID=24083,name="Lifegiver Britches",quality=3,slot="Legs, Cloth",dropRate="17.00%",armorKey="CLOTH"},
  {itemID=24063,name="Shifting Sash of Midnight",quality=3,slot="Waist, Leather",dropRate="17.25%",armorKey="LEATHER"},
  {itemID=24046,name="Kilt of Rolling Thunders",quality=3,slot="Legs, Mail",dropRate="15.96%",armorKey="MAIL"},
  {itemID=24064,name="Ironsole Clompers",quality=3,slot="Feet, Plate",dropRate="13.80%",armorKey="PLATE"},
  {itemID=24045,name="Band of Renewal",quality=3,slot="Ring",dropRate="14.44%"},
  {itemID=24154,name="Witching Band",quality=3,slot="Ring",dropRate="13.23%"},
  {itemID=24151,name="Mok'Nathal Clan Ring",quality=3,slot="Ring",dropRate="15.45%"},
  {itemID=24044,name="Hellreaver",quality=3,slot="Polearm",dropRate="13.91%",weaponKey="POLEARM"},
  {itemID=24155,name="Ursol's Claw",quality=3,slot="Staff",dropRate="16.21%",weaponKey="STAFF"},
  {itemID=23892,name="Ominous Letter",quality=1,slot="This Item Begins a Quest",dropRate="100%"},
  {itemID=23901,name="Nazan's Head",quality=1,slot="Quest Item",dropRate="100%"}
},
["heroic"]={
  {itemID=29264,name="Tree-Mender's Belt",quality=4,slot="Waist, Leather",armorKey="LEATHER"},
  {itemID=32077,name="Wrath Infused Gauntlets",quality=4,slot="Hands, Mail",armorKey="MAIL"},
  {itemID=29238,name="Lion's Heart Girdle",quality=4,slot="Waist, Plate",armorKey="PLATE"},
  {itemID=29346,name="Feltooth Eviscerator",quality=4,slot="One-Hand, Dagger",weaponKey="DAGGER"},
  {itemID=27452,name="Light Scribe Bands",quality=3,slot="Wrist, Cloth",armorKey="CLOTH"},
  {itemID=27461,name="Chestguard of the Prowler",quality=3,slot="Chest, Leather",armorKey="LEATHER"},
  {itemID=27456,name="Raiments of Nature's Breath",quality=3,slot="Chest, Leather",armorKey="LEATHER"},
  {itemID=27454,name="Volcanic Pauldrons",quality=3,slot="Shoulder, Mail",armorKey="MAIL"},
  {itemID=27458,name="Oceansong Kilt",quality=3,slot="Legs, Mail",armorKey="MAIL"},
  {itemID=27455,name="Irondrake Faceguard",quality=3,slot="Head, Plate",armorKey="PLATE"},
  {itemID=27459,name="Vambraces of Daring",quality=3,slot="Wrist, Plate",armorKey="PLATE"},
  {itemID=27457,name="Life Bearer's Gauntlets",quality=3,slot="Hands, Plate",armorKey="PLATE"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token"},
  {itemID=30593,name="Iridescent Fire Opal",quality=4,slot="Token"},
  {itemID=30594,name="Effulgent Chrysoprase",quality=4,slot="Token"},
  {itemID=30592,name="Steady Chrysoprase",quality=4,slot="Token"},
  {itemID=27453,name="Averinn's Ring of Slaying",quality=3,slot="Ring"},
  {itemID=27460,name="Reavers' Ring",quality=3,slot="Ring"},
  {itemID=23892,name="Ominous Letter",quality=1,slot="Quest Item"},
  {itemID=23901,name="Nazan's Head",quality=1,slot="Quest Item"}
}}}
D.companion["hellfire_ramparts"] = {location="Hellfire Peninsula", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="The Maker",npcID=17381,level="62",lootByMode={["normal"]={
  {itemID=24388,name="Girdle of the Gale Storm",quality=3,slot="Waist, Mail",dropRate="15.84%",armorKey="MAIL"},
  {itemID=24387,name="Ironblade Gauntlets",quality=3,slot="Hands, Plate",dropRate="13.27%",armorKey="PLATE"},
  {itemID=24385,name="Pendant of Battle-Lust",quality=3,slot="Neck",dropRate="15.43%"},
  {itemID=24386,name="Libram of Saints Departed",quality=3,slot="Relic, Libram",dropRate="14.78%",armorKey="LIBRAM"},
  {itemID=24384,name="Diamond-Core Sledgemace",quality=3,slot="Main Hand, Mace",dropRate="12.90%",weaponKey="MACE_1H"}
},["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30601,name="Beaming Fire Opal",quality=4,slot="Gem",dropRate="18.18%"},
  {itemID=30600,name="Fluorescent Tanzanite",quality=4,slot="Gem",dropRate="9.85%"},
  {itemID=30602,name="Jagged Chrysoprase",quality=4,slot="Gem",dropRate="12.12%"},
  {itemID=27485,name="Embroidered Cape of Mysteries",quality=3,slot="Back",dropRate="13.89%",equipLoc="INVTYPE_CLOAK"},
  {itemID=27488,name="Mage-Collar of the Firestorm",quality=3,slot="Head, Cloth",dropRate="16.67%",armorKey="CLOTH"},
  {itemID=27483,name="Moon-Touched Bands",quality=3,slot="Wrist, Leather",dropRate="25.00%",armorKey="LEATHER"},
  {itemID=27487,name="Bloodlord Legplates",quality=3,slot="Legs, Plate",dropRate="9.26%",armorKey="PLATE"},
  {itemID=27484,name="Libram of Avengement",quality=3,slot="Relic, Libram",dropRate="14.81%",armorKey="LIBRAM"}
}}}
bosses[#bosses + 1] = {name="Broggok",npcID=17380,level="63",lootByMode={["normal"]={
  {itemID=24392,name="Arcing Bracers",quality=3,slot="Wrist, Cloth",dropRate="14.37%",armorKey="CLOTH"},
  {itemID=24393,name="Bloody Surgeon's Mitts",quality=3,slot="Hands, Cloth",dropRate="17.62%",armorKey="CLOTH"},
  {itemID=24391,name="Kilt of the Night Strider",quality=3,slot="Legs, Leather",dropRate="16.58%",armorKey="LEATHER"},
  {itemID=24390,name="Auslese's Light Channeler",quality=3,slot="Trinket",dropRate="11.57%"},
  {itemID=24389,name="Legion Blunderbuss",quality=3,slot="Gun",dropRate="17.69%",weaponKey="GUN"}
},["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30601,name="Beaming Fire Opal",quality=4,slot="Gem",dropRate="18.18%"},
  {itemID=30600,name="Fluorescent Tanzanite",quality=4,slot="Gem",dropRate="9.85%"},
  {itemID=30602,name="Jagged Chrysoprase",quality=4,slot="Gem",dropRate="12.12%"},
  {itemID=27848,name="Embroidered Spellpyre Boots",quality=3,slot="Feet, Cloth",dropRate="8.33%",armorKey="CLOTH"},
  {itemID=27492,name="Moonchild Leggings",quality=3,slot="Legs, Leather",dropRate="13.89%",armorKey="LEATHER"},
  {itemID=27489,name="Virtue Bearer's Vambraces",quality=3,slot="Wrist, Plate",dropRate="22.22%",armorKey="PLATE"},
  {itemID=27491,name="Signet of Repose",quality=3,slot="Ring",dropRate="30.56%"},
  {itemID=27490,name="Firebrand Battleaxe",quality=3,slot="One-Hand, Axe",dropRate="9.72%",weaponKey="AXE_1H"}
}}}
bosses[#bosses + 1] = {name="Keli'dan the Breaker",npcID=17377,level="63",lootByMode={["normal"]={
  {itemID=24397,name="Raiments of Divine Authority",quality=3,slot="Chest, Cloth",dropRate="16.92%",armorKey="CLOTH"},
  {itemID=24395,name="Mindfire Waistband",quality=3,slot="Waist, Cloth",dropRate="16.64%",armorKey="CLOTH"},
  {itemID=24398,name="Mantle of the Dusk-Dweller",quality=3,slot="Shoulder, Leather",dropRate="14.29%",armorKey="LEATHER"},
  {itemID=24396,name="Vest of Vengeance",quality=3,slot="Chest, Leather",dropRate="15.46%",armorKey="LEATHER"},
  {itemID=24394,name="Warsong Howling Axe",quality=3,slot="Two-Hand, Axe",dropRate="15.52%",weaponKey="AXE_2H"}
},["heroic"]={
  {itemID=28264,name="Wastewalker Tunic",quality=3,slot="Chest, Leather (D3)",dropRate="6.82%",armorKey="LEATHER"},
  {itemID=27497,name="Doomplate Gauntlets",quality=3,slot="Hands, Plate (D3)",dropRate="9.09%",armorKey="PLATE"},
  {itemID=27506,name="Robe of Effervescent Light",quality=3,slot="Chest, Cloth",dropRate="17.42%",armorKey="CLOTH"},
  {itemID=27514,name="Leggings of the Unrepentant",quality=3,slot="Legs, Leather",dropRate="13.64%",armorKey="LEATHER"},
  {itemID=27522,name="World's End Bracers",quality=3,slot="Wrist, Mail",dropRate="25.76%",armorKey="MAIL"},
  {itemID=27494,name="Emerald Eye Bracer",quality=3,slot="Wrist, Mail",dropRate="11.50%",armorKey="MAIL"},
  {itemID=27505,name="Ruby Helm of the Just",quality=3,slot="Head, Plate",dropRate="11.36%",armorKey="PLATE"},
  {itemID=27788,name="Bloodsworn Warboots",quality=3,slot="Feet, Plate",armorKey="PLATE"},
  {itemID=27495,name="Soldier's Dog Tags",quality=3,slot="Neck",dropRate="9.85%"},
  {itemID=28121,name="Icon of Unyielding Courage",quality=3,slot="Trinket",dropRate="8.33%"},
  {itemID=27512,name="The Willbreaker",quality=3,slot="Main Hand, Sword",dropRate="6.06%",weaponKey="SWORD_1H"},
  {itemID=27507,name="Adamantine Repeater",quality=3,slot="Crossbow",dropRate="6.82%",weaponKey="CROSSBOW"},
  {itemID=33814,name="Keli'dan's Feathered Stave",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30601,name="Beaming Fire Opal",quality=4,slot="Gem",dropRate="18.18%"},
  {itemID=30600,name="Fluorescent Tanzanite",quality=4,slot="Gem",dropRate="9.85%"},
  {itemID=30602,name="Jagged Chrysoprase",quality=4,slot="Gem",dropRate="12.12%"},
  {itemID=32080,name="Mantle of Shadowy Embrace",quality=4,slot="Shoulder, Leather",armorKey="LEATHER"},
  {itemID=29245,name="Wave-Crest Striders",quality=4,slot="Feet, Mail",dropRate="3.79%",armorKey="MAIL"},
  {itemID=29239,name="Eaglecrest Warboots",quality=4,slot="Feet, Plate",dropRate="6.82%",armorKey="PLATE"},
  {itemID=29347,name="Talisman of the Breaker",quality=4,slot="Neck",dropRate="7.58%"}
}}}
D.companion["blood_furnace"] = {location="Hellfire Peninsula", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Mennu the Betrayer",npcID=17941,level="64",lootByMode={["normal"]={
  {itemID=24359,name="Princely Reign Leggings",quality=3,slot="Legs, Cloth",dropRate="10.20%",armorKey="CLOTH"},
  {itemID=24357,name="Vest of Living Lightning",quality=3,slot="Chest, Mail",dropRate="11.94%",armorKey="MAIL"},
  {itemID=24360,name="Tracker's Belt",quality=3,slot="Waist, Mail",dropRate="11.07%",armorKey="MAIL"},
  {itemID=24356,name="Wastewalker Shiv",quality=3,slot="One-Hand, Dagger",dropRate="12.47%",weaponKey="DAGGER"},
  {itemID=24361,name="Spellfire Longsword",quality=3,slot="Main Hand, Sword",dropRate="11.07%",weaponKey="SWORD_1H"},
  {itemID=29674,name="Pattern: Nature Armor Kit",quality=2,slot="Leatherworking (340)",dropRate="0.80%"}
},["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30604,name="Resplendent Fire Opal",quality=4,slot="Gem",dropRate="22.49%"},
  {itemID=30605,name="Vivid Chrysoprase",quality=4,slot="Gem",dropRate="9.39%"},
  {itemID=30603,name="Royal Tanzanite",quality=4,slot="Gem",dropRate="10.48%"},
  {itemID=27542,name="Cord of Belief",quality=3,slot="Waist, Cloth",dropRate="16.50%",armorKey="CLOTH"},
  {itemID=27545,name="Mennu's Scaled Leggings",quality=3,slot="Legs, Leather",dropRate="8.50%",armorKey="LEATHER"},
  {itemID=27541,name="Archery Belt of the Broken",quality=3,slot="Waist, Mail",dropRate="12.75%",armorKey="MAIL"},
  {itemID=27546,name="Traitor's Noose",quality=3,slot="Neck",dropRate="13.75%"},
  {itemID=27544,name="Totem of Spontaneous Regrowth",quality=3,slot="Relic, Totem",dropRate="12.25%",armorKey="TOTEM"},
  {itemID=27543,name="Starlight Dagger",quality=3,slot="Main Hand, Dagger",dropRate="20.00%",weaponKey="DAGGER"},
  {itemID=29674,name="Pattern: Nature Armor Kit",quality=2,slot="Leatherworking (340)",dropRate="0.80%"}
}}}
bosses[#bosses + 1] = {name="Rokmar the Crackler",npcID=17991,level="64",lootByMode={["normal"]={
  {itemID=24379,name="Bogstrok Scale Cloak",quality=3,slot="Back",dropRate="10.05%",equipLoc="INVTYPE_CLOAK"},
  {itemID=24376,name="Runed Fungalcap",quality=3,slot="Trinket",dropRate="11.45%"},
  {itemID=24378,name="Coilfang Hammer of Renewal",quality=3,slot="Main Hand, Mace",dropRate="9.66%",weaponKey="MACE_1H"},
  {itemID=24380,name="Calming Spore Reed",quality=3,slot="Wand",dropRate="10.26%",weaponKey="WAND"},
  {itemID=24381,name="Coilfang Needler",quality=3,slot="Crossbow",dropRate="10.05%",weaponKey="CROSSBOW"}
},["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30604,name="Resplendent Fire Opal",quality=4,slot="Gem",dropRate="22.49%"},
  {itemID=30605,name="Vivid Chrysoprase",quality=4,slot="Gem",dropRate="9.39%"},
  {itemID=30603,name="Royal Tanzanite",quality=4,slot="Gem",dropRate="10.48%"},
  {itemID=27550,name="Ironscale War Cloak",quality=3,slot="Back",dropRate="11.48%",equipLoc="INVTYPE_CLOAK"},
  {itemID=27547,name="Coldwhisper Cord",quality=3,slot="Waist, Cloth",dropRate="14.85%",armorKey="CLOTH"},
  {itemID=28124,name="Liar's Cord",quality=3,slot="Waist, Leather",dropRate="8.96%",armorKey="LEATHER"},
  {itemID=27549,name="Wavefury Boots",quality=3,slot="Feet, Mail",dropRate="9.80%",armorKey="MAIL"},
  {itemID=27548,name="Girdle of Many Blessings",quality=3,slot="Waist, Plate",dropRate="14.85%",armorKey="PLATE"},
  {itemID=27551,name="Skeletal Necklace of Battlerage",quality=3,slot="Neck",dropRate="16.25%"}
}}}
bosses[#bosses + 1] = {name="Quagmirran",npcID=17942,level="64",lootByMode={["normal"]={
  {itemID=24362,name="Spore-Soaked Vaneer",quality=3,slot="Back",dropRate="10.63%",equipLoc="INVTYPE_CLOAK"},
  {itemID=24365,name="Deft Handguards",quality=3,slot="Hands, Leather",dropRate="10.89%",armorKey="LEATHER"},
  {itemID=24366,name="Scorpid-Sting Mantle",quality=3,slot="Shoulder, Mail",dropRate="11.72%",armorKey="MAIL"},
  {itemID=24363,name="Unscarred Breastplate",quality=3,slot="Chest, Plate",dropRate="9.54%",armorKey="PLATE"},
  {itemID=24364,name="Azureplate Greaves",quality=3,slot="Legs, Plate",dropRate="9.98%",armorKey="PLATE"}
},["heroic"]={
  {itemID=27796,name="Mana-Etched Spaulders",quality=3,slot="Shoulder, Cloth (D3)",dropRate="5.24%",armorKey="CLOTH"},
  {itemID=27713,name="Pauldrons of Desolation",quality=3,slot="Shoulder, Mail (D3)",dropRate="10.70%",armorKey="MAIL"},
  {itemID=27742,name="Mage-Fury Girdle",quality=3,slot="Waist, Cloth",dropRate="12.00%",armorKey="CLOTH"},
  {itemID=27712,name="Shackles of Quagmirran",quality=3,slot="Wrist, Leather",armorKey="LEATHER"},
  {itemID=27800,name="Earthsoul Britches",quality=3,slot="Legs, Leather",dropRate="13.76%",armorKey="LEATHER"},
  {itemID=28337,name="Breastplate of Righteous Fury",quality=3,slot="Chest, Plate",dropRate="8.73%",armorKey="PLATE"},
  {itemID=27672,name="Girdle of the Immovable",quality=3,slot="Waist, Plate",dropRate="7.64%",armorKey="PLATE"},
  {itemID=27740,name="Band of Ursol",quality=3,slot="Ring",dropRate="12.23%"},
  {itemID=27683,name="Quagmirran's Eye",quality=3,slot="Trinket",dropRate="7.86%"},
  {itemID=27714,name="Swamplight Lantern",quality=3,slot="Held in Off-Hand",dropRate="10.92%"},
  {itemID=27673,name="Phosphorescent Blade",quality=3,slot="One-Hand, Sword",weaponKey="SWORD_1H"},
  {itemID=27741,name="Bleeding Hollow Warhammer",quality=3,slot="Main Hand, Mace",dropRate="9.83%",weaponKey="MACE_1H"},
  {itemID=33821,name="The Heart of Quagmirran",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30604,name="Resplendent Fire Opal",quality=4,slot="Gem",dropRate="22.49%"},
  {itemID=30605,name="Vivid Chrysoprase",quality=4,slot="Gem",dropRate="9.39%"},
  {itemID=30603,name="Royal Tanzanite",quality=4,slot="Gem",dropRate="10.48%"},
  {itemID=29242,name="Boots of Blasphemy",quality=4,slot="Feet, Cloth",dropRate="10.04%",armorKey="CLOTH"},
  {itemID=30538,name="Midnight Legguards",quality=4,slot="Legs, Leather",dropRate="8.95%",armorKey="LEATHER"},
  {itemID=32078,name="Pauldrons of Wild Magic",quality=4,slot="Shoulder, Mail",armorKey="MAIL"},
  {itemID=29349,name="Adamantine Chain of the Unbroken",quality=4,slot="Neck",dropRate="1.53%"}
}}}
D.companion["slave_pens"] = {location="Zangarmarsh", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Hungarfen",npcID=17770,level="65",lootByMode={["normal"]={
  {itemID=24450,name="Manaspark Gloves",quality=3,slot="Hands, Cloth",dropRate="11.72%",armorKey="CLOTH"},
  {itemID=24452,name="Starlight Gauntlets",quality=3,slot="Hands, Leather",dropRate="12.35%",armorKey="LEATHER"},
  {itemID=24451,name="Lykul Bloodbands",quality=3,slot="Wrist, Mail",dropRate="11.75%",armorKey="MAIL"},
  {itemID=24413,name="Totem of the Thunderhead",quality=3,slot="Relic, Totem",dropRate="12.86%",armorKey="TOTEM"},
  {itemID=27631,name="Needle Shrike",quality=3,slot="Thrown",dropRate="11.60%",weaponKey="THROWN"}
},["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30606,name="Lambent Chrysoprase",quality=4,slot="Gem",dropRate="17.89%"},
  {itemID=30607,name="Splendid Fire Opal",quality=4,slot="Gem",dropRate="6.50%"},
  {itemID=30608,name="Radiant Chrysoprase",quality=4,slot="Gem",dropRate="9.76%"},
  {itemID=27746,name="Arcanium Signet Bands",quality=3,slot="Wrist, Cloth",dropRate="8.37%",armorKey="CLOTH"},
  {itemID=27745,name="Hungarhide Gauntlets",quality=3,slot="Hands, Mail",dropRate="13.79%",armorKey="MAIL"},
  {itemID=27743,name="Girdle of Living Flame",quality=3,slot="Waist, Mail",dropRate="13.79%",armorKey="MAIL"},
  {itemID=27748,name="Cassock of the Loyal",quality=3,slot="Legs, Plate",dropRate="7.39%",armorKey="PLATE"},
  {itemID=27744,name="Idol of Ursoc",quality=3,slot="Relic, Idol",dropRate="16.26%",armorKey="IDOL"},
  {itemID=27747,name="Boggspine Knuckles",quality=3,slot="Off Hand, Fist Weapon",dropRate="12.81%",weaponKey="FIST"}
}}}
bosses[#bosses + 1] = {name="Ghaz'an",npcID=18105,level="65",lootByMode={["normal"]={
  {itemID=24459,name="Cloak of Healing Rays",quality=3,slot="Back",dropRate="14.18%",equipLoc="INVTYPE_CLOAK"},
  {itemID=24458,name="Studded Girdle of Virtue",quality=3,slot="Waist, Plate",dropRate="14.06%",armorKey="PLATE"},
  {itemID=24460,name="Talisman of Tenacity",quality=3,slot="Neck",dropRate="12.99%"},
  {itemID=24462,name="Luminous Pearls of Insight",quality=3,slot="Neck",dropRate="12.75%"},
  {itemID=24461,name="Hatebringer",quality=3,slot="Two-Hand, Mace",dropRate="14.12%",weaponKey="MACE_2H"}
},["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30606,name="Lambent Chrysoprase",quality=4,slot="Gem",dropRate="17.89%"},
  {itemID=30607,name="Splendid Fire Opal",quality=4,slot="Gem",dropRate="6.50%"},
  {itemID=30608,name="Radiant Chrysoprase",quality=4,slot="Gem",dropRate="9.76%"},
  {itemID=27760,name="Dunewind Sash",quality=3,slot="Waist, Leather",dropRate="14.67%",armorKey="LEATHER"},
  {itemID=27759,name="Headdress of the Tides",quality=3,slot="Head, Mail",dropRate="13.33%",armorKey="MAIL"},
  {itemID=27755,name="Girdle of Gallantry",quality=3,slot="Waist, Plate",dropRate="7.33%",armorKey="PLATE"},
  {itemID=27758,name="Hydra-fang Necklace",quality=3,slot="Neck",dropRate="12.00%"},
  {itemID=27761,name="Ring of the Shadow Deeps",quality=3,slot="Ring",dropRate="18.67%"},
  {itemID=27757,name="Greatstaff of the Leviathan",quality=3,slot="Staff",dropRate="16.00%",weaponKey="STAFF"}
}}}
bosses[#bosses + 1] = {name="Swamplord Musel'ek",npcID=17826,level="65",lootByMode={["normal"]={
  {itemID=24454,name="Cloak of Enduring Swiftness",quality=3,slot="Back",dropRate="17.23%",equipLoc="INVTYPE_CLOAK"},
  {itemID=24455,name="Tunic of the Nightwatcher",quality=3,slot="Chest, Leather",dropRate="14.47%",armorKey="LEATHER"},
  {itemID=24457,name="Truth Bearer Shoulderguards",quality=3,slot="Shoulder, Plate",dropRate="14.42%",armorKey="PLATE"},
  {itemID=24456,name="Greaves of the Iron Guardian",quality=3,slot="Legs, Plate",dropRate="12.41%",armorKey="PLATE"},
  {itemID=24453,name="Zangartooth Shortblade",quality=3,slot="Main Hand, Dagger",dropRate="15.17%",weaponKey="DAGGER"}
},["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30606,name="Lambent Chrysoprase",quality=4,slot="Gem",dropRate="17.89%"},
  {itemID=30607,name="Splendid Fire Opal",quality=4,slot="Gem",dropRate="6.50%"},
  {itemID=30608,name="Radiant Chrysoprase",quality=4,slot="Gem",dropRate="9.76%"},
  {itemID=27764,name="Hands of the Sun",quality=3,slot="Hands, Cloth",dropRate="12.14%",armorKey="CLOTH"},
  {itemID=27763,name="Crown of the Forest Lord",quality=3,slot="Head, Leather",dropRate="20.00%",armorKey="LEATHER"},
  {itemID=27765,name="Armwraps of Disdain",quality=3,slot="Wrist, Leather",dropRate="9.29%",armorKey="LEATHER"},
  {itemID=27766,name="Swampstone Necklace",quality=3,slot="Neck",dropRate="17.14%"},
  {itemID=27762,name="Weathered Band of the Swamplord",quality=3,slot="Ring"},
  {itemID=27767,name="Bogreaver",quality=3,slot="One-Hand, Axe",dropRate="9.29%",weaponKey="AXE_1H"}
}}}
bosses[#bosses + 1] = {name="The Black Stalker",npcID=17882,level="65",lootByMode={["normal"]={
  {itemID=24481,name="Robes of the Augurer",quality=3,slot="Chest, Cloth",dropRate="10.55%",armorKey="CLOTH"},
  {itemID=24466,name="Skulldugger's Leggings",quality=3,slot="Legs, Leather",dropRate="13.23%",armorKey="LEATHER"},
  {itemID=24465,name="Shamblehide Chestguard",quality=3,slot="Chest, Mail",dropRate="10.95%",armorKey="MAIL"},
  {itemID=24463,name="Pauldrons of Brute Force",quality=3,slot="Shoulder, Plate",dropRate="11.95%",armorKey="PLATE"},
  {itemID=24464,name="The Stalker's Fangs",quality=3,slot="One-Hand, Dagger",dropRate="14.31%",weaponKey="DAGGER"},
  {itemID=24248,name="Brain of the Black Stalker",quality=1,slot="Quest Item",dropRate="100%"}
},
["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token"},
  {itemID=29265,name="Barkchip Boots",quality=4,slot="Feet, Leather",armorKey="LEATHER"},
  {itemID=30541,name="Stormsong Kilt",quality=4,slot="Legs, Mail",armorKey="MAIL"},
  {itemID=32081,name="Eye of the Stalker",quality=4,slot="Ring"},
  {itemID=29350,name="The Black Stalk",quality=4,slot="Wand",weaponKey="WAND"},
  {itemID=27781,name="Demonfang Ritual Helm",quality=3,slot="Head, Cloth",armorKey="CLOTH"},
  {itemID=27768,name="Oracle Belt of Timeless Mystery",quality=3,slot="Waist, Cloth",armorKey="CLOTH",classes={PRIEST=true,MAGE=true,WARLOCK=true}},
  {itemID=27938,name="Savage Mask of the Lynx Lord",quality=3,slot="Head, Leather",armorKey="LEATHER"},
  {itemID=27773,name="Barbaric Legstraps",quality=3,slot="Legs, Mail",armorKey="MAIL"},
  {itemID=27779,name="Bone Chain Necklace",quality=3,slot="Neck"},
  {itemID=27780,name="Ring of Fabled Hope",quality=3,slot="Ring"},
  {itemID=27896,name="Alembic of Infernal Power",quality=3,slot="Trinket"},
  {itemID=27770,name="Argussian Compass",quality=3,slot="Trinket"},
  {itemID=30606,name="Lambent Chrysoprase",quality=4,slot="Token"},
  {itemID=30607,name="Splendid Fire Opal",quality=4,slot="Token"},
  {itemID=30608,name="Radiant Chrysoprase",quality=4,slot="Token"},
  {itemID=27907,name="Mana-Etched Pantaloons",quality=3,slot="Legs, Cloth",armorKey="CLOTH"},
  {itemID=27771,name="Doomplate Shoulderguards",quality=3,slot="Shoulder, Plate",armorKey="PLATE"},
  {itemID=27769,name="Endbringer",quality=3,slot="Two-Hand, Sword",weaponKey="SWORD_2H"},
  {itemID=27772,name="Stormshield of Renewal",quality=3,slot="Shield",armorKey="SHIELD"},
  {itemID=24248,name="Brain of the Black Stalker",quality=1,slot="Quest Item"},
  {itemID=33826,name="Black Stalker Egg",quality=1,slot="Quest Item"}
}}}
D.companion["underbog"] = {location="Zangarmarsh", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Pandemonius",npcID=18341,level="66",lootByMode={["normal"]={
  {itemID=25941,name="Boots of the Outlander",quality=3,slot="Feet, Mail",dropRate="10.55%",armorKey="MAIL"},
  {itemID=25942,name="Faith Bearer's Gauntlets",quality=3,slot="Hands, Plate",dropRate="11.41%",armorKey="PLATE"},
  {itemID=25940,name="Idol of the Claw",quality=3,slot="Relic, Idol",dropRate="12.18%",armorKey="IDOL"},
  {itemID=25943,name="Creepjacker",quality=3,slot="Main Hand, Fist Weapon",dropRate="14.22%",weaponKey="FIST"},
  {itemID=28166,name="Shield of the Void",quality=3,slot="Shield",dropRate="10.81%",armorKey="SHIELD"},
  {itemID=25939,name="Voidfire Wand",quality=3,slot="Wand",dropRate="13.04%",weaponKey="WAND"}
},["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30584,name="Enscribed Fire Opal",quality=4,slot="Gem",dropRate="0.08%"},
  {itemID=30585,name="Glistening Fire Opal",quality=4,slot="Gem",dropRate="6.06%"},
  {itemID=30583,name="Timeless Chrysoprase",quality=4,slot="Gem",dropRate="9.09%"},
  {itemID=27816,name="Mindrage Pauldrons",quality=3,slot="Shoulder, Cloth",dropRate="13.95%",armorKey="CLOTH"},
  {itemID=27818,name="Starry Robes of the Crescent",quality=3,slot="Chest, Leather",dropRate="11.63%",armorKey="LEATHER"},
  {itemID=27813,name="Boots of the Colossus",quality=3,slot="Feet, Plate",dropRate="13.95%",armorKey="PLATE"},
  {itemID=27815,name="Totem of the Astral Winds",quality=3,slot="Relic, Totem",dropRate="2.33%",armorKey="TOTEM"},
  {itemID=27814,name="Twinblade of Mastery",quality=3,slot="One-Hand, Dagger",dropRate="6.98%",weaponKey="DAGGER"},
  {itemID=27817,name="Starbolt Longbow",quality=3,slot="Bow",dropRate="9.30%",weaponKey="BOW"}
}}}
bosses[#bosses + 1] = {name="Tavarok",npcID=18343,level="66",lootByMode={["normal"]={
  {itemID=25945,name="Cloak of Revival",quality=3,slot="Back",dropRate="8.08%",equipLoc="INVTYPE_CLOAK"},
  {itemID=25946,name="Nethershade Boots",quality=3,slot="Feet, Leather",dropRate="11.62%",armorKey="LEATHER"},
  {itemID=25947,name="Lightning-Rod Pauldrons",quality=3,slot="Shoulder, Mail",dropRate="11.25%",armorKey="MAIL"},
  {itemID=25952,name="Scimitar of the Nexus-Stalkers",quality=3,slot="One-Hand, Sword",dropRate="12.12%",weaponKey="SWORD_1H"},
  {itemID=25944,name="Shaarde the Greater",quality=3,slot="Two-Hand, Sword",dropRate="9.35%",weaponKey="SWORD_2H"},
  {itemID=25950,name="Staff of Polarities",quality=3,slot="Staff",dropRate="9.91%",weaponKey="STAFF"}
},["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30584,name="Enscribed Fire Opal",quality=4,slot="Gem",dropRate="0.08%"},
  {itemID=30585,name="Glistening Fire Opal",quality=4,slot="Gem",dropRate="6.06%"},
  {itemID=30583,name="Timeless Chrysoprase",quality=4,slot="Gem",dropRate="9.09%"},
  {itemID=27824,name="Robe of the Great Dark Beyond",quality=3,slot="Chest, Cloth",dropRate="9.09%",armorKey="CLOTH"},
  {itemID=27821,name="Extravagant Boots of Malice",quality=3,slot="Feet, Cloth",dropRate="9.09%",armorKey="CLOTH"},
  {itemID=27825,name="Predatory Gloves",quality=3,slot="Hands, Leather",dropRate="15.15%",armorKey="LEATHER"},
  {itemID=27826,name="Mantle of the Sea Wolf",quality=3,slot="Shoulder, Mail",dropRate="3.03%",armorKey="MAIL"},
  {itemID=27823,name="Shard Encrusted Breastplate",quality=3,slot="Chest, Mail",dropRate="15.15%",armorKey="MAIL"},
  {itemID=27822,name="Crystal Band of Valor",quality=3,slot="Ring",dropRate="15.15%"}
}}}
bosses[#bosses + 1] = {name="Nexus-Prince Shaffar",npcID=18344,level="66",lootByMode={["normal"]={
  {itemID=25957,name="Ethereal Boots of the Skystrider",quality=3,slot="Feet, Cloth",dropRate="11.60%",armorKey="CLOTH"},
  {itemID=25955,name="Mask of the Howling Storm",quality=3,slot="Head, Mail",dropRate="12.37%",armorKey="MAIL"},
  {itemID=25956,name="Nexus-Bracers of Vigor",quality=3,slot="Wrist, Plate",dropRate="10.84%",armorKey="PLATE"},
  {itemID=25954,name="Sigil of Shaffar",quality=3,slot="Neck",dropRate="12.45%"},
  {itemID=25962,name="Longstrider's Loop",quality=3,slot="Ring",dropRate="12.32%"},
  {itemID=25953,name="Ethereal Warp-Bow",quality=3,slot="Bow",dropRate="14.19%",weaponKey="BOW"},
  {itemID=22921,name="Recipe: Major Frost Protection Potion",quality=2,slot="Alchemy (360)",dropRate="0.85%"},
  {itemID=28490,name="Shaffar's Wrappings",quality=1,slot="Quest Item",dropRate="100%"}
},
["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token"},
  {itemID=29240,name="Bands of Negation",quality=4,slot="Wrist, Cloth",armorKey="CLOTH"},
  {itemID=30535,name="Forestwalker Kilt",quality=4,slot="Legs, Leather",armorKey="LEATHER"},
  {itemID=29352,name="Cobalt Band of Tyrigosa",quality=4,slot="Ring"},
  {itemID=32082,name="The Fel Barrier",quality=4,slot="Shield",armorKey="SHIELD"},
  {itemID=27831,name="Mantle of the Unforgiven",quality=3,slot="Shoulder, Leather",armorKey="LEATHER"},
  {itemID=27843,name="Glyph-Lined Sash",quality=3,slot="Waist, Cloth",armorKey="CLOTH"},
  {itemID=27827,name="Lucid Dream Bracers",quality=3,slot="Wrist, Leather",armorKey="LEATHER"},
  {itemID=27835,name="Stillwater Girdle",quality=3,slot="Waist, Mail",armorKey="MAIL"},
  {itemID=27844,name="Pauldrons of Swift Retribution",quality=3,slot="Shoulder, Plate",armorKey="PLATE"},
  {itemID=27798,name="Gauntlets of Vindication",quality=3,slot="Hands, Plate",armorKey="PLATE"},
  {itemID=33835,name="Shaffar's Wondrous Amulet",quality=1,slot="Quest Item"},
  {itemID=28490,name="Shaffar's Wrappings",quality=1,slot="Quest Item"},
  {itemID=30584,name="Enscribed Fire Opal",quality=4,slot="Token"},
  {itemID=30585,name="Glistening Fire Opal",quality=4,slot="Token"},
  {itemID=30583,name="Timeless Chrysoprase",quality=4,slot="Token"},
  {itemID=27837,name="Wastewalker Leggings",quality=3,slot="Legs, Leather",armorKey="LEATHER"},
  {itemID=27828,name="Warp-Scarab Brooch",quality=3,slot="Trinket"},
  {itemID=28400,name="Warp-Storm Warblade",quality=3,slot="One-Hand, Sword",weaponKey="SWORD_1H"},
  {itemID=27829,name="Axe of the Nexus-Kings",quality=3,slot="Two-Hand, Axe",weaponKey="AXE_2H"},
  {itemID=27840,name="Scepter of Sha'tar",quality=3,slot="Two-Hand, Mace",weaponKey="MACE_2H"},
  {itemID=27842,name="Grand Scepter of the Nexus-Kings",quality=3,slot="Staff",weaponKey="STAFF"},
  {itemID=22921,name="Recipe: Major Frost Protection Potion",quality=2,slot="Recipe"}
}}}
bosses[#bosses + 1] = {name="Yor",npcID=22930,level="70",heroicOnly=true,lootByMode={["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=31919,name="Nexus-Prince's Ring of Balance",quality=4,slot="Ring"},
  {itemID=31920,name="Shaffar's Band of Brutality",quality=4,slot="Ring"},
  {itemID=31921,name="Yor's Collapsing Band",quality=4,slot="Ring"},
  {itemID=31922,name="Ring of Conflict Survival",quality=4,slot="Ring"},
  {itemID=31923,name="Band of the Crystalline Void",quality=4,slot="Ring"},
  {itemID=31924,name="Yor's Revenge",quality=4,slot="Ring"},
  {itemID=31554,name="Windchanneller's Tunic",quality=3,slot="Chest, Cloth (has random enchantment)",armorKey="CLOTH"},
  {itemID=31562,name="Skystalker's Tunic",quality=3,slot="Chest, Leather (has random enchantment)",armorKey="LEATHER"},
  {itemID=31570,name="Mistshroud Tunic",quality=3,slot="Chest, Mail (has random enchantment)",armorKey="MAIL"},
  {itemID=31578,name="Slatesteel Breastplate",quality=3,slot="Chest Plate, (has random enchantment)",armorKey="PLATE"},
  {itemID=30584,name="Enscribed Fire Opal",quality=4,slot="Gem",dropRate="0.08%"},
  {itemID=30585,name="Glistening Fire Opal",quality=4,slot="Gem",dropRate="6.06%"},
  {itemID=30583,name="Timeless Chrysoprase",quality=4,slot="Gem",dropRate="9.09%"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=23615,name="Plans: Swiftsteel Gloves",quality=3,slot="Blacksmithing (370), Nexus Stalker",dropRate="0.52%"},
  {itemID=22543,name="Formula: Enchant Boots - Fortitude",quality=2,slot="Enchanting (320) Ethereal Priest",dropRate="0.52%"},
  {itemID=25731,name="Pattern: Stylin' Crimson Hat",quality=3,slot="Leatherworking (350) Sethekk Ravenguard",dropRate="0.46%"},
  {itemID=29669,name="Pattern: Shadow Armor Kit",quality=2,slot="Leatherworking (340) Time-Lost Shadowmage",dropRate="0.39%"},
  {itemID=27634,name="The Saga of Terokk",quality=1,slot="Quest Item"},
  {itemID=23605,name="Plans: Felsteel Gloves",quality=3,slot="Blacksmithing (360), Auchenai Monk",dropRate="0.69%"},
  {itemID=22544,name="Formula: Enchant Boots - Dexterity",quality=2,slot="Enchanting (340) Raging Skeleton",dropRate="0.60%"},
  {itemID=23607,name="Plans: Felsteel Helm",quality=3,slot="Blacksmithing (365), Cabal Fanatic",dropRate="0.61%"},
  {itemID=24514,name="First Key Fragment",quality=1,slot="Quest Item",dropRate="100%"}
},["heroic"]={
  {itemID=23615,name="Plans: Swiftsteel Gloves",quality=3,slot="Blacksmithing (370), Nexus Stalker",dropRate="0.52%"},
  {itemID=22543,name="Formula: Enchant Boots - Fortitude",quality=2,slot="Enchanting (320) Ethereal Priest",dropRate="0.52%"},
  {itemID=25731,name="Pattern: Stylin' Crimson Hat",quality=3,slot="Leatherworking (350) Sethekk Ravenguard",dropRate="0.46%"},
  {itemID=29669,name="Pattern: Shadow Armor Kit",quality=2,slot="Leatherworking (340) Time-Lost Shadowmage",dropRate="0.39%"},
  {itemID=27634,name="The Saga of Terokk",quality=1,slot="Quest Item"},
  {itemID=23605,name="Plans: Felsteel Gloves",quality=3,slot="Blacksmithing (360), Auchenai Monk",dropRate="0.69%"},
  {itemID=22544,name="Formula: Enchant Boots - Dexterity",quality=2,slot="Enchanting (340) Raging Skeleton",dropRate="0.60%"},
  {itemID=23607,name="Plans: Felsteel Helm",quality=3,slot="Blacksmithing (365), Cabal Fanatic",dropRate="0.61%"},
  {itemID=24514,name="First Key Fragment",quality=1,slot="Quest Item",dropRate="100%"}
}}}
D.companion["mana_tombs"] = {location="Terokkar Forest", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Shirrak the Dead Watcher",npcID=18371,level="66",lootByMode={["normal"]={
  {itemID=27410,name="Collar of Command",quality=3,slot="Head, Cloth",dropRate="13.00%",armorKey="CLOTH"},
  {itemID=27409,name="Raven-Heart Headdress",quality=3,slot="Head, Leather",dropRate="11.18%",armorKey="LEATHER"},
  {itemID=27408,name="Hope Bearer Helm",quality=3,slot="Head, Plate",dropRate="15.16%",armorKey="PLATE"},
  {itemID=26055,name="Oculus of the Hidden Eye",quality=3,slot="Trinket",dropRate="15.16%"},
  {itemID=25964,name="Shaarde the Lesser",quality=3,slot="One-Hand, Sword",dropRate="11.59%",weaponKey="SWORD_1H"}
},["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30587,name="Champion's Fire Opal",quality=4,slot="Gem",dropRate="11.67%"},
  {itemID=30588,name="Potent Fire Opal",quality=4,slot="Gem",dropRate="1.67%"},
  {itemID=30586,name="Seer's Chrysoprase",quality=4,slot="Gem",dropRate="11.67%"},
  {itemID=27866,name="Scintillating Headdress of Second Sight",quality=3,slot="Head, Cloth",dropRate="15.00%",armorKey="CLOTH"},
  {itemID=27493,name="Gloves of the Deadwatcher",quality=3,slot="Hands, Cloth",dropRate="10.87%",armorKey="CLOTH"},
  {itemID=27865,name="Bracers of Shirrak",quality=3,slot="Wrist, Mail",dropRate="21.74%",armorKey="MAIL"},
  {itemID=27845,name="Magma Plume Boots",quality=3,slot="Feet, Mail",dropRate="23.91%",armorKey="MAIL"},
  {itemID=27847,name="Fanblade Pauldrons",quality=3,slot="Shoulder, Plate",dropRate="6.52%",armorKey="PLATE"},
  {itemID=27846,name="Claw of the Watcher",quality=3,slot="Main Hand, Fist Weapon",dropRate="6.52%",weaponKey="FIST"}
}}}
bosses[#bosses + 1] = {name="Exarch Maladaar",npcID=18373,level="67",lootByMode={["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=29354,name="Light-Touched Stole of Altruism",quality=4,slot="Back",dropRate="6.67%",equipLoc="INVTYPE_CLOAK"},
  {itemID=29257,name="Sash of Arcane Visions",quality=4,slot="Waist, Cloth",dropRate="6.67%",armorKey="CLOTH"},
  {itemID=29244,name="Wave-Song Girdle",quality=4,slot="Waist, Mail",dropRate="20.00%",armorKey="MAIL"},
  {itemID=27867,name="Boots of the Unjust",quality=3,slot="Feet, Leather",dropRate="3.33%",armorKey="LEATHER"},
  {itemID=27871,name="Maladaar's Blessed Chaplet",quality=3,slot="Neck",dropRate="18.33%"},
  {itemID=27869,name="Soulpriest's Ring of Resolve",quality=3,slot="Ring",dropRate="18.33%"},
  {itemID=27523,name="Exarch's Diamond Band",quality=3,slot="Ring",dropRate="13.33%"},
  {itemID=27872,name="The Harvester of Souls",quality=3,slot="One-Hand, Axe",dropRate="11.67%",weaponKey="AXE_1H"},
  {itemID=33836,name="The Exarch's Soul Gem",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=30587,name="Champion's Fire Opal",quality=4,slot="Gem",dropRate="11.67%"},
  {itemID=30588,name="Potent Fire Opal",quality=4,slot="Gem",dropRate="1.67%"},
  {itemID=30586,name="Seer's Chrysoprase",quality=4,slot="Gem",dropRate="11.67%"},
  {itemID=27870,name="Doomplate Legguards",quality=3,slot="Legs, Plate (D3)",dropRate="3.33%",armorKey="PLATE"}
},["normal"]={
  {itemID=27411,name="Slippers of Serenity",quality=3,slot="Feet, Cloth",dropRate="8.14%",armorKey="CLOTH"},
  {itemID=27415,name="Darkguard Face Mask",quality=3,slot="Head, Leather",dropRate="11.44%",armorKey="LEATHER"},
  {itemID=27414,name="Mok'Nathal Beast-Mask",quality=3,slot="Head, Mail",dropRate="11.27%",armorKey="MAIL"},
  {itemID=27413,name="Ring of the Exarchs",quality=3,slot="Ring",dropRate="10.42%"},
  {itemID=27416,name="Fetish of the Fallen",quality=3,slot="Trinket",dropRate="12.81%"},
  {itemID=27412,name="Ironstaff of Regeneration",quality=3,slot="Staff",dropRate="11.95%",weaponKey="STAFF"}
}}}
bosses[#bosses + 1] = {name="Avatar of the Martyred",npcID=18478,level="67",lootByMode={["heroic"]={
  {itemID=27878,name="Auchenai Death Shroud",quality=3,slot="Back",dropRate="4.41%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28268,name="Natural Mender's Wraps",quality=3,slot="Hands, Leather",dropRate="3.94%",armorKey="LEATHER"},
  {itemID=27876,name="Will of the Fallen Exarch",quality=3,slot="Main Hand, Mace",dropRate="5.10%",weaponKey="MACE_1H"},
  {itemID=27937,name="Sky Breaker",quality=3,slot="Main Hand, Mace",dropRate="3.48%",weaponKey="MACE_1H"},
  {itemID=27877,name="Draenic Wildstaff",quality=3,slot="Staff",dropRate="4.87%",weaponKey="STAFF"},
  {itemID=27797,name="Wastewalker Shoulderpads",quality=3,slot="Shoulder, Leather (D3)",dropRate="3.94%",armorKey="LEATHER"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=23615,name="Plans: Swiftsteel Gloves",quality=3,slot="Blacksmithing (370), Nexus Stalker",dropRate="0.52%"},
  {itemID=22543,name="Formula: Enchant Boots - Fortitude",quality=2,slot="Enchanting (320) Ethereal Priest",dropRate="0.52%"},
  {itemID=25731,name="Pattern: Stylin' Crimson Hat",quality=3,slot="Leatherworking (350) Sethekk Ravenguard",dropRate="0.46%"},
  {itemID=29669,name="Pattern: Shadow Armor Kit",quality=2,slot="Leatherworking (340) Time-Lost Shadowmage",dropRate="0.39%"},
  {itemID=27634,name="The Saga of Terokk",quality=1,slot="Quest Item"},
  {itemID=23605,name="Plans: Felsteel Gloves",quality=3,slot="Blacksmithing (360), Auchenai Monk",dropRate="0.69%"},
  {itemID=22544,name="Formula: Enchant Boots - Dexterity",quality=2,slot="Enchanting (340) Raging Skeleton",dropRate="0.60%"},
  {itemID=23607,name="Plans: Felsteel Helm",quality=3,slot="Blacksmithing (365), Cabal Fanatic",dropRate="0.61%"},
  {itemID=24514,name="First Key Fragment",quality=1,slot="Quest Item",dropRate="100%"}
},["heroic"]={
  {itemID=23615,name="Plans: Swiftsteel Gloves",quality=3,slot="Blacksmithing (370), Nexus Stalker",dropRate="0.52%"},
  {itemID=22543,name="Formula: Enchant Boots - Fortitude",quality=2,slot="Enchanting (320) Ethereal Priest",dropRate="0.52%"},
  {itemID=25731,name="Pattern: Stylin' Crimson Hat",quality=3,slot="Leatherworking (350) Sethekk Ravenguard",dropRate="0.46%"},
  {itemID=29669,name="Pattern: Shadow Armor Kit",quality=2,slot="Leatherworking (340) Time-Lost Shadowmage",dropRate="0.39%"},
  {itemID=27634,name="The Saga of Terokk",quality=1,slot="Quest Item"},
  {itemID=23605,name="Plans: Felsteel Gloves",quality=3,slot="Blacksmithing (360), Auchenai Monk",dropRate="0.69%"},
  {itemID=22544,name="Formula: Enchant Boots - Dexterity",quality=2,slot="Enchanting (340) Raging Skeleton",dropRate="0.60%"},
  {itemID=23607,name="Plans: Felsteel Helm",quality=3,slot="Blacksmithing (365), Cabal Fanatic",dropRate="0.61%"},
  {itemID=24514,name="First Key Fragment",quality=1,slot="Quest Item",dropRate="100%"}
}}}
D.companion["auchenai_crypts"] = {location="Terokkar Forest", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Lieutenant Drake",npcID=17848,level="68",lootByMode={["normal"]={
  {itemID=27423,name="Cloak of Impulsiveness",quality=3,slot="Back",dropRate="19.68%",equipLoc="INVTYPE_CLOAK"},
  {itemID=27418,name="Stormreaver Shadow-Kilt",quality=3,slot="Legs, Cloth",dropRate="18.16%",armorKey="CLOTH"},
  {itemID=27417,name="Ravenwing Pauldrons",quality=3,slot="Shoulder, Leather",dropRate="18.33%",armorKey="LEATHER"},
  {itemID=27420,name="Uther's Ceremonial Warboots",quality=3,slot="Feet, Plate",dropRate="17.14%",armorKey="PLATE"},
  {itemID=27436,name="Iron Band of the Unbreakable",quality=3,slot="Ring",dropRate="15.09%"}
},["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30589,name="Dazzling Chrysoprase",quality=4,slot="Gem",dropRate="0.66%"},
  {itemID=30591,name="Empowered Fire Opal",quality=4,slot="Gem",dropRate="0.24%"},
  {itemID=30590,name="Enduring Chrysoprase",quality=4,slot="Gem",dropRate="0.10%"},
  {itemID=28212,name="Aran's Sorcerous Slacks",quality=3,slot="Legs, Cloth",dropRate="11.43%",armorKey="CLOTH"},
  {itemID=28214,name="Grips of the Lunar Eclipse",quality=3,slot="Hands, Leather",dropRate="2.86%",armorKey="LEATHER"},
  {itemID=28215,name="Mok'Nathal Mask of Battle",quality=3,slot="Head, Mail",dropRate="11.43%",armorKey="MAIL"},
  {itemID=28211,name="Lieutenant's Signet of Lordaeron",quality=3,slot="Ring",dropRate="5.71%"},
  {itemID=28213,name="Lordaeron Medical Guide",quality=3,slot="Held in Off-Hand",dropRate="8.57%"},
  {itemID=28210,name="Bloodskull Destroyer",quality=3,slot="One-Hand, Mace",dropRate="5.71%",weaponKey="MACE_1H"}
}}}
bosses[#bosses + 1] = {name="Captain Skarloc",npcID=17862,level="68",lootByMode={["normal"]={
  {itemID=27428,name="Stormfront Gauntlets",quality=3,slot="Hands, Mail",dropRate="19.04%",armorKey="MAIL"},
  {itemID=27430,name="Scaled Greaves of Patience",quality=3,slot="Legs, Mail",dropRate="19.22%",armorKey="MAIL"},
  {itemID=27427,name="Durotan's Battle Harness",quality=3,slot="Chest, Plate",dropRate="14.83%",armorKey="PLATE"},
  {itemID=27424,name="Amani Venom-Axe",quality=3,slot="One-Hand, Axe",dropRate="18.50%",weaponKey="AXE_1H"},
  {itemID=27426,name="Northshire Battlemace",quality=3,slot="Main Hand, Mace",dropRate="15.37%",weaponKey="MACE_1H"},
  {itemID=22927,name="Recipe: Ironshield Potion",quality=2,slot="Alchemy (365)",dropRate="1.03%"}
},["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30589,name="Dazzling Chrysoprase",quality=4,slot="Gem",dropRate="0.66%"},
  {itemID=30591,name="Empowered Fire Opal",quality=4,slot="Gem",dropRate="0.24%"},
  {itemID=30590,name="Enduring Chrysoprase",quality=4,slot="Gem",dropRate="0.10%"},
  {itemID=28218,name="Pontiff's Pantaloons of Prophecy",quality=3,slot="Legs, Cloth",dropRate="18.18%",armorKey="CLOTH"},
  {itemID=28220,name="Moon-Crown Antlers",quality=3,slot="Head, Leather",dropRate="0.14%",armorKey="LEATHER"},
  {itemID=28219,name="Emerald-Scale Greaves",quality=3,slot="Legs, Mail",dropRate="3.03%",armorKey="MAIL"},
  {itemID=28221,name="Boots of the Watchful Heart",quality=3,slot="Feet, Plate",dropRate="0.52%",armorKey="PLATE"},
  {itemID=28217,name="Tarren Mill Vitality Locket",quality=3,slot="Neck",dropRate="9.09%"},
  {itemID=28216,name="Dathrohan's Ceremonial Hammer",quality=3,slot="Main Hand, Mace",dropRate="6.06%",weaponKey="MACE_1H"}
}}}
bosses[#bosses + 1] = {name="Epoch Hunter",npcID=18096,level="68",lootByMode={["normal"]={
  {itemID=24173,name="Design: Circlet of Arcane Might",quality=4,slot="Jewelcrafting (370)",dropRate="0.10%"},
  {itemID=27433,name="Pauldrons of Sufferance",quality=3,slot="Shoulder, Cloth",dropRate="19.11%",armorKey="CLOTH"},
  {itemID=27434,name="Mantle of Perenolde",quality=3,slot="Shoulder, Leather",dropRate="16.26%",armorKey="LEATHER"},
  {itemID=27440,name="Diamond Prism of Recurrence",quality=3,slot="Neck",dropRate="16.12%"},
  {itemID=27432,name="Broxigar's Ring of Valor",quality=3,slot="Ring",dropRate="16.35%"},
  {itemID=27431,name="Time-Shifted Dagger",quality=3,slot="Main Hand, Dagger",dropRate="14.09%",weaponKey="DAGGER"}
},
["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token"},
  {itemID=29250,name="Cord of Sanctification",quality=4,slot="Waist, Cloth",armorKey="CLOTH"},
  {itemID=29246,name="Nightfall Wristguards",quality=4,slot="Wrist, Leather",armorKey="LEATHER"},
  {itemID=29357,name="Master Thief's Gloves",quality=4,slot="Hands, Leather",armorKey="LEATHER"},
  {itemID=30534,name="Wyrmscale Greaves",quality=4,slot="Legs, Mail",armorKey="MAIL"},
  {itemID=30536,name="Greaves of the Martyr",quality=4,slot="Legs, Plate",armorKey="PLATE"},
  {itemID=27911,name="Epoch's Whispering Cinch",quality=3,slot="Waist, Leather",armorKey="LEATHER"},
  {itemID=28344,name="Wyrmfury Pauldrons",quality=3,slot="Shoulder, Mail",armorKey="MAIL"},
  {itemID=28233,name="Necklace of Resplendent Hope",quality=3,slot="Neck"},
  {itemID=27904,name="Resounding Ring of Glory",quality=3,slot="Ring"},
  {itemID=28227,name="Sparking Arcanite Ring",quality=3,slot="Ring"},
  {itemID=28223,name="Arcanist's Stone",quality=3,slot="Trinket"},
  {itemID=28226,name="Timeslicer",quality=3,slot="One-Hand, Dagger",weaponKey="DAGGER"},
  {itemID=28222,name="Reaver of the Infinites",quality=3,slot="Two-Hand, Axe",weaponKey="AXE_2H"},
  {itemID=30589,name="Dazzling Chrysoprase",quality=4,slot="Token"},
  {itemID=30591,name="Empowered Fire Opal",quality=4,slot="Token"},
  {itemID=30590,name="Enduring Chrysoprase",quality=4,slot="Token"},
  {itemID=24173,name="Design: Circlet of Arcane Might",quality=4,slot="Recipe"},
  {itemID=28191,name="Mana-Etched Vestments",quality=3,slot="Chest, Cloth",armorKey="CLOTH"},
  {itemID=28224,name="Wastewalker Helm",quality=3,slot="Head, Leather",armorKey="LEATHER"},
  {itemID=28401,name="Hauberk of Desolation",quality=3,slot="Chest, Mail",armorKey="MAIL"},
  {itemID=28225,name="Doomplate Warhelm",quality=3,slot="Head, Plate",armorKey="PLATE"},
  {itemID=33847,name="Epoch Hunter's Head",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=25729,name="Pattern: Stylin' Adventure Hat",quality=3,slot="Leatherworking (350) Durnholde Rifleman",dropRate="0.25%"},
  {itemID=38506,name="Don Carlos' Famous Hat",quality=3,slot="Head, Cloth Heroic Mode",armorKey="CLOTH"},
  {itemID=38329,name="Don Carlos' Hat",quality=1,slot="Quest Item"},
  {itemID=38276,name="Haliscan Brimmed Hat",quality=1,slot="Quest Reward: Head, Cloth",armorKey="CLOTH"},
  {itemID=25730,name="Pattern: Stylin' Jungle Hat",quality=3,slot="Leatherworking (350) Rift Keeper/Rift Lord",dropRate="0.29%"},
  {itemID=25725,name="Pattern: Riding Crop",quality=1,slot="Leatherworking (350)"},
  {itemID=22539,name="Formula: Enchant Shield - Intellect",quality=1,slot="Enchanting (325)"}
},["heroic"]={
  {itemID=25729,name="Pattern: Stylin' Adventure Hat",quality=3,slot="Leatherworking (350) Durnholde Rifleman",dropRate="0.25%"},
  {itemID=38506,name="Don Carlos' Famous Hat",quality=3,slot="Head, Cloth Heroic Mode",armorKey="CLOTH"},
  {itemID=38329,name="Don Carlos' Hat",quality=1,slot="Quest Item"},
  {itemID=38276,name="Haliscan Brimmed Hat",quality=1,slot="Quest Reward: Head, Cloth",armorKey="CLOTH"},
  {itemID=25730,name="Pattern: Stylin' Jungle Hat",quality=3,slot="Leatherworking (350) Rift Keeper/Rift Lord",dropRate="0.29%"},
  {itemID=25725,name="Pattern: Riding Crop",quality=1,slot="Leatherworking (350)"},
  {itemID=22539,name="Formula: Enchant Shield - Intellect",quality=1,slot="Enchanting (325)"}
}}}
D.companion["old_hillsbrad"] = {location="Tanaris", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Darkweaver Syth",npcID=18472,level="69",lootByMode={["normal"]={
  {itemID=27919,name="Light-Woven Slippers",quality=3,slot="Feet, Cloth",dropRate="13.90%",armorKey="CLOTH"},
  {itemID=27914,name="Moonstrider Boots",quality=3,slot="Feet, Leather",dropRate="12.26%",armorKey="LEATHER"},
  {itemID=27915,name="Sky-Hunter Swift Boots",quality=3,slot="Feet, Mail",dropRate="11.74%",armorKey="MAIL"},
  {itemID=27918,name="Bands of Syth",quality=3,slot="Wrist, Plate",dropRate="11.81%",armorKey="PLATE"},
  {itemID=27917,name="Libram of the Eternal Rest",quality=3,slot="Relic, Libram",dropRate="14.12%",armorKey="LIBRAM"},
  {itemID=27916,name="Sethekk Feather-Darts",quality=3,slot="Thrown",dropRate="11.34%",weaponKey="THROWN"},
  {itemID=24160,name="Design: Khorium Inferno Band",quality=3,slot="Jewelcrafting (355)",dropRate="0.29%"},
  {itemID=27633,name="Terokk's Mask",quality=1,slot="Quest Item",dropRate="100%"}
},["heroic"]={
  {itemID=27919,name="Light-Woven Slippers",quality=3,slot="Feet, Cloth",dropRate="13.90%",armorKey="CLOTH"},
  {itemID=27914,name="Moonstrider Boots",quality=3,slot="Feet, Leather",dropRate="12.26%",armorKey="LEATHER"},
  {itemID=27915,name="Sky-Hunter Swift Boots",quality=3,slot="Feet, Mail",dropRate="11.74%",armorKey="MAIL"},
  {itemID=27918,name="Bands of Syth",quality=3,slot="Wrist, Plate",dropRate="11.81%",armorKey="PLATE"},
  {itemID=27917,name="Libram of the Eternal Rest",quality=3,slot="Relic, Libram",dropRate="14.12%",armorKey="LIBRAM"},
  {itemID=27916,name="Sethekk Feather-Darts",quality=3,slot="Thrown",dropRate="11.34%",weaponKey="THROWN"},
  {itemID=24160,name="Design: Khorium Inferno Band",quality=3,slot="Jewelcrafting (355)",dropRate="0.29%"},
  {itemID=27633,name="Terokk's Mask",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30553,name="Pristine Fire Opal",quality=4,slot="Gem",dropRate="15.73%"},
  {itemID=30554,name="Stalwart Fire Opal",quality=4,slot="Gem",dropRate="10.11%"},
  {itemID=30552,name="Blessed Tanzanite",quality=4,slot="Gem",dropRate="0.18%"},
  {itemID=25461,name="Book of Forgotten Names",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Talon King Ikiss",npcID=18473,level="69",lootByMode={["normal"]={
  {itemID=27948,name="Trousers of Oblivion",quality=3,slot="Legs, Cloth (D3)",dropRate="8.89%",armorKey="CLOTH"},
  {itemID=27838,name="Incanter's Trousers",quality=3,slot="Legs, Cloth (D3)",dropRate="9.54%",armorKey="CLOTH"},
  {itemID=27875,name="Hallowed Trousers",quality=3,slot="Legs, Cloth (D3)",dropRate="10.28%",armorKey="CLOTH"},
  {itemID=27776,name="Shoulderpads of Assassination",quality=3,slot="Shoulder, Leather (D3)",dropRate="10.21%",armorKey="LEATHER"},
  {itemID=27936,name="Greaves of Desolation",quality=3,slot="Legs, Mail (D3)",dropRate="12.00%",armorKey="MAIL"},
  {itemID=27946,name="Avian Cloak of Feathers",quality=3,slot="Back",dropRate="10.21%",equipLoc="INVTYPE_CLOAK"},
  {itemID=27981,name="Sethekk Oracle Cloak",quality=3,slot="Back",dropRate="10.00%",equipLoc="INVTYPE_CLOAK"},
  {itemID=27985,name="Deathforge Girdle",quality=3,slot="Waist, Plate",dropRate="9.24%",armorKey="PLATE"},
  {itemID=27925,name="Ravenclaw Band",quality=3,slot="Ring",dropRate="12.79%"},
  {itemID=27980,name="Terokk's Nightmace",quality=3,slot="One-Hand, Mace",dropRate="11.18%",weaponKey="MACE_1H"},
  {itemID=27986,name="Crow Wing Reaper",quality=3,slot="Two-Hand, Axe",dropRate="8.50%",weaponKey="AXE_2H"},
  {itemID=27632,name="Terokk's Quill",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=27991,name="Shadow Labyrinth Key",quality=1,slot="Key",dropRate="100%"}
},["heroic"]={
  {itemID=27948,name="Trousers of Oblivion",quality=3,slot="Legs, Cloth (D3)",dropRate="8.89%",armorKey="CLOTH"},
  {itemID=27838,name="Incanter's Trousers",quality=3,slot="Legs, Cloth (D3)",dropRate="9.54%",armorKey="CLOTH"},
  {itemID=27875,name="Hallowed Trousers",quality=3,slot="Legs, Cloth (D3)",dropRate="10.28%",armorKey="CLOTH"},
  {itemID=27776,name="Shoulderpads of Assassination",quality=3,slot="Shoulder, Leather (D3)",dropRate="10.21%",armorKey="LEATHER"},
  {itemID=27936,name="Greaves of Desolation",quality=3,slot="Legs, Mail (D3)",dropRate="12.00%",armorKey="MAIL"},
  {itemID=27946,name="Avian Cloak of Feathers",quality=3,slot="Back",dropRate="10.21%",equipLoc="INVTYPE_CLOAK"},
  {itemID=27981,name="Sethekk Oracle Cloak",quality=3,slot="Back",dropRate="10.00%",equipLoc="INVTYPE_CLOAK"},
  {itemID=27985,name="Deathforge Girdle",quality=3,slot="Waist, Plate",dropRate="9.24%",armorKey="PLATE"},
  {itemID=27925,name="Ravenclaw Band",quality=3,slot="Ring",dropRate="12.79%"},
  {itemID=27980,name="Terokk's Nightmace",quality=3,slot="One-Hand, Mace",dropRate="11.18%",weaponKey="MACE_1H"},
  {itemID=27986,name="Crow Wing Reaper",quality=3,slot="Two-Hand, Axe",dropRate="8.50%",weaponKey="AXE_2H"},
  {itemID=27632,name="Terokk's Quill",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=27991,name="Shadow Labyrinth Key",quality=1,slot="Key",dropRate="100%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30553,name="Pristine Fire Opal",quality=4,slot="Gem",dropRate="15.73%"},
  {itemID=30554,name="Stalwart Fire Opal",quality=4,slot="Gem",dropRate="10.11%"},
  {itemID=30552,name="Blessed Tanzanite",quality=4,slot="Gem",dropRate="0.18%"},
  {itemID=29249,name="Bands of the Benevolent",quality=4,slot="Wrist, Cloth",dropRate="4.49%",armorKey="CLOTH"},
  {itemID=29259,name="Bracers of the Hunt",quality=4,slot="Wrist, Mail",dropRate="7.87%",armorKey="MAIL"},
  {itemID=32073,name="Spaulders of Dementia",quality=4,slot="Shoulder, Plate",armorKey="PLATE"},
  {itemID=29355,name="Terokk's Shadowstaff",quality=4,slot="Staff",dropRate="0.16%",weaponKey="STAFF"},
  {itemID=33834,name="The Headfeathers of Ikiss",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Anzu",npcID=23035,level="72",heroicOnly=true,lootByMode={["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=32768,name="Reins of the Raven Lord",quality=4,slot="Mount"},
  {itemID=30553,name="Pristine Fire Opal",quality=4,slot="Gem",dropRate="15.73%"},
  {itemID=30554,name="Stalwart Fire Opal",quality=4,slot="Gem",dropRate="10.11%"},
  {itemID=30552,name="Blessed Tanzanite",quality=4,slot="Gem",dropRate="0.18%"},
  {itemID=32769,name="Belt of the Raven Lord",quality=3,slot="Waist, Leather",armorKey="LEATHER"},
  {itemID=32778,name="Boots of Righteous Fortitude",quality=3,slot="Feet, Plate",armorKey="PLATE"},
  {itemID=32779,name="Band of Frigid Elements",quality=3,slot="Ring"},
  {itemID=32781,name="Talon of Anzu",quality=3,slot="One-Hand, Dagger",weaponKey="DAGGER"},
  {itemID=32780,name="The Boomstick",quality=3,slot="Gun",weaponKey="GUN"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=23615,name="Plans: Swiftsteel Gloves",quality=3,slot="Blacksmithing (370), Nexus Stalker",dropRate="0.52%"},
  {itemID=22543,name="Formula: Enchant Boots - Fortitude",quality=2,slot="Enchanting (320) Ethereal Priest",dropRate="0.52%"},
  {itemID=25731,name="Pattern: Stylin' Crimson Hat",quality=3,slot="Leatherworking (350) Sethekk Ravenguard",dropRate="0.46%"},
  {itemID=29669,name="Pattern: Shadow Armor Kit",quality=2,slot="Leatherworking (340) Time-Lost Shadowmage",dropRate="0.39%"},
  {itemID=27634,name="The Saga of Terokk",quality=1,slot="Quest Item"},
  {itemID=23605,name="Plans: Felsteel Gloves",quality=3,slot="Blacksmithing (360), Auchenai Monk",dropRate="0.69%"},
  {itemID=22544,name="Formula: Enchant Boots - Dexterity",quality=2,slot="Enchanting (340) Raging Skeleton",dropRate="0.60%"},
  {itemID=23607,name="Plans: Felsteel Helm",quality=3,slot="Blacksmithing (365), Cabal Fanatic",dropRate="0.61%"},
  {itemID=24514,name="First Key Fragment",quality=1,slot="Quest Item",dropRate="100%"}
},["heroic"]={
  {itemID=23615,name="Plans: Swiftsteel Gloves",quality=3,slot="Blacksmithing (370), Nexus Stalker",dropRate="0.52%"},
  {itemID=22543,name="Formula: Enchant Boots - Fortitude",quality=2,slot="Enchanting (320) Ethereal Priest",dropRate="0.52%"},
  {itemID=25731,name="Pattern: Stylin' Crimson Hat",quality=3,slot="Leatherworking (350) Sethekk Ravenguard",dropRate="0.46%"},
  {itemID=29669,name="Pattern: Shadow Armor Kit",quality=2,slot="Leatherworking (340) Time-Lost Shadowmage",dropRate="0.39%"},
  {itemID=27634,name="The Saga of Terokk",quality=1,slot="Quest Item"},
  {itemID=23605,name="Plans: Felsteel Gloves",quality=3,slot="Blacksmithing (360), Auchenai Monk",dropRate="0.69%"},
  {itemID=22544,name="Formula: Enchant Boots - Dexterity",quality=2,slot="Enchanting (340) Raging Skeleton",dropRate="0.60%"},
  {itemID=23607,name="Plans: Felsteel Helm",quality=3,slot="Blacksmithing (365), Cabal Fanatic",dropRate="0.61%"},
  {itemID=24514,name="First Key Fragment",quality=1,slot="Quest Item",dropRate="100%"}
}}}
D.companion["sethekk_halls"] = {location="Terokkar Forest", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Hydromancer Thespia",npcID=17797,level="72",lootByMode={["normal"]={
  {itemID=27508,name="Incanter's Gloves",quality=3,slot="Hands, Cloth (D3)",dropRate="17.09%",armorKey="CLOTH"},
  {itemID=27789,name="Cloak of Whispering Shells",quality=3,slot="Back",dropRate="14.32%",equipLoc="INVTYPE_CLOAK"},
  {itemID=27787,name="Chestguard of No Remorse",quality=3,slot="Chest, Leather",dropRate="17.65%",armorKey="LEATHER"},
  {itemID=27783,name="Moonrage Girdle",quality=3,slot="Waist, Leather",dropRate="18.71%",armorKey="LEATHER"},
  {itemID=27784,name="Scintillating Coral Band",quality=3,slot="Ring",dropRate="16.72%"},
  {itemID=29673,name="Pattern: Frost Armor Kit",quality=2,slot="Leatherworking (340)",dropRate="0.60%"},
  {itemID=30828,name="Vial of Underworld Loam",quality=1,slot="Quest Item",dropRate="100%"}
},["heroic"]={
  {itemID=27508,name="Incanter's Gloves",quality=3,slot="Hands, Cloth (D3)",dropRate="17.09%",armorKey="CLOTH"},
  {itemID=27789,name="Cloak of Whispering Shells",quality=3,slot="Back",dropRate="14.32%",equipLoc="INVTYPE_CLOAK"},
  {itemID=27787,name="Chestguard of No Remorse",quality=3,slot="Chest, Leather",dropRate="17.65%",armorKey="LEATHER"},
  {itemID=27783,name="Moonrage Girdle",quality=3,slot="Waist, Leather",dropRate="18.71%",armorKey="LEATHER"},
  {itemID=27784,name="Scintillating Coral Band",quality=3,slot="Ring",dropRate="16.72%"},
  {itemID=29673,name="Pattern: Frost Armor Kit",quality=2,slot="Leatherworking (340)",dropRate="0.60%"},
  {itemID=30828,name="Vial of Underworld Loam",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30550,name="Sundered Chrysoprase",quality=4,slot="Gem",dropRate="8.59%"},
  {itemID=30551,name="Infused Fire Opal",quality=4,slot="Gem",dropRate="6.64%"},
  {itemID=30549,name="Shifting Tanzanite",quality=4,slot="Gem",dropRate="1.56%"}
}}}
bosses[#bosses + 1] = {name="Mekgineer Steamrigger",npcID=17796,level="72",lootByMode={["normal"]={
  {itemID=27793,name="Earth Mantle Handwraps",quality=3,slot="Hands, Mail",dropRate="16.92%",armorKey="MAIL"},
  {itemID=27790,name="Mask of Pennance",quality=3,slot="Head, Plate",dropRate="16.65%",armorKey="PLATE"},
  {itemID=27792,name="Steam-Hinge Chain of Valor",quality=3,slot="Neck",dropRate="14.49%"},
  {itemID=27791,name="Serpentcrest Life-Staff",quality=3,slot="Staff",dropRate="17.09%",weaponKey="STAFF"},
  {itemID=27794,name="Recoilless Rocket Ripper X-54",quality=3,slot="Gun",dropRate="15.88%",weaponKey="GUN"},
  {itemID=23887,name="Schematic: Rocket Boots Xtreme",quality=3,slot="Engineering (355)",dropRate="0.52%"}
},["heroic"]={
  {itemID=27793,name="Earth Mantle Handwraps",quality=3,slot="Hands, Mail",dropRate="16.92%",armorKey="MAIL"},
  {itemID=27790,name="Mask of Pennance",quality=3,slot="Head, Plate",dropRate="16.65%",armorKey="PLATE"},
  {itemID=27792,name="Steam-Hinge Chain of Valor",quality=3,slot="Neck",dropRate="14.49%"},
  {itemID=27791,name="Serpentcrest Life-Staff",quality=3,slot="Staff",dropRate="17.09%",weaponKey="STAFF"},
  {itemID=27794,name="Recoilless Rocket Ripper X-54",quality=3,slot="Gun",dropRate="15.88%",weaponKey="GUN"},
  {itemID=23887,name="Schematic: Rocket Boots Xtreme",quality=3,slot="Engineering (355)",dropRate="0.52%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30550,name="Sundered Chrysoprase",quality=4,slot="Gem",dropRate="8.59%"},
  {itemID=30551,name="Infused Fire Opal",quality=4,slot="Gem",dropRate="6.64%"},
  {itemID=30549,name="Shifting Tanzanite",quality=4,slot="Gem",dropRate="1.56%"}
}}}
bosses[#bosses + 1] = {name="Warlord Kalithresh",npcID=17798,level="72",lootByMode={["normal"]={
  {itemID=24313,name="Pattern: Battlecast Hood",quality=4,slot="Tailoring (375)",dropRate="0.20%"},
  {itemID=27738,name="Incanter's Pauldrons",quality=3,slot="Shoulder, Cloth (D3)",dropRate="12.25%",armorKey="CLOTH"},
  {itemID=27737,name="Moonglade Shoulders",quality=3,slot="Shoulder, Leather (D3)",dropRate="12.89%",armorKey="LEATHER"},
  {itemID=27801,name="Beast Lord Mantle",quality=3,slot="Shoulder, Mail (D3)",dropRate="10.63%",armorKey="MAIL"},
  {itemID=27510,name="Tidefury Gauntlets",quality=3,slot="Hands, Mail (D3)",dropRate="12.45%",armorKey="MAIL"},
  {itemID=27874,name="Beast Lord Leggings",quality=3,slot="Legs, Mail (D3)",dropRate="9.56%",armorKey="MAIL"},
  {itemID=28203,name="Breastplate of the Righteous",quality=3,slot="Chest, Plate (D3)",dropRate="10.98%",armorKey="PLATE"},
  {itemID=27475,name="Gauntlets of the Bold",quality=3,slot="Hands, Plate (D3)",dropRate="10.05%",armorKey="PLATE"},
  {itemID=27804,name="Devilshark Cape",quality=3,slot="Back",dropRate="12.18%",equipLoc="INVTYPE_CLOAK"},
  {itemID=27799,name="Vermillion Robes of the Dominant",quality=3,slot="Chest, Cloth",dropRate="12.47%",armorKey="CLOTH"},
  {itemID=27795,name="Sash of Serpentra",quality=3,slot="Waist, Cloth",dropRate="11.03%",armorKey="CLOTH"},
  {itemID=27806,name="Fathomheart Gauntlets",quality=3,slot="Hands, Mail",dropRate="14.84%",armorKey="MAIL"},
  {itemID=27805,name="Ring of the Silver Hand",quality=3,slot="Ring",dropRate="13.95%"}
},["heroic"]={
  {itemID=24313,name="Pattern: Battlecast Hood",quality=4,slot="Tailoring (375)",dropRate="0.20%"},
  {itemID=27738,name="Incanter's Pauldrons",quality=3,slot="Shoulder, Cloth (D3)",dropRate="12.25%",armorKey="CLOTH"},
  {itemID=27737,name="Moonglade Shoulders",quality=3,slot="Shoulder, Leather (D3)",dropRate="12.89%",armorKey="LEATHER"},
  {itemID=27801,name="Beast Lord Mantle",quality=3,slot="Shoulder, Mail (D3)",dropRate="10.63%",armorKey="MAIL"},
  {itemID=27510,name="Tidefury Gauntlets",quality=3,slot="Hands, Mail (D3)",dropRate="12.45%",armorKey="MAIL"},
  {itemID=27874,name="Beast Lord Leggings",quality=3,slot="Legs, Mail (D3)",dropRate="9.56%",armorKey="MAIL"},
  {itemID=28203,name="Breastplate of the Righteous",quality=3,slot="Chest, Plate (D3)",dropRate="10.98%",armorKey="PLATE"},
  {itemID=27475,name="Gauntlets of the Bold",quality=3,slot="Hands, Plate (D3)",dropRate="10.05%",armorKey="PLATE"},
  {itemID=27804,name="Devilshark Cape",quality=3,slot="Back",dropRate="12.18%",equipLoc="INVTYPE_CLOAK"},
  {itemID=27799,name="Vermillion Robes of the Dominant",quality=3,slot="Chest, Cloth",dropRate="12.47%",armorKey="CLOTH"},
  {itemID=27795,name="Sash of Serpentra",quality=3,slot="Waist, Cloth",dropRate="11.03%",armorKey="CLOTH"},
  {itemID=27806,name="Fathomheart Gauntlets",quality=3,slot="Hands, Mail",dropRate="14.84%",armorKey="MAIL"},
  {itemID=27805,name="Ring of the Silver Hand",quality=3,slot="Ring",dropRate="13.95%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30550,name="Sundered Chrysoprase",quality=4,slot="Gem",dropRate="8.59%"},
  {itemID=30551,name="Infused Fire Opal",quality=4,slot="Gem",dropRate="6.64%"},
  {itemID=30549,name="Shifting Tanzanite",quality=4,slot="Gem",dropRate="1.56%"},
  {itemID=30543,name="Pontifex Kilt",quality=4,slot="Legs, Cloth",dropRate="7.81%",armorKey="CLOTH"},
  {itemID=29243,name="Wave-Fury Vambraces",quality=4,slot="Wrist, Mail",dropRate="17.97%",armorKey="MAIL"},
  {itemID=29463,name="Amber Bands of the Aggressor",quality=4,slot="Wrist, Plate",dropRate="2.34%",armorKey="PLATE"},
  {itemID=29351,name="Wrathtide Longbow",quality=4,slot="Bow",dropRate="3.52%",weaponKey="BOW"},
  {itemID=31721,name="Kalithresh's Trident",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=33827,name="The Warlord's Treatise",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=24159,name="Design: Khorium Band of Frost",quality=3,slot="Jewelcrafting (355) Coilfang Sorceress",dropRate="0.14%"},
  {itemID=22533,name="Formula: Enchant Bracer - Fortitude",quality=2,slot="Enchanting (350) Coilfang Oracle",dropRate="0.40%"},
  {itemID=24367,name="Orders from Lady Vashj",quality=1,slot="This Item Begins a Quest"},
  {itemID=24368,name="Coilfang Armaments",quality=1,slot="Quest Item",dropRate="12.68%"},
  {itemID=24487,name="Second Key Fragment",quality=1,slot="Quest Item",dropRate="100%"}
},["heroic"]={
  {itemID=24159,name="Design: Khorium Band of Frost",quality=3,slot="Jewelcrafting (355) Coilfang Sorceress",dropRate="0.14%"},
  {itemID=22533,name="Formula: Enchant Bracer - Fortitude",quality=2,slot="Enchanting (350) Coilfang Oracle",dropRate="0.40%"},
  {itemID=24367,name="Orders from Lady Vashj",quality=1,slot="This Item Begins a Quest"},
  {itemID=24368,name="Coilfang Armaments",quality=1,slot="Quest Item",dropRate="12.68%"},
  {itemID=24487,name="Second Key Fragment",quality=1,slot="Quest Item",dropRate="100%"}
}}}
D.companion["steamvault"] = {location="Zangarmarsh", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Ambassador Hellmaw",npcID=18731,level="72",lootByMode={["normal"]={
  {itemID=27889,name="Jaedenfire Gloves of Annihilation",quality=3,slot="Hands, Cloth",dropRate="13.58%",armorKey="CLOTH"},
  {itemID=27888,name="Dream-Wing Helm",quality=3,slot="Head, Mail",dropRate="11.81%",armorKey="MAIL"},
  {itemID=27884,name="Ornate Boots of the Sanctified",quality=3,slot="Feet, Plate",dropRate="13.15%",armorKey="PLATE"},
  {itemID=27886,name="Idol of the Emerald Queen",quality=3,slot="Relic, Idol",dropRate="12.94%",armorKey="IDOL"},
  {itemID=27887,name="Platinum Shield of the Valorous",quality=3,slot="Shield",dropRate="10.88%",armorKey="SHIELD"},
  {itemID=27885,name="Soul-Wand of the Aldor",quality=3,slot="Wand",dropRate="13.34%",weaponKey="WAND"}
},["heroic"]={
  {itemID=27889,name="Jaedenfire Gloves of Annihilation",quality=3,slot="Hands, Cloth",dropRate="13.58%",armorKey="CLOTH"},
  {itemID=27888,name="Dream-Wing Helm",quality=3,slot="Head, Mail",dropRate="11.81%",armorKey="MAIL"},
  {itemID=27884,name="Ornate Boots of the Sanctified",quality=3,slot="Feet, Plate",dropRate="13.15%",armorKey="PLATE"},
  {itemID=27886,name="Idol of the Emerald Queen",quality=3,slot="Relic, Idol",dropRate="12.94%",armorKey="IDOL"},
  {itemID=27887,name="Platinum Shield of the Valorous",quality=3,slot="Shield",dropRate="10.88%",armorKey="SHIELD"},
  {itemID=27885,name="Soul-Wand of the Aldor",quality=3,slot="Wand",dropRate="13.34%",weaponKey="WAND"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30563,name="Regal Tanzanite",quality=4,slot="Gem",dropRate="16.67%"},
  {itemID=30559,name="Etched Fire Opal",quality=4,slot="Gem",dropRate="17.85%"},
  {itemID=30560,name="Rune Covered Chrysoprase",quality=4,slot="Gem",dropRate="15.47%"}
}}}
bosses[#bosses + 1] = {name="Blackheart the Inciter",npcID=18667,level="72",lootByMode={["normal"]={
  {itemID=27468,name="Moonglade Handwraps",quality=3,slot="Hands, Leather (D3)",dropRate="6.67%",armorKey="LEATHER"},
  {itemID=27892,name="Cloak of the Inciter",quality=3,slot="Back",dropRate="16.32%",equipLoc="INVTYPE_CLOAK"},
  {itemID=27893,name="Ornate Leggings of the Venerated",quality=3,slot="Legs, Plate",dropRate="13.35%",armorKey="PLATE"},
  {itemID=28134,name="Brooch of Hightened Potential",quality=3,slot="Neck",dropRate="10.54%"},
  {itemID=27891,name="Adamantine Figurine",quality=3,slot="Trinket",dropRate="10.93%"},
  {itemID=27890,name="Wand of the Netherwing",quality=3,slot="Wand",dropRate="10.77%",weaponKey="WAND"},
  {itemID=25728,name="Pattern: Stylin' Purple Hat",quality=3,slot="Leatherworking (350)",dropRate="0.94%"},
  {itemID=30808,name="Book of Fel Names",quality=1,slot="Quest Item",dropRate="100%"}
},["heroic"]={
  {itemID=27468,name="Moonglade Handwraps",quality=3,slot="Hands, Leather (D3)",dropRate="6.67%",armorKey="LEATHER"},
  {itemID=27892,name="Cloak of the Inciter",quality=3,slot="Back",dropRate="16.32%",equipLoc="INVTYPE_CLOAK"},
  {itemID=27893,name="Ornate Leggings of the Venerated",quality=3,slot="Legs, Plate",dropRate="13.35%",armorKey="PLATE"},
  {itemID=28134,name="Brooch of Hightened Potential",quality=3,slot="Neck",dropRate="10.54%"},
  {itemID=27891,name="Adamantine Figurine",quality=3,slot="Trinket",dropRate="10.93%"},
  {itemID=27890,name="Wand of the Netherwing",quality=3,slot="Wand",dropRate="10.77%",weaponKey="WAND"},
  {itemID=25728,name="Pattern: Stylin' Purple Hat",quality=3,slot="Leatherworking (350)",dropRate="0.94%"},
  {itemID=30808,name="Book of Fel Names",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30563,name="Regal Tanzanite",quality=4,slot="Gem",dropRate="16.67%"},
  {itemID=30559,name="Etched Fire Opal",quality=4,slot="Gem",dropRate="17.85%"},
  {itemID=30560,name="Rune Covered Chrysoprase",quality=4,slot="Gem",dropRate="15.47%"}
}}}
bosses[#bosses + 1] = {name="Grandmaster Vorpil",npcID=18732,level="72",lootByMode={["normal"]={
  {itemID=27775,name="Hallowed Pauldrons",quality=3,slot="Shoulder, Cloth (D3)",dropRate="16.11%",armorKey="CLOTH"},
  {itemID=27897,name="Breastplate of Many Graces",quality=3,slot="Chest, Plate",dropRate="12.67%",armorKey="PLATE"},
  {itemID=27900,name="Jewel of Charismatic Mystique",quality=3,slot="Trinket",dropRate="16.64%"},
  {itemID=27901,name="Blackout Truncheon",quality=3,slot="One-Hand, Mace",dropRate="14.35%",weaponKey="MACE_1H"},
  {itemID=27898,name="Wrathfire Hand-Cannon",quality=3,slot="Gun",dropRate="14.71%",weaponKey="GUN"},
  {itemID=30827,name="Lexicon Demonica",quality=1,slot="Quest Item",dropRate="100%"}
},["heroic"]={
  {itemID=27775,name="Hallowed Pauldrons",quality=3,slot="Shoulder, Cloth (D3)",dropRate="16.11%",armorKey="CLOTH"},
  {itemID=27897,name="Breastplate of Many Graces",quality=3,slot="Chest, Plate",dropRate="12.67%",armorKey="PLATE"},
  {itemID=27900,name="Jewel of Charismatic Mystique",quality=3,slot="Trinket",dropRate="16.64%"},
  {itemID=27901,name="Blackout Truncheon",quality=3,slot="One-Hand, Mace",dropRate="14.35%",weaponKey="MACE_1H"},
  {itemID=27898,name="Wrathfire Hand-Cannon",quality=3,slot="Gun",dropRate="14.71%",weaponKey="GUN"},
  {itemID=30827,name="Lexicon Demonica",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30563,name="Regal Tanzanite",quality=4,slot="Gem",dropRate="16.67%"},
  {itemID=30559,name="Etched Fire Opal",quality=4,slot="Gem",dropRate="17.85%"},
  {itemID=30560,name="Rune Covered Chrysoprase",quality=4,slot="Gem",dropRate="15.47%"}
}}}
bosses[#bosses + 1] = {name="Murmur",npcID=18708,level="72",lootByMode={["normal"]={
  {itemID=24309,name="Pattern: Spellstrike Pants",quality=4,slot="Tailoring (375)",dropRate="0.37%"},
  {itemID=27902,name="Silent Slippers of Meditation",quality=3,slot="Feet, Cloth",dropRate="12.28%",armorKey="CLOTH"},
  {itemID=27912,name="Harness of the Deep Currents",quality=3,slot="Chest, Mail",dropRate="13.59%",armorKey="MAIL"},
  {itemID=27913,name="Whispering Blade of Slaying",quality=3,slot="One-Hand, Dagger",dropRate="9.69%",weaponKey="DAGGER"},
  {itemID=27905,name="Greatsword of Horrid Dreams",quality=3,slot="Main Hand, Sword",dropRate="9.35%",weaponKey="SWORD_1H"},
  {itemID=27903,name="Sonic Spear",quality=3,slot="Polearm",dropRate="11.17%",weaponKey="POLEARM"},
  {itemID=27910,name="Silvermoon Crest Shield",quality=3,slot="Shield",dropRate="12.46%",armorKey="SHIELD"},
  {itemID=27778,name="Spaulders of Oblivion",quality=3,slot="Shoulder, Cloth (D3)",dropRate="12.28%",armorKey="CLOTH"},
  {itemID=28232,name="Robe of Oblivion",quality=3,slot="Chest, Cloth (D3)",dropRate="10.47%",armorKey="CLOTH"},
  {itemID=28230,name="Hallowed Garments",quality=3,slot="Chest, Cloth (D3)",dropRate="11.46%",armorKey="CLOTH"},
  {itemID=27908,name="Leggings of Assassination",quality=3,slot="Legs, Leather (D3)",dropRate="8.76%",armorKey="LEATHER"},
  {itemID=27909,name="Tidefury Kilt",quality=3,slot="Legs, Mail (D3)",dropRate="13.87%",armorKey="MAIL"},
  {itemID=27803,name="Shoulderguards of the Bold",quality=3,slot="Shoulder, Plate (D3)",dropRate="9.49%",armorKey="PLATE"}
},["heroic"]={
  {itemID=24309,name="Pattern: Spellstrike Pants",quality=4,slot="Tailoring (375)",dropRate="0.37%"},
  {itemID=27902,name="Silent Slippers of Meditation",quality=3,slot="Feet, Cloth",dropRate="12.28%",armorKey="CLOTH"},
  {itemID=27912,name="Harness of the Deep Currents",quality=3,slot="Chest, Mail",dropRate="13.59%",armorKey="MAIL"},
  {itemID=27913,name="Whispering Blade of Slaying",quality=3,slot="One-Hand, Dagger",dropRate="9.69%",weaponKey="DAGGER"},
  {itemID=27905,name="Greatsword of Horrid Dreams",quality=3,slot="Main Hand, Sword",dropRate="9.35%",weaponKey="SWORD_1H"},
  {itemID=27903,name="Sonic Spear",quality=3,slot="Polearm",dropRate="11.17%",weaponKey="POLEARM"},
  {itemID=27910,name="Silvermoon Crest Shield",quality=3,slot="Shield",dropRate="12.46%",armorKey="SHIELD"},
  {itemID=27778,name="Spaulders of Oblivion",quality=3,slot="Shoulder, Cloth (D3)",dropRate="12.28%",armorKey="CLOTH"},
  {itemID=28232,name="Robe of Oblivion",quality=3,slot="Chest, Cloth (D3)",dropRate="10.47%",armorKey="CLOTH"},
  {itemID=28230,name="Hallowed Garments",quality=3,slot="Chest, Cloth (D3)",dropRate="11.46%",armorKey="CLOTH"},
  {itemID=27908,name="Leggings of Assassination",quality=3,slot="Legs, Leather (D3)",dropRate="8.76%",armorKey="LEATHER"},
  {itemID=27909,name="Tidefury Kilt",quality=3,slot="Legs, Mail (D3)",dropRate="13.87%",armorKey="MAIL"},
  {itemID=27803,name="Shoulderguards of the Bold",quality=3,slot="Shoulder, Plate (D3)",dropRate="9.49%",armorKey="PLATE"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30563,name="Regal Tanzanite",quality=4,slot="Gem",dropRate="16.67%"},
  {itemID=30559,name="Etched Fire Opal",quality=4,slot="Gem",dropRate="17.85%"},
  {itemID=30560,name="Rune Covered Chrysoprase",quality=4,slot="Gem",dropRate="15.47%"},
  {itemID=30532,name="Kirin Tor Master's Trousers",quality=4,slot="Legs, Cloth",dropRate="11.90%",armorKey="CLOTH"},
  {itemID=29357,name="Master Thief's Gloves",quality=4,slot="Hands, Leather",armorKey="LEATHER"},
  {itemID=29261,name="Girdle of Ferocity",quality=4,slot="Waist, Mail",dropRate="3.57%",armorKey="MAIL"},
  {itemID=29353,name="Shockwave Truncheon",quality=4,slot="Main Hand, Mace",dropRate="10.71%",weaponKey="MACE_1H"},
  {itemID=31722,name="Murmur's Essence",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=33840,name="Murmur's Whisper",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=23615,name="Plans: Swiftsteel Gloves",quality=3,slot="Blacksmithing (370), Nexus Stalker",dropRate="0.52%"},
  {itemID=22543,name="Formula: Enchant Boots - Fortitude",quality=2,slot="Enchanting (320) Ethereal Priest",dropRate="0.52%"},
  {itemID=25731,name="Pattern: Stylin' Crimson Hat",quality=3,slot="Leatherworking (350) Sethekk Ravenguard",dropRate="0.46%"},
  {itemID=29669,name="Pattern: Shadow Armor Kit",quality=2,slot="Leatherworking (340) Time-Lost Shadowmage",dropRate="0.39%"},
  {itemID=27634,name="The Saga of Terokk",quality=1,slot="Quest Item"},
  {itemID=23605,name="Plans: Felsteel Gloves",quality=3,slot="Blacksmithing (360), Auchenai Monk",dropRate="0.69%"},
  {itemID=22544,name="Formula: Enchant Boots - Dexterity",quality=2,slot="Enchanting (340) Raging Skeleton",dropRate="0.60%"},
  {itemID=23607,name="Plans: Felsteel Helm",quality=3,slot="Blacksmithing (365), Cabal Fanatic",dropRate="0.61%"},
  {itemID=24514,name="First Key Fragment",quality=1,slot="Quest Item",dropRate="100%"}
},["heroic"]={
  {itemID=23615,name="Plans: Swiftsteel Gloves",quality=3,slot="Blacksmithing (370), Nexus Stalker",dropRate="0.52%"},
  {itemID=22543,name="Formula: Enchant Boots - Fortitude",quality=2,slot="Enchanting (320) Ethereal Priest",dropRate="0.52%"},
  {itemID=25731,name="Pattern: Stylin' Crimson Hat",quality=3,slot="Leatherworking (350) Sethekk Ravenguard",dropRate="0.46%"},
  {itemID=29669,name="Pattern: Shadow Armor Kit",quality=2,slot="Leatherworking (340) Time-Lost Shadowmage",dropRate="0.39%"},
  {itemID=27634,name="The Saga of Terokk",quality=1,slot="Quest Item"},
  {itemID=23605,name="Plans: Felsteel Gloves",quality=3,slot="Blacksmithing (360), Auchenai Monk",dropRate="0.69%"},
  {itemID=22544,name="Formula: Enchant Boots - Dexterity",quality=2,slot="Enchanting (340) Raging Skeleton",dropRate="0.60%"},
  {itemID=23607,name="Plans: Felsteel Helm",quality=3,slot="Blacksmithing (365), Cabal Fanatic",dropRate="0.61%"},
  {itemID=24514,name="First Key Fragment",quality=1,slot="Quest Item",dropRate="100%"}
}}}
D.companion["shadow_labyrinth"] = {location="Terokkar Forest", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Grand Warlock Nethekurse",npcID=16807,level="71",lootByMode={["normal"]={
  {itemID=24312,name="Pattern: Spellstrike Hood",quality=4,slot="Tailoring (375)",dropRate="0.47%"},
  {itemID=27519,name="Cloak of Malice",quality=3,slot="Back",dropRate="17.44%",equipLoc="INVTYPE_CLOAK"},
  {itemID=27517,name="Bands of Nethekurse",quality=3,slot="Wrist, Cloth",dropRate="17.52%",armorKey="CLOTH"},
  {itemID=27521,name="Telaari Hunting Girdle",quality=3,slot="Waist, Mail",dropRate="16.50%",armorKey="MAIL"},
  {itemID=27520,name="Greathelm of the Unbreakable",quality=3,slot="Head, Plate",dropRate="16.47%",armorKey="PLATE"},
  {itemID=27518,name="Ivory Idol of the Moongoddess",quality=3,slot="Relic, Idol",dropRate="17.42%",armorKey="IDOL"},
  {itemID=23735,name="Grand Warlock's Amulet",quality=1,slot="Quest Item",dropRate="100%"}
},["heroic"]={
  {itemID=24312,name="Pattern: Spellstrike Hood",quality=4,slot="Tailoring (375)",dropRate="0.47%"},
  {itemID=27519,name="Cloak of Malice",quality=3,slot="Back",dropRate="17.44%",equipLoc="INVTYPE_CLOAK"},
  {itemID=27517,name="Bands of Nethekurse",quality=3,slot="Wrist, Cloth",dropRate="17.52%",armorKey="CLOTH"},
  {itemID=27521,name="Telaari Hunting Girdle",quality=3,slot="Waist, Mail",dropRate="16.50%",armorKey="MAIL"},
  {itemID=27520,name="Greathelm of the Unbreakable",quality=3,slot="Head, Plate",dropRate="16.47%",armorKey="PLATE"},
  {itemID=27518,name="Ivory Idol of the Moongoddess",quality=3,slot="Relic, Idol",dropRate="17.42%",armorKey="IDOL"},
  {itemID=23735,name="Grand Warlock's Amulet",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30548,name="Polished Chrysoprase",quality=4,slot="Gem",dropRate="0.16%"},
  {itemID=30547,name="Luminous Fire Opal",quality=4,slot="Gem",dropRate="0.19%"},
  {itemID=30546,name="Sovereign Tanzanite",quality=4,slot="Gem",dropRate="3.39%"},
  {itemID=25462,name="Tome of Dusk",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Blood Guard Porung",npcID=20923,level="72",heroicOnly=true,lootByMode={["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30548,name="Polished Chrysoprase",quality=4,slot="Gem",dropRate="0.16%"},
  {itemID=30547,name="Luminous Fire Opal",quality=4,slot="Gem",dropRate="0.19%"},
  {itemID=30546,name="Sovereign Tanzanite",quality=4,slot="Gem",dropRate="3.39%"},
  {itemID=30709,name="Pantaloons of Flaming Wrath",quality=3,slot="Legs, Cloth",dropRate="14.58%",armorKey="CLOTH"},
  {itemID=30707,name="Nimble-foot Treads",quality=3,slot="Feet, Leather",dropRate="10.42%",armorKey="LEATHER"},
  {itemID=30708,name="Belt of Flowing Thought",quality=3,slot="Waist, Mail",dropRate="12.50%",armorKey="MAIL"},
  {itemID=30705,name="Spaulders of Slaughter",quality=3,slot="Shoulder, Plate",dropRate="21.88%",armorKey="PLATE"},
  {itemID=30710,name="Blood Guard's Necklace of Ferocity",quality=3,slot="Neck",dropRate="10.42%"}
}}}
bosses[#bosses + 1] = {name="Warbringer O'mrogg",npcID=16809,level="72",lootByMode={["normal"]={
  {itemID=27802,name="Tidefury Shoulderguards",quality=3,slot="Shoulder, Mail (D3)",dropRate="17.02%",armorKey="MAIL"},
  {itemID=27525,name="Jeweled Boots of Sanctification",quality=3,slot="Feet, Cloth",dropRate="18.26%",armorKey="CLOTH"},
  {itemID=27868,name="Runesong Dagger",quality=3,slot="Main Hand, Dagger",dropRate="15.32%",weaponKey="DAGGER"},
  {itemID=27524,name="Firemaul of Destruction",quality=3,slot="Two-Hand, Mace",dropRate="17.95%",weaponKey="MACE_2H"},
  {itemID=27526,name="Skyfire Hawk-Bow",quality=3,slot="Bow",dropRate="17.31%",weaponKey="BOW"},
  {itemID=30829,name="Tear of the Earthmother",quality=1,slot="Quest Item",dropRate="100%"}
},["heroic"]={
  {itemID=27802,name="Tidefury Shoulderguards",quality=3,slot="Shoulder, Mail (D3)",dropRate="17.02%",armorKey="MAIL"},
  {itemID=27525,name="Jeweled Boots of Sanctification",quality=3,slot="Feet, Cloth",dropRate="18.26%",armorKey="CLOTH"},
  {itemID=27868,name="Runesong Dagger",quality=3,slot="Main Hand, Dagger",dropRate="15.32%",weaponKey="DAGGER"},
  {itemID=27524,name="Firemaul of Destruction",quality=3,slot="Two-Hand, Mace",dropRate="17.95%",weaponKey="MACE_2H"},
  {itemID=27526,name="Skyfire Hawk-Bow",quality=3,slot="Bow",dropRate="17.31%",weaponKey="BOW"},
  {itemID=30829,name="Tear of the Earthmother",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30548,name="Polished Chrysoprase",quality=4,slot="Gem",dropRate="0.16%"},
  {itemID=30547,name="Luminous Fire Opal",quality=4,slot="Gem",dropRate="0.19%"},
  {itemID=30546,name="Sovereign Tanzanite",quality=4,slot="Gem",dropRate="3.39%"}
}}}
bosses[#bosses + 1] = {name="Warchief Kargath Bladefist",npcID=16808,level="72",lootByMode={["normal"]={
  {itemID=27536,name="Hallowed Handwraps",quality=3,slot="Hands, Cloth (D3)",dropRate="12.63%",armorKey="CLOTH"},
  {itemID=27537,name="Gloves of Oblivion",quality=3,slot="Hands, Cloth (D3)",dropRate="12.54%",armorKey="CLOTH"},
  {itemID=27531,name="Wastewalker Gloves",quality=3,slot="Hands, Leather (D3)",dropRate="11.03%",armorKey="LEATHER"},
  {itemID=27474,name="Beast Lord Handguards",quality=3,slot="Hands, Mail (D3)",dropRate="10.73%",armorKey="MAIL"},
  {itemID=27528,name="Gauntlets of Desolation",quality=3,slot="Hands, Mail (D3)",dropRate="13.86%",armorKey="MAIL"},
  {itemID=27535,name="Gauntlets of the Righteous",quality=3,slot="Hands, Plate (D3)",dropRate="11.24%",armorKey="PLATE"},
  {itemID=27527,name="Greaves of the Shatterer",quality=3,slot="Legs, Plate",dropRate="12.89%",armorKey="PLATE"},
  {itemID=27529,name="Figurine of the Colossus",quality=3,slot="Trinket",dropRate="10.41%"},
  {itemID=27534,name="Hortus' Seal of Brilliance",quality=3,slot="Held in Off-Hand",dropRate="12.98%"},
  {itemID=27533,name="Demonblood Eviscerator",quality=3,slot="Main Hand, Fist Weapon",dropRate="12.70%",weaponKey="FIST"},
  {itemID=27538,name="Lightsworn Hammer",quality=3,slot="Main Hand, Mace",dropRate="10.6%",weaponKey="MACE_1H"},
  {itemID=27540,name="Nexus Torch",quality=3,slot="Wand",dropRate="13.02%",weaponKey="WAND"},
  {itemID=23723,name="Warchief Kargath's Fist",quality=1,slot="Quest Item",dropRate="100%"}
},["heroic"]={
  {itemID=27536,name="Hallowed Handwraps",quality=3,slot="Hands, Cloth (D3)",dropRate="12.63%",armorKey="CLOTH"},
  {itemID=27537,name="Gloves of Oblivion",quality=3,slot="Hands, Cloth (D3)",dropRate="12.54%",armorKey="CLOTH"},
  {itemID=27531,name="Wastewalker Gloves",quality=3,slot="Hands, Leather (D3)",dropRate="11.03%",armorKey="LEATHER"},
  {itemID=27474,name="Beast Lord Handguards",quality=3,slot="Hands, Mail (D3)",dropRate="10.73%",armorKey="MAIL"},
  {itemID=27528,name="Gauntlets of Desolation",quality=3,slot="Hands, Mail (D3)",dropRate="13.86%",armorKey="MAIL"},
  {itemID=27535,name="Gauntlets of the Righteous",quality=3,slot="Hands, Plate (D3)",dropRate="11.24%",armorKey="PLATE"},
  {itemID=27527,name="Greaves of the Shatterer",quality=3,slot="Legs, Plate",dropRate="12.89%",armorKey="PLATE"},
  {itemID=27529,name="Figurine of the Colossus",quality=3,slot="Trinket",dropRate="10.41%"},
  {itemID=27534,name="Hortus' Seal of Brilliance",quality=3,slot="Held in Off-Hand",dropRate="12.98%"},
  {itemID=27533,name="Demonblood Eviscerator",quality=3,slot="Main Hand, Fist Weapon",dropRate="12.70%",weaponKey="FIST"},
  {itemID=27538,name="Lightsworn Hammer",quality=3,slot="Main Hand, Mace",dropRate="10.6%",weaponKey="MACE_1H"},
  {itemID=27540,name="Nexus Torch",quality=3,slot="Wand",dropRate="13.02%",weaponKey="WAND"},
  {itemID=23723,name="Warchief Kargath's Fist",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30548,name="Polished Chrysoprase",quality=4,slot="Gem",dropRate="0.16%"},
  {itemID=30547,name="Luminous Fire Opal",quality=4,slot="Gem",dropRate="0.19%"},
  {itemID=30546,name="Sovereign Tanzanite",quality=4,slot="Gem",dropRate="3.39%"},
  {itemID=29255,name="Bands of Rarefied Magic",quality=4,slot="Wrist, Cloth",dropRate="0.58%",armorKey="CLOTH"},
  {itemID=29263,name="Forestheart Bracers",quality=4,slot="Wrist, Leather",dropRate="0.28%",armorKey="LEATHER"},
  {itemID=29254,name="Boots of the Righteous Path",quality=4,slot="Feet, Plate",armorKey="PLATE"},
  {itemID=29348,name="The Bladefist",quality=4,slot="Main Hand, Fist Weapon",dropRate="3.39%",weaponKey="FIST"},
  {itemID=33815,name="Bladefist's Seal",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=22554,name="Formula: Enchant 2H Weapon - Savagery",quality=2,slot="Enchanting (350) Shattered Hand Centurion",dropRate="1.65%"},
  {itemID=31716,name="Unused Axe of the Executioner",quality=1,slot="Quest Item",dropRate="100%"}
},["heroic"]={
  {itemID=22554,name="Formula: Enchant 2H Weapon - Savagery",quality=2,slot="Enchanting (350) Shattered Hand Centurion",dropRate="1.65%"},
  {itemID=31716,name="Unused Axe of the Executioner",quality=1,slot="Quest Item",dropRate="100%"}
}}}
D.companion["shattered_halls"] = {location="Hellfire Peninsula", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Chrono Lord Deja",npcID=17879,level="73",lootByMode={["normal"]={
  {itemID=27988,name="Burnoose of Shifting Ages",quality=3,slot="Back",dropRate="13.87%",equipLoc="INVTYPE_CLOAK"},
  {itemID=27994,name="Mantle of Three Terrors",quality=3,slot="Shoulder, Cloth",dropRate="12.30%",armorKey="CLOTH"},
  {itemID=27995,name="Sun-Gilded Shouldercaps",quality=3,slot="Shoulder, Leather",dropRate="13.13%",armorKey="LEATHER"},
  {itemID=27993,name="Mask of Inner Fire",quality=3,slot="Head, Mail",dropRate="13.84%",armorKey="MAIL"},
  {itemID=27996,name="Ring of Spiritual Precision",quality=3,slot="Ring",dropRate="14.45%"},
  {itemID=27987,name="Melmorta's Twilight Longbow",quality=3,slot="Bow",dropRate="11.51%",weaponKey="BOW"},
  {itemID=29675,name="Pattern: Arcane Armor Kit",quality=2,slot="Leatherworking (340)",dropRate="0.35%"}
},["heroic"]={
  {itemID=27988,name="Burnoose of Shifting Ages",quality=3,slot="Back",dropRate="13.87%",equipLoc="INVTYPE_CLOAK"},
  {itemID=27994,name="Mantle of Three Terrors",quality=3,slot="Shoulder, Cloth",dropRate="12.30%",armorKey="CLOTH"},
  {itemID=27995,name="Sun-Gilded Shouldercaps",quality=3,slot="Shoulder, Leather",dropRate="13.13%",armorKey="LEATHER"},
  {itemID=27993,name="Mask of Inner Fire",quality=3,slot="Head, Mail",dropRate="13.84%",armorKey="MAIL"},
  {itemID=27996,name="Ring of Spiritual Precision",quality=3,slot="Ring",dropRate="14.45%"},
  {itemID=27987,name="Melmorta's Twilight Longbow",quality=3,slot="Bow",dropRate="11.51%",weaponKey="BOW"},
  {itemID=29675,name="Pattern: Arcane Armor Kit",quality=2,slot="Leatherworking (340)",dropRate="0.35%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30558,name="Glimmering Fire Opal",quality=4,slot="Gem"},
  {itemID=30556,name="Glinting Fire Opal",quality=4,slot="Gem"},
  {itemID=30555,name="Glowing Tanzanite",quality=4,slot="Gem"}
}}}
bosses[#bosses + 1] = {name="Temporus",npcID=17880,level="73",lootByMode={["normal"]={
  {itemID=28185,name="Khadgar's Kilt of Abjuration",quality=3,slot="Legs, Cloth",dropRate="14.26%",armorKey="CLOTH"},
  {itemID=28186,name="Laughing Skull Battle-Harness",quality=3,slot="Chest, Mail",dropRate="13.14%",armorKey="MAIL"},
  {itemID=28034,name="Hourglass of the Unraveller",quality=3,slot="Trinket",dropRate="13.69%"},
  {itemID=28187,name="Star-Heart Lamp",quality=3,slot="Held in Off-Hand",dropRate="11.83%"},
  {itemID=28184,name="Millennium Blade",quality=3,slot="One-Hand, Sword",dropRate="11.74%",weaponKey="SWORD_1H"},
  {itemID=28033,name="Epoch-Mender",quality=3,slot="Staff",dropRate="13.80%",weaponKey="STAFF"}
},["heroic"]={
  {itemID=28185,name="Khadgar's Kilt of Abjuration",quality=3,slot="Legs, Cloth",dropRate="14.26%",armorKey="CLOTH"},
  {itemID=28186,name="Laughing Skull Battle-Harness",quality=3,slot="Chest, Mail",dropRate="13.14%",armorKey="MAIL"},
  {itemID=28034,name="Hourglass of the Unraveller",quality=3,slot="Trinket",dropRate="13.69%"},
  {itemID=28187,name="Star-Heart Lamp",quality=3,slot="Held in Off-Hand",dropRate="11.83%"},
  {itemID=28184,name="Millennium Blade",quality=3,slot="One-Hand, Sword",dropRate="11.74%",weaponKey="SWORD_1H"},
  {itemID=28033,name="Epoch-Mender",quality=3,slot="Staff",dropRate="13.80%",weaponKey="STAFF"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30558,name="Glimmering Fire Opal",quality=4,slot="Gem"},
  {itemID=30556,name="Glinting Fire Opal",quality=4,slot="Gem"},
  {itemID=30555,name="Glowing Tanzanite",quality=4,slot="Gem"}
}}}
bosses[#bosses + 1] = {name="Aeonus",npcID=17881,level="72",lootByMode={["normal"]={
  {itemID=28193,name="Mana-Etched Crown",quality=3,slot="Head, Cloth (D3)",dropRate="11.99%",armorKey="CLOTH"},
  {itemID=27509,name="Handgrips of Assassination",quality=3,slot="Hands, Leather (D3)",dropRate="12.84%",armorKey="LEATHER"},
  {itemID=27873,name="Moonglade Pants",quality=3,slot="Legs, Leather (D3)",dropRate="11.28%",armorKey="LEATHER"},
  {itemID=28192,name="Helm of Desolation",quality=3,slot="Head, Mail (D3)",dropRate="12.77%",armorKey="MAIL"},
  {itemID=27977,name="Legplates of the Bold",quality=3,slot="Legs, Plate (D3)",dropRate="9.92%",armorKey="PLATE"},
  {itemID=27839,name="Legplates of the Righteous",quality=3,slot="Legs, Plate (D3)",dropRate="12.10%",armorKey="PLATE"},
  {itemID=28206,name="Cowl of the Guiltless",quality=3,slot="Head, Leather",dropRate="12.25%",armorKey="LEATHER"},
  {itemID=28194,name="Primal Surge Bracers",quality=3,slot="Wrist, Mail",dropRate="13.51%",armorKey="MAIL"},
  {itemID=28207,name="Pauldrons of the Crimson Flight",quality=3,slot="Shoulder, Plate",dropRate="11.11%",armorKey="PLATE"},
  {itemID=28190,name="Scarab of the Infinite Cycle",quality=3,slot="Trinket",dropRate="11.32%"},
  {itemID=28189,name="Latro's Shifting Sword",quality=3,slot="One-Hand, Sword",dropRate="9.70%",weaponKey="SWORD_1H"},
  {itemID=28188,name="Bloodfire Greatstaff",quality=3,slot="Staff",dropRate="10.48%",weaponKey="STAFF"}
},["heroic"]={
  {itemID=28193,name="Mana-Etched Crown",quality=3,slot="Head, Cloth (D3)",dropRate="11.99%",armorKey="CLOTH"},
  {itemID=27509,name="Handgrips of Assassination",quality=3,slot="Hands, Leather (D3)",dropRate="12.84%",armorKey="LEATHER"},
  {itemID=27873,name="Moonglade Pants",quality=3,slot="Legs, Leather (D3)",dropRate="11.28%",armorKey="LEATHER"},
  {itemID=28192,name="Helm of Desolation",quality=3,slot="Head, Mail (D3)",dropRate="12.77%",armorKey="MAIL"},
  {itemID=27977,name="Legplates of the Bold",quality=3,slot="Legs, Plate (D3)",dropRate="9.92%",armorKey="PLATE"},
  {itemID=27839,name="Legplates of the Righteous",quality=3,slot="Legs, Plate (D3)",dropRate="12.10%",armorKey="PLATE"},
  {itemID=28206,name="Cowl of the Guiltless",quality=3,slot="Head, Leather",dropRate="12.25%",armorKey="LEATHER"},
  {itemID=28194,name="Primal Surge Bracers",quality=3,slot="Wrist, Mail",dropRate="13.51%",armorKey="MAIL"},
  {itemID=28207,name="Pauldrons of the Crimson Flight",quality=3,slot="Shoulder, Plate",dropRate="11.11%",armorKey="PLATE"},
  {itemID=28190,name="Scarab of the Infinite Cycle",quality=3,slot="Trinket",dropRate="11.32%"},
  {itemID=28189,name="Latro's Shifting Sword",quality=3,slot="One-Hand, Sword",dropRate="9.70%",weaponKey="SWORD_1H"},
  {itemID=28188,name="Bloodfire Greatstaff",quality=3,slot="Staff",dropRate="10.48%",weaponKey="STAFF"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30558,name="Glimmering Fire Opal",quality=4,slot="Gem"},
  {itemID=30556,name="Glinting Fire Opal",quality=4,slot="Gem"},
  {itemID=30555,name="Glowing Tanzanite",quality=4,slot="Gem"},
  {itemID=30531,name="Breeches of the Occultist",quality=4,slot="Legs, Cloth",dropRate="1.49%",armorKey="CLOTH"},
  {itemID=29247,name="Girdle of the Deathdealer",quality=4,slot="Waist, Leather",armorKey="LEATHER"},
  {itemID=29253,name="Girdle of Valorous Deeds",quality=4,slot="Waist, Plate",armorKey="PLATE"},
  {itemID=29356,name="Quantum Blade",quality=4,slot="Two-Hand, Sword",weaponKey="SWORD_2H"},
  {itemID=33858,name="Aeonus's Hourglass",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=25729,name="Pattern: Stylin' Adventure Hat",quality=3,slot="Leatherworking (350) Durnholde Rifleman",dropRate="0.25%"},
  {itemID=38506,name="Don Carlos' Famous Hat",quality=3,slot="Head, Cloth Heroic Mode",armorKey="CLOTH"},
  {itemID=38329,name="Don Carlos' Hat",quality=1,slot="Quest Item"},
  {itemID=38276,name="Haliscan Brimmed Hat",quality=1,slot="Quest Reward: Head, Cloth",armorKey="CLOTH"},
  {itemID=25730,name="Pattern: Stylin' Jungle Hat",quality=3,slot="Leatherworking (350) Rift Keeper/Rift Lord",dropRate="0.29%"},
  {itemID=25725,name="Pattern: Riding Crop",quality=1,slot="Leatherworking (350)"},
  {itemID=22539,name="Formula: Enchant Shield - Intellect",quality=1,slot="Enchanting (325)"}
},["heroic"]={
  {itemID=25729,name="Pattern: Stylin' Adventure Hat",quality=3,slot="Leatherworking (350) Durnholde Rifleman",dropRate="0.25%"},
  {itemID=38506,name="Don Carlos' Famous Hat",quality=3,slot="Head, Cloth Heroic Mode",armorKey="CLOTH"},
  {itemID=38329,name="Don Carlos' Hat",quality=1,slot="Quest Item"},
  {itemID=38276,name="Haliscan Brimmed Hat",quality=1,slot="Quest Reward: Head, Cloth",armorKey="CLOTH"},
  {itemID=25730,name="Pattern: Stylin' Jungle Hat",quality=3,slot="Leatherworking (350) Rift Keeper/Rift Lord",dropRate="0.29%"},
  {itemID=25725,name="Pattern: Riding Crop",quality=1,slot="Leatherworking (350)"},
  {itemID=22539,name="Formula: Enchant Shield - Intellect",quality=1,slot="Enchanting (325)"}
}}}
D.companion["black_morass"] = {location="Tanaris", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Cache of the Legion",level="70",lootByMode={["normal"]={
  {itemID=28249,name="Capacitus' Cloak of Calibration",quality=3,slot="Back",dropRate="21.16%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28250,name="Vestia's Pauldrons of Inner Grace",quality=3,slot="Shoulder, Cloth",dropRate="17.89%",armorKey="CLOTH"},
  {itemID=28252,name="Bloodfyre Robes of Annihilation",quality=3,slot="Chest, Cloth",dropRate="22.53%",armorKey="CLOTH"},
  {itemID=28251,name="Boots of the Glade-Keeper",quality=3,slot="Feet, Leather",dropRate="18.74%",armorKey="LEATHER"},
  {itemID=28248,name="Totem of the Void",quality=3,slot="Relic, Totem",dropRate="19.58%",armorKey="TOTEM"},
  {itemID=30436,name="Jagged Blue Crystal",quality=1,slot="Key",dropRate="100%"},
  {itemID=30437,name="Jagged Red Crystal",quality=1,slot="Key",dropRate="100%"}
},["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=28249,name="Capacitus' Cloak of Calibration",quality=3,slot="Back",dropRate="21.16%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28250,name="Vestia's Pauldrons of Inner Grace",quality=3,slot="Shoulder, Cloth",dropRate="17.89%",armorKey="CLOTH"},
  {itemID=28252,name="Bloodfyre Robes of Annihilation",quality=3,slot="Chest, Cloth",dropRate="22.53%",armorKey="CLOTH"},
  {itemID=28251,name="Boots of the Glade-Keeper",quality=3,slot="Feet, Leather",dropRate="18.74%",armorKey="LEATHER"},
  {itemID=28248,name="Totem of the Void",quality=3,slot="Relic, Totem",dropRate="19.58%",armorKey="TOTEM"},
  {itemID=30436,name="Jagged Blue Crystal",quality=1,slot="Key",dropRate="100%"},
  {itemID=30437,name="Jagged Red Crystal",quality=1,slot="Key",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Mechano-Lord Capacitus",npcID=19219,level="72",lootByMode={["normal"]={
  {itemID=28256,name="Thoriumweave Cloak",quality=3,slot="Back",dropRate="14.81%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28255,name="Lunar-Claw Pauldrons",quality=3,slot="Shoulder, Leather",dropRate="16.98%",armorKey="LEATHER"},
  {itemID=28254,name="Warp Engineer's Prismatic Chain",quality=3,slot="Neck",dropRate="16.81%"},
  {itemID=28257,name="Hammer of the Penitent",quality=3,slot="Main Hand, Mace",dropRate="14.36%",weaponKey="MACE_1H"},
  {itemID=28253,name="Plasma Rat's Hyper-Scythe",quality=3,slot="Polearm",dropRate="17.69%",weaponKey="POLEARM"},
  {itemID=35582,name="Schematic: Rocket Boots Xtreme Lite",quality=3,slot="Engineering (355)"}
},["heroic"]={
  {itemID=28256,name="Thoriumweave Cloak",quality=3,slot="Back",dropRate="14.81%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28255,name="Lunar-Claw Pauldrons",quality=3,slot="Shoulder, Leather",dropRate="16.98%",armorKey="LEATHER"},
  {itemID=28254,name="Warp Engineer's Prismatic Chain",quality=3,slot="Neck",dropRate="16.81%"},
  {itemID=28257,name="Hammer of the Penitent",quality=3,slot="Main Hand, Mace",dropRate="14.36%",weaponKey="MACE_1H"},
  {itemID=28253,name="Plasma Rat's Hyper-Scythe",quality=3,slot="Polearm",dropRate="17.69%",weaponKey="POLEARM"},
  {itemID=35582,name="Schematic: Rocket Boots Xtreme Lite",quality=3,slot="Engineering (355)"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30565,name="Assassin's Fire Opal",quality=4,slot="Gem",dropRate="18.72%"},
  {itemID=30566,name="Defender's Tanzanite",quality=4,slot="Gem",dropRate="8.87%"},
  {itemID=30564,name="Shining Fire Opal",quality=4,slot="Gem",dropRate="3.45%"}
}}}
bosses[#bosses + 1] = {name="Nethermancer Sepethrea",npcID=19221,level="72",lootByMode={["normal"]={
  {itemID=28262,name="Jade-Skull Breastplate",quality=3,slot="Chest, Plate",dropRate="15.37%",armorKey="PLATE"},
  {itemID=28259,name="Cosmic Lifeband",quality=3,slot="Ring",dropRate="18.06%"},
  {itemID=28260,name="Manual of the Nethermancer",quality=3,slot="Held in Off-Hand",dropRate="15.61%"},
  {itemID=28263,name="Stellaris",quality=3,slot="One-Hand, Axe",dropRate="15.58%",weaponKey="AXE_1H"},
  {itemID=28258,name="Nethershrike",quality=3,slot="Thrown",dropRate="15.88%",weaponKey="THROWN"},
  {itemID=22920,name="Recipe: Major Fire Protection Potion",quality=2,slot="Alchemy (360) Sunseeker Astromage"}
},["heroic"]={
  {itemID=28262,name="Jade-Skull Breastplate",quality=3,slot="Chest, Plate",dropRate="15.37%",armorKey="PLATE"},
  {itemID=28259,name="Cosmic Lifeband",quality=3,slot="Ring",dropRate="18.06%"},
  {itemID=28260,name="Manual of the Nethermancer",quality=3,slot="Held in Off-Hand",dropRate="15.61%"},
  {itemID=28263,name="Stellaris",quality=3,slot="One-Hand, Axe",dropRate="15.58%",weaponKey="AXE_1H"},
  {itemID=28258,name="Nethershrike",quality=3,slot="Thrown",dropRate="15.88%",weaponKey="THROWN"},
  {itemID=22920,name="Recipe: Major Fire Protection Potion",quality=2,slot="Alchemy (360) Sunseeker Astromage"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30565,name="Assassin's Fire Opal",quality=4,slot="Gem",dropRate="18.72%"},
  {itemID=30566,name="Defender's Tanzanite",quality=4,slot="Gem",dropRate="8.87%"},
  {itemID=30564,name="Shining Fire Opal",quality=4,slot="Gem",dropRate="3.45%"}
}}}
bosses[#bosses + 1] = {name="Pathaleon the Calculator",npcID=19220,level="72",lootByMode={["normal"]={
  {itemID=28269,name="Baba's Cloak of Arcanistry",quality=3,slot="Back",dropRate="11.78%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28266,name="Molten Earth Kilt",quality=3,slot="Legs, Mail",dropRate="12.26%",armorKey="MAIL"},
  {itemID=28265,name="Dath'Remar's Ring of Defense",quality=3,slot="Ring",dropRate="10.61%"},
  {itemID=28288,name="Abacus of Violent Odds",quality=3,slot="Trinket",dropRate="10.54%"},
  {itemID=27899,name="Mana Wrath",quality=3,slot="Main Hand, Sword",dropRate="11.38%",weaponKey="SWORD_1H"},
  {itemID=28267,name="Edge of the Cosmos",quality=3,slot="One-Hand, Sword",dropRate="11.13%",weaponKey="SWORD_1H"},
  {itemID=28286,name="Telescopic Sharprifle",quality=3,slot="Gun",dropRate="12.28%",weaponKey="GUN"},
  {itemID=21907,name="Pattern: Arcanoweave Robe",quality=2,slot="Tailoring (370)",dropRate="1.11%"},
  {itemID=31086,name="Bottom Shard of the Arcatraz Key",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=28278,name="Incanter's Cowl",quality=3,slot="Head, Cloth (D3)",dropRate="13.39%",armorKey="CLOTH"},
  {itemID=28202,name="Moonglade Robe",quality=3,slot="Chest, Leather (D3)",dropRate="11.92%",armorKey="LEATHER"},
  {itemID=28204,name="Tunic of Assassination",quality=3,slot="Chest, Leather (D3)",dropRate="12.44%",armorKey="LEATHER"},
  {itemID=28275,name="Beast Lord Helm",quality=3,slot="Head, Mail (D3)",dropRate="12.37%",armorKey="MAIL"},
  {itemID=28285,name="Helm of the Righteous",quality=3,slot="Head, Plate (D3)",dropRate="10.88%",armorKey="PLATE"}
},
["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token"},
  {itemID=29251,name="Boots of the Pious",quality=4,slot="Feet, Cloth",armorKey="CLOTH"},
  {itemID=32076,name="Handguards of the Steady",quality=4,slot="Hands, Mail",armorKey="MAIL"},
  {itemID=30533,name="Vanquisher's Legplates",quality=4,slot="Legs, Plate",armorKey="PLATE"},
  {itemID=29362,name="The Sun Eater",quality=4,slot="One-Hand, Sword",weaponKey="SWORD_1H"},
  {itemID=28269,name="Baba's Cloak of Arcanistry",quality=3,slot="Back",equipLoc="INVTYPE_CLOAK"},
  {itemID=28266,name="Molten Earth Kilt",quality=3,slot="Legs, Mail",armorKey="MAIL"},
  {itemID=28265,name="Dath'Remar's Ring of Defense",quality=3,slot="Ring"},
  {itemID=28288,name="Abacus of Violent Odds",quality=3,slot="Trinket"},
  {itemID=27899,name="Mana Wrath",quality=3,slot="Main Hand, Sword",weaponKey="SWORD_1H"},
  {itemID=28267,name="Edge of the Cosmos",quality=3,slot="One-Hand, Sword",weaponKey="SWORD_1H"},
  {itemID=28286,name="Telescopic Sharprifle",quality=3,slot="Gun",weaponKey="GUN"},
  {itemID=21907,name="Pattern: Arcanoweave Robe",quality=2,slot="Recipe"},
  {itemID=30565,name="Assassin's Fire Opal",quality=4,slot="Token"},
  {itemID=30566,name="Defender's Tanzanite",quality=4,slot="Token"},
  {itemID=30564,name="Shining Fire Opal",quality=4,slot="Token"},
  {itemID=28278,name="Incanter's Cowl",quality=3,slot="Head, Cloth",armorKey="CLOTH"},
  {itemID=28202,name="Moonglade Robe",quality=3,slot="Chest, Leather",armorKey="LEATHER"},
  {itemID=28204,name="Tunic of Assassination",quality=3,slot="Chest, Leather",armorKey="LEATHER"},
  {itemID=28275,name="Beast Lord Helm",quality=3,slot="Head, Mail",armorKey="MAIL"},
  {itemID=28285,name="Helm of the Righteous",quality=3,slot="Head, Plate",armorKey="PLATE"},
  {itemID=33860,name="Pathaleon's Projector",quality=1,slot="Quest Item"},
  {itemID=31086,name="Bottom Shard of the Arcatraz Key",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=24172,name="Design: Coronet of Verdant Flame",quality=4,slot="Jewelcrafting (370) Sunseeker Botanist",dropRate="0.27%"},
  {itemID=22920,name="Recipe: Major Fire Protection Potion",quality=2,slot="Alchemy (360) Sunseeker Astromage",dropRate="0.30%"},
  {itemID=21906,name="Pattern: Arcanoweave Boots",quality=2,slot="Tailoring (360) Sunseeker Astromage",dropRate="0.57%"},
  {itemID=30824,name="Overcharged Manacell",quality=1,slot="Quest Item"},
  {itemID=23606,name="Plans: Felsteel Leggings",quality=3,slot="Blacksmithing (360), Unchained Doombringer",dropRate="3.93%"},
  {itemID=22556,name="Formula: Enchant 2H Weapon - Major Agility",quality=2,slot="Enchanting (360) Eredar Deathbringer",dropRate="1.68%"},
  {itemID=29672,name="Pattern: Flame Armor Kit",quality=2,slot="Leatherworking (340) Gargantuan Abyssal",dropRate="1.84%"},
  {itemID=21905,name="Pattern: Arcanoweave Bracers",quality=2,slot="Tailoring (350) Arcatraz Sentinel",dropRate="1.21%"},
  {itemID=24488,name="Third Key Fragment",quality=1,slot="Quest Item",dropRate="100%"}
},["heroic"]={
  {itemID=24172,name="Design: Coronet of Verdant Flame",quality=4,slot="Jewelcrafting (370) Sunseeker Botanist",dropRate="0.27%"},
  {itemID=22920,name="Recipe: Major Fire Protection Potion",quality=2,slot="Alchemy (360) Sunseeker Astromage",dropRate="0.30%"},
  {itemID=21906,name="Pattern: Arcanoweave Boots",quality=2,slot="Tailoring (360) Sunseeker Astromage",dropRate="0.57%"},
  {itemID=30824,name="Overcharged Manacell",quality=1,slot="Quest Item"},
  {itemID=23606,name="Plans: Felsteel Leggings",quality=3,slot="Blacksmithing (360), Unchained Doombringer",dropRate="3.93%"},
  {itemID=22556,name="Formula: Enchant 2H Weapon - Major Agility",quality=2,slot="Enchanting (360) Eredar Deathbringer",dropRate="1.68%"},
  {itemID=29672,name="Pattern: Flame Armor Kit",quality=2,slot="Leatherworking (340) Gargantuan Abyssal",dropRate="1.84%"},
  {itemID=21905,name="Pattern: Arcanoweave Bracers",quality=2,slot="Tailoring (350) Arcatraz Sentinel",dropRate="1.21%"},
  {itemID=24488,name="Third Key Fragment",quality=1,slot="Quest Item",dropRate="100%"}
}}}
D.companion["mechanar"] = {location="Netherstorm", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Commander Sarannis",npcID=17976,level="73",lootByMode={["normal"]={
  {itemID=28301,name="Syrannis' Mystic Sheen",quality=3,slot="Back",dropRate="28.54%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28304,name="Prismatic Mittens of Mending",quality=3,slot="Hands, Cloth",dropRate="32.46%",armorKey="CLOTH"},
  {itemID=28306,name="Towering Mantle of the Hunt",quality=3,slot="Shoulder, Mail",dropRate="30.68%",armorKey="MAIL"},
  {itemID=28296,name="Libram of the Lightbringer",quality=3,slot="Relic, Libram",dropRate="34.10%",armorKey="LIBRAM"},
  {itemID=28311,name="Revenger",quality=3,slot="One-Hand, Sword",dropRate="26.25%",weaponKey="SWORD_1H"},
  {itemID=28769,name="The Keystone",quality=1,slot="Quest Item",dropRate="100%"}
},["heroic"]={
  {itemID=28301,name="Syrannis' Mystic Sheen",quality=3,slot="Back",dropRate="28.54%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28304,name="Prismatic Mittens of Mending",quality=3,slot="Hands, Cloth",dropRate="32.46%",armorKey="CLOTH"},
  {itemID=28306,name="Towering Mantle of the Hunt",quality=3,slot="Shoulder, Mail",dropRate="30.68%",armorKey="MAIL"},
  {itemID=28296,name="Libram of the Lightbringer",quality=3,slot="Relic, Libram",dropRate="34.10%",armorKey="LIBRAM"},
  {itemID=28311,name="Revenger",quality=3,slot="One-Hand, Sword",dropRate="26.25%",weaponKey="SWORD_1H"},
  {itemID=28769,name="The Keystone",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30574,name="Brutal Tanzanite",quality=4,slot="Gem",dropRate="8.00%"},
  {itemID=30572,name="Imperial Tanzanite",quality=4,slot="Gem",dropRate="8.00%"},
  {itemID=30573,name="Mysterious Fire Opal",quality=4,slot="Gem",dropRate="8.00%"}
}}}
bosses[#bosses + 1] = {name="High Botanist Freywinn",npcID=17975,level="72",lootByMode={["normal"]={
  {itemID=28317,name="Energis Armwraps",quality=3,slot="Hands, Cloth",dropRate="17.60%",armorKey="CLOTH"},
  {itemID=28318,name="Obsidian Clodstompers",quality=3,slot="Feet, Plate",dropRate="16.48%",armorKey="PLATE"},
  {itemID=28321,name="Enchanted Thorium Torque",quality=3,slot="Neck",dropRate="18.09%"},
  {itemID=28315,name="Stormreaver Warblades",quality=3,slot="Off Hand, Fist Weapon",dropRate="16.75%",weaponKey="FIST"},
  {itemID=28316,name="Aegis of the Sunbird",quality=3,slot="Shield",dropRate="14.60%",armorKey="SHIELD"},
  {itemID=23617,name="Plans: Earthpeace Breastplate",quality=3,slot="Blacksmithing (370)",dropRate="1.07%"},
  {itemID=31744,name="Botanist's Field Guide",quality=1,slot="Quest Item",dropRate="100%"}
},["heroic"]={
  {itemID=28317,name="Energis Armwraps",quality=3,slot="Hands, Cloth",dropRate="17.60%",armorKey="CLOTH"},
  {itemID=28318,name="Obsidian Clodstompers",quality=3,slot="Feet, Plate",dropRate="16.48%",armorKey="PLATE"},
  {itemID=28321,name="Enchanted Thorium Torque",quality=3,slot="Neck",dropRate="18.09%"},
  {itemID=28315,name="Stormreaver Warblades",quality=3,slot="Off Hand, Fist Weapon",dropRate="16.75%",weaponKey="FIST"},
  {itemID=28316,name="Aegis of the Sunbird",quality=3,slot="Shield",dropRate="14.60%",armorKey="SHIELD"},
  {itemID=23617,name="Plans: Earthpeace Breastplate",quality=3,slot="Blacksmithing (370)",dropRate="1.07%"},
  {itemID=31744,name="Botanist's Field Guide",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30574,name="Brutal Tanzanite",quality=4,slot="Gem",dropRate="8.00%"},
  {itemID=30572,name="Imperial Tanzanite",quality=4,slot="Gem",dropRate="8.00%"},
  {itemID=30573,name="Mysterious Fire Opal",quality=4,slot="Gem",dropRate="8.00%"}
}}}
bosses[#bosses + 1] = {name="Thorngrin the Tender",npcID=17978,level="73",lootByMode={["normal"]={
  {itemID=24310,name="Pattern: Battlecast Pants",quality=4,slot="Tailoring (375)",dropRate="0.44%"},
  {itemID=28324,name="Gauntlets of Cruel Intention",quality=3,slot="Hands, Plate",dropRate="15.56%",armorKey="PLATE"},
  {itemID=28327,name="Arcane Netherband",quality=3,slot="Ring",dropRate="17.77%"},
  {itemID=28323,name="Ring of Umbral Doom",quality=3,slot="Ring",dropRate="16.25%"},
  {itemID=28322,name="Runed Dagger of Solace",quality=3,slot="Main Hand, Dagger",dropRate="18.16%",weaponKey="DAGGER"},
  {itemID=28325,name="Dreamer's Dragonstaff",quality=3,slot="Staff",dropRate="15.46%",weaponKey="STAFF"}
},["heroic"]={
  {itemID=24310,name="Pattern: Battlecast Pants",quality=4,slot="Tailoring (375)",dropRate="0.44%"},
  {itemID=28324,name="Gauntlets of Cruel Intention",quality=3,slot="Hands, Plate",dropRate="15.56%",armorKey="PLATE"},
  {itemID=28327,name="Arcane Netherband",quality=3,slot="Ring",dropRate="17.77%"},
  {itemID=28323,name="Ring of Umbral Doom",quality=3,slot="Ring",dropRate="16.25%"},
  {itemID=28322,name="Runed Dagger of Solace",quality=3,slot="Main Hand, Dagger",dropRate="18.16%",weaponKey="DAGGER"},
  {itemID=28325,name="Dreamer's Dragonstaff",quality=3,slot="Staff",dropRate="15.46%",weaponKey="STAFF"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30574,name="Brutal Tanzanite",quality=4,slot="Gem",dropRate="8.00%"},
  {itemID=30572,name="Imperial Tanzanite",quality=4,slot="Gem",dropRate="8.00%"},
  {itemID=30573,name="Mysterious Fire Opal",quality=4,slot="Gem",dropRate="8.00%"}
}}}
bosses[#bosses + 1] = {name="Laj",npcID=17980,level="72",lootByMode={["normal"]={
  {itemID=27739,name="Spaulders of the Righteous",quality=3,slot="Shoulder, Plate (D3)",dropRate="18.13%",armorKey="PLATE"},
  {itemID=28328,name="Mithril-Bark Cloak",quality=3,slot="Back",dropRate="20.88%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28338,name="Devil-Stitched Leggings",quality=3,slot="Legs, Cloth",dropRate="18.71%",armorKey="CLOTH"},
  {itemID=28340,name="Mantle of Autumn",quality=3,slot="Shoulder, Leather",dropRate="17.19%",armorKey="LEATHER"},
  {itemID=28339,name="Boots of the Shifting Sands",quality=3,slot="Feet, Leather",dropRate="19.07%",armorKey="LEATHER"}
},["heroic"]={
  {itemID=27739,name="Spaulders of the Righteous",quality=3,slot="Shoulder, Plate (D3)",dropRate="18.13%",armorKey="PLATE"},
  {itemID=28328,name="Mithril-Bark Cloak",quality=3,slot="Back",dropRate="20.88%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28338,name="Devil-Stitched Leggings",quality=3,slot="Legs, Cloth",dropRate="18.71%",armorKey="CLOTH"},
  {itemID=28340,name="Mantle of Autumn",quality=3,slot="Shoulder, Leather",dropRate="17.19%",armorKey="LEATHER"},
  {itemID=28339,name="Boots of the Shifting Sands",quality=3,slot="Feet, Leather",dropRate="19.07%",armorKey="LEATHER"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30574,name="Brutal Tanzanite",quality=4,slot="Gem",dropRate="8.00%"},
  {itemID=30572,name="Imperial Tanzanite",quality=4,slot="Gem",dropRate="8.00%"},
  {itemID=30573,name="Mysterious Fire Opal",quality=4,slot="Gem",dropRate="8.00%"}
}}}
bosses[#bosses + 1] = {name="Warp Splinter",npcID=17977,level="72",lootByMode={["normal"]={
  {itemID=24311,name="Pattern: Whitemend Hood",quality=4,slot="Tailoring (375)",dropRate="0.30%"},
  {itemID=28371,name="Netherfury Cape",quality=3,slot="Back",dropRate="13.52%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28342,name="Warp Infused Drape",quality=3,slot="Chest, Cloth",dropRate="10.27%",armorKey="CLOTH"},
  {itemID=28347,name="Warpscale Leggings",quality=3,slot="Legs, Leather",dropRate="11.74%",armorKey="LEATHER"},
  {itemID=28343,name="Jagged Bark Pendant",quality=3,slot="Neck",dropRate="12.34%"},
  {itemID=28370,name="Bangle of Endless Blessings",quality=3,slot="Trinket",dropRate="12.38%"},
  {itemID=28345,name="Warp Splinter's Thorn",quality=3,slot="One-Hand, Dagger",dropRate="10.37%",weaponKey="DAGGER"},
  {itemID=28367,name="Greatsword of Forlorn Visions",quality=3,slot="Two-Hand, Sword",dropRate="11.64%",weaponKey="SWORD_2H"},
  {itemID=28341,name="Warpstaff of Arcanum",quality=3,slot="Staff",dropRate="10.47%",weaponKey="STAFF"},
  {itemID=31085,name="Top Shard of the Arcatraz Key",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=28229,name="Incanter's Robe",quality=3,slot="Chest, Cloth (D3)",dropRate="8.42%",armorKey="CLOTH"},
  {itemID=28348,name="Moonglade Cowl",quality=3,slot="Head, Leather (D3)",dropRate="11.17%",armorKey="LEATHER"},
  {itemID=28349,name="Tidefury Helm",quality=3,slot="Head, Mail (D3)",dropRate="13.85%",armorKey="MAIL"},
  {itemID=28228,name="Beast Lord Curiass",quality=3,slot="Chest, Mail (D3)",dropRate="9.59%",armorKey="MAIL"},
  {itemID=28350,name="Warhelm of the Bold",quality=3,slot="Head, Plate (D3)",dropRate="8.96%",armorKey="PLATE"}
},
["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token"},
  {itemID=29258,name="Boots of Ethereal Manipulation",quality=4,slot="Feet, Cloth",armorKey="CLOTH"},
  {itemID=29262,name="Boots of the Endless Hunt",quality=4,slot="Feet, Mail",armorKey="MAIL"},
  {itemID=32072,name="Gauntlets of Dissension",quality=4,slot="Hands, Plate",armorKey="PLATE"},
  {itemID=29359,name="Feral Staff of Lashing",quality=4,slot="Staff",weaponKey="STAFF"},
  {itemID=24311,name="Pattern: Whitemend Hood",quality=4,slot="Recipe"},
  {itemID=28371,name="Netherfury Cape",quality=3,slot="Back",equipLoc="INVTYPE_CLOAK"},
  {itemID=28342,name="Warp Infused Drape",quality=3,slot="Chest, Cloth",armorKey="CLOTH"},
  {itemID=28347,name="Warpscale Leggings",quality=3,slot="Legs, Leather",armorKey="LEATHER"},
  {itemID=28343,name="Jagged Bark Pendant",quality=3,slot="Neck"},
  {itemID=28370,name="Bangle of Endless Blessings",quality=3,slot="Trinket"},
  {itemID=28345,name="Warp Splinter's Thorn",quality=3,slot="One-Hand, Dagger",weaponKey="DAGGER"},
  {itemID=28367,name="Greatsword of Forlorn Visions",quality=3,slot="Two-Hand, Sword",weaponKey="SWORD_2H"},
  {itemID=28341,name="Warpstaff of Arcanum",quality=3,slot="Staff",weaponKey="STAFF"},
  {itemID=30574,name="Brutal Tanzanite",quality=4,slot="Token"},
  {itemID=30572,name="Imperial Tanzanite",quality=4,slot="Token"},
  {itemID=30573,name="Mysterious Fire Opal",quality=4,slot="Token"},
  {itemID=28229,name="Incanter's Robe",quality=3,slot="Chest, Cloth",armorKey="CLOTH"},
  {itemID=28348,name="Moonglade Cowl",quality=3,slot="Head, Leather",armorKey="LEATHER"},
  {itemID=28349,name="Tidefury Helm",quality=3,slot="Head, Mail",armorKey="MAIL"},
  {itemID=28228,name="Beast Lord Cuirass",quality=3,slot="Chest, Mail",armorKey="MAIL"},
  {itemID=28350,name="Warhelm of the Bold",quality=3,slot="Head, Plate",armorKey="PLATE"},
  {itemID=31085,name="Top Shard of the Arcatraz Key",quality=1,slot="Quest Item"},
  {itemID=33859,name="Warp Splinter Clipping",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=24172,name="Design: Coronet of Verdant Flame",quality=4,slot="Jewelcrafting (370) Sunseeker Botanist",dropRate="0.27%"},
  {itemID=22920,name="Recipe: Major Fire Protection Potion",quality=2,slot="Alchemy (360) Sunseeker Astromage",dropRate="0.30%"},
  {itemID=21906,name="Pattern: Arcanoweave Boots",quality=2,slot="Tailoring (360) Sunseeker Astromage",dropRate="0.57%"},
  {itemID=30824,name="Overcharged Manacell",quality=1,slot="Quest Item"},
  {itemID=23606,name="Plans: Felsteel Leggings",quality=3,slot="Blacksmithing (360), Unchained Doombringer",dropRate="3.93%"},
  {itemID=22556,name="Formula: Enchant 2H Weapon - Major Agility",quality=2,slot="Enchanting (360) Eredar Deathbringer",dropRate="1.68%"},
  {itemID=29672,name="Pattern: Flame Armor Kit",quality=2,slot="Leatherworking (340) Gargantuan Abyssal",dropRate="1.84%"},
  {itemID=21905,name="Pattern: Arcanoweave Bracers",quality=2,slot="Tailoring (350) Arcatraz Sentinel",dropRate="1.21%"},
  {itemID=24488,name="Third Key Fragment",quality=1,slot="Quest Item",dropRate="100%"}
},["heroic"]={
  {itemID=24172,name="Design: Coronet of Verdant Flame",quality=4,slot="Jewelcrafting (370) Sunseeker Botanist",dropRate="0.27%"},
  {itemID=22920,name="Recipe: Major Fire Protection Potion",quality=2,slot="Alchemy (360) Sunseeker Astromage",dropRate="0.30%"},
  {itemID=21906,name="Pattern: Arcanoweave Boots",quality=2,slot="Tailoring (360) Sunseeker Astromage",dropRate="0.57%"},
  {itemID=30824,name="Overcharged Manacell",quality=1,slot="Quest Item"},
  {itemID=23606,name="Plans: Felsteel Leggings",quality=3,slot="Blacksmithing (360), Unchained Doombringer",dropRate="3.93%"},
  {itemID=22556,name="Formula: Enchant 2H Weapon - Major Agility",quality=2,slot="Enchanting (360) Eredar Deathbringer",dropRate="1.68%"},
  {itemID=29672,name="Pattern: Flame Armor Kit",quality=2,slot="Leatherworking (340) Gargantuan Abyssal",dropRate="1.84%"},
  {itemID=21905,name="Pattern: Arcanoweave Bracers",quality=2,slot="Tailoring (350) Arcatraz Sentinel",dropRate="1.21%"},
  {itemID=24488,name="Third Key Fragment",quality=1,slot="Quest Item",dropRate="100%"}
}}}
D.companion["botanica"] = {location="Netherstorm", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Zereketh the Unbound",npcID=20870,level="72",lootByMode={["normal"]={
  {itemID=28373,name="Cloak of Scintillating Auras",quality=3,slot="Back",dropRate="17.13%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28374,name="Mana-Sphere Shoulderguards",quality=3,slot="Shoulder, Cloth",dropRate="20.35%",armorKey="CLOTH"},
  {itemID=28384,name="Outland Striders",quality=3,slot="Feet, Mail",dropRate="19.52%",armorKey="MAIL"},
  {itemID=28375,name="Rubium War-Girdle",quality=3,slot="Waist, Plate",dropRate="14.38%",armorKey="PLATE"},
  {itemID=28372,name="Idol of Feral Shadows",quality=3,slot="Relic, Idol",dropRate="15.80%",armorKey="IDOL"}
},["heroic"]={
  {itemID=28373,name="Cloak of Scintillating Auras",quality=3,slot="Back",dropRate="17.13%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28374,name="Mana-Sphere Shoulderguards",quality=3,slot="Shoulder, Cloth",dropRate="20.35%",armorKey="CLOTH"},
  {itemID=28384,name="Outland Striders",quality=3,slot="Feet, Mail",dropRate="19.52%",armorKey="MAIL"},
  {itemID=28375,name="Rubium War-Girdle",quality=3,slot="Waist, Plate",dropRate="14.38%",armorKey="PLATE"},
  {itemID=28372,name="Idol of Feral Shadows",quality=3,slot="Relic, Idol",dropRate="15.80%",armorKey="IDOL"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30582,name="Deadly Fire Opal",quality=4,slot="Gem",dropRate="0.18%"},
  {itemID=30575,name="Nimble Fire Opal",quality=4,slot="Gem",dropRate="0.18%"},
  {itemID=30581,name="Durable Fire Opal",quality=4,slot="Gem",dropRate="0.18%"}
}}}
bosses[#bosses + 1] = {name="Wrath-Scryer Soccothrates",npcID=20886,level="72",lootByMode={["normal"]={
  {itemID=28396,name="Gloves of the Unbound",quality=3,slot="Hands, Leather",dropRate="17.80%",armorKey="LEATHER"},
  {itemID=28398,name="The Sleeper's Cord",quality=3,slot="Waist, Leather",dropRate="16.29%",armorKey="LEATHER"},
  {itemID=28394,name="Ryngo's Band of Ingenuity",quality=3,slot="Ring",dropRate="16.81%"},
  {itemID=28393,name="Warmaul of Infused Light",quality=3,slot="Two-Hand, Mace",dropRate="16.14%",weaponKey="MACE_2H"},
  {itemID=28397,name="Emberhawk Crossbow",quality=3,slot="Crossbow",dropRate="17.65%",weaponKey="CROSSBOW"}
},["heroic"]={
  {itemID=28396,name="Gloves of the Unbound",quality=3,slot="Hands, Leather",dropRate="17.80%",armorKey="LEATHER"},
  {itemID=28398,name="The Sleeper's Cord",quality=3,slot="Waist, Leather",dropRate="16.29%",armorKey="LEATHER"},
  {itemID=28394,name="Ryngo's Band of Ingenuity",quality=3,slot="Ring",dropRate="16.81%"},
  {itemID=28393,name="Warmaul of Infused Light",quality=3,slot="Two-Hand, Mace",dropRate="16.14%",weaponKey="MACE_2H"},
  {itemID=28397,name="Emberhawk Crossbow",quality=3,slot="Crossbow",dropRate="17.65%",weaponKey="CROSSBOW"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30582,name="Deadly Fire Opal",quality=4,slot="Gem",dropRate="0.18%"},
  {itemID=30575,name="Nimble Fire Opal",quality=4,slot="Gem",dropRate="0.18%"},
  {itemID=30581,name="Durable Fire Opal",quality=4,slot="Gem",dropRate="0.18%"}
}}}
bosses[#bosses + 1] = {name="Dalliah the Doomsayer",npcID=20885,level="72",lootByMode={["normal"]={
  {itemID=24308,name="Pattern: Whitemend Pants",quality=4,slot="Tailoring (375)",dropRate="0.29%"},
  {itemID=28391,name="Worldfire Chestguard",quality=3,slot="Chest, Mail",dropRate="18.57%",armorKey="MAIL"},
  {itemID=28390,name="Thatia's Self-Correcting Gauntlets",quality=3,slot="Hands, Plate",dropRate="14.80%",armorKey="PLATE"},
  {itemID=28387,name="Lamp of Peaceful Repose",quality=3,slot="Held in Off-Hand",dropRate="15.92%"},
  {itemID=28392,name="Reflex Blades",quality=3,slot="Main Hand, Fist Weapon",dropRate="18.37%",weaponKey="FIST"},
  {itemID=28386,name="Nether Core's Control Rod",quality=3,slot="Wand",dropRate="15.29%",weaponKey="WAND"}
},["heroic"]={
  {itemID=24308,name="Pattern: Whitemend Pants",quality=4,slot="Tailoring (375)",dropRate="0.29%"},
  {itemID=28391,name="Worldfire Chestguard",quality=3,slot="Chest, Mail",dropRate="18.57%",armorKey="MAIL"},
  {itemID=28390,name="Thatia's Self-Correcting Gauntlets",quality=3,slot="Hands, Plate",dropRate="14.80%",armorKey="PLATE"},
  {itemID=28387,name="Lamp of Peaceful Repose",quality=3,slot="Held in Off-Hand",dropRate="15.92%"},
  {itemID=28392,name="Reflex Blades",quality=3,slot="Main Hand, Fist Weapon",dropRate="18.37%",weaponKey="FIST"},
  {itemID=28386,name="Nether Core's Control Rod",quality=3,slot="Wand",dropRate="15.29%",weaponKey="WAND"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30582,name="Deadly Fire Opal",quality=4,slot="Gem",dropRate="0.18%"},
  {itemID=30575,name="Nimble Fire Opal",quality=4,slot="Gem",dropRate="0.18%"},
  {itemID=30581,name="Durable Fire Opal",quality=4,slot="Gem",dropRate="0.18%"}
}}}
bosses[#bosses + 1] = {name="Harbinger Skyriss",npcID=20912,level="72",lootByMode={["normal"]={
  {itemID=28415,name="Hood of Oblivion",quality=3,slot="Head, Cloth (D3)",dropRate="12.23%",armorKey="CLOTH"},
  {itemID=28413,name="Hallowed Crown",quality=3,slot="Head, Cloth (D3)",dropRate="12.17%",armorKey="CLOTH"},
  {itemID=28414,name="Helm of Assassination",quality=3,slot="Head, Leather (D3)",dropRate="11.25%",armorKey="LEATHER"},
  {itemID=28231,name="Tidefury Chestpiece",quality=3,slot="Chest, Mail (D3)",dropRate="14.98%",armorKey="MAIL"},
  {itemID=28403,name="Doomplate Chestguard",quality=3,slot="Chest, Plate (D3)",dropRate="13.15%",armorKey="PLATE"},
  {itemID=28205,name="Breastplate of the Bold",quality=3,slot="Chest, Plate (D3)",dropRate="11.19%",armorKey="PLATE"},
  {itemID=28406,name="Sigil-Laced Boots",quality=3,slot="Feet, Cloth",dropRate="12.23%",armorKey="CLOTH"},
  {itemID=28419,name="Choker of Fluid Thought",quality=3,slot="Neck",dropRate="14.92%"},
  {itemID=28407,name="Elementium Band of the Sentry",quality=3,slot="Ring",dropRate="10.70%"},
  {itemID=28418,name="Shiffar's Nexus-Horn",quality=3,slot="Trinket",dropRate="12.23%"},
  {itemID=28412,name="Lamp of Peaceful Radiance",quality=3,slot="Held in Off-Hand",dropRate="13.15%"},
  {itemID=28416,name="Hungering Spineripper",quality=3,slot="One-Hand, Dagger",dropRate="12.35%",weaponKey="DAGGER"}
},["heroic"]={
  {itemID=28415,name="Hood of Oblivion",quality=3,slot="Head, Cloth (D3)",dropRate="12.23%",armorKey="CLOTH"},
  {itemID=28413,name="Hallowed Crown",quality=3,slot="Head, Cloth (D3)",dropRate="12.17%",armorKey="CLOTH"},
  {itemID=28414,name="Helm of Assassination",quality=3,slot="Head, Leather (D3)",dropRate="11.25%",armorKey="LEATHER"},
  {itemID=28231,name="Tidefury Chestpiece",quality=3,slot="Chest, Mail (D3)",dropRate="14.98%",armorKey="MAIL"},
  {itemID=28403,name="Doomplate Chestguard",quality=3,slot="Chest, Plate (D3)",dropRate="13.15%",armorKey="PLATE"},
  {itemID=28205,name="Breastplate of the Bold",quality=3,slot="Chest, Plate (D3)",dropRate="11.19%",armorKey="PLATE"},
  {itemID=28406,name="Sigil-Laced Boots",quality=3,slot="Feet, Cloth",dropRate="12.23%",armorKey="CLOTH"},
  {itemID=28419,name="Choker of Fluid Thought",quality=3,slot="Neck",dropRate="14.92%"},
  {itemID=28407,name="Elementium Band of the Sentry",quality=3,slot="Ring",dropRate="10.70%"},
  {itemID=28418,name="Shiffar's Nexus-Horn",quality=3,slot="Trinket",dropRate="12.23%"},
  {itemID=28412,name="Lamp of Peaceful Radiance",quality=3,slot="Held in Off-Hand",dropRate="13.15%"},
  {itemID=28416,name="Hungering Spineripper",quality=3,slot="One-Hand, Dagger",dropRate="12.35%",weaponKey="DAGGER"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30582,name="Deadly Fire Opal",quality=4,slot="Gem",dropRate="0.18%"},
  {itemID=30575,name="Nimble Fire Opal",quality=4,slot="Gem",dropRate="0.18%"},
  {itemID=30581,name="Durable Fire Opal",quality=4,slot="Gem",dropRate="0.18%"},
  {itemID=29241,name="Belt of Depravity",quality=4,slot="Waist, Cloth",dropRate="8.47%",armorKey="CLOTH"},
  {itemID=29248,name="Shadowstep Striders",quality=4,slot="Feet, Leather",dropRate="0.61%",armorKey="LEATHER"},
  {itemID=29252,name="Bracers of Dignity",quality=4,slot="Wrist, Plate",dropRate="3.03%",armorKey="PLATE"},
  {itemID=29360,name="Vileblade of the Betrayer",quality=4,slot="One-Hand, Dagger",dropRate="0.18%",weaponKey="DAGGER"},
  {itemID=33861,name="The Scroll of Skyriss",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=24172,name="Design: Coronet of Verdant Flame",quality=4,slot="Jewelcrafting (370) Sunseeker Botanist",dropRate="0.27%"},
  {itemID=22920,name="Recipe: Major Fire Protection Potion",quality=2,slot="Alchemy (360) Sunseeker Astromage",dropRate="0.30%"},
  {itemID=21906,name="Pattern: Arcanoweave Boots",quality=2,slot="Tailoring (360) Sunseeker Astromage",dropRate="0.57%"},
  {itemID=30824,name="Overcharged Manacell",quality=1,slot="Quest Item"},
  {itemID=23606,name="Plans: Felsteel Leggings",quality=3,slot="Blacksmithing (360), Unchained Doombringer",dropRate="3.93%"},
  {itemID=22556,name="Formula: Enchant 2H Weapon - Major Agility",quality=2,slot="Enchanting (360) Eredar Deathbringer",dropRate="1.68%"},
  {itemID=29672,name="Pattern: Flame Armor Kit",quality=2,slot="Leatherworking (340) Gargantuan Abyssal",dropRate="1.84%"},
  {itemID=21905,name="Pattern: Arcanoweave Bracers",quality=2,slot="Tailoring (350) Arcatraz Sentinel",dropRate="1.21%"},
  {itemID=24488,name="Third Key Fragment",quality=1,slot="Quest Item",dropRate="100%"}
},["heroic"]={
  {itemID=24172,name="Design: Coronet of Verdant Flame",quality=4,slot="Jewelcrafting (370) Sunseeker Botanist",dropRate="0.27%"},
  {itemID=22920,name="Recipe: Major Fire Protection Potion",quality=2,slot="Alchemy (360) Sunseeker Astromage",dropRate="0.30%"},
  {itemID=21906,name="Pattern: Arcanoweave Boots",quality=2,slot="Tailoring (360) Sunseeker Astromage",dropRate="0.57%"},
  {itemID=30824,name="Overcharged Manacell",quality=1,slot="Quest Item"},
  {itemID=23606,name="Plans: Felsteel Leggings",quality=3,slot="Blacksmithing (360), Unchained Doombringer",dropRate="3.93%"},
  {itemID=22556,name="Formula: Enchant 2H Weapon - Major Agility",quality=2,slot="Enchanting (360) Eredar Deathbringer",dropRate="1.68%"},
  {itemID=29672,name="Pattern: Flame Armor Kit",quality=2,slot="Leatherworking (340) Gargantuan Abyssal",dropRate="1.84%"},
  {itemID=21905,name="Pattern: Arcanoweave Bracers",quality=2,slot="Tailoring (350) Arcatraz Sentinel",dropRate="1.21%"},
  {itemID=24488,name="Third Key Fragment",quality=1,slot="Quest Item",dropRate="100%"}
}}}
D.companion["arcatraz"] = {location="Netherstorm", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Selin Fireheart",npcID=24723,level="71",lootByMode={["normal"]={
  {itemID=34702,name="Cloak of Swift Mending",quality=3,slot="Back",dropRate="5%",equipLoc="INVTYPE_CLOAK"},
  {itemID=34697,name="Bindings of Raging Fire",quality=3,slot="Wrist, Cloth",dropRate="5%",armorKey="CLOTH"},
  {itemID=34701,name="Leggings of the Betrayed",quality=3,slot="Legs, Leather",dropRate="5%",armorKey="LEATHER"},
  {itemID=34698,name="Bracers of the Forest Stalker",quality=3,slot="Wrist, Mail",dropRate="5%",armorKey="MAIL"},
  {itemID=34700,name="Gauntlets of Divine Blessings",quality=3,slot="Hands, Plate",dropRate="5%",armorKey="PLATE"},
  {itemID=34699,name="Sun-forged Cleaver",quality=3,slot="One-Hand, Axe",dropRate="5%",weaponKey="AXE_1H"}
},["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=34602,name="Eversong Cuffs",quality=4,slot="Wrist, Leather",dropRate="20%",armorKey="LEATHER"},
  {itemID=34601,name="Shoulderplates of Everlasting Pain",quality=4,slot="Shoulder, Plate",dropRate="21%",armorKey="PLATE"},
  {itemID=34604,name="Jaded Crystal Dagger",quality=4,slot="Main Hand, Dagger",dropRate="21%",weaponKey="DAGGER"},
  {itemID=34603,name="Distracting Blades",quality=4,slot="Thrown",dropRate="21%",weaponKey="THROWN"},
  {itemID=35275,name="Orb of the Sin'dorei",quality=3,slot="Misc",dropRate="2%"}
}}}
bosses[#bosses + 1] = {name="Vexallus",npcID=24744,level="71",lootByMode={["normal"]={
  {itemID=34708,name="Cloak of the Coming Night",quality=3,slot="Back",dropRate="17%",equipLoc="INVTYPE_CLOAK"},
  {itemID=34705,name="Bracers of Divine Infusion",quality=3,slot="Wrist, Cloth",dropRate="5%",armorKey="CLOTH"},
  {itemID=34707,name="Boots of Resuscitation",quality=3,slot="Feet, Leather",dropRate="16%",armorKey="LEATHER"},
  {itemID=34704,name="Band of Arcane Alacrity",quality=3,slot="Ring",dropRate="18%"},
  {itemID=34706,name="Band of Determination",quality=3,slot="Ring",dropRate="5%"},
  {itemID=34703,name="Latro's Dancing Blade",quality=3,slot="One-Hand, Sword",dropRate="16%",weaponKey="SWORD_1H"}
},["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=34607,name="Fel-tinged Mantle",quality=4,slot="Shoulder, Cloth",dropRate="20%",armorKey="CLOTH"},
  {itemID=34605,name="Breastplate of Fierce Survival",quality=4,slot="Chest, Plate",dropRate="19%",armorKey="PLATE"},
  {itemID=34606,name="Edge of Oppression",quality=4,slot="One-Hand, Dagger",dropRate="20%",weaponKey="DAGGER"},
  {itemID=34608,name="Rod of the Blazing Light",quality=4,slot="Staff",dropRate="19%",weaponKey="STAFF"},
  {itemID=35275,name="Orb of the Sin'dorei",quality=3,slot="Misc",dropRate="2%"}
}}}
bosses[#bosses + 1] = {name="Priestess Delrissa",npcID=24560,level="70",lootByMode={["normal"]={
  {itemID=34792,name="Cloak of the Betrayed",quality=3,slot="Back",dropRate="17%",equipLoc="INVTYPE_CLOAK"},
  {itemID=34788,name="Duskhallow Mantle",quality=3,slot="Shoulder, Cloth",dropRate="5%",armorKey="CLOTH"},
  {itemID=34791,name="Gauntlets of the Tranquil Waves",quality=3,slot="Hands, Mail",dropRate="16%",armorKey="MAIL"},
  {itemID=34789,name="Bracers of Slaughter",quality=3,slot="Wrist, Plate",dropRate="17%",armorKey="PLATE"},
  {itemID=34790,name="Battle-mace of the High Priestess",quality=3,slot="Main Hand, Mace",dropRate="16%",weaponKey="MACE_1H"},
  {itemID=34783,name="Nightstrike",quality=3,slot="Thrown",dropRate="17%",weaponKey="THROWN"},
  {itemID=35756,name="Formula: Enchant Cloak - Steelweave",quality=3,slot="Enchanting (375)",dropRate="14%"}
},["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=34473,name="Commendation of Kael'thas",quality=4,slot="Trinket",dropRate="19%"},
  {itemID=34472,name="Shard of Contempt",quality=4,slot="Trinket",dropRate="19%"},
  {itemID=34470,name="Timbal's Focusing Crystal",quality=4,slot="Trinket",dropRate="19%"},
  {itemID=34471,name="Vial of the Sunwell",quality=4,slot="Trinket",dropRate="19%"},
  {itemID=35275,name="Orb of the Sin'dorei",quality=3,slot="Misc",dropRate="2%"}
}}}
bosses[#bosses + 1] = {name="Kael'thas Sunstrider",npcID=24664,level="72",lootByMode={["normal"]={
  {itemID=34810,name="Cloak of Blade Turning",quality=4,slot="Back",dropRate="5%",equipLoc="INVTYPE_CLOAK"},
  {itemID=34808,name="Gloves of Arcane Acuity",quality=4,slot="Hands, Cloth",dropRate="5%",armorKey="CLOTH"},
  {itemID=34809,name="Sunrage Treads",quality=4,slot="Feet, Leather",dropRate="15%",armorKey="LEATHER"},
  {itemID=34799,name="Hauberk of the War Bringer",quality=4,slot="Chest, Mail",dropRate="13%",armorKey="MAIL"},
  {itemID=34807,name="Sunstrider Warboots",quality=4,slot="Feet, Plate",dropRate="5%",armorKey="PLATE"},
  {itemID=34625,name="Kharmaa's Ring of Fate",quality=4,slot="Ring",dropRate="5%"},
  {itemID=34157,name="Head of Kael'thas",quality=1,slot="Quest Item",dropRate="56%"},
  {itemID=34793,name="Cord of Reconstruction",quality=3,slot="Waist, Cloth",dropRate="5%",armorKey="CLOTH"},
  {itemID=34796,name="Robes of Summer Flame",quality=3,slot="Chest, Leather",dropRate="5%",armorKey="LEATHER"},
  {itemID=34795,name="Helm of Sanctification",quality=3,slot="Head, Plate",dropRate="5%",armorKey="PLATE"},
  {itemID=34798,name="Band of Celerity",quality=3,slot="Ring",dropRate="5%"},
  {itemID=34794,name="Axe of Shattered Dreams",quality=3,slot="Two-Hand, Axe",dropRate="5%",weaponKey="AXE_2H"},
  {itemID=34797,name="Sun-infused Focus Staff",quality=3,slot="Staff",dropRate="14%",weaponKey="STAFF"},
  {itemID=35504,name="Phoenix Hatchling",quality=3,slot="Pet",dropRate="7%"}
},
["heroic"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token"},
  {itemID=34610,name="Scarlet Sin'dorei Robes",quality=4,slot="Chest, Cloth",armorKey="CLOTH"},
  {itemID=34613,name="Shoulderpads of the Silvermoon Retainer",quality=4,slot="Shoulder, Leather",armorKey="LEATHER"},
  {itemID=34614,name="Tunic of the Ranger Lord",quality=4,slot="Chest, Mail",armorKey="MAIL"},
  {itemID=34615,name="Netherforce Chestplate",quality=4,slot="Chest, Plate",armorKey="PLATE"},
  {itemID=34612,name="Greaves of the Penitent Knight",quality=4,slot="Feet, Plate",armorKey="PLATE"},
  {itemID=34160,name="The Signet Ring of Prince Kael'thas",quality=1,slot="Quest Item"},
  {itemID=34609,name="Quickening Blade of the Prince",quality=4,slot="One-Hand, Sword",weaponKey="SWORD_1H"},
  {itemID=34616,name="Breeching Comet",quality=4,slot="One-Hand, Axe",weaponKey="AXE_1H"},
  {itemID=34611,name="Cudgel of Consecration",quality=4,slot="Main Hand, Mace",weaponKey="MACE_1H"},
  {itemID=35513,name="Swift White Hawkstrider",quality=4,slot="Mount"},
  {itemID=35504,name="Phoenix Hatchling",quality=3,slot="Pet"}
}}}
D.companion["magisters_terrace"] = {location="Isle of Quel'Danas", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Attumen the Huntsman",npcID=15550,level="??",lootByMode={["normal"]={
  {itemID=28477,name="Harbinger Bands",quality=4,slot="Wrist, Cloth",dropRate="14.68%",armorKey="CLOTH"},
  {itemID=28507,name="Handwraps of Flowing Thought",quality=4,slot="Hands, Cloth",dropRate="12.44%",armorKey="CLOTH"},
  {itemID=28508,name="Gloves of Saintly Blessings",quality=4,slot="Hands, Cloth",dropRate="11.69%",armorKey="CLOTH"},
  {itemID=28453,name="Bracers of the White Stag",quality=4,slot="Wrist, Leather",dropRate="12.19%",armorKey="LEATHER"},
  {itemID=28506,name="Gloves of Dexterous Manipulation",quality=4,slot="Hands, Leather",dropRate="14.68%",armorKey="LEATHER"},
  {itemID=28503,name="Whirlwind Bracers",quality=4,slot="Wrist, Mail",dropRate="9.20%",armorKey="MAIL"},
  {itemID=28454,name="Stalker's War Bands",quality=4,slot="Wrist, Mail",dropRate="16.17%",armorKey="MAIL"},
  {itemID=28502,name="Vambraces of Courage",quality=4,slot="Wrist, Plate",dropRate="10.70%",armorKey="PLATE"},
  {itemID=28505,name="Gauntlets of Renewed Hope",quality=4,slot="Hands, Plate",dropRate="10.95%",armorKey="PLATE"},
  {itemID=28509,name="Worgen Claw Necklace",quality=4,slot="Neck",dropRate="17.16%"},
  {itemID=28510,name="Spectral Band of Innervation",quality=4,slot="Ring",dropRate="10.70%"},
  {itemID=28504,name="Steelhawk Crossbow",quality=4,slot="Crossbow",dropRate="12.44%",weaponKey="CROSSBOW"},
  {itemID=30480,name="Fiery Warhorse's Reins",quality=4,slot="Mount",dropRate="0.25%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=23809,name="Schematic: Stabilized Eternium Scope",quality=3,slot="Engineering (375)",dropRate="1.00%"}
}}}
bosses[#bosses + 1] = {name="Moroes",npcID=15687,level="??",lootByMode={["normal"]={
  {itemID=28529,name="Royal Cloak of Arathi Kings",quality=4,slot="Back",dropRate="15.91%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28570,name="Shadow-Cloak of Dalaran",quality=4,slot="Back",dropRate="12.18%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28565,name="Nethershard Girdle",quality=4,slot="Waist, Cloth",dropRate="14.08%",armorKey="CLOTH"},
  {itemID=28545,name="Edgewalker Longboots",quality=4,slot="Feet, Leather",dropRate="11.07%",armorKey="LEATHER"},
  {itemID=28567,name="Belt of Gale Force",quality=4,slot="Waist, Mail",dropRate="12.05%",armorKey="MAIL"},
  {itemID=28566,name="Crimson Girdle of the Indomitable",quality=4,slot="Waist, Plate",dropRate="10.81%",armorKey="PLATE"},
  {itemID=28569,name="Boots of Valiance",quality=4,slot="Feet, Plate",dropRate="11.33%",armorKey="PLATE"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=28530,name="Brooch of Unquenchable Fury",quality=4,slot="Neck",dropRate="12.25%"},
  {itemID=28528,name="Moroes' Lucky Pocket Watch",quality=4,slot="Trinket",dropRate="12.05%"},
  {itemID=28525,name="Signet of Unshakable Faith",quality=4,slot="Held in Off-Hand",dropRate="14.54%"},
  {itemID=28568,name="Idol of the Avian Heart",quality=4,slot="Relic, Idol",dropRate="14.08%",armorKey="IDOL"},
  {itemID=28524,name="Emerald Ripper",quality=4,slot="One-Hand, Dagger",dropRate="12.90%",weaponKey="DAGGER"},
  {itemID=22559,name="Formula: Enchant Weapon - Mongoose",quality=3,slot="Enchanting (375)",dropRate="1.05%"}
}}}
bosses[#bosses + 1] = {name="Maiden of Virtue",npcID=16457,level="??",lootByMode={["normal"]={
  {itemID=28511,name="Bands of Indwelling",quality=4,slot="Wrist, Cloth",dropRate="12.46%",armorKey="CLOTH"},
  {itemID=28515,name="Bands of Nefarious Deeds",quality=4,slot="Wrist, Cloth",dropRate="13.87%",armorKey="CLOTH"},
  {itemID=28517,name="Boots of Foretelling",quality=4,slot="Feet, Cloth",dropRate="16.96%",armorKey="CLOTH"},
  {itemID=28514,name="Bracers of Maliciousness",quality=4,slot="Wrist, Leather",dropRate="15.90%",armorKey="LEATHER"},
  {itemID=28521,name="Mitts of the Treemender",quality=4,slot="Hands, Leather",dropRate="13.16%",armorKey="LEATHER"},
  {itemID=28520,name="Gloves of Centering",quality=4,slot="Hands, Mail",dropRate="13.16%",armorKey="MAIL"},
  {itemID=28519,name="Gloves of Quickening",quality=4,slot="Hands, Mail",dropRate="14.22%",armorKey="MAIL"},
  {itemID=28512,name="Bracers of Justice",quality=4,slot="Wrist, Plate",dropRate="15%",armorKey="PLATE"},
  {itemID=28518,name="Iron Gauntlets of the Maiden",quality=4,slot="Hands, Plate",dropRate="12.63%",armorKey="PLATE"},
  {itemID=28516,name="Barbed Choker of Discipline",quality=4,slot="Neck",dropRate="11.48%"},
  {itemID=28523,name="Totem of Healing Rains",quality=4,slot="Relic, Totem",dropRate="14.58%",armorKey="TOTEM"},
  {itemID=28522,name="Shard of the Virtuous",quality=4,slot="Main Hand, Mace",dropRate="10.69%",weaponKey="MACE_1H"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Opera Event",npcID=17535,level="??",lootByMode={["normal"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=28594,name="Trial-FireTrousers",quality=4,slot="Legs, Cloth",dropRate="15.96%",armorKey="CLOTH"},
  {itemID=28591,name="Earthsoul Leggings",quality=4,slot="Legs, Leather",dropRate="12.45%",armorKey="LEATHER"},
  {itemID=28589,name="Beastmaw Pauldrons",quality=4,slot="Shoulder, Mail",dropRate="12.54%",armorKey="MAIL"},
  {itemID=28593,name="Eternium Greathelm",quality=4,slot="Head, Plate",dropRate="11.53%",armorKey="PLATE"},
  {itemID=28590,name="Ribbon of Sacrifice",quality=4,slot="Trinket",dropRate="18.41%"},
  {itemID=28592,name="Libram of Souls Redeemed",quality=4,slot="Relic, Libram",dropRate="8.38%",armorKey="LIBRAM"},
  {itemID=28586,name="Wicked Witch's Hat",quality=4,slot="Head, Cloth",dropRate="20.12%",armorKey="CLOTH"},
  {itemID=28585,name="Ruby Slippers",quality=4,slot="Feet, Cloth",dropRate="25.39%",armorKey="CLOTH"},
  {itemID=28587,name="Legacy",quality=4,slot="Two-Hand, Axe",dropRate="20.43%",weaponKey="AXE_2H"},
  {itemID=28588,name="Blue Diamond Witchwand",quality=4,slot="Wand",dropRate="17.96%",weaponKey="WAND"},
  {itemID=28578,name="Masquerade Gown",quality=4,slot="Chest, Cloth",dropRate="22.73%",armorKey="CLOTH"},
  {itemID=28579,name="Romulo's Poison Vial",quality=4,slot="Trinket",dropRate="29.54%"},
  {itemID=28572,name="Blade of the Unrequited",quality=4,slot="One-Hand, Dagger",dropRate="13.52%",weaponKey="DAGGER"},
  {itemID=28573,name="Despair",quality=4,slot="Two-Hand, Sword",dropRate="30.07%",weaponKey="SWORD_2H"},
  {itemID=28582,name="Red Riding Hood's Cloak",quality=4,slot="Back",dropRate="12.85%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28583,name="Big Bad Wolf's Head",quality=4,slot="Head, Mail",dropRate="16.37%",armorKey="MAIL"},
  {itemID=28584,name="Big Bad Wolf's Paw",quality=4,slot="Main Hand, Fist Weapon",dropRate="16.12%",weaponKey="FIST"},
  {itemID=28581,name="Wolfslayer Sniper Rifle",quality=4,slot="Gun",dropRate="22.42%",weaponKey="GUN"}
}}}
bosses[#bosses + 1] = {name="The Curator",npcID=15691,level="??",lootByMode={["normal"]={
  {itemID=28612,name="Pauldrons of the Solace-Giver",quality=4,slot="Shoulder, Cloth",dropRate="15.19%",armorKey="CLOTH"},
  {itemID=28647,name="Forest Wind Shoulderpads",quality=4,slot="Shoulder, Leather",dropRate="10.56%",armorKey="LEATHER"},
  {itemID=28631,name="Dragon-Quake Shoulderguards",quality=4,slot="Shoulder, Mail",dropRate="13.47%",armorKey="MAIL"},
  {itemID=28621,name="Wrynn Dynasty Greaves",quality=4,slot="Legs, Plate",dropRate="11.85%",armorKey="PLATE"},
  {itemID=28649,name="Garona's Signet Ring",quality=4,slot="Ring",dropRate="12.07%"},
  {itemID=28633,name="Staff of Infinite Mysteries",quality=4,slot="Staff",dropRate="12.28%",weaponKey="STAFF"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=29757,name="Gloves of the Fallen Champion",quality=4,slot="Tier 4 Token",dropRate="29.42%"},
  {itemID=29758,name="Gloves of the Fallen Defender",quality=4,slot="Tier 4 Token",dropRate="23.60%"},
  {itemID=29756,name="Gloves of the Fallen Hero",quality=4,slot="Tier 4 Token",dropRate="21.66%"}
}}}
bosses[#bosses + 1] = {name="Terestian Illhoof",npcID=15688,level="??",lootByMode={["normal"]={
  {itemID=28660,name="Gilded Thorium Cloak",quality=4,slot="Back",dropRate="14.63%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28653,name="Shadowvine Cloak of Infusion",quality=4,slot="Back",dropRate="10.45%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28652,name="Cincture of Will",quality=4,slot="Waist, Cloth",dropRate="10.75%",armorKey="CLOTH"},
  {itemID=28654,name="Malefic Girdle",quality=4,slot="Waist, Cloth",dropRate="11.04%",armorKey="CLOTH"},
  {itemID=28655,name="Cord of Nature's Sustenance",quality=4,slot="Waist, Leather",dropRate="14.93%",armorKey="LEATHER"},
  {itemID=28656,name="Girdle of the Prowler",quality=4,slot="Waist, Mail",dropRate="17.91%",armorKey="MAIL"},
  {itemID=28662,name="Breastplate of the Lightbinder",quality=4,slot="Chest, Plate",dropRate="17.31%",armorKey="PLATE"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=28661,name="Mender's Heart-Ring",quality=4,slot="Ring",dropRate="11.64%"},
  {itemID=28785,name="The Lightning Capacitor",quality=4,slot="Trinket",dropRate="10.75%"},
  {itemID=28657,name="Fool's Bane",quality=4,slot="One-Hand, Mace",dropRate="14.63%",weaponKey="MACE_1H"},
  {itemID=28658,name="Terestian's Stranglestaff",quality=4,slot="Staff",dropRate="7.46%",weaponKey="STAFF"},
  {itemID=28659,name="Xavian Stiletto",quality=4,slot="Thrown",dropRate="13.43%",weaponKey="THROWN"},
  {itemID=22561,name="Formula: Enchant Weapon - Soulfrost",quality=3,slot="Enchanting (375)",dropRate="0.30%"}
}}}
bosses[#bosses + 1] = {name="Shade of Aran",npcID=16524,level="??",lootByMode={["normal"]={
  {itemID=28672,name="Drape of the Dark Reavers",quality=4,slot="Back",dropRate="11.70%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28726,name="Mantle of the Mind Flayer",quality=4,slot="Shoulder, Cloth",dropRate="16.03%",armorKey="CLOTH"},
  {itemID=28670,name="Boots of the Infernal Coven",quality=4,slot="Feet, Cloth",dropRate="9.29%",armorKey="CLOTH"},
  {itemID=28663,name="Boots of the Incorrupt",quality=4,slot="Feet, Cloth",dropRate="12.72%",armorKey="CLOTH"},
  {itemID=28669,name="Rapscallion Boots",quality=4,slot="Feet, Leather",dropRate="11.32%",armorKey="LEATHER"},
  {itemID=28671,name="Steelspine Faceguard",quality=4,slot="Head, Mail",dropRate="12.21%",armorKey="MAIL"},
  {itemID=28666,name="Pauldrons of the Justice-Seeker",quality=4,slot="Shoulder, Plate",dropRate="11.58%",armorKey="PLATE"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=23933,name="Medivh's Journal",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=28674,name="Saberclaw Talisman",quality=4,slot="Neck",dropRate="11.20%"},
  {itemID=28675,name="Shermanar Great-Ring",quality=4,slot="Ring",dropRate="10.43%"},
  {itemID=28727,name="Pendant of the Violet Eye",quality=4,slot="Trinket",dropRate="15.39%"},
  {itemID=28728,name="Aran's Soothing Sapphire",quality=4,slot="Held in Off-Hand",dropRate="12.72%"},
  {itemID=28673,name="Tirisfal Wand of Ascendancy",quality=4,slot="Wand",dropRate="7.25%",weaponKey="WAND"},
  {itemID=22560,name="Formula: Enchant Weapon - Sunfire",quality=3,slot="Enchanting (375)",dropRate="0.76%"}
}}}
bosses[#bosses + 1] = {name="Netherspite",npcID=15689,level="??",lootByMode={["normal"]={
  {itemID=28744,name="Uni-Mind Headdress",quality=4,slot="Head, Cloth",dropRate="12.91%",armorKey="CLOTH"},
  {itemID=28742,name="Pantaloons of Repentence",quality=4,slot="Legs, Cloth",dropRate="10.99%",armorKey="CLOTH"},
  {itemID=28732,name="Cowl of Defiance",quality=4,slot="Head, Leather",dropRate="17.31%",armorKey="LEATHER"},
  {itemID=28741,name="Skulker's Greaves",quality=4,slot="Legs, Leather",dropRate="15.38%",armorKey="LEATHER"},
  {itemID=28735,name="Earthblood Chestguard",quality=4,slot="Chest, Mail",dropRate="15.93%",armorKey="MAIL"},
  {itemID=28740,name="Rip-Flayer Leggings",quality=4,slot="Legs, Mail",dropRate="10.16%",armorKey="MAIL"},
  {itemID=28743,name="Mantle of Abrahmis",quality=4,slot="Shoulder, Plate",dropRate="9.34%",armorKey="PLATE"},
  {itemID=28733,name="Girdle of Truth",quality=4,slot="Waist, Plate",dropRate="10.44%",armorKey="PLATE"},
  {itemID=28731,name="Shining Chain of the Afterworld",quality=4,slot="Neck",dropRate="15.11%"},
  {itemID=28730,name="Mithril Band of the Unscarred",quality=4,slot="Ring",dropRate="10.99%"},
  {itemID=28734,name="Jewel of Infinite Possibilities",quality=4,slot="Held in Off-Hand",dropRate="11.64%"},
  {itemID=28729,name="Spiteblade",quality=4,slot="One-Hand, Sword",dropRate="6.32%",weaponKey="SWORD_1H"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Nightbane",npcID=17225,level="??",lootByMode={["normal"]={
  {itemID=28602,name="Robe of the Elder Scribes",quality=4,slot="Chest, Cloth",dropRate="17.38%",armorKey="CLOTH"},
  {itemID=28600,name="Stonebough Jerkin",quality=4,slot="Chest, Leather",dropRate="13.33%",armorKey="LEATHER"},
  {itemID=28601,name="Chestguard of the Conniver",quality=4,slot="Chest, Leather",dropRate="10.24%",armorKey="LEATHER"},
  {itemID=28599,name="Scaled Breastplate of Carnage",quality=4,slot="Chest, Mail",dropRate="11.67%",armorKey="MAIL"},
  {itemID=28610,name="Ferocious Swift-Kickers",quality=4,slot="Feet, Mail",dropRate="15.71%",armorKey="MAIL"},
  {itemID=28597,name="Panzar'Thar Breastplate",quality=4,slot="Chest, Plate",dropRate="10.00%",armorKey="PLATE"},
  {itemID=28608,name="Ironstriders of Urgency",quality=4,slot="Feet, Plate",dropRate="9.05%",armorKey="PLATE"},
  {itemID=31751,name="Blazing Signet",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=24139,name="Faint Arcane Essence",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=28609,name="Emberspur Talisman",quality=4,slot="Neck",dropRate="13.33%"},
  {itemID=28603,name="Talisman of Nightbane",quality=4,slot="Held in Off-Hand",dropRate="12.62%"},
  {itemID=28604,name="Nightstaff of the Everliving",quality=4,slot="Staff",dropRate="16.67%",weaponKey="STAFF"},
  {itemID=28611,name="Dragonheart Flameshield",quality=4,slot="Shield",dropRate="13.57%",armorKey="SHIELD"},
  {itemID=28606,name="Shield of Impenetrable Darkness",quality=4,slot="Shield",dropRate="12.14%",armorKey="SHIELD"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Chess Event",level="??",lootByMode={["normal"]={
  {itemID=28756,name="Headdress of the High Potentate",quality=4,slot="Head, Cloth",dropRate="17.98%",armorKey="CLOTH"},
  {itemID=28755,name="Bladed Shoulderpads of the Merciless",quality=4,slot="Shoulder, Leather",dropRate="13.55%",armorKey="LEATHER"},
  {itemID=28750,name="Girdle of Treachery",quality=4,slot="Waist, Leather",dropRate="15.02%",armorKey="LEATHER"},
  {itemID=28752,name="Forestlord Striders",quality=4,slot="Feet, Leather",dropRate="14.04%",armorKey="LEATHER"},
  {itemID=28751,name="Heart-Flame Leggings",quality=4,slot="Legs, Mail",dropRate="12.56%",armorKey="MAIL"},
  {itemID=28746,name="Fiend Slayer Boots",quality=4,slot="Feet, Mail",dropRate="16.26%",armorKey="MAIL"},
  {itemID=28748,name="Legplates of the Innocent",quality=4,slot="Legs, Plate",dropRate="13.79%",armorKey="PLATE"},
  {itemID=28747,name="Battlescar Boots",quality=4,slot="Feet, Plate",dropRate="13.79%",armorKey="PLATE"},
  {itemID=28745,name="Mithril Chain of Heroism",quality=4,slot="Neck",dropRate="12.81%"},
  {itemID=28753,name="Ring of Recurrence",quality=4,slot="Ring",dropRate="12.56%"},
  {itemID=28749,name="King's Defender",quality=4,slot="One-Hand, Sword",dropRate="12.07%",weaponKey="SWORD_1H"},
  {itemID=28754,name="Triptych Shield of the Ancients",quality=4,slot="Shield",dropRate="13.30%",armorKey="SHIELD"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Prince Malchezaar",npcID=15690,level="??",lootByMode={["normal"]={
  {itemID=28765,name="Stainless Cloak of the Pure Hearted",quality=4,slot="Back",dropRate="10.37%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28766,name="Ruby Drape of the Mysticant",quality=4,slot="Back",dropRate="12.50%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28764,name="Farstrider Wildercloak",quality=4,slot="Back",dropRate="15.96%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28762,name="Adornment of Stolen Souls",quality=4,slot="Neck",dropRate="9.57%"},
  {itemID=28763,name="Jade Ring of the Everliving",quality=4,slot="Ring",dropRate="11.84%"},
  {itemID=28757,name="Ring of a Thousand Marks",quality=4,slot="Ring",dropRate="12.90%"},
  {itemID=28770,name="Nathrezim Mindblade",quality=4,slot="Main Hand, Dagger",dropRate="10.64%",weaponKey="DAGGER"},
  {itemID=28768,name="Malchazeen",quality=4,slot="One-Hand, Dagger",dropRate="9.84%",weaponKey="DAGGER"},
  {itemID=28767,name="The Decapitator",quality=4,slot="One-Hand, Axe",dropRate="15.43%",weaponKey="AXE_1H"},
  {itemID=28773,name="Gorehowl",quality=4,slot="Two-Hand, Axe",dropRate="12.63%",weaponKey="AXE_2H"},
  {itemID=28771,name="Light's Justice",quality=4,slot="Main Hand, Mace",dropRate="11.17%",weaponKey="MACE_1H"},
  {itemID=28772,name="Sunfury Bow of the Phoenix",quality=4,slot="Bow",dropRate="9.97%",weaponKey="BOW"},
  {itemID=29760,name="Helm of the Fallen Champion",quality=4,slot="Tier 4 Token",dropRate="23.01%"},
  {itemID=29761,name="Helm of the Fallen Defender",quality=4,slot="Tier 4 Token",dropRate="26.73%"},
  {itemID=29759,name="Helm of the Fallen Hero",quality=4,slot="Tier 4 Token",dropRate="20.48%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Servant's Quarter Animal Bosses",npcID=16180,level="??",lootByMode={["normal"]={
  {itemID=30675,name="Lurker's Cord",quality=4,slot="Waist, Cloth (has random enchantment)",dropRate="32.81%",armorKey="CLOTH"},
  {itemID=30676,name="Lurker's Grasp",quality=4,slot="Waist, Leather (has random enchantment)",dropRate="9.38%",armorKey="LEATHER"},
  {itemID=30677,name="Lurker's Belt",quality=4,slot="Waist, Mail (has random enchantment)",dropRate="23.44%",armorKey="MAIL"},
  {itemID=30678,name="Lurker's Girdle",quality=4,slot="Waist, Plate (has random enchantment)",dropRate="15.62%",armorKey="PLATE"},
  {itemID=30684,name="Ravager's Cuffs",quality=4,slot="Wrist, Cloth (has random enchantment)",dropRate="27.78%",armorKey="CLOTH"},
  {itemID=30685,name="Ravager's Wrist-Wraps",quality=4,slot="Wrist, Leather (has random enchantment)",dropRate="11.11%",armorKey="LEATHER"},
  {itemID=30686,name="Ravager's Bands",quality=4,slot="Wrist, Mail (has random enchantment)",dropRate="23.33%",armorKey="MAIL"},
  {itemID=30687,name="Ravager's Bracers",quality=4,slot="Wrist, Plate (has random enchantment)",dropRate="8.89%",armorKey="PLATE"},
  {itemID=30680,name="Glider's Foot-Wraps",quality=4,slot="Feet, Cloth (has random enchantment)",dropRate="9.68%",armorKey="CLOTH"},
  {itemID=30681,name="Glider's Boots",quality=4,slot="Feet, Leather (has random enchantment)",dropRate="22.58%",armorKey="LEATHER"},
  {itemID=30682,name="Glider's Sabatons",quality=4,slot="Feet, Mail (has random enchantment)",dropRate="9.68%",armorKey="MAIL"},
  {itemID=30683,name="Glider's Greaves",quality=4,slot="Feet, Plate (has random enchantment)",dropRate="8.60%",armorKey="PLATE"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=30642,name="Drape of the Righteous",quality=4,slot="Back",dropRate="0.22%",equipLoc="INVTYPE_CLOAK"},
  {itemID=30668,name="Grasp of the Dead",quality=4,slot="Hands, Cloth",dropRate="0.17%",armorKey="CLOTH"},
  {itemID=30673,name="Inferno Waist Cord",quality=4,slot="Waist, Cloth",dropRate="0.21%",armorKey="CLOTH"},
  {itemID=30644,name="Grips of the Deftness",quality=4,slot="Hands, Leather",dropRate="0.23%",armorKey="LEATHER"},
  {itemID=30674,name="Zierhut's Lost Treads",quality=4,slot="Feet, Leather",dropRate="0.17%",armorKey="LEATHER"},
  {itemID=30643,name="Belt of the Tracker",quality=4,slot="Waist, Mail",dropRate="0.19%",armorKey="MAIL"},
  {itemID=30641,name="Boots of Elusion",quality=4,slot="Feet, Plate",dropRate="0.13%",armorKey="PLATE"},
  {itemID=23857,name="Legacy of the Mountain King",quality=1},
  {itemID=23864,name="Torment of the Worgen",quality=1},
  {itemID=23862,name="Redemption of the Fallen",quality=1},
  {itemID=23865,name="Wrath of the Titans",quality=1},
  {itemID=21882,name="Soul Essence",quality=1,slot="Reagent"},
  {itemID=30666,name="Ritssyn's Lost Pendant",quality=4,slot="Neck",dropRate="0.18%"},
  {itemID=30667,name="Ring of Unrelenting Storms",quality=4,slot="Ring",dropRate="0.17%"},
  {itemID=21903,name="Pattern: Soulcloth Shoulders",quality=4,slot="Tailoring (375)",dropRate="0.74%"},
  {itemID=21904,name="Pattern: Soulcloth Vest",quality=4,slot="Tailoring (375)",dropRate="1.07%"},
  {itemID=22545,name="Formula: Enchant Boots - Surefooted",quality=2,slot="Enchanting (370)",dropRate="0.66%"}
}}}
D.companion["karazhan"] = {location="Deadwind Pass", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Nalorakk",npcID=23576,level="??",lootByMode={["normal"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=33203,name="Robes of Heavenly Purpose",quality=4,slot="Chest, Cloth",dropRate="13%",armorKey="CLOTH"},
  {itemID=33285,name="Fury of the Ursine",quality=4,slot="Wrist, Cloth",dropRate="13%",armorKey="CLOTH"},
  {itemID=33211,name="Bladeangel's Money Belt",quality=4,slot="Waist, Leather",dropRate="14%",armorKey="LEATHER"},
  {itemID=33206,name="Pauldrons of Primal Fury",quality=4,slot="Shoulder, Mail",dropRate="13%",armorKey="MAIL"},
  {itemID=33327,name="Mask of Introspection",quality=4,slot="Head, Plate",dropRate="13%",armorKey="PLATE"},
  {itemID=33191,name="Jungle Stompers",quality=4,slot="Feet, Plate",dropRate="13%",armorKey="PLATE"},
  {itemID=33640,name="Fury",quality=4,slot="Off Hand, Fist Weapon",dropRate="14%",weaponKey="FIST"},
  {itemID=33307,name="Formula: Enchant Weapon - Executioner",quality=3,slot="Enchanting (375)",dropRate="3%"}
}}}
bosses[#bosses + 1] = {name="Akil'zon",npcID=23574,level="??",lootByMode={["normal"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=33286,name="Mojo-mender's Mask",quality=4,slot="Head, Mail",dropRate="13%",armorKey="MAIL"},
  {itemID=33215,name="Bloodstained Elven Battlevest",quality=4,slot="Chest, Plate",dropRate="13%",armorKey="PLATE"},
  {itemID=33216,name="Chestguard of Hidden Purpose",quality=4,slot="Chest, Plate",dropRate="13%",armorKey="PLATE"},
  {itemID=33281,name="Brooch of Nature's Mercy",quality=4,slot="Neck",dropRate="13%"},
  {itemID=33293,name="Signet of Ancient Magics",quality=4,slot="Ring",dropRate="13%"},
  {itemID=33214,name="Akil'zon's Talonblade",quality=4,slot="One-Hand, Sword",dropRate="13%",weaponKey="SWORD_1H"},
  {itemID=33283,name="Amani Punisher",quality=4,slot="Main Hand, Mace",dropRate="14%",weaponKey="MACE_1H"},
  {itemID=33307,name="Formula: Enchant Weapon - Executioner",quality=3,slot="Enchanting (375)",dropRate="3%"}
}}}
bosses[#bosses + 1] = {name="Jan'alai",npcID=23578,level="??",lootByMode={["normal"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=33357,name="Footpads of Madness",quality=4,slot="Feet, Cloth",dropRate="13%",armorKey="CLOTH"},
  {itemID=33356,name="Helm of Natural Regeneration",quality=4,slot="Head, Leather",dropRate="13%",armorKey="LEATHER"},
  {itemID=33329,name="Shadowtooth Trollskin Cuirass",quality=4,slot="Chest, Leather",dropRate="13%",armorKey="LEATHER"},
  {itemID=33328,name="Arrow-fall Chestguard",quality=4,slot="Chest, Mail",dropRate="13%",armorKey="MAIL"},
  {itemID=33354,name="Wub's Cursed Hexblade",quality=4,slot="Main Hand, Dagger",dropRate="14%",weaponKey="DAGGER"},
  {itemID=33326,name="Bulwark of the Amani Empire",quality=4,slot="Shield",dropRate="13%",armorKey="SHIELD"},
  {itemID=33332,name="Enamelled Disc of Mojo",quality=4,slot="Shield",dropRate="12%",armorKey="SHIELD"},
  {itemID=33307,name="Formula: Enchant Weapon - Executioner",quality=3,slot="Enchanting (375)",dropRate="3%"}
}}}
bosses[#bosses + 1] = {name="Halazzi",npcID=23577,level="??",lootByMode={["normal"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=33317,name="Robe of Departed Spirits",quality=4,slot="Chest, Cloth",dropRate="13%",armorKey="CLOTH"},
  {itemID=33300,name="Shoulderpads of Dancing Blades",quality=4,slot="Shoulder, Leather",dropRate="14%",armorKey="LEATHER"},
  {itemID=33322,name="Shimmer-pelt Vest",quality=4,slot="Chest, Leather",dropRate="13%",armorKey="LEATHER"},
  {itemID=33533,name="Avalanche Leggings",quality=4,slot="Legs, Mail",dropRate="13%",armorKey="MAIL"},
  {itemID=33299,name="Spaulders of the Advocate",quality=4,slot="Shoulder, Plate",dropRate="13%",armorKey="PLATE"},
  {itemID=33303,name="Skullshatter Warboots",quality=4,slot="Feet, Plate",dropRate="14%",armorKey="PLATE"},
  {itemID=33297,name="The Savage's Choker",quality=4,slot="Neck",dropRate="13%"},
  {itemID=33307,name="Formula: Enchant Weapon - Executioner",quality=3,slot="Enchanting (375)",dropRate="3%"}
}}}
bosses[#bosses + 1] = {name="Hex Lord Malacrass",npcID=24239,level="??",lootByMode={["normal"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=33592,name="Cloak of Ancient Rituals",quality=4,slot="Back",dropRate="13%",equipLoc="INVTYPE_CLOAK"},
  {itemID=33453,name="Hood of Hexing",quality=4,slot="Head, Cloth",dropRate="13%",armorKey="CLOTH"},
  {itemID=33463,name="Hood of the Third Eye",quality=4,slot="Head, Cloth",dropRate="13%",armorKey="CLOTH"},
  {itemID=33432,name="Coif of the Jungle Stalker",quality=4,slot="Head, Mail",dropRate="15%",armorKey="MAIL"},
  {itemID=33464,name="Hex Lord's Voodoo Pauldrons",quality=4,slot="Shoulder, Mail",dropRate="13%",armorKey="MAIL"},
  {itemID=33421,name="Battleworn Tuskguard",quality=4,slot="Head, Plate",dropRate="15%",armorKey="PLATE"},
  {itemID=33446,name="Girdle of Stromgarde's Hope",quality=4,slot="Waist, Plate",dropRate="15%",armorKey="PLATE"},
  {itemID=33307,name="Formula: Enchant Weapon - Executioner",quality=3,slot="Enchanting (375)",dropRate="3%"},
  {itemID=33829,name="Hex Shrunken Head",quality=4,slot="Trinket",dropRate="12%"},
  {itemID=34029,name="Tiny Voodoo Mask",quality=4,slot="Trinket",dropRate="25%"},
  {itemID=33828,name="Tome of Diabolic Remedy",quality=4,slot="Trinket",dropRate="13%"},
  {itemID=33389,name="Dagger of Bad Mojo",quality=4,slot="One-Hand, Dagger",dropRate="15%",weaponKey="DAGGER"},
  {itemID=33298,name="Prowler's Strikeblade",quality=4,slot="One-Hand, Dagger",dropRate="14%",weaponKey="DAGGER"},
  {itemID=33388,name="Heartless",quality=4,slot="One-Hand, Sword",dropRate="15%",weaponKey="SWORD_1H"},
  {itemID=33465,name="Staff of Primal Fury",quality=4,slot="Staff",dropRate="13%",weaponKey="STAFF"}
}}}
bosses[#bosses + 1] = {name="Zul'jin",npcID=23863,level="??",lootByMode={["normal"]={
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=33471,name="Two-toed Sandals",quality=4,slot="Feet, Cloth",dropRate="15%",armorKey="CLOTH"},
  {itemID=33479,name="Grimgin Faceguard",quality=4,slot="Head, Leather",dropRate="15%",armorKey="LEATHER"},
  {itemID=33469,name="Hauberk of the Empire's Champion",quality=4,slot="Chest, Mail",dropRate="16%",armorKey="MAIL"},
  {itemID=33473,name="Chestguard of the Warlord",quality=4,slot="Chest, Plate",dropRate="15%",armorKey="PLATE"},
  {itemID=33466,name="Loop of Cursed Bones",quality=4,slot="Neck",dropRate="14%"},
  {itemID=33830,name="Ancient Aqir Artifact",quality=4,slot="Trinket",dropRate="14%"},
  {itemID=33831,name="Berserker's Call",quality=4,slot="Trinket",dropRate="14%"},
  {itemID=33307,name="Formula: Enchant Weapon - Executioner",quality=3,slot="Enchanting (375)",dropRate="3%"},
  {itemID=33467,name="Blade of Twisted Visions",quality=4,slot="Main Hand, Sword",dropRate="14%",weaponKey="SWORD_1H"},
  {itemID=33478,name="Jin'rohk, The Great Apocalypse",quality=4,slot="Two-Hand, Sword",dropRate="14%",weaponKey="SWORD_2H"},
  {itemID=33476,name="Cleaver of the Unforgiving",quality=4,slot="One-Hand, Axe",dropRate="15%",weaponKey="AXE_1H"},
  {itemID=33468,name="Dark Blessing",quality=4,slot="Main Hand, Mace",dropRate="15%",weaponKey="MACE_1H"},
  {itemID=33474,name="Ancient Amani Longbow",quality=4,slot="Bow",dropRate="14%",weaponKey="BOW"},
  {itemID=33102,name="Blood of Zul'Jin",quality=4,slot="This Item Begins a Quest",dropRate="87%"}
}}}
bosses[#bosses + 1] = {name="Timed Reward Chest",level="??",lootByMode={["normal"]={
  {itemID=33590,name="Cloak of Fiends",quality=4,slot="Back",dropRate="10%",equipLoc="INVTYPE_CLOAK"},
  {itemID=33591,name="Shadowcaster's Drape",quality=4,slot="Back",dropRate="11%",equipLoc="INVTYPE_CLOAK"},
  {itemID=33489,name="Mantle of Ill Intent",quality=4,slot="Shoulder, Cloth",dropRate="11%",armorKey="CLOTH"},
  {itemID=33480,name="Cord of Braided Troll Hair",quality=4,slot="Waist, Cloth",dropRate="10%",armorKey="CLOTH"},
  {itemID=33483,name="Life-step Belt",quality=4,slot="Waist, Leather",dropRate="12%",armorKey="LEATHER"},
  {itemID=33971,name="Elunite Imbued Leggings",quality=4,slot="Legs, Leather",dropRate="10%",armorKey="LEATHER"},
  {itemID=33805,name="Shadowhunter's Treads",quality=4,slot="Feet, Mail",dropRate="10%",armorKey="MAIL"},
  {itemID=33481,name="Pauldrons of Stone Resolve",quality=4,slot="Shoulder, Plate",dropRate="11%",armorKey="PLATE"},
  {itemID=33495,name="Rage",quality=4,slot="Main Hand, Fist Weapon",dropRate="12%",weaponKey="FIST"},
  {itemID=33493,name="Umbral Shiv",quality=4,slot="One-Hand, Dagger",dropRate="12%",weaponKey="DAGGER"},
  {itemID=33492,name="Trollbane",quality=4,slot="Two-Hand, Axe",dropRate="11%",weaponKey="AXE_2H"},
  {itemID=33490,name="Staff of Dark Mending",quality=4,slot="Staff",dropRate="13%",weaponKey="STAFF"},
  {itemID=33494,name="Amani Divining Staff",quality=4,slot="Staff",dropRate="11%",weaponKey="STAFF"},
  {itemID=33491,name="Tuskbreaker",quality=4,slot="Gun",dropRate="12%",weaponKey="GUN"},
  {itemID=33497,name="Mana Attuned Band",quality=4,slot="Ring",dropRate="18%"},
  {itemID=33500,name="Signet of Eternal Life",quality=4,slot="Ring",dropRate="20%"},
  {itemID=33496,name="Signet of Primal Wrath",quality=4,slot="Ring",dropRate="23%"},
  {itemID=33499,name="Signet of the Last Defender",quality=4,slot="Ring",dropRate="18%"},
  {itemID=33498,name="Signet of the Quiet Forest",quality=4,slot="Ring",dropRate="21%"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=33993,name="Mojo",quality=3,slot="Pet"},
  {itemID=33865,name="Amani Hex Stick",quality=2,slot="Misc",dropRate="40%"},
  {itemID=33930,name="Amani Charm of the Bloodletter",quality=2,slot="Conjured Item",dropRate="25%"},
  {itemID=33932,name="Amani Charm of the Witch Doctor",quality=2,slot="Conjured Item",dropRate="24%"},
  {itemID=33931,name="Amani Charm of Mighty Mojo",quality=2,slot="Conjured Item",dropRate="25%"},
  {itemID=33933,name="Amani Charm of the Raging Defender",quality=2,slot="Conjured Item",dropRate="25%"}
}}}
D.companion["zul_aman"] = {location="Ghostlands", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="High King Maulgar",npcID=18831,level="??",lootByMode={["normal"]={
  {itemID=28797,name="Brute Cloak of the Ogre-Magi",quality=4,slot="Back",dropRate="8.39%",equipLoc="INVTYPE_CLOAK"},
  {itemID=28799,name="Belt of Divine Inspiration",quality=4,slot="Waist, Cloth",dropRate="9.98%",armorKey="CLOTH"},
  {itemID=28796,name="Malefic Mask of the Shadows",quality=4,slot="Head, Leather",dropRate="12.93%",armorKey="LEATHER"},
  {itemID=28801,name="Maulgar's Warhelm",quality=4,slot="Head, Mail",dropRate="21.32%",armorKey="MAIL"},
  {itemID=28795,name="Bladespire Warbands",quality=4,slot="Wrist, Plate",dropRate="12.02%",armorKey="PLATE"},
  {itemID=28800,name="Hammer of the Naaru",quality=4,slot="Two-Hand, Mace",dropRate="15.87%",weaponKey="MACE_2H"},
  {itemID=29763,name="Pauldrons of the Fallen Champion",quality=4,slot="Tier 4 Token",dropRate="22.68%"},
  {itemID=29764,name="Pauldrons of the Fallen Defender",quality=4,slot="Tier 4 Token",dropRate="34.69%"},
  {itemID=29762,name="Pauldrons of the Fallen Hero",quality=4,slot="Tier 4 Token",dropRate="25.62%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Gruul the Dragonkiller",npcID=19044,level="??",lootByMode={["normal"]={
  {itemID=28804,name="Collar of Cho'gall",quality=4,slot="Head, Cloth",dropRate="14.96%",armorKey="CLOTH"},
  {itemID=28803,name="Cowl of Nature's Breath",quality=4,slot="Head, Leather",dropRate="14.21%",armorKey="LEATHER"},
  {itemID=28828,name="Gronn-Stitched Girdle",quality=4,slot="Waist, Leather",dropRate="11.22%",armorKey="LEATHER"},
  {itemID=28827,name="Gauntlets of the Dragonslayer",quality=4,slot="Hands, Mail",dropRate="7.48%",armorKey="MAIL"},
  {itemID=28810,name="Windshear Boots",quality=4,slot="Feet, Mail",dropRate="10.22%",armorKey="MAIL"},
  {itemID=28824,name="Gauntlets of Martial Perfection",quality=4,slot="Hands, Plate",dropRate="12.22%",armorKey="PLATE"},
  {itemID=28822,name="Teeth of Gruul",quality=4,slot="Neck",dropRate="11.47%"},
  {itemID=28823,name="Eye of Gruul",quality=4,slot="Trinket",dropRate="6.73%"},
  {itemID=28830,name="Dragonspine Trophy",quality=4,slot="Trinket",dropRate="11.72%"},
  {itemID=31750,name="Earthen Signet",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=29766,name="Leggings of the Fallen Champion",quality=4,slot="Tier 4 Token",dropRate="23.69%"},
  {itemID=29767,name="Leggings of the Fallen Defender",quality=4,slot="Tier 4 Token",dropRate="17.46%"},
  {itemID=29765,name="Leggings of the Fallen Hero",quality=4,slot="Tier 4 Token",dropRate="30.17%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=28802,name="Bloodmaw Magus-Blade",quality=4,slot="Main Hand, Sword",dropRate="9.23%",weaponKey="SWORD_1H"},
  {itemID=28794,name="Axe of the Gronn Lords",quality=4,slot="Two-Hand, Axe",dropRate="6.73%",weaponKey="AXE_2H"},
  {itemID=28825,name="Aldori Legacy Defender",quality=4,slot="Shield",dropRate="2.99%",armorKey="SHIELD"},
  {itemID=28826,name="Shuriken of Negation",quality=4,slot="Thrown",dropRate="16.21%",weaponKey="THROWN"}
}}}
D.companion["gruuls_lair"] = {location="Blade's Edge Mountains", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Magtheridon",npcID=17257,level="??",lootByMode={["normal"]={
  {itemID=28777,name="Cloak of the Pit Stalker",quality=4,slot="Back",equipLoc="INVTYPE_CLOAK"},
  {itemID=28780,name="Soul-Eater's Handwraps",quality=4,slot="Hands, Cloth",armorKey="CLOTH"},
  {itemID=28776,name="Liar's Tongue Gloves",quality=4,slot="Hands, Leather",armorKey="LEATHER"},
  {itemID=28778,name="Terror Pit Girdle",quality=4,slot="Waist, Mail",armorKey="MAIL"},
  {itemID=28775,name="Thundering Greathelm",quality=4,slot="Head, Plate",armorKey="PLATE"},
  {itemID=28779,name="Girdle of the Endless Pit",quality=4,slot="Waist, Plate",armorKey="PLATE"},
  {itemID=28789,name="Eye of Magtheridon",quality=4,slot="Trinket"},
  {itemID=28781,name="Karaborian Talisman",quality=4,slot="Held in Off-Hand"},
  {itemID=28774,name="Glaive of the Pit",quality=4,slot="Polearm",weaponKey="POLEARM"},
  {itemID=28782,name="Crystalheart Pulse-Staff",quality=4,slot="Staff",weaponKey="STAFF"},
  {itemID=29458,name="Aegis of the Vindicator",quality=4,slot="Shield",armorKey="SHIELD"},
  {itemID=28783,name="Eredar Wand of Obliteration",quality=4,slot="Wand",weaponKey="WAND"},
  {itemID=34846,name="Black Sack of Gems",quality=2,slot="Bag"},
  {itemID=29754,name="Chestguard of the Fallen Champion",quality=4,slot="Tier 4 Token"},
  {itemID=29753,name="Chestguard of the Fallen Defender",quality=4,slot="Tier 4 Token"},
  {itemID=29755,name="Chestguard of the Fallen Hero",quality=4,slot="Tier 4 Token"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=32385,name="Magtheridon's Head",quality=4,slot="This Item Begins a Quest",dropRate="100%"},
  {itemID=28791,name="Ring of the Recalcitrant",quality=4,slot="Quest Reward: Ring"},
  {itemID=28790,name="Naaru Lightwarden's Band",quality=4,slot="Quest Reward: Ring"},
  {itemID=28793,name="Band of Crimson Fury",quality=4,slot="Quest Reward: Ring"},
  {itemID=28792,name="A'dal's Signet of Defense",quality=4,slot="Quest Reward: Ring"},
  {itemID=34845,name="Pit Lord's Satchel",quality=4,slot="Bag 20 Slot"}
}}}
D.companion["magtheridons_lair"] = {location="Hellfire Peninsula", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Hydross the Unstable",npcID=21216,level="??",lootByMode={["normal"]={
  {itemID=30056,name="Robe of Hateful Echoes",quality=4,slot="Chest, Cloth",dropRate="18%",armorKey="CLOTH"},
  {itemID=32516,name="Wraps of Purification",quality=4,slot="Wrist, Cloth",dropRate="18%",armorKey="CLOTH"},
  {itemID=30050,name="Boots of the Shifting Nightmare",quality=4,slot="Feet, Cloth",dropRate="17%",armorKey="CLOTH"},
  {itemID=30055,name="Shoulderpads of the Stranger",quality=4,slot="Shoulder, Leather",dropRate="16%",armorKey="LEATHER"},
  {itemID=30047,name="Blackfathom Warbands",quality=4,slot="Wrist, Mail",dropRate="19%",armorKey="MAIL"},
  {itemID=30054,name="Ranger-General's Chestguard",quality=4,slot="Chest, Mail",dropRate="18%",armorKey="MAIL"},
  {itemID=30048,name="Brighthelm of Justice",quality=4,slot="Head, Plate",dropRate="21%",armorKey="PLATE"},
  {itemID=30053,name="Pauldrons of the Wardancer",quality=4,slot="Shoulder, Plate",dropRate="16%",armorKey="PLATE"},
  {itemID=30052,name="Ring of Lethality",quality=4,slot="Ring",dropRate="20%"},
  {itemID=33055,name="Band of Vile Aggression",quality=4,slot="Ring",dropRate="14%"},
  {itemID=30664,name="Living Root of the Wildheart",quality=4,slot="Trinket, Classes: Druid",dropRate="18%",classes={DRUID=true}},
  {itemID=30629,name="Scarab of Displacement",quality=4,slot="Trinket",dropRate="21%"},
  {itemID=30049,name="Fathomstone",quality=4,slot="Held in Off-Hand",dropRate="19%"},
  {itemID=30051,name="Idol of the Crescent Goddess",quality=4,slot="Relic, Idol",dropRate="11%",armorKey="IDOL"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="The Lurker Below",npcID=21217,level="??",lootByMode={["normal"]={
  {itemID=30064,name="Cord of Screaming Terrors",quality=4,slot="Waist, Cloth",dropRate="17%",armorKey="CLOTH"},
  {itemID=30067,name="Velvet Boots of the Guardian",quality=4,slot="Feet, Cloth",dropRate="17%",armorKey="CLOTH"},
  {itemID=30062,name="Grove-Bands of Remulos",quality=4,slot="Wrist, Leather",dropRate="21%",armorKey="LEATHER"},
  {itemID=30060,name="Boots of Effortless Striking",quality=4,slot="Feet, Leather",dropRate="21%",armorKey="LEATHER"},
  {itemID=30066,name="Tempest-Strider Boots",quality=4,slot="Feet, Mail",dropRate="21%",armorKey="MAIL"},
  {itemID=30065,name="Glowing Breastplate of Truth",quality=4,slot="Chest, Plate",dropRate="20%",armorKey="PLATE"},
  {itemID=30057,name="Bracers of Eradication",quality=4,slot="Wrist, Plate",dropRate="19%",armorKey="PLATE"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30059,name="Choker of Animalistic Fury",quality=4,slot="Neck",dropRate="21%"},
  {itemID=30061,name="Ancestral Ring of Conquest",quality=4,slot="Ring",dropRate="20%"},
  {itemID=33054,name="The Seal of Danzalar",quality=4,slot="Ring",dropRate="14%"},
  {itemID=30665,name="Earring of Soulful Meditation",quality=4,slot="Trinket, Classes: Priest",dropRate="18%",classes={PRIEST=true}},
  {itemID=30063,name="Libram of Absolute Truth",quality=4,slot="Relic, Libram",dropRate="17%",armorKey="LIBRAM"},
  {itemID=30058,name="Mallet of the Tides",quality=4,slot="One-Hand, Mace",dropRate="20%",weaponKey="MACE_1H"}
}}}
bosses[#bosses + 1] = {name="Leotheras the Blind",npcID=21215,level="??",lootByMode={["normal"]={
  {itemID=30092,name="Orca-Hide Boots",quality=4,slot="Feet, Leather",dropRate="13%",armorKey="LEATHER"},
  {itemID=30097,name="Coral-Barbed Shoulderpads",quality=4,slot="Shoulder, Mail",dropRate="15%",armorKey="MAIL"},
  {itemID=30091,name="True-Aim Stalker Bands",quality=4,slot="Wrist, Mail",dropRate="17%",armorKey="MAIL"},
  {itemID=30096,name="Girdle of the Invulnerable",quality=4,slot="Waist, Plate",dropRate="14%",armorKey="PLATE"},
  {itemID=30627,name="Tsunami Talisman",quality=4,slot="Trinket",dropRate="15%"},
  {itemID=30095,name="Fang of the Leviathan",quality=4,slot="Main Hand, Sword",dropRate="14%",weaponKey="SWORD_1H"},
  {itemID=30239,name="Gloves of the Vanquished Champion",quality=4,slot="Tier 5 Token",dropRate="63%"},
  {itemID=30240,name="Gloves of the Vanquished Defender",quality=4,slot="Tier 5 Token",dropRate="67%"},
  {itemID=30241,name="Gloves of the Vanquished Hero",quality=4,slot="Tier 5 Token",dropRate="65%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Fathom-Lord Karathress",npcID=21214,level="??",lootByMode={["normal"]={
  {itemID=30100,name="Soul-Strider Boots",quality=4,slot="Feet, Cloth",dropRate="15%",armorKey="CLOTH"},
  {itemID=30101,name="Bloodsea Brigand's Vest",quality=4,slot="Chest, Leather",dropRate="15%",armorKey="LEATHER"},
  {itemID=30099,name="Frayed Tether of the Drowned",quality=4,slot="Neck",dropRate="15%"},
  {itemID=30663,name="Fathom-Brooch of the Tidewalker",quality=4,slot="Trinket, Classes: Shaman",dropRate="15%",classes={SHAMAN=true}},
  {itemID=30626,name="Sextant of Unstable Currents",quality=4,slot="Trinket",dropRate="14%"},
  {itemID=30090,name="World Breaker",quality=4,slot="Two-Hand, Mace",dropRate="15%",weaponKey="MACE_2H"},
  {itemID=30245,name="Leggings of the Vanquished Champion",quality=4,slot="Tier 5 Token",dropRate="62%"},
  {itemID=30246,name="Leggings of the Vanquished Defender",quality=4,slot="Tier 5 Token",dropRate="61%"},
  {itemID=30247,name="Leggings of the Vanquished Hero",quality=4,slot="Tier 5 Token",dropRate="62%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Morogrim Tidewalker",npcID=21213,level="??",lootByMode={["normal"]={
  {itemID=30098,name="Razor-Scale Battlecloak",quality=4,slot="Back",dropRate="22%",equipLoc="INVTYPE_CLOAK"},
  {itemID=30079,name="Illidari Shoulderpads",quality=4,slot="Shoulder, Cloth",dropRate="15%",armorKey="CLOTH"},
  {itemID=30075,name="Gnarled Chestpiece of the Ancients",quality=4,slot="Chest, Leather",dropRate="19%",armorKey="LEATHER"},
  {itemID=30085,name="Mantle of the Tireless Tracker",quality=4,slot="Shoulder, Mail",dropRate="20%",armorKey="MAIL"},
  {itemID=30068,name="Girdle of the Tidal Call",quality=4,slot="Waist, Mail",dropRate="17%",armorKey="MAIL"},
  {itemID=30084,name="Pauldrons of the Argent Sentinel",quality=4,slot="Shoulder, Plate",dropRate="21%",armorKey="PLATE"},
  {itemID=30081,name="Warboots of Obliteration",quality=4,slot="Feet, Plate",dropRate="21%",armorKey="PLATE"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30008,name="Pendant of the Lost Ages",quality=4,slot="Neck",dropRate="18%"},
  {itemID=30083,name="Ring of Sundered Souls",quality=4,slot="Ring",dropRate="21%"},
  {itemID=33058,name="Band of the Vigilant",quality=4,slot="Ring",dropRate="19%"},
  {itemID=30720,name="Serpent-Coil Braid",quality=4,slot="Trinket, Classes: Mage",dropRate="20%",classes={MAGE=true}},
  {itemID=30082,name="Talon of Azshara",quality=4,slot="One-Hand, Sword",dropRate="20%",weaponKey="SWORD_1H"},
  {itemID=30080,name="Luminescent Rod of the Naaru",quality=4,slot="Wand",dropRate="15%",weaponKey="WAND"}
}}}
bosses[#bosses + 1] = {name="Lady Vashj",npcID=21212,level="??",lootByMode={["normal"]={
  {itemID=30107,name="Vestments of the Sea-Witch",quality=4,slot="Chest, Cloth",dropRate="13%",armorKey="CLOTH"},
  {itemID=30111,name="Runetotem's Mantle",quality=4,slot="Shoulder, Leather",dropRate="14%",armorKey="LEATHER"},
  {itemID=30106,name="Belt of One-Hundred Deaths",quality=4,slot="Waist, Leather",dropRate="12%",armorKey="LEATHER"},
  {itemID=30104,name="Cobra-Lash Boots",quality=4,slot="Feet, Mail",dropRate="13%",armorKey="MAIL"},
  {itemID=30102,name="Krakken-Heart Breastplate",quality=4,slot="Chest, Plate",dropRate="15%",armorKey="PLATE"},
  {itemID=30112,name="Glorious Gauntlets of Crestfall",quality=4,slot="Hands, Plate",dropRate="14%",armorKey="PLATE"},
  {itemID=30109,name="Ring of Endless Coils",quality=4,slot="Ring",dropRate="13%"},
  {itemID=30110,name="Coral Band of the Revived",quality=4,slot="Ring",dropRate="16%"},
  {itemID=30621,name="Prism of Inner Calm",quality=4,slot="Trinket",dropRate="13%"},
  {itemID=30103,name="Fang of Vashj",quality=4,slot="One-Hand, Dagger",dropRate="14%",weaponKey="DAGGER"},
  {itemID=30108,name="Lightfathom Scepter",quality=4,slot="Main Hand, Mace",dropRate="14%",weaponKey="MACE_1H"},
  {itemID=30105,name="Serpent Spine Longbow",quality=4,slot="Bow",dropRate="13%",weaponKey="BOW"},
  {itemID=30242,name="Helm of the Vanquished Champion",quality=4,slot="Tier 5 Token",dropRate="61%"},
  {itemID=30243,name="Helm of the Vanquished Defender",quality=4,slot="Tier 5 Token",dropRate="62%"},
  {itemID=30244,name="Helm of the Vanquished Hero",quality=4,slot="Tier 5 Token",dropRate="63%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=29906,name="Vashj's Vial Remnant",quality=1,slot="Quest Item",dropRate="35%"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=30027,name="Boots of Courage Unending",quality=4,slot="Feet, Plate",dropRate="3%",armorKey="PLATE"},
  {itemID=30022,name="Pendant of the Perilous",quality=4,slot="Neck",dropRate="3%"},
  {itemID=30620,name="Spyglass of the Hidden Fleet",quality=4,slot="Trinket",dropRate="4%"},
  {itemID=30023,name="Totem of the Maelstrom",quality=4,slot="Relic, Totem",dropRate="3%",armorKey="TOTEM"},
  {itemID=30021,name="Wildfury Greatstaff",quality=4,slot="Staff",dropRate="3%",weaponKey="STAFF"},
  {itemID=30025,name="Serpentshrine Shuriken",quality=4,slot="Thrown",dropRate="3%",weaponKey="THROWN"},
  {itemID=30324,name="Plans: Red Havoc Boots",quality=4,slot="Blacksmithing (375)",dropRate="1%"},
  {itemID=30322,name="Plans: Red Belt of Battle",quality=4,slot="Blacksmithing (375)",dropRate="2%"},
  {itemID=30323,name="Plans: Boots of the Protector",quality=4,slot="Blacksmithing (375)",dropRate="2%"},
  {itemID=30321,name="Plans: Belt of the Guardian",quality=4,slot="Blacksmithing (375)",dropRate="2%"},
  {itemID=30280,name="Pattern: Belt of Blasting",quality=4,slot="Tailoring (375)",dropRate="1%"},
  {itemID=30282,name="Pattern: Boots of Blasting",quality=4,slot="Tailoring (375)",dropRate="1%"},
  {itemID=30283,name="Pattern: Boots of the Long Road",quality=4,slot="Tailoring (375)",dropRate="2%"},
  {itemID=30281,name="Pattern: Belt of the Long Road",quality=4,slot="Tailoring (375)",dropRate="1%"},
  {itemID=30308,name="Pattern: Hurricane Boots",quality=4,slot="Leatherworking (375)",dropRate="1%"},
  {itemID=30304,name="Pattern: Monsoon Belt",quality=4,slot="Leatherworking (375)",dropRate="1%"},
  {itemID=30305,name="Pattern: Boots of Natural Grace",quality=4,slot="Leatherworking (375)",dropRate="2%"},
  {itemID=30307,name="Pattern: Boots of the Crimson Hawk",quality=4,slot="Leatherworking (375)",dropRate="1%"},
  {itemID=30306,name="Pattern: Boots of Utter Darkness",quality=4,slot="Leatherworking (375)",dropRate="2%"},
  {itemID=30301,name="Pattern: Belt of Natural Power",quality=4,slot="Leatherworking (375)",dropRate="1%"},
  {itemID=30303,name="Pattern: Belt of the Black Eagle",quality=4,slot="Leatherworking (375)",dropRate="1%"},
  {itemID=30302,name="Pattern: Belt of Deep Shadow",quality=4,slot="Leatherworking (375)",dropRate="1%"},
  {itemID=30183,name="Nether Vortex",quality=4,slot="Reagent",dropRate="75%"},
  {itemID=32897,name="Mark of the Illidari",quality=2,slot="Misc",dropRate="27%"}
}}}
D.companion["serpentshrine_cavern"] = {location="Zangarmarsh", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Al'ar",npcID=19514,level="??",lootByMode={["normal"]={
  {itemID=29925,name="Phoenix-Wing Cloak",quality=4,slot="Back",dropRate="23%",equipLoc="INVTYPE_CLOAK"},
  {itemID=29918,name="Mindstorm Wristbands",quality=4,slot="Wrist, Cloth",dropRate="22%",armorKey="CLOTH"},
  {itemID=29947,name="Gloves of the Searing Grip",quality=4,slot="Hands, Leather",dropRate="23%",armorKey="LEATHER"},
  {itemID=29921,name="Fire Crest Breastplate",quality=4,slot="Chest, Mail",dropRate="20%",armorKey="MAIL"},
  {itemID=29922,name="Band of Al'Ar",quality=4,slot="Ring",dropRate="21%"},
  {itemID=29920,name="Phoenix-Ring of Rebirth",quality=4,slot="Ring",dropRate="21%"},
  {itemID=30448,name="Talon of Al'ar",quality=4,slot="Trinket, Classes: Hunter",dropRate="22%",classes={HUNTER=true}},
  {itemID=30447,name="Tome of Fiery Redemption",quality=4,slot="Trinket, Classes: Paladin",dropRate="21%",classes={PALADIN=true}},
  {itemID=29923,name="Talisman of the Sun King",quality=4,slot="Held in Off-Hand",dropRate="23%"},
  {itemID=32944,name="Talon of the Phoenix",quality=4,slot="Main Hand, Fist Weapon",dropRate="12%",weaponKey="FIST"},
  {itemID=29948,name="Claw of the Phoenix",quality=4,slot="Off Hand, Fist Weapon",dropRate="10%",weaponKey="FIST"},
  {itemID=29924,name="Netherbane",quality=4,slot="One-Hand, Axe",dropRate="21%",weaponKey="AXE_1H"},
  {itemID=29949,name="Arcanite Steam-Pistol",quality=4,slot="Gun",dropRate="22%",weaponKey="GUN"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Void Reaver",npcID=19516,level="??",lootByMode={["normal"]={
  {itemID=29986,name="Cowl of the Grand Engineer",quality=4,slot="Head, Cloth",dropRate="13%",armorKey="CLOTH"},
  {itemID=29984,name="Girdle of Zaetar",quality=4,slot="Waist, Leather",dropRate="13%",armorKey="LEATHER"},
  {itemID=29985,name="Void Reaver Greaves",quality=4,slot="Legs, Mail",dropRate="14%",armorKey="MAIL"},
  {itemID=29983,name="Fel-Steel Warhelm",quality=4,slot="Head, Plate",dropRate="12%",armorKey="PLATE"},
  {itemID=32515,name="Wristgaurds of Determination",quality=4,slot="Wrist, Plate",dropRate="13%",armorKey="PLATE"},
  {itemID=30619,name="Fel Reaver's Piston",quality=4,slot="Trinket",dropRate="13%"},
  {itemID=30450,name="Warp-Spring Coil",quality=4,slot="Trinket, Classes: Rogue",dropRate="12%",classes={ROGUE=true}},
  {itemID=30248,name="Pauldrons of the Vanquished Champion",quality=4,slot="Tier 5 Token",dropRate="61%"},
  {itemID=30249,name="Pauldrons of the Vanquished Defender",quality=4,slot="Tier 5 Token",dropRate="62%"},
  {itemID=30250,name="Pauldrons of the Vanquished Hero",quality=4,slot="Tier 5 Token",dropRate="61%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="High Astromancer Solarian",npcID=18805,level="??",lootByMode={["normal"]={
  {itemID=29977,name="Star-Soul Breeches",quality=4,slot="Legs, Cloth",dropRate="19%",armorKey="CLOTH"},
  {itemID=29972,name="Trousers of the Astromancer",quality=4,slot="Legs, Cloth",dropRate="19%",armorKey="CLOTH"},
  {itemID=29966,name="Vambraces of Ending",quality=4,slot="Wrist, Leather",dropRate="23%",armorKey="LEATHER"},
  {itemID=29976,name="Worldstorm Gauntlets",quality=4,slot="Hands, Mail",dropRate="18%",armorKey="MAIL"},
  {itemID=29951,name="Star-Strider Boots",quality=4,slot="Feet, Mail",dropRate="23%",armorKey="MAIL"},
  {itemID=29965,name="Girdle of the Righteous Path",quality=4,slot="Waist, Plate",dropRate="21%",armorKey="PLATE"},
  {itemID=29950,name="Greaves of the Bloodwarder",quality=4,slot="Legs, Plate",dropRate="19%",armorKey="PLATE"},
  {itemID=32267,name="Boots of the Resilient",quality=4,slot="Feet, Plate",dropRate="17%",armorKey="PLATE"},
  {itemID=30446,name="Solarian's Sapphire",quality=4,slot="Trinket, Classes: Warrior",dropRate="21%",classes={WARRIOR=true}},
  {itemID=30449,name="Void Star Talisman",quality=4,slot="Trinket, Classes: Warlock",dropRate="22%",classes={WARLOCK=true}},
  {itemID=29962,name="Heartrazor",quality=4,slot="One-Hand, Dagger",dropRate="23%",weaponKey="DAGGER"},
  {itemID=29981,name="Etherium Life-Staff",quality=4,slot="Staff",dropRate="21%",weaponKey="STAFF"},
  {itemID=29982,name="Wand of the Forgotten Star",quality=4,slot="Wand",dropRate="18%",weaponKey="WAND"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Kael'thas Sunstrider",npcID=19622,level="??",lootByMode={["normal"]={
  {itemID=29992,name="Royal Cloak of the Sunstriders",quality=4,slot="Back",dropRate="14%",equipLoc="INVTYPE_CLOAK"},
  {itemID=29989,name="Sunshower Light Cloak",quality=4,slot="Back",dropRate="12%",equipLoc="INVTYPE_CLOAK"},
  {itemID=29994,name="Thalassian Wildercloak",quality=4,slot="Back",dropRate="14%",equipLoc="INVTYPE_CLOAK"},
  {itemID=29990,name="Crown of the Sun",quality=4,slot="Head, Cloth",dropRate="14%",armorKey="CLOTH"},
  {itemID=29987,name="Gauntlets of the Sun-King",quality=4,slot="Hands, Cloth",dropRate="14%",armorKey="CLOTH"},
  {itemID=29995,name="Leggings of Murderous Intent",quality=4,slot="Legs, Leather",dropRate="15%",armorKey="LEATHER"},
  {itemID=29991,name="Sunhawk Leggings",quality=4,slot="Legs, Mail",dropRate="13%",armorKey="MAIL"},
  {itemID=29998,name="Royal Gauntlets of Silvermoon",quality=4,slot="Hands, Plate",dropRate="12%",armorKey="PLATE"},
  {itemID=29997,name="Band of the Ranger-General",quality=4,slot="Ring",dropRate="14%"},
  {itemID=29993,name="Twinblade of the Phoenix",quality=4,slot="Two-Hand, Sword",dropRate="12%",weaponKey="SWORD_2H"},
  {itemID=29996,name="Rod of the Sun King",quality=4,slot="One-Hand, Mace",dropRate="15%",weaponKey="MACE_1H"},
  {itemID=29988,name="The Nexus Key",quality=4,slot="Staff",dropRate="14%",weaponKey="STAFF"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=30236,name="Chestguard of the Vanquished Champion",quality=4,slot="Tier 5 Token",dropRate="69%"},
  {itemID=30237,name="Chestguard of the Vanquished Defender",quality=4,slot="Tier 5 Token",dropRate="68%"},
  {itemID=30238,name="Chestguard of the Vanquished Hero",quality=4,slot="Tier 5 Token",dropRate="66%"},
  {itemID=32458,name="Ashes of Al'ar",quality=4,slot="Mount",dropRate="2%"},
  {itemID=32405,name="Verdant Sphere",quality=4,slot="This Item Begins a Quest",dropRate="100%"},
  {itemID=30018,name="Lord Sanguinar's Claim",quality=4,slot="Quest Reward: Neck"},
  {itemID=30017,name="Telonicus's Pendant of Mayhem",quality=4,slot="Quest Reward: Neck"},
  {itemID=30007,name="The Darkener's Grasp",quality=4,slot="Quest Reward: Neck"},
  {itemID=30015,name="The Sun King's Talisman",quality=4,slot="Quest Reward: Neck"},
  {itemID=29905,name="Kael's Vial Remnant",quality=1,slot="Quest Item",dropRate="37%"}
}}}
bosses[#bosses + 1] = {name="Legendary Items for Kael'thas Fight",level="??",lootByMode={["normal"]={
  {itemID=30312,name="Infinity Blade",quality=5,slot="One-Hand, Dagger",weaponKey="DAGGER"},
  {itemID=30311,name="Warp Slicer",quality=5,slot="One-Hand, Sword",weaponKey="SWORD_1H"},
  {itemID=30317,name="Cosmic Infuser",quality=5,slot="Main Hand, Mace",weaponKey="MACE_1H"},
  {itemID=30316,name="Devastation",quality=5,slot="Two-Hand, Axe",weaponKey="AXE_2H"},
  {itemID=30313,name="Staff of Disintegration",quality=5,slot="Staff",weaponKey="STAFF"},
  {itemID=30314,name="Phaseshift Bulwark",quality=5,slot="Shield",armorKey="SHIELD"},
  {itemID=30318,name="Netherstrand Longbow",quality=5,slot="Bow, Classes: Hunter",weaponKey="BOW",classes={HUNTER=true}},
  {itemID=30319,name="Nether Spike",quality=5,slot="Arrow"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=30024,name="Mantle of the Elven Kings",quality=4,slot="Shoulder, Cloth",dropRate="3%",armorKey="CLOTH"},
  {itemID=30020,name="Fire-Cord of the Magus",quality=4,slot="Waist, Cloth",dropRate="2%",armorKey="CLOTH"},
  {itemID=30029,name="Bark-Gloves of Ancient Wisdom",quality=4,slot="Hands, Leather",dropRate="2%",armorKey="LEATHER"},
  {itemID=30026,name="Bands of the Celestial Archer",quality=4,slot="Wrist, Mail",dropRate="2%",armorKey="MAIL"},
  {itemID=30030,name="Girdle of Fallen Stars",quality=4,slot="Waist, Mail",dropRate="2%",armorKey="MAIL"},
  {itemID=30028,name="Seventh Ring of the Tirisfalen",quality=4,slot="Ring",dropRate="2%"},
  {itemID=30324,name="Plans: Red Havoc Boots",quality=4,slot="Blacksmithing (375)",dropRate="1%"},
  {itemID=30322,name="Plans: Red Belt of Battle",quality=4,slot="Blacksmithing (375)",dropRate="2%"},
  {itemID=30323,name="Plans: Boots of the Protector",quality=4,slot="Blacksmithing (375)",dropRate="2%"},
  {itemID=30321,name="Plans: Belt of the Guardian",quality=4,slot="Blacksmithing (375)",dropRate="2%"},
  {itemID=30280,name="Pattern: Belt of Blasting",quality=4,slot="Tailoring (375)",dropRate="1%"},
  {itemID=30282,name="Pattern: Boots of Blasting",quality=4,slot="Tailoring (375)",dropRate="1%"},
  {itemID=30283,name="Pattern: Boots of the Long Road",quality=4,slot="Tailoring (375)",dropRate="2%"},
  {itemID=30281,name="Pattern: Belt of the Long Road",quality=4,slot="Tailoring (375)",dropRate="1%"},
  {itemID=30308,name="Pattern: Hurricane Boots",quality=4,slot="Leatherworking (375)",dropRate="1%"},
  {itemID=30304,name="Pattern: Monsoon Belt",quality=4,slot="Leatherworking (375)",dropRate="1%"},
  {itemID=30305,name="Pattern: Boots of Natural Grace",quality=4,slot="Leatherworking (375)",dropRate="2%"},
  {itemID=30307,name="Pattern: Boots of the Crimson Hawk",quality=4,slot="Leatherworking (375)",dropRate="1%"},
  {itemID=30306,name="Pattern: Boots of Utter Darkness",quality=4,slot="Leatherworking (375)",dropRate="2%"},
  {itemID=30301,name="Pattern: Belt of Natural Power",quality=4,slot="Leatherworking (375)",dropRate="1%"},
  {itemID=30303,name="Pattern: Belt of the Black Eagle",quality=4,slot="Leatherworking (375)",dropRate="1%"},
  {itemID=30302,name="Pattern: Belt of Deep Shadow",quality=4,slot="Leatherworking (375)",dropRate="1%"},
  {itemID=30183,name="Nether Vortex",quality=4,slot="Reagent",dropRate="75%"},
  {itemID=32897,name="Mark of the Illidari",quality=2,slot="Misc",dropRate="27%"}
}}}
D.companion["tempest_keep_eye"] = {location="Netherstorm", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Rage Winterchill",npcID=17767,level="??",lootByMode={["normal"]={
  {itemID=30871,name="Bracers of Martyrdom",quality=4,slot="Wrist, Cloth",dropRate="17%",armorKey="CLOTH"},
  {itemID=30870,name="Cuffs of Devastation",quality=4,slot="Wrist, Cloth",dropRate="16%",armorKey="CLOTH"},
  {itemID=30863,name="Deadly Cuffs",quality=4,slot="Wrist, Leather",dropRate="15%",armorKey="LEATHER"},
  {itemID=30868,name="Rejuvenating Bracers",quality=4,slot="Wrist, Leather",dropRate="16%",armorKey="LEATHER"},
  {itemID=30864,name="Bracers of the Pathfinder",quality=4,slot="Wrist, Mail",dropRate="15%",armorKey="MAIL"},
  {itemID=30869,name="Howling Wind Bracers",quality=4,slot="Wrist, Mail",dropRate="12%",armorKey="MAIL"},
  {itemID=30873,name="Stillwater Boots",quality=4,slot="Feet, Mail",dropRate="14%",armorKey="MAIL"},
  {itemID=30866,name="Blood-stained Pauldrons",quality=4,slot="Shoulder, Plate",dropRate="15%",armorKey="PLATE"},
  {itemID=30862,name="Blessed Adamantite Bracers",quality=4,slot="Wrist, Plate",dropRate="15%",armorKey="PLATE"},
  {itemID=30861,name="Furious Shackles",quality=4,slot="Wrist, Plate",dropRate="15%",armorKey="PLATE"},
  {itemID=30865,name="Tracker's Blade",quality=4,slot="One-Hand, Dagger",dropRate="15%",weaponKey="DAGGER"},
  {itemID=30872,name="Chronicle of Dark Secrets",quality=4,slot="Held in Off-Hand",dropRate="16%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=32459,name="Time-Phased Phylactery",quality=1,slot="Quest Item",dropRate="8%"}
}}}
bosses[#bosses + 1] = {name="Anetheron",npcID=17808,level="??",lootByMode={["normal"]={
  {itemID=30884,name="Hatefury Mantle",quality=4,slot="Shoulder, Cloth",dropRate="16%",armorKey="CLOTH"},
  {itemID=30888,name="Anetheron's Noose",quality=4,slot="Waist, Cloth",dropRate="16%",armorKey="CLOTH"},
  {itemID=30885,name="Archbishop's Slippers",quality=4,slot="Feet, Cloth",dropRate="17%",armorKey="CLOTH"},
  {itemID=30879,name="Don Alejandro's Money Belt",quality=4,slot="Waist, Leather",dropRate="16%",armorKey="LEATHER"},
  {itemID=30886,name="Enchanted Leather Sandals",quality=4,slot="Feet, Leather",dropRate="15%",armorKey="LEATHER"},
  {itemID=30887,name="Golden Links of Restoration",quality=4,slot="Chest, Mail",dropRate="16%",armorKey="MAIL"},
  {itemID=30880,name="Quickstrider Moccasins",quality=4,slot="Feet, Mail",dropRate="16%",armorKey="MAIL"},
  {itemID=30878,name="Glimmering Steel Mantle",quality=4,slot="Shoulder, Plate",dropRate="16%",armorKey="PLATE"},
  {itemID=30874,name="The Unbreakable Will",quality=4,slot="One-Hand, Sword",dropRate="16%",weaponKey="SWORD_1H"},
  {itemID=30881,name="Blade of Infamy",quality=4,slot="One-Hand, Sword",dropRate="15%",weaponKey="SWORD_1H"},
  {itemID=30883,name="Pillar of Ferocity",quality=4,slot="Staff",dropRate="16%",weaponKey="STAFF"},
  {itemID=30882,name="Bastion of Light",quality=4,slot="Shield",dropRate="15%",armorKey="SHIELD"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Kaz'rogal",npcID=17888,level="??",lootByMode={["normal"]={
  {itemID=30895,name="Angelista's Sash",quality=4,slot="Waist, Cloth",dropRate="16%",armorKey="CLOTH"},
  {itemID=30916,name="Leggings of Channeled Elements",quality=4,slot="Legs, Cloth",dropRate="17%",armorKey="CLOTH"},
  {itemID=30894,name="Blue Suede Shoes",quality=4,slot="Feet, Cloth",dropRate="16%",armorKey="CLOTH"},
  {itemID=30917,name="Razorfury Mantle",quality=4,slot="Shoulder, Leather",dropRate="17%",armorKey="LEATHER"},
  {itemID=30914,name="Belt of the Crescent Moon",quality=4,slot="Waist, Leather",dropRate="9%",armorKey="LEATHER"},
  {itemID=30891,name="Black Featherlight Boots",quality=4,slot="Feet, Leather",dropRate="14%",armorKey="LEATHER"},
  {itemID=30892,name="Beast-tamer's Shoulders",quality=4,slot="Shoulder, Mail",dropRate="15%",armorKey="MAIL"},
  {itemID=30919,name="Valestalker Girdle",quality=4,slot="Waist, Mail",dropRate="15%",armorKey="MAIL"},
  {itemID=30893,name="Sun-touched Chain Leggings",quality=4,slot="Legs, Mail",dropRate="15%",armorKey="MAIL"},
  {itemID=30915,name="Belt of Seething Fury",quality=4,slot="Waist, Plate",dropRate="17%",armorKey="PLATE"},
  {itemID=30918,name="Hammer of Atonement",quality=4,slot="Main Hand, Mace",dropRate="17%",weaponKey="MACE_1H"},
  {itemID=30889,name="Kaz'rogal's Hardened Heart",quality=4,slot="Shield",dropRate="16%",armorKey="SHIELD"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Azgalor",npcID=17842,level="??",lootByMode={["normal"]={
  {itemID=30899,name="Don Rodrigo's Poncho",quality=4,slot="Chest, Leather",dropRate="15%",armorKey="LEATHER"},
  {itemID=30898,name="Shady Dealer's Pantaloons",quality=4,slot="Legs, Leather",dropRate="16%",armorKey="LEATHER"},
  {itemID=30900,name="Bow-stitched Leggings",quality=4,slot="Legs, Mail",dropRate="15%",armorKey="MAIL"},
  {itemID=30896,name="Glory of the Defender",quality=4,slot="Chest, Plate",dropRate="15%",armorKey="PLATE"},
  {itemID=30897,name="Girdle of Hope",quality=4,slot="Waist, Plate",dropRate="15%",armorKey="PLATE"},
  {itemID=30901,name="Boundless Agony",quality=4,slot="One-Hand, Dagger",dropRate="16%",weaponKey="DAGGER"},
  {itemID=31092,name="Gloves of the Forgotten Conqueror",quality=4,slot="Tier 6 Token",dropRate="74%"},
  {itemID=31094,name="Gloves of the Forgotten Protector",quality=4,slot="Tier 6 Token",dropRate="73%"},
  {itemID=31093,name="Gloves of the Forgotten Vanquisher",quality=4,slot="Tier 6 Token",dropRate="73%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Archimonde",npcID=17968,level="??",lootByMode={["normal"]={
  {itemID=30913,name="Robes of Rhonin",quality=4,slot="Chest, Cloth",dropRate="15%",armorKey="CLOTH"},
  {itemID=30912,name="Leggings of Eternity",quality=4,slot="Legs, Cloth",dropRate="15%",armorKey="CLOTH"},
  {itemID=30905,name="Midnight Chestguard",quality=4,slot="Chest, Leather",dropRate="14%",armorKey="LEATHER"},
  {itemID=30907,name="Mail of Fevered Pursuit",quality=4,slot="Chest, Mail",dropRate="15%",armorKey="MAIL"},
  {itemID=30904,name="Savior's Grasp",quality=4,slot="Chest, Plate",dropRate="14%",armorKey="PLATE"},
  {itemID=30903,name="Legguards of Endless Rage",quality=4,slot="Legs, Plate",dropRate="15%",armorKey="PLATE"},
  {itemID=30911,name="Scepter of Purification",quality=4,slot="Held in Off-Hand",dropRate="15%"},
  {itemID=30910,name="Tempest of Chaos",quality=4,slot="Main Hand, Sword",dropRate="14%",weaponKey="SWORD_1H"},
  {itemID=30902,name="Cataclysm's Edge",quality=4,slot="Two-Hand, Sword",dropRate="15%",weaponKey="SWORD_2H"},
  {itemID=30908,name="Apostle of Argus",quality=4,slot="Staff",dropRate="15%",weaponKey="STAFF"},
  {itemID=30909,name="Antonidas's Aegis of Rapt Concentration",quality=4,slot="Shield",dropRate="15%",armorKey="SHIELD"},
  {itemID=30906,name="Bristleblitz Striker",quality=4,slot="Bow",dropRate="16%",weaponKey="BOW"},
  {itemID=31097,name="Helm of the Forgotten Conqueror",quality=4,slot="Tier 6 Token",dropRate="70%"},
  {itemID=31095,name="Helm of the Forgotten Protector",quality=4,slot="Tier 6 Token",dropRate="72%"},
  {itemID=31096,name="Helm of the Forgotten Vanquisher",quality=4,slot="Tier 6 Token",dropRate="73%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=32590,name="Nethervoid Cloak",quality=4,slot="Back",dropRate="1%",equipLoc="INVTYPE_CLOAK"},
  {itemID=34010,name="Pepe's Shroud of Pacification",quality=4,slot="Back",dropRate="1%",equipLoc="INVTYPE_CLOAK"},
  {itemID=32609,name="Boots of the Divine Light",quality=4,slot="Feet, Cloth",dropRate="1%",armorKey="CLOTH"},
  {itemID=32592,name="Chestguard of Relentless Storms",quality=4,slot="Chest, Mail",dropRate="1%",armorKey="MAIL"},
  {itemID=32591,name="Choker of Serrated Blades",quality=4,slot="Neck",dropRate="1%"},
  {itemID=32589,name="Hellfire-Encased Pendant",quality=4,slot="Neck",dropRate="1%"},
  {itemID=34009,name="Hammer of Judgement",quality=4,slot="Main Hand, Mace",dropRate="1%",weaponKey="MACE_1H"},
  {itemID=32946,name="Claw of Molten Fury",quality=4,slot="Main Hand, Fist Weapon",dropRate="0.46%",weaponKey="FIST"},
  {itemID=32945,name="Fist of Molten Fury",quality=4,slot="Off Hand, Fist Weapon",dropRate="0.42%",weaponKey="FIST"},
  {itemID=32428,name="Heart of Darkness",quality=3,slot="Reagent",dropRate="16%"},
  {itemID=32897,name="Mark of the Illidari",quality=2,slot="Misc",dropRate="27%"},
  {itemID=32285,name="Design: Flashing Crimson Spinel",quality=4,slot="Jewelcrafting (375)",dropRate="4%"},
  {itemID=32296,name="Design: Great Lionseye",quality=4,slot="Jewelcrafting (375)",dropRate="3%"},
  {itemID=32303,name="Design: Inscribed Pyrestone",quality=4,slot="Jewelcrafting (375)",dropRate="3%"},
  {itemID=32295,name="Design: Mystic Lionseye",quality=4,slot="Jewelcrafting (375)",dropRate="4%"},
  {itemID=32298,name="Design: Shifting Shadowsong Amethyst",quality=4,slot="Jewelcrafting (375)",dropRate="4%"},
  {itemID=32297,name="Design: Sovereign Shadowsong Amethyst",quality=4,slot="Jewelcrafting (375)",dropRate="4%"},
  {itemID=32289,name="Design: Stormy Empyrean Sapphire",quality=4,slot="Jewelcrafting (375)",dropRate="4%"},
  {itemID=32307,name="Design: Veiled Pyrestone",quality=4,slot="Jewelcrafting (375)",dropRate="3%"}
}}}
D.companion["hyjal_summit"] = {location="Tanaris", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="High Warlord Naj'entus",npcID=22887,level="??",lootByMode={["normal"]={
  {itemID=32239,name="Slippers of the Seacaller",quality=4,slot="Feet, Cloth",dropRate="15%",armorKey="CLOTH"},
  {itemID=32240,name="Guise of the Tidal Lurker",quality=4,slot="Head, Leather",dropRate="16%",armorKey="LEATHER"},
  {itemID=32377,name="Mantle of Darkness",quality=4,slot="Shoulder, Leather",dropRate="15%",armorKey="LEATHER"},
  {itemID=32241,name="Helm of Soothing Currents",quality=4,slot="Head, Mail",dropRate="10%",armorKey="MAIL"},
  {itemID=32234,name="Fists of Mukoa",quality=4,slot="Hands, Mail",dropRate="16%",armorKey="MAIL"},
  {itemID=32242,name="Boots of Oceanic Fury",quality=4,slot="Feet, Mail",dropRate="6%",armorKey="MAIL"},
  {itemID=32232,name="Eternium Shell Bracers",quality=4,slot="Wrist, Plate",dropRate="16%",armorKey="PLATE"},
  {itemID=32243,name="Pearl Inlaid Boots",quality=4,slot="Feet, Plate",dropRate="10%",armorKey="PLATE"},
  {itemID=32245,name="Tide-stomper's Greaves",quality=4,slot="Feet, Plate",dropRate="7%",armorKey="PLATE"},
  {itemID=32238,name="Ring of Calming Waves",quality=4,slot="Ring",dropRate="16%"},
  {itemID=32247,name="Ring of Captured Storms",quality=4,slot="Ring",dropRate="16%"},
  {itemID=32237,name="The Maelstrom's Fury",quality=4,slot="Main Hand, Dagger",dropRate="15%",weaponKey="DAGGER"},
  {itemID=32236,name="Rising Tide",quality=4,slot="One-Hand, Axe",dropRate="16%",weaponKey="AXE_1H"},
  {itemID=32248,name="Halberd of Desolation",quality=4,slot="Polearm",dropRate="16%",weaponKey="POLEARM"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Supremus",npcID=22898,level="??",lootByMode={["normal"]={
  {itemID=32256,name="Waistwrap of Infinity",quality=4,slot="Waist, Cloth",dropRate="16%",armorKey="CLOTH"},
  {itemID=32252,name="Nether Shadow Tunic",quality=4,slot="Chest, Leather",dropRate="14%",armorKey="LEATHER"},
  {itemID=32259,name="Bands of the Coming Storm",quality=4,slot="Wrist, Mail",dropRate="6%",armorKey="MAIL"},
  {itemID=32251,name="Wraps of Precise Flight",quality=4,slot="Wrist, Mail",dropRate="15%",armorKey="MAIL"},
  {itemID=32258,name="Naturalist's Preserving Cinch",quality=4,slot="Waist, Mail",dropRate="9%",armorKey="MAIL"},
  {itemID=32250,name="Pauldrons of Abyssal Fury",quality=4,slot="Shoulder, Plate",dropRate="16%",armorKey="PLATE"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=32260,name="Choker of Endless Nightmares",quality=4,slot="Neck",dropRate="17%"},
  {itemID=32261,name="Band of the Abyssal Lord",quality=4,slot="Ring",dropRate="14%"},
  {itemID=32257,name="Idol of the White Stag",quality=4,slot="Relic, Idol",dropRate="15%",armorKey="IDOL"},
  {itemID=32254,name="The Brutalizer",quality=4,slot="One-Hand, Axe",dropRate="15%",weaponKey="AXE_1H"},
  {itemID=32262,name="Syphon of the Nathrezim",quality=4,slot="One-Hand, Mace",dropRate="16%",weaponKey="MACE_1H"},
  {itemID=32255,name="Felstone Bulwark",quality=4,slot="Shield",dropRate="15%",armorKey="SHIELD"},
  {itemID=32253,name="Legionkiller",quality=4,slot="Crossbow",dropRate="16%",weaponKey="CROSSBOW"}
}}}
bosses[#bosses + 1] = {name="Shade of Akama",npcID=22841,level="??",lootByMode={["normal"]={
  {itemID=32273,name="Amice of Brilliant Light",quality=4,slot="Shoulder, Cloth",dropRate="16%",armorKey="CLOTH"},
  {itemID=32270,name="Focused Mana Bindings",quality=4,slot="Wrist, Cloth",dropRate="15%",armorKey="CLOTH"},
  {itemID=32513,name="Wristbands of Divine Influence",quality=4,slot="Wrist, Cloth",dropRate="16%",armorKey="CLOTH"},
  {itemID=32265,name="Shadow-walker's Cord",quality=4,slot="Waist, Leather",dropRate="16%",armorKey="LEATHER"},
  {itemID=32271,name="Kilt of Immortal Nature",quality=4,slot="Legs, Leather",dropRate="14%",armorKey="LEATHER"},
  {itemID=32264,name="Shoulders of the Hidden Predator",quality=4,slot="Shoulder, Mail",dropRate="16%",armorKey="MAIL"},
  {itemID=32275,name="Spiritwalker Gauntlets",quality=4,slot="Hands, Mail",dropRate="9%",armorKey="MAIL"},
  {itemID=32276,name="Flashfire Girdle",quality=4,slot="Waist, Mail",dropRate="5%",armorKey="MAIL"},
  {itemID=32279,name="The Seeker's Wristguards",quality=4,slot="Wrist, Plate",dropRate="8%",armorKey="PLATE"},
  {itemID=32278,name="Grips of Silent Justice",quality=4,slot="Hands, Plate",dropRate="15%",armorKey="PLATE"},
  {itemID=32263,name="Praetorian's Legguards",quality=4,slot="Legs, Plate",dropRate="14%",armorKey="PLATE"},
  {itemID=32268,name="Myrmidon's Treads",quality=4,slot="Feet, Plate",dropRate="16%",armorKey="PLATE"},
  {itemID=32266,name="Ring of Deceitful Intent",quality=4,slot="Ring",dropRate="16%"},
  {itemID=32361,name="Blind-Seers Icon",quality=4,slot="Held in Off-Hand",dropRate="15%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Teron Gorefiend",npcID=22871,level="??",lootByMode={["normal"]={
  {itemID=32323,name="Shadowmoon Destroyer's Drape",quality=4,slot="Back",dropRate="17%",equipLoc="INVTYPE_CLOAK"},
  {itemID=32329,name="Cowl of Benevolence",quality=4,slot="Head, Cloth",dropRate="17%",armorKey="CLOTH"},
  {itemID=32327,name="Robe of the Shadow Council",quality=4,slot="Chest, Cloth",dropRate="15%",armorKey="CLOTH"},
  {itemID=32324,name="Insidious Bands",quality=4,slot="Wrist, Leather",dropRate="17%",armorKey="LEATHER"},
  {itemID=32328,name="Botanist's Gloves of Growth",quality=4,slot="Hands, Leather",dropRate="17%",armorKey="LEATHER"},
  {itemID=32510,name="Softstep Boots of Tracking",quality=4,slot="Feet, Mail",dropRate="15%",armorKey="MAIL"},
  {itemID=32280,name="Gauntlets of Enforcement",quality=4,slot="Hands, Plate",dropRate="15%",armorKey="PLATE"},
  {itemID=32512,name="Girdle of Lordaeron's Fallen",quality=4,slot="Waist, Plate",dropRate="19%",armorKey="PLATE"},
  {itemID=32330,name="Totem of Ancestral Guidance",quality=4,slot="Relic, Totem",dropRate="13%",armorKey="TOTEM"},
  {itemID=32348,name="Soul Cleaver",quality=4,slot="Two-Hand, Axe",dropRate="19%",weaponKey="AXE_2H"},
  {itemID=32326,name="Twisted Blades of Zarak",quality=4,slot="Thrown",dropRate="11%",weaponKey="THROWN"},
  {itemID=32325,name="Rifle of the Stoic Guardian",quality=4,slot="Gun",dropRate="14%",weaponKey="GUN"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Gurtogg Bloodboil",npcID=22948,level="??",lootByMode={["normal"]={
  {itemID=32337,name="Shroud of Forgiveness",quality=4,slot="Back",dropRate="16%",equipLoc="INVTYPE_CLOAK"},
  {itemID=32338,name="Blood-cursed Shoulderpads",quality=4,slot="Shoulder, Cloth",dropRate="15%",armorKey="CLOTH"},
  {itemID=32340,name="Garments of Temperance",quality=4,slot="Chest, Cloth",dropRate="15%",armorKey="CLOTH"},
  {itemID=32339,name="Belt of Primal Majesty",quality=4,slot="Waist, Leather",dropRate="14%",armorKey="LEATHER"},
  {itemID=32334,name="Vest of Mounting Assault",quality=4,slot="Chest, Mail",dropRate="15%",armorKey="MAIL"},
  {itemID=32342,name="Girdle of Mighty Resolve",quality=4,slot="Waist, Plate",dropRate="8%",armorKey="PLATE"},
  {itemID=32333,name="Girdle of Stability",quality=4,slot="Waist, Plate",dropRate="16%",armorKey="PLATE"},
  {itemID=32341,name="Leggings of Divine Retribution",quality=4,slot="Legs, Plate",dropRate="14%",armorKey="PLATE"},
  {itemID=32335,name="Unstoppable Aggressor's Ring",quality=4,slot="Ring",dropRate="16%"},
  {itemID=32501,name="Shadowmoon Insignia",quality=4,slot="Trinket",dropRate="15%"},
  {itemID=32269,name="Messenger of Fate",quality=4,slot="One-Hand, Dagger",dropRate="16%",weaponKey="DAGGER"},
  {itemID=32344,name="Staff of Immaculate Recovery",quality=4,slot="Staff",dropRate="15%",weaponKey="STAFF"},
  {itemID=32343,name="Wand of Prismatic Focus",quality=4,slot="Wand",dropRate="14%",weaponKey="WAND"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Essence of Souls",npcID=23420,level="??",lootByMode={["normal"]={
  {itemID=32353,name="Gloves of Unfailing Faith",quality=4,slot="Hands, Cloth",dropRate="17%",armorKey="CLOTH"},
  {itemID=32351,name="Elunite Empowered Bracers",quality=4,slot="Wrist, Leather",dropRate="8%",armorKey="LEATHER"},
  {itemID=32347,name="Grips of Damnation",quality=4,slot="Hands, Leather",dropRate="16%",armorKey="LEATHER"},
  {itemID=32352,name="Naturewarden's Treads",quality=4,slot="Feet, Leather",dropRate="9%",armorKey="LEATHER"},
  {itemID=32517,name="The Wavemender's Mantle",quality=4,slot="Shoulder, Mail",dropRate="17%",armorKey="MAIL"},
  {itemID=32346,name="Boneweave Girdle",quality=4,slot="Waist, Mail",dropRate="16%",armorKey="MAIL"},
  {itemID=32354,name="Crown of Empowered Fate",quality=4,slot="Head, Plate",dropRate="16%",armorKey="PLATE"},
  {itemID=32345,name="Dreadboots of the Legion",quality=4,slot="Feet, Plate",dropRate="15%",armorKey="PLATE"},
  {itemID=32349,name="Translucent Spellthread Necklace",quality=4,slot="Neck",dropRate="16%"},
  {itemID=32362,name="Pendant of Titans",quality=4,slot="Neck",dropRate="15%"},
  {itemID=32350,name="Touch of Inspiration",quality=4,slot="Held in Off-Hand",dropRate="16%"},
  {itemID=32332,name="Torch of the Damned",quality=4,slot="Two-Hand, Mace",dropRate="17%",weaponKey="MACE_2H"},
  {itemID=32363,name="Naaru-Blessed Life Rod",quality=4,slot="Wand",dropRate="14%",weaponKey="WAND"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Mother Shahraz",npcID=22947,level="??",lootByMode={["normal"]={
  {itemID=32367,name="Leggings of Devastation",quality=4,slot="Legs, Cloth",dropRate="16%",armorKey="CLOTH"},
  {itemID=32366,name="Shadowmaster's Boots",quality=4,slot="Feet, Leather",dropRate="15%",armorKey="LEATHER"},
  {itemID=32365,name="Heartshatter Breastplate",quality=4,slot="Chest, Plate",dropRate="15%",armorKey="PLATE"},
  {itemID=32370,name="Nadina's Pendant of Purity",quality=4,slot="Neck",dropRate="15%"},
  {itemID=32368,name="Tome of the Lightbringer",quality=4,slot="Relic, Libram",dropRate="15%",armorKey="LIBRAM"},
  {itemID=32369,name="Blade of Savagery",quality=4,slot="One-Hand, Sword",dropRate="15%",weaponKey="SWORD_1H"},
  {itemID=31101,name="Pauldrons of the Forgotten Conqueror",quality=4,slot="Tier 6 Token",dropRate="76%"},
  {itemID=31103,name="Pauldrons of the Forgotten Protector",quality=4,slot="Tier 6 Token",dropRate="80%"},
  {itemID=31102,name="Pauldrons of the Forgotten Vanquisher",quality=4,slot="Tier 6 Token",dropRate="77%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="The Illidari Council",npcID=22949,level="??",lootByMode={["normal"]={
  {itemID=32331,name="Cloak of the Illidari Council",quality=4,slot="Back",dropRate="16%",equipLoc="INVTYPE_CLOAK"},
  {itemID=32519,name="Belt of Divine Guidance",quality=4,slot="Waist, Cloth",dropRate="16%",armorKey="CLOTH"},
  {itemID=32518,name="Veil of Turning Leaves",quality=4,slot="Shoulder, Leather",dropRate="12%",armorKey="LEATHER"},
  {itemID=32376,name="Forest Prowler's Helm",quality=4,slot="Head, Mail",dropRate="17%",armorKey="MAIL"},
  {itemID=32373,name="Helm of the Illidari Shatterer",quality=4,slot="Head, Plate",dropRate="17%",armorKey="PLATE"},
  {itemID=32505,name="Madness of the Betrayer",quality=4,slot="Trinket",dropRate="16%"},
  {itemID=31098,name="Leggings of the Forgotten Conqueror",quality=4,slot="Tier 6 Token",dropRate="34%"},
  {itemID=31100,name="Leggings of the Forgotten Protector",quality=4,slot="Tier 6 Token",dropRate="33%"},
  {itemID=31099,name="Leggings of the Forgotten Vanquisher",quality=4,slot="Tier 6 Token",dropRate="34%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Illidan Stormrage",npcID=22917,level="??",lootByMode={["normal"]={
  {itemID=32524,name="Shroud of the Highborne",quality=4,slot="Back",dropRate="16%",equipLoc="INVTYPE_CLOAK"},
  {itemID=32525,name="Cowl of the Illidari High Lord",quality=4,slot="Head, Cloth",dropRate="15%",armorKey="CLOTH"},
  {itemID=32235,name="Cursed Vision of Sargeras",quality=4,slot="Head, Leather",dropRate="16%",armorKey="LEATHER"},
  {itemID=32521,name="Faceplate of the Impenetrable",quality=4,slot="Head, Plate",dropRate="14%",armorKey="PLATE"},
  {itemID=32497,name="Stormrage Signet Ring",quality=4,slot="Ring",dropRate="15%"},
  {itemID=32483,name="The Skull of Gul'dan",quality=4,slot="Trinket",dropRate="16%"},
  {itemID=32496,name="Memento of Tyrande",quality=4,slot="Trinket",dropRate="15%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"},
  {itemID=32837,name="Warglaive of Azzinoth",quality=5,slot="Main Hand, Sword, Classes: Warrior, Rogue",dropRate="4%",weaponKey="SWORD_1H",classes={ROGUE=true,WARRIOR=true}},
  {itemID=32838,name="Warglaive of Azzinoth",quality=5,slot="Off Hand, Sword, Classes: Warrior, Rogue",dropRate="4%",weaponKey="SWORD_1H",classes={ROGUE=true,WARRIOR=true}},
  {itemID=31089,name="Chestguard of the Forgotten Conqueror",quality=4,slot="Tier 6 Token",dropRate="78%"},
  {itemID=31091,name="Chestguard of the Forgotten Protector",quality=4,slot="Tier 6 Token",dropRate="79%"},
  {itemID=31090,name="Chestguard of the Forgotten Vanquisher",quality=4,slot="Tier 6 Token",dropRate="78%"},
  {itemID=32471,name="Shard of Azzinoth",quality=4,slot="One-Hand, Dagger",dropRate="16%",weaponKey="DAGGER"},
  {itemID=32500,name="Crystal Spire of Karabor",quality=4,slot="Main Hand, Mace",dropRate="15%",weaponKey="MACE_1H"},
  {itemID=32374,name="Zhar'doom, Greatstaff of the Devourer",quality=4,slot="Staff",dropRate="14%",weaponKey="STAFF"},
  {itemID=32375,name="Bulwark of Azzinoth",quality=4,slot="Shield",dropRate="14%",armorKey="SHIELD"},
  {itemID=32336,name="Black Bow of the Betrayer",quality=4,slot="Bow",dropRate="16%",weaponKey="BOW"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=32590,name="Nethervoid Cloak",quality=4,slot="Back",dropRate="1%",equipLoc="INVTYPE_CLOAK"},
  {itemID=34012,name="Shroud of the Final Stand",quality=4,slot="Back",dropRate="1%",equipLoc="INVTYPE_CLOAK"},
  {itemID=32609,name="Boots of the Divine Light",quality=4,slot="Feet, Cloth",dropRate="1%",armorKey="CLOTH"},
  {itemID=32593,name="Treads of the Den Mother",quality=4,slot="Feet, Leather",dropRate="1%",armorKey="LEATHER"},
  {itemID=32592,name="Chestguard of Relentless Storms",quality=4,slot="Chest, Mail",dropRate="1%",armorKey="MAIL"},
  {itemID=32608,name="Pillager's Gauntlets",quality=4,slot="Hands, Plate",dropRate="1%",armorKey="PLATE"},
  {itemID=32606,name="Girdle of the Lightbearer",quality=4,slot="Waist, Plate",dropRate="1%",armorKey="PLATE"},
  {itemID=32591,name="Choker of Serrated Blades",quality=4,slot="Neck",dropRate="1%"},
  {itemID=32589,name="Hellfire-Encased Pendant",quality=4,slot="Neck",dropRate="1%"},
  {itemID=32526,name="Band of Devastation",quality=4,slot="Ring",dropRate="1%"},
  {itemID=32528,name="Blessed Band of Karabor",quality=4,slot="Ring",dropRate="1%"},
  {itemID=32527,name="Ring of Ancient Knowledge",quality=4,slot="Ring",dropRate="2%"},
  {itemID=34009,name="Hammer of Judgement",quality=4,slot="Main Hand, Mace",dropRate="1%",weaponKey="MACE_1H"},
  {itemID=32943,name="Swiftsteel Bludgeon",quality=4,slot="One-Hand, Mace",dropRate="2%",weaponKey="MACE_1H"},
  {itemID=34011,name="Illidari Runeshield",quality=4,slot="Shield",dropRate="1%",armorKey="SHIELD"},
  {itemID=32228,name="Empyrean Sapphire",quality=4,slot="Gem",dropRate="12%"},
  {itemID=32231,name="Pyrestone",quality=4,slot="Gem",dropRate="8%"},
  {itemID=32229,name="Lionseye",quality=4,slot="Gem",dropRate="6%"},
  {itemID=32249,name="Seaspray Emerald",quality=4,slot="Gem",dropRate="9%"},
  {itemID=32230,name="Shadowsong Amethyst",quality=4,slot="Gem",dropRate="6%"},
  {itemID=32227,name="Crimson Spinel",quality=4,slot="Gem",dropRate="8%"},
  {itemID=32428,name="Heart of Darkness",quality=3,slot="Reagent",dropRate="16%"},
  {itemID=32897,name="Mark of the Illidari",quality=2,slot="Misc",dropRate="27%"}
}}}
D.companion["black_temple"] = {location="Shadowmoon Valley", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Kalecgos",npcID=24850,level="??",lootByMode={["normal"]={
  {itemID=34170,name="Pantaloons of Calming Strife",quality=4,slot="Legs, Cloth",armorKey="CLOTH"},
  {itemID=34386,name="Pantaloons of Growing Strife",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34169,name="Breeches of Natural Aggression",quality=4,slot="Legs, Leather",armorKey="LEATHER"},
  {itemID=34384,name="Breeches of Natural Splendor",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34168,name="Starstalker Legguards",quality=4,slot="Legs, Mail",armorKey="MAIL"},
  {itemID=34167,name="Legplates of the Holy Juggernaut",quality=4,slot="Legs, Plate",armorKey="PLATE"},
  {itemID=34382,name="Judicator's Legguards",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34166,name="Band of Lucent Beams",quality=4,slot="Ring"},
  {itemID=34165,name="Fang of Kalecgos",quality=4,slot="One-Hand, Dagger",weaponKey="DAGGER"},
  {itemID=34164,name="Dragonscale-Encrusted Longblade",quality=4,slot="One-Hand, Sword",weaponKey="SWORD_1H"},
  {itemID=34848,name="Bracers of the Forgotten Conqueror",quality=4,slot="Tier 6 Token",dropRate="10%"},
  {itemID=34851,name="Bracers of the Forgotten Protector",quality=4,slot="Tier 6 Token",dropRate="11%"},
  {itemID=34852,name="Bracers of the Forgotten Vanquisher",quality=4,slot="Tier 6 Token",dropRate="12%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Brutallus",npcID=24882,level="??",lootByMode={["normal"]={
  {itemID=34181,name="Leggings of Calamity",quality=4,slot="Legs, Cloth",dropRate="15%",armorKey="CLOTH"},
  {itemID=34180,name="Felfury Legplates",quality=4,slot="Legs, Plate",dropRate="13%",armorKey="PLATE"},
  {itemID=34381,name="Felstrength Legplates",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34178,name="Collar of the Pit Lord",quality=4,slot="Neck",dropRate="15%"},
  {itemID=34177,name="Clutch of Demise",quality=4,slot="Neck",dropRate="15%"},
  {itemID=34179,name="Heart of the Pit",quality=4,slot="Held in Off-Hand",dropRate="13%"},
  {itemID=34176,name="Reign of Misery",quality=4,slot="Main Hand, Mace",dropRate="17%",weaponKey="MACE_1H"},
  {itemID=34853,name="Belt of the Forgotten Conqueror",quality=4,slot="Tier 6 Token",dropRate="74%"},
  {itemID=34854,name="Belt of the Forgotten Protector",quality=4,slot="Tier 6 Token",dropRate="70%"},
  {itemID=34855,name="Belt of the Forgotten Vanquisher",quality=4,slot="Tier 6 Token",dropRate="75%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Felmyst",npcID=25038,level="??",lootByMode={["normal"]={
  {itemID=34352,name="Borderland Fortress Grips",quality=4,slot="Hands, Plate",dropRate="15%",armorKey="PLATE"},
  {itemID=34188,name="Leggings of the Immortal Night",quality=4,slot="Legs, Leather",dropRate="14%",armorKey="LEATHER"},
  {itemID=34385,name="Leggings of the Immortal Beast",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34186,name="Chain Links of the Tumultuous Storm",quality=4,slot="Legs, Mail",dropRate="15%",armorKey="MAIL"},
  {itemID=34383,name="Kilt of Spiritual Reconstruction",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34184,name="Brooch of the Highborne",quality=4,slot="Neck",dropRate="16%"},
  {itemID=34185,name="Sword Breaker's Bulwark",quality=4,slot="Shield",dropRate="16%",armorKey="SHIELD"},
  {itemID=34182,name="Grand Magister's Staff of Torrents",quality=4,slot="Staff",dropRate="17%",weaponKey="STAFF"},
  {itemID=34856,name="Boots of the Forgotten Conqueror",quality=4,slot="Tier 6 Token",dropRate="79%"},
  {itemID=34857,name="Boots of the Forgotten Protector",quality=4,slot="Tier 6 Token",dropRate="86%"},
  {itemID=34858,name="Boots of the Forgotten Vanquisher",quality=4,slot="Tier 6 Token",dropRate="77%"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="The Eredar Twins",npcID=25165,level="??",lootByMode={["normal"]={
  {itemID=34205,name="Shroud of Redeemed Souls",quality=4,slot="Back",dropRate="18%",equipLoc="INVTYPE_CLOAK"},
  {itemID=34190,name="Crimson Paragon's Cover",quality=4,slot="Back",dropRate="16%",equipLoc="INVTYPE_CLOAK"},
  {itemID=34210,name="Amice of the Convoker",quality=4,slot="Shoulder, Cloth",dropRate="19%",armorKey="CLOTH"},
  {itemID=34202,name="Shawl of Wonderment",quality=4,slot="Shoulder, Cloth",dropRate="23%",armorKey="CLOTH"},
  {itemID=34393,name="Shoulderpads of Knowledge's Pursuit",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34209,name="Spaulders of Reclamation",quality=4,slot="Shoulder, Leather",dropRate="20%",armorKey="LEATHER"},
  {itemID=34391,name="Spaulders of Devastation",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34195,name="Shoulderpads of Vehemence",quality=4,slot="Shoulder, Leather",dropRate="17%",armorKey="LEATHER"},
  {itemID=34392,name="Demontooth Shoulderpads",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34194,name="Mantle of the Golden Forest",quality=4,slot="Shoulder, Mail",dropRate="21%",armorKey="MAIL"},
  {itemID=34208,name="Equilibrium Epaulets",quality=4,slot="Shoulder, Mail",dropRate="19%",armorKey="MAIL"},
  {itemID=34390,name="Erupting Epaulets",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34192,name="Pauldrons of Perseverance",quality=4,slot="Shoulder, Plate",dropRate="19%",armorKey="PLATE"},
  {itemID=34388,name="Pauldrons of Berserking",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34193,name="Spaulders of the Thalassian Savior",quality=4,slot="Shoulder, Plate",dropRate="17%",armorKey="PLATE"},
  {itemID=34389,name="Spaulders of the Thalassian Defender",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=35290,name="Sin'dorei Pendant of Conquest",quality=4,slot="Neck",dropRate="33%"},
  {itemID=35291,name="Sin'dorei Pendant of Salvation",quality=4,slot="Neck",dropRate="32%"},
  {itemID=35292,name="Sin'dorei Pendant of Triumph",quality=4,slot="Neck",dropRate="32%"},
  {itemID=34204,name="Amulet of Unfettered Magics",quality=4,slot="Neck",dropRate="20%"},
  {itemID=34189,name="Band of Ruinous Delight",quality=4,slot="Ring",dropRate="18%"},
  {itemID=34206,name="Book of Highborne Hymns",quality=4,slot="Held in Off-Hand",dropRate="22%"},
  {itemID=34197,name="Shiv of Exsanguination",quality=4,slot="One-Hand, Dagger",dropRate="23%",weaponKey="DAGGER"},
  {itemID=34199,name="Archon's Gavel",quality=4,slot="Main Hand, Mace",dropRate="17%",weaponKey="MACE_1H"},
  {itemID=34203,name="Grip of Mannoroth",quality=4,slot="Off Hand, Fist Weapon",dropRate="20%",weaponKey="FIST"},
  {itemID=34198,name="Stanchion of Primal Instinct",quality=4,slot="Staff",dropRate="19%",weaponKey="STAFF"},
  {itemID=34196,name="Golden Bow of Quel'Thalas",quality=4,slot="Crossbow",dropRate="18%",weaponKey="CROSSBOW"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="M'uru",npcID=25741,level="??",lootByMode={["normal"]={
  {itemID=34232,name="Fel Conquerer Raiments",quality=4,slot="Chest, Cloth",dropRate="13%",armorKey="CLOTH"},
  {itemID=34233,name="Robes of Faltered Light",quality=4,slot="Chest, Cloth",dropRate="17%",armorKey="CLOTH"},
  {itemID=34399,name="Robes of Ghostly Hatred",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34212,name="Sunglow Vest",quality=4,slot="Chest, Leather",dropRate="14%",armorKey="LEATHER"},
  {itemID=34398,name="Utopian Tunic of Elune",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34211,name="Harness of Carnal Instinct",quality=4,slot="Chest, Leather",dropRate="15%",armorKey="LEATHER"},
  {itemID=34397,name="Bladed Chaos Tunic",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34234,name="Shadowed Gauntlets of Paroxysm",quality=4,slot="Hands, Leather",dropRate="18%",armorKey="LEATHER"},
  {itemID=34408,name="Gloves of the Forest Drifter",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34229,name="Garments of Serene Shores",quality=4,slot="Chest, Mail",dropRate="13%",armorKey="MAIL"},
  {itemID=34396,name="Garments of Crashing Shores",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34228,name="Vicious Hawkstrider Hauberk",quality=4,slot="Chest, Mail",dropRate="15%",armorKey="MAIL"},
  {itemID=34215,name="Warharness of Reckless Fury",quality=4,slot="Chest, Plate",dropRate="16%",armorKey="PLATE"},
  {itemID=34394,name="Breastplate of Agony's Aversion",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34240,name="Gauntlets of the Soothed Soul",quality=4,slot="Hands, Plate",dropRate="15%",armorKey="PLATE"},
  {itemID=34216,name="Heroic Judicator's Chestguard",quality=4,slot="Chest, Plate",dropRate="16%",armorKey="PLATE"},
  {itemID=34395,name="Noble Judicator's Chestguard",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34213,name="Ring of Hardened Resolve",quality=4,slot="Ring",dropRate="15%"},
  {itemID=34230,name="Ring of Omnipotence",quality=4,slot="Ring",dropRate="16%"},
  {itemID=35282,name="Sin'dorei Band of Dominance",quality=4,slot="Ring",dropRate="31%"},
  {itemID=35283,name="Sin'dorei Band of Salvation",quality=4,slot="Ring",dropRate="31%"},
  {itemID=35284,name="Sin'dorei Band of Triumph",quality=4,slot="Ring",dropRate="34%"},
  {itemID=34427,name="Blackened Naaru Sliver",quality=4,slot="Trinket",dropRate="13%"},
  {itemID=34430,name="Glimmering Naaru Sliver",quality=4,slot="Trinket",dropRate="16%"},
  {itemID=34429,name="Shifting Naaru Sliver",quality=4,slot="Trinket",dropRate="15%"},
  {itemID=34428,name="Steely Naaru Sliver",quality=4,slot="Trinket",dropRate="15%"},
  {itemID=34214,name="Muramasa",quality=4,slot="One-Hand, Sword",dropRate="16%",weaponKey="SWORD_1H"},
  {itemID=34231,name="Aegis of Angelic Fortune",quality=4,slot="Shield",dropRate="14%",armorKey="SHIELD"},
  {itemID=29434,name="Badge of Justice",quality=4,slot="Token",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Kil'jaeden",npcID=25315,level="??",lootByMode={["normal"]={
  {itemID=34241,name="Cloak of Unforgivable Sin",quality=4,slot="Back",dropRate="16%",equipLoc="INVTYPE_CLOAK"},
  {itemID=34242,name="Tattered Cape of Antonidas",quality=4,slot="Back",dropRate="16%",equipLoc="INVTYPE_CLOAK"},
  {itemID=34339,name="Cowl of Light's Purity",quality=4,slot="Head, Cloth",dropRate="18%",armorKey="CLOTH"},
  {itemID=34405,name="Helm of Arcane Purity",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34340,name="Dark Conjuror's Collar",quality=4,slot="Head, Cloth",dropRate="20%",armorKey="CLOTH"},
  {itemID=34342,name="Handguards of the Dawn",quality=4,slot="Hands, Cloth",dropRate="19%",armorKey="CLOTH"},
  {itemID=34406,name="Gloves of Tyri's Power",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34344,name="Handguards of the Defiled Worlds",quality=4,slot="Hands, Cloth",dropRate="22%",armorKey="CLOTH"},
  {itemID=34244,name="Duplicitous Guise",quality=4,slot="Head, Leather",dropRate="17%",armorKey="LEATHER"},
  {itemID=34404,name="Mask of the Furry Hunter",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34245,name="Cover of Ursol the Wise",quality=4,slot="Head, Leather",dropRate="14%",armorKey="LEATHER"},
  {itemID=34403,name="Cover of Ursoc the Mighty",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34333,name="Coif of Alleria",quality=4,slot="Head, Mail",dropRate="14%",armorKey="MAIL"},
  {itemID=34332,name="Cowl of Gul'dan",quality=4,slot="Head, Mail",dropRate="14%",armorKey="MAIL"},
  {itemID=34402,name="Shroud of Chieftain Ner'zhul",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34343,name="Thalassian Ranger Gauntlets",quality=4,slot="Hands, Mail",dropRate="18%",armorKey="MAIL"},
  {itemID=34243,name="Helm of Burning Righteousness",quality=4,slot="Head, Plate",dropRate="21%",armorKey="PLATE"},
  {itemID=34401,name="Helm of Uther's Resolve",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34345,name="Crown of Anasterian",quality=4,slot="Head, Plate",dropRate="16%",armorKey="PLATE"},
  {itemID=34400,name="Crown of Dath'Remar",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34341,name="Borderland Paingrips",quality=4,slot="Hands, Plate",dropRate="18%",armorKey="PLATE"},
  {itemID=34334,name="Thori'dal, the Stars' Fury",quality=5,slot="Bow",dropRate="6%",weaponKey="BOW"},
  {itemID=34329,name="Crux of the Apocalypse",quality=4,slot="One-Hand, Dagger",dropRate="16%",weaponKey="DAGGER"},
  {itemID=34247,name="Apolyon, the Soul-Render",quality=4,slot="Two-Hand, Sword",dropRate="17%",weaponKey="SWORD_2H"},
  {itemID=34335,name="Hammer of Sanctification",quality=4,slot="Main Hand, Mace",dropRate="20%",weaponKey="MACE_1H"},
  {itemID=34331,name="Hand of the Deceiver",quality=4,slot="Main Hand, Fist Weapon",dropRate="17%",weaponKey="FIST"},
  {itemID=34336,name="Sunflare",quality=4,slot="Main Hand, Dagger",dropRate="18%",weaponKey="DAGGER"},
  {itemID=34337,name="Golden Staff of the Sin'dorei",quality=4,slot="Staff",dropRate="14%",weaponKey="STAFF"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=34351,name="Tranquil Majesty Wraps",quality=4,slot="Hands, Leather",dropRate="1%",armorKey="LEATHER"},
  {itemID=34407,name="Tranquil Moonlight Wraps",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=34350,name="Gauntlets of the Ancient Shadowmoon",quality=4,slot="Hands, Mail",dropRate="2%",armorKey="MAIL"},
  {itemID=34409,name="Gauntlets of the Ancient Frostwolf",quality=4,slot="Tradable against sunmote + item above"},
  {itemID=35733,name="Ring of Harmonic Beauty",quality=4,slot="Ring",dropRate="8%"},
  {itemID=34183,name="Shivering Felspine",quality=4,slot="Two-Hand, Polearm",dropRate="1%",weaponKey="POLEARM"},
  {itemID=34346,name="Mounting Vengeance",quality=4,slot="Off Hand, Fist Weapon",dropRate="2%",weaponKey="FIST"},
  {itemID=34349,name="Blade of Life's Inevitability",quality=4,slot="Thrown",dropRate="2%",weaponKey="THROWN"},
  {itemID=34348,name="Wand of Cleansing Light",quality=4,slot="Wand",dropRate="4%",weaponKey="WAND"},
  {itemID=34347,name="Wand of the Demonsoul",quality=4,slot="Wand",dropRate="2%",weaponKey="WAND"},
  {itemID=35273,name="Study of Advanced Smelting",quality=3,slot="Mining (375)",dropRate="3%"},
  {itemID=34664,name="Sunmote",quality=3,slot="Misc",dropRate="66%"},
  {itemID=32228,name="Empyrean Sapphire",quality=4,slot="Gem",dropRate="12%"},
  {itemID=32231,name="Pyrestone",quality=4,slot="Gem",dropRate="8%"},
  {itemID=32229,name="Lionseye",quality=4,slot="Gem",dropRate="6%"},
  {itemID=32249,name="Seaspray Emerald",quality=4,slot="Gem",dropRate="9%"},
  {itemID=32230,name="Shadowsong Amethyst",quality=4,slot="Gem",dropRate="6%"},
  {itemID=32227,name="Crimson Spinel",quality=4,slot="Gem",dropRate="8%"},
  {itemID=35208,name="Plans: Sunblessed Gauntlets",quality=4,slot="Blacksmithing (365)",dropRate="0.25%"},
  {itemID=35210,name="Plans: Sunblessed Breastplate",quality=4,slot="Blacksmithing (365)",dropRate="0.25%"},
  {itemID=35209,name="Plans: Hard Khorium Battlefists",quality=4,slot="Blacksmithing (365)",dropRate="6%"},
  {itemID=35211,name="Plans: Hard Khorium Battleplate",quality=4,slot="Blacksmithing (365)",dropRate="0.38%"}
}}}
D.companion["sunwell_plateau"] = {location="Isle of Quel'Danas", bosses=bosses}
end)()
