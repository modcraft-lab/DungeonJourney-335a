local _, DJ = ...
local D = DJ.Data
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Taragaman the Hungerer",npcID=11520,level="16",lootByMode={["normal"]={
  {itemID=14149,name="Subterranean Cape",quality=3,slot="Back",dropRate="31.59%",equipLoc="INVTYPE_CLOAK"},
  {itemID=14148,name="Crystalline Cuffs",quality=3,slot="Wrist, Cloth",dropRate="33.91%",armorKey="CLOTH"},
  {itemID=14145,name="Cursed Felblade",quality=3,slot="One-Hand, Sword",dropRate="15.98%",weaponKey="SWORD_1H"},
  {itemID=14540,name="Taragaman the Hungerer's Heart",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Zelemar the Wrathful",npcID=17830,level="20",lootByMode={["normal"]={
  {itemID=24225,name="Blood of the Wrathful",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Jergosh the Invoker",npcID=11518,level="16",lootByMode={["normal"]={
  {itemID=14150,name="Robe of Evocation",quality=3,slot="Chest, Cloth",dropRate="36.40%",armorKey="CLOTH"},
  {itemID=14147,name="Cavedweller Bracers",quality=3,slot="Wrist, Mail",dropRate="34.35%",armorKey="MAIL"},
  {itemID=14151,name="Chanting Blade",quality=3,slot="One-Hand, Dagger",dropRate="17.10%",weaponKey="DAGGER"}
}}}
D.companion["ragefire"] = {location="Orgrimmar", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Marisa du'Paige",npcID=599,level="18",lootByMode={["normal"]={
  {itemID=3019,name="Noble's Robe",quality=2,slot="Chest, Cloth",dropRate="22.4%",armorKey="CLOTH"},
  {itemID=4660,name="Walking Boots",quality=2,slot="Feet, Cloth",dropRate="71.4%",armorKey="CLOTH"}
}}}
bosses[#bosses + 1] = {name="Brainwashed Noble",npcID=596,level="18",lootByMode={["normal"]={
  {itemID=5967,name="Girdle of Nobility",quality=2,slot="Waist, Cloth",dropRate="70.4%",armorKey="CLOTH"},
  {itemID=3902,name="Staff of Nobles",quality=2,slot="Staff",dropRate="23.0%",weaponKey="STAFF"}
}}}
bosses[#bosses + 1] = {name="Foreman Thistlenettle",npcID=626,level="18",lootByMode={["normal"]={
  {itemID=1875,name="Thistlenettle's Badge",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Rhahk'Zor",npcID=644,level="19",lootByMode={["normal"]={
  {itemID=872,name="Rockslicer",quality=3,slot="Two-Hand, Axe",dropRate="3.13%",weaponKey="AXE_2H"},
  {itemID=5187,name="Rhahk'Zor's Hammer",quality=3,slot="Two-Hand, Mace",dropRate="77.98%",weaponKey="MACE_2H"}
}}}
bosses[#bosses + 1] = {name="Miner Johnson",npcID=3586,level="19",lootByMode={["normal"]={
  {itemID=5444,name="Miner's Cape",quality=3,slot="Back",dropRate="54.88%",equipLoc="INVTYPE_CLOAK"},
  {itemID=5443,name="Gold-plated Buckler",quality=3,slot="Shield",dropRate="37.21%",armorKey="SHIELD"}
}}}
bosses[#bosses + 1] = {name="Sneed's Shredder",npcID=642,level="20",lootByMode={["normal"]={
  {itemID=2169,name="Buzzer Blade",quality=3,slot="One-Hand, Dagger",dropRate="70.78%",weaponKey="DAGGER"},
  {itemID=1937,name="Buzz Saw",quality=3,slot="One-Hand, Sword",dropRate="8.75%",weaponKey="SWORD_1H"},
  {itemID=7365,name="Gnoam Sprecklesprocket",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Sneed",npcID=643,level="20",lootByMode={["normal"]={
  {itemID=5195,name="Gold-flecked Gloves",quality=3,slot="Hands, Cloth",dropRate="62.38%",armorKey="CLOTH"},
  {itemID=5194,name="Taskmaster Axe",quality=3,slot="Two-Hand, Axe",dropRate="26.23%",weaponKey="AXE_2H"},
  {itemID=5397,name="Defias Gunpowder",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Gilnid",npcID=1763,level="20",lootByMode={["normal"]={
  {itemID=5199,name="Smelting Pants",quality=3,slot="Legs, Leather",dropRate="51.37%",armorKey="LEATHER"},
  {itemID=1156,name="Lavishly Jeweled Ring",quality=3,slot="Ring",dropRate="35.02%"}
}}}
bosses[#bosses + 1] = {name="Captain Greenskin",npcID=647,level="20",lootByMode={["normal"]={
  {itemID=10403,name="Blackened Defias Belt",quality=3,slot="Waist, Leather",dropRate="23.26%",armorKey="LEATHER"},
  {itemID=5200,name="Impaling Harpoon",quality=3,slot="Polearm",dropRate="25.39%",weaponKey="POLEARM"},
  {itemID=5201,name="Emberstone Staff",quality=3,slot="Staff",dropRate="34.10%",weaponKey="STAFF"}
}}}
bosses[#bosses + 1] = {name="Mr. Smite",npcID=646,level="20",lootByMode={["normal"]={
  {itemID=5192,name="Thief's Blade",quality=3,slot="One-Hand, Sword",dropRate="34.96%",weaponKey="SWORD_1H"},
  {itemID=5196,name="Smite's Reaver",quality=3,slot="One-Hand, Axe",dropRate="33.95%",weaponKey="AXE_1H"},
  {itemID=7230,name="Smite's Mighty Hammer",quality=3,slot="Two-Hand, Mace",dropRate="17.27%",weaponKey="MACE_2H"}
}}}
bosses[#bosses + 1] = {name="Cookie",npcID=645,level="20",lootByMode={["normal"]={
  {itemID=5197,name="Cookie's Tenderizer",quality=3,slot="One-Hand, Mace",dropRate="49.62%",weaponKey="MACE_1H"},
  {itemID=5198,name="Cookie's Stirring Rod",quality=3,slot="Wand",dropRate="30.90%",weaponKey="WAND"},
  {itemID=8490,name="Cat Carrier (Siamese)",quality=1,slot="Pet",dropRate="12.38%"}
}}}
bosses[#bosses + 1] = {name="Edwin VanCleef",npcID=639,level="20",lootByMode={["normal"]={
  {itemID=5193,name="Cape of the Brotherhood",quality=3,slot="Back",dropRate="21.25%",equipLoc="INVTYPE_CLOAK"},
  {itemID=5202,name="Corsair's Overshirt",quality=3,slot="Chest, Cloth",dropRate="22.86%",armorKey="CLOTH"},
  {itemID=10399,name="Blackened Defias Armor",quality=3,slot="Chest, Leather",dropRate="14.77%",armorKey="LEATHER"},
  {itemID=5191,name="Cruel Barb",quality=3,slot="One-Hand, Sword",dropRate="14.17%",weaponKey="SWORD_1H"},
  {itemID=2874,name="An Unsent Letter",quality=1,slot="This Item Begins a Quest"},
  {itemID=3637,name="Head of VanCleef",quality=1,slot="Quest Item"}
}}}
D.companion["deadmines"] = {location="Westfall", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Kalldan Felmoon",npcID=5783,level="27",lootByMode={["normal"]={
  {itemID=6475,name="Pattern: Deviate Scale Gloves",quality=1,slot="Leatherworking (105)"},
  {itemID=6474,name="Pattern: Deviate Scale Cloak",quality=1,slot="Leatherworking (90)"}
}}}
bosses[#bosses + 1] = {name="Mad Magglish",npcID=3655,level="17",lootByMode={["normal"]={
  {itemID=5334,name="99-Year-Old Port",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Trigore the Lasher",npcID=3652,level="17",lootByMode={["normal"]={
  {itemID=5425,name="Runescale Girdle",quality=3,slot="Wrist, Mail",dropRate="50%",armorKey="MAIL"},
  {itemID=5426,name="Serpent's Kiss",quality=3,slot="One-Hand, Axe",dropRate="35%",weaponKey="AXE_1H"}
}}}
bosses[#bosses + 1] = {name="Boahn",npcID=3672,level="17",lootByMode={["normal"]={
  {itemID=5423,name="Boahn's Fang",quality=3,slot="Two-Hand, Axe",dropRate="28%",weaponKey="AXE_2H"},
  {itemID=5422,name="Brambleweed Leggings",quality=2,slot="Legs, Leather",dropRate="64%",armorKey="LEATHER"}
}}}
bosses[#bosses + 1] = {name="Lord Cobrahn",npcID=3669,level="20",lootByMode={["normal"]={
  {itemID=6465,name="Robe of the Moccasin",quality=3,slot="Chest, Cloth",dropRate="51.73%",armorKey="CLOTH"},
  {itemID=10410,name="Leggings of the Fang",quality=3,slot="Legs, Leather",dropRate="16.03%",armorKey="LEATHER"},
  {itemID=6460,name="Cobrahn's Grasp",quality=3,slot="Waist, Mail",dropRate="16.20%",armorKey="MAIL"}
}}}
bosses[#bosses + 1] = {name="Lady Anacondra",npcID=3671,level="20",lootByMode={["normal"]={
  {itemID=5404,name="Serpent's Shoulders",quality=3,slot="Shoulder, Leather",dropRate="58.61%",armorKey="LEATHER"},
  {itemID=10412,name="Belt of the Fang",quality=3,slot="Waist, Leather",dropRate="8.63%",armorKey="LEATHER"},
  {itemID=6446,name="Snakeskin Bag",quality=3,slot="10 Slot Bag",dropRate="6.61%"}
}}}
bosses[#bosses + 1] = {name="Kresh",npcID=3653,level="20",lootByMode={["normal"]={
  {itemID=13245,name="Kresh's Back",quality=3,slot="Shield",dropRate="9.17%",armorKey="SHIELD"},
  {itemID=6447,name="Worn Turtle Shell Shield",quality=3,slot="Shield",dropRate="63.66%",armorKey="SHIELD"}
}}}
bosses[#bosses + 1] = {name="Lord Pythas",npcID=3670,level="20",lootByMode={["normal"]={
  {itemID=6473,name="Armor of the Fang",quality=3,slot="Chest, Leather",dropRate="52.06%",armorKey="LEATHER"},
  {itemID=6472,name="Stinging Viper",quality=3,slot="One-Hand, Mace",dropRate="28.24%",weaponKey="MACE_1H"}
}}}
bosses[#bosses + 1] = {name="Skum",npcID=3674,level="20",lootByMode={["normal"]={
  {itemID=6449,name="Glowing Lizardscale Cloak",quality=3,slot="Back",dropRate="38.24%",equipLoc="INVTYPE_CLOAK"},
  {itemID=6448,name="Tail Spike",quality=3,slot="One-Hand, Dagger",dropRate="39.24%",weaponKey="DAGGER"}
}}}
bosses[#bosses + 1] = {name="Lord Serpentis",npcID=3673,level="21",lootByMode={["normal"]={
  {itemID=5970,name="Serpent Gloves",quality=3,slot="Hands, Cloth",dropRate="20.96%",armorKey="CLOTH"},
  {itemID=10411,name="Footpads of the Fang",quality=3,slot="Feet, Leather",dropRate="19.07%",armorKey="LEATHER"},
  {itemID=6459,name="Savage Trodders",quality=3,slot="Feet, Mail",dropRate="24.39%",armorKey="MAIL"},
  {itemID=6469,name="Venomstrike",quality=3,slot="Bow",dropRate="16.63%",weaponKey="BOW"}
}}}
bosses[#bosses + 1] = {name="Verdan the Everliving",npcID=5775,level="20",lootByMode={["normal"]={
  {itemID=6629,name="Sporid Cape",quality=3,slot="Back",dropRate="16.65%",equipLoc="INVTYPE_CLOAK"},
  {itemID=6631,name="Living Root",quality=3,slot="Staff",dropRate="34.47%",weaponKey="STAFF"},
  {itemID=6630,name="Seedcloud Buckler",quality=3,slot="Shield",dropRate="35.38%",armorKey="SHIELD"}
}}}
bosses[#bosses + 1] = {name="Mutanus the Devourer",npcID=3654,level="20",lootByMode={["normal"]={
  {itemID=6461,name="Slime-encrusted Pads",quality=3,slot="Shoulder, Cloth",dropRate="22.96%",armorKey="CLOTH"},
  {itemID=6627,name="Mutant Scale Breastplate",quality=3,slot="Chest, Mail",dropRate="18.33%",armorKey="MAIL"},
  {itemID=6463,name="Deep Fathom Ring",quality=3,slot="Ring",dropRate="21.99%"},
  {itemID=10441,name="Glowing Shard",quality=1,slot="This Item Begins a Quest"}
}}}
bosses[#bosses + 1] = {name="Deviate Faerie Dragon",npcID=5912,level="19",lootByMode={["normal"]={
  {itemID=6632,name="Feyscale Cloak",quality=3,slot="Back",dropRate="37.84%",equipLoc="INVTYPE_CLOAK"},
  {itemID=5243,name="Firebelcher",quality=3,slot="Wand",dropRate="39.65%",weaponKey="WAND"}
}}}
D.companion["wailing"] = {location="The Barrens", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Deathsworn Captain",npcID=3872,level="21",lootByMode={["normal"]={
  {itemID=6642,name="Phantom Armor",quality=3,slot="Chest, Mail",dropRate="30.49%",armorKey="MAIL"},
  {itemID=6641,name="Haunting Blade",quality=3,slot="Two-Hand, Sword",dropRate="58.60%",weaponKey="SWORD_2H"}
}}}
bosses[#bosses + 1] = {name="Rethilgore",npcID=3914,level="20",lootByMode={["normal"]={
  {itemID=5254,name="Rugged Spaulders",quality=3,slot="Shoulder, Leather",dropRate="84.73%",armorKey="LEATHER"}
}}}
bosses[#bosses + 1] = {name="Felsteed",npcID=304,level="1",lootByMode={["normal"]={
  {itemID=6341,name="Eerie Stable Lantern",quality=3,slot="Held in Off-Hand",dropRate="5.48%"},
  {itemID=932,name="Fel Steed Saddlebags",quality=1,slot="10 Slot Bag",dropRate="16.46%"}
}}}
bosses[#bosses + 1] = {name="Razorclaw the Butcher",npcID=3886,level="20",lootByMode={["normal"]={
  {itemID=6226,name="Bloody Apron",quality=3,slot="Chest, Cloth",dropRate="39.47%",armorKey="CLOTH"},
  {itemID=6633,name="Butcher's Slicer",quality=3,slot="One-Hand, Sword",dropRate="39.53%",weaponKey="SWORD_1H"},
  {itemID=1292,name="Butcher's Cleaver",quality=3,slot="One-Hand, Axe",dropRate="8.70%",weaponKey="AXE_1H"}
}}}
bosses[#bosses + 1] = {name="Baron Silverlaine",npcID=3887,level="20",lootByMode={["normal"]={
  {itemID=6321,name="Silverlaine's Family Seal",quality=3,slot="Ring",dropRate="18.91%"},
  {itemID=6323,name="Baron's Scepter",quality=3,slot="One-Hand, Mace",dropRate="37.93%",weaponKey="MACE_1H"}
}}}
bosses[#bosses + 1] = {name="Commander Springvale",npcID=4278,level="20",lootByMode={["normal"]={
  {itemID=3191,name="Arced War Axe",quality=3,slot="Two-Hand, Axe",dropRate="31.73%",weaponKey="AXE_2H"},
  {itemID=6320,name="Commander's Crest",quality=3,slot="Shield",dropRate="27.71%",armorKey="SHIELD"}
}}}
bosses[#bosses + 1] = {name="Odo the Blindwatcher",npcID=4279,level="21",lootByMode={["normal"]={
  {itemID=6319,name="Girdle of the Blindwatcher",quality=3,slot="Waist, Leather",dropRate="57.15%",armorKey="LEATHER"},
  {itemID=6318,name="Odo's Ley Staff",quality=3,slot="Staff",dropRate="29.97%",weaponKey="STAFF"}
}}}
bosses[#bosses + 1] = {name="Fenrus the Devourer",npcID=4274,level="21",lootByMode={["normal"]={
  {itemID=6340,name="Fenrus' Hide",quality=3,slot="Back",dropRate="58.02%",equipLoc="INVTYPE_CLOAK"},
  {itemID=3230,name="Black Wolf Bracers",quality=3,slot="Wrist, Leather",dropRate="14.76%",armorKey="LEATHER"}
}}}
bosses[#bosses + 1] = {name="Arugal's Voidwalker",npcID=4627,level="20",lootByMode={["normal"]={
  {itemID=5943,name="Rift Bracers",quality=3,slot="Wrist, Mail",dropRate="3%",armorKey="MAIL"}
}}}
bosses[#bosses + 1] = {name="Wolf Master Nandos",npcID=3927,level="21",lootByMode={["normal"]={
  {itemID=6314,name="Wolfmaster Cape",quality=3,slot="Back",dropRate="33.25%",equipLoc="INVTYPE_CLOAK"},
  {itemID=3748,name="Feline Mantle",quality=3,slot="Shoulder, Cloth",dropRate="48.55%",armorKey="CLOTH"}
}}}
bosses[#bosses + 1] = {name="Archmage Arugal",npcID=4275,level="21",lootByMode={["normal"]={
  {itemID=6324,name="Robes of Arugal",quality=3,slot="Chest, Cloth",dropRate="30.50%",armorKey="CLOTH"},
  {itemID=6392,name="Belt of Arugal",quality=3,slot="Waist, Cloth",dropRate="30.51%",armorKey="CLOTH"},
  {itemID=6220,name="Meteor Shard",quality=3,slot="One-Hand, Dagger",dropRate="15.78%",weaponKey="DAGGER"},
  {itemID=24224,name="Crate of Bloodforged Ingots",quality=1,slot="Quest Item"},
  {itemID=6895,name="Jordan's Smithing Hammer",quality=1,slot="Quest Item"},
  {itemID=6283,name="The Book of Ur",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=2292,name="Necrology Robes",quality=3,slot="Chest, Cloth",dropRate="0.01%",armorKey="CLOTH"},
  {itemID=1974,name="Mindthrust Bracers",quality=3,slot="Wrist, Cloth",dropRate="0.02%",armorKey="CLOTH"},
  {itemID=1489,name="Gloomshroud Armor",quality=3,slot="Chest, Leather",dropRate="0.01%",armorKey="LEATHER"},
  {itemID=1935,name="Assassin's Blade",quality=3,slot="One-Hand, Dagger",dropRate="0.01%",weaponKey="DAGGER"},
  {itemID=1482,name="Shadowfang",quality=3,slot="One-Hand, Sword",dropRate="0.01%",weaponKey="SWORD_1H"},
  {itemID=2205,name="Duskbringer",quality=3,slot="Two-Hand, Sword",dropRate="0.01%",weaponKey="SWORD_2H"},
  {itemID=2807,name="Guillotine Axe",quality=3,slot="One-Hand, Axe",dropRate="0.01%",weaponKey="AXE_1H"},
  {itemID=1318,name="Night Reaver",quality=3,slot="Two-Hand, Axe",dropRate="0.01%",weaponKey="AXE_2H"},
  {itemID=1483,name="Face Smasher",quality=3,slot="One-Hand, Mace",dropRate="0.02%",weaponKey="MACE_1H"},
  {itemID=3194,name="Black Malice",quality=3,slot="Two-Hand, Mace",dropRate="0.02%",weaponKey="MACE_2H"},
  {itemID=1484,name="Witching Stave",quality=3,slot="Staff",dropRate="0.01%",weaponKey="STAFF"}
}}}
D.companion["shadowfang"] = {location="Silverpine Forest", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Ghamoo-ra",npcID=4887,level="23",lootByMode={["normal"]={
  {itemID=6908,name="Ghamoo-ra's Bind",quality=3,slot="Waist, Cloth",dropRate="45.81%",armorKey="CLOTH"},
  {itemID=6907,name="Tortoise Armor",quality=3,slot="Chest, Mail",dropRate="30.59%",armorKey="MAIL"}
}}}
bosses[#bosses + 1] = {name="Lady Sarevess",npcID=4831,level="23",lootByMode={["normal"]={
  {itemID=888,name="Naga Battle Gloves",quality=3,slot="Hands, Leather",dropRate="33.72%",armorKey="LEATHER"},
  {itemID=11121,name="Darkwater Talwar",quality=3,slot="One-Hand, Sword",dropRate="33.10%",weaponKey="SWORD_1H"},
  {itemID=3078,name="Naga Heartpiercer",quality=3,slot="Bow",dropRate="16.87%",weaponKey="BOW"}
}}}
bosses[#bosses + 1] = {name="Gelihast",npcID=6243,level="24",lootByMode={["normal"]={
  {itemID=6906,name="Algae Fists",quality=3,slot="Hands, Mail",dropRate="38.24%",armorKey="MAIL"},
  {itemID=6905,name="Reef Axe",quality=3,slot="Two-Hand, Axe",dropRate="42.29%",weaponKey="AXE_2H"},
  {itemID=1470,name="Murloc Skin Bag",quality=1,slot="10 Slot Bag",dropRate="14.13%"}
}}}
bosses[#bosses + 1] = {name="Baron Aquanis",npcID=12876,level="24",lootByMode={["normal"]={
  {itemID=16782,name="Strange Water Globe",quality=2,slot="This Item Begins a Quest (Horde)",dropRate="90.35%",faction="Horde"},
  {itemID=16886,name="Outlaw Sabre",quality=3,slot="Quest Reward: One-Hand, Sword",weaponKey="SWORD_1H"},
  {itemID=16887,name="Witch's Finger",quality=3,slot="Quest Reward: Held in Off-Hand"}
}}}
bosses[#bosses + 1] = {name="Twilight Lord Kelris",npcID=4832,level="24",lootByMode={["normal"]={
  {itemID=6903,name="Gaze Dreamer Pants",quality=3,slot="Legs, Cloth",dropRate="31.90%",armorKey="CLOTH"},
  {itemID=1155,name="Rod of the Sleepwalker",quality=3,slot="Staff",dropRate="45.59%",weaponKey="STAFF"},
  {itemID=5881,name="Head of Kelris",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Old Serra'kis",npcID=4830,level="24",lootByMode={["normal"]={
  {itemID=6901,name="Glowing Thresher Cape",quality=3,slot="Back",dropRate="36.14%",equipLoc="INVTYPE_CLOAK"},
  {itemID=6902,name="Bands of Serra'kis",quality=3,slot="Wrist, Leather",dropRate="29.24%",armorKey="LEATHER"},
  {itemID=6904,name="Bite of Serra'kis",quality=3,slot="One-Hand, Dagger",dropRate="15.34%",weaponKey="DAGGER"}
}}}
bosses[#bosses + 1] = {name="Aku'mai",npcID=4829,level="24",lootByMode={["normal"]={
  {itemID=6910,name="Leech Pants",quality=3,slot="Legs, Cloth",dropRate="29.72%",armorKey="CLOTH"},
  {itemID=6911,name="Moss Cinch",quality=3,slot="Waist, Leather",dropRate="29.01%",armorKey="LEATHER"},
  {itemID=6909,name="Strike of the Hydra",quality=3,slot="Two-Hand, Sword",dropRate="14.46%",weaponKey="SWORD_2H"}
}}}
bosses[#bosses + 1] = {name="Quest Item",npcID=4829,level="30",lootByMode={["normal"]={
  {itemID=5359,name="Lorgalis Manuscript",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=16762,name="Fathom Core",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=1486,name="Tree Bark Jacket",quality=3,slot="Chest, Cloth",dropRate="0.02%",armorKey="CLOTH"},
  {itemID=3416,name="Martyr's Chain",quality=3,slot="Chest, Mail",dropRate="0.01%",armorKey="MAIL"},
  {itemID=1491,name="Ring of Precision",quality=3,slot="Ring",dropRate="0.01%"},
  {itemID=3413,name="Doomspike",quality=3,slot="One-Hand, Dagger",dropRate="0.01%",weaponKey="DAGGER"},
  {itemID=2567,name="Evocator's Blade",quality=3,slot="One-Hand, Dagger",dropRate="0.02%",weaponKey="DAGGER"},
  {itemID=3417,name="Onyx Claymore",quality=3,slot="Two-Hand, Sword",dropRate="0.01%",weaponKey="SWORD_2H"},
  {itemID=1454,name="Axe of the Enforcer",quality=3,slot="One-Hand, Axe",dropRate="0.01%",weaponKey="AXE_1H"},
  {itemID=1481,name="Grimclaw",quality=3,slot="One-Hand, Axe",dropRate="0.01%",weaponKey="AXE_1H"},
  {itemID=3414,name="Crested Scepter",quality=3,slot="One-Hand, Mace",dropRate="0.01%",weaponKey="MACE_1H"},
  {itemID=3415,name="Staff of the Friar",quality=3,slot="Staff",dropRate="0.02%",weaponKey="STAFF"},
  {itemID=2271,name="Staff of the Blessed Seer",quality=3,slot="Staff",dropRate="0.02%",weaponKey="STAFF"}
}}}
D.companion["blackfathom"] = {location="Ashenvale", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Targorr the Dread",npcID=1696,level="24",lootByMode={["normal"]={
  {itemID=3630,name="Head of Targorr",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Kam Deepfury",npcID=1666,level="25",lootByMode={["normal"]={
  {itemID=2280,name="Kam's Walking Stick",quality=3,slot="Staff",dropRate="0.62%",weaponKey="STAFF"},
  {itemID=3640,name="Head of Deepfury",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Bazil Thredd",npcID=1716,level="25",lootByMode={["normal"]={
  {itemID=2926,name="Head of Bazil Thredd",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Dextren Ward",npcID=1663,level="25",lootByMode={["normal"]={
  {itemID=3628,name="Hand of Dextren Ward",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Bruegal Ironknuckle",npcID=1720,level="25",lootByMode={["normal"]={
  {itemID=3228,name="Jimmied Handcuffs",quality=3,slot="Wrist, Mail",dropRate="54.73%",armorKey="MAIL"},
  {itemID=2942,name="Iron Knuckles",quality=3,slot="One-Hand, Fist Weapon",dropRate="18.18%",weaponKey="FIST"},
  {itemID=2941,name="Prison Shank",quality=3,slot="One-Hand, Dagger",dropRate="16.05%",weaponKey="DAGGER"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=2909,name="Red Wool Bandana",quality=1,slot="Quest Item"}
}}}
D.companion["stockade"] = {location="Stormwind City", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Namdo Bizzfizzle",npcID=2683,level="24",lootByMode={["normal"]={
  {itemID=14639,name="Schematic: Minor Recombobulator",quality=1,slot="Engineering (140)"}
}}}
bosses[#bosses + 1] = {name="Techbot",npcID=6231,level="26",lootByMode={["normal"]={
  {itemID=9444,name="Techbot CPU Shell",quality=1,slot="Shield",dropRate="69.3%",armorKey="SHIELD"},
  {itemID=9277,name="Techbot's Memory Core",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Grubbis",npcID=7361,level="28",lootByMode={["normal"]={
  {itemID=9445,name="Grubbis Paws",quality=3,slot="Hands, Mail",dropRate="9.22%",armorKey="MAIL"}
}}}
bosses[#bosses + 1] = {name="Viscous Fallout",npcID=7079,level="28",lootByMode={["normal"]={
  {itemID=9454,name="Acidic Walkers",quality=3,slot="Feet, Cloth",dropRate="54.02%",armorKey="CLOTH"},
  {itemID=9453,name="Toxic Revenger",quality=3,slot="One-Hand, Dagger",dropRate="19.05%",weaponKey="DAGGER"},
  {itemID=9452,name="Hydrocane",quality=3,slot="Staff",dropRate="18.25%",weaponKey="STAFF"}
}}}
bosses[#bosses + 1] = {name="Electrocutioner 6000",npcID=6235,level="28",lootByMode={["normal"]={
  {itemID=9448,name="Spidertank Oilrag",quality=3,slot="Wrist, Cloth",dropRate="28.37%",armorKey="CLOTH"},
  {itemID=9447,name="Electrocutioner Lagnut",quality=3,slot="Ring",dropRate="28.44%"},
  {itemID=9446,name="Electrocutioner Leg",quality=3,slot="One-Hand, Sword",dropRate="13.19%",weaponKey="SWORD_1H"},
  {itemID=6893,name="Workshop Key",quality=1,slot="Key"}
}}}
bosses[#bosses + 1] = {name="Crowd Pummeler 9-60",npcID=6229,level="28",lootByMode={["normal"]={
  {itemID=9450,name="Gnomebot Operating Boots",quality=3,slot="Feet, Leather",dropRate="60.45%",armorKey="LEATHER"},
  {itemID=9449,name="Manual Crowd Pummeler",quality=3,slot="Two-Hand, Mace",dropRate="33.14%",weaponKey="MACE_2H"}
}}}
bosses[#bosses + 1] = {name="Dark Iron Ambassador",npcID=6228,level="28",lootByMode={["normal"]={
  {itemID=9455,name="Emissary Cuffs",quality=3,slot="Wrist, Leather (has random enchantment)",dropRate="33.96%",armorKey="LEATHER"},
  {itemID=9457,name="Royal Diplomatic Scepter",quality=3,slot="One-Hand, Mace",dropRate="17.79%",weaponKey="MACE_1H"},
  {itemID=9456,name="Glass Shooter",quality=3,slot="Gun",dropRate="38.01%",weaponKey="GUN"}
}}}
bosses[#bosses + 1] = {name="Mekgineer Thermaplugg",npcID=7800,level="28",lootByMode={["normal"]={
  {itemID=9492,name="Electromagnetic Gigaflux Reactivator",quality=3,slot="Head, Cloth",dropRate="7.65%",armorKey="CLOTH"},
  {itemID=9461,name="Charged Gear",quality=3,slot="Ring (has random enchantment)",dropRate="28.49%"},
  {itemID=9459,name="Thermaplugg's Left Arm",quality=3,slot="Two-Hand, Axe",dropRate="18.05%",weaponKey="AXE_2H"},
  {itemID=9458,name="Thermaplugg's Central Core",quality=3,slot="Shield",dropRate="28.61%",armorKey="SHIELD"},
  {itemID=4415,name="Schematic: Craftsman's Monocle",quality=3,slot="Engineering (185)"},
  {itemID=4413,name="Schematic: Discombobulator Ray",quality=2,slot="Engineering (160)"},
  {itemID=4411,name="Schematic: Flame Deflector",quality=2,slot="Engineering (125)",dropRate="0.7%"},
  {itemID=7742,name="Schematic: Gnomish Cloaking Device",quality=1,slot="Engineering (200)"},
  {itemID=9299,name="Thermaplugg's Safe Combination",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=9508,name="Mechbuilder's Overalls",quality=3,slot="Chest, Cloth",dropRate="0.02%",armorKey="CLOTH"},
  {itemID=9491,name="Hotshot Pilot's Gloves",quality=3,slot="Hands, Cloth",dropRate="0.01%",armorKey="CLOTH"},
  {itemID=9509,name="Petrolspill Leggings",quality=3,slot="Legs, Leather",dropRate="0.01%",armorKey="LEATHER"},
  {itemID=9510,name="Caverndeep Trudgers",quality=3,slot="Feet, Mail",dropRate="0.01%",armorKey="MAIL"},
  {itemID=9490,name="Gizmotron Megachopper",quality=3,slot="Two-Hand, Sword",dropRate="0.01%",weaponKey="SWORD_2H"},
  {itemID=9485,name="Vibroblade",quality=3,slot="One-Hand, Axe",dropRate="0.01%",weaponKey="AXE_1H"},
  {itemID=9486,name="Supercharger Battle Axe",quality=3,slot="Two-Hand, Axe",dropRate="0.02%",weaponKey="AXE_2H"},
  {itemID=9488,name="Oscillating Power Hammer",quality=3,slot="One-Hand, Mace",dropRate="0.02%",weaponKey="MACE_1H"},
  {itemID=9487,name="Hi-tech Supergun",quality=3,slot="Gun",dropRate="0.01%",weaponKey="GUN"},
  {itemID=9327,name="Security DELTA Data Access Card",quality=2,slot="Misc",dropRate="1.41%"},
  {itemID=9326,name="Grime-Encrusted Ring",quality=1,slot="This Item Begins a Quest",dropRate="9.38%"},
  {itemID=9362,name="Brilliant Gold Ring",quality=2,slot="Quest Reward: Ring"},
  {itemID=9538,name="Talvash's Gold Ring",quality=3,slot="Quest Reward: Ring"}
}}}
D.companion["gnomeregan"] = {location="Dun Morogh", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Roogug",npcID=6168,level="26",lootByMode={["normal"]={
  {itemID=6841,name="Vial of Phlogiston",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Aggem Thorncurse",npcID=4424,level="27",lootByMode={["normal"]={
  {itemID=6681,name="Thornspike",quality=3,slot="One-Hand, Dagger",dropRate="57,12%",weaponKey="DAGGER"}
}}}
bosses[#bosses + 1] = {name="Death Speaker Jargba",npcID=4428,level="27",lootByMode={["normal"]={
  {itemID=6685,name="Death Speaker Mantle",quality=3,slot="Shoulder, Cloth",dropRate="40.42%",armorKey="CLOTH"},
  {itemID=6682,name="Death Speaker Robes",quality=3,slot="Chest, Cloth",dropRate="40.52%",armorKey="CLOTH"},
  {itemID=2816,name="Death Speaker Scepter",quality=3,slot="Main Hand, Mace",dropRate="7.72%",weaponKey="MACE_1H"}
}}}
bosses[#bosses + 1] = {name="Razorfen Spearhide",npcID=4438,level="26",lootByMode={["normal"]={
  {itemID=6679,name="Armor Piercer",quality=3,slot="Polearm",dropRate="43%",weaponKey="POLEARM"}
}}}
bosses[#bosses + 1] = {name="Overlord Ramtusk",npcID=4420,level="27",lootByMode={["normal"]={
  {itemID=6686,name="Tusken Helm",quality=3,slot="Head, Mail",dropRate="57.14%",armorKey="MAIL"},
  {itemID=6687,name="Corpsemaker",quality=3,slot="Two-Hand, Axe",dropRate="27.79%",weaponKey="AXE_2H"}
}}}
bosses[#bosses + 1] = {name="Agathelos the Raging",npcID=4422,level="27",lootByMode={["normal"]={
  {itemID=6690,name="Ferine Leggings",quality=3,slot="Legs, Leather",dropRate="49.21%",armorKey="LEATHER"},
  {itemID=6691,name="Swinetusk Shank",quality=3,slot="One-Hand, Dagger",dropRate="24.85%",weaponKey="DAGGER"}
}}}
bosses[#bosses + 1] = {name="Blind Hunter",npcID=4425,level="27",lootByMode={["normal"]={
  {itemID=6697,name="Batwing Mantle",quality=3,slot="Shoulder, Cloth",dropRate="27.65%",armorKey="CLOTH"},
  {itemID=6695,name="Stygian Bone Amulet",quality=3,slot="Neck",dropRate="22.24%"},
  {itemID=6696,name="Nightstalker Bow",quality=3,slot="Bow",dropRate="25.12%",weaponKey="BOW"}
}}}
bosses[#bosses + 1] = {name="Charlga Razorflank",npcID=4421,level="27",lootByMode={["normal"]={
  {itemID=6693,name="Agamaggan's Clutch",quality=3,slot="Ring",dropRate="32.15%"},
  {itemID=6692,name="Pronged Reaver",quality=3,slot="One-Hand, Axe",dropRate="15.43%",weaponKey="AXE_1H"},
  {itemID=6694,name="Heart of Agamaggan",quality=3,slot="Shield",dropRate="30.24%",armorKey="SHIELD"},
  {itemID=17008,name="Small Scroll",quality=1,slot="This Item Begins a Quest (Horde)",faction="Horde"},
  {itemID=5793,name="Razorflank's Heart",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=5792,name="Razorflank's Medallion",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Earthcaller Halmgar",npcID=4842,level="27",lootByMode={["normal"]={
  {itemID=6688,name="Whisperwind Headdress",quality=3,slot="Head, Leather",dropRate="43.75%",armorKey="LEATHER"},
  {itemID=6689,name="Wind Spirit Staff",quality=3,slot="Staff",dropRate="42.66%",weaponKey="STAFF"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=2264,name="Mantle of Thieves",quality=3,slot="Shoulder, Leather",dropRate="0.02%",armorKey="LEATHER"},
  {itemID=1978,name="Wolfclaw Gloves",quality=3,slot="Hands, Leather",dropRate="0.02%",armorKey="LEATHER"},
  {itemID=1488,name="Avenger's Armor",quality=3,slot="Chest, Mail",dropRate="0.01%",armorKey="MAIL"},
  {itemID=4438,name="Pugilist Bracers",quality=3,slot="Wrist, Mail",dropRate="0.01%",armorKey="MAIL"},
  {itemID=2039,name="Plains Ring",quality=3,slot="Ring",dropRate="0.02%"},
  {itemID=776,name="Vendetta",quality=3,slot="One-Hand, Dagger",dropRate="0.01%",weaponKey="DAGGER"},
  {itemID=1727,name="Sword of Decay",quality=3,slot="One-Hand, Sword",dropRate="0.02%",weaponKey="SWORD_1H"},
  {itemID=1975,name="Pysan's Old Greatsword",quality=3,slot="Two-Hand, Sword",dropRate="0.02%",weaponKey="SWORD_2H"},
  {itemID=1976,name="Slaghammer",quality=3,slot="Two-Hand, Mace",dropRate="0.02%",weaponKey="MACE_2H"},
  {itemID=2549,name="Staff of the Shade",quality=3,slot="Staff",dropRate="0.02%",weaponKey="STAFF"}
}}}
D.companion["razorfen_kraul"] = {location="The Barrens", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Interrogator Vishas",npcID=3983,level="32",lootByMode={["normal"]={
  {itemID=7683,name="Bloody Brass Knuckles",quality=3,slot="One-Hand, Fist Weapon",dropRate="66.1%",weaponKey="FIST"},
  {itemID=7682,name="Torturing Poker",quality=3,slot="One-Hand, Dagger",dropRate="5.56%",weaponKey="DAGGER"}
}}}
bosses[#bosses + 1] = {name="Bloodmage Thalnos",npcID=4543,level="32",lootByMode={["normal"]={
  {itemID=7684,name="Bloodmage Mantle",quality=3,slot="Shoulder, Cloth",dropRate="48.46%",armorKey="CLOTH"},
  {itemID=7685,name="Orb of the Forgotten Seer",quality=3,slot="Held in Off-Hand",dropRate="47.07%"}
}}}
bosses[#bosses + 1] = {name="Ironspine",npcID=6489,level="32",lootByMode={["normal"]={
  {itemID=7688,name="Ironspine's Ribcage",quality=3,slot="Chest, Mail",dropRate="32.91%",armorKey="MAIL"},
  {itemID=7686,name="Ironspine's Eye",quality=3,slot="Ring",dropRate="40.08%"},
  {itemID=7687,name="Ironspine's Fist",quality=3,slot="One-Hand, Mace",dropRate="20.34%",weaponKey="MACE_1H"}
}}}
bosses[#bosses + 1] = {name="Azshir the Sleepless",npcID=6490,level="32",lootByMode={["normal"]={
  {itemID=7709,name="Blighted Leggings",quality=3,slot="Legs, Cloth",dropRate="31.19%",armorKey="CLOTH"},
  {itemID=7731,name="Ghostshard Talisman",quality=3,slot="Neck",dropRate="32.71%"},
  {itemID=7708,name="Necrotic Wand",quality=3,slot="Wand",dropRate="30.72%",weaponKey="WAND"}
}}}
bosses[#bosses + 1] = {name="Fallen Champion",npcID=6488,level="33",lootByMode={["normal"]={
  {itemID=7691,name="Embalmed Shroud",quality=3,slot="Head, Cloth",dropRate="38.58%",armorKey="CLOTH"},
  {itemID=7690,name="Ebon Vise",quality=3,slot="Hands, Leather",dropRate="37.83%",armorKey="LEATHER"},
  {itemID=7689,name="Morbid Dawn",quality=3,slot="Two-Hand, Sword",dropRate="19.15%",weaponKey="SWORD_2H"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=7728,name="Beguiler Robes",quality=3,slot="Chest, Cloth",dropRate="0.01%",armorKey="CLOTH"},
  {itemID=7755,name="Flintrock Shoulders",quality=3,slot="Shoulder, Leather",dropRate="0.00%",armorKey="LEATHER"},
  {itemID=7727,name="Watchman Pauldrons",quality=3,slot="Shoulder, Leather",dropRate="0.01%",armorKey="LEATHER"},
  {itemID=7760,name="Warchief Kilt",quality=3,slot="Legs, Leather",dropRate="0.00%",armorKey="LEATHER"},
  {itemID=7754,name="Harbinger Boots",quality=3,slot="Feet, Leather",dropRate="0.01%",armorKey="LEATHER"},
  {itemID=5819,name="Sunblaze Coif",quality=3,slot="Head, Mail",dropRate="0.01%",armorKey="MAIL"},
  {itemID=7759,name="Archon Chestpiece",quality=3,slot="Chest, Mail",dropRate="0.00%",armorKey="MAIL"},
  {itemID=10328,name="Scarlet Chestpiece",quality=3,slot="Chest, Mail",dropRate="0.3%",armorKey="MAIL"},
  {itemID=10332,name="Scarlet Boots",quality=3,slot="Feet, Mail",dropRate="0.1%",armorKey="MAIL"},
  {itemID=2262,name="Mark of Kern",quality=3,slot="Ring",dropRate="0.01%"},
  {itemID=1992,name="Swampchill Fetish",quality=3,slot="Held in Off-Hand",dropRate="0.00%"},
  {itemID=10333,name="Scarlet Wristguards",quality=2,slot="Wrist, Mail",dropRate="1.6%",armorKey="MAIL"},
  {itemID=10331,name="Scarlet Gauntlets",quality=2,slot="Hands, Mail",dropRate="1.7%",armorKey="MAIL"},
  {itemID=10329,name="Scarlet Belt",quality=2,slot="Waist, Mail",dropRate="1.6%",armorKey="MAIL"},
  {itemID=5756,name="Sliverblade",quality=3,slot="One-Hand, Dagger",dropRate="0.01%",weaponKey="DAGGER"},
  {itemID=8225,name="Tainted Pierce",quality=3,slot="One-Hand, Sword",dropRate="0.01%",weaponKey="SWORD_1H"},
  {itemID=8226,name="The Butcher",quality=3,slot="One-Hand, Sword",dropRate="0.01%",weaponKey="SWORD_1H"},
  {itemID=7786,name="Headsplitter",quality=3,slot="One-Hand, Axe",dropRate="0.01%",weaponKey="AXE_1H"},
  {itemID=7761,name="Steelclaw Reaver",quality=3,slot="One-Hand, Axe",dropRate="0.01%",weaponKey="AXE_1H"},
  {itemID=7753,name="Bloodspiller",quality=3,slot="Two-Hand, Axe",dropRate="0.01%",weaponKey="AXE_2H"},
  {itemID=7752,name="Dreamslayer",quality=3,slot="One-Hand, Mace",dropRate="0.01%",weaponKey="MACE_1H"},
  {itemID=7736,name="Fight Club",quality=3,slot="One-Hand, Mace",dropRate="0.00%",weaponKey="MACE_1H"},
  {itemID=7730,name="Cobalt Crusher",quality=3,slot="Two-Hand, Mace",dropRate="0.01%",weaponKey="MACE_2H"},
  {itemID=7758,name="Ruthless Shiv",quality=3,slot="Polearm",dropRate="0.00%",weaponKey="POLEARM"},
  {itemID=7757,name="Windweaver Staff",quality=3,slot="Staff",dropRate="0.01%",weaponKey="STAFF"},
  {itemID=7787,name="Resplendent Guardian",quality=3,slot="Shield",dropRate="0.01%",armorKey="SHIELD"},
  {itemID=7729,name="Chesterfall Musket",quality=3,slot="Gun",dropRate="0.01%",weaponKey="GUN"}
}}}
D.companion["scarlet_graveyard"] = {location="Tirisfal Glades", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Houndmaster Loksey",npcID=3974,level="34",lootByMode={["normal"]={
  {itemID=7756,name="Dog Training Gloves",quality=3,slot="Hands, Leather",dropRate="53.66%",armorKey="LEATHER"},
  {itemID=7710,name="Loksey's Training Stick",quality=3,slot="Staff",dropRate="13.96%",weaponKey="STAFF"},
  {itemID=3456,name="Dog Whistle",quality=3,slot="Pet",dropRate="21.33%"}
}}}
bosses[#bosses + 1] = {name="Arcanist Doan",npcID=6487,level="35",lootByMode={["normal"]={
  {itemID=34227,name="Deadman's Hand",quality=4,slot="Ring"},
  {itemID=7712,name="Mantle of Doan",quality=3,slot="Shoulder, Cloth",dropRate="41.96%",armorKey="CLOTH"},
  {itemID=7711,name="Robe of Doan",quality=3,slot="Chest, Cloth",dropRate="42.86%",armorKey="CLOTH"},
  {itemID=7714,name="Hypnotic Blade",quality=3,slot="Main Hand, Dagger",dropRate="39.91%",weaponKey="DAGGER"},
  {itemID=7713,name="Illusionary Rod",quality=3,slot="Staff",dropRate="38.44%",weaponKey="STAFF"}
}}}
bosses[#bosses + 1] = {name="Doan's Strongbox",npcID=6487,level="39",lootByMode={["normal"]={
  {itemID=7146,name="The Scarlet Key",quality=2,slot="Key"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=7728,name="Beguiler Robes",quality=3,slot="Chest, Cloth",dropRate="0.01%",armorKey="CLOTH"},
  {itemID=7755,name="Flintrock Shoulders",quality=3,slot="Shoulder, Leather",dropRate="0.00%",armorKey="LEATHER"},
  {itemID=7727,name="Watchman Pauldrons",quality=3,slot="Shoulder, Leather",dropRate="0.01%",armorKey="LEATHER"},
  {itemID=7760,name="Warchief Kilt",quality=3,slot="Legs, Leather",dropRate="0.00%",armorKey="LEATHER"},
  {itemID=7754,name="Harbinger Boots",quality=3,slot="Feet, Leather",dropRate="0.01%",armorKey="LEATHER"},
  {itemID=5819,name="Sunblaze Coif",quality=3,slot="Head, Mail",dropRate="0.01%",armorKey="MAIL"},
  {itemID=7759,name="Archon Chestpiece",quality=3,slot="Chest, Mail",dropRate="0.00%",armorKey="MAIL"},
  {itemID=10328,name="Scarlet Chestpiece",quality=3,slot="Chest, Mail",dropRate="0.3%",armorKey="MAIL"},
  {itemID=10332,name="Scarlet Boots",quality=3,slot="Feet, Mail",dropRate="0.1%",armorKey="MAIL"},
  {itemID=2262,name="Mark of Kern",quality=3,slot="Ring",dropRate="0.01%"},
  {itemID=1992,name="Swampchill Fetish",quality=3,slot="Held in Off-Hand",dropRate="0.00%"},
  {itemID=10333,name="Scarlet Wristguards",quality=2,slot="Wrist, Mail",dropRate="1.6%",armorKey="MAIL"},
  {itemID=10331,name="Scarlet Gauntlets",quality=2,slot="Hands, Mail",dropRate="1.7%",armorKey="MAIL"},
  {itemID=10329,name="Scarlet Belt",quality=2,slot="Waist, Mail",dropRate="1.6%",armorKey="MAIL"},
  {itemID=5756,name="Sliverblade",quality=3,slot="One-Hand, Dagger",dropRate="0.01%",weaponKey="DAGGER"},
  {itemID=8225,name="Tainted Pierce",quality=3,slot="One-Hand, Sword",dropRate="0.01%",weaponKey="SWORD_1H"},
  {itemID=8226,name="The Butcher",quality=3,slot="One-Hand, Sword",dropRate="0.01%",weaponKey="SWORD_1H"},
  {itemID=7786,name="Headsplitter",quality=3,slot="One-Hand, Axe",dropRate="0.01%",weaponKey="AXE_1H"},
  {itemID=7761,name="Steelclaw Reaver",quality=3,slot="One-Hand, Axe",dropRate="0.01%",weaponKey="AXE_1H"},
  {itemID=7753,name="Bloodspiller",quality=3,slot="Two-Hand, Axe",dropRate="0.01%",weaponKey="AXE_2H"},
  {itemID=7752,name="Dreamslayer",quality=3,slot="One-Hand, Mace",dropRate="0.01%",weaponKey="MACE_1H"},
  {itemID=7736,name="Fight Club",quality=3,slot="One-Hand, Mace",dropRate="0.00%",weaponKey="MACE_1H"},
  {itemID=7730,name="Cobalt Crusher",quality=3,slot="Two-Hand, Mace",dropRate="0.01%",weaponKey="MACE_2H"},
  {itemID=7758,name="Ruthless Shiv",quality=3,slot="Polearm",dropRate="0.00%",weaponKey="POLEARM"},
  {itemID=7757,name="Windweaver Staff",quality=3,slot="Staff",dropRate="0.01%",weaponKey="STAFF"},
  {itemID=7787,name="Resplendent Guardian",quality=3,slot="Shield",dropRate="0.01%",armorKey="SHIELD"},
  {itemID=7729,name="Chesterfall Musket",quality=3,slot="Gun",dropRate="0.01%",weaponKey="GUN"}
}}}
D.companion["scarlet_library"] = {location="Tirisfal Glades", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Scarlet Monastery",level="42",lootByMode={["normal"]={
  {itemID=7719,name="Raging Berserker's Helm",quality=3,slot="Head, Mail",dropRate="30.62%",armorKey="MAIL"},
  {itemID=7718,name="Herod's Shoulder",quality=3,slot="Shoulder, Mail",dropRate="30.82%",armorKey="MAIL"},
  {itemID=10330,name="Scarlet Leggings",quality=3,slot="Legs, Mail",dropRate="12.75%",armorKey="MAIL"},
  {itemID=7717,name="Ravager",quality=3,slot="Two-Hand, Axe",dropRate="12.86%",weaponKey="AXE_2H"}
}}}
bosses[#bosses + 1] = {name="Scarlet Trainee",npcID=6575,level="30",lootByMode={["normal"]={
  {itemID=23192,name="Tabard of the Scarlet Crusade",quality=2,slot="Tabard",dropRate="0.4%"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=7728,name="Beguiler Robes",quality=3,slot="Chest, Cloth",dropRate="0.01%",armorKey="CLOTH"},
  {itemID=7755,name="Flintrock Shoulders",quality=3,slot="Shoulder, Leather",dropRate="0.00%",armorKey="LEATHER"},
  {itemID=7727,name="Watchman Pauldrons",quality=3,slot="Shoulder, Leather",dropRate="0.01%",armorKey="LEATHER"},
  {itemID=7760,name="Warchief Kilt",quality=3,slot="Legs, Leather",dropRate="0.00%",armorKey="LEATHER"},
  {itemID=7754,name="Harbinger Boots",quality=3,slot="Feet, Leather",dropRate="0.01%",armorKey="LEATHER"},
  {itemID=5819,name="Sunblaze Coif",quality=3,slot="Head, Mail",dropRate="0.01%",armorKey="MAIL"},
  {itemID=7759,name="Archon Chestpiece",quality=3,slot="Chest, Mail",dropRate="0.00%",armorKey="MAIL"},
  {itemID=10328,name="Scarlet Chestpiece",quality=3,slot="Chest, Mail",dropRate="0.3%",armorKey="MAIL"},
  {itemID=10332,name="Scarlet Boots",quality=3,slot="Feet, Mail",dropRate="0.1%",armorKey="MAIL"},
  {itemID=2262,name="Mark of Kern",quality=3,slot="Ring",dropRate="0.01%"},
  {itemID=1992,name="Swampchill Fetish",quality=3,slot="Held in Off-Hand",dropRate="0.00%"},
  {itemID=10333,name="Scarlet Wristguards",quality=2,slot="Wrist, Mail",dropRate="1.6%",armorKey="MAIL"},
  {itemID=10331,name="Scarlet Gauntlets",quality=2,slot="Hands, Mail",dropRate="1.7%",armorKey="MAIL"},
  {itemID=10329,name="Scarlet Belt",quality=2,slot="Waist, Mail",dropRate="1.6%",armorKey="MAIL"},
  {itemID=5756,name="Sliverblade",quality=3,slot="One-Hand, Dagger",dropRate="0.01%",weaponKey="DAGGER"},
  {itemID=8225,name="Tainted Pierce",quality=3,slot="One-Hand, Sword",dropRate="0.01%",weaponKey="SWORD_1H"},
  {itemID=8226,name="The Butcher",quality=3,slot="One-Hand, Sword",dropRate="0.01%",weaponKey="SWORD_1H"},
  {itemID=7786,name="Headsplitter",quality=3,slot="One-Hand, Axe",dropRate="0.01%",weaponKey="AXE_1H"},
  {itemID=7761,name="Steelclaw Reaver",quality=3,slot="One-Hand, Axe",dropRate="0.01%",weaponKey="AXE_1H"},
  {itemID=7753,name="Bloodspiller",quality=3,slot="Two-Hand, Axe",dropRate="0.01%",weaponKey="AXE_2H"},
  {itemID=7752,name="Dreamslayer",quality=3,slot="One-Hand, Mace",dropRate="0.01%",weaponKey="MACE_1H"},
  {itemID=7736,name="Fight Club",quality=3,slot="One-Hand, Mace",dropRate="0.00%",weaponKey="MACE_1H"},
  {itemID=7730,name="Cobalt Crusher",quality=3,slot="Two-Hand, Mace",dropRate="0.01%",weaponKey="MACE_2H"},
  {itemID=7758,name="Ruthless Shiv",quality=3,slot="Polearm",dropRate="0.00%",weaponKey="POLEARM"},
  {itemID=7757,name="Windweaver Staff",quality=3,slot="Staff",dropRate="0.01%",weaponKey="STAFF"},
  {itemID=7787,name="Resplendent Guardian",quality=3,slot="Shield",dropRate="0.01%",armorKey="SHIELD"},
  {itemID=7729,name="Chesterfall Musket",quality=3,slot="Gun",dropRate="0.01%",weaponKey="GUN"}
}}}
D.companion["scarlet_armory"] = {location="Tirisfal Glades", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="High Inquisitor Fairbanks",npcID=4542,level="40",lootByMode={["normal"]={
  {itemID=19507,name="Inquisitor's Shawl",quality=3,slot="Shoulder, Cloth",dropRate="15.94%",armorKey="CLOTH"},
  {itemID=19508,name="Branded Leather Bracers",quality=3,slot="Wrist, Leather",dropRate="16.17%",armorKey="LEATHER"},
  {itemID=19509,name="Dusty Mail Boots",quality=3,slot="Feet, Mail",dropRate="17.24%",armorKey="MAIL"}
}}}
bosses[#bosses + 1] = {name="Scarlet Commander Mograine",npcID=3976,level="40",lootByMode={["normal"]={
  {itemID=7724,name="Gauntlets of Divinity",quality=3,slot="Hands, Mail",dropRate="17.49%",armorKey="MAIL"},
  {itemID=10330,name="Scarlet Leggings",quality=3,slot="Legs, Mail",dropRate="12.95%",armorKey="MAIL"},
  {itemID=7723,name="Mograine's Might",quality=3,slot="Two-Hand, Mace",dropRate="17.13%",weaponKey="MACE_2H"},
  {itemID=7726,name="Aegis of the Scarlet Commander",quality=3,slot="Shield",dropRate="38.37%",armorKey="SHIELD"}
}}}
bosses[#bosses + 1] = {name="High Inquisitor Whitemane",npcID=3977,level="40",lootByMode={["normal"]={
  {itemID=7720,name="Whitemane's Chapeau",quality=3,slot="Head, Cloth",dropRate="34.01%",armorKey="CLOTH"},
  {itemID=7722,name="Triune Amulet",quality=3,slot="Neck",dropRate="33.23%"},
  {itemID=7721,name="Hand of Righteousness",quality=3,slot="Main Hand, Mace",dropRate="18.32%",weaponKey="MACE_1H"},
  {itemID=20976,name="Design: Citrine Pendant of Golden Healing",quality=2,slot="Jewelcrafting (190)",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=7728,name="Beguiler Robes",quality=3,slot="Chest, Cloth",dropRate="0.01%",armorKey="CLOTH"},
  {itemID=7755,name="Flintrock Shoulders",quality=3,slot="Shoulder, Leather",dropRate="0.00%",armorKey="LEATHER"},
  {itemID=7727,name="Watchman Pauldrons",quality=3,slot="Shoulder, Leather",dropRate="0.01%",armorKey="LEATHER"},
  {itemID=7760,name="Warchief Kilt",quality=3,slot="Legs, Leather",dropRate="0.00%",armorKey="LEATHER"},
  {itemID=7754,name="Harbinger Boots",quality=3,slot="Feet, Leather",dropRate="0.01%",armorKey="LEATHER"},
  {itemID=5819,name="Sunblaze Coif",quality=3,slot="Head, Mail",dropRate="0.01%",armorKey="MAIL"},
  {itemID=7759,name="Archon Chestpiece",quality=3,slot="Chest, Mail",dropRate="0.00%",armorKey="MAIL"},
  {itemID=10328,name="Scarlet Chestpiece",quality=3,slot="Chest, Mail",dropRate="0.3%",armorKey="MAIL"},
  {itemID=10332,name="Scarlet Boots",quality=3,slot="Feet, Mail",dropRate="0.1%",armorKey="MAIL"},
  {itemID=2262,name="Mark of Kern",quality=3,slot="Ring",dropRate="0.01%"},
  {itemID=1992,name="Swampchill Fetish",quality=3,slot="Held in Off-Hand",dropRate="0.00%"},
  {itemID=10333,name="Scarlet Wristguards",quality=2,slot="Wrist, Mail",dropRate="1.6%",armorKey="MAIL"},
  {itemID=10331,name="Scarlet Gauntlets",quality=2,slot="Hands, Mail",dropRate="1.7%",armorKey="MAIL"},
  {itemID=10329,name="Scarlet Belt",quality=2,slot="Waist, Mail",dropRate="1.6%",armorKey="MAIL"},
  {itemID=5756,name="Sliverblade",quality=3,slot="One-Hand, Dagger",dropRate="0.01%",weaponKey="DAGGER"},
  {itemID=8225,name="Tainted Pierce",quality=3,slot="One-Hand, Sword",dropRate="0.01%",weaponKey="SWORD_1H"},
  {itemID=8226,name="The Butcher",quality=3,slot="One-Hand, Sword",dropRate="0.01%",weaponKey="SWORD_1H"},
  {itemID=7786,name="Headsplitter",quality=3,slot="One-Hand, Axe",dropRate="0.01%",weaponKey="AXE_1H"},
  {itemID=7761,name="Steelclaw Reaver",quality=3,slot="One-Hand, Axe",dropRate="0.01%",weaponKey="AXE_1H"},
  {itemID=7753,name="Bloodspiller",quality=3,slot="Two-Hand, Axe",dropRate="0.01%",weaponKey="AXE_2H"},
  {itemID=7752,name="Dreamslayer",quality=3,slot="One-Hand, Mace",dropRate="0.01%",weaponKey="MACE_1H"},
  {itemID=7736,name="Fight Club",quality=3,slot="One-Hand, Mace",dropRate="0.00%",weaponKey="MACE_1H"},
  {itemID=7730,name="Cobalt Crusher",quality=3,slot="Two-Hand, Mace",dropRate="0.01%",weaponKey="MACE_2H"},
  {itemID=7758,name="Ruthless Shiv",quality=3,slot="Polearm",dropRate="0.00%",weaponKey="POLEARM"},
  {itemID=7757,name="Windweaver Staff",quality=3,slot="Staff",dropRate="0.01%",weaponKey="STAFF"},
  {itemID=7787,name="Resplendent Guardian",quality=3,slot="Shield",dropRate="0.01%",armorKey="SHIELD"},
  {itemID=7729,name="Chesterfall Musket",quality=3,slot="Gun",dropRate="0.01%",weaponKey="GUN"}
}}}
D.companion["scarlet_cathedral"] = {location="Tirisfal Glades", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Tuten'kash",npcID=7355,level="37",lootByMode={["normal"]={
  {itemID=10776,name="Silky Spider Cape",quality=3,slot="Back",dropRate="28.64%",equipLoc="INVTYPE_CLOAK"},
  {itemID=10777,name="Arachnid Gloves",quality=3,slot="Hands, Leather (has random enchantment)",dropRate="28.95%",armorKey="LEATHER"},
  {itemID=10775,name="Carapace of Tuten'kash",quality=3,slot="Chest, Plate",dropRate="24.87%",armorKey="PLATE"}
}}}
bosses[#bosses + 1] = {name="Henry Stern",npcID=8696,level="36",lootByMode={["normal"]={
  {itemID=3831,name="Recipe: Mighty Troll's Blood Potion",quality=2,slot="Alchemy (180)"}
}}}
bosses[#bosses + 1] = {name="Mordresh Fire Eye",npcID=7357,level="37",lootByMode={["normal"]={
  {itemID=10771,name="Deathmage Sash",quality=3,slot="Waist, Cloth",dropRate="27.92%",armorKey="CLOTH"},
  {itemID=10769,name="Glowing Eye of Mordresh",quality=3,slot="Neck",dropRate="29.11%"},
  {itemID=10770,name="Mordresh's Lifeless Skull",quality=3,slot="Held in Off-Hand",dropRate="29.59%"}
}}}
bosses[#bosses + 1] = {name="Glutton",npcID=8567,level="37",lootByMode={["normal"]={
  {itemID=10774,name="Fleshhide Shoulders",quality=3,slot="Shoulder, Leather",dropRate="42.15%",armorKey="LEATHER"},
  {itemID=10772,name="Glutton's Cleaver",quality=3,slot="One-Hand, Axe",dropRate="44.22%",weaponKey="AXE_1H"}
}}}
bosses[#bosses + 1] = {name="Ragglesnout",npcID=7354,level="37",lootByMode={["normal"]={
  {itemID=10768,name="Boar Champion's Belt",quality=3,slot="Waist, Mail",dropRate="31.40%",armorKey="MAIL"},
  {itemID=10758,name="X'caliboar",quality=3,slot="Two-Hand, Sword",dropRate="18.51%",weaponKey="SWORD_2H"},
  {itemID=10767,name="Savage Boar's Guard",quality=3,slot="Shield",dropRate="35.14%",armorKey="SHIELD"}
}}}
bosses[#bosses + 1] = {name="Amnennar the Coldbringer",npcID=7358,level="37",lootByMode={["normal"]={
  {itemID=10762,name="Robes of the Lich",quality=3,slot="Chest, Cloth",dropRate="29.52%",armorKey="CLOTH"},
  {itemID=10765,name="Bonefingers",quality=3,slot="Hands, Leather",armorKey="LEATHER"},
  {itemID=10764,name="Deathchill Armor",quality=3,slot="Chest, Mail",dropRate="24.24%",armorKey="MAIL"},
  {itemID=10763,name="Icemetal Barbute",quality=3,slot="Head, Plate",dropRate="28.66%",armorKey="PLATE"},
  {itemID=10761,name="Coldrage Dagger",quality=3,slot="One-Hand, Dagger",dropRate="13.89%",weaponKey="DAGGER"},
  {itemID=10420,name="Skull of the Coldbringer",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Plaguemaw the Rotting",npcID=7356,level="37",lootByMode={["normal"]={
  {itemID=10760,name="Swine Fists",quality=3,slot="Hands, Leather",dropRate="58.15%",armorKey="LEATHER"},
  {itemID=10766,name="Plaguerot Sprig",quality=3,slot="Wand, Classes: Mage",dropRate="29.98%",weaponKey="WAND",classes={MAGE=true}}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=10574,name="Corpseshroud",quality=3,slot="Head, Cloth",dropRate="0.01%",armorKey="CLOTH"},
  {itemID=10581,name="Death's Head Vestment",quality=3,slot="Chest, Cloth",dropRate="0.02%",armorKey="CLOTH"},
  {itemID=10578,name="Thoughtcast Boots",quality=3,slot="Feet, Cloth",dropRate="0.01%",armorKey="CLOTH"},
  {itemID=10583,name="Quillward Harness",quality=3,slot="Chest, Leather",dropRate="0.01%",armorKey="LEATHER"},
  {itemID=10582,name="Briar Tredders",quality=3,slot="Feet, Leather",dropRate="0.02%",armorKey="LEATHER"},
  {itemID=10584,name="Stormgale Fists",quality=3,slot="Hands, Mail",dropRate="0.02%",armorKey="MAIL"},
  {itemID=10573,name="Boneslasher",quality=3,slot="Two-Hand, Sword",dropRate="0.01%",weaponKey="SWORD_2H"},
  {itemID=10570,name="Manslayer",quality=3,slot="Two-Hand, Axe",dropRate="0.01%",weaponKey="AXE_2H"},
  {itemID=10571,name="Ebony Boneclub",quality=3,slot="One-Hand, Mace",dropRate="0.01%",weaponKey="MACE_1H"},
  {itemID=10567,name="Quillshooter",quality=3,slot="Bow",dropRate="0.02%",weaponKey="BOW"},
  {itemID=10572,name="Freezing Shard",quality=3,slot="Wand, Classes: Mage",dropRate="0.01%",weaponKey="WAND",classes={MAGE=true}}
}}}
D.companion["razorfen_downs"] = {location="The Barrens", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Digmaster Shovelphlange",npcID=7057,level="38",lootByMode={["normal"]={
  {itemID=9375,name="Expert Goldminer's Helmet",quality=3,slot="Head, Leather",dropRate="9.30%",armorKey="LEATHER"},
  {itemID=9378,name="Shovelphlange's Mining Axe",quality=3,slot="One-Hand, Axe",dropRate="13.50%",weaponKey="AXE_1H"},
  {itemID=9382,name="Tromping Miner's Boots",quality=2,slot="Feet, Leather",dropRate="70.70%",armorKey="LEATHER"}
}}}
bosses[#bosses + 1] = {name="Baelog",npcID=6906,level="41",lootByMode={["normal"]={
  {itemID=9401,name="Nordic Longshank",quality=3,slot="One-Hand, Sword",dropRate="8.89%",weaponKey="SWORD_1H"},
  {itemID=9400,name="Baelog's Shortbow",quality=3,slot="Bow",dropRate="46.52%",weaponKey="BOW"},
  {itemID=9399,name="Precision Arrow",quality=2,slot="Arrow",dropRate="78.62%"},
  {itemID=9394,name="Horned Viking Helmet",quality=3,slot="Head, Plate",dropRate="4.05%",armorKey="PLATE"},
  {itemID=9398,name="Worn Running Boots",quality=3,slot="Feet, Leather",dropRate="45.09%",armorKey="LEATHER"},
  {itemID=2459,name="Swiftness Potion",quality=1,slot="Potion"},
  {itemID=9404,name="Olaf's All Purpose Shield",quality=3,slot="Shield",dropRate="11.33%",armorKey="SHIELD"},
  {itemID=9403,name="Battered Viking Shield",quality=3,slot="Shield",dropRate="69.85%",armorKey="SHIELD"},
  {itemID=1177,name="Oil of Olaf",quality=1,slot="Potion",dropRate="76.54%"},
  {itemID=7740,name="Gni'kiv Medallion",quality=3,slot="Quest Item"},
  {itemID=7671,name="Shattered Necklace Topaz",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Revelosh",npcID=6910,level="39",lootByMode={["normal"]={
  {itemID=9390,name="Revelosh's Gloves",quality=3,slot="Hands, Cloth (has random enchantment)",dropRate="20.08%",armorKey="CLOTH"},
  {itemID=9389,name="Revelosh's Spaulders",quality=3,slot="Shoulder, Leather (has random enchantment)",dropRate="18.77%",armorKey="LEATHER"},
  {itemID=9388,name="Revelosh's Armguards",quality=3,slot="Wrist, Mail (has random enchantment)",dropRate="19.84%",armorKey="MAIL"},
  {itemID=9387,name="Revelosh's Boots",quality=3,slot="Feet, Plate (has random enchantment)",dropRate="20.53%",armorKey="PLATE"},
  {itemID=7741,name="The Shaft of Tsol",quality=3,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Ironaya",npcID=7228,level="39",lootByMode={["normal"]={
  {itemID=9407,name="Stoneweaver Leggings",quality=3,slot="Legs, Cloth",dropRate="31.02%",armorKey="CLOTH"},
  {itemID=9409,name="Ironaya's Bracers",quality=3,slot="Wrist, Mail (has random enchantment)",dropRate="32.71%",armorKey="MAIL"},
  {itemID=9408,name="Ironshod Bludgeon",quality=3,slot="Staff",dropRate="17.37%",weaponKey="STAFF"}
}}}
bosses[#bosses + 1] = {name="Ancient Stone Keeper",npcID=7206,level="40",lootByMode={["normal"]={
  {itemID=9411,name="Rockshard Pauldrons",quality=3,slot="Shoulder, Mail",dropRate="43.41%",armorKey="MAIL"},
  {itemID=9410,name="Cragfists",quality=3,slot="Hands, Plate (has random enchantment)",dropRate="41.61%",armorKey="PLATE"}
}}}
bosses[#bosses + 1] = {name="Galgann Firehammer",npcID=7291,level="45",lootByMode={["normal"]={
  {itemID=11311,name="Emberscale Cape",quality=3,slot="Back",dropRate="36.52%",equipLoc="INVTYPE_CLOAK"},
  {itemID=11310,name="Flameseer Mantle",quality=3,slot="Shoulder, Cloth",dropRate="17.35%",armorKey="CLOTH"},
  {itemID=9419,name="Galgann's Firehammer",quality=3,slot="One-Hand, Mace",dropRate="18.10%",weaponKey="MACE_1H"},
  {itemID=9412,name="Galgann's Fireblaster",quality=3,slot="Gun",dropRate="17.10%",weaponKey="GUN"}
}}}
bosses[#bosses + 1] = {name="Grimlok",npcID=4854,level="40",lootByMode={["normal"]={
  {itemID=9415,name="Grimlok's Tribal Vestments",quality=3,slot="Chest, Cloth",dropRate="36.51%",armorKey="CLOTH"},
  {itemID=9414,name="Oilskin Leggings",quality=3,slot="Legs, Leather",dropRate="29.78%",armorKey="LEATHER"},
  {itemID=9416,name="Grimlok's Charge",quality=3,slot="Polearm",dropRate="15.05%",weaponKey="POLEARM"},
  {itemID=7670,name="Shattered Necklace Sapphire",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Archaedas",npcID=2748,level="40",lootByMode={["normal"]={
  {itemID=11118,name="Archaedic Stone",quality=3,slot="Ring (has random enchantment)",dropRate="51.99%"},
  {itemID=9418,name="Stoneslayer",quality=3,slot="Two-Hand, Sword",dropRate="10.48%",weaponKey="SWORD_2H"},
  {itemID=9413,name="The Rockpounder",quality=3,slot="Two-Hand, Mace",dropRate="10.94%",weaponKey="MACE_2H"},
  {itemID=7672,name="Shattered Necklace Power Source",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=9397,name="Energy Cloak",quality=3,slot="Back",dropRate="0.01%",equipLoc="INVTYPE_CLOAK"},
  {itemID=9431,name="Papal Fez",quality=3,slot="Head, Cloth",dropRate="0.01%",armorKey="CLOTH"},
  {itemID=9429,name="Miner's Hat of the Deep",quality=3,slot="Head, Cloth",dropRate="0.01%",armorKey="CLOTH"},
  {itemID=9420,name="Adventurer's Pith Helmet",quality=3,slot="Head, Leather",dropRate="0.01%",armorKey="LEATHER"},
  {itemID=9406,name="Spirewind Fetter",quality=3,slot="Chest, Leather",dropRate="0.01%",armorKey="LEATHER"},
  {itemID=9428,name="Unearthed Bands",quality=3,slot="Wrist, Leather (has random enchantment)",dropRate="0.01%",armorKey="LEATHER"},
  {itemID=9430,name="Spaulders of a Lost Age",quality=3,slot="Shoulder, Mail",dropRate="0.00%",armorKey="MAIL"},
  {itemID=9396,name="Legguards of the Vault",quality=3,slot="Legs, Mail",armorKey="MAIL"},
  {itemID=9432,name="Skullplate Bracers",quality=3,slot="Wrist, Plate",dropRate="0.01%",armorKey="PLATE"},
  {itemID=9393,name="Beacon of Hope",quality=3,slot="Held in Off-Hand",dropRate="0.01%"},
  {itemID=7666,name="Shattered Necklace",quality=2,slot="This Item Begins a Quest"},
  {itemID=7673,name="Talvash's Enhancing Necklace",quality=3,slot="Quest Reward: Neck"},
  {itemID=9384,name="Stonevault Shiv",quality=3,slot="One-Hand, Dagger",dropRate="0.01%",weaponKey="DAGGER"},
  {itemID=9392,name="Annealed Blade",quality=3,slot="One-Hand, Sword",dropRate="0.01%",weaponKey="SWORD_1H"},
  {itemID=9424,name="Ginn-su Sword",quality=3,slot="One-Hand, Sword",dropRate="0.01%",weaponKey="SWORD_1H"},
  {itemID=9465,name="Digmaster 5000",quality=3,slot="One-Hand, Axe",dropRate="0.01%",weaponKey="AXE_1H"},
  {itemID=9383,name="Obsidian Cleaver",quality=3,slot="Two-Hand, Axe",dropRate="0.01%",weaponKey="AXE_2H"},
  {itemID=9425,name="Pendulum of Doom",quality=3,slot="Two-Hand, Axe",dropRate="0.01%",weaponKey="AXE_2H"},
  {itemID=9386,name="Excavator's Brand",quality=3,slot="One-Hand, Mace",dropRate="0.01%",weaponKey="MACE_1H"},
  {itemID=9427,name="Stonevault Bonebreaker",quality=3,slot="One-Hand, Mace",dropRate="0.01%",weaponKey="MACE_1H"},
  {itemID=9423,name="The Jackhammer",quality=3,slot="Two-Hand, Mace",dropRate="0.01%",weaponKey="MACE_2H"},
  {itemID=9391,name="The Shoveler",quality=3,slot="Two-Hand, Mace, Warrior",dropRate="0.01%",weaponKey="MACE_2H",classes={WARRIOR=true}},
  {itemID=9381,name="Earthen Rod",quality=3,slot="Wand",dropRate="0.01%",weaponKey="WAND"},
  {itemID=9426,name="Monolithic Bow",quality=3,slot="Bow",dropRate="0.01%",weaponKey="BOW"},
  {itemID=9422,name="Shadowforge Bushmaster",quality=3,slot="Gun",dropRate="0.01%",weaponKey="GUN"}
}}}
D.companion["uldaman"] = {location="Badlands", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Antu'sul",npcID=8127,level="46",lootByMode={["normal"]={
  {itemID=9640,name="Vice Grips",quality=3,slot="Hands, Plate",dropRate="31.30%",armorKey="PLATE"},
  {itemID=9641,name="Lifeblood Amulet",quality=3,slot="Neck",dropRate="30.80%"},
  {itemID=9639,name="The Hand of Antu'sul",quality=3,slot="One-Hand, Mace",dropRate="15.47%",weaponKey="MACE_1H"},
  {itemID=9379,name="Sang'thraze the Deflector",quality=3,slot="One-Hand, Sword",dropRate="2.10%",weaponKey="SWORD_1H"},
  {itemID=9372,name="Sul'thraze the Lasher",quality=4,slot="Two-Hand, Sword",weaponKey="SWORD_2H"}
}}}
bosses[#bosses + 1] = {name="Theka the Martyr",npcID=7272,level="46",lootByMode={["normal"]={
  {itemID=10660,name="First Mosh'aru Tablet",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Witch Doctor Zum'rah",npcID=7271,level="46",lootByMode={["normal"]={
  {itemID=18083,name="Jumanza Grips",quality=3,slot="Hands, Cloth",dropRate="24.97%",armorKey="CLOTH"},
  {itemID=18082,name="Zum'rah's Vexing Cane",quality=3,slot="Staff",dropRate="11.98%",weaponKey="STAFF"}
}}}
bosses[#bosses + 1] = {name="Nekrum Gutchewer",npcID=7796,level="45",lootByMode={["normal"]={
  {itemID=9471,name="Nekrum's Medallion",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Shadowpriest Sezz'ziz",npcID=7275,level="46",lootByMode={["normal"]={
  {itemID=9470,name="Bad Mojo Mask",quality=3,slot="Head, Cloth",dropRate="18.69%",armorKey="CLOTH"},
  {itemID=9473,name="Jinxed Hoodoo Skin",quality=3,slot="Chest, Leather",dropRate="21.12%",armorKey="LEATHER"},
  {itemID=9474,name="Jinxed Hoodoo Kilt",quality=3,slot="Legs, Leather",dropRate="20.95%",armorKey="LEATHER"},
  {itemID=9475,name="Diabolic Skiver",quality=3,slot="Polearm",dropRate="20.06%",weaponKey="POLEARM"}
}}}
bosses[#bosses + 1] = {name="Dustwraith",npcID=10081,level="45",lootByMode={["normal"]={
  {itemID=12471,name="Desertwalker Cane",quality=3,slot="Held in Off-Hand",dropRate="17.71%"}
}}}
bosses[#bosses + 1] = {name="Sergeant Bly",npcID=7604,level="45",lootByMode={["normal"]={
  {itemID=8548,name="Divino-matic Rod",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Sandfury Executioner",npcID=7274,level="46",lootByMode={["normal"]={
  {itemID=8444,name="Executioner's Key",quality=1,slot="Key"}
}}}
bosses[#bosses + 1] = {name="Hydromancer Velratha",npcID=7795,level="46",lootByMode={["normal"]={
  {itemID=9234,name="Tiara of the Deep",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=10661,name="Second Mosh'aru Tablet",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Gahz'rilla",npcID=7273,level="46",lootByMode={["normal"]={
  {itemID=9469,name="Gahz'rilla Scale Armor",quality=3,slot="Chest, Mail",dropRate="36.76%",armorKey="MAIL"},
  {itemID=9467,name="Gahz'rilla Fang",quality=3,slot="One-Hand, Dagger",dropRate="36.83%",weaponKey="DAGGER"},
  {itemID=8707,name="Gahz'rilla's Electrified Scale",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Chief Ukorz Sandscalp",npcID=7267,level="46",lootByMode={["normal"]={
  {itemID=9479,name="Embrace of the Lycan",quality=3,slot="Head, Leather",dropRate="8.97%",armorKey="LEATHER"},
  {itemID=9476,name="Big Bad Pauldrons",quality=3,slot="Shoulder, Plate",dropRate="28.17%",armorKey="PLATE"},
  {itemID=9478,name="Ripsaw",quality=3,slot="One-Hand, Axe",dropRate="19.78%",weaponKey="AXE_1H"},
  {itemID=9477,name="The Chief's Enforcer",quality=3,slot="Staff",dropRate="22.33%",weaponKey="STAFF"},
  {itemID=11086,name="Jang'thraze the Protector",quality=3,slot="Main Hand, Sword",dropRate="1.72%",weaponKey="SWORD_1H"},
  {itemID=9372,name="Sul'thraze the Lasher",quality=4,slot="Two-Hand Sword",weaponKey="SWORD_2H"}
}}}
bosses[#bosses + 1] = {name="Zerillis",npcID=10082,level="45",lootByMode={["normal"]={
  {itemID=12470,name="Sandstalker Ankleguards",quality=3,slot="Feet, Leather",dropRate="15.55%",armorKey="LEATHER"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=9512,name="Blackmetal Cape",quality=3,slot="Back",dropRate="0.02%",equipLoc="INVTYPE_CLOAK"},
  {itemID=9484,name="Spellshock Leggings",quality=3,slot="Legs, Cloth",dropRate="0.01%",armorKey="CLOTH"},
  {itemID=862,name="Runed Ring",quality=3,slot="Ring (has random enchantment)",dropRate="0.02%"},
  {itemID=6440,name="Brainlash",quality=3,slot="Ring",dropRate="0.01%"},
  {itemID=9243,name="Shriveled Heart",quality=2,slot="Neck"},
  {itemID=9523,name="Troll Temper",quality=1,slot="Quest Item"},
  {itemID=9238,name="Uncracked Scarab Shell",quality=1,slot="Quest Item"},
  {itemID=5616,name="Gutwrencher",quality=3,slot="One-Hand, Dagger",dropRate="0.01%",weaponKey="DAGGER"},
  {itemID=9511,name="Bloodletter Scalpel",quality=3,slot="One-Hand, Sword",dropRate="0.01%",weaponKey="SWORD_1H"},
  {itemID=9481,name="The Minotaur",quality=3,slot="Two-Hand, Axe",dropRate="0.01%",weaponKey="AXE_2H"},
  {itemID=9480,name="Eyegouger",quality=3,slot="Polearm",dropRate="0.01%",weaponKey="POLEARM"},
  {itemID=9482,name="Witch Doctor's Cane",quality=3,slot="Staff",dropRate="0.01%",weaponKey="STAFF"},
  {itemID=9483,name="Flaming Incinerator",quality=3,slot="Wand",dropRate="0.01%",weaponKey="WAND"},
  {itemID=2040,name="Troll Protector",quality=3,slot="Shield",dropRate="0.02%",armorKey="SHIELD"}
}}}
D.companion["zul_farrak"] = {location="Tanaris", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Noxxion",npcID=13282,level="46",lootByMode={["normal"]={
  {itemID=17746,name="Noxxion's Shackles",quality=3,slot="Wrist, Plate",dropRate="32.50%",armorKey="PLATE"},
  {itemID=17744,name="Heart of Noxxion",quality=3,slot="Trinket",dropRate="30.35%"},
  {itemID=17745,name="Noxious Shooter",quality=3,slot="Wand",dropRate="17.53%",weaponKey="WAND"},
  {itemID=17702,name="Celebrian Rod",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Razorlash",npcID=12258,level="46",lootByMode={["normal"]={
  {itemID=17750,name="Chloromesh Girdle",quality=3,slot="Waist, Cloth",dropRate="22.93%",armorKey="CLOTH"},
  {itemID=17748,name="Vinerot Sandals",quality=3,slot="Feet, Cloth",dropRate="20.60%",armorKey="CLOTH"},
  {itemID=17749,name="Phytoskin Spaulders",quality=3,slot="Shoulder, Leather",dropRate="22.09%",armorKey="LEATHER"},
  {itemID=17751,name="Brusslehide Leggings",quality=3,slot="Legs, Leather",dropRate="21.65%",armorKey="LEATHER"}
}}}
bosses[#bosses + 1] = {name="Lord Vyletongue",npcID=12236,level="44",lootByMode={["normal"]={
  {itemID=17755,name="Satyrmane Sash",quality=3,slot="Waist, Cloth",dropRate="25.71%",armorKey="CLOTH"},
  {itemID=17754,name="Infernal Trickster Leggings",quality=3,slot="Legs, Mail",dropRate="28.09%",armorKey="MAIL"},
  {itemID=17752,name="Satyr's Lash",quality=3,slot="One-Hand, Dagger",dropRate="23.14%",weaponKey="DAGGER"},
  {itemID=17703,name="Celebrian Diamond",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Meshlok the Harvester",npcID=12237,level="46",lootByMode={["normal"]={
  {itemID=17741,name="Nature's Embrace",quality=3,slot="Chest, Cloth",dropRate="30.34%",armorKey="CLOTH"},
  {itemID=17742,name="Fungus Shroud Armor",quality=3,slot="Chest, Leather",dropRate="31.37%",armorKey="LEATHER"},
  {itemID=17767,name="Bloomsprout Headpiece",quality=3,slot="Head, Mail",dropRate="28.32%",armorKey="MAIL"}
}}}
bosses[#bosses + 1] = {name="Celebras the Cursed",npcID=12225,level="46",lootByMode={["normal"]={
  {itemID=17739,name="Grovekeeper's Drape",quality=3,slot="Back",dropRate="30.32%",equipLoc="INVTYPE_CLOAK"},
  {itemID=17740,name="Soothsayer's Headdress",quality=3,slot="Head, Leather",dropRate="28.59%",armorKey="LEATHER"},
  {itemID=17738,name="Claw of Celebras",quality=3,slot="Off Hand, Fist Weapon",dropRate="28.22%",weaponKey="FIST"}
}}}
bosses[#bosses + 1] = {name="Landslide",npcID=12203,level="48",lootByMode={["normal"]={
  {itemID=17736,name="Rockgrip Gauntlets",quality=3,slot="Hands, Mail",dropRate="23.09%",armorKey="MAIL"},
  {itemID=17734,name="Helm of the Mountain",quality=3,slot="Head, Plate",dropRate="20.87%",armorKey="PLATE"},
  {itemID=17737,name="Cloud Stone",quality=3,slot="Held in Off-Hand",dropRate="19.99%"},
  {itemID=17943,name="Fist of Stone",quality=3,slot="One-Hand, Mace",dropRate="16.58%",weaponKey="MACE_1H"}
}}}
bosses[#bosses + 1] = {name="Tinkerer Gizlock",npcID=13601,level="48",lootByMode={["normal"]={
  {itemID=17719,name="Inventor's Focal Sword",quality=3,slot="One-Hand, Sword",dropRate="27.44%",weaponKey="SWORD_1H"},
  {itemID=17718,name="Gizlock's Hypertech Buckler",quality=3,slot="Shield",dropRate="30.61%",armorKey="SHIELD"},
  {itemID=17717,name="Megashot Rifle",quality=3,slot="Gun",dropRate="27.23%",weaponKey="GUN"}
}}}
bosses[#bosses + 1] = {name="Rotgrip",npcID=13596,level="48",lootByMode={["normal"]={
  {itemID=17732,name="Rotgrip Mantle",quality=3,slot="Shoulder, Cloth",dropRate="25.73%",armorKey="CLOTH"},
  {itemID=17728,name="Albino Crocscale Boots",quality=3,slot="Feet, Leather",dropRate="26.20%",armorKey="LEATHER"},
  {itemID=17730,name="Gatorbite Axe",quality=3,slot="Two-Hand, Axe",dropRate="19.21%",weaponKey="AXE_2H"}
}}}
bosses[#bosses + 1] = {name="Princess Theradras",npcID=12201,level="48",lootByMode={["normal"]={
  {itemID=17780,name="Blade of Eternal Darkness",quality=4,slot="One-Hand, Dagger",dropRate="0.20%",weaponKey="DAGGER"},
  {itemID=17715,name="Eye of Theradras",quality=3,slot="Head, Cloth",dropRate="13.47%",armorKey="CLOTH"},
  {itemID=17714,name="Bracers of the Stone Princess",quality=3,slot="Wrist, Mail",dropRate="20.06%",armorKey="MAIL"},
  {itemID=17711,name="Elemental Rockridge Leggings",quality=3,slot="Legs, Plate",dropRate="14.96%",armorKey="PLATE"},
  {itemID=17707,name="Gemshard Heart",quality=3,slot="Neck",dropRate="15.30%"},
  {itemID=17713,name="Blackstone Ring",quality=3,slot="Ring",dropRate="18.92%"},
  {itemID=17710,name="Charstone Dirk",quality=3,slot="One-Hand, Dagger",dropRate="14.24%",weaponKey="DAGGER"},
  {itemID=17766,name="Princess Theradras' Scepter",quality=3,slot="Two-Hand, Mace",dropRate="16.44%",weaponKey="MACE_2H"}
}}}
bosses[#bosses + 1] = {name="Quest Item",npcID=12201,level="55",lootByMode={["normal"]={
  {itemID=17764,name="Gem of the Fourth Khan",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=17765,name="Gem of the Fifth Khan",quality=1,slot="Quest Item",dropRate="100%"}
}}}
D.companion["maraudon"] = {location="Desolace", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Spawn of Hakkar",npcID=5708,level="49",lootByMode={["normal"]={
  {itemID=10802,name="Wingveil Cloak",quality=3,slot="Back",dropRate="25.6%",equipLoc="INVTYPE_CLOAK"},
  {itemID=10801,name="Slitherscale Boots",quality=3,slot="Feet, Leather",dropRate="42.33%",armorKey="LEATHER"}
}}}
bosses[#bosses + 1] = {name="Troll Minibosses",npcID=5712,level="49",lootByMode={["normal"]={
  {itemID=10787,name="Atal'ai Gloves",quality=3,slot="Hands, Cloth (has random enchantment)",dropRate="5.25%",armorKey="CLOTH"},
  {itemID=10783,name="Atal'ai Spaulders",quality=3,slot="Shoulder, Leather (has random enchantment)",dropRate="3.12%",armorKey="LEATHER"},
  {itemID=10785,name="Atal'ai Leggings",quality=3,slot="Legs, Leather (has random enchantment)",dropRate="4.42%",armorKey="LEATHER"},
  {itemID=10784,name="Atal'ai Breastplate",quality=3,slot="Chest, Mail (has random enchantment)",dropRate="2.12%",armorKey="MAIL"},
  {itemID=10786,name="Atal'ai Boots",quality=3,slot="Feet, Mail (has random enchantment)",dropRate="6.15%",armorKey="MAIL"},
  {itemID=10788,name="Atal'ai Girdle",quality=3,slot="Waist, Plate (has random enchantment)",dropRate="7.17%",armorKey="PLATE"},
  {itemID=20606,name="Amber Voodoo Feather",quality=1,slot="Quest Item Gasher, Zul'Lor"},
  {itemID=20607,name="Blue Voodoo Feather",quality=1,slot="Quest Item Hukku, Mijan"},
  {itemID=20608,name="Green Voodoo Feather",quality=1,slot="Quest Item Loro, Zolo"}
}}}
bosses[#bosses + 1] = {name="Atal'alarion",npcID=8580,level="49",lootByMode={["normal"]={
  {itemID=10800,name="Darkwater Bracers",quality=3,slot="Wrist, Leather (has random enchantment)",dropRate="31.73%",armorKey="LEATHER"},
  {itemID=10798,name="Atal'alarion's Tusk Ring",quality=3,slot="Waist, Plate",dropRate="30.53%",armorKey="PLATE"},
  {itemID=10799,name="Headspike",quality=3,slot="Polearm",dropRate="17.98%",weaponKey="POLEARM"}
}}}
bosses[#bosses + 1] = {name="Dreamscythe",npcID=5721,level="50",lootByMode={["normal"]={
  {itemID=12465,name="Nightfall Drape",quality=3,slot="Back",dropRate="4.42%",equipLoc="INVTYPE_CLOAK"},
  {itemID=12466,name="Dawnspire Cord",quality=3,slot="Waist, Cloth",dropRate="4.16%",armorKey="CLOTH"},
  {itemID=12464,name="Bloodfire Talons",quality=3,slot="Hands, Leather",dropRate="4.99%",armorKey="LEATHER"},
  {itemID=10795,name="Drakeclaw Band",quality=3,slot="Ring (has random enchantment)",dropRate="3.68%"},
  {itemID=10796,name="Drakestone",quality=3,slot="Held in Off-Hand",dropRate="4.26%"},
  {itemID=10797,name="Firebreather",quality=3,slot="One-Hand, Sword",dropRate="4.57%",weaponKey="SWORD_1H"},
  {itemID=12463,name="Drakefang Butcher",quality=3,slot="Two-Hand, Sword",dropRate="4.40%",weaponKey="SWORD_2H"},
  {itemID=12243,name="Smoldering Claw",quality=3,slot="Polearm",dropRate="4.50%",weaponKey="POLEARM"}
}}}
bosses[#bosses + 1] = {name="Weaver",npcID=5720,level="50",lootByMode={["normal"]={
  {itemID=12465,name="Nightfall Drape",quality=3,slot="Back",dropRate="4.20%",equipLoc="INVTYPE_CLOAK"},
  {itemID=12466,name="Dawnspire Cord",quality=3,slot="Waist, Cloth",dropRate="3.89%",armorKey="CLOTH"},
  {itemID=12464,name="Bloodfire Talons",quality=3,slot="Hands, Leather",dropRate="4.10%",armorKey="LEATHER"},
  {itemID=10795,name="Drakeclaw Band",quality=3,slot="Ring (has random enchantment)",dropRate="4.46%"},
  {itemID=10796,name="Drakestone",quality=3,slot="Held in Off-Hand",dropRate="4.47%"},
  {itemID=10797,name="Firebreather",quality=3,slot="One-Hand, Sword",dropRate="4.08%",weaponKey="SWORD_1H"},
  {itemID=12463,name="Drakefang Butcher",quality=3,slot="Two-Hand, Sword",dropRate="5.00%",weaponKey="SWORD_2H"},
  {itemID=12243,name="Smoldering Claw",quality=3,slot="Polearm",dropRate="4.42%",weaponKey="POLEARM"}
}}}
bosses[#bosses + 1] = {name="Avatar of Hakkar",npcID=8443,level="50",lootByMode={["normal"]={
  {itemID=12462,name="Embrace of the Wind Serpent",quality=4,slot="Chest, Cloth",dropRate="0.15%",armorKey="CLOTH"},
  {itemID=10843,name="Featherskin Cape",quality=3,slot="Back",dropRate="31.12%",equipLoc="INVTYPE_CLOAK"},
  {itemID=10842,name="Windscale Sarong",quality=3,slot="Legs, Leather",dropRate="33.22%",armorKey="LEATHER"},
  {itemID=10846,name="Bloodshot Greaves",quality=3,slot="Feet, Mail",dropRate="32.44%",armorKey="MAIL"},
  {itemID=10845,name="Warrior's Embrace",quality=3,slot="Chest, Plate",dropRate="30.44%",armorKey="PLATE"},
  {itemID=10838,name="Might of Hakkar",quality=3,slot="One-Hand, Mace",dropRate="16.37%",weaponKey="MACE_1H"},
  {itemID=10844,name="Spire of Hakkar",quality=3,slot="Staff",dropRate="16.02%",weaponKey="STAFF"},
  {itemID=10663,name="Essence of Hakkar",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Jammal'an the Prophet",npcID=5710,level="50",lootByMode={["normal"]={
  {itemID=10806,name="Vestments of the Atal'ai Prophet",quality=3,slot="Chest, Cloth",dropRate="24.13%",armorKey="CLOTH"},
  {itemID=10808,name="Gloves of the Atal'ai Prophet",quality=3,slot="Hands, Cloth",dropRate="26.74%",armorKey="CLOTH"},
  {itemID=10807,name="Kilt of the Atal'ai Prophet",quality=3,slot="Legs, Cloth",dropRate="23.00%",armorKey="CLOTH"},
  {itemID=6212,name="Head of Jammal'an",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Ogom the Wretched",npcID=5711,level="49",lootByMode={["normal"]={
  {itemID=10805,name="Eater of the Dead",quality=3,slot="One-Hand, Axe",dropRate="28.27%",weaponKey="AXE_1H"},
  {itemID=10804,name="Fist of the Damned",quality=3,slot="One-Hand, Mace",dropRate="30.03%",weaponKey="MACE_1H"},
  {itemID=10803,name="Blade of the Wretched",quality=3,slot="One-Hand, Sword",dropRate="28.21%",weaponKey="SWORD_1H"}
}}}
bosses[#bosses + 1] = {name="Morphaz",npcID=5719,level="50",lootByMode={["normal"]={
  {itemID=12465,name="Nightfall Drape",quality=3,slot="Back",dropRate="4.29%",equipLoc="INVTYPE_CLOAK"},
  {itemID=12466,name="Dawnspire Cord",quality=3,slot="Waist, Cloth",dropRate="4.12%",armorKey="CLOTH"},
  {itemID=12464,name="Bloodfire Talons",quality=3,slot="Hands, Leather",dropRate="4.21%",armorKey="LEATHER"},
  {itemID=10795,name="Drakeclaw Band",quality=3,slot="Ring (has random enchantment)",dropRate="4.07%"},
  {itemID=10796,name="Drakestone",quality=3,slot="Held in Off-Hand",dropRate="4.18%"},
  {itemID=10797,name="Firebreather",quality=3,slot="One-Hand, Sword",dropRate="4.24%",weaponKey="SWORD_1H"},
  {itemID=12463,name="Drakefang Butcher",quality=3,slot="Two-Hand, Sword",dropRate="4.35%",weaponKey="SWORD_2H"},
  {itemID=12243,name="Smoldering Claw",quality=3,slot="Polearm",dropRate="4.09%",weaponKey="POLEARM"},
  {itemID=20022,name="Azure Key",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=20085,name="Arcane Shard",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=20025,name="Blood of Morphaz",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=20019,name="Tooth of Morphaz",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Hazzas",npcID=5722,level="50",lootByMode={["normal"]={
  {itemID=12465,name="Nightfall Drape",quality=3,slot="Back",dropRate="4.48%",equipLoc="INVTYPE_CLOAK"},
  {itemID=12466,name="Dawnspire Cord",quality=3,slot="Waist, Cloth",dropRate="4.46%",armorKey="CLOTH"},
  {itemID=12464,name="Bloodfire Talons",quality=3,slot="Hands, Leather",dropRate="5.00%",armorKey="LEATHER"},
  {itemID=10795,name="Drakeclaw Band",quality=3,slot="Ring (has random enchantment)",dropRate="4.18%"},
  {itemID=10796,name="Drakestone",quality=3,slot="Held in Off-Hand",dropRate="4.92%"},
  {itemID=10797,name="Firebreather",quality=3,slot="One-Hand, Sword",dropRate="4.50%",weaponKey="SWORD_1H"},
  {itemID=12463,name="Drakefang Butcher",quality=3,slot="Two-Hand, Sword",dropRate="4.58%",weaponKey="SWORD_2H"},
  {itemID=12243,name="Smoldering Claw",quality=3,slot="Polearm",dropRate="4.56%",weaponKey="POLEARM"}
}}}
bosses[#bosses + 1] = {name="Shade of Eranikus",npcID=5709,level="50",lootByMode={["normal"]={
  {itemID=10847,name="Dragon's Call",quality=4,slot="One-Hand, Sword",dropRate="0.18%",weaponKey="SWORD_1H"},
  {itemID=10833,name="Horns of Eranikus",quality=3,slot="Head, Mail",dropRate="25.66%",armorKey="MAIL"},
  {itemID=10829,name="Dragon's Eye",quality=3,slot="Neck",dropRate="27.02%"},
  {itemID=10828,name="Dire Nail",quality=3,slot="One-Hand, Dagger",dropRate="10.91%",weaponKey="DAGGER"},
  {itemID=10837,name="Tooth of Eranikus",quality=3,slot="One-Hand, Axe",dropRate="10.05%",weaponKey="AXE_1H"},
  {itemID=10835,name="Crest of Supremacy",quality=3,slot="Shield",dropRate="19.17%",armorKey="SHIELD"},
  {itemID=10836,name="Rod of Corrosion",quality=3,slot="Wand",dropRate="21.54%",weaponKey="WAND"},
  {itemID=10454,name="Essence of Eranikus",quality=2,slot="This Item Begins a Quest"},
  {itemID=10455,name="Chained Essence of Eranikus",quality=2,slot="Quest Reward: Trinket"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=10630,name="Soulcatcher Halo",quality=3,slot="Head, Cloth",dropRate="0.01%",armorKey="CLOTH"},
  {itemID=10629,name="Mistwalker Boots",quality=3,slot="Feet, Cloth",dropRate="0.01%",armorKey="CLOTH"},
  {itemID=10632,name="Slimescale Bracers",quality=3,slot="Wrist, Mail",dropRate="0.01%",armorKey="MAIL"},
  {itemID=10631,name="Murkwater Gauntlets",quality=3,slot="Hands, Mail",dropRate="0.01%",armorKey="MAIL"},
  {itemID=10633,name="Silvershell Leggings",quality=3,slot="Legs, Mail",dropRate="0.01%",armorKey="MAIL"},
  {itemID=10634,name="Mindseye Circle",quality=3,slot="Ring",dropRate="0.02%"},
  {itemID=15733,name="Pattern: Green Dragonscale Leggings",quality=3,slot="Leatherworking (270) Murk Worm",dropRate="1.80%"},
  {itemID=16216,name="Formula: Enchant Cloak - Greater Resistance",quality=2,slot="Enchanting (265) Atal'ai Witch Doctor",dropRate="0.75%"},
  {itemID=11318,name="Atal'ai Haze",quality=1,slot="Quest Item"},
  {itemID=6181,name="Fetish of Hakkar",quality=1,slot="Quest Item"},
  {itemID=10623,name="Winter's Bite",quality=3,slot="One-Hand, Axe",dropRate="0.01%",weaponKey="AXE_1H"},
  {itemID=10625,name="Stealthblade",quality=3,slot="One-Hand, Dagger",dropRate="0.01%",weaponKey="DAGGER"},
  {itemID=10628,name="Deathblow",quality=3,slot="Two-Hand, Sword",dropRate="0.01%",weaponKey="SWORD_2H"},
  {itemID=10626,name="Ragehammer",quality=3,slot="Two-Hand, Mace",dropRate="0.01%",weaponKey="MACE_2H"},
  {itemID=10627,name="Bludgeon of the Grinning Dog",quality=3,slot="Staff",dropRate="0.02%",weaponKey="STAFF"},
  {itemID=10624,name="Stinging Bow",quality=3,slot="Bow",dropRate="0.02%",weaponKey="BOW"}
}}}
D.companion["sunken_temple"] = {location="Swamp of Sorrows", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Overmaster Pyron",npcID=9026,level="51",lootByMode={["normal"]={
  {itemID=14486,name="Pattern: Cloak of Fire",quality=3,slot="Tailoring (275)",dropRate="17.95%"}
}}}
bosses[#bosses + 1] = {name="Lord Roccor",npcID=9025,level="51",lootByMode={["normal"]={
  {itemID=22234,name="Mantle of Lost Hope",quality=3,slot="Shoulder, Cloth",dropRate="20.48%",armorKey="CLOTH"},
  {itemID=11632,name="Earthslag Shoulders",quality=3,slot="Shoulder, Plate",dropRate="19.99%",armorKey="PLATE"},
  {itemID=22397,name="Idol of Ferocity",quality=3,slot="Relic, Idol",dropRate="19.58%",armorKey="IDOL"},
  {itemID=11631,name="Stoneshell Guard",quality=3,slot="Shield",dropRate="22.06%",armorKey="SHIELD"},
  {itemID=11630,name="Rockshard Pellets",quality=3,slot="Bullet",dropRate="16.82%"},
  {itemID=11813,name="Formula: Smoking Heart of the Mountain",quality=2,slot="Enchanting (265)",dropRate="14.79%"},
  {itemID=11811,name="Smoking Heart of the Mountain",quality=3,slot="Trinket"}
}}}
bosses[#bosses + 1] = {name="High Interrogator Gerstahn",npcID=9018,level="52",lootByMode={["normal"]={
  {itemID=11626,name="Blackveil Cape",quality=3,slot="Back",dropRate="15.98%",equipLoc="INVTYPE_CLOAK"},
  {itemID=11624,name="Kentic Amice",quality=3,slot="Shoulder, Cloth",dropRate="22.45%",armorKey="CLOTH"},
  {itemID=22240,name="Greaves of Withering Despair",quality=3,slot="Feet, Mail",dropRate="16.81%",armorKey="MAIL"},
  {itemID=11625,name="Enthralled Sphere",quality=3,slot="Held in Off-Hand",dropRate="23.14%"},
  {itemID=11140,name="Prison Cell Key",quality=1,slot="Key"}
}}}
bosses[#bosses + 1] = {name="Ring of Law",npcID=9027,level="52",lootByMode={["normal"]={
  {itemID=11677,name="Graverot Cape",quality=3,slot="Back Anub'shiah",dropRate="23.07%",equipLoc="INVTYPE_CLOAK"},
  {itemID=11675,name="Shadefiend Boots",quality=3,slot="Feet, Leather Anub'shiah",dropRate="25.84%",armorKey="LEATHER"},
  {itemID=11731,name="Savage Gladiator Greaves",quality=3,slot="Feet, Mail Anub'shiah",dropRate="15.14%",armorKey="MAIL"},
  {itemID=11678,name="Carapace of Anub'shiah",quality=3,slot="Chest, Plate Anub'shiah",dropRate="15.78%",armorKey="PLATE"},
  {itemID=11685,name="Splinthide Shoulders",quality=3,slot="Shoulder, Leather Eviscerator",dropRate="24.49%",armorKey="LEATHER"},
  {itemID=11686,name="Girdle of Beastial Fury",quality=3,slot="Waist, Leather Eviscerator",dropRate="15.85%",armorKey="LEATHER"},
  {itemID=11679,name="Rubicund Armguards",quality=3,slot="Wrist, Mail Eviscerator",dropRate="25.13%",armorKey="MAIL"},
  {itemID=11730,name="Savage Gladiator Grips",quality=3,slot="Hands, Mail Eviscerator",dropRate="14.12%",armorKey="MAIL"},
  {itemID=11726,name="Savage Gladiator Chain",quality=4,slot="Chest, Mail Gorosh the Dervish",dropRate="14.52%",armorKey="MAIL"},
  {itemID=22271,name="Leggings of Frenzied Magic",quality=3,slot="Legs, Leather Gorosh the Dervish",dropRate="23.24%",armorKey="LEATHER"},
  {itemID=11729,name="Savage Gladiator Helm",quality=3,slot="Head, Mail Gorosh the Dervish, Hedrum the Creeper",dropRate="10.08%",armorKey="MAIL"},
  {itemID=11722,name="Dregmetal Spaulders",quality=3,slot="Shoulder, Mail Grizzle",dropRate="15.07%",armorKey="MAIL"},
  {itemID=11703,name="Stonewall Girdle",quality=3,slot="Waist, Plate Grizzle",dropRate="31.45%",armorKey="PLATE"},
  {itemID=22270,name="Entrenching Boots",quality=3,slot="Feet, Plate Grizzle",dropRate="11.97%",armorKey="PLATE"},
  {itemID=22257,name="Bloodclot Band",quality=3,slot="Ring Gorosh the Dervish",dropRate="26.28%"},
  {itemID=22266,name="Flarethorn",quality=3,slot="One-Hand, Dagger Gorosh the Dervish",dropRate="17.98%",weaponKey="DAGGER"},
  {itemID=11702,name="Grizzle's Skinner",quality=3,slot="One-Hand, Axe Grizzle",dropRate="20.62%",weaponKey="AXE_1H"},
  {itemID=11610,name="Plans: Dark Iron Pulverizer",quality=3,slot="Blacksmithing (265) Grizzle",dropRate="69.76%"},
  {itemID=11634,name="Silkweb Gloves",quality=3,slot="Hands, Cloth Hedrum the Creeper",dropRate="24.02%",armorKey="CLOTH"},
  {itemID=11633,name="Spiderfang Carapace",quality=3,slot="Chest, Plate Hedrum the Creeper",dropRate="20.61%",armorKey="PLATE"},
  {itemID=11635,name="Hookfang Shanker",quality=3,slot="One-Hand, Dagger Hedrum the Creeper",dropRate="17.26%",weaponKey="DAGGER"},
  {itemID=11662,name="Ban'thok Sash",quality=3,slot="Waist, Cloth Ok'thor the Breaker",dropRate="23.77%",armorKey="CLOTH"},
  {itemID=11665,name="Ogreseer Fists",quality=3,slot="Hands, Leather Ok'thor the Breaker",dropRate="28.16%",armorKey="LEATHER"},
  {itemID=11728,name="Savage Gladiator Leggings",quality=3,slot="Legs, Mail Ok'thor the Breaker",dropRate="14.95%",armorKey="MAIL"},
  {itemID=11824,name="Cyclopean Band",quality=3,slot="Ring Ok'thor the Breaker",dropRate="18.37%"}
}}}
bosses[#bosses + 1] = {name="Theldren",npcID=16059,level="60",lootByMode={["normal"]={
  {itemID=22330,name="Shroud of Arcane Mastery",quality=3,slot="Back",dropRate="19.73%",equipLoc="INVTYPE_CLOAK"},
  {itemID=22305,name="Ironweave Mantle",quality=3,slot="Shoulder, Cloth",dropRate="30.39%",armorKey="CLOTH"},
  {itemID=22317,name="Lefty's Brass Knuckle",quality=3,slot="One-Hand, Fist Weapon",dropRate="26.15%",weaponKey="FIST"},
  {itemID=22318,name="Malgen's Long Bow",quality=3,slot="Bow",dropRate="22.88%",weaponKey="BOW"},
  {itemID=22047,name="Top Piece of Lord Valthalak's Amulet",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Houndmaster Grebmar",npcID=9319,level="52",lootByMode={["normal"]={
  {itemID=11623,name="Spritecaster Cape",quality=3,slot="Back",dropRate="32.09%",equipLoc="INVTYPE_CLOAK"},
  {itemID=11626,name="Blackveil Cape",quality=3,slot="Back",dropRate="0.60%",equipLoc="INVTYPE_CLOAK"},
  {itemID=11627,name="Fleetfoot Greaves",quality=3,slot="Feet, Mail",dropRate="32.09%",armorKey="MAIL"},
  {itemID=11628,name="Houndmaster's Bow",quality=3,slot="Bow",dropRate="12.14%",weaponKey="BOW"},
  {itemID=11629,name="Houndmaster's Rifle",quality=3,slot="Gun",dropRate="11.18%",weaponKey="GUN"}
}}}
bosses[#bosses + 1] = {name="Pyromancer Loregrain",npcID=9024,level="52",lootByMode={["normal"]={
  {itemID=11747,name="Flamestrider Robes",quality=3,slot="Chest, Leather",dropRate="18.10%",armorKey="LEATHER"},
  {itemID=11749,name="Searingscale Leggings",quality=3,slot="Legs, Mail",dropRate="21.29%",armorKey="MAIL"},
  {itemID=11750,name="Kindling Stave",quality=3,slot="Staff",dropRate=" 16.19%",weaponKey="STAFF"},
  {itemID=11748,name="Pyric Caduceus",quality=3,slot="Wand",dropRate="30.20%",weaponKey="WAND"},
  {itemID=11207,name="Formula: Enchant Weapon - Fiery Weapon",quality=2,slot="Enchanting (265)",dropRate="13.32%"}
}}}
bosses[#bosses + 1] = {name="The Vault",level="60",lootByMode={["normal"]={
  {itemID=11309,name="The Heart of the Mountain",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=22256,name="Mana Shaping Handwraps",quality=3,slot="Hands, Cloth",dropRate="4.49%",armorKey="CLOTH"},
  {itemID=11929,name="Haunting Specter Leggings",quality=3,slot="Legs, Cloth",dropRate="21.12%",armorKey="CLOTH"},
  {itemID=11926,name="Deathdealer Breastplate",quality=3,slot="Chest, Mail",dropRate="21.57%",armorKey="MAIL"},
  {itemID=22205,name="Black Steel Bindings",quality=3,slot="Wrist, Plate",dropRate="4.24%",armorKey="PLATE"},
  {itemID=22255,name="Magma Forged Band",quality=3,slot="Ring",dropRate="4.02%"},
  {itemID=11920,name="Wraith Scythe",quality=3,slot="One-Hand, Axe",dropRate="21.12%",weaponKey="AXE_1H"},
  {itemID=11923,name="The Hammer of Grace",quality=3,slot="Main Hand, Mace",dropRate="19.84%",weaponKey="MACE_1H"},
  {itemID=22254,name="Wand of Eternal Light",quality=3,slot="Wand",dropRate="3.65%",weaponKey="WAND"},
  {itemID=11752,name="Black Blood of the Tormented",quality=1,slot="Quest Item",dropRate="44.48%"},
  {itemID=11751,name="Burning Essence",quality=1,slot="Quest Item",dropRate="39.35%"},
  {itemID=11753,name="Eye of Kajal",quality=1,slot="Quest Item",dropRate="39.95%"}
}}}
bosses[#bosses + 1] = {name="Warder Stilgiss",npcID=9041,level="54",lootByMode={["normal"]={
  {itemID=11782,name="Boreal Mantle",quality=3,slot="Shoulder, Cloth",dropRate="18.38%",armorKey="CLOTH"},
  {itemID=22241,name="Dark Warder's Pauldrons",quality=3,slot="Shoulder, Leather",dropRate="18.38%",armorKey="LEATHER"},
  {itemID=11783,name="Chillsteel Girdle",quality=3,slot="Waist, Mail",dropRate="20.50%",armorKey="MAIL"},
  {itemID=11784,name="Arbiter's Blade",quality=3,slot="Main Hand, Sword",dropRate="21.54%",weaponKey="SWORD_1H"}
}}}
bosses[#bosses + 1] = {name="Verek",npcID=9042,level="53",lootByMode={["normal"]={
  {itemID=22242,name="Verek's Leash",quality=3,slot="Waist, Mail",dropRate="9.78%",armorKey="MAIL"},
  {itemID=11755,name="Verek's Collar",quality=3,slot="Neck",dropRate="9.54%"}
}}}
bosses[#bosses + 1] = {name="Fineous Darkvire",npcID=9056,level="53",lootByMode={["normal"]={
  {itemID=11839,name="Chief Architect's Monocle",quality=3,slot="Head, Cloth",dropRate="15.28%",armorKey="CLOTH"},
  {itemID=11841,name="Senior Designer's Pantaloons",quality=3,slot="Legs, Cloth",dropRate="21.25%",armorKey="CLOTH"},
  {itemID=11842,name="Lead Surveyor's Mantle",quality=3,slot="Shoulder, Mail",dropRate="20.83%",armorKey="MAIL"},
  {itemID=22223,name="Foreman's Head Protector",quality=3,slot="Head, Plate",dropRate="19.73%",armorKey="PLATE"},
  {itemID=11840,name="Master Builder's Shirt",quality=1,slot="Shirt",dropRate="3.9%"},
  {itemID=10999,name="Ironfel",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Lord Incendius",npcID=9017,level="55",lootByMode={["normal"]={
  {itemID=11768,name="Incendic Bracers",quality=3,slot="Wrist, Cloth",dropRate="1.30%",armorKey="CLOTH"},
  {itemID=11766,name="Flameweave Cuffs",quality=3,slot="Wrist, Cloth (has random enchantment)",dropRate="18.88%",armorKey="CLOTH"},
  {itemID=11764,name="Cinderhide Armsplints",quality=3,slot="Wrist, Leather (has random enchantment)",dropRate="18.33%",armorKey="LEATHER"},
  {itemID=11765,name="Pyremail Wristguards",quality=3,slot="Wrist, Mail (has random enchantment)",dropRate="18.85%",armorKey="MAIL"},
  {itemID=11767,name="Emberplate Armguards",quality=3,slot="Wrist, Plate (has random enchantment)",dropRate="19.24%",armorKey="PLATE"},
  {itemID=19268,name="Ace of Elementals",quality=3,slot="Darkmoon Faire Card",dropRate="2.10%"},
  {itemID=21987,name="Incendicite of Incendius",quality=1,slot="Quest Item"},
  {itemID=11126,name="Tablet of Kurniya",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Bael'Gar",npcID=9016,level="52",lootByMode={["normal"]={
  {itemID=11807,name="Sash of the Burning Heart",quality=3,slot="Waist, Cloth",dropRate="13.59%",armorKey="CLOTH"},
  {itemID=11802,name="Lavacrest Leggings",quality=3,slot="Legs, Plate",dropRate="26.75%",armorKey="PLATE"},
  {itemID=11805,name="Rubidium Hammer",quality=3,slot="One-Hand, Mace",dropRate="17.02%",weaponKey="MACE_1H"},
  {itemID=11803,name="Force of Magma",quality=3,slot="Two-Hand, Mace",dropRate="27.47%",weaponKey="MACE_2H"}
}}}
bosses[#bosses + 1] = {name="General Angerforge",npcID=9033,level="55",lootByMode={["normal"]={
  {itemID=11821,name="Warstrife Leggings",quality=3,slot="Legs, Leather",dropRate="16.41%",armorKey="LEATHER"},
  {itemID=11820,name="Royal Decorated Armor",quality=3,slot="Chest, Mail",dropRate="18.55%",armorKey="MAIL"},
  {itemID=11810,name="Force of Will",quality=3,slot="Trinket",dropRate="12.97%"},
  {itemID=11817,name="Lord General's Sword",quality=3,slot="One-Hand, Sword",dropRate="14.72%",weaponKey="SWORD_1H"},
  {itemID=11816,name="Angerforge's Battle Axe",quality=3,slot="Two-Hand, Axe",dropRate="16.41%",weaponKey="AXE_2H"},
  {itemID=11464,name="Marshal Windsor's Lost Information",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Golem Lord Argelmach",npcID=8983,level="55",lootByMode={["normal"]={
  {itemID=11822,name="Omnicast Boots",quality=3,slot="Feet, Cloth",dropRate="26.73%",armorKey="CLOTH"},
  {itemID=11823,name="Luminary Kilt",quality=3,slot="Legs, Leather",dropRate="25.73%",armorKey="LEATHER"},
  {itemID=11669,name="Naglering",quality=3,slot="Ring",dropRate="22.92%"},
  {itemID=11819,name="Second Wind",quality=3,slot="Trinket",dropRate="5.75%"},
  {itemID=21956,name="Design: Dark Iron Scorpid",quality=2,slot="Jewelcrafting (300)"},
  {itemID=11268,name="Head of Argelmach",quality=1,slot="Quest Item"},
  {itemID=11465,name="Marshal Windsor's Lost Information",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="The Grim Guzzler",npcID=9537,level="55",lootByMode={["normal"]={
  {itemID=11735,name="Ragefury Eyepatch",quality=3,slot="Head, Leather",dropRate="8.11%",armorKey="LEATHER"},
  {itemID=18043,name="Coal Miner Boots",quality=3,slot="Feet, Leather",dropRate="23.87%",armorKey="LEATHER"},
  {itemID=22275,name="Firemoss Boots",quality=3,slot="Feet, Leather",dropRate="23.87%",armorKey="LEATHER"},
  {itemID=18044,name="Hurley's Tankard",quality=3,slot="One-Hand, Mace",dropRate="31.02%",weaponKey="MACE_1H"},
  {itemID=11312,name="Lost Thunderbrew Recipe",quality=1,slot="Quest Item"},
  {itemID=22212,name="Golem Fitted Pauldrons",quality=3,slot="Shoulder, Mail",dropRate="26.04%",armorKey="MAIL"},
  {itemID=11745,name="Fists of Phalanx",quality=3,slot="Hands, Plate",dropRate="29.79%",armorKey="PLATE"},
  {itemID=11744,name="Bloodfist",quality=3,slot="One-Hand, Fist Weapon",dropRate="28.48%",weaponKey="FIST"},
  {itemID=11612,name="Plans: Dark Iron Plate",quality=3,slot="Blacksmithing (285)",dropRate="22.20%"},
  {itemID=2662,name="Ribbly's Quiver",quality=2,slot="16 Slot Quiver",dropRate="17.03%"},
  {itemID=2663,name="Ribbly's Bandolier",quality=2,slot="16 Slot Ammo Pouch",dropRate="15.73%"},
  {itemID=11742,name="Wayfarer's Knapsack",quality=2,slot="16 Slot Bag",dropRate="25.07%"},
  {itemID=11313,name="Ribbly's Head",quality=1,slot="Quest Item"},
  {itemID=12793,name="Mixologist's Tunic",quality=3,slot="Chest, Leather",dropRate="24.87%",armorKey="LEATHER"},
  {itemID=12791,name="Barman Shanker",quality=3,slot="One-Hand, Dagger",dropRate="6.97%",weaponKey="DAGGER"},
  {itemID=13483,name="Recipe: Transmute Fire to Earth",quality=2,slot="Alchemy (275)"},
  {itemID=18653,name="Schematic: Goblin Jumper Cables XL",quality=2,slot="Engineering (265)",dropRate="14.13%"},
  {itemID=15759,name="Pattern: Black Dragonscale Breastplate",quality=1,slot="Leatherworking (290)"},
  {itemID=11602,name="Grim Guzzler Key",quality=1,slot="Key"},
  {itemID=11325,name="Dark Iron Ale Mug",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Ambassador Flamelash",npcID=9156,level="55",lootByMode={["normal"]={
  {itemID=11808,name="Circle of Flame",quality=4,slot="Head, Cloth",dropRate="0.84%",armorKey="CLOTH"},
  {itemID=11812,name="Cape of the Fire Salamander",quality=3,slot="Back",dropRate="25.25%",equipLoc="INVTYPE_CLOAK"},
  {itemID=11814,name="Molten Fists",quality=3,slot="Hands, Mail",dropRate="27.88%",armorKey="MAIL"},
  {itemID=11832,name="Burst of Knowledge",quality=3,slot="Trinket",dropRate="14.61%"},
  {itemID=11809,name="Flame Wrath",quality=3,slot="Polearm",dropRate="18.69%",weaponKey="POLEARM"},
  {itemID=23320,name="Tablet of Flame Shock VI",quality=3,slot="Book Classes: Shaman",classes={SHAMAN=true}}
}}}
bosses[#bosses + 1] = {name="Panzor the Invincible (Rare)",npcID=8923,level="56",lootByMode={["normal"]={
  {itemID=22245,name="Soot Encrusted Footwear",quality=3,slot="Feet,Cloth",dropRate="22.06%",armorKey="CLOTH"},
  {itemID=11787,name="Shalehusk Boots",quality=3,slot="Feet, Plate",dropRate="19.96%",armorKey="PLATE"},
  {itemID=11786,name="Stone of the Earth",quality=3,slot="Two-Hand, Sword",dropRate="20.38%",weaponKey="SWORD_2H"},
  {itemID=11785,name="Rock Golem Bulwark",quality=3,slot="Shield",dropRate="21.22%",armorKey="SHIELD"}
}}}
bosses[#bosses + 1] = {name="Summoner's Tomb",npcID=9039,level="56",lootByMode={["normal"]={
  {itemID=11929,name="Haunting Specter Leggings",quality=3,slot="Legs, Cloth",dropRate="22.60%",armorKey="CLOTH"},
  {itemID=11925,name="Ghostshroud",quality=3,slot="Head, Leather",dropRate="21.63%",armorKey="LEATHER"},
  {itemID=11926,name="Deathdealer Breastplate",quality=3,slot="Chest, Mail",dropRate="22.08%",armorKey="MAIL"},
  {itemID=11927,name="Legplates of the Eternal Guardian",quality=3,slot="Legs, Plate",dropRate="65.45%",armorKey="PLATE"},
  {itemID=11922,name="Blood-etched Blade",quality=3,slot="Main Hand, Dagger",dropRate="22.05%",weaponKey="DAGGER"},
  {itemID=11920,name="Wraith Scythe",quality=3,slot="One-Hand Axe",dropRate="22.61%",weaponKey="AXE_1H"},
  {itemID=11923,name="The Hammer of Grace",quality=3,slot="Main Hand, Mace",dropRate="21.29%",weaponKey="MACE_1H"},
  {itemID=11921,name="Impervious Giant",quality=3,slot="Two-Hand, Mace",dropRate="22.23%",weaponKey="MACE_2H"}
}}}
bosses[#bosses + 1] = {name="Magmus",npcID=9938,level="56",lootByMode={["normal"]={
  {itemID=11746,name="Golem Skull Helm",quality=3,slot="Head, Plate",dropRate="20.46%",armorKey="PLATE"},
  {itemID=11935,name="Magmus Stone",quality=3,slot="Held in Off-Hand",dropRate="21.26%"},
  {itemID=22395,name="Totem of Rage",quality=3,slot="Relic, Totem",dropRate="10.09%",armorKey="TOTEM"},
  {itemID=22400,name="Libram of Truth",quality=3,slot="Relic, Libram",dropRate="9.75%",armorKey="LIBRAM"},
  {itemID=22208,name="Lavastone Hammer",quality=3,slot="Two-Hand, Mace",dropRate="22.79%",weaponKey="MACE_2H"}
}}}
bosses[#bosses + 1] = {name="Emperor Dagran Thaurissan",npcID=9019,level="56",lootByMode={["normal"]={
  {itemID=11684,name="Ironfoe",quality=4,slot="One-Hand, Mace",dropRate="0.46%",weaponKey="MACE_1H"},
  {itemID=11930,name="The Emperor's New Cape",quality=3,slot="Back",dropRate="16.16%",equipLoc="INVTYPE_CLOAK"},
  {itemID=11924,name="Robes of the Royal Crown",quality=3,slot="Chest, Cloth",dropRate="15.18%",armorKey="CLOTH"},
  {itemID=22204,name="Wristguards of Renown",quality=3,slot="Wrist, Leather",dropRate="12.92%",armorKey="LEATHER"},
  {itemID=22207,name="Sash of the Grand Hunt",quality=3,slot="Waist, Mail",dropRate="15.12%",armorKey="MAIL"},
  {itemID=11933,name="Imperial Jewel",quality=3,slot="Neck",dropRate="15.99%"},
  {itemID=11934,name="Emperor's Seal",quality=3,slot="Ring",dropRate="15.41%"},
  {itemID=11815,name="Hand of Justice",quality=3,slot="Trinket",dropRate="10.43%"},
  {itemID=11931,name="Dreadforge Retaliator",quality=3,slot="Two-Hand, Axe",dropRate="15.76%",weaponKey="AXE_2H"},
  {itemID=11932,name="Guiding Stave of Wisdom",quality=3,slot="Staff",dropRate="15.01%",weaponKey="STAFF"},
  {itemID=11928,name="Thaurissan's Royal Scepter",quality=3,slot="Held in Off-Hand",dropRate=" 12.86%"},
  {itemID=12033,name="Thaurissan Family Jewels",quality=1,slot="Gem Bag",dropRate="2.2%"}
}}}
bosses[#bosses + 1] = {name="Princess Moira Bronzebeard",npcID=8929,level="55",lootByMode={["normal"]={
  {itemID=12554,name="Hands of the Exalted Herald",quality=3,slot="Hands, Cloth",dropRate="11.91%",armorKey="CLOTH"},
  {itemID=12556,name="High Priestess Boots",quality=3,slot="Feet, Cloth",dropRate="10.26%",armorKey="CLOTH"},
  {itemID=12557,name="Ebonsteel Spaulders",quality=3,slot="Shoulder, Plate",dropRate="12.11%",armorKey="PLATE"},
  {itemID=12553,name="Swiftwalker Boots",quality=3,slot="Feet, Leather",dropRate="11.05%",armorKey="LEATHER"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=12552,name="Blisterbane Wrap",quality=3,slot="Back",dropRate="0.01%",equipLoc="INVTYPE_CLOAK"},
  {itemID=12551,name="Stoneshield Cloak",quality=3,slot="Back",dropRate="0.01%",equipLoc="INVTYPE_CLOAK"},
  {itemID=12542,name="Funeral Pyre Vestment",quality=3,slot="Chest, Cloth",dropRate="0.02%",armorKey="CLOTH"},
  {itemID=12546,name="Aristocratic Cuffs",quality=3,slot="Wrist, Cloth",dropRate="0.01%",armorKey="CLOTH"},
  {itemID=12550,name="Runed Golem Shackles",quality=3,slot="Wrist, Leather",dropRate="0.02%",armorKey="LEATHER"},
  {itemID=12547,name="Mar Alom's Grip",quality=3,slot="Hands, Leather",dropRate="0.01%",armorKey="LEATHER"},
  {itemID=12549,name="Braincage",quality=3,slot="Head, Mail",dropRate="0.02%",armorKey="MAIL"},
  {itemID=12555,name="Battlechaser's Greaves",quality=3,slot="Feet, Plate",dropRate="0.01%",armorKey="PLATE"},
  {itemID=12531,name="Searing Needle",quality=3,slot="One-Hand, Dagger",dropRate="0.02%",weaponKey="DAGGER"},
  {itemID=12535,name="Doomforged Straightedge",quality=3,slot="One-Hand, Sword",dropRate="0.01%",weaponKey="SWORD_1H"},
  {itemID=12527,name="Ribsplitter",quality=3,slot="One-Hand, Axe (has random enchantment)",dropRate="0.02%",weaponKey="AXE_1H"},
  {itemID=12528,name="The Judge's Gavel",quality=3,slot="Two-Hand, Mace",dropRate="0.02%",weaponKey="MACE_2H"},
  {itemID=12532,name="Spire of the Stoneshaper",quality=3,slot="Staff",dropRate="0.01%",weaponKey="STAFF"},
  {itemID=15781,name="Pattern: Black Dragonscale Leggings",quality=3,slot="Leatherworking (300) Anvilrage Captain",dropRate="1.93%"},
  {itemID=15770,name="Pattern: Black Dragonscale Shoulders",quality=3,slot="Leatherworking (300) Anvilrage Marshal",dropRate="1.88%"},
  {itemID=16053,name="Schematic: Master Engineer's Goggles",quality=2,slot="Engineering (290) Doomforge Arcanasmith",dropRate="0.45%"},
  {itemID=16049,name="Schematic: Dark Iron Bomb",quality=2,slot="Engineering (285) Weapon Technician",dropRate="1.02%"},
  {itemID=16048,name="Schematic: Dark Iron Rifle",quality=2,slot="Engineering (275) Doomforge Craftsman",dropRate="0.98%"},
  {itemID=18654,name="Schematic: Gnomish Alarm-O-Bot",quality=2,slot="Engineering (265) Weapon Technician",dropRate="1.88%"},
  {itemID=18661,name="Schematic: World Enlarger",quality=2,slot="Engineering (260) Weapon Technician",dropRate="2.00%"},
  {itemID=11754,name="Black Diamond",quality=2,slot="Reagent",dropRate="5.0%"},
  {itemID=11078,name="Relic Coffer Key",quality=1,slot="Key"},
  {itemID=18945,name="Dark Iron Residue",quality=1,slot="Quest Item"},
  {itemID=11468,name="Dark Iron Fanny Pack",quality=1,slot="Quest Item"},
  {itemID=11446,name="A Crumpled Up Note",quality=1,slot="This Item Begins a Quest"}
}}}
D.companion["blackrock_depths"] = {location="Blackrock Mountain", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Spirestone Butcher (Rare)",npcID=9219,level="57",lootByMode={["normal"]={
  {itemID=12608,name="Butcher's Apron",quality=3,slot="Back",dropRate="54.31%",equipLoc="INVTYPE_CLOAK"},
  {itemID=13286,name="Rivenspike",quality=3,slot="One-Hand, Axe",dropRate="35.78%",weaponKey="AXE_1H"}
}}}
bosses[#bosses + 1] = {name="Highlord Omokk",npcID=9196,level="57",lootByMode={["normal"]={
  {itemID=13170,name="Skyshroud Leggings",quality=3,slot="Legs, Cloth",dropRate="8.52%",armorKey="CLOTH"},
  {itemID=13169,name="Tressermane Leggings",quality=3,slot="Legs, Leather",dropRate="9.52%",armorKey="LEATHER"},
  {itemID=13168,name="Plate of the Shaman King",quality=3,slot="Chest, Plate",dropRate="8.62%",armorKey="PLATE"},
  {itemID=13166,name="Slamshot Shoulders",quality=3,slot="Shoulder, Plate",dropRate="7.25%",armorKey="PLATE"},
  {itemID=13167,name="Fist of Omokk",quality=3,slot="Two-Hand, Mace",dropRate="10.64%",weaponKey="MACE_2H"},
  {itemID=12336,name="Gemstone of Spirestone",quality=2,slot="Quest Item",dropRate="100%"},
  {itemID=12534,name="Omokk's Head",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=16670,name="Boots of Elements",quality=3,slot="Feet, Mail (D1, Shaman)",dropRate="9.35%",armorKey="MAIL",classes={SHAMAN=true}}
}}}
bosses[#bosses + 1] = {name="Spirestone Battle Lord (Rare)",npcID=9218,level="58",lootByMode={["normal"]={
  {itemID=13284,name="Swiftdart Battleboots",quality=3,slot="Feet, Mail",dropRate="48.68%",armorKey="MAIL"},
  {itemID=13285,name="The Blackrock Slicer",quality=3,slot="Two-Hand, Axe",dropRate="34.87%",weaponKey="AXE_2H"}
}}}
bosses[#bosses + 1] = {name="Spirestone Lord Magus (Rare)",npcID=9217,level="58",lootByMode={["normal"]={
  {itemID=13282,name="Ogreseer Tower Boots",quality=3,slot="Feet, Mail",dropRate="22.95%",armorKey="MAIL"},
  {itemID=13283,name="Magus Ring",quality=3,slot="Ring",dropRate="38.01%"},
  {itemID=13261,name="Globe of D'sak",quality=3,slot="Held in Off-Hand",dropRate="18.07%"}
}}}
bosses[#bosses + 1] = {name="Shadow Hunter Vosh'gajin",npcID=9236,level="58",lootByMode={["normal"]={
  {itemID=12626,name="Funeral Cuffs",quality=3,slot="Wrist, Cloth",dropRate="18.74%",armorKey="CLOTH"},
  {itemID=13257,name="Demonic Runed Spaulders",quality=3,slot="Shoulder, Leather",dropRate="16.84%",armorKey="LEATHER"},
  {itemID=13255,name="Trueaim Gauntlets",quality=3,slot="Hands, Mail",dropRate="18.08%",armorKey="MAIL"},
  {itemID=12651,name="Blackcrow",quality=3,slot="Crossbow",dropRate="8.56%",weaponKey="CROSSBOW"},
  {itemID=12653,name="Riphook",quality=3,slot="Bow",dropRate="7.99%",weaponKey="BOW"},
  {itemID=12654,name="Doomshot",quality=3,slot="Arrow",dropRate="23.06%"},
  {itemID=13352,name="Vosh'gajin's Snakestone",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=12821,name="Plans: Dawn's Edge",quality=3,slot="Quest Reward: Blacksmithing (275)"},
  {itemID=16712,name="Shadowcraft Gloves",quality=3,slot="Hands, Leather (D1, Rogue)",dropRate="11.89%",armorKey="LEATHER",classes={ROGUE=true}}
}}}
bosses[#bosses + 1] = {name="War Master Voone",npcID=9237,level="58",lootByMode={["normal"]={
  {itemID=22231,name="Kayser's Boots of Precision",quality=3,slot="Feet, Cloth",dropRate="15.40%",armorKey="CLOTH"},
  {itemID=13179,name="Brazecore Armguards",quality=3,slot="Wrist, Mail",dropRate="16.12%",armorKey="MAIL"},
  {itemID=13177,name="Talisman of Evasion",quality=3,slot="Neck",dropRate="15.40%"},
  {itemID=12582,name="Keris of Zul'Serak",quality=3,slot="One-Hand, Dagger",dropRate="8.08%",weaponKey="DAGGER"},
  {itemID=28972,name="Flightblade Throwing Axe",quality=3,slot="Thrown",dropRate="79.85%",weaponKey="THROWN"},
  {itemID=12335,name="Gemstone of Smolderthorn",quality=2,slot="Quest Item",dropRate="100%"},
  {itemID=16676,name="Beaststalker's Gloves",quality=3,slot="Hands, Mail (D1, Hunter)",dropRate="9.15%",armorKey="MAIL",classes={HUNTER=true}}
}}}
bosses[#bosses + 1] = {name="Mor Grayhoof (Summon)",npcID=16080,level="60",lootByMode={["normal"]={
  {itemID=22306,name="Ironweave Belt",quality=3,slot="Waist, Cloth",dropRate="20.28%",armorKey="CLOTH"},
  {itemID=22325,name="Belt of the Trickster",quality=3,slot="Waist, Leather",dropRate="20.28%",armorKey="LEATHER"},
  {itemID=22319,name="Tome of Divine Right",quality=3,slot="Held in Off-Hand",dropRate="20.81%"},
  {itemID=22398,name="Idol of Rejuvenation",quality=3,slot="Relic, Idol",dropRate="12.87%",armorKey="IDOL"},
  {itemID=22322,name="The Jaw Breaker",quality=3,slot="One-Hand, Mace",dropRate="20.28%",weaponKey="MACE_1H"},
  {itemID=21984,name="Left Piece of Lord Valthalak's Amulet",quality=1,slot="Quest Item"},
  {itemID=22046,name="Right Piece of Lord Valthalak's Amulet",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Bannok Grimaxe (Rare)",npcID=9596,level="59",lootByMode={["normal"]={
  {itemID=12634,name="Chiselbrand Girdle",quality=3,slot="Waist, Mail",dropRate="31.73%",armorKey="MAIL"},
  {itemID=12637,name="Backusarian Gauntlets",quality=3,slot="Hands, Plate",dropRate="26.44%",armorKey="PLATE"},
  {itemID=12621,name="Demonfork",quality=3,slot="One-Hand, Axe",dropRate="27.64%",weaponKey="AXE_1H"},
  {itemID=12838,name="Plans: Arcanite Reaper",quality=3,slot="Blacksmithing (300)",dropRate="6.73%"},
  {itemID=12784,name="Arcanite Reaper",quality=3,slot="Two-Hand, Axe",weaponKey="AXE_2H"}
}}}
bosses[#bosses + 1] = {name="Mother Smolderweb",npcID=10596,level="59",lootByMode={["normal"]={
  {itemID=13244,name="Gilded Gauntlets",quality=3,slot="Hands, Mail",dropRate="25.06%",armorKey="MAIL"},
  {itemID=13213,name="Smolderweb's Eye",quality=3,slot="Trinket",dropRate="24.97%"},
  {itemID=13183,name="Venomspitter",quality=3,slot="One-Hand, Mace",dropRate="12.49%",weaponKey="MACE_1H"},
  {itemID=16715,name="Wildheart Boots",quality=3,slot="Feet, Leather (D1, Druid)",dropRate="13.03%",armorKey="LEATHER",classes={DRUID=true}}
}}}
bosses[#bosses + 1] = {name="Crystal Fang",npcID=10376,level="60",lootByMode={["normal"]={
  {itemID=13185,name="Sunderseer Mantle",quality=3,slot="Shoulder, Cloth",dropRate="28.10%",armorKey="CLOTH"},
  {itemID=13184,name="Fallbrush Handgrips",quality=3,slot="Hands, Leather",dropRate="35.48%",armorKey="LEATHER"},
  {itemID=13218,name="Fang of the Crystal Spider",quality=3,slot="One-Hand, Dagger",dropRate="17.62%",weaponKey="DAGGER"}
}}}
bosses[#bosses + 1] = {name="Urok Doomhowl (Summon)",npcID=10584,level="60",lootByMode={["normal"]={
  {itemID=13258,name="Slaghide Gauntlets",quality=3,slot="Hands, Leather",dropRate="17.09%",armorKey="LEATHER"},
  {itemID=22232,name="Marksman's Girdle",quality=3,slot="Waist, Mail",dropRate="20.60%",armorKey="MAIL"},
  {itemID=13259,name="Ribsteel Footguards",quality=3,slot="Feet, Plate",dropRate="25.38%",armorKey="PLATE"},
  {itemID=13178,name="Rosewine Circle",quality=3,slot="Ring",dropRate="21.48%"},
  {itemID=18784,name="Top Half of Advanced Armorsmithing: Volume III",quality=3,slot="Quest Item",dropRate="10.30%"},
  {itemID=12725,name="Plans: Enchanted Thorium Helm",quality=3,slot="Quest Reward: Blacksmithing (300)"},
  {itemID=12712,name="Warosh's Mojo",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=15867,name="Prismcharm",quality=2,slot="Quest Reward: Trinket"}
}}}
bosses[#bosses + 1] = {name="Quartermaster Zigris",npcID=9736,level="59",lootByMode={["normal"]={
  {itemID=13253,name="Hands of Power",quality=3,slot="Hands, Cloth",dropRate="14.22%",armorKey="CLOTH"},
  {itemID=13252,name="Cloudrunner Girdle",quality=3,slot="Waist, Leather",dropRate="15.48%",armorKey="LEATHER"},
  {itemID=12835,name="Plans: Annihilator",quality=3,slot="Blacksmithing (300)",dropRate="8.37%"},
  {itemID=12798,name="Annihilator",quality=3,slot="One-Hand, Axe",weaponKey="AXE_1H"},
  {itemID=21955,name="Design: Black Diamond Crab",quality=2,slot="Jewelcrafting (300)"}
}}}
bosses[#bosses + 1] = {name="Halycon",npcID=10220,level="59",lootByMode={["normal"]={
  {itemID=22313,name="Ironweave Bracers",quality=3,slot="Wrist, Cloth",dropRate="18.16%",armorKey="CLOTH"},
  {itemID=13210,name="Pads of the Dread Wolf",quality=3,slot="Feet, Leather",dropRate="9.88%",armorKey="LEATHER"},
  {itemID=13211,name="Slashclaw Bracers",quality=3,slot="Wrist, Mail",dropRate="20.32%",armorKey="MAIL"},
  {itemID=13212,name="Halycon's Spiked Collar",quality=3,slot="Neck",dropRate="18.23%"}
}}}
bosses[#bosses + 1] = {name="Gizrul the Slavener",npcID=10268,level="60",lootByMode={["normal"]={
  {itemID=13206,name="Wolfshear Leggings",quality=3,slot="Legs, Cloth",dropRate="17.46%",armorKey="CLOTH"},
  {itemID=13208,name="Bleak Howler Armguards",quality=3,slot="Wrist, Leather",dropRate="18.02%",armorKey="LEATHER"},
  {itemID=13205,name="Rhombeard Protector",quality=3,slot="Shield",dropRate="16.93%",armorKey="SHIELD"},
  {itemID=16718,name="Wildheart Spaulders",quality=3,slot="Shoulder, Leather (D1, Druid)",dropRate="11.04%",armorKey="LEATHER",classes={DRUID=true}}
}}}
bosses[#bosses + 1] = {name="Ghok Bashguud (Rare)",npcID=9718,level="59",lootByMode={["normal"]={
  {itemID=13203,name="Armswake Cloak",quality=3,slot="Back",dropRate="35.31%",equipLoc="INVTYPE_CLOAK"},
  {itemID=13198,name="Hurd Smasher",quality=3,slot="One-Hand, Fist Weapon",dropRate="21.15%",weaponKey="FIST"},
  {itemID=13204,name="Bashguuder",quality=3,slot="One-Hand, Mace",dropRate="27.09%",weaponKey="MACE_1H"}
}}}
bosses[#bosses + 1] = {name="Overlord Wyrmthalak",npcID=9568,level="60",lootByMode={["normal"]={
  {itemID=13143,name="Mark of the Dragon Lord",quality=4,slot="Ring",dropRate="1.11%"},
  {itemID=13162,name="Reiver Claws",quality=3,slot="Hands, Plate",dropRate="12.14%",armorKey="PLATE"},
  {itemID=13164,name="Heart of the Scale",quality=3,slot="Trinket",dropRate="0.73%"},
  {itemID=22321,name="Heart of Wyrmthalak",quality=3,slot="Trinket",dropRate="13.87%"},
  {itemID=13163,name="Relentless Scythe",quality=3,slot="Two-Hand, Sword",dropRate="14.12%",weaponKey="SWORD_2H"},
  {itemID=13148,name="Chillpike",quality=3,slot="Polearm",dropRate="0.76%",weaponKey="POLEARM"},
  {itemID=13161,name="Trindlehaven Staff",quality=3,slot="Staff",dropRate="10.40%",weaponKey="STAFF"},
  {itemID=12337,name="Gemstone of Bloodaxe",quality=2,slot="Quest Item",dropRate="100%"},
  {itemID=16679,name="Beaststalker's Mantle",quality=3,slot="Shoulder, Mail (D1, Hunter)",dropRate="9.89%",armorKey="MAIL",classes={HUNTER=true}}
}}}
bosses[#bosses + 1] = {name="Burning Felguard (Rare, Random)",npcID=9568,level="60",lootByMode={["normal"]={
  {itemID=13181,name="Demonskin Gloves",quality=3,slot="Hands, Cloth",dropRate="14.47%",armorKey="CLOTH"},
  {itemID=13182,name="Phase Blade",quality=3,slot="One-Hand, Sword",dropRate="11.63%",weaponKey="SWORD_1H"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=14513,name="Pattern: Robe of the Archmage",quality=4,slot="Tailoring (300) Classes: Mage Firebrand Pyromancer",dropRate="10.12%",classes={MAGE=true}},
  {itemID=14152,name="Robe of the Archmage",quality=4,slot="Chest, Cloth Classes: Mage",armorKey="CLOTH",classes={MAGE=true}},
  {itemID=13494,name="Recipe: Greater Fire Protection Potion",quality=2,slot="Alchemy (290) Firebrand Pyromancer/Firebrand Invoker",dropRate="1.94%"},
  {itemID=16250,name="Formula: Enchant Weapon - Superior Striking",quality=2,slot="Enchanting (300) Anvilrage Captain",dropRate="1.04%"},
  {itemID=16244,name="Formula: Enchant Gloves - Greater Strength",quality=2,slot="Enchanting (295) Anvilrage Marshal",dropRate="4.16%"},
  {itemID=15749,name="Pattern: Volcanic Breastplate",quality=2,slot="Leatherworking (285) Spirestone Warlord",dropRate="2.04%"},
  {itemID=15775,name="Pattern: Volcanic Shoulders",quality=2,slot="Leatherworking (300) Spirestone Mystic",dropRate="10.56%"},
  {itemID=12219,name="Unadorned Seal of Ascension",quality=1,slot="Quest Item"},
  {itemID=21982,name="Ogre Warbeads",quality=1,slot="Quest Item"}
}}}
D.companion["lower_blackrock_spire"] = {location="Blackrock Mountain", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Pusillin",npcID=14354,level="57",lootByMode={["normal"]={
  {itemID=18267,name="Recipe: Runn Tum Tuber Surprise",quality=2,slot="Cooking (275)",dropRate="71.55%"},
  {itemID=18261,name="Book of Incantations",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=18249,name="Crescent Key",quality=1,slot="Key",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Zevrim Thornhoof",npcID=11490,level="57",lootByMode={["normal"]={
  {itemID=18319,name="Fervent Helm",quality=3,slot="Head, Mail",dropRate="7.88%",armorKey="MAIL"},
  {itemID=18313,name="Helm of Awareness",quality=3,slot="Head, Plate",dropRate="17.87%",armorKey="PLATE"},
  {itemID=18323,name="Satyr's Bow",quality=3,slot="Bow",dropRate="17.24%",weaponKey="BOW"},
  {itemID=18306,name="Gloves of Shadowy Mist",quality=2,slot="Hands, Cloth",dropRate="21.40%",armorKey="CLOTH"},
  {itemID=18308,name="Clever Hat",quality=2,slot="Head, Leather",dropRate="23.73%",armorKey="LEATHER"}
}}}
bosses[#bosses + 1] = {name="Hydrospawn",npcID=13280,level="57",lootByMode={["normal"]={
  {itemID=18322,name="Waterspout Boots",quality=3,slot="Feet, Leather",dropRate="16.42%",armorKey="LEATHER"},
  {itemID=18317,name="Tempest Talisman",quality=3,slot="Neck",dropRate="16.44%"},
  {itemID=18324,name="Waveslicer",quality=3,slot="Two-Hand, Axe",dropRate="8.46%",weaponKey="AXE_2H"},
  {itemID=18307,name="Riptide Shoes",quality=2,slot="Feet, Cloth",dropRate="21.33%",armorKey="CLOTH"},
  {itemID=18305,name="Breakwater Legguards",quality=2,slot="Legs, Plate",dropRate="22.75%",armorKey="PLATE"}
}}}
bosses[#bosses + 1] = {name="Lethtendris",npcID=14327,level="57",lootByMode={["normal"]={
  {itemID=18325,name="Felhide Cap",quality=3,slot="Head, Leather",dropRate="24.67%",armorKey="LEATHER"},
  {itemID=18311,name="Quel'dorai Channeling Rod",quality=3,slot="Staff",dropRate="7.30%",weaponKey="STAFF"},
  {itemID=18302,name="Band of Vigor",quality=2,slot="Ring",dropRate="29.30%"},
  {itemID=18301,name="Lethtendris's Wand",quality=2,slot="Wand",dropRate="25.57%",weaponKey="WAND"},
  {itemID=18426,name="Lethtendris's Web",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Pimgib",npcID=14349,level="56",lootByMode={["normal"]={
  {itemID=18354,name="Pimgib's Collar",quality=3,slot="Trinket, Classes: Warlock",dropRate="18.68%",classes={WARLOCK=true}}
}}}
bosses[#bosses + 1] = {name="Alzzin the Wildshaper",npcID=11492,level="58",lootByMode={["normal"]={
  {itemID=18328,name="Shadewood Cloak",quality=3,slot="Back",dropRate="15.36%",equipLoc="INVTYPE_CLOAK"},
  {itemID=18327,name="Whipvine Cord",quality=3,slot="Waist, Cloth",dropRate="16.53%",armorKey="CLOTH"},
  {itemID=18309,name="Gloves of Restoration",quality=3,slot="Hands, Leather",dropRate="14.05%",armorKey="LEATHER"},
  {itemID=18318,name="Merciful Greaves",quality=3,slot="Feet, Mail",dropRate="14.88%",armorKey="MAIL"},
  {itemID=18312,name="Energized Chestplate",quality=3,slot="Chest, Plate",dropRate="16.08%",armorKey="PLATE"},
  {itemID=18326,name="Razor Gauntlets",quality=3,slot="Hands, Plate",dropRate="18.62%",armorKey="PLATE"},
  {itemID=18501,name="Felvine Shard",quality=1,slot="Quest Item"},
  {itemID=18315,name="Ring of Demonic Potency",quality=3,slot="Ring",dropRate="15.40%"},
  {itemID=18314,name="Ring of Demonic Guile",quality=3,slot="Ring",dropRate="13.71%"},
  {itemID=18310,name="Fiendish Machete",quality=3,slot="One-Hand, Sword",dropRate="15.39%",weaponKey="SWORD_1H"},
  {itemID=18321,name="Energetic Rod",quality=3,slot="Main Hand, Mace",dropRate="15.94%",weaponKey="MACE_1H"}
}}}
bosses[#bosses + 1] = {name="Isalien",npcID=16097,level="60",lootByMode={["normal"]={
  {itemID=22304,name="Ironweave Gloves",quality=3,slot="Hands, Cloth",dropRate="16.24%",armorKey="CLOTH"},
  {itemID=22472,name="Boots of Ferocity",quality=3,slot="Feet, Leather",dropRate="12.55%",armorKey="LEATHER"},
  {itemID=22401,name="Libram of Hope",quality=3,slot="Relic, Libram",dropRate="14.76%",armorKey="LIBRAM"},
  {itemID=22345,name="Totem of Rebirth",quality=3,slot="Relic, Totem",dropRate="2.95%",armorKey="TOTEM"},
  {itemID=22315,name="Hammer of Revitalization",quality=3,slot="Main Hand, Mace",dropRate="13.65%",weaponKey="MACE_1H"},
  {itemID=22314,name="Huntsman's Harpoon",quality=3,slot="Polearm",dropRate="15.50%",weaponKey="POLEARM"},
  {itemID=21984,name="Left Piece of Lord Valthalak's Amulet",quality=1,slot="Quest Item"},
  {itemID=22046,name="Right Piece of Lord Valthalak's Amulet",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=18295,name="Phasing Boots",quality=3,slot="Feet, Cloth (has random enchantment)",dropRate="1.26%",armorKey="CLOTH"},
  {itemID=18298,name="Unbridled Leggings",quality=3,slot="Legs, Leather",dropRate="0.62%",armorKey="LEATHER"},
  {itemID=18296,name="Marksman Bands",quality=3,slot="Wrist, Mail",dropRate="0.59%",armorKey="MAIL"},
  {itemID=18289,name="Barbed Thorn Necklace",quality=3,slot="Neck",dropRate="0.87%"}
}}}
D.companion["dire_maul_east"] = {location="Feralas", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Tendris Warpwood",npcID=11489,level="60",lootByMode={["normal"]={
  {itemID=18390,name="Tanglemoss Leggings",quality=3,slot="Legs, Leather",dropRate="22.55%",armorKey="LEATHER"},
  {itemID=18393,name="Warpwood Binding",quality=3,slot="Waist, Mail",dropRate="19.81%",armorKey="MAIL"},
  {itemID=18353,name="Stoneflower Staff",quality=2,slot="Staff",dropRate="23.46%",weaponKey="STAFF"},
  {itemID=18352,name="Petrified Bark Shield",quality=2,slot="Shield",dropRate="21.67%",armorKey="SHIELD"}
}}}
bosses[#bosses + 1] = {name="Illyanna Ravenoak",npcID=11488,level="60",lootByMode={["normal"]={
  {itemID=18386,name="Padre's Trousers",quality=3,slot="Legs, Cloth",dropRate="18.79%",armorKey="CLOTH"},
  {itemID=18383,name="Force Imbued Gauntlets",quality=3,slot="Hands, Plate",dropRate="20.11%",armorKey="PLATE"},
  {itemID=18349,name="Gauntlets of Accuracy",quality=2,slot="Hands, Mail",dropRate="23.94%",armorKey="MAIL"},
  {itemID=18347,name="Well Balanced Axe",quality=2,slot="One-Hand, Axe",dropRate="22.44%",weaponKey="AXE_1H"}
}}}
bosses[#bosses + 1] = {name="Magister Kalendris",npcID=11487,level="60",lootByMode={["normal"]={
  {itemID=18374,name="Flamescarred Shoulders",quality=3,slot="Shoulder, Leather",dropRate="18.11%",armorKey="LEATHER"},
  {itemID=18397,name="Elder Magus Pendant",quality=3,slot="Neck",dropRate="17.46%"},
  {itemID=18371,name="Mindtap Talisman",quality=3,slot="Trinket",dropRate="7.45%"},
  {itemID=18350,name="Amplifying Cloak",quality=2,slot="Back",dropRate="21.44%",equipLoc="INVTYPE_CLOAK"},
  {itemID=18351,name="Magically Sealed Bracers",quality=2,slot="Wrist, Plate",dropRate="24.36%",armorKey="PLATE"},
  {itemID=22309,name="Pattern: Big Bag of Enchantment",quality=2,slot="Tailoring (300)"}
}}}
bosses[#bosses + 1] = {name="Tsu'zee",npcID=11467,level="59",lootByMode={["normal"]={
  {itemID=18387,name="Brightspark Gloves",quality=3,slot="Hands, Cloth",dropRate="24.79%",armorKey="CLOTH"},
  {itemID=18346,name="Threadbare Trousers",quality=2,slot="Legs, Cloth",dropRate="33.94%",armorKey="CLOTH"},
  {itemID=18345,name="Murmuring Ring",quality=2,slot="Ring",dropRate="30.28%"}
}}}
bosses[#bosses + 1] = {name="Immol'thar",npcID=11496,level="61",lootByMode={["normal"]={
  {itemID=18389,name="Cloak of the Cosmos",quality=3,slot="Back",dropRate="14.35%",equipLoc="INVTYPE_CLOAK"},
  {itemID=18385,name="Robe of Everlasting Night",quality=3,slot="Chest, Cloth",dropRate="15.33%",armorKey="CLOTH"},
  {itemID=18377,name="Quickdraw Gloves",quality=3,slot="Hands, Leather",dropRate="21.01%",armorKey="LEATHER"},
  {itemID=18391,name="Eyestalk Cord",quality=3,slot="Waist, Leather",dropRate="20.08%",armorKey="LEATHER"},
  {itemID=18394,name="Demon Howl Wristguards",quality=3,slot="Wrist, Mail",dropRate="17.51%",armorKey="MAIL"},
  {itemID=18379,name="Odious Greaves",quality=3,slot="Feet, Mail",dropRate=" 19.81%",armorKey="MAIL"},
  {itemID=18384,name="Bile-etched Spaulders",quality=3,slot="Shoulder, Plate",dropRate="14.71%",armorKey="PLATE"},
  {itemID=18381,name="Evil Eye Pendant",quality=3,slot="Neck",dropRate="17.78%"},
  {itemID=18370,name="Vigilance Charm",quality=3,slot="Trinket",dropRate="6.30%"},
  {itemID=18372,name="Blade of the New Moon",quality=3,slot="One-Hand, Dagger",dropRate="6.99%",weaponKey="DAGGER"}
}}}
bosses[#bosses + 1] = {name="Lord Hel'nurath",npcID=14506,level="62",lootByMode={["normal"]={
  {itemID=18757,name="Diabolic Mantle",quality=3,slot="Shoulder, Cloth",dropRate="23.12%",armorKey="CLOTH"},
  {itemID=18754,name="Fel Hardened Bracers",quality=3,slot="Wrist, Plate",dropRate="19.24%",armorKey="PLATE"},
  {itemID=18756,name="Dreadguard's Protector",quality=3,slot="Shield",dropRate="19.77%",armorKey="SHIELD"},
  {itemID=18755,name="Xorothian Firestick",quality=3,slot="Gun",dropRate="21.92%",weaponKey="GUN"}
}}}
bosses[#bosses + 1] = {name="Prince Tortheldrin",npcID=11486,level="61",lootByMode={["normal"]={
  {itemID=18382,name="Fluctuating Cloak",quality=3,slot="Back (has random enchantment)",dropRate="21.84%",equipLoc="INVTYPE_CLOAK"},
  {itemID=18373,name="Chestplate of Tranquility",quality=3,slot="Chest, Leather",dropRate="6.32%",armorKey="LEATHER"},
  {itemID=18375,name="Bracers of the Eclipse",quality=3,slot="Wrist, Leather",dropRate="15.62%",armorKey="LEATHER"},
  {itemID=18378,name="Silvermoon Leggings",quality=3,slot="Legs, Mail",dropRate="21.20%",armorKey="MAIL"},
  {itemID=18380,name="Eldritch Reinforced Legplates",quality=3,slot="Legs, Plate",dropRate="15.87%",armorKey="PLATE"},
  {itemID=18395,name="Emerald Flame Ring",quality=3,slot="Ring",dropRate="14.55%"},
  {itemID=18336,name="Gauntlet of Gordok Might",quality=1,slot="Quest Item"},
  {itemID=18392,name="Distracting Dagger",quality=3,slot="Off Hand, Dagger",dropRate="14.70%",weaponKey="DAGGER"},
  {itemID=18396,name="Mind Carver",quality=3,slot="Main Hand, Sword",dropRate="14.62%",weaponKey="SWORD_1H"},
  {itemID=18376,name="Timeworn Mace",quality=3,slot="One-Hand, Mace",dropRate="14.40%",weaponKey="MACE_1H"},
  {itemID=18388,name="Stoneshatter",quality=3,slot="Crossbow",dropRate="7.72%",weaponKey="CROSSBOW"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=18344,name="Stonebark Gauntlets",quality=3,slot="Hands, Leather",dropRate="0.47%",armorKey="LEATHER"},
  {itemID=18340,name="Eidolon Talisman",quality=3,slot="Neck",dropRate="0.58%"},
  {itemID=18338,name="Wand of Arcane Potency",quality=3,slot="Wand",dropRate="0.78%",weaponKey="WAND"}
}}}
D.companion["dire_maul_west"] = {location="Feralas", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Guard Mol'dar",npcID=14326,level="59",lootByMode={["normal"]={
  {itemID=18496,name="Heliotrope Cloak",quality=3,slot="Back",dropRate="4.68%",equipLoc="INVTYPE_CLOAK"},
  {itemID=18497,name="Sublime Wristguards",quality=3,slot="Wrist, Cloth",dropRate="4.14%",armorKey="CLOTH"},
  {itemID=18494,name="Denwatcher's Shoulders",quality=3,slot="Shoulder, Mail",dropRate="4.62%",armorKey="MAIL"},
  {itemID=18493,name="Bulky Iron Spaulders",quality=3,slot="Shoulder, Plate",dropRate="3.96%",armorKey="PLATE"},
  {itemID=18498,name="Hedgecutter",quality=3,slot="One-Hand, Axe",dropRate="4.94%",weaponKey="AXE_1H"},
  {itemID=18268,name="Gordok Inner Door Key",quality=1,slot="Key",dropRate="100%"},
  {itemID=18450,name="Robe of Combustion",quality=2,slot="Chest, Cloth",dropRate="6.57%",armorKey="CLOTH"},
  {itemID=18451,name="Hyena Hide Belt",quality=2,slot="Waist, Leather",dropRate="6.61%",armorKey="LEATHER"},
  {itemID=18458,name="Modest Armguards",quality=2,slot="Wrist, Mail",dropRate="7.12%",armorKey="MAIL"},
  {itemID=18459,name="Gallant's Wristguards",quality=2,slot="Wrist, Plate",dropRate="6.09%",armorKey="PLATE"},
  {itemID=18464,name="Gordok Nose Ring",quality=2,slot="Ring",dropRate="6.52%"},
  {itemID=18462,name="Jagged Bone Fist",quality=2,slot="One-Hand, Fist Weapon",dropRate="7.54%",weaponKey="FIST"},
  {itemID=18463,name="Ogre Pocket Knife",quality=2,slot="One-Hand, Sword",dropRate="7.38%",weaponKey="SWORD_1H"},
  {itemID=18460,name="Unsophisticated Hand Cannon",quality=2,slot="Gun",dropRate="5.86%",weaponKey="GUN"}
}}}
bosses[#bosses + 1] = {name="Stomper Kreeg",npcID=14322,level="59",lootByMode={["normal"]={
  {itemID=18425,name="Kreeg's Mug",quality=2,slot="Held in Off-Hand",dropRate="40.24%"},
  {itemID=18269,name="Gordok Green Grog",quality=2,slot="Drink",dropRate="100%"},
  {itemID=18284,name="Kreeg's Stout Beatdown",quality=2,slot="Drink",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Guard Fengus",npcID=14321,level="59",lootByMode={["normal"]={
  {itemID=18450,name="Robe of Combustion",quality=2,slot="Chest, Cloth",dropRate="9.76%",armorKey="CLOTH"},
  {itemID=18451,name="Hyena Hide Belt",quality=2,slot="Waist, Leather",dropRate="10.64%",armorKey="LEATHER"},
  {itemID=18458,name="Modest Armguards",quality=2,slot="Wrist, Mail",dropRate="11.41%",armorKey="MAIL"},
  {itemID=18459,name="Gallant's Wristguards",quality=2,slot="Wrist, Plate",dropRate="9.60%",armorKey="PLATE"},
  {itemID=18464,name="Gordok Nose Ring",quality=2,slot="Ring",dropRate="11.41%"},
  {itemID=18462,name="Jagged Bone Fist",quality=2,slot="One-Hand, Fist Weapon",dropRate="11.79%",weaponKey="FIST"},
  {itemID=18463,name="Ogre Pocket Knife",quality=2,slot="One-Hand, Sword",dropRate="11.02%",weaponKey="SWORD_1H"},
  {itemID=18460,name="Unsophisticated Hand Cannon",quality=2,slot="Gun",dropRate="9.07%",weaponKey="GUN"},
  {itemID=18266,name="Gordok Courtyard Key",quality=1,slot="Key",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Knot Thimblejack",npcID=14338,level="50",lootByMode={["normal"]={
  {itemID=18517,name="Pattern: Chromatic Cloak",quality=4,slot="Leatherworking (300)",dropRate="0.92%"},
  {itemID=18518,name="Pattern: Hide of the Wild",quality=4,slot="Leatherworking (300)",dropRate="1.29%"},
  {itemID=18519,name="Pattern: Shifting Cloak",quality=4,slot="Leatherworking (300)",dropRate="1.14%"},
  {itemID=18414,name="Pattern: Belt of the Archmage",quality=4,slot="Tailoring (300)",dropRate="1.00%"},
  {itemID=18418,name="Pattern: Cloak of Warding",quality=3,slot="Tailoring (300)",dropRate="9.75%"},
  {itemID=18415,name="Pattern: Felcloth Gloves",quality=3,slot="Tailoring (300)",dropRate="9.62%"},
  {itemID=18416,name="Pattern: Inferno Gloves",quality=3,slot="Tailoring (300)",dropRate="10.66%"},
  {itemID=18417,name="Pattern: Mooncloth Gloves",quality=3,slot="Tailoring (300)",dropRate="10.28%"},
  {itemID=18514,name="Pattern: Girdle of Insight",quality=3,slot="Leatherworking (300)",dropRate="10.90%"},
  {itemID=18515,name="Pattern: Mongoose Boots",quality=3,slot="Leatherworking (300)",dropRate="11.18%"},
  {itemID=18516,name="Pattern: Swift Flight Bracers",quality=3,slot="Leatherworking (300)",dropRate="10.26%"},
  {itemID=18240,name="Ogre Tannin",quality=2,slot="Quest Item",dropRate="100%"},
  {itemID=18509,name="Chromatic Cloak",quality=4,slot="Back",equipLoc="INVTYPE_CLOAK"},
  {itemID=18510,name="Hide of the Wild",quality=4,slot="Back",equipLoc="INVTYPE_CLOAK"},
  {itemID=18511,name="Shifting Cloak",quality=4,slot="Back",equipLoc="INVTYPE_CLOAK"},
  {itemID=18405,name="Belt of the Archmage",quality=4,slot="Waist, Cloth",armorKey="CLOTH"},
  {itemID=18413,name="Cloak of Warding",quality=3,slot="Back",equipLoc="INVTYPE_CLOAK"},
  {itemID=18407,name="Felcloth Gloves",quality=3,slot="Hands, Cloth",armorKey="CLOTH"},
  {itemID=18408,name="Inferno Gloves",quality=3,slot="Hands, Cloth",armorKey="CLOTH"},
  {itemID=18409,name="Mooncloth Gloves",quality=3,slot="Hands, Cloth",armorKey="CLOTH"},
  {itemID=18504,name="Girdle of Insight",quality=3,slot="Waist, Leather",armorKey="LEATHER"},
  {itemID=18506,name="Mongoose Boots",quality=3,slot="Feet, Leather",armorKey="LEATHER"},
  {itemID=18508,name="Swift Flight Bracers",quality=3,slot="Wrist, Mail",armorKey="MAIL"}
}}}
bosses[#bosses + 1] = {name="Guard Slip'kik",npcID=14323,level="59",lootByMode={["normal"]={
  {itemID=18496,name="Heliotrope Cloak",quality=3,slot="Back",dropRate="5.82%",equipLoc="INVTYPE_CLOAK"},
  {itemID=18497,name="Sublime Wristguards",quality=3,slot="Wrist, Cloth",dropRate="4.75%",armorKey="CLOTH"},
  {itemID=18494,name="Denwatcher's Shoulders",quality=3,slot="Shoulder, Mail",dropRate="5.70%",armorKey="MAIL"},
  {itemID=18493,name="Bulky Iron Spaulders",quality=3,slot="Shoulder, Plate",dropRate="4.89%",armorKey="PLATE"},
  {itemID=18498,name="Hedgecutter",quality=3,slot="One-Hand, Axe",dropRate="6.01%",weaponKey="AXE_1H"},
  {itemID=18450,name="Robe of Combustion",quality=2,slot="Chest, Cloth",dropRate="6.78%",armorKey="CLOTH"},
  {itemID=18451,name="Hyena Hide Belt",quality=2,slot="Waist, Leather",dropRate="7.83%",armorKey="LEATHER"},
  {itemID=18458,name="Modest Armguards",quality=2,slot="Wrist, Mail",dropRate="7.63%",armorKey="MAIL"},
  {itemID=18459,name="Gallant's Wristguards",quality=2,slot="Wrist, Plate",dropRate="6.98%",armorKey="PLATE"},
  {itemID=18464,name="Gordok Nose Ring",quality=2,slot="Ring",dropRate="7.36%"},
  {itemID=18462,name="Jagged Bone Fist",quality=2,slot="One-Hand, Fist Weapon",dropRate="8.52%",weaponKey="FIST"},
  {itemID=18463,name="Ogre Pocket Knife",quality=2,slot="One-Hand, Sword",dropRate="7.74%",weaponKey="SWORD_1H"},
  {itemID=18460,name="Unsophisticated Hand Cannon",quality=2,slot="Gun",dropRate="6.66%",weaponKey="GUN"}
}}}
bosses[#bosses + 1] = {name="Captain Kromcrush",npcID=14325,level="61",lootByMode={["normal"]={
  {itemID=18507,name="Boots of the Full Moon",quality=3,slot="Feet, Cloth",dropRate="18.75%",armorKey="CLOTH"},
  {itemID=18505,name="Mugger's Belt",quality=3,slot="Waist, Leather",dropRate="18.06%",armorKey="LEATHER"},
  {itemID=18503,name="Kromcrush's Chestplate",quality=3,slot="Chest, Plate",dropRate="17.48%",armorKey="PLATE"},
  {itemID=18502,name="Monstrous Glaive",quality=3,slot="Polearm",dropRate="21.47%",weaponKey="POLEARM"}
}}}
bosses[#bosses + 1] = {name="King Gordok",npcID=11501,level="62",lootByMode={["normal"]={
  {itemID=18526,name="Crown of the Ogre King",quality=3,slot="Head, Cloth",dropRate="17.17%",armorKey="CLOTH"},
  {itemID=18525,name="Bracers of Prosperity",quality=3,slot="Wrist, Leather",dropRate="19.15%",armorKey="LEATHER"},
  {itemID=18527,name="Harmonious Gauntlets",quality=3,slot="Hands, Mail",dropRate="19.73%",armorKey="MAIL"},
  {itemID=18524,name="Leggings of Destruction",quality=3,slot="Legs, Mail",dropRate="18.55%",armorKey="MAIL"},
  {itemID=18521,name="Grimy Metal Boots",quality=3,slot="Feet, Plate",dropRate="17.80%",armorKey="PLATE"},
  {itemID=18522,name="Band of the Ogre King",quality=3,slot="Ring",dropRate="14.96%"},
  {itemID=18523,name="Brightly Glowing Stone",quality=3,slot="Held in Off-Hand",dropRate="20.21%"},
  {itemID=18520,name="Barbarous Blade",quality=3,slot="Two-Hand, Sword",dropRate="16.44%",weaponKey="SWORD_2H"},
  {itemID=19258,name="Ace of Warlords",quality=3,slot="Darkmoon Faire Card",dropRate="1.84%"},
  {itemID=18780,name="Top Half of Advanced Armorsmithing: Volume I",quality=3,slot="Quest Item",dropRate="6.00%"},
  {itemID=12727,name="Plans: Enchanted Thorium Breastplate",quality=3,slot="Quest Reward: Blacksmithing (300)"}
}}}
bosses[#bosses + 1] = {name="Cho'Rush the Observer",npcID=14324,level="60",lootByMode={["normal"]={
  {itemID=18490,name="Insightful Hood",quality=3,slot="Head, Leather",dropRate="21.46%",armorKey="LEATHER"},
  {itemID=18484,name="Cho'Rush's Blade",quality=3,slot="One-Hand, Sword",dropRate="22.46%",weaponKey="SWORD_1H"},
  {itemID=18485,name="Observer's Shield",quality=3,slot="Shield",dropRate="22.96%",armorKey="SHIELD"},
  {itemID=18483,name="Mana Channeling Wand",quality=3,slot="Wand",dropRate="19.01%",weaponKey="WAND"}
}}}
bosses[#bosses + 1] = {name="DM North Tribute Chest",npcID=11501,level="60",lootByMode={["normal"]={
  {itemID=18538,name="Treant's Bane",quality=4,slot="Two-Hand, Axe",weaponKey="AXE_2H"},
  {itemID=18495,name="Redoubt Cloak",quality=3,slot="Back",equipLoc="INVTYPE_CLOAK"},
  {itemID=18532,name="Mindsurge Robe",quality=3,slot="Chest, Cloth",armorKey="CLOTH"},
  {itemID=18528,name="Cyclone Spaulders",quality=3,slot="Shoulder, Leather",armorKey="LEATHER"},
  {itemID=18530,name="Ogre Forged Hauberk",quality=3,slot="Chest, Mail",armorKey="MAIL"},
  {itemID=18533,name="Gordok Bracers of Power",quality=3,slot="Wrist, Plate",armorKey="PLATE"},
  {itemID=18529,name="Elemental Plate Girdle",quality=3,slot="Waist, Plate (has random enchantment)",armorKey="PLATE"},
  {itemID=18500,name="Tarnished Elven Ring",quality=3,slot="Ring"},
  {itemID=18537,name="Counterattack Lodestone",quality=3,slot="Trinket"},
  {itemID=18531,name="Unyielding Maul",quality=3,slot="Two-Hand, Mace",weaponKey="MACE_2H"},
  {itemID=18534,name="Rod of the Ogre Magi",quality=3,slot="Staff",weaponKey="STAFF"},
  {itemID=18499,name="Barrier Shield",quality=3,slot="Shield",armorKey="SHIELD"},
  {itemID=18475,name="Oddly Magical Belt",quality=2,slot="Waist, Cloth",armorKey="CLOTH"},
  {itemID=18478,name="Hyena Hide Jerkin",quality=2,slot="Chest, Leather",armorKey="LEATHER"},
  {itemID=18477,name="Shaggy Leggings",quality=2,slot="Legs, Leather",armorKey="LEATHER"},
  {itemID=18476,name="Mud Stained Boots",quality=2,slot="Feet, Leather",armorKey="LEATHER"},
  {itemID=18479,name="Carrion Scorpid Helm",quality=2,slot="Head, Mail",armorKey="MAIL"},
  {itemID=18480,name="Scarab Plate Helm",quality=2,slot="Head, Plate",armorKey="PLATE"},
  {itemID=18481,name="Skullcracking Mace",quality=2,slot="Two-Hand, Mace",weaponKey="MACE_2H"},
  {itemID=18482,name="Ogre Toothpick Shooter",quality=2,slot="Bow",weaponKey="BOW"},
  {itemID=18655,name="Schematic: Major Recombobulator",quality=2,slot="Engineering (275)"}
}}}
D.companion["dire_maul_north"] = {location="Feralas", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Blood Steward of Kirtonos",npcID=14861,level="61",lootByMode={["normal"]={
  {itemID=13523,name="Blood of Innocents",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Kirtonos the Herald",npcID=10506,level="60",lootByMode={["normal"]={
  {itemID=13956,name="Clutch of Andros",quality=3,slot="Waist, Cloth",dropRate="15.31%",armorKey="CLOTH"},
  {itemID=13957,name="Gargoyle Slashers",quality=3,slot="Hands, Leather",dropRate="14.40%",armorKey="LEATHER"},
  {itemID=13969,name="Loomguard Armbraces",quality=3,slot="Wrist, Mail",dropRate="16.25%",armorKey="MAIL"},
  {itemID=13967,name="Windreaver Greaves",quality=3,slot="Feet, Mail",dropRate="14.87%",armorKey="MAIL"},
  {itemID=13955,name="Stoneform Shoulders",quality=3,slot="Shoulder, Plate",dropRate="14.73%",armorKey="PLATE"},
  {itemID=13960,name="Heart of the Fiend",quality=3,slot="Neck",dropRate="16.36%"},
  {itemID=14024,name="Frightalon",quality=3,slot="One-Hand, Dagger",dropRate="15.55%",weaponKey="DAGGER"},
  {itemID=13983,name="Gravestone War Axe",quality=3,slot="Two-Hand, Axe",dropRate="12.78%",weaponKey="AXE_2H"},
  {itemID=16734,name="Boots of Valor",quality=3,slot="Feet, Plate (D1, Warrior)",dropRate="11.12%",armorKey="PLATE",classes={WARRIOR=true}}
}}}
bosses[#bosses + 1] = {name="Jandice Barov",npcID=10503,level="61",lootByMode={["normal"]={
  {itemID=18689,name="Phantasmal Cloak",quality=3,slot="Back",dropRate="7.52%",equipLoc="INVTYPE_CLOAK"},
  {itemID=14543,name="Darkshade Gloves",quality=3,slot="Hands, Cloth",dropRate="0.26%",armorKey="CLOTH"},
  {itemID=14545,name="Ghostloom Leggings",quality=3,slot="Legs, Leather",dropRate="8.81%",armorKey="LEATHER"},
  {itemID=14548,name="Royal Cap Spaulders",quality=3,slot="Shoulder, Mail",dropRate="10.06%",armorKey="MAIL"},
  {itemID=18690,name="Wraithplate Leggings",quality=3,slot="Legs, Plate",dropRate="8.59%",armorKey="PLATE"},
  {itemID=14541,name="Barovian Family Sword",quality=3,slot="Two-Hand, Sword",dropRate="8.27%",weaponKey="SWORD_2H"},
  {itemID=22394,name="Staff of Metanoia",quality=3,slot="Staff",dropRate="8.67%",weaponKey="STAFF"},
  {itemID=13725,name="Krastinov's Bag of Horrors",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=13523,name="Blood of Innocents",quality=1,slot="Quest Item",dropRate="17.8%"},
  {itemID=16701,name="Dreadmist Mantle",quality=3,slot="Shoulder, Cloth (D1, Warlock)",dropRate="12.20%",armorKey="CLOTH",classes={WARLOCK=true}}
}}}
bosses[#bosses + 1] = {name="Rattlegore",npcID=11622,level="61",lootByMode={["normal"]={
  {itemID=14538,name="Deadwalker Mantle",quality=3,slot="Shoulder, Cloth",dropRate="11.32%",armorKey="CLOTH"},
  {itemID=14539,name="Bone Ring Helm",quality=3,slot="Head, Leather",dropRate="10.89%",armorKey="LEATHER"},
  {itemID=18686,name="Bone Golem Shoulders",quality=3,slot="Shoulder, Mail",dropRate="9.04%",armorKey="MAIL"},
  {itemID=14537,name="Corpselight Greaves",quality=3,slot="Feet, Plate",dropRate="10.22%",armorKey="PLATE"},
  {itemID=14531,name="Frightskull Shaft",quality=3,slot="Two-Hand, Mace",dropRate="9.55%",weaponKey="MACE_2H"},
  {itemID=14528,name="Rattlecage Buckler",quality=3,slot="Shield",dropRate="9.16%",armorKey="SHIELD"},
  {itemID=13873,name="Viewing Room Key",quality=1,slot="Key",dropRate="100%"},
  {itemID=16711,name="Shadowcraft Boots",quality=3,slot="Feet, Leather (D1, Rogue)",dropRate="14.32%",armorKey="LEATHER",classes={ROGUE=true}},
  {itemID=18782,name="Top Half of Advanced Armorsmithing: Volume II",quality=3,slot="Quest Item",dropRate="5.71%"},
  {itemID=12726,name="Plans: Enchanted Thorium Leggings",quality=3,slot="Quest Reward: Blacksmithing (300)"}
}}}
bosses[#bosses + 1] = {name="Death Knight Darkreaver",npcID=14516,level="62",lootByMode={["normal"]={
  {itemID=18760,name="Necromantic Band",quality=3,slot="Ring",dropRate="24.75%"},
  {itemID=18758,name="Specter's Blade",quality=3,slot="One-Hand, Dagger",dropRate="15.72%",weaponKey="DAGGER"},
  {itemID=18759,name="Malicious Axe",quality=3,slot="Two-Hand, Axe",dropRate="24.75%",weaponKey="AXE_2H"},
  {itemID=18761,name="Oblivion's Touch",quality=3,slot="Wand",dropRate="17.17%",weaponKey="WAND"},
  {itemID=18749,name="Charger's Lost Soul",quality=1,slot="Quest Item",dropRate="10.93%"}
}}}
bosses[#bosses + 1] = {name="Marduk Blackpool",npcID=10433,level="58",lootByMode={["normal"]={
  {itemID=18692,name="Death Knight Sabatons",quality=3,slot="Feet, Plate",dropRate="6.29%",armorKey="PLATE"},
  {itemID=14576,name="Ebon Hilt of Marduk",quality=3,slot="One-Hand, Sword",dropRate="6.55%",weaponKey="SWORD_1H"}
}}}
bosses[#bosses + 1] = {name="Vectus",npcID=10432,level="60",lootByMode={["normal"]={
  {itemID=14577,name="Skullsmoke Pants",quality=3,slot="Legs, Cloth",dropRate="5.24%",armorKey="CLOTH"},
  {itemID=18691,name="Dark Advisor's Pendant",quality=3,slot="Neck",dropRate="6.16%"}
}}}
bosses[#bosses + 1] = {name="Ras Frostwhisper",npcID=10508,level="62",lootByMode={["normal"]={
  {itemID=13314,name="Alanna's Embrace",quality=4,slot="Chest, Cloth",dropRate="1.07%",armorKey="CLOTH"},
  {itemID=14340,name="Freezing Lich Robes",quality=3,slot="Chest, Cloth",dropRate="12.55%",armorKey="CLOTH"},
  {itemID=18693,name="Shivery Handwraps",quality=3,slot="Hands, Cloth",dropRate="12.38%",armorKey="CLOTH"},
  {itemID=14503,name="Death's Clutch",quality=3,slot="Shoulder, Leather",dropRate="11.73%",armorKey="LEATHER"},
  {itemID=14502,name="Frostbite Girdle",quality=3,slot="Waist, Leather",dropRate="11.20%",armorKey="LEATHER"},
  {itemID=18694,name="Shadowy Mail Greaves",quality=3,slot="Feet, Mail",dropRate="14.63%",armorKey="MAIL"},
  {itemID=14522,name="Maelstrom Leggings",quality=3,slot="Legs, Mail",dropRate="13.01%",armorKey="MAIL"},
  {itemID=14525,name="Boneclenched Gauntlets",quality=3,slot="Hands, Plate",dropRate="11.45%",armorKey="PLATE"},
  {itemID=18695,name="Spellbound Tome",quality=3,slot="Held in Off-Hand",dropRate="10.86%"},
  {itemID=13952,name="Iceblade Hacker",quality=3,slot="One-Hand, Axe",dropRate="9.74%",weaponKey="AXE_1H"},
  {itemID=14487,name="Bonechill Hammer",quality=3,slot="One-Hand, Mace",dropRate="11.92%",weaponKey="MACE_1H"},
  {itemID=18696,name="Intricately Runed Shield",quality=3,slot="Shield",dropRate="13.04%",armorKey="SHIELD"},
  {itemID=16689,name="Magister's Mantle",quality=3,slot="Shoulder, Cloth (D1, Mage)",dropRate="11.93%",armorKey="CLOTH",classes={MAGE=true}},
  {itemID=13521,name="Recipe: Flask of Supreme Power",quality=2,slot="Alchemy (300)",dropRate="2.92%"},
  {itemID=13626,name="Human Head of Ras Frostwhisper",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=13986,name="Crown of Caer Darrow",quality=3,slot="Quest Reward: Head, Cloth",armorKey="CLOTH"},
  {itemID=13984,name="Darrowspike",quality=3,slot="Quest Reward: One-Hand, Dagger",weaponKey="DAGGER"},
  {itemID=13982,name="Warblade of Caer Darrow",quality=3,slot="Quest Reward: Two-Hand, Sword",weaponKey="SWORD_2H"},
  {itemID=14002,name="Darrowshire Strongguard",quality=3,slot="Quest Reward: Shield",armorKey="SHIELD"},
  {itemID=12736,name="Frostwhisper's Embalming Fluid",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Kormok",npcID=16118,level="60",lootByMode={["normal"]={
  {itemID=22303,name="Ironweave Pants",quality=3,slot="Legs, Cloth",dropRate="23.33%",armorKey="CLOTH"},
  {itemID=22326,name="Amalgam's Band",quality=3,slot="Ring",dropRate="16.67%"},
  {itemID=22331,name="Band of the Steadfast Hero",quality=3,slot="Ring",dropRate="15.42%"},
  {itemID=22332,name="Blade of Necromancy",quality=3,slot="One-Hand, Sword",dropRate="25.42%",weaponKey="SWORD_1H"},
  {itemID=22333,name="Hammer of Divine Might",quality=3,slot="Two-Hand, Mace",dropRate="12.50%",weaponKey="MACE_2H"},
  {itemID=21984,name="Left Piece of Lord Valthalak's Amulet",quality=1,slot="Quest Item"},
  {itemID=22046,name="Right Piece of Lord Valthalak's Amulet",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Instructor Malicia",npcID=10505,level="60",lootByMode={["normal"]={
  {itemID=16710,name="Shadowcraft Bracers",quality=3,slot="Wrist, Leather (D1, Rogue)",dropRate="3.51%",armorKey="LEATHER",classes={ROGUE=true}},
  {itemID=18681,name="Burial Shawl",quality=3,slot="Shoulder, Cloth",dropRate="1.81%",armorKey="CLOTH"},
  {itemID=14633,name="Necropile Mantle",quality=3,slot="Shoulder, Cloth",dropRate="1.12%",armorKey="CLOTH"},
  {itemID=14626,name="Necropile Robe",quality=3,slot="Chest, Cloth",dropRate="1.27%",armorKey="CLOTH"},
  {itemID=14629,name="Necropile Cuffs",quality=3,slot="Wrist, Cloth",dropRate="1.03%",armorKey="CLOTH"},
  {itemID=14631,name="Necropile Boots",quality=3,slot="Feet, Cloth",dropRate="0.88%",armorKey="CLOTH"},
  {itemID=14632,name="Necropile Leggings",quality=3,slot="Legs, Cloth",dropRate="0.85%",armorKey="CLOTH"},
  {itemID=14637,name="Cadaverous Armor",quality=3,slot="Chest, Leather",dropRate="1.51%",armorKey="LEATHER"},
  {itemID=14640,name="Cadaverous Gloves",quality=3,slot="Hands, Leather",dropRate="0.82%",armorKey="LEATHER"},
  {itemID=14636,name="Cadaverous Belt",quality=3,slot="Waist, Leather",dropRate="0.60%",armorKey="LEATHER"},
  {itemID=14638,name="Cadaverous Leggings",quality=3,slot="Legs, Leather",dropRate="1.09%",armorKey="LEATHER"},
  {itemID=18682,name="Ghoul Skin Leggings",quality=3,slot="Legs, Leather",dropRate="1.00%",armorKey="LEATHER"},
  {itemID=14641,name="Cadaverous Walkers",quality=3,slot="Feet, Leather",dropRate="0.67%",armorKey="LEATHER"},
  {itemID=14611,name="Bloodmail Hauberk",quality=3,slot="Chest, Mail",dropRate="0.54%",armorKey="MAIL"},
  {itemID=14615,name="Bloodmail Gauntlets",quality=3,slot="Hands, Mail",dropRate="0.09%",armorKey="MAIL"},
  {itemID=14614,name="Bloodmail Belt",quality=3,slot="Waist, Mail",dropRate="0.60%",armorKey="MAIL"},
  {itemID=14612,name="Bloodmail Legguards",quality=3,slot="Legs, Mail",dropRate="0.42%",armorKey="MAIL"},
  {itemID=14616,name="Bloodmail Boots",quality=3,slot="Feet, Mail",dropRate="0.36%",armorKey="MAIL"},
  {itemID=14624,name="Deathbone Chestplate",quality=3,slot="Chest, Plate",dropRate="0.45%",armorKey="PLATE"},
  {itemID=14622,name="Deathbone Gauntlets",quality=3,slot="Hands, Plate",dropRate="0.45%",armorKey="PLATE"},
  {itemID=14620,name="Deathbone Girdle",quality=3,slot="Waist, Plate",dropRate="0.67%",armorKey="PLATE"},
  {itemID=14623,name="Deathbone Legguards",quality=3,slot="Legs, Plate",dropRate="1.12%",armorKey="PLATE"},
  {itemID=14621,name="Deathbone Sabatons",quality=3,slot="Feet, Plate",dropRate="0.57%",armorKey="PLATE"},
  {itemID=18684,name="Dimly Opalescent Ring",quality=3,slot="Ring",dropRate="0.85%"},
  {itemID=23201,name="Libram of Divinity",quality=3,slot="Relic, Libram",armorKey="LIBRAM"},
  {itemID=23200,name="Totem of Sustaining",quality=3,slot="Relic, Totem",dropRate="3.5%",armorKey="TOTEM"},
  {itemID=18683,name="Hammer of the Vesper",quality=3,slot="One-Hand, Mace",dropRate="1.39%",weaponKey="MACE_1H"},
  {itemID=18680,name="Ancient Bone Bow",quality=3,slot="Bow",dropRate="0.91%",weaponKey="BOW"}
}}}
bosses[#bosses + 1] = {name="Doctor Theolen Krastinov",npcID=11261,level="60",lootByMode={["normal"]={
  {itemID=16684,name="Magister's Gloves",quality=3,slot="Hands, Cloth (D1, Mage)",dropRate="9.75%",armorKey="CLOTH",classes={MAGE=true}},
  {itemID=18681,name="Burial Shawl",quality=3,slot="Shoulder, Cloth",dropRate="2.81%",armorKey="CLOTH"},
  {itemID=14633,name="Necropile Mantle",quality=3,slot="Shoulder, Cloth",dropRate="1.91%",armorKey="CLOTH"},
  {itemID=14626,name="Necropile Robe",quality=3,slot="Chest, Cloth",dropRate="2.37%",armorKey="CLOTH"},
  {itemID=14629,name="Necropile Cuffs",quality=3,slot="Wrist, Cloth",dropRate="1.82%",armorKey="CLOTH"},
  {itemID=14631,name="Necropile Boots",quality=3,slot="Feet, Cloth",dropRate="2.42%",armorKey="CLOTH"},
  {itemID=14632,name="Necropile Leggings",quality=3,slot="Legs, Cloth",dropRate="2.16%",armorKey="CLOTH"},
  {itemID=18682,name="Ghoul Skin Leggings",quality=3,slot="Legs, Leather",dropRate="3.14%",armorKey="LEATHER"},
  {itemID=14637,name="Cadaverous Armor",quality=3,slot="Chest, Leather",dropRate="2.08%",armorKey="LEATHER"},
  {itemID=14638,name="Cadaverous Leggings",quality=3,slot="Legs, Leather",dropRate="1.93%",armorKey="LEATHER"},
  {itemID=14640,name="Cadaverous Gloves",quality=3,slot="Hands, Leather",dropRate="1.43%",armorKey="LEATHER"},
  {itemID=14636,name="Cadaverous Belt",quality=3,slot="Waist, Leather",dropRate="1.82%",armorKey="LEATHER"},
  {itemID=14641,name="Cadaverous Walkers",quality=3,slot="Feet, Leather",dropRate="1.91%",armorKey="LEATHER"},
  {itemID=14612,name="Bloodmail Legguards",quality=3,slot="Legs, Mail",dropRate="0.87%",armorKey="MAIL"},
  {itemID=14616,name="Bloodmail Boots",quality=3,slot="Feet, Mail",dropRate="0.53%",armorKey="MAIL"},
  {itemID=14615,name="Bloodmail Gauntlets",quality=3,slot="Hands, Mail",dropRate="0.78%",armorKey="MAIL"},
  {itemID=14614,name="Bloodmail Belt",quality=3,slot="Waist, Mail",dropRate="0.42%",armorKey="MAIL"},
  {itemID=14611,name="Bloodmail Hauberk",quality=3,slot="Chest, Mail",dropRate="0.79%",armorKey="MAIL"},
  {itemID=14621,name="Deathbone Sabatons",quality=3,slot="Feet, Plate",dropRate="1.61%",armorKey="PLATE"},
  {itemID=14620,name="Deathbone Girdle",quality=3,slot="Waist, Plate",dropRate="1.32%",armorKey="PLATE"},
  {itemID=14622,name="Deathbone Gauntlets",quality=3,slot="Hands, Plate",dropRate="1.52%",armorKey="PLATE"},
  {itemID=14624,name="Deathbone Chestplate",quality=3,slot="Chest, Plate",dropRate="1.64%",armorKey="PLATE"},
  {itemID=14623,name="Deathbone Legguards",quality=3,slot="Legs, Plate",dropRate="1.75%",armorKey="PLATE"},
  {itemID=18684,name="Dimly Opalescent Ring",quality=3,slot="Ring",dropRate="0.85%"},
  {itemID=23201,name="Libram of Divinity",quality=3,slot="Relic, Libram",armorKey="LIBRAM"},
  {itemID=23200,name="Totem of Sustaining",quality=3,slot="Relic, Totem",dropRate="3.5%",armorKey="TOTEM"},
  {itemID=18683,name="Hammer of the Vesper",quality=3,slot="One-Hand, Mace",dropRate="2.54%",weaponKey="MACE_1H"},
  {itemID=18680,name="Ancient Bone Bow",quality=3,slot="Bow",dropRate="3.21%",weaponKey="BOW"},
  {itemID=13523,name="Blood of Innocents",quality=1,slot="Quest Item",dropRate="25.7%"}
}}}
bosses[#bosses + 1] = {name="Lorekeeper Polkelt",npcID=10901,level="60",lootByMode={["normal"]={
  {itemID=16705,name="Dreadmist Wraps",quality=3,slot="Hands, Cloth (D1, Warlock)",dropRate="14.54%",armorKey="CLOTH",classes={WARLOCK=true}},
  {itemID=18681,name="Burial Shawl",quality=3,slot="Shoulder, Cloth",dropRate="0.53%",armorKey="CLOTH"},
  {itemID=14633,name="Necropile Mantle",quality=3,slot="Shoulder, Cloth",dropRate="0.67%",armorKey="CLOTH"},
  {itemID=14626,name="Necropile Robe",quality=3,slot="Chest, Cloth",dropRate="0.55%",armorKey="CLOTH"},
  {itemID=14629,name="Necropile Cuffs",quality=3,slot="Wrist, Cloth",dropRate="0.47%",armorKey="CLOTH"},
  {itemID=14631,name="Necropile Boots",quality=3,slot="Feet, Cloth",dropRate="0.57%",armorKey="CLOTH"},
  {itemID=14632,name="Necropile Leggings",quality=3,slot="Legs, Cloth",dropRate="0.89%",armorKey="CLOTH"},
  {itemID=18682,name="Ghoul Skin Leggings",quality=3,slot="Legs, Leather",dropRate="0.57%",armorKey="LEATHER"},
  {itemID=14637,name="Cadaverous Armor",quality=3,slot="Chest, Leather",dropRate="0.65%",armorKey="LEATHER"},
  {itemID=14638,name="Cadaverous Leggings",quality=3,slot="Legs, Leather",dropRate="0.79%",armorKey="LEATHER"},
  {itemID=14640,name="Cadaverous Gloves",quality=3,slot="Hands, Leather",dropRate="0.83%",armorKey="LEATHER"},
  {itemID=14636,name="Cadaverous Belt",quality=3,slot="Waist, Leather",dropRate="0.63%",armorKey="LEATHER"},
  {itemID=14641,name="Cadaverous Walkers",quality=3,slot="Feet, Leather",dropRate="0.47%",armorKey="LEATHER"},
  {itemID=14612,name="Bloodmail Legguards",quality=3,slot="Legs, Mail",dropRate="0.26%",armorKey="MAIL"},
  {itemID=14616,name="Bloodmail Boots",quality=3,slot="Feet, Mail",dropRate="0.14%",armorKey="MAIL"},
  {itemID=14615,name="Bloodmail Gauntlets",quality=3,slot="Hands, Mail",dropRate="0.45%",armorKey="MAIL"},
  {itemID=14614,name="Bloodmail Belt",quality=3,slot="Waist, Mail",dropRate="0.18%",armorKey="MAIL"},
  {itemID=14611,name="Bloodmail Hauberk",quality=3,slot="Chest, Mail",dropRate="0.30%",armorKey="MAIL"},
  {itemID=14621,name="Deathbone Sabatons",quality=3,slot="Feet, Plate",dropRate="0.49%",armorKey="PLATE"},
  {itemID=14620,name="Deathbone Girdle",quality=3,slot="Waist, Plate",dropRate="0.32%",armorKey="PLATE"},
  {itemID=14622,name="Deathbone Gauntlets",quality=3,slot="Hands, Plate",dropRate="0.30%",armorKey="PLATE"},
  {itemID=14624,name="Deathbone Chestplate",quality=3,slot="Chest, Plate",dropRate="0.30%",armorKey="PLATE"},
  {itemID=14623,name="Deathbone Legguards",quality=3,slot="Legs, Plate",dropRate="0.41%",armorKey="PLATE"},
  {itemID=18684,name="Dimly Opalescent Ring",quality=3,slot="Ring",dropRate="0.85%"},
  {itemID=23201,name="Libram of Divinity",quality=3,slot="Relic, Libram",armorKey="LIBRAM"},
  {itemID=23200,name="Totem of Sustaining",quality=3,slot="Relic, Totem",dropRate="3.5%",armorKey="TOTEM"},
  {itemID=18683,name="Hammer of the Vesper",quality=3,slot="One-Hand, Mace",dropRate="0.67%",weaponKey="MACE_1H"},
  {itemID=18680,name="Ancient Bone Bow",quality=3,slot="Bow",dropRate="0.49%",weaponKey="BOW"}
}}}
bosses[#bosses + 1] = {name="The Ravenian",npcID=10507,level="60",lootByMode={["normal"]={
  {itemID=16716,name="Wildheart Belt",quality=3,slot="Waist, Leather (D1, Druid)",dropRate="2.60%",armorKey="LEATHER",classes={DRUID=true}},
  {itemID=18681,name="Burial Shawl",quality=3,slot="Shoulder, Cloth",dropRate="1.32%",armorKey="CLOTH"},
  {itemID=14633,name="Necropile Mantle",quality=3,slot="Shoulder, Cloth",dropRate="0.76%",armorKey="CLOTH"},
  {itemID=14626,name="Necropile Robe",quality=3,slot="Chest, Cloth",dropRate="1.04%",armorKey="CLOTH"},
  {itemID=14629,name="Necropile Cuffs",quality=3,slot="Wrist, Cloth",dropRate="0.89%",armorKey="CLOTH"},
  {itemID=14631,name="Necropile Boots",quality=3,slot="Feet, Cloth",dropRate="1.32%",armorKey="CLOTH"},
  {itemID=14632,name="Necropile Leggings",quality=3,slot="Legs, Cloth",dropRate="1.41%",armorKey="CLOTH"},
  {itemID=18682,name="Ghoul Skin Leggings",quality=3,slot="Legs, Leather",dropRate="0.95%",armorKey="LEATHER"},
  {itemID=14637,name="Cadaverous Armor",quality=3,slot="Chest, Leather",dropRate="1.52%",armorKey="LEATHER"},
  {itemID=14638,name="Cadaverous Leggings",quality=3,slot="Legs, Leather",dropRate="0.82%",armorKey="LEATHER"},
  {itemID=14640,name="Cadaverous Gloves",quality=3,slot="Hands, Leather",dropRate="1.02%",armorKey="LEATHER"},
  {itemID=14636,name="Cadaverous Belt",quality=3,slot="Waist, Leather",dropRate="0.95%",armorKey="LEATHER"},
  {itemID=14641,name="Cadaverous Walkers",quality=3,slot="Feet, Leather",dropRate="0.93%",armorKey="LEATHER"},
  {itemID=14612,name="Bloodmail Legguards",quality=3,slot="Legs, Mail",dropRate="0.20%",armorKey="MAIL"},
  {itemID=14616,name="Bloodmail Boots",quality=3,slot="Feet, Mail",dropRate="0.33%",armorKey="MAIL"},
  {itemID=14615,name="Bloodmail Gauntlets",quality=3,slot="Hands, Mail",dropRate="0.11%",armorKey="MAIL"},
  {itemID=14614,name="Bloodmail Belt",quality=3,slot="Waist, Mail",dropRate="0.09%",armorKey="MAIL"},
  {itemID=14611,name="Bloodmail Hauberk",quality=3,slot="Chest, Mail",dropRate="0.04%",armorKey="MAIL"},
  {itemID=14621,name="Deathbone Sabatons",quality=3,slot="Feet, Plate",dropRate="1.06%",armorKey="PLATE"},
  {itemID=14620,name="Deathbone Girdle",quality=3,slot="Waist, Plate",dropRate="0.91%",armorKey="PLATE"},
  {itemID=14622,name="Deathbone Gauntlets",quality=3,slot="Hands, Plate",dropRate="0.69%",armorKey="PLATE"},
  {itemID=14624,name="Deathbone Chestplate",quality=3,slot="Chest, Plate",dropRate="1.15%",armorKey="PLATE"},
  {itemID=14623,name="Deathbone Legguards",quality=3,slot="Legs, Plate",dropRate="0.89%",armorKey="PLATE"},
  {itemID=18684,name="Dimly Opalescent Ring",quality=3,slot="Ring",dropRate="0.85%"},
  {itemID=23201,name="Libram of Divinity",quality=3,slot="Relic, Libram",armorKey="LIBRAM"},
  {itemID=23200,name="Totem of Sustaining",quality=3,slot="Relic, Totem",dropRate="3.5%",armorKey="TOTEM"},
  {itemID=18683,name="Hammer of the Vesper",quality=3,slot="One-Hand, Mace",dropRate="1.52%",weaponKey="MACE_1H"},
  {itemID=18680,name="Ancient Bone Bow",quality=3,slot="Bow",dropRate="1.74%",weaponKey="BOW"}
}}}
bosses[#bosses + 1] = {name="Lord Alexei Barov",npcID=10504,level="60",lootByMode={["normal"]={
  {itemID=16722,name="Lightforge Bracers",quality=3,slot="Wrist, Plate (D1, Paladin)",dropRate="3.37%",armorKey="PLATE",classes={PALADIN=true}},
  {itemID=18681,name="Burial Shawl",quality=3,slot="Shoulder, Cloth",dropRate="4.94%",armorKey="CLOTH"},
  {itemID=14633,name="Necropile Mantle",quality=3,slot="Shoulder, Cloth",dropRate="3.39%",armorKey="CLOTH"},
  {itemID=14626,name="Necropile Robe",quality=3,slot="Chest, Cloth",dropRate="5.30%",armorKey="CLOTH"},
  {itemID=14629,name="Necropile Cuffs",quality=3,slot="Wrist, Cloth",dropRate="4.05%",armorKey="CLOTH"},
  {itemID=14631,name="Necropile Boots",quality=3,slot="Feet, Cloth",dropRate="2.86%",armorKey="CLOTH"},
  {itemID=14632,name="Necropile Leggings",quality=3,slot="Legs, Cloth",dropRate="2.38%",armorKey="CLOTH"},
  {itemID=18682,name="Ghoul Skin Leggings",quality=3,slot="Legs, Leather",dropRate="4.79%",armorKey="LEATHER"},
  {itemID=14637,name="Cadaverous Armor",quality=3,slot="Chest, Leather",dropRate="4.55%",armorKey="LEATHER"},
  {itemID=14638,name="Cadaverous Leggings",quality=3,slot="Legs, Leather",dropRate="2.08%",armorKey="LEATHER"},
  {itemID=14640,name="Cadaverous Gloves",quality=3,slot="Hands, Leather",dropRate="2.35%",armorKey="LEATHER"},
  {itemID=14636,name="Cadaverous Belt",quality=3,slot="Waist, Leather",dropRate="2.83%",armorKey="LEATHER"},
  {itemID=14641,name="Cadaverous Walkers",quality=3,slot="Feet, Leather",dropRate="2.38%",armorKey="LEATHER"},
  {itemID=14612,name="Bloodmail Legguards",quality=3,slot="Legs, Mail",dropRate="1.01%",armorKey="MAIL"},
  {itemID=14616,name="Bloodmail Boots",quality=3,slot="Feet, Mail",dropRate="0.83%",armorKey="MAIL"},
  {itemID=14615,name="Bloodmail Gauntlets",quality=3,slot="Hands, Mail",dropRate="0.62%",armorKey="MAIL"},
  {itemID=14614,name="Bloodmail Belt",quality=3,slot="Waist, Mail",dropRate="1.13%",armorKey="MAIL"},
  {itemID=14611,name="Bloodmail Hauberk",quality=3,slot="Chest, Mail",dropRate="1.43%",armorKey="MAIL"},
  {itemID=14621,name="Deathbone Sabatons",quality=3,slot="Feet, Plate",dropRate="1.49%",armorKey="PLATE"},
  {itemID=14620,name="Deathbone Girdle",quality=3,slot="Waist, Plate",dropRate="1.73%",armorKey="PLATE"},
  {itemID=14622,name="Deathbone Gauntlets",quality=3,slot="Hands, Plate",dropRate="1.61%",armorKey="PLATE"},
  {itemID=14624,name="Deathbone Chestplate",quality=3,slot="Chest, Plate",dropRate="2.65%",armorKey="PLATE"},
  {itemID=14623,name="Deathbone Legguards",quality=3,slot="Legs, Plate",dropRate="2.20%",armorKey="PLATE"},
  {itemID=18684,name="Dimly Opalescent Ring",quality=3,slot="Ring",dropRate="0.85%"},
  {itemID=23201,name="Libram of Divinity",quality=3,slot="Relic, Libram",armorKey="LIBRAM"},
  {itemID=23200,name="Totem of Sustaining",quality=3,slot="Relic, Totem",dropRate="3.5%",armorKey="TOTEM"},
  {itemID=18683,name="Hammer of the Vesper",quality=3,slot="One-Hand, Mace",dropRate="4.67%",weaponKey="MACE_1H"},
  {itemID=18680,name="Ancient Bone Bow",quality=3,slot="Bow",dropRate="4.70%",weaponKey="BOW"}
}}}
bosses[#bosses + 1] = {name="Lady Illucia Barov",npcID=10502,level="60",lootByMode={["normal"]={
  {itemID=18681,name="Burial Shawl",quality=3,slot="Shoulder, Cloth",dropRate="1.20%",armorKey="CLOTH"},
  {itemID=14633,name="Necropile Mantle",quality=3,slot="Shoulder, Cloth",dropRate="1.07%",armorKey="CLOTH"},
  {itemID=14626,name="Necropile Robe",quality=3,slot="Chest, Cloth",dropRate="1.30%",armorKey="CLOTH"},
  {itemID=14629,name="Necropile Cuffs",quality=3,slot="Wrist, Cloth",dropRate="1.17%",armorKey="CLOTH"},
  {itemID=14631,name="Necropile Boots",quality=3,slot="Feet, Cloth",dropRate="0.94%",armorKey="CLOTH"},
  {itemID=14632,name="Necropile Leggings",quality=3,slot="Legs, Cloth",dropRate="0.78%",armorKey="CLOTH"},
  {itemID=18682,name="Ghoul Skin Leggings",quality=3,slot="Legs, Leather",dropRate="1.61%",armorKey="LEATHER"},
  {itemID=14637,name="Cadaverous Armor",quality=3,slot="Chest, Leather",dropRate="0.94%",armorKey="LEATHER"},
  {itemID=14638,name="Cadaverous Leggings",quality=3,slot="Legs, Leather",dropRate="1.15%",armorKey="LEATHER"},
  {itemID=14640,name="Cadaverous Gloves",quality=3,slot="Hands, Leather",dropRate="1.12%",armorKey="LEATHER"},
  {itemID=14636,name="Cadaverous Belt",quality=3,slot="Waist, Leather",dropRate="0.94%",armorKey="LEATHER"},
  {itemID=14641,name="Cadaverous Walkers",quality=3,slot="Feet, Leather",dropRate="0.70%",armorKey="LEATHER"},
  {itemID=14612,name="Bloodmail Legguards",quality=3,slot="Legs, Mail",dropRate="0.44%",armorKey="MAIL"},
  {itemID=14616,name="Bloodmail Boots",quality=3,slot="Feet, Mail",dropRate="0.34%",armorKey="MAIL"},
  {itemID=14615,name="Bloodmail Gauntlets",quality=3,slot="Hands, Mail",dropRate="0.49%",armorKey="MAIL"},
  {itemID=14614,name="Bloodmail Belt",quality=3,slot="Waist, Mail",dropRate="0.42%",armorKey="MAIL"},
  {itemID=14611,name="Bloodmail Hauberk",quality=3,slot="Chest, Mail",dropRate="0.44%",armorKey="MAIL"},
  {itemID=14621,name="Deathbone Sabatons",quality=3,slot="Feet, Plate",dropRate="0.75%",armorKey="PLATE"},
  {itemID=14620,name="Deathbone Girdle",quality=3,slot="Waist, Plate",dropRate="0.70%",armorKey="PLATE"},
  {itemID=14622,name="Deathbone Gauntlets",quality=3,slot="Hands, Plate",dropRate="0.60%",armorKey="PLATE"},
  {itemID=14624,name="Deathbone Chestplate",quality=3,slot="Chest, Plate",dropRate="0.81%",armorKey="PLATE"},
  {itemID=14623,name="Deathbone Legguards",quality=3,slot="Legs, Plate",dropRate="0.83%",armorKey="PLATE"},
  {itemID=18684,name="Dimly Opalescent Ring",quality=3,slot="Ring",dropRate="0.85%"},
  {itemID=23201,name="Libram of Divinity",quality=3,slot="Relic, Libram",armorKey="LIBRAM"},
  {itemID=23200,name="Totem of Sustaining",quality=3,slot="Relic, Totem",dropRate="3.5%",armorKey="TOTEM"},
  {itemID=18683,name="Hammer of the Vesper",quality=3,slot="One-Hand, Mace",dropRate="1.35%",weaponKey="MACE_1H"},
  {itemID=18680,name="Ancient Bone Bow",quality=3,slot="Bow",dropRate="1.17%",weaponKey="BOW"}
}}}
bosses[#bosses + 1] = {name="Darkmaster Gandling",npcID=1853,level="61",lootByMode={["normal"]={
  {itemID=13937,name="Headmaster's Charge",quality=4,slot="Staff",dropRate="1.11%",weaponKey="STAFF"},
  {itemID=14514,name="Pattern: Robe of the Void",quality=4,slot="Tailoring (300) Classes: Warlock",dropRate="6.71%",classes={WARLOCK=true}},
  {itemID=14153,name="Robe of the Void",quality=4,slot="Chest, Cloth Classes: Warlock",armorKey="CLOTH",classes={WARLOCK=true}},
  {itemID=13944,name="Tombstone Breastplate",quality=3,slot="Chest, Leather",dropRate="8.96%",armorKey="LEATHER"},
  {itemID=13398,name="Boots of the Shrieker",quality=3,slot="Feet, Leather",dropRate="10.75%",armorKey="LEATHER"},
  {itemID=13950,name="Detention Strap",quality=3,slot="Waist, Mail",dropRate="0.24%",armorKey="MAIL"},
  {itemID=13951,name="Vigorsteel Vambraces",quality=3,slot="Wrist, Plate",dropRate="10.38%",armorKey="PLATE"},
  {itemID=22433,name="Don Mauricio's Band of Domination",quality=3,slot="Ring",dropRate="7.72%"},
  {itemID=13964,name="Witchblade",quality=3,slot="Main Hand, Dagger",dropRate="9.82%",weaponKey="DAGGER"},
  {itemID=13953,name="Silent Fang",quality=3,slot="One-Hand, Sword",dropRate="9.68%",weaponKey="SWORD_1H"},
  {itemID=13938,name="Bonecreeper Stylus",quality=3,slot="Wand",dropRate="8.80% ",weaponKey="WAND"},
  {itemID=16698,name="Dreadmist Mask",quality=3,slot="Head, Cloth (D1, Warlock)",dropRate="8.78%",armorKey="CLOTH",classes={WARLOCK=true}},
  {itemID=16686,name="Magister's Crown",quality=3,slot="Head, Cloth (D1, Mage)",dropRate="8.60%",armorKey="CLOTH",classes={MAGE=true}},
  {itemID=16693,name="Devout Crown",quality=3,slot="Head, Cloth (D1, Priest)",dropRate="7.89%",armorKey="CLOTH",classes={PRIEST=true}},
  {itemID=16707,name="Shadowcraft Cap",quality=3,slot="Head, Leather (D1, Rogue)",dropRate="6.65%",armorKey="LEATHER",classes={ROGUE=true}},
  {itemID=16720,name="Wildheart Cowl",quality=3,slot="Head, Leather (D1, Druid)",dropRate="7.09%",armorKey="LEATHER",classes={DRUID=true}},
  {itemID=16677,name="Beaststalker's Cap",quality=3,slot="Head, Mail (D1, Hunter)",dropRate="7.00%",armorKey="MAIL",classes={HUNTER=true}},
  {itemID=16667,name="Coif of Elements",quality=3,slot="Head, Mail (D1, Shaman)",dropRate="2.86%",armorKey="MAIL",classes={SHAMAN=true}},
  {itemID=16731,name="Helm of Valor",quality=3,slot="Head, Plate (D1, Warrior)",dropRate="6.54%",armorKey="PLATE",classes={WARRIOR=true}},
  {itemID=16727,name="Lightforge Helm",quality=3,slot="Head, Plate (D1, Paladin)",dropRate="5.32%",armorKey="PLATE",classes={PALADIN=true}},
  {itemID=19276,name="Ace of Portals",quality=3,slot="Darkmoon Faire Card",dropRate="2.20%"},
  {itemID=13501,name="Recipe: Major Mana Potion",quality=2,slot="Alchemy (295)",dropRate="8.64%"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=18697,name="Coldstone Slippers",quality=3,slot="Feet, Cloth",dropRate="0.01%",armorKey="CLOTH"},
  {itemID=18698,name="Tattered Leather Hood",quality=3,slot="Head, Leather",dropRate="0.01%",armorKey="LEATHER"},
  {itemID=18699,name="Icy Tomb Spaulders",quality=3,slot="Shoulder, Leather",dropRate="0.01%",armorKey="LEATHER"},
  {itemID=18700,name="Malefic Bracers",quality=3,slot="Wrist, Leather",dropRate="0.01%",armorKey="LEATHER"},
  {itemID=14536,name="Bonebrace Hauberk",quality=3,slot="Chest, Mail",dropRate="0.01%",armorKey="MAIL"},
  {itemID=18702,name="Belt of the Ordained",quality=3,slot="Waist, Plate",dropRate="0.01%",armorKey="PLATE"},
  {itemID=18701,name="Innervating Band",quality=3,slot="Ring",dropRate="0.01%"},
  {itemID=16254,name="Formula: Enchant Weapon - Lifestealing",quality=3,slot="Enchanting (300) Spectral Researcher",dropRate="0.93%"},
  {itemID=16255,name="Formula: Enchant 2H Weapon - Major Spirit",quality=2,slot="Enchanting (300) Scholomance Adept",dropRate="0.88%"},
  {itemID=15773,name="Pattern: Wicked Leather Armor",quality=2,slot="Leatherworking (300) Spectral Researcher",dropRate="3.03%"},
  {itemID=15776,name="Pattern: Runic Leather Armor",quality=2,slot="Leatherworking (300) Scholomance Dark Summoner",dropRate="1.62%"},
  {itemID=12753,name="Skin of Shadow",quality=2,slot="Quest Item"},
  {itemID=13920,name="Healthy Dragon Scale",quality=1,slot="This Item Begins a Quest"},
  {itemID=16705,name="Dreadmist Wraps",quality=3,slot="Hands, Cloth (D1)",dropRate="0.03%",armorKey="CLOTH"},
  {itemID=16684,name="Magister's Gloves",quality=3,slot="Hands, Cloth (D1)",dropRate="1.27%",armorKey="CLOTH"},
  {itemID=16685,name="Magister's Belt",quality=3,slot="Wrist, Cloth (D1)",dropRate="0.22%",armorKey="CLOTH"},
  {itemID=16710,name="Shadowcraft Bracers",quality=3,slot="Wrist, Leather (D1)",dropRate="1.53%",armorKey="LEATHER"},
  {itemID=16716,name="Wildheart Belt",quality=3,slot="Wrist, Leather (D1)",dropRate="1.84%",armorKey="LEATHER"},
  {itemID=16722,name="Lightforge Bracers",quality=3,slot="Wrist, Plate (D1)",dropRate="2.72%",armorKey="PLATE"}
}}}
D.companion["scholomance"] = {location="Western Plaguelands", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Skul",npcID=10393,level="58",lootByMode={["normal"]={
  {itemID=13395,name="Skul's Fingerbone Claws",quality=3,slot="Hands, Leather",dropRate="36.52%",armorKey="LEATHER"},
  {itemID=13394,name="Skul's Cold Embrace",quality=3,slot="Chest, Plate",dropRate="24.16%",armorKey="PLATE"},
  {itemID=13396,name="Skul's Ghastly Touch",quality=3,slot="Wand",dropRate="16.85%",weaponKey="WAND"}
}}}
bosses[#bosses + 1] = {name="Mailbox Keys",level="60",lootByMode={["normal"]={
  {itemID=13304,name="Festival Lane Postbox Key",quality=1,slot="Key",dropRate="45.19%"},
  {itemID=13303,name="Crusaders' Square Postbox Key",quality=1,slot="Key",dropRate="43.46%"},
  {itemID=13307,name="Fras Siabi's Postbox Key",quality=1,slot="Key",dropRate="42.88%"},
  {itemID=13305,name="Elders' Square Postbox Key",quality=1,slot="Key",dropRate="36.87%"},
  {itemID=13302,name="Market Row Postbox Key",quality=1,slot="Key",dropRate="35.58%"},
  {itemID=13306,name="King's Square Postbox Key",quality=1,slot="Key",dropRate="37.69%"}
}}}
bosses[#bosses + 1] = {name="Fras Siabi",npcID=11058,level="61",lootByMode={["normal"]={
  {itemID=13172,name="Siabi's Premium Tobacco",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=13171,name="Smokey's Lighter",quality=2,slot="Quest Reward: Trinket"}
}}}
bosses[#bosses + 1] = {name="Hearthsinger Forresten",npcID=10558,level="57",lootByMode={["normal"]={
  {itemID=13378,name="Songbird Blouse",quality=3,slot="Chest, Leather",dropRate="15.31%",armorKey="LEATHER"},
  {itemID=13383,name="Woollies of the Prancing Minstrel",quality=3,slot="Legs, Mail",dropRate="18.42%",armorKey="MAIL"},
  {itemID=13384,name="Rainbow Girdle",quality=3,slot="Waist, Plate",dropRate="19.21%",armorKey="PLATE"},
  {itemID=13379,name="Piccolo of the Flaming Fire",quality=3,slot="Trinket",dropRate="15.13%"},
  {itemID=16682,name="Magister's Boots",quality=3,slot="Feet, Cloth (D1, Mage)",dropRate="10.86%",armorKey="CLOTH",classes={MAGE=true}}
}}}
bosses[#bosses + 1] = {name="The Unforgiven",npcID=10516,level="57",lootByMode={["normal"]={
  {itemID=13409,name="Tearfall Bracers",quality=3,slot="Wrist, Cloth",dropRate="14.62%",armorKey="CLOTH"},
  {itemID=13404,name="Mask of the Unforgiven",quality=3,slot="Head, Leather",dropRate="14.96%",armorKey="LEATHER"},
  {itemID=13405,name="Wailing Nightbane Pauldrons",quality=3,slot="Shoulder, Plate",dropRate="12.10%",armorKey="PLATE"},
  {itemID=13408,name="Soul Breaker",quality=3,slot="One-Hand, Axe",dropRate="19.33%",weaponKey="AXE_1H"},
  {itemID=16717,name="Wildheart Gloves",quality=3,slot="Hands, Leather (D1, Druid)",dropRate="12.61%",armorKey="LEATHER",classes={DRUID=true}}
}}}
bosses[#bosses + 1] = {name="Timmy the Cruel",npcID=10808,level="58",lootByMode={["normal"]={
  {itemID=13403,name="Grimgore Noose",quality=3,slot="Waist, Cloth",dropRate="16.48%",armorKey="CLOTH"},
  {itemID=13402,name="Timmy's Galoshes",quality=3,slot="Feet, Mail",dropRate="16.74%",armorKey="MAIL"},
  {itemID=13400,name="Vambraces of the Sadist",quality=3,slot="Wrist, Plate",dropRate="14.02%",armorKey="PLATE"},
  {itemID=13401,name="The Cruel Hand of Timmy",quality=3,slot="One-Hand, Mace",dropRate="16.87%",weaponKey="MACE_1H"},
  {itemID=16724,name="Lightforge Gauntlets",quality=3,slot="Hands, Plate (D1, Paladin)",dropRate="10.42%",armorKey="PLATE",classes={PALADIN=true}}
}}}
bosses[#bosses + 1] = {name="Malor's Strongbox",level="60",lootByMode={["normal"]={
  {itemID=12845,name="Medallion of Faith",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Crimson Hammersmith (Summon)",npcID=11120,level="60",lootByMode={["normal"]={
  {itemID=18781,name="Bottom Half of Advanced Armorsmithing: Volume II",quality=3,slot="Quest Item",dropRate="41.6%"},
  {itemID=12726,name="Plans: Enchanted Thorium Leggings",quality=3,slot="Quest Reward: Blacksmithing (300)"},
  {itemID=13351,name="Crimson Hammersmith's Apron",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=12824,name="Plans: Enchanted Battlehammer",quality=2,slot="Quest Reward: Blacksmithing (280)"}
}}}
bosses[#bosses + 1] = {name="Cannon Master Willey",npcID=10997,level="60",lootByMode={["normal"]={
  {itemID=22405,name="Mantle of the Scarlet Crusade",quality=3,slot="Shoulder, Cloth",dropRate="16.03%",armorKey="CLOTH"},
  {itemID=22407,name="Helm of the New Moon",quality=3,slot="Head, Leather",dropRate="13.61%",armorKey="LEATHER"},
  {itemID=18721,name="Barrage Girdle",quality=3,slot="Waist, Mail",dropRate="12.39%",armorKey="MAIL"},
  {itemID=13381,name="Master Cannoneer Boots",quality=3,slot="Feet, Plate",dropRate="12.86%",armorKey="PLATE"},
  {itemID=22403,name="Diana's Pearl Necklace",quality=3,slot="Neck",dropRate="14.27%"},
  {itemID=13382,name="Cannonball Runner",quality=3,slot="Trinket",dropRate="12.28%"},
  {itemID=22404,name="Willey's Back Scratcher",quality=3,slot="Main Hand, Fist Weapon",dropRate="6.26%",weaponKey="FIST"},
  {itemID=22406,name="Redemption",quality=3,slot="Staff",dropRate="7.04%",weaponKey="STAFF"},
  {itemID=13380,name="Willey's Portable Howitzer",quality=3,slot="Gun",dropRate="10.71%",weaponKey="GUN"},
  {itemID=13377,name="Miniature Cannon Balls",quality=3,slot="Bullet",dropRate="66.61%"},
  {itemID=16708,name="Shadowcraft Spaulders",quality=3,slot="Shoulder, Leather (D1, Rogue)",dropRate="10.68%",armorKey="LEATHER",classes={ROGUE=true}},
  {itemID=12839,name="Plans: Heartseeker",quality=3,slot="Blacksmithing (300)",dropRate="4.98%"},
  {itemID=12783,name="Heartseeker",quality=3,slot="One-Hand, Dagger",weaponKey="DAGGER"}
}}}
bosses[#bosses + 1] = {name="Archivist Galford",npcID=10811,level="60",lootByMode={["normal"]={
  {itemID=13386,name="Archivist Cape",quality=3,slot="Back",dropRate="18.45%",equipLoc="INVTYPE_CLOAK"},
  {itemID=18716,name="Ash Covered Boots",quality=3,slot="Feet, Leather",dropRate="16.30%",armorKey="LEATHER"},
  {itemID=13387,name="Foresight Girdle",quality=3,slot="Waist, Mail",dropRate="18.24%",armorKey="MAIL"},
  {itemID=13385,name="Tome of Knowledge",quality=3,slot="Held in Off-Hand",dropRate="9.87%"},
  {itemID=22897,name="Tome of Conjure Food VII",quality=3,slot="Book Classes: Mage",dropRate="4.86%",classes={MAGE=true}},
  {itemID=12811,name="Righteous Orb",quality=2,slot="Reagent",dropRate="61.3%"},
  {itemID=14679,name="Of Love and Family",quality=1,slot="Quest Item"},
  {itemID=16692,name="Devout Gloves",quality=3,slot="Hands, Cloth (D1, Priest)",dropRate="12.46%",armorKey="CLOTH",classes={PRIEST=true}}
}}}
bosses[#bosses + 1] = {name="Balnazzar",npcID=10813,level="62",lootByMode={["normal"]={
  {itemID=13353,name="Book of the Dead",quality=4,slot="Held in Off-Hand",dropRate="1.37%"},
  {itemID=14512,name="Pattern: Truefaith Vestments",quality=4,slot="Tailoring (300)",dropRate="3.02%"},
  {itemID=14154,name="Truefaith Vestments",quality=4,slot="Chest, Cloth Classes: Priest",armorKey="CLOTH",classes={PRIEST=true}},
  {itemID=18720,name="Shroud of the Nathrezim",quality=3,slot="Shoulder, Cloth",dropRate="10.54%",armorKey="CLOTH"},
  {itemID=13369,name="Fire Striders",quality=3,slot="Feet, Cloth",dropRate="14.84%",armorKey="CLOTH"},
  {itemID=13358,name="Wyrmtongue Shoulders",quality=3,slot="Shoulder, Leather",dropRate="11.58%",armorKey="LEATHER"},
  {itemID=13359,name="Crown of Tyranny",quality=3,slot="Head, Mail",dropRate="13.94%",armorKey="MAIL"},
  {itemID=18718,name="Grand Crusader's Helm",quality=3,slot="Head, Plate",dropRate="10.16%",armorKey="PLATE"},
  {itemID=12103,name="Star of Mystaria",quality=3,slot="Neck",dropRate="12.48%"},
  {itemID=13360,name="Gift of the Elven Magi",quality=3,slot="One-Hand, Dagger",dropRate="13.66%",weaponKey="DAGGER"},
  {itemID=13348,name="Demonshear",quality=3,slot="Two-Hand, Sword",dropRate="13.94%",weaponKey="SWORD_2H"},
  {itemID=18717,name="Hammer of the Grand Crusader",quality=3,slot="Two-Hand, Mace",dropRate="11.91%",weaponKey="MACE_2H"},
  {itemID=16725,name="Lightforge Boots",quality=3,slot="Feet, Plate (D1, Paladin)",dropRate="11.11%",armorKey="PLATE",classes={PALADIN=true}},
  {itemID=13520,name="Recipe: Flask of Distilled Wisdom",quality=2,slot="Alchemy (300)",dropRate="1.94%"},
  {itemID=13250,name="Head of Balnazzar",quality=1,slot="This Item Begins a Quest"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=18743,name="Gracious Cape",quality=3,slot="Back",dropRate="0.01%",equipLoc="INVTYPE_CLOAK"},
  {itemID=17061,name="Juno's Shadow",quality=3,slot="Back",dropRate="0.01%",equipLoc="INVTYPE_CLOAK"},
  {itemID=18745,name="Sacred Cloth Leggings",quality=3,slot="Legs, Cloth",dropRate="0.01%",armorKey="CLOTH"},
  {itemID=18744,name="Plaguebat Fur Gloves",quality=3,slot="Hands, Leather",dropRate="0.00%",armorKey="LEATHER"},
  {itemID=18736,name="Plaguehound Leggings",quality=3,slot="Legs, Leather",dropRate="0.00%",armorKey="LEATHER"},
  {itemID=18742,name="Stratholme Militia Shoulderguard",quality=3,slot="Shoulder, Mail",dropRate="0.00%",armorKey="MAIL"},
  {itemID=18741,name="Morlune's Bracer",quality=3,slot="Wrist, Plate",dropRate="0.01%",armorKey="PLATE"},
  {itemID=16249,name="Formula: Enchant 2H Weapon - Major Intellect",quality=2,slot="Enchanting (300) Crimson Sorcerer",dropRate="1.19%"},
  {itemID=16248,name="Formula: Enchant Weapon - Unholy",quality=2,slot="Enchanting (295) Thuzadin Shadowcaster",dropRate="0.36%"},
  {itemID=18658,name="Schematic: Ultra-Flash Shadow Reflector",quality=2,slot="Engineering (300) Crimson Inquisitor",dropRate="1.82%"},
  {itemID=16052,name="Schematic: Voice Amplification Modulator",quality=2,slot="Engineering (290) Crimson Inquisitor",dropRate="1.99%"},
  {itemID=15777,name="Pattern: Runic Leather Shoulders",quality=2,slot="Leatherworking (300) Crimson Battle Mage",dropRate="1.00%"},
  {itemID=15768,name="Pattern: Wicked Leather Belt",quality=2,slot="Leatherworking (300) Ghoul Ravener",dropRate="0.85%"},
  {itemID=14495,name="Pattern: Ghostweave Pants",quality=2,slot="Tailoring (290) Spectral Citizen",dropRate="2.13%"},
  {itemID=16697,name="Devout Bracers",quality=3,slot="Wrist, Cloth (D1)",dropRate="1.15%",armorKey="CLOTH"},
  {itemID=16702,name="Dreadmist Belt",quality=3,slot="Waist, Cloth (D1)",dropRate="0.90%",armorKey="CLOTH"},
  {itemID=16685,name="Magister's Belt",quality=3,slot="Waist, Cloth (D1)",dropRate="0.80%",armorKey="CLOTH"},
  {itemID=16714,name="Wildheart Bracers",quality=3,slot="Wrist, Leather (D1)",dropRate="1.49%",armorKey="LEATHER"},
  {itemID=16681,name="Beaststalker's Bindings",quality=3,slot="Wrist, Mail (D1)",dropRate="1.64%",armorKey="MAIL"},
  {itemID=16671,name="Bindings of Elements",quality=3,slot="Wrist, Mail (D1)",dropRate="1.90%",armorKey="MAIL"},
  {itemID=16736,name="Belt of Valor",quality=3,slot="Waist, Plate (D1)",dropRate="2.02%",armorKey="PLATE"},
  {itemID=16723,name="Lightforge Belt",quality=3,slot="Waist, Plate (D1)",dropRate="1.83%",armorKey="PLATE"},
  {itemID=12811,name="Righteous Orb",quality=2,slot="Reagent",dropRate="5.09%"},
  {itemID=12735,name="Frayed Abomination Stitching",quality=2,slot="Quest Item",dropRate="17.5%"}
}}}
D.companion["stratholme_live"] = {location="Eastern Plaguelands", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Stonespine",npcID=10809,level="60",lootByMode={["normal"]={
  {itemID=13397,name="Stoneskin Gargoyle Cape",quality=3,slot="Back",dropRate="23.44%",equipLoc="INVTYPE_CLOAK"},
  {itemID=13954,name="Verdant Footpads",quality=3,slot="Feet, Leather",dropRate="25.36%",armorKey="LEATHER"},
  {itemID=13399,name="Gargoyle Shredder Talons",quality=3,slot="Off Hand, Fist Weapon",dropRate="26.16%",weaponKey="FIST"}
}}}
bosses[#bosses + 1] = {name="Baroness Anastari",npcID=10436,level="59",lootByMode={["normal"]={
  {itemID=18730,name="Shadowy Laced Handwraps",quality=3,slot="Hands, Cloth",dropRate="13.54%",armorKey="CLOTH"},
  {itemID=18728,name="Anastari Heirloom",quality=3,slot="Neck",dropRate="11.92%"},
  {itemID=13534,name="Banshee Finger",quality=3,slot="Wand",dropRate="13.42%",weaponKey="WAND"},
  {itemID=18729,name="Screeching Bow",quality=3,slot="Bow",dropRate="15.59%",weaponKey="BOW"},
  {itemID=13535,name="Coldtouch Phantom Wraps",quality=2,slot="Chest, Cloth",dropRate="9.84%",armorKey="CLOTH"},
  {itemID=13537,name="Chillhide Bracers",quality=2,slot="Wrist, Leather",dropRate="9.71%",armorKey="LEATHER"},
  {itemID=13538,name="Windshrieker Pauldrons",quality=2,slot="Shoulder, Mail",dropRate="9.75%",armorKey="MAIL"},
  {itemID=13539,name="Banshee's Touch",quality=2,slot="Hands, Plate",dropRate="8.27%",armorKey="PLATE"},
  {itemID=13514,name="Wail of the Banshee",quality=2,slot="Unique",dropRate="7.73%"},
  {itemID=16704,name="Dreadmist Sandals",quality=3,slot="Feet, Cloth (D1, Warlock)",dropRate="13.16%",armorKey="CLOTH",classes={WARLOCK=true}}
}}}
bosses[#bosses + 1] = {name="Black Guard Swordsmith (Summon)",npcID=11121,level="62",lootByMode={["normal"]={
  {itemID=18783,name="Bottom Half of Advanced Armorsmithing: Volume III",quality=3,slot="Quest Item",dropRate="23.5%"},
  {itemID=12725,name="Plans: Enchanted Thorium Helm",quality=3,slot="Quest Reward: Blacksmithing (300)"},
  {itemID=13350,name="Insignia of the Black Guard",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=12825,name="Plans: Blazing Rapier",quality=2,slot="Quest Reward: Blacksmithing (280)"}
}}}
bosses[#bosses + 1] = {name="Nerub'enkan",npcID=10437,level="60",lootByMode={["normal"]={
  {itemID=18740,name="Thuzadin Sash",quality=3,slot="Waist, Cloth",dropRate="14.72%",armorKey="CLOTH"},
  {itemID=18739,name="Chitinous Plate Legguards",quality=3,slot="Legs, Plate",dropRate="12.19%",armorKey="PLATE"},
  {itemID=13529,name="Husk of Nerub'enkan",quality=3,slot="Shield",dropRate="12.62%",armorKey="SHIELD"},
  {itemID=18738,name="Carapace Spine Crossbow",quality=3,slot="Crossbow",dropRate="14.17%",weaponKey="CROSSBOW"},
  {itemID=13530,name="Fangdrip Runners",quality=2,slot="Feet, Cloth",dropRate="8.49%",armorKey="CLOTH"},
  {itemID=13531,name="Crypt Stalker Leggings",quality=2,slot="Legs, Leather",dropRate="10.17%",armorKey="LEATHER"},
  {itemID=13532,name="Darkspinner Claws",quality=2,slot="Hands, Mail",dropRate="9.69%",armorKey="MAIL"},
  {itemID=13533,name="Acid-etched Pauldrons",quality=2,slot="Shoulder, Plate",dropRate="8.11%",armorKey="PLATE"},
  {itemID=13508,name="Eye of Arachnida",quality=2,slot="Unique",dropRate="7.39%"},
  {itemID=16675,name="Beaststalker's Boots",quality=3,slot="Feet, Mail (D1, Hunter)",dropRate="13.62%",armorKey="MAIL",classes={HUNTER=true}}
}}}
bosses[#bosses + 1] = {name="Maleki the Pallid",npcID=10438,level="61",lootByMode={["normal"]={
  {itemID=18734,name="Pale Moon Cloak",quality=3,slot="Back",dropRate="13.42%",equipLoc="INVTYPE_CLOAK"},
  {itemID=18735,name="Maleki's Footwraps",quality=3,slot="Feet, Cloth",dropRate="15.03%",armorKey="CLOTH"},
  {itemID=13524,name="Skull of Burning Shadows",quality=3,slot="Held in Off-Hand",dropRate="13.42%"},
  {itemID=18737,name="Bone Slicing Hatchet",quality=3,slot="One-Hand, Axe",dropRate="14.23%",weaponKey="AXE_1H"},
  {itemID=13525,name="Darkbind Fingers",quality=2,slot="Hands, Cloth",dropRate="9.15%",armorKey="CLOTH"},
  {itemID=13526,name="Flamescarred Girdle",quality=2,slot="Waist, Leather",dropRate="9.57%",armorKey="LEATHER"},
  {itemID=13528,name="Twilight Void Bracers",quality=2,slot="Wrist, Mail",dropRate="9.49%",armorKey="MAIL"},
  {itemID=13527,name="Lavawalker Greaves",quality=2,slot="Feet, Plate",dropRate="9.39%",armorKey="PLATE"},
  {itemID=13509,name="Clutch of Foresight",quality=2,slot="Unique",dropRate="6.95%"},
  {itemID=16691,name="Devout Sandals",quality=3,slot="Feet, Cloth (D1, Priest)",dropRate="13.64%",armorKey="CLOTH",classes={PRIEST=true}},
  {itemID=12833,name="Plans: Hammer of the Titans",quality=3,slot="Blacksmithing (300)",dropRate="5.86%"},
  {itemID=12796,name="Hammer of the Titans",quality=3,slot="Two-Hand, Mace",weaponKey="MACE_2H"}
}}}
bosses[#bosses + 1] = {name="Magistrate Barthilas",npcID=10435,level="58",lootByMode={["normal"]={
  {itemID=13376,name="Royal Tribunal Cloak",quality=3,slot="Back",dropRate="12.44%",equipLoc="INVTYPE_CLOAK"},
  {itemID=18727,name="Crimson Felt Hat",quality=3,slot="Head, Cloth",dropRate="13.82%",armorKey="CLOTH"},
  {itemID=18726,name="Magistrate's Cuffs",quality=3,slot="Wrist, Leather",dropRate="12.87%",armorKey="LEATHER"},
  {itemID=18722,name="Death Grips",quality=3,slot="Hands, Plate",dropRate="15.34%",armorKey="PLATE"},
  {itemID=23198,name="Idol of Brutality",quality=3,slot="Relic, Idol",dropRate="2.37%",armorKey="IDOL"},
  {itemID=18725,name="Peacemaker",quality=3,slot="Polearm",dropRate="14.22%",weaponKey="POLEARM"},
  {itemID=12382,name="Key to the City",quality=2,slot="Key",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Ramstein the Gorger",npcID=10439,level="61",lootByMode={["normal"]={
  {itemID=13374,name="Soulstealer Mantle",quality=3,slot="Shoulder, Cloth",dropRate="9.87%",armorKey="CLOTH"},
  {itemID=18723,name="Animated Chain Necklace",quality=3,slot="Neck",dropRate="7.54%"},
  {itemID=13373,name="Band of Flesh",quality=3,slot="Ring",dropRate="8.15%"},
  {itemID=13515,name="Ramstein's Lightning Bolts",quality=3,slot="Trinket",dropRate="8.09%"},
  {itemID=13372,name="Slavedriver's Cane",quality=3,slot="Staff",dropRate="8.63%",weaponKey="STAFF"},
  {itemID=13375,name="Crest of Retribution",quality=3,slot="Shield",dropRate="9.17%",armorKey="SHIELD"},
  {itemID=16737,name="Gauntlets of Valor",quality=3,slot="Hands, Plate (D1, Warrior)",dropRate="9.58%",armorKey="PLATE",classes={WARRIOR=true}}
}}}
bosses[#bosses + 1] = {name="Baron Rivendare",npcID=10440,level="62",lootByMode={["normal"]={
  {itemID=13505,name="Runeblade of Baron Rivendare",quality=4,slot="Two-Hand, Sword",dropRate="1%",weaponKey="SWORD_2H"},
  {itemID=13335,name="Deathcharger's Reins",quality=4,slot="Mount",dropRate="0.10%"},
  {itemID=13340,name="Cape of the Black Baron",quality=3,slot="Back",dropRate="8.75%",equipLoc="INVTYPE_CLOAK"},
  {itemID=22412,name="Thuzadin Mantle",quality=3,slot="Shoulder, Cloth",dropRate="4.16%",armorKey="CLOTH"},
  {itemID=13346,name="Robes of the Exalted",quality=3,slot="Chest, Cloth",dropRate="11.51%",armorKey="CLOTH"},
  {itemID=22409,name="Tunic of the Crescent Moon",quality=3,slot="Chest, Leather",dropRate="4.59%",armorKey="LEATHER"},
  {itemID=13344,name="Dracorian Gauntlets",quality=3,slot="Hands, Mail",dropRate="10.85%",armorKey="MAIL"},
  {itemID=22410,name="Gauntlets of Deftness",quality=3,slot="Hands, Mail",dropRate="4.98%",armorKey="MAIL"},
  {itemID=22411,name="Helm of the Executioner",quality=3,slot="Head, Plate",dropRate="3.80%",armorKey="PLATE"},
  {itemID=13345,name="Seal of Rivendare",quality=3,slot="Ring",dropRate="9.50%"},
  {itemID=13368,name="Bonescraper",quality=3,slot="One-Hand, Dagger",dropRate="4.32%",weaponKey="DAGGER"},
  {itemID=13361,name="Skullforge Reaver",quality=3,slot="One-Hand, Sword",dropRate="4.25%",weaponKey="SWORD_1H"},
  {itemID=13349,name="Scepter of the Unholy",quality=3,slot="One-Hand, Mace",dropRate="9.30%",weaponKey="MACE_1H"},
  {itemID=22408,name="Ritssyn's Wand of Bad Mojo",quality=3,slot="Wand",dropRate="3.39%",weaponKey="WAND"},
  {itemID=16687,name="Magister's Leggings",quality=3,slot="Legs, Cloth (D1, Mage)",dropRate="6.79%",armorKey="CLOTH",classes={MAGE=true}},
  {itemID=16699,name="Dreadmist Leggings",quality=3,slot="Legs, Cloth (D1, Warlock)",dropRate="7.31%",armorKey="CLOTH",classes={WARLOCK=true}},
  {itemID=16694,name="Devout Skirt",quality=3,slot="Legs, Cloth (D1, Priest)",dropRate="7.42%",armorKey="CLOTH",classes={PRIEST=true}},
  {itemID=16709,name="Shadowcraft Pants",quality=3,slot="Legs, Leather (D1, Rogue)",dropRate="7.76%",armorKey="LEATHER",classes={ROGUE=true}},
  {itemID=16719,name="Wildheart Kilt",quality=3,slot="Legs, Leather (D1, Druid)",dropRate="6.58%",armorKey="LEATHER",classes={DRUID=true}},
  {itemID=16668,name="Kilt of Elements",quality=3,slot="Legs, Mail (D1, Shaman)",dropRate="3.02%",armorKey="MAIL",classes={SHAMAN=true}},
  {itemID=16678,name="Beaststalker's Pants",quality=3,slot="Legs, Mail (D1, Hunter)",dropRate="6.16%",armorKey="MAIL",classes={HUNTER=true}},
  {itemID=16732,name="Legplates of Valor",quality=3,slot="Legs, Plate (D1, Warrior)",dropRate="5.74%",armorKey="PLATE",classes={WARRIOR=true}},
  {itemID=16728,name="Lightforge Legplates",quality=3,slot="Legs, Plate (D1, Paladin)",dropRate="4.20%",armorKey="PLATE",classes={PALADIN=true}},
  {itemID=13251,name="Head of Baron Rivendare",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=13246,name="Argent Avenger",quality=3,slot="Quest Reward: One-Hand, Sword",weaponKey="SWORD_1H"},
  {itemID=13249,name="Argent Crusader",quality=3,slot="Quest Reward: Staff",weaponKey="STAFF"},
  {itemID=13243,name="Argent Defender",quality=3,slot="Quest Reward: Shield",armorKey="SHIELD"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=18743,name="Gracious Cape",quality=3,slot="Back",dropRate="0.01%",equipLoc="INVTYPE_CLOAK"},
  {itemID=17061,name="Juno's Shadow",quality=3,slot="Back",dropRate="0.01%",equipLoc="INVTYPE_CLOAK"},
  {itemID=18745,name="Sacred Cloth Leggings",quality=3,slot="Legs, Cloth",dropRate="0.01%",armorKey="CLOTH"},
  {itemID=18744,name="Plaguebat Fur Gloves",quality=3,slot="Hands, Leather",dropRate="0.00%",armorKey="LEATHER"},
  {itemID=18736,name="Plaguehound Leggings",quality=3,slot="Legs, Leather",dropRate="0.00%",armorKey="LEATHER"},
  {itemID=18742,name="Stratholme Militia Shoulderguard",quality=3,slot="Shoulder, Mail",dropRate="0.00%",armorKey="MAIL"},
  {itemID=18741,name="Morlune's Bracer",quality=3,slot="Wrist, Plate",dropRate="0.01%",armorKey="PLATE"},
  {itemID=16249,name="Formula: Enchant 2H Weapon - Major Intellect",quality=2,slot="Enchanting (300) Crimson Sorcerer",dropRate="1.19%"},
  {itemID=16248,name="Formula: Enchant Weapon - Unholy",quality=2,slot="Enchanting (295) Thuzadin Shadowcaster",dropRate="0.36%"},
  {itemID=18658,name="Schematic: Ultra-Flash Shadow Reflector",quality=2,slot="Engineering (300) Crimson Inquisitor",dropRate="1.82%"},
  {itemID=16052,name="Schematic: Voice Amplification Modulator",quality=2,slot="Engineering (290) Crimson Inquisitor",dropRate="1.99%"},
  {itemID=15777,name="Pattern: Runic Leather Shoulders",quality=2,slot="Leatherworking (300) Crimson Battle Mage",dropRate="1.00%"},
  {itemID=15768,name="Pattern: Wicked Leather Belt",quality=2,slot="Leatherworking (300) Ghoul Ravener",dropRate="0.85%"},
  {itemID=14495,name="Pattern: Ghostweave Pants",quality=2,slot="Tailoring (290) Spectral Citizen",dropRate="2.13%"},
  {itemID=16697,name="Devout Bracers",quality=3,slot="Wrist, Cloth (D1)",dropRate="1.15%",armorKey="CLOTH"},
  {itemID=16702,name="Dreadmist Belt",quality=3,slot="Waist, Cloth (D1)",dropRate="0.90%",armorKey="CLOTH"},
  {itemID=16685,name="Magister's Belt",quality=3,slot="Waist, Cloth (D1)",dropRate="0.80%",armorKey="CLOTH"},
  {itemID=16714,name="Wildheart Bracers",quality=3,slot="Wrist, Leather (D1)",dropRate="1.49%",armorKey="LEATHER"},
  {itemID=16681,name="Beaststalker's Bindings",quality=3,slot="Wrist, Mail (D1)",dropRate="1.64%",armorKey="MAIL"},
  {itemID=16671,name="Bindings of Elements",quality=3,slot="Wrist, Mail (D1)",dropRate="1.90%",armorKey="MAIL"},
  {itemID=16736,name="Belt of Valor",quality=3,slot="Waist, Plate (D1)",dropRate="2.02%",armorKey="PLATE"},
  {itemID=16723,name="Lightforge Belt",quality=3,slot="Waist, Plate (D1)",dropRate="1.83%",armorKey="PLATE"},
  {itemID=12811,name="Righteous Orb",quality=2,slot="Reagent",dropRate="5.09%"},
  {itemID=12735,name="Frayed Abomination Stitching",quality=2,slot="Quest Item",dropRate="17.5%"}
}}}
D.companion["stratholme_dead"] = {location="Eastern Plaguelands", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Pyroguard Emberseer",npcID=9816,level="60",lootByMode={["normal"]={
  {itemID=12905,name="Wildfire Cape",quality=3,slot="Back",dropRate="15.20%",equipLoc="INVTYPE_CLOAK"},
  {itemID=12927,name="TruestrikeShoulders",quality=3,slot="Shoulder, Leather",dropRate="17.47%",armorKey="LEATHER"},
  {itemID=12929,name="Emberfury Talisman",quality=3,slot="Neck",dropRate="15.89%"},
  {itemID=12926,name="Flaming Band",quality=3,slot="Ring",dropRate="18.52%"},
  {itemID=17322,name="Eye of the Emberseer",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=21988,name="Ember of Emberseer",quality=1,slot="Quest Item"},
  {itemID=16672,name="Gauntlets of Elements",quality=3,slot="Hands, Mail (D1, Shaman)",dropRate="14.23%",armorKey="MAIL",classes={SHAMAN=true}}
}}}
bosses[#bosses + 1] = {name="Solakar Flamewreath",npcID=10264,level="60",lootByMode={["normal"]={
  {itemID=12609,name="Polychromatic Visionwrap",quality=3,slot="Chest, Cloth",dropRate="15.82%",armorKey="CLOTH"},
  {itemID=12589,name="Dustfeather Sash",quality=3,slot="Waist, Cloth",dropRate="12.84%",armorKey="CLOTH"},
  {itemID=12603,name="Nightbrace Tunic",quality=3,slot="Chest, Leather",dropRate="15.06%",armorKey="LEATHER"},
  {itemID=12606,name="Crystallized Girdle",quality=3,slot="Waist, Leather",dropRate="14.04%",armorKey="LEATHER"},
  {itemID=18657,name="Schematic: Hyper-Radiant Flame Reflector",quality=2,slot="Engineering (290)",dropRate="7.38%"},
  {itemID=18638,name="Hyper-Radiant Flame Reflector",quality=3,slot="Trinket"},
  {itemID=16695,name="Devout Mantle",quality=3,slot="Shoulder, Cloth (D1, Priest)",dropRate="12.84%",armorKey="CLOTH",classes={PRIEST=true}}
}}}
bosses[#bosses + 1] = {name="Father Flame",level="60",lootByMode={["normal"]={
  {itemID=13371,name="Father Flame",quality=2,slot="Held in Off-Hand",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Jed Runewatcher",npcID=10509,level="59",lootByMode={["normal"]={
  {itemID=12604,name="Starfire Tiara",quality=3,slot="Head, Cloth",dropRate="28.64%",armorKey="CLOTH"},
  {itemID=12930,name="Briarwood Reed",quality=3,slot="Trinket",dropRate="26.36%"},
  {itemID=12605,name="Serpentine Skuller",quality=3,slot="Wand",dropRate="32.95%",weaponKey="WAND"}
}}}
bosses[#bosses + 1] = {name="Goraluk Anvilcrack",npcID=10899,level="61",lootByMode={["normal"]={
  {itemID=18047,name="Flame Walkers",quality=3,slot="Feet, Mail",dropRate="18.05%",armorKey="MAIL"},
  {itemID=13502,name="Handcrafted Mastersmith Girdle",quality=3,slot="Waist, Plate",dropRate="15.78%",armorKey="PLATE"},
  {itemID=13498,name="Handcrafted Mastersmith Leggings",quality=3,slot="Legs, Plate",dropRate="20.63%",armorKey="PLATE"},
  {itemID=18048,name="Mastersmith's Hammer",quality=3,slot="Main Hand, Mace",dropRate="17.26%",weaponKey="MACE_1H"},
  {itemID=12837,name="Plans: Masterwork Stormhammer",quality=3,slot="Blacksmithing (300)",dropRate="4.80%"},
  {itemID=12794,name="Masterwork Stormhammer",quality=3,slot="One-Hand, Mace",weaponKey="MACE_1H"},
  {itemID=12834,name="Plans: Arcanite Champion",quality=3,slot="Blacksmithing (300)",dropRate="4.75%"},
  {itemID=12790,name="Arcanite Champion",quality=3,slot="Two-Hand, Sword",weaponKey="SWORD_2H"},
  {itemID=18779,name="Bottom Half of Advanced Armorsmithing: Volume I",quality=3,slot="Quest Item",dropRate="17.08%"},
  {itemID=12727,name="Plans: Enchanted Thorium Breastplate",quality=3,slot="Quest Reward: Blacksmithing (300)"},
  {itemID=12806,name="Unforged Rune Covered Breastplate",quality=3,slot="Quest Item"},
  {itemID=12696,name="Plans: Demon Forged Breastplate",quality=3,slot="Quest Reward: Blacksmithing (285)"}
}}}
bosses[#bosses + 1] = {name="Warchief Rend Blackhand",npcID=10429,level="62",lootByMode={["normal"]={
  {itemID=12590,name="Felstriker",quality=4,slot="One-Hand, Dagger",dropRate="1.06%",weaponKey="DAGGER"},
  {itemID=22247,name="Faith Healer's Boots",quality=3,slot="Feet, Cloth",dropRate="12.71%",armorKey="CLOTH"},
  {itemID=18102,name="Dragonrider Boots",quality=3,slot="Feet, Cloth",dropRate="14.35%",armorKey="CLOTH"},
  {itemID=12587,name="Eye of Rend",quality=3,slot="Head, Leather",dropRate="14.50%",armorKey="LEATHER"},
  {itemID=12588,name="Bonespike Shoulder",quality=3,slot="Shoulder, Mail",dropRate="0.85%",armorKey="MAIL"},
  {itemID=18104,name="Feralsurge Girdle",quality=3,slot="Waist, Mail",dropRate="15.30%",armorKey="MAIL"},
  {itemID=12936,name="Battleborn Armbraces",quality=3,slot="Wrist, Plate",dropRate="16.96%",armorKey="PLATE"},
  {itemID=12935,name="Warmaster Legguards",quality=3,slot="Legs, Plate",dropRate="15.05%",armorKey="PLATE"},
  {itemID=18103,name="Band of Rumination",quality=3,slot="Ring",dropRate="15.38%"},
  {itemID=16733,name="Spaulders of Valor",quality=3,slot="Shoulder, Plate (D1, Warrior)",dropRate="13.39%",armorKey="PLATE",classes={WARRIOR=true}},
  {itemID=12940,name="Dal'Rend's Sacred Charge",quality=3,slot="Main Hand, Sword",dropRate="6.79%",weaponKey="SWORD_1H"},
  {itemID=12939,name="Dal'Rend's Tribal Guardian",quality=3,slot="Off Hand, Sword",dropRate="7.61%",weaponKey="SWORD_1H"},
  {itemID=12583,name="Blackhand Doomsaw",quality=3,slot="Polearm",dropRate="7.44%",weaponKey="POLEARM"},
  {itemID=12630,name="Head of Rend Blackhand",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Gyth",npcID=10339,level="62",lootByMode={["normal"]={
  {itemID=12871,name="Chromatic Carapace",quality=4,slot="Quest Item",dropRate="2.64%"},
  {itemID=12945,name="Legplates of the Chromatic Defier",quality=4,slot="Quest Reward: Legs, Mail",armorKey="MAIL"},
  {itemID=12903,name="Legguards of the Chromatic Defier",quality=4,slot="Quest Reward: Legs, Mail",armorKey="MAIL"},
  {itemID=12895,name="Breastplate of the Chromatic Flight",quality=4,slot="Quest Reward: Chest, Plate",armorKey="PLATE"},
  {itemID=22225,name="Dragonskin Cowl",quality=3,slot="Head, Cloth (has random enchantment)",dropRate="11.85%",armorKey="CLOTH"},
  {itemID=12960,name="Tribal War Feathers",quality=3,slot="Head, Leather (has random enchantment)",dropRate="15.24%",armorKey="LEATHER"},
  {itemID=12953,name="Dragoneye Coif",quality=3,slot="Head, Mail (has random enchantment)",dropRate="15.99%",armorKey="MAIL"},
  {itemID=12952,name="Gyth's Skull",quality=3,slot="Head, Plate (has random enchantment)",dropRate="12.43%",armorKey="PLATE"},
  {itemID=13522,name="Recipe: Flask of Chromatic Resistance",quality=2,slot="Alchemy (300)",dropRate="2.95%"},
  {itemID=16669,name="Pauldrons of Elements",quality=3,slot="Shoulder, Mail (D1, Shaman)",dropRate="14.77%",armorKey="MAIL",classes={SHAMAN=true}}
}}}
bosses[#bosses + 1] = {name="The Beast",npcID=10430,level="62",lootByMode={["normal"]={
  {itemID=12731,name="Pristine Hide of the Beast",quality=4,slot="Quest Item",dropRate="0.77%"},
  {itemID=12752,name="Cap of the Scarlet Savant",quality=4,slot="Quest Reward: Head, Cloth",armorKey="CLOTH"},
  {itemID=12757,name="Breastplate of Bloodthirst",quality=4,slot="Quest Reward: Chest, Leather",armorKey="LEATHER"},
  {itemID=12756,name="Leggings of Arcana",quality=4,slot="Quest Reward: Legs, Leather",armorKey="LEATHER"},
  {itemID=12967,name="Bloodmoon Cloak",quality=3,slot="Back",dropRate="18.30%",equipLoc="INVTYPE_CLOAK"},
  {itemID=12968,name="Frostweaver Cape",quality=3,slot="Back",dropRate="14.47%",equipLoc="INVTYPE_CLOAK"},
  {itemID=12965,name="Spiritshroud Leggings",quality=3,slot="Legs, Cloth",dropRate="13.16%",armorKey="CLOTH"},
  {itemID=22311,name="Ironweave Boots",quality=3,slot="Feet, Cloth",dropRate="12.31%",armorKey="CLOTH"},
  {itemID=12966,name="Blackmist Armguards",quality=3,slot="Wrist, Leather",dropRate="16.06%",armorKey="LEATHER"},
  {itemID=12963,name="Blademaster Leggings",quality=3,slot="Legs, Leather",dropRate="12.74%",armorKey="LEATHER"},
  {itemID=12964,name="Tristam Legguards",quality=3,slot="Legs, Mail",dropRate="18.16%",armorKey="MAIL"},
  {itemID=12709,name="Finkle's Skinner",quality=3,slot="One-Hand, Dagger, Skinning Knife",dropRate="6.95%",weaponKey="DAGGER"},
  {itemID=12969,name="Seeping Willow",quality=3,slot="Two-Hand, Mace",dropRate="11.49%",weaponKey="MACE_2H"},
  {itemID=16729,name="Lightforge Spaulders",quality=3,slot="Shoulder, Plate (D1, Paladin)",dropRate="13.62%",armorKey="PLATE",classes={PALADIN=true}},
  {itemID=24101,name="Book of Ferocious Bite V",quality=3,slot="Book Classes: Druid",dropRate="1.44%",classes={DRUID=true}},
  {itemID=19227,name="Ace of Beasts",quality=3,slot="Darkmoon Faire Card",dropRate="4.53%"}
}}}
bosses[#bosses + 1] = {name="Lord Valthalak (Summon)",npcID=16042,level="63",lootByMode={["normal"]={
  {itemID=22337,name="Shroud of Domination",quality=3,slot="Back",dropRate="23.37%",equipLoc="INVTYPE_CLOAK"},
  {itemID=22302,name="Ironweave Cowl",quality=3,slot="Head, Cloth",dropRate="27.72%",armorKey="CLOTH"},
  {itemID=22342,name="Leggings of Torment",quality=3,slot="Legs, Cloth",dropRate="23.10%",armorKey="CLOTH"},
  {itemID=22343,name="Handguards of Savagery",quality=3,slot="Hands, Mail",dropRate="20.11%",armorKey="MAIL"},
  {itemID=22340,name="Pendant of Celerity",quality=3,slot="Neck",dropRate="17.66%"},
  {itemID=22339,name="Rune Band of Wizardry",quality=3,slot="Ring",dropRate="15.49%"},
  {itemID=22335,name="Lord Valthalak's Staff of Command",quality=3,slot="Staff",dropRate="14.67%",weaponKey="STAFF"},
  {itemID=22336,name="Draconian Aegis of the Legion",quality=3,slot="Shield",dropRate="17.66%",armorKey="SHIELD"}
}}}
bosses[#bosses + 1] = {name="General Drakkisath",npcID=10363,level="62",lootByMode={["normal"]={
  {itemID=12592,name="Blackblade of Shahram",quality=4,slot="Two-Hand, Sword",dropRate="1.08%",weaponKey="SWORD_2H"},
  {itemID=22269,name="Shadow Prowler's Cloak",quality=3,slot="Back",dropRate="10.61%",equipLoc="INVTYPE_CLOAK"},
  {itemID=22267,name="Spellweaver's Turban",quality=3,slot="Head, Cloth",dropRate="15.50%",armorKey="CLOTH"},
  {itemID=13142,name="Brigam Girdle",quality=3,slot="Waist, Plate",dropRate="16.40%",armorKey="PLATE"},
  {itemID=13141,name="Tooth of Gnarr",quality=3,slot="Neck",dropRate="16.83%"},
  {itemID=13098,name="Painweaver Band",quality=3,slot="Ring",dropRate="13.51%"},
  {itemID=22268,name="Draconic Infused Emblem",quality=3,slot="Trinket",dropRate="4.13%"},
  {itemID=22253,name="Tome of the Lost",quality=3,slot="Held in Off-Hand",dropRate="16.05%"},
  {itemID=12602,name="Draconian Deflector",quality=3,slot="Shield",dropRate="14.52%",armorKey="SHIELD"},
  {itemID=15730,name="Pattern: Red Dragonscale Breastplate",quality=3,slot="Leatherworking (300)",dropRate="3.58%"},
  {itemID=15047,name="Red Dragonscale Breastplate",quality=3,slot="Chest, Mail",armorKey="MAIL"},
  {itemID=13519,name="Recipe: Flask of the Titans",quality=2,slot="Alchemy (300)",dropRate="1.72%"},
  {itemID=16688,name="Magister's Robes",quality=3,slot="Chest, Cloth (D1, Mage)",dropRate="7.24%",armorKey="CLOTH",classes={MAGE=true}},
  {itemID=16700,name="Dreadmist Robe",quality=3,slot="Chest, Cloth (D1, Warlock)",dropRate="8.04%",armorKey="CLOTH",classes={WARLOCK=true}},
  {itemID=16690,name="Devout Robe",quality=3,slot="Chest, Cloth (D1, Priest)",dropRate="6.20%",armorKey="CLOTH",classes={PRIEST=true}},
  {itemID=16706,name="Wildheart Vest",quality=3,slot="Chest, Leather (D1, Druid)",dropRate="7.36%",armorKey="LEATHER",classes={DRUID=true}},
  {itemID=16721,name="Shadowcraft Tunic",quality=3,slot="Chest, Leather (D1, Rogue)",dropRate="6.09%",armorKey="LEATHER",classes={ROGUE=true}},
  {itemID=16674,name="Beaststalker's Tunic",quality=3,slot="Chest, Mail (D1, Hunter)",dropRate="6.81%",armorKey="MAIL",classes={HUNTER=true}},
  {itemID=16666,name="Vest of Elements",quality=3,slot="Chest, Mail (D1, Shaman)",dropRate="3.03%",armorKey="MAIL",classes={SHAMAN=true}},
  {itemID=16730,name="Breastplate of Valor",quality=3,slot="Chest, Plate (D1, Warrior)",dropRate="5.83%",armorKey="PLATE",classes={WARRIOR=true}},
  {itemID=16726,name="Lightforge Breastplate",quality=3,slot="Chest, Plate (D1, Paladin)",dropRate="3.76%",armorKey="PLATE",classes={PALADIN=true}},
  {itemID=16663,name="Blood of the Black Dragon Champion",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=13260,name="Wind Dancer Boots",quality=3,slot="Feet, Mail",dropRate="0.01%",armorKey="MAIL"},
  {itemID=24102,name="Manual of Eviscerate IX",quality=3,slot="Book Classes: Rogue Blackhand Assassin",dropRate="0.94%",classes={ROGUE=true}},
  {itemID=16247,name="Formula: Enchant 2H Weapon - Superior Impact",quality=2,slot="Enchanting (295) Blackhand Elite",dropRate="1.54%"},
  {itemID=12607,name="Brilliant Chromatic Scale",quality=3,slot="Quest Item"},
  {itemID=12219,name="Unadorned Seal of Ascension",quality=1,slot="Quest Item"}
}}}
D.companion["upper_blackrock_spire"] = {location="Blackrock Mountain", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="High Priestess Jeklik",npcID=14517,level="??",lootByMode={["normal"]={
  {itemID=19717,name="Primal Hakkari Armsplint",quality=4,slot="Quest Item",dropRate="11.41%"},
  {itemID=19716,name="Primal Hakkari Bindings",quality=4,slot="Quest Item",dropRate="11.02%"},
  {itemID=19718,name="Primal Hakkari Stanchion",quality=4,slot="Quest Item",dropRate="10.84%"},
  {itemID=19721,name="Primal Hakkari Shawl",quality=4,slot="Quest Item",dropRate="5.89%"},
  {itemID=19720,name="Primal Hakkari Sash",quality=4,slot="Quest Item",dropRate="5.80%"},
  {itemID=19719,name="Primal Hakkari Girdle",quality=4,slot="Quest Item",dropRate="5.56%"},
  {itemID=19724,name="Primal Hakkari Aegis",quality=4,slot="Quest Item",dropRate="2.33%"},
  {itemID=19723,name="Primal Hakkari Kossack",quality=4,slot="Quest Item",dropRate="2.32%"},
  {itemID=19722,name="Primal Hakkari Tabard",quality=4,slot="Quest Item",dropRate="2.17%"},
  {itemID=19943,name="Massive Mojo",quality=1,slot="Reagent",dropRate="8.8%"},
  {itemID=19881,name="Channeler's Head",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=19918,name="Jeklik's Crusher",quality=4,slot="Two-Hand, Mace",dropRate="3.96%",weaponKey="MACE_2H"},
  {itemID=19928,name="Animist's Spaulders",quality=3,slot="Shoulder, Leather",dropRate="3.39%",armorKey="LEATHER"},
  {itemID=20262,name="Seafury Boots",quality=3,slot="Feet, Mail",dropRate="4.31%",armorKey="MAIL"},
  {itemID=20265,name="Peacekeeper Boots",quality=3,slot="Feet, Plate",dropRate="6.99%",armorKey="PLATE"},
  {itemID=19923,name="Jeklik's Opaline Talisman",quality=3,slot="Neck",dropRate="12.22%"},
  {itemID=19920,name="Primalist's Band",quality=3,slot="Ring",dropRate="11.89%"},
  {itemID=19915,name="Zulian Defender",quality=3,slot="Shield",dropRate=" 11.36%",armorKey="SHIELD"}
}}}
bosses[#bosses + 1] = {name="High Priest Venoxis",npcID=14507,level="??",lootByMode={["normal"]={
  {itemID=19716,name="Primal Hakkari Bindings",quality=4,slot="Quest Item",dropRate="11.01%"},
  {itemID=19718,name="Primal Hakkari Stanchion",quality=4,slot="Quest Item",dropRate="10.55%"},
  {itemID=19717,name="Primal Hakkari Armsplint",quality=4,slot="Quest Item",dropRate="10.18%"},
  {itemID=19720,name="Primal Hakkari Sash",quality=4,slot="Quest Item",dropRate="5.93%"},
  {itemID=19721,name="Primal Hakkari Shawl",quality=4,slot="Quest Item",dropRate="5.67%"},
  {itemID=19719,name="Primal Hakkari Girdle",quality=4,slot="Quest Item",dropRate="5.52%"},
  {itemID=19722,name="Primal Hakkari Tabard",quality=4,slot="Quest Item",dropRate="2.18%"},
  {itemID=19723,name="Primal Hakkari Kossack",quality=4,slot="Quest Item",dropRate="2.02%"},
  {itemID=19724,name="Primal Hakkari Aegis",quality=4,slot="Quest Item",dropRate="2.00%"},
  {itemID=19943,name="Massive Mojo",quality=1,slot="Reagent",dropRate="6.0%"},
  {itemID=19881,name="Channeler's Head",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=22216,name="Venoxis's Venom Sac",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=19904,name="Runed Bloodstained Hauberk",quality=4,slot="Chest, Mail",dropRate="3.70%",armorKey="MAIL"},
  {itemID=19903,name="Fang of Venoxis",quality=4,slot="Main Hand, Dagger",dropRate="3.68%",weaponKey="DAGGER"},
  {itemID=19907,name="Zulian Tigerhide Cloak",quality=3,slot="Back",dropRate="12.09%",equipLoc="INVTYPE_CLOAK"},
  {itemID=19906,name="Blooddrenched Footpads",quality=3,slot="Feet, Leather",dropRate="11.36%",armorKey="LEATHER"},
  {itemID=19905,name="Zanzil's Band",quality=3,slot="Ring",dropRate="6.99%"},
  {itemID=19900,name="Zulian Stone Axe",quality=3,slot="Two-Hand, Axe",dropRate="11.89%",weaponKey="AXE_2H"}
}}}
bosses[#bosses + 1] = {name="High Priestess Mar'li",npcID=14510,level="??",lootByMode={["normal"]={
  {itemID=19720,name="Primal Hakkari Sash",quality=4,slot="Quest Item",dropRate="13.69%"},
  {itemID=19719,name="Primal Hakkari Girdle",quality=4,slot="Quest Item",dropRate="13.69%"},
  {itemID=19721,name="Primal Hakkari Shawl",quality=4,slot="Quest Item",dropRate="13.64%"},
  {itemID=19718,name="Primal Hakkari Stanchion",quality=4,slot="Quest Item",dropRate="6.55%"},
  {itemID=19716,name="Primal Hakkari Bindings",quality=4,slot="Quest Item",dropRate="6.49%"},
  {itemID=19717,name="Primal Hakkari Armsplint",quality=4,slot="Quest Item",dropRate="6.31%"},
  {itemID=19722,name="Primal Hakkari Tabard",quality=4,slot="Quest Item",dropRate="2.56%"},
  {itemID=19723,name="Primal Hakkari Kossack",quality=4,slot="Quest Item",dropRate="2.55%"},
  {itemID=19724,name="Primal Hakkari Aegis",quality=4,slot="Quest Item",dropRate="2.30%"},
  {itemID=19943,name="Massive Mojo",quality=1,slot="Reagent",dropRate="7.4%"},
  {itemID=19881,name="Channeler's Head",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=20032,name="Flowing Ritual Robes",quality=4,slot="Chest, Cloth",dropRate="4.46%",armorKey="CLOTH"},
  {itemID=19927,name="Mar'li's Touch",quality=4,slot="Wand",dropRate="4.35%",weaponKey="WAND"},
  {itemID=19919,name="Bloodstained Greaves",quality=3,slot="Feet, Mail",dropRate="11.89%",armorKey="MAIL"},
  {itemID=19871,name="Talisman of Protection",quality=3,slot="Neck",dropRate="11.36%"},
  {itemID=19925,name="Band of Jin",quality=3,slot="Ring",dropRate=" 6.99%"},
  {itemID=19930,name="Mar'li's Eye",quality=3,slot="Trinket",dropRate="12.09%"}
}}}
bosses[#bosses + 1] = {name="Bloodlord Mandokir",npcID=11382,level="??",lootByMode={["normal"]={
  {itemID=19723,name="Primal Hakkari Kossack",quality=4,slot="Quest Item",dropRate="12.94%"},
  {itemID=19724,name="Primal Hakkari Aegis",quality=4,slot="Quest Item",dropRate="12.07%"},
  {itemID=19722,name="Primal Hakkari Tabard",quality=4,slot="Quest Item",dropRate="11.56%"},
  {itemID=19720,name="Primal Hakkari Sash",quality=4,slot="Quest Item",dropRate="6.65%"},
  {itemID=19719,name="Primal Hakkari Girdle",quality=4,slot="Quest Item",dropRate="6.55%"},
  {itemID=19721,name="Primal Hakkari Shawl",quality=4,slot="Quest Item",dropRate="6.52%"},
  {itemID=19716,name="Primal Hakkari Bindings",quality=4,slot="Quest Item",dropRate="2.98%"},
  {itemID=19718,name="Primal Hakkari Stanchion",quality=4,slot="Quest Item",dropRate="2.65%"},
  {itemID=19717,name="Primal Hakkari Armsplint",quality=4,slot="Quest Item",dropRate="2.48%"},
  {itemID=22637,name="Primal Hakkari Idol",quality=3,slot="Quest Item"},
  {itemID=19943,name="Massive Mojo",quality=1,slot="Reagent",dropRate="9.4%"},
  {itemID=19867,name="Bloodlord's Defender",quality=4,slot="One-Hand, Sword",dropRate="5.83%",weaponKey="SWORD_1H"},
  {itemID=19866,name="Warblade of the Hakkari",quality=4,slot="Off Hand, Sword",dropRate="3.96%",weaponKey="SWORD_1H"},
  {itemID=19874,name="Halberd of Smiting",quality=4,slot="Polearm",dropRate="6.35%",weaponKey="POLEARM"},
  {itemID=20038,name="Mandokir's Sting",quality=4,slot="Bow",dropRate="5.96%",weaponKey="BOW"},
  {itemID=19872,name="Swift Razzashi Raptor",quality=4,slot="Mount",dropRate="0.43%"},
  {itemID=19870,name="Hakkari Loa Cloak",quality=3,slot="Back",dropRate="12.54%",equipLoc="INVTYPE_CLOAK"},
  {itemID=19895,name="Bloodtinged Kilt",quality=3,slot="Legs, Cloth",dropRate="13.50%",armorKey="CLOTH"},
  {itemID=19869,name="Blooddrenched Grips",quality=3,slot="Hands, Leather",dropRate="12.87%",armorKey="LEATHER"},
  {itemID=19877,name="Animist's Leggings",quality=3,slot="Legs, Leather",dropRate="12.14%",armorKey="LEATHER"},
  {itemID=19878,name="Bloodsoaked Pauldrons",quality=3,slot="Hands, Plate",dropRate="12.31%",armorKey="PLATE"},
  {itemID=19873,name="Overlord's Crimson Band",quality=3,slot="Ring",dropRate="12.28%"},
  {itemID=19893,name="Zanzil's Seal",quality=3,slot="Ring",dropRate="13.11%"},
  {itemID=19863,name="Primalist's Seal",quality=3,slot="Ring",dropRate="12.32%"}
}}}
bosses[#bosses + 1] = {name="Edge of Madness",level="??",lootByMode={["normal"]={
  {itemID=19961,name="Gri'lek's Grinder",quality=3,slot="One-Hand, Mace",dropRate="43.90%",weaponKey="MACE_1H"},
  {itemID=19962,name="Gri'lek's Carver",quality=3,slot="Two-Hand, Axe",dropRate="41.99%",weaponKey="AXE_2H"},
  {itemID=19939,name="Gri'lek's Blood",quality=2,slot="Quest Item",dropRate="100%"},
  {itemID=19968,name="Fiery Retributer",quality=3,slot="One-Hand, Sword",dropRate="38.37%",weaponKey="SWORD_1H"},
  {itemID=19967,name="Thoughtblighter",quality=3,slot="Wand",dropRate="45.49%",weaponKey="WAND"},
  {itemID=19942,name="Hazza'rah's Dream Thread",quality=2,slot="Quest Item",dropRate="100%"},
  {itemID=19964,name="Renataki's Soul Conduit",quality=3,slot="Main Hand, Sword",dropRate="40.06%",weaponKey="SWORD_1H"},
  {itemID=19963,name="Pitchfork of Madness",quality=3,slot="Polearm",dropRate="45.51%",weaponKey="POLEARM"},
  {itemID=19940,name="Renataki's Tooth",quality=2,slot="Quest Item",dropRate="100%"},
  {itemID=19965,name="Wushoolay's Poker",quality=3,slot="Main Hand, Dagger",dropRate="45.21%",weaponKey="DAGGER"},
  {itemID=19993,name="Hoodoo Hunting Bow",quality=3,slot="Bow",dropRate="40.96%",weaponKey="BOW"},
  {itemID=19941,name="Wushoolay's Mane",quality=2,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Gahz'ranka",npcID=15114,level="??",lootByMode={["normal"]={
  {itemID=19945,name="Foror's Eyepatch",quality=4,slot="Head, Leather",dropRate="8,82%",armorKey="LEATHER"},
  {itemID=19944,name="Nat Pagle's Fish Terminator",quality=4,slot="Staff",dropRate="2.39%",weaponKey="STAFF"},
  {itemID=19947,name="Nat Pagle's Broken Reel",quality=3,slot="Trinket",dropRate="28.20%"},
  {itemID=19946,name="Tigule's Harpoon",quality=3,slot="Polearm",dropRate="29.22%",weaponKey="POLEARM"},
  {itemID=22739,name="Tome of Polymorph: Turtle",quality=3,slot="Book, Classes: Mage",classes={MAGE=true}}
}}}
bosses[#bosses + 1] = {name="High Priest Thekal",npcID=14509,level="??",lootByMode={["normal"]={
  {itemID=19720,name="Primal Hakkari Sash",quality=4,slot="Quest Item",dropRate=" 14.95%"},
  {itemID=19721,name="Primal Hakkari Shawl",quality=4,slot="Quest Item",dropRate=" 13.74%"},
  {itemID=19719,name="Primal Hakkari Girdle",quality=4,slot="Quest Item",dropRate=" 12.95%"},
  {itemID=19716,name="Primal Hakkari Bindings",quality=4,slot="Quest Item",dropRate=" 6.60%"},
  {itemID=19718,name="Primal Hakkari Stanchion",quality=4,slot="Quest Item",dropRate=" 6.56%"},
  {itemID=19717,name="Primal Hakkari Armsplint",quality=4,slot="Quest Item",dropRate=" 6.45%"},
  {itemID=19943,name="Massive Mojo",quality=1,slot="Reagent",dropRate="8.3%"},
  {itemID=19881,name="Channeler's Head",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=19897,name="Betrayer's Boots",quality=4,slot="Feet, Cloth",dropRate="5.83%",armorKey="CLOTH"},
  {itemID=19896,name="Thekal's Grasp",quality=4,slot="Main Hand, Fist Weapon",dropRate="4.23%",weaponKey="FIST"},
  {itemID=19902,name="Swift Zulian Tiger",quality=4,slot="Mount",dropRate="0.70%"},
  {itemID=19898,name="Seal of Jin",quality=3,slot="Ring",dropRate="13.65%"},
  {itemID=19899,name="Ritualistic Legguards",quality=3,slot="Legs, Cloth",dropRate="13.41%",armorKey="CLOTH"},
  {itemID=20260,name="Seafury Leggings",quality=3,slot="Legs, Mail",dropRate="4.30%",armorKey="MAIL"},
  {itemID=20266,name="Peacekeeper Leggings",quality=3,slot="Legs, Plate",dropRate="8.69%",armorKey="PLATE"},
  {itemID=19901,name="Zulian Slicer",quality=3,slot="One-Hand, Sword, Skinning Knife",dropRate="13.36%",weaponKey="SWORD_1H"}
}}}
bosses[#bosses + 1] = {name="High Priestess Arlokk",npcID=14515,level="??",lootByMode={["normal"]={
  {itemID=19721,name="Primal Hakkari Shawl",quality=4,slot="Quest Item",dropRate="15.49%"},
  {itemID=19720,name="Primal Hakkari Sash",quality=4,slot="Quest Item",dropRate="12.52%"},
  {itemID=19719,name="Primal Hakkari Girdle",quality=4,slot="Quest Item",dropRate="13.17%"},
  {itemID=19716,name="Primal Hakkari Bindings",quality=4,slot="Quest Item",dropRate="6.94%"},
  {itemID=19717,name="Primal Hakkari Armsplint",quality=4,slot="Quest Item",dropRate="6.65%"},
  {itemID=19718,name="Primal Hakkari Stanchion",quality=4,slot="Quest Item",dropRate="6.21%"},
  {itemID=19722,name="Primal Hakkari Tabard",quality=4,slot="Quest Item",dropRate="2.75%"},
  {itemID=19723,name="Primal Hakkari Kossack",quality=4,slot="Quest Item",dropRate="2.60%"},
  {itemID=19724,name="Primal Hakkari Aegis",quality=4,slot="Quest Item",dropRate="2.41%"},
  {itemID=19943,name="Massive Mojo",quality=1,slot="Reagent",dropRate="5.6%"},
  {itemID=19881,name="Channeler's Head",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=19910,name="Arlokk's Grasp",quality=4,slot="Off Hand, Fist Weapon",dropRate="3.62%",weaponKey="FIST"},
  {itemID=19909,name="Will of Arlokk",quality=4,slot="Staff",dropRate="5.14%",weaponKey="STAFF"},
  {itemID=19913,name="Bloodsoaked Greaves",quality=3,slot="Feet, Plate",dropRate="13.29%",armorKey="PLATE"},
  {itemID=19912,name="Overlord's Onyx Band",quality=3,slot="Ring",dropRate="13.95%"},
  {itemID=19922,name="Arlokk's Hoodoo Stick",quality=3,slot="Held in Off-Hand",dropRate="13.66%"},
  {itemID=19914,name="Panther Hide Sack",quality=3,slot="18 Slot Bag",dropRate="14.03%"}
}}}
bosses[#bosses + 1] = {name="Jin'do the Hexxer",npcID=11380,level="??",lootByMode={["normal"]={
  {itemID=19723,name="Primal Hakkari Kossack",quality=4,slot="Quest Item",dropRate="13.56%"},
  {itemID=19722,name="Primal Hakkari Tabard",quality=4,slot="Quest Item",dropRate="13.48%"},
  {itemID=19724,name="Primal Hakkari Aegis",quality=4,slot="Quest Item",dropRate="12.09%"},
  {itemID=19721,name="Primal Hakkari Shawl",quality=4,slot="Quest Item",dropRate="7.30%"},
  {itemID=19719,name="Primal Hakkari Girdle",quality=4,slot="Quest Item",dropRate="6.37%"},
  {itemID=19720,name="Primal Hakkari Sash",quality=4,slot="Quest Item",dropRate="6.10%"},
  {itemID=19716,name="Primal Hakkari Bindings",quality=4,slot="Quest Item",dropRate="2.85%"},
  {itemID=19717,name="Primal Hakkari Armsplint",quality=4,slot="Quest Item",dropRate="2.70%"},
  {itemID=19718,name="Primal Hakkari Stanchion",quality=4,slot="Quest Item",dropRate="2.36%"},
  {itemID=22637,name="Primal Hakkari Idol",quality=3,slot="Quest Item"},
  {itemID=19943,name="Massive Mojo",quality=1,slot="Reagent",dropRate="8.4%"},
  {itemID=19885,name="Jin'do's Evil Eye",quality=4,slot="Neck",dropRate="6.82%"},
  {itemID=19891,name="Jin'do's Bag of Whammies",quality=4,slot="Held in Off-Hand",dropRate="7.70%"},
  {itemID=19890,name="Jin'do's Hexxer",quality=4,slot="Main Hand, Mace",dropRate="8.08%",weaponKey="MACE_1H"},
  {itemID=19884,name="Jin'do's Judgement",quality=4,slot="Staff",dropRate="8.36%",weaponKey="STAFF"},
  {itemID=19888,name="Overlord's Embrace",quality=3,slot="Back",dropRate="12.72%",equipLoc="INVTYPE_CLOAK"},
  {itemID=19886,name="The Hexxer's Cover",quality=3,slot="Head, Cloth",dropRate="12.11%",armorKey="CLOTH"},
  {itemID=19929,name="Bloodtinged Gloves",quality=3,slot="Hands, Cloth",dropRate="11.75%",armorKey="CLOTH"},
  {itemID=19889,name="Blooddrenched Leggings",quality=3,slot="Legs, Leather",dropRate="11.97%",armorKey="LEATHER"},
  {itemID=19892,name="Animist's Boots",quality=3,slot="Feet, Leather",dropRate="12.28%",armorKey="LEATHER"},
  {itemID=19875,name="Bloodstained Coif",quality=3,slot="Head, Mail",dropRate="13.73%",armorKey="MAIL"},
  {itemID=19887,name="Bloodstained Legplates",quality=3,slot="Legs, Mail",dropRate="11.11%",armorKey="MAIL"},
  {itemID=19894,name="Bloodsoaked Gauntlets",quality=3,slot="Hands, Plate",dropRate="12.93%",armorKey="PLATE"}
}}}
bosses[#bosses + 1] = {name="Hakkar",npcID=14834,level="??",lootByMode={["normal"]={
  {itemID=19857,name="Cloak of Consumption",quality=4,slot="Back",dropRate="11.65%",equipLoc="INVTYPE_CLOAK"},
  {itemID=20257,name="Seafury Gauntlets",quality=4,slot="Hands, Mail",dropRate="4.11%",armorKey="MAIL"},
  {itemID=20264,name="Peacekeeper Gauntlets",quality=4,slot="Hands, Plate",dropRate="7.37%",armorKey="PLATE"},
  {itemID=19855,name="Bloodsoaked Legplates",quality=4,slot="Legs, Plate",dropRate="10.52%",armorKey="PLATE"},
  {itemID=19876,name="Soul Corrupter's Necklace",quality=4,slot="Neck",dropRate="10.11%"},
  {itemID=19856,name="The Eye of Hakkar",quality=4,slot="Neck",dropRate="12.02%"},
  {itemID=19859,name="Fang of the Faceless",quality=4,slot="One-Hand, Dagger",dropRate="7.33%",weaponKey="DAGGER"},
  {itemID=19864,name="Bloodcaller",quality=4,slot="Main Hand, Sword",dropRate="7.69%",weaponKey="SWORD_1H"},
  {itemID=19865,name="Warblade of the Hakkari",quality=4,slot="Main Hand, Sword",dropRate="3.67%",weaponKey="SWORD_1H"},
  {itemID=19854,name="Zin'rokh, Destroyer of Worlds",quality=4,slot="Two-Hand, Sword",dropRate="6.78%",weaponKey="SWORD_2H"},
  {itemID=19852,name="Ancient Hakkari Manslayer",quality=4,slot="One-Hand, Axe",dropRate="6.62%",weaponKey="AXE_1H"},
  {itemID=19862,name="Aegis of the Blood God",quality=4,slot="Shield",dropRate="9.99%",armorKey="SHIELD"},
  {itemID=19853,name="Gurubashi Dwarf Destroyer",quality=4,slot="Gun",dropRate="6.12%",weaponKey="GUN"},
  {itemID=19861,name="Touch of Chaos",quality=4,slot="Wand",dropRate="7.24%",weaponKey="WAND"},
  {itemID=19802,name="Heart of Hakkar",quality=4,slot="This Item Begins a Quest",dropRate="100%"},
  {itemID=19950,name="Zandalarian Hero Charm",quality=4,slot="Quest Reward: Trinket"},
  {itemID=19949,name="Zandalarian Hero Medallion",quality=4,slot="Quest Reward: Trinket"},
  {itemID=19948,name="Zandalarian Hero Badge",quality=4,slot="Quest Reward: Trinket"},
  {itemID=19943,name="Massive Mojo",quality=1,slot="Reagent",dropRate="34.3%"}
}}}
bosses[#bosses + 1] = {name="Shared ZG Priest Drops",level="??",lootByMode={["normal"]={
  {itemID=22721,name="Band of Servitude",quality=4,slot="Ring"},
  {itemID=22722,name="Seal of the Gurubashi Berserker",quality=4,slot="Ring"},
  {itemID=22711,name="Cloak of the Hakkari Worshipers",quality=3,slot="Back",equipLoc="INVTYPE_CLOAK"},
  {itemID=22712,name="Might of the Tribe",quality=3,slot="Back",equipLoc="INVTYPE_CLOAK"},
  {itemID=22720,name="Zulian Headdress",quality=3,slot="Head, Cloth",armorKey="CLOTH"},
  {itemID=22716,name="Belt of Untapped Power",quality=3,slot="Waist, Cloth",armorKey="CLOTH"},
  {itemID=22718,name="Blooddrenched Mask",quality=3,slot="Head, Leather",armorKey="LEATHER"},
  {itemID=22715,name="Gloves of the Tormented",quality=3,slot="Hands, Mail",armorKey="MAIL"},
  {itemID=22714,name="Sacrificial Gauntlets",quality=3,slot="Hands, Plate",armorKey="PLATE"},
  {itemID=22713,name="Zulian Scepter of Rites",quality=3,slot="Main Hand, Mace",weaponKey="MACE_1H"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=20259,name="Shadow Panther Hide Gloves",quality=3,slot="Hands, Leather",armorKey="LEATHER"},
  {itemID=20261,name="Shadow Panther Hide Belt",quality=3,slot="Waist, Leather",armorKey="LEATHER"},
  {itemID=20263,name="Gurubashi Helm",quality=3,slot="Head, Plate",armorKey="PLATE"},
  {itemID=19908,name="Sceptre of Smiting",quality=3,slot="One-Hand, Mace",weaponKey="MACE_1H"},
  {itemID=19921,name="Zulian Hacker",quality=3,slot="One-Hand, Axe",weaponKey="AXE_1H"},
  {itemID=20258,name="Zulian Ceremonial Staff",quality=3,slot="Staff",weaponKey="STAFF"},
  {itemID=19727,name="Blood Scythe",quality=3,slot="Herbalism Knife",dropRate="0.02%"},
  {itemID=48126,name="Razzashi Hatchling",quality=1,slot="Pet"},
  {itemID=19726,name="Bloodvine",quality=2,slot="Reagent"},
  {itemID=19774,name="Souldarite",quality=2,slot="Reagent"},
  {itemID=19767,name="Primal Bat Leather",quality=1,slot="Reagent"},
  {itemID=19768,name="Primal Tiger Leather",quality=1,slot="Reagent"},
  {itemID=19821,name="Punctured Voodoo Doll",quality=2,slot="Classes: Druid",dropRate="0.01%",classes={DRUID=true}},
  {itemID=19816,name="Punctured Voodoo Doll",quality=2,slot="Classes: Hunter",dropRate="0.01%",classes={HUNTER=true}},
  {itemID=19818,name="Punctured Voodoo Doll",quality=2,slot="Classes: Mage",dropRate="0.01%",classes={MAGE=true}},
  {itemID=19815,name="Punctured Voodoo Doll",quality=2,slot="Classes: Paladin",dropRate="0.01%",classes={PALADIN=true}},
  {itemID=19820,name="Punctured Voodoo Doll",quality=2,slot="Classes: Priest",dropRate="0.01%",classes={PRIEST=true}},
  {itemID=19814,name="Punctured Voodoo Doll",quality=2,slot="Classes: Rogue",dropRate="0.01%",classes={ROGUE=true}},
  {itemID=19817,name="Punctured Voodoo Doll",quality=2,slot="Classes: Shaman",dropRate="0.01%",classes={SHAMAN=true}},
  {itemID=19819,name="Punctured Voodoo Doll",quality=2,slot="Classes: Warlock",dropRate="0.01%",classes={WARLOCK=true}},
  {itemID=19813,name="Punctured Voodoo Doll",quality=2,slot="Classes: Warrior",dropRate="0.01%",classes={WARRIOR=true}},
  {itemID=19708,name="Blue Hakkari Bijou",quality=3,slot="Token",dropRate="1.48%"},
  {itemID=19713,name="Bronze Hakkari Bijou",quality=3,slot="Token",dropRate="1.57%"},
  {itemID=19715,name="Gold Hakkari Bijou",quality=3,slot="Token",dropRate="1.63%"},
  {itemID=19711,name="Green Hakkari Bijou",quality=3,slot="Token",dropRate="1.67%"},
  {itemID=19710,name="Orange Hakkari Bijou",quality=3,slot="Token",dropRate="1.76%"},
  {itemID=19712,name="Purple Hakkari Bijou",quality=3,slot="Token",dropRate="1.67%"},
  {itemID=19707,name="Red Hakkari Bijou",quality=3,slot="Token",dropRate="1.63%"},
  {itemID=19714,name="Silver Hakkari Bijou",quality=3,slot="Token",dropRate="1.59%"},
  {itemID=19709,name="Yellow Hakkari Bijou",quality=3,slot="Token",dropRate="1.50%"},
  {itemID=19706,name="Bloodscalp Coin",quality=2,slot="Token",dropRate="3.01%"},
  {itemID=19701,name="Gurubashi Coin",quality=2,slot="Token",dropRate="3.12%"},
  {itemID=19700,name="Hakkari Coin",quality=2,slot="Token",dropRate="3.19%"},
  {itemID=19699,name="Razzashi Coin",quality=2,slot="Token",dropRate="3.36%"},
  {itemID=19704,name="Sandfury Coin",quality=2,slot="Token",dropRate="3.47%"},
  {itemID=19705,name="Skullsplitter Coin",quality=2,slot="Token",dropRate="3.32%"},
  {itemID=19702,name="Vilebranch Coin",quality=2,slot="Token",dropRate="3.27%"},
  {itemID=19703,name="Witherbark Coin",quality=2,slot="Token",dropRate="3.27%"},
  {itemID=19698,name="Zulian Coin",quality=2,slot="Token",dropRate="3.01%"}
}}}
D.companion["zul_gurub"] = {location="Stranglethorn Vale", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Kurinnaxx",npcID=15348,level="??",lootByMode={["normal"]={
  {itemID=21499,name="Vestments of the Shifting Sands",quality=4,slot="Chest, Cloth",dropRate="7.34%",armorKey="CLOTH"},
  {itemID=21498,name="Qiraji Sacrificial Dagger",quality=4,slot="One-Hand, Dagger",dropRate="7.53%",weaponKey="DAGGER"},
  {itemID=21500,name="Belt of the Inquisition",quality=3,slot="Waist, Cloth",dropRate="14.84%",armorKey="CLOTH"},
  {itemID=21501,name="Toughened Silithid Hide Gloves",quality=3,slot="Hands, Leather",dropRate="12.91%",armorKey="LEATHER"},
  {itemID=21502,name="Sand Reaver Wristguards",quality=3,slot="Wrist, Mail",dropRate="13.79%",armorKey="MAIL"},
  {itemID=21503,name="Belt of the Sand Reaver",quality=3,slot="Waist, Plate",dropRate="14.38%",armorKey="PLATE"},
  {itemID=22217,name="Kurinnaxx's Venom Sac",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=20889,name="Qiraji Regal Drape",quality=3,slot="Quest Item",dropRate="30.83%"},
  {itemID=20885,name="Qiraji Martial Drape",quality=3,slot="Quest Item",dropRate="30.25%"},
  {itemID=20884,name="Qiraji Magisterial Ring",quality=3,slot="Quest Item",dropRate="7.98%"},
  {itemID=20888,name="Qiraji Ceremonial Ring",quality=3,slot="Quest Item",dropRate="7.80%"}
}}}
bosses[#bosses + 1] = {name="General Rajaxx",npcID=15341,level="??",lootByMode={["normal"]={
  {itemID=21493,name="Boots of the Vanguard",quality=4,slot="Feet, Leather",dropRate="8.13%",armorKey="LEATHER"},
  {itemID=21492,name="Manslayer of the Qiraji",quality=4,slot="Two-Hand, Sword",dropRate="10.04%",weaponKey="SWORD_2H"},
  {itemID=21496,name="Bracers of Qiraji Command",quality=3,slot="Wrist, Cloth",dropRate="15.79%",armorKey="CLOTH"},
  {itemID=21494,name="Southwind's Grasp",quality=3,slot="Waist, Leather",dropRate="15.13%",armorKey="LEATHER"},
  {itemID=21497,name="Boots of the Qiraji General",quality=3,slot="Feet, Mail",dropRate="15.45%",armorKey="MAIL"},
  {itemID=21495,name="Legplates of the Qiraji Command",quality=3,slot="Legs, Plate",dropRate="15.47%",armorKey="PLATE"},
  {itemID=21810,name="Treads of the Wandering Nomad",quality=3,slot="Feet, Cloth",dropRate="3.11%",armorKey="CLOTH"},
  {itemID=21809,name="Fury of the Forgotten Swarm",quality=3,slot="Neck",dropRate="3.20%"},
  {itemID=21806,name="Gavel of Qiraji Authority",quality=3,slot="Two-Hand, Mace",dropRate="3.04%",weaponKey="MACE_2H"},
  {itemID=20889,name="Qiraji Regal Drape",quality=3,slot="Quest Item",dropRate="36.51%"},
  {itemID=20885,name="Qiraji Martial Drape",quality=3,slot="Quest Item",dropRate="33.97%"},
  {itemID=20884,name="Qiraji Magisterial Ring",quality=3,slot="Quest Item",dropRate="8.82%"},
  {itemID=20888,name="Qiraji Ceremonial Ring",quality=3,slot="Quest Item",dropRate="8.56%"},
  {itemID=22221,name="Plans: Obsidian Mail Tunic",quality=1,slot="Blacksmithing (300)"},
  {itemID=22219,name="Plans: Jagged Obsidian Shield",quality=1,slot="Blacksmithing (300)"}
}}}
bosses[#bosses + 1] = {name="Moam",npcID=15340,level="??",lootByMode={["normal"]={
  {itemID=21472,name="Dustwind Turban",quality=4,slot="Head, Cloth",dropRate="7.76%",armorKey="CLOTH"},
  {itemID=21467,name="Thick Silithid Chestguard",quality=4,slot="Chest, Leather",dropRate="6.76%",armorKey="LEATHER"},
  {itemID=21479,name="Gauntlets of the Immovable",quality=4,slot="Hands, Plate",dropRate="7.12%",armorKey="PLATE"},
  {itemID=21471,name="Talon of Furious Concentration",quality=4,slot="Held in Off-Hand",dropRate="7.39%"},
  {itemID=21470,name="Cloak of the Savior",quality=3,slot="Back",dropRate="14.23%",equipLoc="INVTYPE_CLOAK"},
  {itemID=21468,name="Mantle of Maz'Nadir",quality=3,slot="Shoulder, Cloth",dropRate="15.86%",armorKey="CLOTH"},
  {itemID=21455,name="Southwind Helm",quality=3,slot="Head, Leather",dropRate="14.08%",armorKey="LEATHER"},
  {itemID=21474,name="Chitinous Shoulderguards",quality=3,slot="Shoulder, Leather",dropRate="15.25%",armorKey="LEATHER"},
  {itemID=21469,name="Gauntlets of Southwind",quality=3,slot="Hands, Leather",dropRate="15.28%",armorKey="LEATHER"},
  {itemID=21476,name="Obsidian Scaled Leggings",quality=3,slot="Legs, Mail",dropRate="6.81%",armorKey="MAIL"},
  {itemID=21475,name="Legplates of the Destroyer",quality=3,slot="Legs, Plate",dropRate="10.39%",armorKey="PLATE"},
  {itemID=21477,name="Ring of Fury",quality=3,slot="Ring",dropRate="14.42%"},
  {itemID=21473,name="Eye of Moam",quality=3,slot="Trinket",dropRate="14.74%"},
  {itemID=20886,name="Qiraji Spiked Hilt",quality=4,slot="Quest Item",dropRate="36.38%"},
  {itemID=20890,name="Qiraji Ornate Hilt",quality=4,slot="Quest Item",dropRate="33.16%"},
  {itemID=20884,name="Qiraji Magisterial Ring",quality=3,slot="Quest Item",dropRate="7.56%"},
  {itemID=20888,name="Qiraji Ceremonial Ring",quality=3,slot="Quest Item",dropRate="8.34%"},
  {itemID=22220,name="Plans: Black Grasp of the Destroyer",quality=3,slot="Blacksmithing (300)",dropRate="4.11%"},
  {itemID=22194,name="Black Grasp of the Destroyer",quality=4,slot="Hands, Mail",armorKey="MAIL"}
}}}
bosses[#bosses + 1] = {name="Buru the Gorger",npcID=15370,level="??",lootByMode={["normal"]={
  {itemID=21487,name="Slimy Scaled Gauntlets",quality=4,slot="Hands, Mail",dropRate="2.64%",armorKey="MAIL"},
  {itemID=21486,name="Gloves of the Swarm",quality=4,slot="Hands, Plate",dropRate="5.22%",armorKey="PLATE"},
  {itemID=21485,name="Buru's Skull Fragment",quality=4,slot="Shield",dropRate="7.88%",armorKey="SHIELD"},
  {itemID=21489,name="Quicksand Waders",quality=3,slot="Feet, Cloth",dropRate="15.95%",armorKey="CLOTH"},
  {itemID=21491,name="Scaled Bracers of the Gorger",quality=3,slot="Wrist, Leather",dropRate="16.51%",armorKey="LEATHER"},
  {itemID=21490,name="Slime Kickers",quality=3,slot="Feet, Plate",dropRate="15.99%",armorKey="PLATE"},
  {itemID=21488,name="Fetish of Chitinous Spikes",quality=3,slot="Trinket",dropRate="17.22%"},
  {itemID=20886,name="Qiraji Spiked Hilt",quality=4,slot="Quest Item",dropRate="8.31%"},
  {itemID=20890,name="Qiraji Ornate Hilt",quality=4,slot="Quest Item",dropRate="8.98%"},
  {itemID=20889,name="Qiraji Regal Drape",quality=3,slot="Quest Item",dropRate="9.77%"},
  {itemID=20885,name="Qiraji Martial Drape",quality=3,slot="Quest Item",dropRate="9.84%"},
  {itemID=20884,name="Qiraji Magisterial Ring",quality=3,slot="Quest Item",dropRate="26.98%"},
  {itemID=20888,name="Qiraji Ceremonial Ring",quality=3,slot="Quest Item",dropRate="25.58%"}
}}}
bosses[#bosses + 1] = {name="Ayamiss the Hunter",npcID=15369,level="??",lootByMode={["normal"]={
  {itemID=21479,name="Gauntlets of the Immovable",quality=4,slot="Hands, Plate",dropRate="6.18%",armorKey="PLATE"},
  {itemID=21466,name="Stinger of Ayamiss",quality=4,slot="Main Hand, Mace",dropRate="2.06%",weaponKey="MACE_1H"},
  {itemID=21478,name="Bow of Taut Sinew",quality=4,slot="Bow",dropRate="10.14%",weaponKey="BOW"},
  {itemID=21484,name="Helm of Regrowth",quality=3,slot="Head, Leather",dropRate="15.85%",armorKey="LEATHER"},
  {itemID=21480,name="Scaled Silithid Gauntlets",quality=3,slot="Hands, Mail",dropRate="17.10%",armorKey="MAIL"},
  {itemID=21482,name="Boots of the Fiery Sands",quality=3,slot="Feet, Mail",dropRate="4.92%",armorKey="MAIL"},
  {itemID=21481,name="Boots of the Desert Protector",quality=3,slot="Feet, Plate",dropRate="11.08%",armorKey="PLATE"},
  {itemID=21483,name="Ring of the Desert Winds",quality=3,slot="Ring",dropRate="16.32%"},
  {itemID=20886,name="Qiraji Spiked Hilt",quality=4,slot="Quest Item",dropRate="8.24%"},
  {itemID=20890,name="Qiraji Ornate Hilt",quality=4,slot="Quest Item",dropRate="8.21%"},
  {itemID=20889,name="Qiraji Regal Drape",quality=3,slot="Quest Item",dropRate="8.85%"},
  {itemID=20885,name="Qiraji Martial Drape",quality=3,slot="Quest Item",dropRate="10.97%"},
  {itemID=20884,name="Qiraji Magisterial Ring",quality=3,slot="Quest Item",dropRate="26.98%"},
  {itemID=20888,name="Qiraji Ceremonial Ring",quality=3,slot="Quest Item",dropRate="27.50%"}
}}}
bosses[#bosses + 1] = {name="Ossirian the Unscarred",npcID=15339,level="??",lootByMode={["normal"]={
  {itemID=21456,name="Sandstorm Cloak",quality=4,slot="Back",dropRate="10.89%",equipLoc="INVTYPE_CLOAK"},
  {itemID=21464,name="Shackles of the Unscarred",quality=4,slot="Wrist, Cloth",dropRate="12.62%",armorKey="CLOTH"},
  {itemID=21462,name="Gloves of Dark Wisdom",quality=4,slot="Hands, Cloth",dropRate="11.89%",armorKey="CLOTH"},
  {itemID=21461,name="Leggings of the Black Blizzard",quality=4,slot="Legs, Cloth",dropRate="12.83%",armorKey="CLOTH"},
  {itemID=21458,name="Gauntlets of New Life",quality=4,slot="Hands, Leather",dropRate="13.25%",armorKey="LEATHER"},
  {itemID=21454,name="Runic Stone Shoulders",quality=4,slot="Shoulder, Mail",dropRate="4.10%",armorKey="MAIL"},
  {itemID=21463,name="Ossirian's Binding",quality=4,slot="Waist, Mail",dropRate="12.27%",armorKey="MAIL"},
  {itemID=21460,name="Helm of Domination",quality=4,slot="Head, Plate",dropRate="12.18%",armorKey="PLATE"},
  {itemID=21453,name="Mantle of the Horusath",quality=4,slot="Shoulder, Plate",dropRate="6.96%",armorKey="PLATE"},
  {itemID=21457,name="Bracers of Brutality",quality=4,slot="Wrist, Plate",dropRate="10.74%",armorKey="PLATE"},
  {itemID=21715,name="Sand Polished Hammer",quality=4,slot="One-Hand, Mace",dropRate="5.95%",weaponKey="MACE_1H"},
  {itemID=21459,name="Crossbow of Imminent Doom",quality=4,slot="Crossbow",dropRate="6.12%",weaponKey="CROSSBOW"},
  {itemID=21452,name="Staff of the Ruins",quality=4,slot="Staff",dropRate="10.32%",weaponKey="STAFF"},
  {itemID=21220,name="Head of Ossirian the Unscarred",quality=4,slot="This Item Begins a Quest",dropRate="100%"},
  {itemID=21504,name="Charm of the Shifting Sands",quality=4,slot="Quest Reward: Neck"},
  {itemID=21507,name="Amulet of the Shifting Sands",quality=4,slot="Quest Reward: Neck"},
  {itemID=21505,name="Choker of the Shifting Sands",quality=4,slot="Quest Reward: Neck"},
  {itemID=21506,name="Pendant of the Shifting Sands",quality=4,slot="Quest Reward: Neck"},
  {itemID=20886,name="Qiraji Spiked Hilt",quality=4,slot="Quest Item",dropRate="35.27%"},
  {itemID=20890,name="Qiraji Ornate Hilt",quality=4,slot="Quest Item",dropRate="30.69%"},
  {itemID=20884,name="Qiraji Magisterial Ring",quality=3,slot="Quest Item",dropRate="9.65%"},
  {itemID=20888,name="Qiraji Ceremonial Ring",quality=3,slot="Quest Item",dropRate="8.53%"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=20873,name="Alabaster Idol",quality=3,slot="Token",dropRate="0.39%"},
  {itemID=20869,name="Amber Idol",quality=3,slot="Token",dropRate="0.36%"},
  {itemID=20866,name="Azure Idol",quality=3,slot="Token",dropRate="0.48%"},
  {itemID=20870,name="Jasper Idol",quality=3,slot="Token",dropRate="0.52%"},
  {itemID=20868,name="Lambent Idol",quality=3,slot="Token",dropRate="0.48%"},
  {itemID=20871,name="Obsidian Idol",quality=3,slot="Token",dropRate="0.41%"},
  {itemID=20867,name="Onyx Idol",quality=3,slot="Token",dropRate="0.36%"},
  {itemID=20872,name="Vermillion Idol",quality=3,slot="Token",dropRate="0.31%"},
  {itemID=22202,name="Small Obsidian Shard",quality=1,slot="Reagent"},
  {itemID=22203,name="Large Obsidian Shard",quality=1,slot="Reagent"},
  {itemID=20864,name="Bone Scarab",quality=2,slot="Token",dropRate="0.84%"},
  {itemID=20861,name="Bronze Scarab",quality=2,slot="Token",dropRate="0.88%"},
  {itemID=20863,name="Clay Scarab",quality=2,slot="Token",dropRate="0.95%"},
  {itemID=20862,name="Crystal Scarab",quality=2,slot="Token",dropRate="0.99%"},
  {itemID=20859,name="Gold Scarab",quality=2,slot="Token",dropRate="0.96%"},
  {itemID=20865,name="Ivory Scarab",quality=2,slot="Token",dropRate="0.93%"},
  {itemID=20860,name="Silver Scarab",quality=2,slot="Token",dropRate="1.82%"},
  {itemID=20858,name="Stone Scarab",quality=2,slot="Token",dropRate="0.86%"},
  {itemID=21761,name="Scarab Coffer Key",quality=1,slot="Key",dropRate="7.27%"}
}}}
D.companion["ruins_of_ahn_qiraj"] = {location="Silithus", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Lucifron",npcID=12118,level="??",lootByMode={["normal"]={
  {itemID=18872,name="Manastorm Leggings",quality=4,slot="Legs, Cloth",dropRate="1.93%",armorKey="CLOTH"},
  {itemID=19145,name="Robe of Volatile Power",quality=4,slot="Chest, Cloth",dropRate="1.84%",armorKey="CLOTH"},
  {itemID=19146,name="Wristguards of Stability",quality=4,slot="Wrist, Leather",dropRate="1.95%",armorKey="LEATHER"},
  {itemID=18875,name="Salamander Scale Pants",quality=4,slot="Legs, Leather",dropRate="2.00%",armorKey="LEATHER"},
  {itemID=18870,name="Helm of the Lifegiver",quality=4,slot="Head, Mail",dropRate="1.09%",armorKey="MAIL"},
  {itemID=18861,name="Flamewaker Legplates",quality=4,slot="Legs, Plate",dropRate="2.15%",armorKey="PLATE"},
  {itemID=17109,name="Choker of Enlightenment",quality=4,slot="Neck",dropRate="12.61%"},
  {itemID=18879,name="Heavy Dark Iron Ring",quality=4,slot="Ring",dropRate="2.04%"},
  {itemID=19147,name="Ring of Spell Power",quality=4,slot="Ring",dropRate="2.23%"},
  {itemID=18878,name="Sorcerous Dagger",quality=4,slot="Main Hand, Dagger",dropRate="2.23%",weaponKey="DAGGER"},
  {itemID=17077,name="Crimson Shocker",quality=4,slot="Wand",dropRate="1.60%",weaponKey="WAND"},
  {itemID=16800,name="Arcanist Boots",quality=4,slot="Classes: Mage (T1)",dropRate="12.06%",classes={MAGE=true}},
  {itemID=16805,name="Felheart Gloves",quality=4,slot="Classes: Warlock (T1)",dropRate="14.89%",classes={WARLOCK=true}},
  {itemID=16829,name="Cenarion Boots",quality=4,slot="Classes: Druid (T1)",dropRate="10.72%",classes={DRUID=true}},
  {itemID=16837,name="Earthfury Boots",quality=4,slot="Classes: Shaman (T1)",dropRate="4.16%",classes={SHAMAN=true}},
  {itemID=16863,name="Gauntlets of Might",quality=4,slot="Classes: Warrior (T1)",dropRate="16.40%",classes={WARRIOR=true}},
  {itemID=16859,name="Lawbringer Boots",quality=4,slot="Classes: Paladin (T1)",dropRate="7.20%",classes={PALADIN=true}},
  {itemID=17329,name="Hand of Lucifron",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Magmadar",npcID=11982,level="??",lootByMode={["normal"]={
  {itemID=19136,name="Mana Igniting Cord",quality=4,slot="Waist, Cloth",dropRate="4.79%",armorKey="CLOTH"},
  {itemID=18823,name="Aged Core Leather Gloves",quality=4,slot="Hands, Leather",dropRate="6.18%",armorKey="LEATHER"},
  {itemID=18829,name="Deep Earth Spaulders",quality=4,slot="Shoulder, Mail",dropRate="2.10%",armorKey="MAIL"},
  {itemID=19144,name="Sabatons of the Flamewalker",quality=4,slot="Feet, Mail",dropRate="1.86%",armorKey="MAIL"},
  {itemID=19143,name="Flameguard Gauntlets",quality=4,slot="Hands, Plate",dropRate="5.48%",armorKey="PLATE"},
  {itemID=18861,name="Flamewaker Legplates",quality=4,slot="Legs, Plate",dropRate="3.98%",armorKey="PLATE"},
  {itemID=18824,name="Magma Tempered Boots",quality=4,slot="Feet, Plate",dropRate="3.22%",armorKey="PLATE"},
  {itemID=17065,name="Medallion of Steadfast Might",quality=4,slot="Neck",dropRate="14.05%"},
  {itemID=18821,name="Quick Strike Ring",quality=4,slot="Ring",dropRate="5.79%"},
  {itemID=18820,name="Talisman of Ephemeral Power",quality=4,slot="Trinket",dropRate="5.55%"},
  {itemID=19142,name="Fire Runed Grimoire",quality=4,slot="Held in Off-Hand",dropRate="5.42%"},
  {itemID=18203,name="Eskhandar's Right Claw",quality=4,slot="Main Hand, Fist Weapon",dropRate="17.82%",weaponKey="FIST"},
  {itemID=18822,name="Obsidian Edged Blade",quality=4,slot="Two-Hand, Sword",dropRate="5.68%",weaponKey="SWORD_2H"},
  {itemID=17073,name="Earthshaker",quality=4,slot="Two-Hand, Mace",dropRate="16.75%",weaponKey="MACE_2H"},
  {itemID=17069,name="Striker's Mark",quality=4,slot="Bow",dropRate="16.37%",weaponKey="BOW"},
  {itemID=16796,name="Arcanist Leggings",quality=4,slot="Classes: Mage (T1)",dropRate="14.57%",classes={MAGE=true}},
  {itemID=16814,name="Pants of Prophecy",quality=4,slot="Classes: Priest (T1)",dropRate="14.33%",classes={PRIEST=true}},
  {itemID=16810,name="Felheart Pants",quality=4,slot="Classes: Warlock (T1)",dropRate="13.75%",classes={WARLOCK=true}},
  {itemID=16822,name="Nightslayer Pants",quality=4,slot="Classes: Rogue (T1)",dropRate="13.83%",classes={ROGUE=true}},
  {itemID=16847,name="Giantstalker's Leggings",quality=4,slot="Classes: Hunter (T1)",dropRate="13.28%",classes={HUNTER=true}},
  {itemID=16835,name="Cenarion Leggings",quality=4,slot="Classes: Druid (T1)",dropRate="12.90%",classes={DRUID=true}},
  {itemID=16843,name="Earthfury Legguards",quality=4,slot="Classes: Shaman (T1)",dropRate=" 4.73%",classes={SHAMAN=true}},
  {itemID=16855,name="Lawbringer Legplates",quality=4,slot="Classes: Paladin (T1)",dropRate="8.54%",classes={PALADIN=true}},
  {itemID=16867,name="Legplates of Might",quality=4,slot="Classes: Warrior (T1)",dropRate="13.97%",classes={WARRIOR=true}}
}}}
bosses[#bosses + 1] = {name="Gehennas",npcID=12259,level="??",lootByMode={["normal"]={
  {itemID=19145,name="Robe of Volatile Power",quality=4,slot="Chest, Cloth",dropRate="3.83%",armorKey="CLOTH"},
  {itemID=18872,name="Manastorm Leggings",quality=4,slot="Legs, Cloth",dropRate="3.37%",armorKey="CLOTH"},
  {itemID=19146,name="Wristguards of Stability",quality=4,slot="Wrist, Leather",dropRate="3.53%",armorKey="LEATHER"},
  {itemID=18875,name="Salamander Scale Pants",quality=4,slot="Legs, Leather",dropRate="3.57%",armorKey="LEATHER"},
  {itemID=18870,name="Helm of the Lifegiver",quality=4,slot="Head, Mail",dropRate="1.77%",armorKey="MAIL"},
  {itemID=18861,name="Flamewaker Legplates",quality=4,slot="Legs, Plate",dropRate="3.48%",armorKey="PLATE"},
  {itemID=18879,name="Heavy Dark Iron Ring",quality=4,slot="Ring",dropRate="3.78%"},
  {itemID=19147,name="Ring of Spell Power",quality=4,slot="Ring",dropRate="3.78%"},
  {itemID=18878,name="Sorcerous Dagger",quality=4,slot="Main Hand, Dagger",dropRate="3.79%",weaponKey="DAGGER"},
  {itemID=17077,name="Crimson Shocker",quality=4,slot="Wand",dropRate="3.34%",weaponKey="WAND"},
  {itemID=16812,name="Gloves of Prophecy",quality=4,slot="Classes: Priest (T1)",dropRate="18.65%",classes={PRIEST=true}},
  {itemID=16826,name="Nightslayer Gloves",quality=4,slot="Classes: Rogue (T1)",dropRate="19.47%",classes={ROGUE=true}},
  {itemID=16849,name="Giantstalker's Boots",quality=4,slot="Classes: Hunter (T1)",dropRate="14.54%",classes={HUNTER=true}},
  {itemID=16839,name="Earthfury Gauntlets",quality=4,slot="Classes: Shaman (T1)",dropRate="7.38%",classes={SHAMAN=true}},
  {itemID=16862,name="Sabatons of Might",quality=4,slot="Classes: Warrior (T1)",dropRate="14.48%",classes={WARRIOR=true}},
  {itemID=16860,name="Lawbringer Gauntlets",quality=4,slot="Classes: Paladin (T1)",dropRate="11.77%",classes={PALADIN=true}},
  {itemID=17331,name="Hand of Gehennas",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Garr",npcID=12057,level="??",lootByMode={["normal"]={
  {itemID=19136,name="Mana Igniting Cord",quality=4,slot="Waist, Cloth",dropRate="4.80%",armorKey="CLOTH"},
  {itemID=18823,name="Aged Core Leather Gloves",quality=4,slot="Hands, Leather",dropRate="5.23%",armorKey="LEATHER"},
  {itemID=18829,name="Deep Earth Spaulders",quality=4,slot="Shoulder, Mail",dropRate="1.68%",armorKey="MAIL"},
  {itemID=19144,name="Sabatons of the Flamewalker",quality=4,slot="Feet, Mail",dropRate="1.48%",armorKey="MAIL"},
  {itemID=19143,name="Flameguard Gauntlets",quality=4,slot="Hands, Plate",dropRate="3.84%",armorKey="PLATE"},
  {itemID=18861,name="Flamewaker Legplates",quality=4,slot="Legs, Plate",dropRate="2.82%",armorKey="PLATE"},
  {itemID=18824,name="Magma Tempered Boots",quality=4,slot="Feet, Plate",dropRate="3.05%",armorKey="PLATE"},
  {itemID=18821,name="Quick Strike Ring",quality=4,slot="Ring",dropRate="4.48%"},
  {itemID=18820,name="Talisman of Ephemeral Power",quality=4,slot="Trinket",dropRate="4.13%"},
  {itemID=19142,name="Fire Runed Grimoire",quality=4,slot="Held in Off-Hand",dropRate="3.69%"},
  {itemID=17071,name="Gutgore Ripper",quality=4,slot="One-Hand, Dagger",dropRate="11.21%",weaponKey="DAGGER"},
  {itemID=18832,name="Brutality Blade",quality=4,slot="One-Hand, Sword",dropRate="13.27%",weaponKey="SWORD_1H"},
  {itemID=18822,name="Obsidian Edged Blade",quality=4,slot="Two-Hand, Sword",dropRate="4.09%",weaponKey="SWORD_2H"},
  {itemID=17105,name="Aurastone Hammer",quality=4,slot="Main Hand, Mace",dropRate="12.67%",weaponKey="MACE_1H"},
  {itemID=17066,name="Drillborer Disk",quality=4,slot="Shield",dropRate="11.85%",armorKey="SHIELD"},
  {itemID=16795,name="Arcanist Crown",quality=4,slot="Classes: Mage (T1)",dropRate="11.31%",classes={MAGE=true}},
  {itemID=16813,name="Circlet of Prophecy",quality=4,slot="Classes: Priest (T1)",dropRate="11.36%",classes={PRIEST=true}},
  {itemID=16808,name="Felheart Horns",quality=4,slot="Classes: Warlock (T1)",dropRate="10.62%",classes={WARLOCK=true}},
  {itemID=16846,name="Giantstalker's Helmet",quality=4,slot="Classes: Hunter (T1)",dropRate="11.57%",classes={HUNTER=true}},
  {itemID=16834,name="Cenarion Helm",quality=4,slot="Classes: Druid (T1)",dropRate="11.51%",classes={DRUID=true}},
  {itemID=16821,name="Nightslayer Cover",quality=4,slot="Classes: Rogue (T1)",dropRate="10.38%",classes={ROGUE=true}},
  {itemID=16842,name="Earthfury Helmet",quality=4,slot="Classes: Shaman (T1)",dropRate="3.91%",classes={SHAMAN=true}},
  {itemID=16866,name="Helm of Might",quality=4,slot="Classes: Warrior (T1)",dropRate="11.39%",classes={WARRIOR=true}},
  {itemID=16854,name="Lawbringer Helm",quality=4,slot="Classes: Paladin (T1)",dropRate="7.23%",classes={PALADIN=true}},
  {itemID=18564,name="Bindings of the Windseeker",quality=5,slot="Quest Item, Right Half",dropRate="3.74%"},
  {itemID=19019,name="Thunderfury, Blessed Blade of the Windseeker",quality=5,slot="Quest Reward: One-Hand, Sword",weaponKey="SWORD_1H"}
}}}
bosses[#bosses + 1] = {name="Shazzrah",npcID=12264,level="??",lootByMode={["normal"]={
  {itemID=19145,name="Robe of Volatile Power",quality=4,slot="Chest, Cloth",dropRate="1.97%",armorKey="CLOTH"},
  {itemID=18872,name="Manastorm Leggings",quality=4,slot="Legs, Cloth",dropRate="1.84%",armorKey="CLOTH"},
  {itemID=19146,name="Wristguards of Stability",quality=4,slot="Wrist, Leather",dropRate="1.85%",armorKey="LEATHER"},
  {itemID=18875,name="Salamander Scale Pants",quality=4,slot="Legs, Leather",dropRate="1.81%",armorKey="LEATHER"},
  {itemID=18870,name="Helm of the Lifegiver",quality=4,slot="Head, Mail",dropRate="0.78%",armorKey="MAIL"},
  {itemID=18861,name="Flamewaker Legplates",quality=4,slot="Legs, Plate",dropRate="2.22%",armorKey="PLATE"},
  {itemID=18879,name="Heavy Dark Iron Ring",quality=4,slot="Ring",dropRate="1.72%"},
  {itemID=19147,name="Ring of Spell Power",quality=4,slot="Ring",dropRate="1.99%"},
  {itemID=18878,name="Sorcerous Dagger",quality=4,slot="Main Hand, Dagger",dropRate="2.27%",weaponKey="DAGGER"},
  {itemID=17077,name="Crimson Shocker",quality=4,slot="Wand",dropRate="3.32%",weaponKey="WAND"},
  {itemID=16801,name="Arcanist Gloves",quality=4,slot="Classes: Mage (T1)",dropRate="19.59%",classes={MAGE=true}},
  {itemID=16803,name="Felheart Slippers",quality=4,slot="Classes: Warlock (T1)",dropRate="15.28%",classes={WARLOCK=true}},
  {itemID=16811,name="Boots of Prophecy",quality=4,slot="Classes: Priest (T1)",dropRate="14.90%",classes={PRIEST=true}},
  {itemID=16831,name="Cenarion Gloves",quality=4,slot="Classes: Druid (T1)",dropRate="19.53%",classes={DRUID=true}},
  {itemID=16852,name="Giantstalker's Gloves",quality=4,slot="Classes: Hunter (T1)",dropRate="18.58%",classes={HUNTER=true}},
  {itemID=16824,name="Nightslayer Boots",quality=4,slot="Classes: Rogue (T1)",dropRate="15.58%",classes={ROGUE=true}},
  {itemID=17332,name="Hand of Shazzrah",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Baron Geddon",npcID=12056,level="??",lootByMode={["normal"]={
  {itemID=19136,name="Mana Igniting Cord",quality=4,slot="Waist, Cloth",dropRate="2.44%",armorKey="CLOTH"},
  {itemID=18823,name="Aged Core Leather Gloves",quality=4,slot="Hands, Leather",dropRate="3.04%",armorKey="LEATHER"},
  {itemID=18829,name="Deep Earth Spaulders",quality=4,slot="Shoulder, Mail",dropRate="1.04%",armorKey="MAIL"},
  {itemID=19144,name="Sabatons of the Flamewalker",quality=4,slot="Feet, Mail",dropRate="1.00%",armorKey="MAIL"},
  {itemID=19143,name="Flameguard Gauntlets",quality=4,slot="Hands, Plate",dropRate="2.61%",armorKey="PLATE"},
  {itemID=18861,name="Flamewaker Legplates",quality=4,slot="Legs, Plate",dropRate="1.77%",armorKey="PLATE"},
  {itemID=18824,name="Magma Tempered Boots",quality=4,slot="Feet, Plate",dropRate="1.48%",armorKey="PLATE"},
  {itemID=17110,name="Seal of the Archmagus",quality=4,slot="Ring",dropRate="21.93%"},
  {itemID=18821,name="Quick Strike Ring",quality=4,slot="Ring",dropRate="2.61%"},
  {itemID=18820,name="Talisman of Ephemeral Power",quality=4,slot="Trinket",dropRate="2.68%"},
  {itemID=19142,name="Fire Runed Grimoire",quality=4,slot="Held in Off-Hand",dropRate="2.59%"},
  {itemID=18822,name="Obsidian Edged Blade",quality=4,slot="Two-Hand, Sword",dropRate="2.70%",weaponKey="SWORD_2H"},
  {itemID=16797,name="Arcanist Mantle",quality=4,slot="Classes: Mage (T1)",dropRate="19.92%",classes={MAGE=true}},
  {itemID=16807,name="Felheart Shoulder Pads",quality=4,slot="Classes: Warlock (T1)",dropRate="19.78%",classes={WARLOCK=true}},
  {itemID=16836,name="Cenarion Spaulders",quality=4,slot="Classes: Druid (T1)",dropRate="19.52%",classes={DRUID=true}},
  {itemID=16856,name="Lawbringer Spaulders",quality=4,slot="Classes: Paladin (T1)",dropRate="12.62%",classes={PALADIN=true}},
  {itemID=16844,name="Earthfury Epaulets",quality=4,slot="Classes: Shaman (T1)",dropRate="7.29%",classes={SHAMAN=true}},
  {itemID=18563,name="Bindings of the Windseeker",quality=5,slot="Quest Item, Left Half",dropRate="3.78%"},
  {itemID=19019,name="Thunderfury, Blessed Blade of the Windseeker",quality=5,slot="Quest Reward: One-Hand, Sword",weaponKey="SWORD_1H"}
}}}
bosses[#bosses + 1] = {name="Golemagg the Incinerator",npcID=11988,level="??",lootByMode={["normal"]={
  {itemID=19136,name="Mana Igniting Cord",quality=4,slot="Waist, Cloth",dropRate="2.18%",armorKey="CLOTH"},
  {itemID=18823,name="Aged Core Leather Gloves",quality=4,slot="Hands, Leather",dropRate="2.65%",armorKey="LEATHER"},
  {itemID=18829,name="Deep Earth Spaulders",quality=4,slot="Shoulder, Mail",dropRate="1.20%",armorKey="MAIL"},
  {itemID=19144,name="Sabatons of the Flamewalker",quality=4,slot="Feet, Mail",dropRate="1.00%",armorKey="MAIL"},
  {itemID=19143,name="Flameguard Gauntlets",quality=4,slot="Hands, Plate",dropRate="2.17%",armorKey="PLATE"},
  {itemID=18861,name="Flamewaker Legplates",quality=4,slot="Legs, Plate",dropRate="1.44%",armorKey="PLATE"},
  {itemID=18824,name="Magma Tempered Boots",quality=4,slot="Feet, Plate",dropRate="1.69%",armorKey="PLATE"},
  {itemID=18821,name="Quick Strike Ring",quality=4,slot="Ring",dropRate="2.26%"},
  {itemID=18820,name="Talisman of Ephemeral Power",quality=4,slot="Trinket",dropRate="2.91%"},
  {itemID=19142,name="Fire Runed Grimoire",quality=4,slot="Held in Off-Hand",dropRate="2.46%"},
  {itemID=17103,name="Azuresong Mageblade",quality=4,slot="Main Hand, Sword",dropRate="17.59%",weaponKey="SWORD_1H"},
  {itemID=18822,name="Obsidian Edged Blade",quality=4,slot="Two-Hand, Sword",dropRate="2.89%",weaponKey="SWORD_2H"},
  {itemID=18842,name="Staff of Dominance",quality=4,slot="Staff",dropRate="18.95%",weaponKey="STAFF"},
  {itemID=17072,name="Blastershot Launcher",quality=4,slot="Gun",dropRate="17.83%",weaponKey="GUN"},
  {itemID=16798,name="Arcanist Robes",quality=4,slot="Classes: Mage (T1)",dropRate="16.51%",classes={MAGE=true}},
  {itemID=16815,name="Robes of Prophecy",quality=4,slot="Classes: Priest (T1)",dropRate="15.65%",classes={PRIEST=true}},
  {itemID=16809,name="Felheart Robes",quality=4,slot="Classes: Warlock (T1)",dropRate="15.66%",classes={WARLOCK=true}},
  {itemID=16820,name="Nightslayer Chestpiece",quality=4,slot="Classes: Rogue (T1)",dropRate="16.76%",classes={ROGUE=true}},
  {itemID=16833,name="Cenarion Vestments",quality=4,slot="Classes: Druid (T1)",dropRate="15.21%",classes={DRUID=true}},
  {itemID=16845,name="Giantstalker's Breastplate",quality=4,slot="Classes: Hunter (T1)",dropRate="15.83%",classes={HUNTER=true}},
  {itemID=16841,name="Earthfury Vestments",quality=4,slot="Classes: Shaman (T1)",dropRate=" 6.08%",classes={SHAMAN=true}},
  {itemID=16865,name="Breastplate of Might",quality=4,slot="Classes: Warrior (T1)",dropRate="15.28%",classes={WARRIOR=true}},
  {itemID=16853,name="Lawbringer Chestguard",quality=4,slot="Classes: Paladin (T1)",dropRate="9.53%",classes={PALADIN=true}},
  {itemID=17203,name="Sulfuron Ingot",quality=4,slot="Quest Item",dropRate="11.98%"},
  {itemID=17182,name="Sulfuras, Hand of Ragnaros",quality=5,slot="Quest Reward: Two-Hand, Mace",weaponKey="MACE_2H"}
}}}
bosses[#bosses + 1] = {name="Sulfuron Harbinger",npcID=12098,level="??",lootByMode={["normal"]={
  {itemID=19145,name="Robe of Volatile Power",quality=4,slot="Chest, Cloth",dropRate="2.80%",armorKey="CLOTH"},
  {itemID=18872,name="Manastorm Leggings",quality=4,slot="Legs, Cloth",dropRate="2.54%",armorKey="CLOTH"},
  {itemID=19146,name="Wristguards of Stability",quality=4,slot="Wrist, Leather",dropRate="2.70%",armorKey="LEATHER"},
  {itemID=18875,name="Salamander Scale Pants",quality=4,slot="Legs, Leather",dropRate="2.58%",armorKey="LEATHER"},
  {itemID=18870,name="Helm of the Lifegiver",quality=4,slot="Head, Mail",dropRate="1.26%",armorKey="MAIL"},
  {itemID=18861,name="Flamewaker Legplates",quality=4,slot="Legs, Plate",dropRate="2.54%",armorKey="PLATE"},
  {itemID=18879,name="Heavy Dark Iron Ring",quality=4,slot="Ring",dropRate="2.32%"},
  {itemID=19147,name="Ring of Spell Power",quality=4,slot="Ring",dropRate="2.39%"},
  {itemID=18878,name="Sorcerous Dagger",quality=4,slot="Main Hand, Dagger",dropRate="2.53%",weaponKey="DAGGER"},
  {itemID=17074,name="Shadowstrike",quality=4,slot="Polearm",dropRate="23.50%",weaponKey="POLEARM"},
  {itemID=17077,name="Crimson Shocker",quality=4,slot="Wand",dropRate="2.26%",weaponKey="WAND"},
  {itemID=16816,name="Mantle of Prophecy",quality=4,slot="Classes: Priest (T1)",dropRate="21.06%",classes={PRIEST=true}},
  {itemID=16823,name="Nightslayer Shoulder Pads",quality=4,slot="Classes: Rogue (T1)",dropRate="20.66%",classes={ROGUE=true}},
  {itemID=16848,name="Giantstalker's Epaulets",quality=4,slot="Classes: Hunter (T1)",dropRate="19.64%",classes={HUNTER=true}},
  {itemID=16868,name="Pauldrons of Might",quality=4,slot="Classes: Warrior (T1)",dropRate="21.14%",classes={WARRIOR=true}},
  {itemID=17330,name="Hand of Sulfuron",quality=1,slot="Quest Item"}
}}}
bosses[#bosses + 1] = {name="Majordomo Executus",npcID=12018,level="??",lootByMode={["normal"]={
  {itemID=18811,name="Fireproof Cloak",quality=4,slot="Back",dropRate="15.12%",equipLoc="INVTYPE_CLOAK"},
  {itemID=18808,name="Gloves of the Hypnotic Flame",quality=4,slot="Hands, Cloth",dropRate="15.36%",armorKey="CLOTH"},
  {itemID=18809,name="Sash of Whispered Secrets",quality=4,slot="Waist, Cloth",dropRate="15.93%",armorKey="CLOTH"},
  {itemID=19139,name="Fireguard Shoulders",quality=4,slot="Shoulder, Leather",dropRate="15.87%",armorKey="LEATHER"},
  {itemID=18810,name="Wild Growth Spaulders",quality=4,slot="Shoulder, Leather",dropRate="16.91%",armorKey="LEATHER"},
  {itemID=18812,name="Wristguards of True Flight",quality=4,slot="Wrist, Mail",dropRate="18.04%",armorKey="MAIL"},
  {itemID=18806,name="Core Forged Greaves",quality=4,slot="Feet, Plate",dropRate="16.53%",armorKey="PLATE"},
  {itemID=19140,name="Cauterizing Band",quality=4,slot="Ring",dropRate="15.10%"},
  {itemID=18805,name="Core Hound Tooth",quality=4,slot="One-Hand, Dagger",dropRate="16.06%",weaponKey="DAGGER"},
  {itemID=18803,name="Finkle's Lava Dredger",quality=4,slot="Two-Hand, Mace",dropRate="12.43%",weaponKey="MACE_2H"},
  {itemID=18703,name="Ancient Petrified Leaf",quality=4,slot="This Item Begins a Quest (Hunter)",dropRate="35.25%",classes={HUNTER=true}},
  {itemID=18715,name="Lok'delar, Stave of the Ancient Keepers",quality=4,slot="Quest Reward: Staff, Classes: Hunter",weaponKey="STAFF",classes={HUNTER=true}},
  {itemID=18713,name="Rhok'delar, Longbow of the Ancient Keepers",quality=4,slot="Quest Reward: Bow, Classes: Hunter",weaponKey="BOW",classes={HUNTER=true}},
  {itemID=18714,name="Ancient Sinew Wrapped Lamina",quality=4,slot="Quest Reward: Quiver, Classes: Hunter",classes={HUNTER=true}},
  {itemID=18646,name="The Eye of Divinity",quality=4,slot="This Item Begins a Quest (Priest)",dropRate="28.30%",classes={PRIEST=true}},
  {itemID=18608,name="Benediction",quality=4,slot="Quest Reward: Staff, Classes: Priest",weaponKey="STAFF",classes={PRIEST=true}},
  {itemID=18609,name="Anathema",quality=4,slot="Quest Reward: Staff, Classes: Priest",weaponKey="STAFF",classes={PRIEST=true}}
}}}
bosses[#bosses + 1] = {name="Ragnaros",npcID=11502,level="??",lootByMode={["normal"]={
  {itemID=16915,name="Netherwind Pants",quality=4,slot="Classes: Mage (T2)",dropRate="17.37%",classes={MAGE=true}},
  {itemID=16922,name="Leggings of Transcendence",quality=4,slot="Classes: Priest (T2)",dropRate="17.30%",classes={PRIEST=true}},
  {itemID=16930,name="Nemesis Leggings",quality=4,slot="Classes: Warlock (T2)",dropRate="16.87%",classes={WARLOCK=true}},
  {itemID=16909,name="Bloodfang Pants",quality=4,slot="Classes: Rogue (T2)",dropRate="17.18%",classes={ROGUE=true}},
  {itemID=16901,name="Stormrage Legguards",quality=4,slot="Classes: Druid (T2)",dropRate="15.49%",classes={DRUID=true}},
  {itemID=16938,name="Dragonstalker's Legguards",quality=4,slot="Classes: Hunter (T2)",dropRate="16.02%",classes={HUNTER=true}},
  {itemID=16946,name="Legplates of Ten Storms",quality=4,slot="Classes: Shaman (T2)",dropRate="5.97%",classes={SHAMAN=true}},
  {itemID=16962,name="Legplates of Wrath",quality=4,slot="Classes: Warrior (T2)",dropRate="17.23%",classes={WARRIOR=true}},
  {itemID=16954,name="Judgement Legplates",quality=4,slot="Classes: Paladin (T2)",dropRate="10.81%",classes={PALADIN=true}},
  {itemID=17204,name="Eye of Sulfuras",quality=5,slot="Quest Item",dropRate="3.42%"},
  {itemID=17182,name="Sulfuras, Hand of Ragnaros",quality=5,slot="Quest Reward: Two-Hand, Mace",weaponKey="MACE_2H"},
  {itemID=19017,name="Essence of the Firelord",quality=1,slot="Quest Item",dropRate="0.46%"},
  {itemID=19019,name="Thunderfury, Blessed Blade of the Windseeker",quality=5,slot="Quest Reward: One-Hand, Sword",weaponKey="SWORD_1H"},
  {itemID=17102,name="Cloak of the Shrouded Mists",quality=4,slot="Back",dropRate="14.31%",equipLoc="INVTYPE_CLOAK"},
  {itemID=17107,name="Dragon's Blood Cape",quality=4,slot="Back",dropRate="15.32%",equipLoc="INVTYPE_CLOAK"},
  {itemID=18817,name="Crown of Destruction",quality=4,slot="Head, Mail",dropRate="16.75%",armorKey="MAIL"},
  {itemID=19137,name="Onslaught Girdle",quality=4,slot="Waist, Plate",dropRate="13.18%",armorKey="PLATE"},
  {itemID=18814,name="Choker of the Fire Lord",quality=4,slot="Neck",dropRate="16.08%"},
  {itemID=19138,name="Band of Sulfuras",quality=4,slot="Ring",dropRate="15.64%"},
  {itemID=17063,name="Band of Accuria",quality=4,slot="Ring",dropRate="14.81%"},
  {itemID=17082,name="Shard of the Flame",quality=4,slot="Trinket",dropRate=" 4.65%"},
  {itemID=18815,name="Essence of the Pure Flame",quality=4,slot="Trinket",dropRate="17.80%"},
  {itemID=18816,name="Perdition's Blade",quality=4,slot="One-Hand, Dagger",dropRate="15.90%",weaponKey="DAGGER"},
  {itemID=17076,name="Bonereaver's Edge",quality=4,slot="Two-Hand, Sword",dropRate="5.12%",weaponKey="SWORD_2H"},
  {itemID=17104,name="Spinal Reaper",quality=4,slot="Two-Hand, Axe",dropRate=" 4.63%",weaponKey="AXE_2H"},
  {itemID=17106,name="Malistar's Defender",quality=4,slot="Shield",dropRate="13.88%",armorKey="SHIELD"},
  {itemID=21110,name="Draconic for Dummies",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=16802,name="Arcanist Belt",quality=4,slot="Classes: Mage (T1)",dropRate="0.16%",classes={MAGE=true}},
  {itemID=16817,name="Girdle of Prophecy",quality=4,slot="Classes: Priest (T1)",dropRate="0.18%",classes={PRIEST=true}},
  {itemID=16806,name="Felheart Belt",quality=4,slot="Classes: Warlock (T1)",dropRate="0.19%",classes={WARLOCK=true}},
  {itemID=16827,name="Nightslayer Belt",quality=4,slot="Classes: Rogue (T1)",dropRate="0.15%",classes={ROGUE=true}},
  {itemID=16828,name="Cenarion Belt",quality=4,slot="Classes: Druid (T1)",dropRate="0.16%",classes={DRUID=true}},
  {itemID=16851,name="Giantstalker's Belt",quality=4,slot="Classes: Hunter (T1)",dropRate="0.17%",classes={HUNTER=true}},
  {itemID=16838,name="Earthfury Belt",quality=4,slot="Classes: Shaman (T1)",dropRate="0.07%",classes={SHAMAN=true}},
  {itemID=16864,name="Belt of Might",quality=4,slot="Classes: Warrior (T1)",dropRate="0.16%",classes={WARRIOR=true}},
  {itemID=16858,name="Lawbringer Belt",quality=4,slot="Classes: Paladin (T1)",dropRate="0.10%",classes={PALADIN=true}},
  {itemID=17010,name="Fiery Core",quality=3,slot="Reagent"},
  {itemID=17011,name="Lava Core",quality=3,slot="Reagent"},
  {itemID=11382,name="Blood of the Mountain",quality=2,slot="Reagent"},
  {itemID=17012,name="Core Leather",quality=1,slot="Reagent"},
  {itemID=16799,name="Arcanist Bindings",quality=4,slot="Classes: Mage (T1)",dropRate="0.16%",classes={MAGE=true}},
  {itemID=16819,name="Vambraces of Prophecy",quality=4,slot="Classes: Priest (T1)",dropRate="0.16%",classes={PRIEST=true}},
  {itemID=16804,name="Felheart Bracers",quality=4,slot="Classes: Warlock (T1)",dropRate="0.16%",classes={WARLOCK=true}},
  {itemID=16825,name="Nightslayer Bracelets",quality=4,slot="Classes: Rogue (T1)",dropRate="0.17%",classes={ROGUE=true}},
  {itemID=16830,name="Cenarion Bracers",quality=4,slot="Classes: Druid (T1)",dropRate="0.17%",classes={DRUID=true}},
  {itemID=16850,name="Giantstalker's Bracers",quality=4,slot="Classes: Hunter (T1)",dropRate="0.18%",classes={HUNTER=true}},
  {itemID=16840,name="Earthfury Bracers",quality=4,slot="Classes: Shaman (T1)",dropRate="0.06%",classes={SHAMAN=true}},
  {itemID=16861,name="Bracers of Might",quality=4,slot="Classes: Warrior (T1)",dropRate="0.16%",classes={WARRIOR=true}},
  {itemID=16857,name="Lawbringer Bracers",quality=4,slot="Classes: Paladin (T1)",dropRate="0.11%",classes={PALADIN=true}}
}}}
D.companion["molten_core"] = {location="Blackrock Mountain", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="Razorgore the Untamed",npcID=12435,level="??",lootByMode={["normal"]={
  {itemID=16918,name="Netherwind Bindings",quality=4,slot="Classes: Mage",dropRate="20.41%",classes={MAGE=true}},
  {itemID=16926,name="Bindings of Transcendence",quality=4,slot="Classes: Priest",dropRate="20.37%",classes={PRIEST=true}},
  {itemID=16934,name="Nemesis Bracers",quality=4,slot="Classes: Warlock",dropRate="18.11%",classes={WARLOCK=true}},
  {itemID=16911,name="Bloodfang Bracers",quality=4,slot="Classes: Rogue",dropRate="20.69%",classes={ROGUE=true}},
  {itemID=16904,name="Stormrage Bracers",quality=4,slot="Classes: Druid",dropRate="17.38%",classes={DRUID=true}},
  {itemID=16935,name="Dragonstalker's Bracers",quality=4,slot="Classes: Hunter",dropRate="19.13%",classes={HUNTER=true}},
  {itemID=16943,name="Bracers of Ten Storms",quality=4,slot="Classes: Shaman",dropRate="7.54%",classes={SHAMAN=true}},
  {itemID=16959,name="Bracelets of Wrath",quality=4,slot="Classes: Warrior",dropRate="20.29%",classes={WARRIOR=true}},
  {itemID=16951,name="Judgement Bindings",quality=4,slot="Classes: Paladin",dropRate="13.61%",classes={PALADIN=true}},
  {itemID=19337,name="The Black Book",quality=4,slot="Trinket, Classes: Warlock",dropRate="18.37%",classes={WARLOCK=true}},
  {itemID=19336,name="Arcane Infused Gem",quality=4,slot="Trinket, Classes: Hunter",dropRate="17.33%",classes={HUNTER=true}},
  {itemID=19370,name="Mantle of the Blackwing Cabal",quality=4,slot="Shoulder, Cloth",dropRate="18.57%",armorKey="CLOTH"},
  {itemID=19369,name="Gloves of Rapid Evolution",quality=4,slot="Hands, Cloth",dropRate="17.52%",armorKey="CLOTH"},
  {itemID=19334,name="The Untamed Blade",quality=4,slot="Two-Hand, Sword",dropRate="9.76%",weaponKey="SWORD_2H"},
  {itemID=19335,name="Spineshatter",quality=4,slot="One-Hand, Mace",dropRate="10.44%",weaponKey="MACE_1H"}
}}}
bosses[#bosses + 1] = {name="Vaelastrasz the Corrupt",npcID=13020,level="??",lootByMode={["normal"]={
  {itemID=16818,name="Netherwind Belt",quality=4,slot="Classes: Mage",dropRate="19.94%",classes={MAGE=true}},
  {itemID=16925,name="Belt of Transcendence",quality=4,slot="Classes: Priest",dropRate="18.76%",classes={PRIEST=true}},
  {itemID=16933,name="Nemesis Belt",quality=4,slot="Classes: Warlock",dropRate="18.42%",classes={WARLOCK=true}},
  {itemID=16936,name="Dragonstalker's Belt",quality=4,slot="Classes: Hunter",dropRate="20.17%",classes={HUNTER=true}},
  {itemID=16903,name="Stormrage Belt",quality=4,slot="Classes: Druid",dropRate="16.90%",classes={DRUID=true}},
  {itemID=16910,name="Bloodfang Belt",quality=4,slot="Classes: Rogue",dropRate="19.69%",classes={ROGUE=true}},
  {itemID=16944,name="Belt of Ten Storms",quality=4,slot="Classes: Shaman",dropRate="6.93%",classes={SHAMAN=true}},
  {itemID=16960,name="Waistband of Wrath",quality=4,slot="Classes: Warrior",dropRate="20.03%",classes={WARRIOR=true}},
  {itemID=16952,name="Judgement Belt",quality=4,slot="Classes: Paladin",dropRate="12.23%",classes={PALADIN=true}},
  {itemID=19339,name="Mind Quickening Gem",quality=4,slot="Trinket, Classes: Mage",dropRate="18.96%",classes={MAGE=true}},
  {itemID=19340,name="Rune of Metamorphosis",quality=4,slot="Trinket, Classes: Druid",dropRate="17.66%",classes={DRUID=true}},
  {itemID=19372,name="Helm of Endless Rage",quality=4,slot="Head, Plate",dropRate="16.76%",armorKey="PLATE"},
  {itemID=19371,name="Pendant of the Fallen Dragon",quality=4,slot="Neck",dropRate="18.56%"},
  {itemID=19346,name="Dragonfang Blade",quality=4,slot="One-Hand, Dagger",dropRate="9.40%",weaponKey="DAGGER"},
  {itemID=19348,name="Red Dragonscale Protector",quality=4,slot="Shield",dropRate="8.57%",armorKey="SHIELD"}
}}}
bosses[#bosses + 1] = {name="Broodlord Lashlayer",npcID=12017,level="??",lootByMode={["normal"]={
  {itemID=16912,name="Netherwind Boots",quality=4,slot="Classes: Mage",dropRate="17.17%",classes={MAGE=true}},
  {itemID=16919,name="Boots of Transcendence",quality=4,slot="Classes: Priest",dropRate="14.61%",classes={PRIEST=true}},
  {itemID=16927,name="Nemesis Boots",quality=4,slot="Classes: Warlock",dropRate="15.32%",classes={WARLOCK=true}},
  {itemID=16898,name="Stormrage Boots",quality=4,slot="Classes: Druid",dropRate="13.79%",classes={DRUID=true}},
  {itemID=16906,name="Bloodfang Boots",quality=4,slot="Classes: Rogue",dropRate="15.66%",classes={ROGUE=true}},
  {itemID=16941,name="Dragonstalker's Greaves",quality=4,slot="Classes: Hunter",dropRate="17.78%",classes={HUNTER=true}},
  {itemID=16949,name="Greaves of Ten Storms",quality=4,slot="Classes: Shaman",dropRate="5.57%",classes={SHAMAN=true}},
  {itemID=16965,name="Sabatons of Wrath",quality=4,slot="Classes: Warrior",dropRate="16.84%",classes={WARRIOR=true}},
  {itemID=16957,name="Judgement Sabatons",quality=4,slot="Classes: Paladin",dropRate="11.28%",classes={PALADIN=true}},
  {itemID=20383,name="Head of the Broodlord Lashlayer",quality=1,slot="Quest Item",dropRate="100%"},
  {itemID=19342,name="Venomous Totem",quality=4,slot="Trinket, Classes: Rogue",dropRate="15.06%",classes={ROGUE=true}},
  {itemID=19341,name="Lifegiving Gem",quality=4,slot="Trinket, Classes: Warrior",dropRate="14.27%",classes={WARRIOR=true}},
  {itemID=19374,name="Bracers of Arcane Accuracy",quality=4,slot="Wrist, Cloth",dropRate="15.03%",armorKey="CLOTH"},
  {itemID=19373,name="Black Brood Pauldrons",quality=4,slot="Shoulder, Mail",dropRate="17.25%",armorKey="MAIL"},
  {itemID=19351,name="Maladath, Runed Blade of the Black Flight",quality=4,slot="One-Hand, Sword",dropRate="9.62%",weaponKey="SWORD_1H"},
  {itemID=19350,name="Heartstriker",quality=4,slot="Bow",dropRate="8.45%",weaponKey="BOW"}
}}}
bosses[#bosses + 1] = {name="Firemaw",npcID=11983,level="??",lootByMode={["normal"]={
  {itemID=16913,name="Netherwind Gloves",quality=4,slot="Classes: Mage",dropRate="7.37%",classes={MAGE=true}},
  {itemID=16920,name="Handguards of Transcendence",quality=4,slot="Classes: Priest",dropRate="6.01%",classes={PRIEST=true}},
  {itemID=16928,name="Nemesis Gloves",quality=4,slot="Classes: Warlock",dropRate="5.28%",classes={WARLOCK=true}},
  {itemID=16907,name="Bloodfang Gloves",quality=4,slot="Classes: Rogue",dropRate="6.84%",classes={ROGUE=true}},
  {itemID=16940,name="Dragonstalker's Gauntlets",quality=4,slot="Classes: Hunter",dropRate="6.13%",classes={HUNTER=true}},
  {itemID=16899,name="Stormrage Handguards",quality=4,slot="Classes: Druid",dropRate="5.34%",classes={DRUID=true}},
  {itemID=16948,name="Gauntlets of Ten Storms",quality=4,slot="Classes: Shaman",dropRate="2.13%",classes={SHAMAN=true}},
  {itemID=16964,name="Gauntlets of Wrath",quality=4,slot="Classes: Warrior",dropRate="5.93%",classes={WARRIOR=true}},
  {itemID=16956,name="Judgement Gauntlets",quality=4,slot="Classes: Paladin",dropRate="3.58%",classes={PALADIN=true}},
  {itemID=19365,name="Claw of the Black Drake",quality=4,slot="Main Hand, Fist Weapon",dropRate="15.97%",weaponKey="FIST"},
  {itemID=19355,name="Shadow Wing Focus Staff",quality=4,slot="Staff",dropRate="3.70%",weaponKey="STAFF"},
  {itemID=19353,name="Drake Talon Cleaver",quality=4,slot="Two-Hand, Axe",dropRate="3.18%",weaponKey="AXE_2H"},
  {itemID=19343,name="Scrolls of Blinding Light",quality=4,slot="Trinket, Classes: Paladin",dropRate="9.17%",classes={PALADIN=true}},
  {itemID=19344,name="Natural Alignment Crystal",quality=4,slot="Trinket, Classes: Shaman",dropRate="4.03%",classes={SHAMAN=true}},
  {itemID=19398,name="Cloak of Firemaw",quality=4,slot="Back",dropRate="15.39%",equipLoc="INVTYPE_CLOAK"},
  {itemID=19400,name="Firemaw's Clutch",quality=4,slot="Waist, Cloth",dropRate="14.75%",armorKey="CLOTH"},
  {itemID=19399,name="Black Ash Robe",quality=4,slot="Chest, Cloth",dropRate="15.00%",armorKey="CLOTH"},
  {itemID=19396,name="Taut Dragonhide Belt",quality=4,slot="Waist, Leather",dropRate="5.44%",armorKey="LEATHER"},
  {itemID=19401,name="Primalist's Linked Legguards",quality=4,slot="Legs, Mail",dropRate="5.37%",armorKey="MAIL"},
  {itemID=19394,name="Drake Talon Pauldrons",quality=4,slot="Shoulder, Plate",dropRate="6.76%",armorKey="PLATE"},
  {itemID=19402,name="Legguards of the Fallen Crusader",quality=4,slot="Legs, Plate",dropRate="9.50%",armorKey="PLATE"},
  {itemID=19397,name="Ring of Blackrock",quality=4,slot="Ring",dropRate="5.98%"},
  {itemID=19395,name="Rejuvenating Gem",quality=4,slot="Trinket",dropRate="5.30%"}
}}}
bosses[#bosses + 1] = {name="Ebonroc",npcID=14601,level="??",lootByMode={["normal"]={
  {itemID=16913,name="Netherwind Gloves",quality=4,slot="Classes: Mage",dropRate="6.44%",classes={MAGE=true}},
  {itemID=16920,name="Handguards of Transcendence",quality=4,slot="Classes: Priest",dropRate="6.59%",classes={PRIEST=true}},
  {itemID=16928,name="Nemesis Gloves",quality=4,slot="Classes: Warlock",dropRate="7.15%",classes={WARLOCK=true}},
  {itemID=16907,name="Bloodfang Gloves",quality=4,slot="Classes: Rogue",dropRate="7.07%",classes={ROGUE=true}},
  {itemID=16940,name="Dragonstalker's Gauntlets",quality=4,slot="Classes: Hunter",dropRate="6.91%",classes={HUNTER=true}},
  {itemID=16899,name="Stormrage Handguards",quality=4,slot="Classes: Druid",dropRate="6.32%",classes={DRUID=true}},
  {itemID=16948,name="Gauntlets of Ten Storms",quality=4,slot="Classes: Shaman",dropRate="1.93%",classes={SHAMAN=true}},
  {itemID=16964,name="Gauntlets of Wrath",quality=4,slot="Classes: Warrior",dropRate="6.19%",classes={WARRIOR=true}},
  {itemID=16956,name="Judgement Gauntlets",quality=4,slot="Classes: Paladin",dropRate="4.45%",classes={PALADIN=true}},
  {itemID=19345,name="Aegis of Preservation",quality=4,slot="Trinket, Classes: Priest",dropRate="16.47%",classes={PRIEST=true}},
  {itemID=19407,name="Ebony Flame Gloves",quality=4,slot="Hands, Cloth",dropRate="16.59%",armorKey="CLOTH"},
  {itemID=19405,name="Malfurion's Blessed Bulwark",quality=4,slot="Chest, Leather",dropRate="17.03%",armorKey="LEATHER"},
  {itemID=19396,name="Taut Dragonhide Belt",quality=4,slot="Waist, Leather",dropRate="5.99%",armorKey="LEATHER"},
  {itemID=19394,name="Drake Talon Pauldrons",quality=4,slot="Shoulder, Plate",dropRate="5.68%",armorKey="PLATE"},
  {itemID=19403,name="Band of Forced Concentration",quality=4,slot="Ring",dropRate="14.63%"},
  {itemID=19397,name="Ring of Blackrock",quality=4,slot="Ring",dropRate="5.99%"},
  {itemID=19406,name="Drake Fang Talisman",quality=4,slot="Trinket",dropRate="17.41%"},
  {itemID=19395,name="Rejuvenating Gem",quality=4,slot="Trinket",dropRate="5.62%"},
  {itemID=19353,name="Drake Talon Cleaver",quality=4,slot="Two-Hand, Axe",dropRate="3.60%",weaponKey="AXE_2H"},
  {itemID=19355,name="Shadow Wing Focus Staff",quality=4,slot="Staff",dropRate="2.77%",weaponKey="STAFF"},
  {itemID=19368,name="Dragonbreath Hand Cannon",quality=4,slot="Gun",dropRate="8.58%",weaponKey="GUN"}
}}}
bosses[#bosses + 1] = {name="Flamegor",npcID=11981,level="??",lootByMode={["normal"]={
  {itemID=16913,name="Netherwind Gloves",quality=4,slot="Classes: Mage",dropRate="6.91%",classes={MAGE=true}},
  {itemID=16920,name="Handguards of Transcendence",quality=4,slot="Classes: Priest",dropRate="6.47%",classes={PRIEST=true}},
  {itemID=16928,name="Nemesis Gloves",quality=4,slot="Classes: Warlock",dropRate="6.65%",classes={WARLOCK=true}},
  {itemID=16907,name="Bloodfang Gloves",quality=4,slot="Classes: Rogue",dropRate="6.41%",classes={ROGUE=true}},
  {itemID=16940,name="Dragonstalker's Gauntlets",quality=4,slot="Classes: Hunter",dropRate="6.73%",classes={HUNTER=true}},
  {itemID=16899,name="Stormrage Handguards",quality=4,slot="Classes: Druid",dropRate="5.66%",classes={DRUID=true}},
  {itemID=16948,name="Gauntlets of Ten Storms",quality=4,slot="Classes: Shaman",dropRate="2.72%",classes={SHAMAN=true}},
  {itemID=16964,name="Gauntlets of Wrath",quality=4,slot="Classes: Warrior",dropRate="6.63%",classes={WARRIOR=true}},
  {itemID=16956,name="Judgement Gauntlets",quality=4,slot="Classes: Paladin",dropRate="3.64%",classes={PALADIN=true}},
  {itemID=19430,name="Shroud of Pure Thought",quality=4,slot="Back",dropRate="17.50%",equipLoc="INVTYPE_CLOAK"},
  {itemID=19396,name="Taut Dragonhide Belt",quality=4,slot="Waist, Leather",dropRate="6.41%",armorKey="LEATHER"},
  {itemID=19433,name="Emberweave Leggings",quality=4,slot="Legs, Mail",dropRate="18.73%",armorKey="MAIL"},
  {itemID=19394,name="Drake Talon Pauldrons",quality=4,slot="Shoulder, Plate",dropRate="5.95%",armorKey="PLATE"},
  {itemID=19397,name="Ring of Blackrock",quality=4,slot="Ring",dropRate="6.25%"},
  {itemID=19432,name="Circle of Applied Force",quality=4,slot="Ring",dropRate="18.69%"},
  {itemID=19395,name="Rejuvenating Gem",quality=4,slot="Trinket",dropRate="5.46%"},
  {itemID=19431,name="Styleen's Impeding Scarab",quality=4,slot="Trinket",dropRate="17.02%"},
  {itemID=19353,name="Drake Talon Cleaver",quality=4,slot="Two-Hand, Axe",dropRate="3.79%",weaponKey="AXE_2H"},
  {itemID=19357,name="Herald of Woe",quality=4,slot="Two-Hand, Mace",dropRate="9.07%",weaponKey="MACE_2H"},
  {itemID=19355,name="Shadow Wing Focus Staff",quality=4,slot="Staff",dropRate="2.66%",weaponKey="STAFF"},
  {itemID=19367,name="Dragon's Touch",quality=4,slot="Wand",dropRate="9.06%",weaponKey="WAND"}
}}}
bosses[#bosses + 1] = {name="Chromaggus",npcID=14020,level="??",lootByMode={["normal"]={
  {itemID=16917,name="Netherwind Mantle",quality=4,slot="Classes: Mage",dropRate="18.09%",classes={MAGE=true}},
  {itemID=16924,name="Pauldrons of Transcendence",quality=4,slot="Classes: Priest",dropRate="17.83%",classes={PRIEST=true}},
  {itemID=16932,name="Nemesis Spaulders",quality=4,slot="Classes: Warlock",dropRate="16.26%",classes={WARLOCK=true}},
  {itemID=16937,name="Dragonstalker's Spaulders",quality=4,slot="Classes: Hunter",dropRate="16.20%",classes={HUNTER=true}},
  {itemID=16902,name="Stormrage Pauldrons",quality=4,slot="Classes: Druid",dropRate="14.63%",classes={DRUID=true}},
  {itemID=16832,name="Bloodfang Spaulders",quality=4,slot="Classes: Rogue",dropRate="17.03%",classes={ROGUE=true}},
  {itemID=16945,name="Epaulets of Ten Storms",quality=4,slot="Classes: Shaman",dropRate="6.73%",classes={SHAMAN=true}},
  {itemID=16953,name="Judgement Spaulders",quality=4,slot="Classes: Paladin",dropRate="10.97%",classes={PALADIN=true}},
  {itemID=16961,name="Pauldrons of Wrath",quality=4,slot="Classes: Warrior",dropRate="16.83%",classes={WARRIOR=true}},
  {itemID=19386,name="Elementium Threaded Cloak",quality=4,slot="Back",dropRate="18.93%",equipLoc="INVTYPE_CLOAK"},
  {itemID=19388,name="Angelista's Grasp",quality=4,slot="Waist, Cloth",dropRate="16.86%",armorKey="CLOTH"},
  {itemID=19385,name="Empowered Leggings",quality=4,slot="Legs, Cloth",dropRate="16.27%",armorKey="CLOTH"},
  {itemID=19391,name="Shimmering Geta",quality=4,slot="Feet, Cloth",dropRate="17.46%",armorKey="CLOTH"},
  {itemID=19389,name="Taut Dragonhide Shoulderpads",quality=4,slot="Shoulder, Leather",dropRate="16.89%",armorKey="LEATHER"},
  {itemID=19390,name="Taut Dragonhide Gloves",quality=4,slot="Hands, Leather",dropRate="18.84%",armorKey="LEATHER"},
  {itemID=19393,name="Primalist's Linked Waistguard",quality=4,slot="Waist, Mail",dropRate="6.17%",armorKey="MAIL"},
  {itemID=19392,name="Girdle of the Fallen Crusader",quality=4,slot="Waist, Plate",dropRate="10.97%",armorKey="PLATE"},
  {itemID=19387,name="Chromatic Boots",quality=4,slot="Feet, Plate",dropRate="16.46%",armorKey="PLATE"},
  {itemID=19347,name="Claw of Chromaggus",quality=4,slot="Main Hand, Dagger",dropRate="8.39%",weaponKey="DAGGER"},
  {itemID=19352,name="Chromatically Tempered Sword",quality=4,slot="One-Hand, Sword",dropRate="9.05%",weaponKey="SWORD_1H"},
  {itemID=19349,name="Elementium Reinforced Bulwark",quality=4,slot="Shield",dropRate="8.04%",armorKey="SHIELD"},
  {itemID=19361,name="Ashjre'thul, Crossbow of Smiting",quality=4,slot="Crossbow",dropRate="7.51%",weaponKey="CROSSBOW"}
}}}
bosses[#bosses + 1] = {name="Nefarian",npcID=11583,level="??",lootByMode={["normal"]={
  {itemID=16914,name="Netherwind Crown",quality=4,slot="Classes: Mage",dropRate="14.09%",classes={MAGE=true}},
  {itemID=16916,name="Netherwind Robes",quality=4,slot="Classes: Mage",dropRate="14.03%",classes={MAGE=true}},
  {itemID=16929,name="Nemesis Skullcap",quality=4,slot="Classes: Warlock",dropRate="13.54%",classes={WARLOCK=true}},
  {itemID=16931,name="Nemesis Robes",quality=4,slot="Classes: Warlock",dropRate="12.46%",classes={WARLOCK=true}},
  {itemID=16921,name="Halo of Transcendence",quality=4,slot="Classes: Priest",dropRate="13.39%",classes={PRIEST=true}},
  {itemID=16923,name="Robes of Transcendence",quality=4,slot="Classes: Priest",dropRate="14.83%",classes={PRIEST=true}},
  {itemID=16908,name="Bloodfang Hood",quality=4,slot="Classes: Rogue",dropRate="13.21%",classes={ROGUE=true}},
  {itemID=16905,name="Bloodfang Chestpiece",quality=4,slot="Classes: Rogue",dropRate="14.21%",classes={ROGUE=true}},
  {itemID=16900,name="Stormrage Cover",quality=4,slot="Classes: Druid",dropRate="13.08%",classes={DRUID=true}},
  {itemID=16897,name="Stormrage Chestguard",quality=4,slot="Classes: Druid",dropRate="11.89%",classes={DRUID=true}},
  {itemID=16939,name="Dragonstalker's Helm",quality=4,slot="Classes: Hunter",dropRate="13.91%",classes={HUNTER=true}},
  {itemID=16942,name="Dragonstalker's Breastplate",quality=4,slot="Classes: Hunter",dropRate="13.30%",classes={HUNTER=true}},
  {itemID=16947,name="Helmet of Ten Storms",quality=4,slot="Classes: Shaman",dropRate="4.86%",classes={SHAMAN=true}},
  {itemID=16950,name="Breastplate of Ten Storms",quality=4,slot="Classes: Shaman",dropRate="5.65%",classes={SHAMAN=true}},
  {itemID=16963,name="Helm of Wrath",quality=4,slot="Classes: Warrior",dropRate="13.65%",classes={WARRIOR=true}},
  {itemID=16966,name="Breastplate of Wrath",quality=4,slot="Classes: Warrior",dropRate="15.06%",classes={WARRIOR=true}},
  {itemID=16955,name="Judgement Crown",quality=4,slot="Classes: Paladin",dropRate="8.64%",classes={PALADIN=true}},
  {itemID=16958,name="Judgement Breastplate",quality=4,slot="Classes: Paladin",dropRate="9.24%",classes={PALADIN=true}},
  {itemID=19378,name="Cloak of the Brood Lord",quality=4,slot="Back",dropRate="14.95%",equipLoc="INVTYPE_CLOAK"},
  {itemID=19375,name="Mish'undare, Circlet of the Mind Flayer",quality=4,slot="Head, Cloth",dropRate="14.80%",armorKey="CLOTH"},
  {itemID=19381,name="Boots of the Shadow Flame",quality=4,slot="Feet, Leather",dropRate="15.70%",armorKey="LEATHER"},
  {itemID=19380,name="Therazane's Link",quality=4,slot="Waist, Mail",dropRate="16.82%",armorKey="MAIL"},
  {itemID=19377,name="Prestor's Talisman of Connivery",quality=4,slot="Neck",dropRate="14.33%"},
  {itemID=19376,name="Archimtiros' Ring of Reckoning",quality=4,slot="Ring",dropRate="13.93%"},
  {itemID=19382,name="Pure Elementium Band",quality=4,slot="Ring",dropRate="15.15%"},
  {itemID=19379,name="Neltharion's Tear",quality=4,slot="Trinket",dropRate="14.26%"},
  {itemID=19364,name="Ashkandi, Greatsword of the Brotherhood",quality=4,slot="Two-Hand, Sword",dropRate="7.21%",weaponKey="SWORD_2H"},
  {itemID=19363,name="Crul'shorukh, Edge of Chaos",quality=4,slot="One-Hand, Axe",dropRate="7.00%",weaponKey="AXE_1H"},
  {itemID=19360,name="Lok'amir il Romathis",quality=4,slot="Main Hand, Mace",dropRate="6.98%",weaponKey="MACE_1H"},
  {itemID=19356,name="Staff of the Shadow Flame",quality=4,slot="Staff",dropRate="7.27%",weaponKey="STAFF"},
  {itemID=19003,name="Head of Nefarian",quality=4,slot="This Item Begins a Quest",dropRate="100%"},
  {itemID=19383,name="Master Dragonslayer's Medallion",quality=4,slot="Quest Reward: Neck"},
  {itemID=19384,name="Master Dragonslayer's Ring",quality=4,slot="Quest Reward: Ring"},
  {itemID=19366,name="Master Dragonslayer's Orb",quality=4,slot="Quest Reward: Held in Off-Hand"},
  {itemID=21138,name="Red Scepter Shard",quality=1,slot="Quest Item",dropRate="100%"}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=19436,name="Cloak of Draconic Might",quality=4,slot="Back",dropRate="2.53%",equipLoc="INVTYPE_CLOAK"},
  {itemID=19437,name="Boots of Pure Thought",quality=4,slot="Feet, Cloth",dropRate="2.33%",armorKey="CLOTH"},
  {itemID=19438,name="Ringo's Blizzard Boots",quality=4,slot="Feet, Cloth",dropRate="4.42%",armorKey="CLOTH"},
  {itemID=19439,name="Interlaced Shadow Jerkin",quality=4,slot="Chest, Leather",dropRate="4.62%",armorKey="LEATHER"},
  {itemID=19434,name="Band of Dark Dominion",quality=4,slot="Ring",dropRate="1.57%"},
  {itemID=19362,name="Doom's Edge",quality=4,slot="One-Hand, Axe",dropRate="1.67%",weaponKey="AXE_1H"},
  {itemID=19354,name="Draconic Avenger",quality=4,slot="Two-Hand, Axe",dropRate="5.96%",weaponKey="AXE_2H"},
  {itemID=19358,name="Draconic Maul",quality=4,slot="Two-Hand, Mace",dropRate="2.30%",weaponKey="MACE_2H"},
  {itemID=19435,name="Essence Gatherer",quality=4,slot="Wand",dropRate="1.61%",weaponKey="WAND"},
  {itemID=18562,name="Elementium Ore",quality=4,slot="Reagent",dropRate="4.75%"},
  {itemID=21109,name="Draconic for Dummies",quality=1,slot="Quest Item"}
}}}
D.companion["blackwing_lair"] = {location="Blackrock Mountain", bosses=bosses}
end)()
;(function()
local bosses = {}
bosses[#bosses + 1] = {name="The Prophet Skeram",npcID=15263,level="??",lootByMode={["normal"]={
  {itemID=21701,name="Cloak of Concentrated Hatred",quality=4,slot="Back",dropRate="11.81%",equipLoc="INVTYPE_CLOAK"},
  {itemID=21708,name="Beetle Scaled Wristguards",quality=4,slot="Wrist, Leather",dropRate="12.85%",armorKey="LEATHER"},
  {itemID=21698,name="Leggings of Immersion",quality=4,slot="Legs, Leather",dropRate=" 10.99%",armorKey="LEATHER"},
  {itemID=21699,name="Barrage Shoulders",quality=4,slot="Shoulder, Mail",dropRate="11.50%",armorKey="MAIL"},
  {itemID=21705,name="Boots of the Fallen Prophet",quality=4,slot="Feet, Mail",dropRate="3.33%",armorKey="MAIL"},
  {itemID=21814,name="Breastplate of Annihilation",quality=4,slot="Chest, Plate",dropRate="11.01%",armorKey="PLATE"},
  {itemID=21704,name="Boots of the Redeemed Prophecy",quality=4,slot="Feet, Plate",dropRate="7.75%",armorKey="PLATE"},
  {itemID=21706,name="Boots of the Unwavering Will",quality=4,slot="Feet, Plate",dropRate="12.23%",armorKey="PLATE"},
  {itemID=21702,name="Amulet of Foul Warding",quality=4,slot="Neck",dropRate="12.20%"},
  {itemID=21700,name="Pendant of the Qiraji Guardian",quality=4,slot="Neck",dropRate="11.57%"},
  {itemID=21707,name="Ring of Swarming Thought",quality=4,slot="Ring",dropRate="12.57%"},
  {itemID=21703,name="Hammer of Ji'zhi",quality=4,slot="Two-Hand, Mace",dropRate="7.14%",weaponKey="MACE_2H"},
  {itemID=21128,name="Staff of the Qiraji Prophets",quality=4,slot="Staff",dropRate=" 6.32%",weaponKey="STAFF"},
  {itemID=21237,name="Imperial Qiraji Regalia",quality=4,slot="Quest Item",dropRate="1.74%"},
  {itemID=21273,name="Blessed Qiraji Acolyte Staff",quality=4,slot="Quest Reward, Staff",weaponKey="STAFF"},
  {itemID=21275,name="Blessed Qiraji Augur Staff",quality=4,slot="Quest Reward, Staff",weaponKey="STAFF"},
  {itemID=21268,name="Blessed Qiraji War Hammer",quality=4,slot="Quest Reward, One-Hand, Mace",weaponKey="MACE_1H"},
  {itemID=21232,name="Imperial Qiraji Armaments",quality=4,slot="Quest Item",dropRate="1.32%"},
  {itemID=21242,name="Blessed Qiraji War Axe",quality=4,slot="Quest Reward, One-Hand, Axe",weaponKey="AXE_1H"},
  {itemID=21272,name="Blessed Qiraji Musket",quality=4,slot="Quest Reward, Gun",weaponKey="GUN"},
  {itemID=21244,name="Blessed Qiraji Pugio",quality=4,slot="Quest Reward, One-Hand, Dagger",weaponKey="DAGGER"},
  {itemID=21269,name="Blessed Qiraji Bulwark",quality=4,slot="Quest Reward, Shield",armorKey="SHIELD"},
  {itemID=22222,name="Plans: Thick Obsidian Breastplate",quality=3,slot="Blacksmithing (300)",dropRate="5.00%"},
  {itemID=22196,name="Thick Obsidian Breastplate",quality=4,slot="Chest, Plate",armorKey="PLATE"}
}}}
bosses[#bosses + 1] = {name="The Bug Family",npcID=15543,level="??",lootByMode={["normal"]={
  {itemID=21697,name="Cape of the Trinity",quality=4,slot="Back Shared",dropRate="14%",equipLoc="INVTYPE_CLOAK"},
  {itemID=21694,name="Ternary Mantle",quality=4,slot="Shoulder, Cloth Shared",dropRate="16%",armorKey="CLOTH"},
  {itemID=21696,name="Robes of the Triumvirate",quality=4,slot="Chest, Cloth Shared",dropRate="13%",armorKey="CLOTH"},
  {itemID=21693,name="Guise of the Devourer",quality=4,slot="Head, Leather Shared",dropRate="16%",armorKey="LEATHER"},
  {itemID=21692,name="Triad Girdle",quality=4,slot="Waist, Plate Shared",dropRate="16%",armorKey="PLATE"},
  {itemID=21695,name="Angelista's Touch",quality=4,slot="Ring Shared",dropRate="14%"},
  {itemID=21237,name="Imperial Qiraji Regalia",quality=4,slot="Quest Item Shared",dropRate="7%"},
  {itemID=21232,name="Imperial Qiraji Armaments",quality=4,slot="Quest Item Shared",dropRate="7%"},
  {itemID=21680,name="Vest of Swift Execution",quality=4,slot="Chest, Leather Lord Kri",dropRate="21%",armorKey="LEATHER"},
  {itemID=21603,name="Wand of Qiraji Nobility",quality=4,slot="Wand Lord Kri",dropRate="25%",weaponKey="WAND"},
  {itemID=21681,name="Ring of the Devoured",quality=4,slot="Ring Lord Kri",dropRate="17%"},
  {itemID=21685,name="Petrified Scarab",quality=4,slot="Trinket Lord Kri",dropRate="21%"},
  {itemID=21689,name="Gloves of Ebru",quality=4,slot="Hands, Leather Vem",dropRate="18%",armorKey="LEATHER"},
  {itemID=21691,name="Ooze-ridden Gauntlets",quality=4,slot="Hands, Plate Vem",dropRate="20%",armorKey="PLATE"},
  {itemID=21688,name="Boots of the Fallen Hero",quality=4,slot="Feet, Plate Vem",dropRate="18%",armorKey="PLATE"},
  {itemID=21690,name="Angelista's Charm",quality=4,slot="Neck Vem",dropRate="20%"},
  {itemID=21686,name="Mantle of Phrenic Power",quality=4,slot="Shoulder, Cloth Princess Yauj",dropRate="13%",armorKey="CLOTH"},
  {itemID=21682,name="Bile-Covered Gauntlets",quality=4,slot="Hands, Leather Princess Yauj",dropRate="19%",armorKey="LEATHER"},
  {itemID=21684,name="Mantle of the Desert's Fury",quality=4,slot="Shoulder, Mail Princess Yauj",dropRate="16%",armorKey="MAIL"},
  {itemID=21683,name="Mantle of the Desert Crusade",quality=4,slot="Shoulder, Plate Princess Yauj",dropRate="14%",armorKey="PLATE"},
  {itemID=21687,name="Ukko's Ring of Darkness",quality=4,slot="Ring Princess Yauj",dropRate="20%"}
}}}
bosses[#bosses + 1] = {name="Battleguard Sartura",npcID=15516,level="??",lootByMode={["normal"]={
  {itemID=21671,name="Robes of the Battleguard",quality=4,slot="Chest, Cloth",dropRate="13.30%",armorKey="CLOTH"},
  {itemID=21676,name="Leggings of the Festering Swarm",quality=4,slot="Legs, Cloth",dropRate="13.02%",armorKey="CLOTH"},
  {itemID=21648,name="Recomposed Boots",quality=4,slot="Feet, Cloth",dropRate="7.64%",armorKey="CLOTH"},
  {itemID=21669,name="Creeping Vine Helm",quality=4,slot="Head, Leather",dropRate="12.33%",armorKey="LEATHER"},
  {itemID=21672,name="Gloves of Enforcement",quality=4,slot="Hands, Leather",dropRate="11.87%",armorKey="LEATHER"},
  {itemID=21675,name="Thick Qirajihide Belt",quality=4,slot="Waist, Leather",dropRate="13.26%",armorKey="LEATHER"},
  {itemID=21668,name="Scaled Leggings of Qiraji Fury",quality=4,slot="Legs, Mail",dropRate="4.03%",armorKey="MAIL"},
  {itemID=21674,name="Gauntlets of Steadfast Determination",quality=4,slot="Hands, Plate",dropRate="11.07%",armorKey="PLATE"},
  {itemID=21667,name="Legplates of Blazing Light",quality=4,slot="Legs, Plate",dropRate="7.44%",armorKey="PLATE"},
  {itemID=21678,name="Necklace of Purity",quality=4,slot="Neck",dropRate="14.21%"},
  {itemID=21670,name="Badge of the Swarmguard",quality=4,slot="Trinket",dropRate="13.22%"},
  {itemID=21666,name="Sartura's Might",quality=4,slot="Held in Off-Hand",dropRate="6.47%"},
  {itemID=21673,name="Silithid Claw",quality=4,slot="Main Hand, Fist Weapon",dropRate="7.16%",weaponKey="FIST"},
  {itemID=21237,name="Imperial Qiraji Regalia",quality=4,slot="Quest Item",dropRate="4.01%"},
  {itemID=21273,name="Blessed Qiraji Acolyte Staff",quality=4,slot="Quest Reward, Staff",weaponKey="STAFF"},
  {itemID=21275,name="Blessed Qiraji Augur Staff",quality=4,slot="Quest Reward, Staff",weaponKey="STAFF"},
  {itemID=21268,name="Blessed Qiraji War Hammer",quality=4,slot="Quest Reward, One-Hand, Mace",weaponKey="MACE_1H"},
  {itemID=21232,name="Imperial Qiraji Armaments",quality=4,slot="Quest Item",dropRate="4.02%"},
  {itemID=21242,name="Blessed Qiraji War Axe",quality=4,slot="Quest Reward, One-Hand, Axe",weaponKey="AXE_1H"},
  {itemID=21272,name="Blessed Qiraji Musket",quality=4,slot="Quest Reward, Gun",weaponKey="GUN"},
  {itemID=21244,name="Blessed Qiraji Pugio",quality=4,slot="Quest Reward, One-Hand, Dagger",weaponKey="DAGGER"},
  {itemID=21269,name="Blessed Qiraji Bulwark",quality=4,slot="Quest Reward, Shield",armorKey="SHIELD"}
}}}
bosses[#bosses + 1] = {name="Fankriss the Unyielding",npcID=15510,level="??",lootByMode={["normal"]={
  {itemID=21627,name="Cloak of Untold Secrets",quality=4,slot="Back",dropRate="12.51%",equipLoc="INVTYPE_CLOAK"},
  {itemID=21663,name="Robes of the Guardian Saint",quality=4,slot="Chest, Cloth",dropRate="12.95%",armorKey="CLOTH"},
  {itemID=21665,name="Mantle of Wicked Revenge",quality=4,slot="Shoulder, Leather",dropRate="13.25%",armorKey="LEATHER"},
  {itemID=21645,name="Hive Tunneler's Boots",quality=4,slot="Feet, Leather",dropRate="14.04%",armorKey="LEATHER"},
  {itemID=21651,name="Scaled Sand Reaver Leggings",quality=4,slot="Legs, Mail",dropRate="12.91%",armorKey="MAIL"},
  {itemID=21639,name="Pauldrons of the Unrelenting",quality=4,slot="Shoulder, Plate",dropRate="14.78%",armorKey="PLATE"},
  {itemID=21652,name="Silithid Carapace Chestguard",quality=4,slot="Chest, Plate",dropRate="10.29%",armorKey="PLATE"},
  {itemID=21647,name="Fetish of the Sand Reaver",quality=4,slot="Trinket",dropRate="13.82%"},
  {itemID=21664,name="Barbed Choker",quality=4,slot="Neck",dropRate="12.63%"},
  {itemID=22402,name="Libram of Grace",quality=4,slot="Relic, Libram",dropRate="4.21%",armorKey="LIBRAM"},
  {itemID=22396,name="Totem of Life",quality=4,slot="Relic, Totem",dropRate="1.69%",armorKey="TOTEM"},
  {itemID=21650,name="Ancient Qiraji Ripper",quality=4,slot="One-Hand, Sword",dropRate=" 7.19%",weaponKey="SWORD_1H"},
  {itemID=21635,name="Barb of the Sand Reaver",quality=4,slot="Polearm",dropRate="6.61%",weaponKey="POLEARM"},
  {itemID=21237,name="Imperial Qiraji Regalia",quality=4,slot="Quest Item",dropRate="4.84%"},
  {itemID=21273,name="Blessed Qiraji Acolyte Staff",quality=4,slot="Quest Reward, Staff",weaponKey="STAFF"},
  {itemID=21275,name="Blessed Qiraji Augur Staff",quality=4,slot="Quest Reward, Staff",weaponKey="STAFF"},
  {itemID=21268,name="Blessed Qiraji War Hammer",quality=4,slot="Quest Reward, One-Hand, Mace",weaponKey="MACE_1H"},
  {itemID=21232,name="Imperial Qiraji Armaments",quality=4,slot="Quest Item",dropRate="4.09%"},
  {itemID=21242,name="Blessed Qiraji War Axe",quality=4,slot="Quest Reward, One-Hand, Axe",weaponKey="AXE_1H"},
  {itemID=21272,name="Blessed Qiraji Musket",quality=4,slot="Quest Reward, Gun",weaponKey="GUN"},
  {itemID=21244,name="Blessed Qiraji Pugio",quality=4,slot="Quest Reward, One-Hand, Dagger",weaponKey="DAGGER"},
  {itemID=21269,name="Blessed Qiraji Bulwark",quality=4,slot="Quest Reward, Shield",armorKey="SHIELD"}
}}}
bosses[#bosses + 1] = {name="Viscidus",npcID=15299,level="??",lootByMode={["normal"]={
  {itemID=21624,name="Gauntlets of Kalimdor",quality=4,slot="Hands, Mail",dropRate="3.90%",armorKey="MAIL"},
  {itemID=21626,name="Slime-coated Leggings",quality=4,slot="Legs, Mail",dropRate="13.66%",armorKey="MAIL"},
  {itemID=21623,name="Gauntlets of the Righteous Champion",quality=4,slot="Hands, Plate",dropRate="5.37%",armorKey="PLATE"},
  {itemID=21677,name="Ring of the Qiraji Fury",quality=4,slot="Ring",dropRate="2.93%"},
  {itemID=21625,name="Scarab Brooch",quality=4,slot="Trinket",dropRate="21.46%"},
  {itemID=22399,name="Idol of Health",quality=4,slot="Relic, Idol",dropRate="7.32%",armorKey="IDOL"},
  {itemID=21622,name="Sharpened Silithid Femur",quality=4,slot="Main Hand, Sword",dropRate="15.12%",weaponKey="SWORD_1H"},
  {itemID=20932,name="Qiraji Bindings of Dominance",quality=4,slot="Classes: Warlock, Mage, Shaman, Druid, Paladin",dropRate="100%",classes={DRUID=true,MAGE=true,PALADIN=true,SHAMAN=true,WARLOCK=true}},
  {itemID=20928,name="Qiraji Bindings of Command",quality=4,slot="Classes: Priest, Rogue, Warrior, Hunter",dropRate="100%",classes={HUNTER=true,PRIEST=true,ROGUE=true,WARRIOR=true}},
  {itemID=21237,name="Imperial Qiraji Regalia",quality=4,slot="Quest Item",dropRate="3.19%"},
  {itemID=21273,name="Blessed Qiraji Acolyte Staff",quality=4,slot="Quest Reward, Staff",weaponKey="STAFF"},
  {itemID=21275,name="Blessed Qiraji Augur Staff",quality=4,slot="Quest Reward, Staff",weaponKey="STAFF"},
  {itemID=21268,name="Blessed Qiraji War Hammer",quality=4,slot="Quest Reward, One-Hand, Mace",weaponKey="MACE_1H"},
  {itemID=21232,name="Imperial Qiraji Armaments",quality=4,slot="Quest Item",dropRate="6.86%"},
  {itemID=21242,name="Blessed Qiraji War Axe",quality=4,slot="Quest Reward, One-Hand, Axe",weaponKey="AXE_1H"},
  {itemID=21272,name="Blessed Qiraji Musket",quality=4,slot="Quest Reward, Gun",weaponKey="GUN"},
  {itemID=21244,name="Blessed Qiraji Pugio",quality=4,slot="Quest Reward, One-Hand, Dagger",weaponKey="DAGGER"},
  {itemID=21269,name="Blessed Qiraji Bulwark",quality=4,slot="Quest Reward, Shield",armorKey="SHIELD"}
}}}
bosses[#bosses + 1] = {name="Princess Huhuran",npcID=15509,level="??",lootByMode={["normal"]={
  {itemID=21619,name="Gloves of the Messiah",quality=4,slot="Hands, Cloth",dropRate="12.01%",armorKey="CLOTH"},
  {itemID=21621,name="Cloak of the Golden Hive",quality=4,slot="Back",dropRate="12.56%",equipLoc="INVTYPE_CLOAK"},
  {itemID=21617,name="Wasphide Gauntlets",quality=4,slot="Hands, Leather",dropRate="11.97%",armorKey="LEATHER"},
  {itemID=21618,name="Hive Defiler Wristguards",quality=4,slot="Wrist, Plate",dropRate="10.34%",armorKey="PLATE"},
  {itemID=21620,name="Ring of the Martyr",quality=4,slot="Ring",dropRate="12.97%"},
  {itemID=21616,name="Huhuran's Stinger",quality=4,slot="Bow",dropRate="5.71%",weaponKey="BOW"},
  {itemID=20932,name="Qiraji Bindings of Dominance",quality=4,slot="Classes: Warlock, Mage, Shaman, Druid, Paladin",dropRate="100%",classes={DRUID=true,MAGE=true,PALADIN=true,SHAMAN=true,WARLOCK=true}},
  {itemID=20928,name="Qiraji Bindings of Command",quality=4,slot="Classes: Priest, Rogue, Warrior, Hunter",dropRate="100%",classes={HUNTER=true,PRIEST=true,ROGUE=true,WARRIOR=true}},
  {itemID=21237,name="Imperial Qiraji Regalia",quality=4,slot="Quest Item",dropRate="4.31%"},
  {itemID=21273,name="Blessed Qiraji Acolyte Staff",quality=4,slot="Quest Reward, Staff",weaponKey="STAFF"},
  {itemID=21275,name="Blessed Qiraji Augur Staff",quality=4,slot="Quest Reward, Staff",weaponKey="STAFF"},
  {itemID=21268,name="Blessed Qiraji War Hammer",quality=4,slot="Quest Reward, One-Hand, Mace",weaponKey="MACE_1H"},
  {itemID=21232,name="Imperial Qiraji Armaments",quality=4,slot="Quest Item",dropRate="4.11%"},
  {itemID=21242,name="Blessed Qiraji War Axe",quality=4,slot="Quest Reward, One-Hand, Axe",weaponKey="AXE_1H"},
  {itemID=21272,name="Blessed Qiraji Musket",quality=4,slot="Quest Reward, Gun",weaponKey="GUN"},
  {itemID=21244,name="Blessed Qiraji Pugio",quality=4,slot="Quest Reward, One-Hand, Dagger",weaponKey="DAGGER"},
  {itemID=21269,name="Blessed Qiraji Bulwark",quality=4,slot="Quest Reward, Shield",armorKey="SHIELD"}
}}}
bosses[#bosses + 1] = {name="The Twin Emperors",npcID=15276,level="??",lootByMode={["normal"]={
  {itemID=20930,name="Vek'lor's Diadem",quality=4,slot="Classes: Shaman, Druid, Rogue, Hunter, Paladin",dropRate="100%",classes={DRUID=true,HUNTER=true,PALADIN=true,ROGUE=true,SHAMAN=true}},
  {itemID=21600,name="Boots of Epiphany",quality=4,slot="Feet, Cloth",dropRate="15.77%",armorKey="CLOTH"},
  {itemID=21602,name="Qiraji Execution Bracers",quality=4,slot="Wrist, Leather",dropRate="15.95%",armorKey="LEATHER"},
  {itemID=21599,name="Vek'lor's Gloves of Devastation",quality=4,slot="Hands, Mail",dropRate="15.77%",armorKey="MAIL"},
  {itemID=21598,name="Royal Qiraji Belt",quality=4,slot="Waist, Plate",dropRate="9.84%",armorKey="PLATE"},
  {itemID=21597,name="Royal Scepter of Vek'lor",quality=4,slot="Held in Off-Hand",dropRate="6.99%"},
  {itemID=21601,name="Ring of Emperor Vek'lor",quality=4,slot="Ring",dropRate="17.27%"},
  {itemID=20735,name="Formula: Enchant Cloak - Subtlety",quality=3,slot="Enchanting (300)",dropRate="6.62%"},
  {itemID=21232,name="Imperial Qiraji Armaments",quality=4,slot="Quest Item",dropRate="6.25%"},
  {itemID=21242,name="Blessed Qiraji War Axe",quality=4,slot="Quest Reward, One-Hand, Axe",weaponKey="AXE_1H"},
  {itemID=21272,name="Blessed Qiraji Musket",quality=4,slot="Quest Reward, Gun",weaponKey="GUN"},
  {itemID=21244,name="Blessed Qiraji Pugio",quality=4,slot="Quest Reward, One-Hand, Dagger",weaponKey="DAGGER"},
  {itemID=21269,name="Blessed Qiraji Bulwark",quality=4,slot="Quest Reward, Shield",armorKey="SHIELD"},
  {itemID=20926,name="Vek'nilash's Circlet",quality=4,slot="Classes: Warlock, Mage, Priest, Warrior",dropRate="100%",classes={MAGE=true,PRIEST=true,WARLOCK=true,WARRIOR=true}},
  {itemID=21604,name="Bracelets of Royal Redemption",quality=4,slot="Wrist, Cloth",dropRate="12.51%",armorKey="CLOTH"},
  {itemID=21605,name="Gloves of the Hidden Temple",quality=4,slot="Hands, Leather",dropRate="15.45%",armorKey="LEATHER"},
  {itemID=21609,name="Regenerating Belt of Vek'nilash",quality=4,slot="Waist, Leather",dropRate="13.35%",armorKey="LEATHER"},
  {itemID=21607,name="Grasp of the Fallen Emperor",quality=4,slot="Waist, Mail",dropRate="2.72%",armorKey="MAIL"},
  {itemID=21606,name="Belt of the Fallen Emperor",quality=4,slot="Waist, Plate",dropRate="12.22%",armorKey="PLATE"},
  {itemID=21679,name="Kalimdor's Revenge",quality=4,slot="Two-Hand, Sword",dropRate="9.25%",weaponKey="SWORD_2H"},
  {itemID=21608,name="Amulet of Vek'nilash",quality=4,slot="Neck",dropRate="14.25%"},
  {itemID=20726,name="Formula: Enchant Gloves - Threat",quality=3,slot="Enchanting (300)",dropRate="6.24%"},
  {itemID=21237,name="Imperial Qiraji Regalia",quality=4,slot="Quest Item",dropRate="5.00%"},
  {itemID=21273,name="Blessed Qiraji Acolyte Staff",quality=4,slot="Quest Reward, Staff",weaponKey="STAFF"},
  {itemID=21275,name="Blessed Qiraji Augur Staff",quality=4,slot="Quest Reward, Staff",weaponKey="STAFF"},
  {itemID=21268,name="Blessed Qiraji War Hammer",quality=4,slot="Quest Reward, One-Hand, Mace",weaponKey="MACE_1H"}
}}}
bosses[#bosses + 1] = {name="Ouro",npcID=15517,level="??",lootByMode={["normal"]={
  {itemID=21615,name="Don Rigoberto's Lost Hat",quality=4,slot="Head, Cloth",dropRate="28.63%",armorKey="CLOTH"},
  {itemID=21611,name="Burrower Bracers",quality=4,slot="Wrist, Cloth",dropRate="24.44%",armorKey="CLOTH"},
  {itemID=23558,name="The Burrower's Shell",quality=4,slot="Trinket",dropRate="2.90%"},
  {itemID=23570,name="Jom Gabbar",quality=4,slot="Trinket",dropRate="2.80%"},
  {itemID=23557,name="Larvae of the Great Worm",quality=4,slot="Gun",dropRate="3.95%",weaponKey="GUN"},
  {itemID=21610,name="Wormscale Blocker",quality=4,slot="Shield",dropRate="16.54%",armorKey="SHIELD"},
  {itemID=20927,name="Ouro's Intact Hide",quality=4,slot="Classes: Mage, Priest, Rogue, Warrior",dropRate="100%",classes={MAGE=true,PRIEST=true,ROGUE=true,WARRIOR=true}},
  {itemID=20931,name="Skin of the Great Sandworm",quality=4,slot="Classes: Warlock, Shaman, Druid, Hunter, Paladin",dropRate="100%",classes={DRUID=true,HUNTER=true,PALADIN=true,SHAMAN=true,WARLOCK=true}},
  {itemID=21237,name="Imperial Qiraji Regalia",quality=4,slot="Quest Item",dropRate="5.20%"},
  {itemID=21273,name="Blessed Qiraji Acolyte Staff",quality=4,slot="Quest Reward Staff",weaponKey="STAFF"},
  {itemID=21275,name="Blessed Qiraji Augur Staff",quality=4,slot="Quest Reward Staff",weaponKey="STAFF"},
  {itemID=21268,name="Blessed Qiraji War Hammer",quality=4,slot="Quest Reward One-Hand, Mace",weaponKey="MACE_1H"},
  {itemID=21232,name="Imperial Qiraji Armaments",quality=4,slot="Quest Item",dropRate="4.10%"},
  {itemID=21242,name="Blessed Qiraji War Axe",quality=4,slot="Quest Reward One-Hand, Axe",weaponKey="AXE_1H"},
  {itemID=21272,name="Blessed Qiraji Musket",quality=4,slot="Quest Reward Gun",weaponKey="GUN"},
  {itemID=21244,name="Blessed Qiraji Pugio",quality=4,slot="Quest Reward One-Hand, Dagger",weaponKey="DAGGER"},
  {itemID=21269,name="Blessed Qiraji Bulwark",quality=4,slot="Quest Reward Shield",armorKey="SHIELD"}
}}}
bosses[#bosses + 1] = {name="C'Thun",npcID=15727,level="??",lootByMode={["normal"]={
  {itemID=21583,name="Cloak of Clarity",quality=4,slot="Back",dropRate="14.45%",equipLoc="INVTYPE_CLOAK"},
  {itemID=22731,name="Cloak of the Devoured",quality=4,slot="Back",dropRate="16.34%",equipLoc="INVTYPE_CLOAK"},
  {itemID=21585,name="Dark Storm Gauntlets",quality=4,slot="Hands, Cloth",dropRate="13.63%",armorKey="CLOTH"},
  {itemID=22730,name="Eyestalk Waist Cord",quality=4,slot="Waist, Cloth",dropRate="10.41%",armorKey="CLOTH"},
  {itemID=21582,name="Grasp of the Old God",quality=4,slot="Waist, Cloth",dropRate="15.04%",armorKey="CLOTH"},
  {itemID=21586,name="Belt of Never-ending Agony",quality=4,slot="Waist, Leather",dropRate="11.24%",armorKey="LEATHER"},
  {itemID=21581,name="Gauntlets of Annihilation",quality=4,slot="Hands, Plate",dropRate="12.04%",armorKey="PLATE"},
  {itemID=22732,name="Mark of C'Thun",quality=4,slot="Neck",dropRate="10.62%"},
  {itemID=21596,name="Ring of the Godslayer",quality=4,slot="Ring",dropRate="11.83%"},
  {itemID=21579,name="Vanquished Tentacle of C'Thun",quality=4,slot="Trinket",dropRate="12.18%"},
  {itemID=21126,name="Death's Sting",quality=4,slot="One-Hand, Dagger",dropRate="6.84%",weaponKey="DAGGER"},
  {itemID=21134,name="Dark Edge of Insanity",quality=4,slot="Two-Hand, Axe",dropRate="5.93%",weaponKey="AXE_2H"},
  {itemID=21839,name="Scepter of the False Prophet",quality=4,slot="Main Hand, Mace",dropRate="4.75%",weaponKey="MACE_1H"},
  {itemID=20933,name="Husk of the Old God",quality=4,slot="Classes: Warlock, Mage, Druid, Priest",dropRate="100%",classes={DRUID=true,MAGE=true,PRIEST=true,WARLOCK=true}},
  {itemID=20929,name="Carapace of the Old God",quality=4,slot="Classes: Shaman, Rogue, Warrior, Hunter, Paladin",dropRate="100%",classes={HUNTER=true,PALADIN=true,ROGUE=true,SHAMAN=true,WARRIOR=true}},
  {itemID=21221,name="Eye of C'Thun",quality=4,slot="This Item Begins a Quest",dropRate="100%"},
  {itemID=21710,name="Cloak of the Fallen God",quality=4,slot="Quest Reward: Back",equipLoc="INVTYPE_CLOAK"},
  {itemID=21712,name="Amulet of the Fallen God",quality=4,slot="Quest Reward: Neck"},
  {itemID=21709,name="Ring of the Fallen God",quality=4,slot="Quest Reward: Ring"},
  {itemID=22734,name="Base of Atiesh",quality=1,slot="Quest Item"},
  {itemID=22632,name="Atiesh, Greatstaff of the Guardian",quality=5,slot="Quest Reward, Classes: Druid",classes={DRUID=true}},
  {itemID=22589,name="Atiesh, Greatstaff of the Guardian",quality=5,slot="Quest Reward, Classes: Mage",classes={MAGE=true}},
  {itemID=22631,name="Atiesh, Greatstaff of the Guardian",quality=5,slot="Quest Reward, Classes: Priest",classes={PRIEST=true}},
  {itemID=22630,name="Atiesh, Greatstaff of the Guardian",quality=5,slot="Quest Reward, Classes: Warlock",classes={WARLOCK=true}}
}}}
bosses[#bosses + 1] = {name="Trash Mobs",trash=true,lootByMode={["normal"]={
  {itemID=21838,name="Garb of Royal Ascension",quality=4,slot="Chest, Cloth",dropRate="0.20%",armorKey="CLOTH"},
  {itemID=21888,name="Gloves of the Immortal",quality=4,slot="Hands, Cloth",dropRate="0.16%",armorKey="CLOTH"},
  {itemID=21889,name="Gloves of the Redeemed Prophecy",quality=4,slot="Hands, Plate Classes: Paladin",dropRate="0.39%",armorKey="PLATE",classes={PALADIN=true}},
  {itemID=21836,name="Ritssyn's Ring of Chaos",quality=4,slot="Ring",dropRate="0.18%"},
  {itemID=21891,name="Shard of the Fallen Star",quality=4,slot="Trinket",dropRate="0.59%"},
  {itemID=21856,name="Neretzek, The Blood Drinker",quality=4,slot="Two-Hand, Axe",dropRate="0.20%",weaponKey="AXE_2H"},
  {itemID=21837,name="Anubisath Warhammer",quality=4,slot="One-Hand, Mace",dropRate="0.21%",weaponKey="MACE_1H"},
  {itemID=22202,name="Small Obsidian Shard",quality=1,slot="Reagent"},
  {itemID=22203,name="Large Obsidian Shard",quality=1,slot="Reagent"},
  {itemID=21218,name="Blue Qiraji Resonating Crystal",quality=3,slot="Mount",dropRate="10.64%"},
  {itemID=21324,name="Yellow Qiraji Resonating Crystal",quality=3,slot="Mount",dropRate="12.15%"},
  {itemID=21323,name="Green Qiraji Resonating Crystal",quality=3,slot="Mount",dropRate="11.62%"},
  {itemID=21321,name="Red Qiraji Resonating Crystal",quality=3,slot="Mount",dropRate="1.39%"},
  {itemID=20876,name="Idol of Death",quality=3,slot="Token",dropRate="0.26%"},
  {itemID=20879,name="Idol of Life",quality=3,slot="Token",dropRate="0.29%"},
  {itemID=20875,name="Idol of Night",quality=3,slot="Token",dropRate="0.29%"},
  {itemID=20878,name="Idol of Rebirth",quality=3,slot="Token",dropRate="0.28%"},
  {itemID=20881,name="Idol of Strife",quality=3,slot="Token",dropRate="0.21%"},
  {itemID=20877,name="Idol of the Sage",quality=3,slot="Token",dropRate="0.33%"},
  {itemID=20874,name="Idol of the Sun",quality=3,slot="Token",dropRate="0.21%"},
  {itemID=20882,name="Idol of War",quality=3,slot="Token",dropRate="0.30%"},
  {itemID=21230,name="Ancient Qiraji Artifact",quality=1,slot="This Item Begins a Quest"},
  {itemID=21762,name="Greater Scarab Coffer Key",quality=1,slot="Key",dropRate="7.03%"},
  {itemID=20864,name="Bone Scarab",quality=2,slot="Token",dropRate="0.84%"},
  {itemID=20861,name="Bronze Scarab",quality=2,slot="Token",dropRate="0.88%"},
  {itemID=20863,name="Clay Scarab",quality=2,slot="Token",dropRate="0.95%"},
  {itemID=20862,name="Crystal Scarab",quality=2,slot="Token",dropRate="0.99%"},
  {itemID=20859,name="Gold Scarab",quality=2,slot="Token",dropRate="0.96%"},
  {itemID=20865,name="Ivory Scarab",quality=2,slot="Token",dropRate="0.93%"},
  {itemID=20860,name="Silver Scarab",quality=2,slot="Token",dropRate="1.82%"},
  {itemID=20858,name="Stone Scarab",quality=2,slot="Token",dropRate="0.86%"}
}}}
D.companion["temple_of_ahn_qiraj"] = {location="Silithus", bosses=bosses}
end)()
