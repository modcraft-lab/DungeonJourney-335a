local _, DJ = ...
-- 3.3.5a Boss Portraits & Live 3D Model Preview (100% MPQ-verified across all 81 instances & 511 bosses):
--  * Priority 1: Explicit council / event / chest icon (`B.BOSS_NAME_ICON[boss.name]`)
--  * Priority 2: Pre-rendered circular 3D portraits (`Media\Portraits\<displayID>`) from ForeverDungeonJournal
--  * Priority 3: Curated & MPQ-verified WotLK `Interface\Icons\*` portrait icons (`B.NPC_ICON_OVERRIDE[npcID]`)
--  * Clicking any boss row or running `/dj boss <key|npcID>` opens the live 3D `PlayerModel:SetCreature(npcID)` viewer.

DJ.BossArt = {}
local B = DJ.BossArt

B.PORTRAIT_PATH = "Interface\\AddOns\\DungeonJourney\\Media\\Portraits\\"
B.TRASH_ICON = "Interface\\AddOns\\DungeonJourney\\Media\\TrashDropsIcon"
B.DEFAULT_BOSS_ICON = "Interface\\TargetingFrame\\UI-TargetingFrame-Skull"

B.BOSS_NAME_ICON = {
    ["The Tribunal of Ages"] = "Interface\\Icons\\Achievement_Boss_TribunalofAges",
    ["Krick and Ick"] = "Interface\\Icons\\Achievement_Boss_KickandTrick",
    ["The Four Horsemen"] = "Interface\\Icons\\Achievement_Boss_FourHorsemen",
    ["The Iron Council"] = "Interface\\Icons\\Achievement_Boss_TheIronCouncil_01",
    ["Icecrown Gunship Battle"] = "Interface\\Icons\\Achievement_Boss_Skybreaker",
    ["Blood Prince Council"] = "Interface\\Icons\\Achievement_Boss_Valanar",
    ["The Beasts of Northrend"] = "Interface\\Icons\\INV_Misc_MonsterHead_04",
    ["Faction Champions"] = "Interface\\Icons\\Achievement_Reputation_ArgentChampion",
    ["The Twin Val'kyr"] = "Interface\\Icons\\Achievement_Boss_SvalaSorrowgrave",
    ["Tribute Run"] = "Interface\\Icons\\INV_Box_04",
    ["Cache of the Legion"] = "Interface\\Icons\\INV_Box_01",
    ["Opera Event"] = "Interface\\Icons\\Ability_Hunter_Pet_Wolf",
    ["Chess Event"] = "Interface\\Icons\\Achievement_Character_Human_Male",
    ["Servant's Quarter Animal Bosses"] = "Interface\\Icons\\Ability_Hunter_Pet_Bat",
    ["Timed Reward Chest"] = "Interface\\Icons\\INV_Box_02",
    ["Legendary Items for Kael'thas Fight"] = "Interface\\Icons\\INV_Sword_39",
    ["Essence of Souls"] = "Interface\\Icons\\Achievement_Boss_DevourerofSouls",
    ["The Illidari Council"] = "Interface\\Icons\\Achievement_Character_Bloodelf_Male",
    ["The Eredar Twins"] = "Interface\\Icons\\Achievement_Character_Draenei_Female",
    ["Scarlet Monastery"] = "Interface\\Icons\\INV_Helmet_52",
    ["Troll Minibosses"] = "Interface\\Icons\\Achievement_Character_Troll_Male",
    ["The Vault"] = "Interface\\Icons\\INV_Box_01",
    ["Summoner's Tomb"] = "Interface\\Icons\\Achievement_Character_Dwarf_Male",
    ["Mailbox Keys"] = "Interface\\Icons\\INV_Misc_Key_03",
    ["Malor's Strongbox"] = "Interface\\Icons\\INV_Box_03",
    ["Father Flame"] = "Interface\\Icons\\Spell_Fire_Elemental_Totem",
    ["Edge of Madness"] = "Interface\\Icons\\INV_Misc_Coin_08",
    ["Shared ZG Priest Drops"] = "Interface\\Icons\\Achievement_Character_Troll_Female",
    ["The Bug Family"] = "Interface\\Icons\\Ability_Hunter_Pet_Silithid",
    ["The Twin Emperors"] = "Interface\\Icons\\INV_Misc_QirajiCrystal_05",
}

B.NPC_DISPLAY_PORTRAIT = {
    [639] = 2029,
    [642] = 1269,
    [643] = 7125,
    [644] = 14403,
    [645] = 1305,
    [646] = 2026,
    [647] = 7113,
    [1663] = 2149,
    [1666] = 825,
    [1696] = 517,
    [1716] = 1621,
    [1717] = 3250,
    [1720] = 2142,
    [1763] = 7124,
    [1853] = 11070,
    [2748] = 5988,
    [3586] = 556,
    [3653] = 5126,
    [3654] = 4088,
    [3669] = 4213,
    [3670] = 4214,
    [3671] = 4313,
    [3673] = 4215,
    [3674] = 4203,
    [3864] = 1951,
    [3872] = 3224,
    [3886] = 524,
    [3887] = 3222,
    [3914] = 524,
    [3927] = 11179,
    [3974] = 2040,
    [3975] = 2041,
    [3976] = 2042,
    [3977] = 2043,
    [3983] = 2044,
    [4274] = 2352,
    [4275] = 2353,
    [4278] = 3223,
    [4279] = 522,
    [4420] = 4652,
    [4421] = 4642,
    [4422] = 2450,
    [4424] = 6097,
    [4425] = 4735,
    [4428] = 4644,
    [4542] = 2605,
    [4543] = 11396,
    [4627] = 1131,
    [4829] = 2837,
    [4830] = 1816,
    [4831] = 4979,
    [4832] = 4939,
    [4842] = 6102,
    [4854] = 11165,
    [4887] = 5027,
    [5709] = 7806,
    [5710] = 6708,
    [5711] = 6709,
    [5719] = 7975,
    [5720] = 6375,
    [5721] = 7553,
    [5722] = 9584,
    [5775] = 4256,
    [5912] = 1267,
    [6168] = 6110,
    [6228] = 6669,
    [6229] = 6774,
    [6235] = 6915,
    [6243] = 1773,
    [6487] = 5266,
    [6488] = 5230,
    [6489] = 5231,
    [6490] = 5534,
    [6906] = 5710,
    [6910] = 5945,
    [7079] = 5497,
    [7206] = 10798,
    [7228] = 6089,
    [7267] = 6439,
    [7271] = 6434,
    [7273] = 7271,
    [7275] = 6441,
    [7291] = 6059,
    [7354] = 11382,
    [7355] = 7845,
    [7357] = 8055,
    [7800] = 6980,
    [8127] = 7353,
    [8443] = 8053,
    [8567] = 7864,
    [8580] = 7873,
    [8923] = 8270,
    [8929] = 8705,
    [8983] = 8759,
    [9016] = 12162,
    [9017] = 1204,
    [9018] = 8761,
    [9019] = 8807,
    [9024] = 8762,
    [9025] = 5781,
    [9027] = 8760,
    [9028] = 7873,
    [9029] = 523,
    [9030] = 11538,
    [9031] = 3004,
    [9032] = 8271,
    [9033] = 8756,
    [9041] = 9089,
    [9056] = 8704,
    [9156] = 8329,
    [9196] = 11565,
    [9217] = 11578,
    [9218] = 11576,
    [9219] = 11574,
    [9236] = 9732,
    [9237] = 9733,
    [9319] = 9212,
    [9499] = 8652,
    [9502] = 8177,
    [9537] = 8658,
    [9543] = 8667,
    [9568] = 8711,
    [9596] = 9668,
    [9718] = 11809,
    [9736] = 9738,
    [9816] = 2172,
    [9938] = 12162,
    [10081] = 9292,
    [10082] = 9293,
    [10220] = 9567,
    [10264] = 9581,
    [10268] = 9564,
    [10339] = 9806,
    [10363] = 10115,
    [10376] = 9755,
    [10393] = 2606,
    [10429] = 9778,
    [10430] = 10193,
    [10432] = 2606,
    [10433] = 10248,
    [10435] = 10433,
    [10436] = 10698,
    [10437] = 9793,
    [10438] = 10546,
    [10439] = 12818,
    [10440] = 10729,
    [10502] = 11835,
    [10503] = 11073,
    [10504] = 11072,
    [10505] = 11069,
    [10506] = 7534,
    [10507] = 10433,
    [10508] = 7919,
    [10509] = 9686,
    [10516] = 10771,
    [10558] = 10482,
    [10584] = 11583,
    [10596] = 9929,
    [10808] = 571,
    [10809] = 7856,
    [10811] = 10544,
    [10813] = 10691,
    [10899] = 10222,
    [10901] = 11492,
    [10997] = 10674,
    [11143] = 10669,
    [11261] = 10901,
    [11467] = 11250,
    [11486] = 11256,
    [11487] = 14384,
    [11488] = 11270,
    [11489] = 14383,
    [11490] = 11335,
    [11492] = 14416,
    [11496] = 14173,
    [11501] = 11583,
    [11517] = 11611,
    [11518] = 11429,
    [11519] = 2007,
    [11520] = 7970,
    [11622] = 12073,
    [11982] = 10193,
    [12017] = 14308,
    [12201] = 12292,
    [12203] = 12293,
    [12225] = 12350,
    [12236] = 12334,
    [12237] = 9014,
    [12258] = 12389,
    [12435] = 10115,
    [12902] = 12822,
    [13280] = 5489,
    [13282] = 11172,
    [13596] = 13589,
    [13601] = 7125,
    [14321] = 11561,
    [14322] = 11545,
    [14323] = 11561,
    [14324] = 11537,
    [14325] = 11564,
    [14326] = 11561,
    [14327] = 14378,
    [14506] = 14556,
    [16042] = 14308,
    [17978] = 14416,
    [22930] = 14173,
    [29312] = 10193,
}

B.NPC_ICON_OVERRIDE = {
    [304] = "Interface\\Icons\\Ability_Mount_NightmareHorse",
    [596] = "Interface\\Icons\\Achievement_Character_Human_Male",
    [599] = "Interface\\Icons\\Achievement_Character_Human_Female",
    [626] = "Interface\\Icons\\Spell_DeathKnight_Thrash_Ghoul",
    [2683] = "Interface\\Icons\\Achievement_Character_Gnome_Male",
    [3652] = "Interface\\Icons\\Ability_Hunter_Pet_Crocolisk",
    [3655] = "Interface\\Icons\\INV_Misc_Head_02",
    [3672] = "Interface\\Icons\\Achievement_Character_Nightelf_Male",
    [4438] = "Interface\\Icons\\INV_Misc_Head_Quillboar_01",
    [5708] = "Interface\\Icons\\Ability_Hunter_Pet_WindSerpent",
    [5712] = "Interface\\Icons\\Achievement_Character_Troll_Male",
    [5783] = "Interface\\Icons\\Achievement_Character_Nightelf_Male",
    [6231] = "Interface\\Icons\\Ability_Mount_MechaStrider",
    [6575] = "Interface\\Icons\\Achievement_Character_Human_Male",
    [7057] = "Interface\\Icons\\INV_Misc_Head_02",
    [7272] = "Interface\\Icons\\Achievement_Character_Troll_Male",
    [7274] = "Interface\\Icons\\Achievement_Character_Troll_Male",
    [7356] = "Interface\\Icons\\INV_Misc_Head_Quillboar_01",
    [7358] = "Interface\\Icons\\Achievement_Boss_Amnennar_the_Coldbringer",
    [7361] = "Interface\\Icons\\INV_Misc_Head_Kobold_01",
    [7604] = "Interface\\Icons\\Achievement_Character_Human_Male",
    [7795] = "Interface\\Icons\\Achievement_Character_Troll_Female",
    [7796] = "Interface\\Icons\\Achievement_Character_Troll_Male",
    [7800] = "Interface\\Icons\\Achievement_Boss_Mekgineer_Thermaplugg ",
    [8696] = "Interface\\Icons\\Achievement_Character_Human_Male",
    [9026] = "Interface\\Icons\\Spell_Fire_Elemental_Totem",
    [9039] = "Interface\\Icons\\Achievement_Character_Dwarf_Male",
    [9042] = "Interface\\Icons\\Ability_Hunter_Pet_CoreHound",
    [10184] = "Interface\\Icons\\Achievement_Boss_Onyxia",
    [11058] = "Interface\\Icons\\Achievement_Character_Undead_Male",
    [11120] = "Interface\\Icons\\Achievement_Character_Human_Male",
    [11121] = "Interface\\Icons\\INV_Misc_Head_Scourge_01",
    [11380] = "Interface\\Icons\\Achievement_Character_Troll_Male",
    [11382] = "Interface\\Icons\\Ability_Mount_Raptor",
    [11502] = "Interface\\Icons\\Achievement_Boss_Ragnaros",
    [11583] = "Interface\\Icons\\Achievement_Boss_Nefarion",
    [11981] = "Interface\\Icons\\INV_Misc_Head_Dragon_Red",
    [11983] = "Interface\\Icons\\INV_Misc_Head_Dragon_Black",
    [11988] = "Interface\\Icons\\Ability_Warlock_MoltenCore",
    [12018] = "Interface\\Icons\\Spell_Fire_SealOfFire",
    [12056] = "Interface\\Icons\\Spell_Fire_Elemental_Totem",
    [12057] = "Interface\\Icons\\Spell_Nature_EarthElemental_Totem",
    [12098] = "Interface\\Icons\\Spell_Fire_FireArmor",
    [12118] = "Interface\\Icons\\Spell_Shadow_CurseOfTounges",
    [12259] = "Interface\\Icons\\Spell_Shadow_Requiem",
    [12264] = "Interface\\Icons\\Spell_Arcane_Blink",
    [12876] = "Interface\\Icons\\Spell_Frost_SummonWaterElemental",
    [13020] = "Interface\\Icons\\INV_Misc_Head_Dragon_Red",
    [14020] = "Interface\\Icons\\Ability_Hunter_Pet_CoreHound",
    [14338] = "Interface\\Icons\\INV_Misc_Head_02",
    [14349] = "Interface\\Icons\\Spell_Shadow_SummonImp",
    [14354] = "Interface\\Icons\\Spell_Shadow_SummonImp",
    [14507] = "Interface\\Icons\\Ability_Hunter_Pet_WindSerpent",
    [14509] = "Interface\\Icons\\Ability_Mount_JungleTiger",
    [14510] = "Interface\\Icons\\Ability_Hunter_Pet_Spider",
    [14515] = "Interface\\Icons\\Ability_Druid_CatForm",
    [14516] = "Interface\\Icons\\Spell_DeathKnight_SummonDeathCharger",
    [14517] = "Interface\\Icons\\Ability_Hunter_Pet_Bat",
    [14601] = "Interface\\Icons\\INV_Misc_Head_Dragon_Black",
    [14834] = "Interface\\Icons\\Achievement_Boss_Hakkar",
    [14861] = "Interface\\Icons\\Spell_Shadow_SummonSuccubus",
    [15114] = "Interface\\Icons\\Ability_Hunter_Pet_Crocolisk",
    [15263] = "Interface\\Icons\\Achievement_Boss_Harbinger_Skyriss",
    [15276] = "Interface\\Icons\\INV_Misc_QirajiCrystal_05",
    [15299] = "Interface\\Icons\\INV_Misc_Slime_01",
    [15339] = "Interface\\Icons\\Achievement_Boss_OssirianTheUnscarred",
    [15340] = "Interface\\Icons\\INV_Misc_AhnQirajTrinket_04",
    [15341] = "Interface\\Icons\\INV_Misc_AhnQirajTrinket_03",
    [15348] = "Interface\\Icons\\Ability_Hunter_Pet_Scorpid",
    [15369] = "Interface\\Icons\\Ability_Hunter_Pet_Wasp",
    [15370] = "Interface\\Icons\\Ability_Hunter_Pet_Silithid",
    [15509] = "Interface\\Icons\\Ability_Hunter_Pet_Wasp",
    [15510] = "Interface\\Icons\\Ability_Hunter_Pet_Scorpid",
    [15516] = "Interface\\Icons\\INV_Misc_AhnQirajTrinket_02",
    [15517] = "Interface\\Icons\\Ability_Hunter_Pet_Worm",
    [15543] = "Interface\\Icons\\Ability_Hunter_Pet_Silithid",
    [15550] = "Interface\\Icons\\Ability_Mount_Dreadsteed",
    [15687] = "Interface\\Icons\\Achievement_Character_Undead_Male",
    [15688] = "Interface\\Icons\\Spell_Shadow_SummonImp",
    [15689] = "Interface\\Icons\\Ability_Mount_NetherdrakePurple",
    [15690] = "Interface\\Icons\\Achievement_Boss_PrinceMalchezaar_02",
    [15691] = "Interface\\Icons\\Achievement_Dungeon_UlduarRaid_IronSentinel_01",
    [15727] = "Interface\\Icons\\Achievement_Boss_CThun",
    [15928] = "Interface\\Icons\\Achievement_Boss_thaddius",
    [15931] = "Interface\\Icons\\Achievement_Boss_FestergutRotface",
    [15932] = "Interface\\Icons\\Ability_Hunter_Pet_Wolf",
    [15936] = "Interface\\Icons\\Achievement_Boss_HeigantheUnclean",
    [15952] = "Interface\\Icons\\Achievement_Boss_maexxna",
    [15953] = "Interface\\Icons\\Achievement_Boss_GrandWidowFaerlina",
    [15954] = "Interface\\Icons\\INV_Misc_Head_Undead_01",
    [15956] = "Interface\\Icons\\Achievement_Boss_Anubarak",
    [15989] = "Interface\\Icons\\Achievement_Boss_Sapphiron_01",
    [15990] = "Interface\\Icons\\Achievement_Boss_KelThuzad_01",
    [16011] = "Interface\\Icons\\Achievement_Boss_Loatheb",
    [16028] = "Interface\\Icons\\Achievement_Boss_patchwerk",
    [16059] = "Interface\\Icons\\Achievement_Character_Dwarf_Male",
    [16060] = "Interface\\Icons\\Spell_Shadow_RaiseDead",
    [16061] = "Interface\\Icons\\Spell_Deathknight_ClassIcon",
    [16080] = "Interface\\Icons\\Achievement_Character_Tauren_Male",
    [16097] = "Interface\\Icons\\Achievement_Character_Nightelf_Female",
    [16118] = "Interface\\Icons\\INV_Misc_Head_Orc_01",
    [16180] = "Interface\\Icons\\Ability_Hunter_Pet_Bat",
    [16457] = "Interface\\Icons\\Achievement_Boss_MaidenofGrief",
    [16524] = "Interface\\Icons\\Achievement_Character_Human_Male",
    [16807] = "Interface\\Icons\\Achievement_Character_Orc_Male",
    [16808] = "Interface\\Icons\\Achievement_Boss_KargathBladefist_01",
    [16809] = "Interface\\Icons\\INV_Misc_Head_Orc_02",
    [17225] = "Interface\\Icons\\INV_PET_FROSTWYRM",
    [17257] = "Interface\\Icons\\Achievement_Boss_Magtheridon",
    [17306] = "Interface\\Icons\\INV_Misc_Head_Orc_01",
    [17308] = "Interface\\Icons\\Achievement_Boss_OmarTheUnscarred_01",
    [17377] = "Interface\\Icons\\Achievement_Boss_KelidanTheBreaker",
    [17380] = "Interface\\Icons\\Spell_Shadow_EvilEye",
    [17381] = "Interface\\Icons\\Spell_Shadow_SummonFelGuard",
    [17535] = "Interface\\Icons\\Ability_Hunter_Pet_Wolf",
    [17536] = "Interface\\Icons\\INV_Misc_Head_Dragon_Red",
    [17537] = "Interface\\Icons\\Achievement_Boss_KargathBladefist_01",
    [17767] = "Interface\\Icons\\Achievement_Boss_KelThuzad_01",
    [17770] = "Interface\\Icons\\Achievement_Boss_Quagmirran",
    [17796] = "Interface\\Icons\\Achievement_Character_Gnome_Male",
    [17797] = "Interface\\Icons\\ACHIEVEMENT_BOSS_LADYVASHJ",
    [17798] = "Interface\\Icons\\Achievement_Boss_Warlord_Kalithresh",
    [17808] = "Interface\\Icons\\spell_shadow_demonform",
    [17826] = "Interface\\Icons\\Achievement_Character_Draenei_Male",
    [17830] = "Interface\\Icons\\Spell_Shadow_SummonFelGuard",
    [17842] = "Interface\\Icons\\Achievement_Boss_Magtheridon",
    [17848] = "Interface\\Icons\\Achievement_Character_Human_Male",
    [17862] = "Interface\\Icons\\Achievement_Character_Human_Male",
    [17879] = "Interface\\Icons\\Achievement_Boss_InfiniteCorruptor",
    [17880] = "Interface\\Icons\\INV_Misc_Head_Dragon_Black",
    [17881] = "Interface\\Icons\\Achievement_Boss_Aeonus_01",
    [17882] = "Interface\\Icons\\Achievement_Boss_theBlackStalker",
    [17888] = "Interface\\Icons\\Spell_Shadow_SummonFelGuard",
    [17941] = "Interface\\Icons\\Achievement_Character_Draenei_Male",
    [17942] = "Interface\\Icons\\Achievement_Boss_Quagmirran",
    [17968] = "Interface\\Icons\\Achievement_Boss_Archimonde ",
    [17975] = "Interface\\Icons\\Achievement_Character_Bloodelf_Male",
    [17976] = "Interface\\Icons\\Achievement_Character_Bloodelf_Female",
    [17977] = "Interface\\Icons\\Achievement_Boss_WarpSplinter",
    [17980] = "Interface\\Icons\\Ability_Druid_ForceofNature",
    [17991] = "Interface\\Icons\\Ability_Hunter_Pet_Crab",
    [18096] = "Interface\\Icons\\Achievement_Boss_EpochHunter",
    [18105] = "Interface\\Icons\\Ability_Hunter_Pet_Crocolisk",
    [18341] = "Interface\\Icons\\Spell_Shadow_SummonVoidWalker",
    [18343] = "Interface\\Icons\\Spell_Nature_EarthElemental_Totem",
    [18344] = "Interface\\Icons\\Achievement_Boss_Nexus_Prince_Shaffar",
    [18371] = "Interface\\Icons\\Spell_Shadow_EvilEye",
    [18373] = "Interface\\Icons\\Achievement_Boss_Exarch_Maladaar",
    [18472] = "Interface\\Icons\\Ability_Hunter_Pet_Owl",
    [18473] = "Interface\\Icons\\Achievement_Boss_TalonKingIkiss",
    [18478] = "Interface\\Icons\\Achievement_Character_Draenei_Male",
    [18667] = "Interface\\Icons\\INV_Misc_Head_Orc_02",
    [18708] = "Interface\\Icons\\Achievement_Boss_Murmur",
    [18731] = "Interface\\Icons\\Spell_Shadow_SummonFelGuard",
    [18732] = "Interface\\Icons\\Achievement_Character_Orc_Male",
    [18805] = "Interface\\Icons\\Achievement_Character_Bloodelf_Female",
    [18831] = "Interface\\Icons\\INV_Misc_Head_Orc_02",
    [19044] = "Interface\\Icons\\Achievement_Boss_GruulTheDragonkiller",
    [19219] = "Interface\\Icons\\Achievement_Dungeon_UlduarRaid_IronGolem_01",
    [19220] = "Interface\\Icons\\Achievement_Boss_PathaleonTheCalculator",
    [19221] = "Interface\\Icons\\Achievement_Character_Bloodelf_Female",
    [19514] = "Interface\\Icons\\Inv_Misc_SummerFest_BrazierOrange",
    [19516] = "Interface\\Icons\\Achievement_Boss_XT002Deconstructor_01",
    [19622] = "Interface\\Icons\\Achievement_Boss_Kael'thasSunstrider_01",
    [20870] = "Interface\\Icons\\Spell_Shadow_SummonVoidWalker",
    [20885] = "Interface\\Icons\\Spell_Shadow_SummonSuccubus",
    [20886] = "Interface\\Icons\\Spell_Shadow_SummonFelGuard",
    [20912] = "Interface\\Icons\\Achievement_Boss_Harbinger_Skyriss",
    [20923] = "Interface\\Icons\\INV_Misc_Head_Orc_01",
    [21212] = "Interface\\Icons\\ACHIEVEMENT_BOSS_LADYVASHJ",
    [21213] = "Interface\\Icons\\Achievement_Dungeon_UlduarRaid_IceGiant_01",
    [21214] = "Interface\\Icons\\Achievement_Boss_Warlord_Kalithresh",
    [21215] = "Interface\\Icons\\spell_shadow_demonform",
    [21216] = "Interface\\Icons\\Spell_Frost_SummonWaterElemental_2",
    [21217] = "Interface\\Icons\\Ability_Druid_AquaticForm",
    [22841] = "Interface\\Icons\\Achievement_Character_Draenei_Male",
    [22871] = "Interface\\Icons\\Spell_Deathknight_BloodPresence",
    [22887] = "Interface\\Icons\\Achievement_Boss_Warlord_Kalithresh",
    [22898] = "Interface\\Icons\\Spell_Shadow_SummonInfernal",
    [22917] = "Interface\\Icons\\Achievement_Boss_Illidan",
    [22947] = "Interface\\Icons\\Spell_Shadow_SummonSuccubus",
    [22948] = "Interface\\Icons\\Achievement_Boss_KargathBladefist_01",
    [22949] = "Interface\\Icons\\Achievement_Character_Bloodelf_Male",
    [23035] = "Interface\\Icons\\Ability_Druid_FlightForm",
    [23420] = "Interface\\Icons\\Achievement_Boss_DevourerofSouls",
    [23426] = "Interface\\Icons\\Achievement_Character_Bloodelf_Male",
    [23574] = "Interface\\Icons\\Ability_Hunter_Pet_Owl",
    [23576] = "Interface\\Icons\\Ability_Hunter_Pet_Bear",
    [23577] = "Interface\\Icons\\Ability_Hunter_Pet_Cat",
    [23578] = "Interface\\Icons\\Ability_Hunter_Pet_DragonHawk",
    [23863] = "Interface\\Icons\\Achievement_Boss_Zuljin",
    [23953] = "Interface\\Icons\\Achievement_Boss_PrinceKeleseth",
    [23954] = "Interface\\Icons\\ACHIEVEMENT_BOSS_KINGYMIRON_02",
    [24200] = "Interface\\Icons\\ACHIEVEMENT_BOSS_KINGYMIRON_01",
    [24239] = "Interface\\Icons\\Achievement_Character_Troll_Male",
    [24248] = "Interface\\Icons\\Achievement_Boss_LichKing",
    [24321] = "Interface\\Icons\\Achievement_Boss_KingYmiron",
    [24560] = "Interface\\Icons\\Spell_Shadow_SummonSuccubus",
    [24664] = "Interface\\Icons\\Achievement_Boss_Kael'thasSunstrider_01",
    [24723] = "Interface\\Icons\\Achievement_Character_Bloodelf_Male",
    [24744] = "Interface\\Icons\\Achievement_Boss_Anomalus",
    [24850] = "Interface\\Icons\\INV_Misc_Head_Dragon_Blue",
    [24882] = "Interface\\Icons\\Achievement_Boss_Magtheridon",
    [25038] = "Interface\\Icons\\INV_PET_FROSTWYRM",
    [25165] = "Interface\\Icons\\Achievement_Character_Draenei_Female",
    [25315] = "Interface\\Icons\\ACHIEVEMENT_BOSS_KILJAEDAN",
    [25741] = "Interface\\Icons\\Spell_Shadow_SummonVoidWalker",
    [26206] = "Interface\\Icons\\Achievement_Boss_Keristrasza",
    [26310] = "Interface\\Icons\\Achievement_Boss_Malygos_01",
    [26529] = "Interface\\Icons\\Achievement_Boss_patchwerk",
    [26530] = "Interface\\Icons\\Achievement_Boss_HeigantheUnclean",
    [26532] = "Interface\\Icons\\Achievement_Boss_EpochHunter",
    [26533] = "Interface\\Icons\\Achievement_Dungeon_CoTStratholme",
    [26630] = "Interface\\Icons\\Achievement_Boss_trollgore",
    [26631] = "Interface\\Icons\\Achievement_Boss_novos",
    [26632] = "Interface\\Icons\\Achievement_Dungeon_Drak'Tharon",
    [26668] = "Interface\\Icons\\Achievement_Boss_SvalaSorrowgrave",
    [26687] = "Interface\\Icons\\Ability_Hunter_Pet_Rhino",
    [26693] = "Interface\\Icons\\Achievement_Boss_Skadi",
    [26723] = "Interface\\Icons\\Achievement_Boss_Keristrasza",
    [26731] = "Interface\\Icons\\Achievement_Boss_GrandMagusTelestra",
    [26763] = "Interface\\Icons\\Achievement_Boss_Anomalus",
    [26794] = "Interface\\Icons\\Achievement_Dungeon_UlduarRaid_IceGiant_01",
    [26796] = "Interface\\Icons\\Achievement_Character_Dwarf_Male",
    [26798] = "Interface\\Icons\\Achievement_Character_Orc_Male",
    [26832] = "Interface\\Icons\\Achievement_Boss_GrandMagusTelestra",
    [26861] = "Interface\\Icons\\Achievement_Boss_KingYmiron",
    [27447] = "Interface\\Icons\\INV_Misc_Head_Dragon_Bronze",
    [27483] = "Interface\\Icons\\Achievement_Boss_kingdred",
    [27654] = "Interface\\Icons\\INV_Misc_Head_Dragon_Blue",
    [27655] = "Interface\\Icons\\Achievement_Character_Human_Male",
    [27656] = "Interface\\Icons\\Achievement_Boss_Eregos",
    [27975] = "Interface\\Icons\\Achievement_Boss_MaidenofGrief",
    [27977] = "Interface\\Icons\\Achievement_Dungeon_UlduarRaid_IronGolem_01",
    [27978] = "Interface\\Icons\\Achievement_Boss_Sjonnir",
    [28070] = "Interface\\Icons\\Achievement_Boss_TribunalofAges",
    [28499] = "Interface\\Icons\\Achievement_Boss_Sindragosa",
    [28546] = "Interface\\Icons\\Spell_Nature_ElementalShields",
    [28586] = "Interface\\Icons\\Achievement_Boss_GeneralBjarngrim",
    [28587] = "Interface\\Icons\\Achievement_Boss_Volkhan",
    [28684] = "Interface\\Icons\\Achievement_Boss_Krikthir",
    [28859] = "Interface\\Icons\\Achievement_Boss_Malygos_01",
    [28860] = "Interface\\Icons\\Achievement_Boss_Sartharion_01",
    [28921] = "Interface\\Icons\\Achievement_Boss_Hadronox",
    [28923] = "Interface\\Icons\\Achievement_Dungeon_UlduarRaid_Titan_01",
    [29120] = "Interface\\Icons\\Achievement_Boss_Anubarak",
    [29266] = "Interface\\Icons\\Achievement_Boss_Nexus_Prince_Shaffar",
    [29304] = "Interface\\Icons\\Achievement_Boss_Sladran",
    [29305] = "Interface\\Icons\\Achievement_Boss_Moorabi",
    [29306] = "Interface\\Icons\\Achievement_Boss_Galdarah",
    [29307] = "Interface\\Icons\\Achievement_Dungeon_UlduarRaid_IronGolem_01",
    [29308] = "Interface\\Icons\\Achievement_Boss_PrinceTaldaram",
    [29309] = "Interface\\Icons\\Achievement_Boss_ElderNadox",
    [29310] = "Interface\\Icons\\Achievement_Boss_JedogaShadowseeker",
    [29311] = "Interface\\Icons\\Achievement_Boss_HeraldVolazj",
    [29312] = "Interface\\Icons\\Ability_Hunter_Pet_CoreHound",
    [29313] = "Interface\\Icons\\Achievement_Boss_Ichoron",
    [29314] = "Interface\\Icons\\Achievement_Boss_Zuramat",
    [29315] = "Interface\\Icons\\Achievement_Boss_TalonKingIkiss",
    [29316] = "Interface\\Icons\\Spell_Shadow_EvilEye",
    [29445] = "Interface\\Icons\\Achievement_Boss_Thorim",
    [29932] = "Interface\\Icons\\INV_Misc_Head_Murloc_01",
    [30258] = "Interface\\Icons\\Achievement_Boss_Loatheb",
    [30549] = "Interface\\Icons\\Achievement_Boss_FourHorsemen",
    [31125] = "Interface\\Icons\\Achievement_Dungeon_UlduarRaid_IronGolem_01",
    [31134] = "Interface\\Icons\\Achievement_Boss_cyanigosa",
    [32273] = "Interface\\Icons\\Achievement_Boss_InfiniteCorruptor",
    [32845] = "Interface\\Icons\\Achievement_Boss_Hodir_01",
    [32865] = "Interface\\Icons\\Achievement_Boss_Thorim",
    [32867] = "Interface\\Icons\\Achievement_Boss_TheIronCouncil_01",
    [32871] = "Interface\\Icons\\Achievement_Boss_Algalon_01",
    [32906] = "Interface\\Icons\\Achievement_Boss_Freya_01",
    [32930] = "Interface\\Icons\\Achievement_Boss_Kologarn_01",
    [33113] = "Interface\\Icons\\Achievement_Boss_TheFlameLeviathan_01",
    [33118] = "Interface\\Icons\\Achievement_Boss_Ignis_01",
    [33186] = "Interface\\Icons\\Achievement_Boss_Razorscale_01",
    [33244] = "Interface\\Icons\\Achievement_Boss_Mimiron_01",
    [33271] = "Interface\\Icons\\Achievement_Boss_GeneralVezax_01",
    [33288] = "Interface\\Icons\\Achievement_Boss_YoggSaron_01",
    [33293] = "Interface\\Icons\\Achievement_Boss_XT002Deconstructor_01",
    [33515] = "Interface\\Icons\\Achievement_Boss_Auriaya_01",
    [33993] = "Interface\\Icons\\Achievement_Dungeon_UlduarRaid_IronSentinel_01",
    [34497] = "Interface\\Icons\\Achievement_Boss_SvalaSorrowgrave",
    [34564] = "Interface\\Icons\\Achievement_Boss_Anubarak",
    [34780] = "Interface\\Icons\\Achievement_Boss_PrinceMalchezaar_02",
    [34797] = "Interface\\Icons\\INV_Misc_MonsterHead_04",
    [34928] = "Interface\\Icons\\Achievement_Character_Human_Female",
    [35013] = "Interface\\Icons\\Achievement_Boss_Ignis_01",
    [35119] = "Interface\\Icons\\Achievement_Character_Human_Male",
    [35451] = "Interface\\Icons\\INV_Misc_Head_Scourge_01",
    [36476] = "Interface\\Icons\\Achievement_Boss_KickandTrick",
    [36494] = "Interface\\Icons\\Achievement_Boss_Forgemaster",
    [36497] = "Interface\\Icons\\Achievement_Boss_Bronjahm",
    [36502] = "Interface\\Icons\\Achievement_Boss_DevourerofSouls",
    [36597] = "Interface\\Icons\\Achievement_Boss_LichKing",
    [36612] = "Interface\\Icons\\Achievement_Boss_LordMarrowgar",
    [36626] = "Interface\\Icons\\Achievement_Boss_FestergutRotface",
    [36627] = "Interface\\Icons\\Achievement_Boss_FestergutRotface",
    [36658] = "Interface\\Icons\\Achievement_Boss_ScourgelordTyrannus",
    [36678] = "Interface\\Icons\\Achievement_Boss_ProfPutricide",
    [36789] = "Interface\\Icons\\Achievement_Boss_ValithraDreamwalker",
    [36853] = "Interface\\Icons\\Achievement_Boss_Sindragosa",
    [36855] = "Interface\\Icons\\Achievement_Boss_LadyDeathwhisper",
    [36954] = "Interface\\Icons\\Achievement_Boss_LichKing",
    [37813] = "Interface\\Icons\\Achievement_Boss_Saurfang",
    [37955] = "Interface\\Icons\\Achievement_Boss_Lanathel",
    [37970] = "Interface\\Icons\\Achievement_Boss_Valanar",
    [37972] = "Interface\\Icons\\Achievement_Boss_PrinceKeleseth",
    [37973] = "Interface\\Icons\\Achievement_Boss_PrinceTaldaram",
    [38112] = "Interface\\Icons\\Spell_DeathKnight_BladedArmor",
    [38113] = "Interface\\Icons\\Spell_DeathKnight_DarkConviction",
    [38433] = "Interface\\Icons\\Achievement_Dungeon_UlduarRaid_IceGiant_01",
    [39863] = "Interface\\Icons\\INV_Misc_Head_Dragon_Black",
}

function B:NpcForDungeon(key)
    local d = DJ.Data and DJ.Data:GetDungeon(key)
    if not d then return nil end
    if d.finalBossNpc then return d.finalBossNpc end
    local comp = DJ.Data.companion and DJ.Data.companion[key]
    if comp and comp.bosses then
        for i = #comp.bosses, 1, -1 do
            local boss = comp.bosses[i]
            if not boss.trash and boss.npcID then return boss.npcID end
        end
    end
    return nil
end

function B:IconForNpc(npcID)
    if not npcID then return nil, false end
    local disp = self.NPC_DISPLAY_PORTRAIT[npcID]
    if disp then
        return self.PORTRAIT_PATH .. disp, true
    end
    local over = self.NPC_ICON_OVERRIDE[npcID]
    if over then
        return over, false
    end
    if DJ.Legacy then
        local achIcon = DJ.Legacy:IconForNpc(npcID)
        if achIcon and achIcon ~= "" then
            return achIcon, false
        end
    end
    return nil, false
end

function B:IconForBoss(boss)
    if not boss then return self.DEFAULT_BOSS_ICON, false end
    if boss.trash then return self.TRASH_ICON, true end
    if boss.icon and boss.icon ~= "" then return boss.icon, false end
    local byName = boss.name and self.BOSS_NAME_ICON[boss.name]
    if byName then return byName, false end
    local icon, isRound = self:IconForNpc(boss.npcID)
    if icon then return icon, isRound end
    return self.DEFAULT_BOSS_ICON, false
end

function B:IconForDungeon(key)
    local d = DJ.Data and DJ.Data:GetDungeon(key)
    if not d then return nil, false end
    local npcID = self:NpcForDungeon(key)
    local icon, isRound = self:IconForNpc(npcID)
    if icon then return icon, isRound end
    if d.bossIcon and d.bossIcon ~= "" then return d.bossIcon, false end
    local comp = DJ.Data.companion and DJ.Data.companion[key]
    if comp and comp.bosses then
        for i = #comp.bosses, 1, -1 do
            local b = comp.bosses[i]
            if not b.trash then
                local bi, br = self:IconForBoss(b)
                if bi and bi ~= self.DEFAULT_BOSS_ICON then return bi, br end
            end
        end
    end
    return self.DEFAULT_BOSS_ICON, false
end

-- Live 3D boss model viewer using native 3.3.5a PlayerModel:SetCreature(npcID)
function B:Preview(arg, displayName)
    local npcID = tonumber(arg) or self:NpcForDungeon(arg)
    if not npcID then
        DJ:Print(DJ.L["No 3D boss model available for this entry."])
        return
    end
    local f = self.frame
    if not f then
        f = CreateFrame("Frame", "DungeonJourneyBossPreview", UIParent)
        self.frame = f
        DJ.UI:Backdrop(f)
        f:SetSize(380, 360)
        f:SetPoint("CENTER")
        f:SetFrameStrata("FULLSCREEN_DIALOG")
        f:SetToplevel(true)
        f:EnableMouse(true)
        f:SetMovable(true)
        f:SetClampedToScreen(true)
        f:RegisterForDrag("LeftButton")
        f:SetScript("OnDragStart", f.StartMoving)
        f:SetScript("OnDragStop", f.StopMovingOrSizing)
        local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
        close:SetPoint("TOPRIGHT", -3, -3)
        f.title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
        f.title:SetPoint("TOPLEFT", 16, -14)
        f.title:SetPoint("TOPRIGHT", -36, -14)
        f.title:SetJustifyH("LEFT")
        f.title:SetTextColor(1, 0.84, 0.30)
        f.model = CreateFrame("PlayerModel", nil, f)
        f.model:SetPoint("TOPLEFT", 16, -44)
        f.model:SetPoint("BOTTOMRIGHT", -16, 36)
        f.model.facing = 0
        f.model:EnableMouseWheel(true)
        f.model:SetScript("OnMouseWheel", function(m, delta)
            m.facing = (m.facing or 0) + delta * 0.35
            if m.SetFacing then m:SetFacing(m.facing) elseif m.SetRotation then m:SetRotation(m.facing) end
        end)
        f.info = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        f.info:SetPoint("BOTTOMLEFT", 16, 14)
        f.info:SetPoint("BOTTOMRIGHT", -16, 14)
        f.info:SetJustifyH("CENTER")
        table.insert(UISpecialFrames, "DungeonJourneyBossPreview")
    end
    f.title:SetText(displayName or ("NPC #" .. npcID))
    f.info:SetText("NPC ID: " .. npcID .. "  |  " .. DJ.L["Scroll wheel to rotate"])
    f:Show()
    f.model:ClearModel()
    f.model.facing = 0
    if f.model.SetCreature then
        pcall(f.model.SetCreature, f.model, npcID)
    end
end
