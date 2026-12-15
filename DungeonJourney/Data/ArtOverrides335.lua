local _, DJ = ...
-- Applies ForeverDungeonJournal's custom logo-free *Home.tga card paintings and
-- panoramic logo-free crops (`{0.02, 0.98, 0.275, 0.815}`) across all 81 instances.
local D = DJ.Data
if not D or not D.dungeons then return end

local MEDIA = "Interface\\AddOns\\DungeonJourney\\Media\\"

local HOME_CARDS = {
    scarlet_graveyard     = "ScarletMonasteryGraveyardHome",
    scarlet_library       = "ScarletMonasteryLibraryHome",
    scarlet_armory        = "ScarletMonasteryArmoryHome",
    scarlet_cathedral     = "ScarletMonasteryCathedralHome",
    razorfen_downs        = "RazorfenDownsHome",
    uldaman               = "UldamanHome",
    zul_farrak            = "ZulFarrakHome",
    maraudon              = "MaraudonHome",
    sunken_temple         = "SunkenTempleHome",
    blackrock_depths      = "BlackrockDepthsHome",
    lower_blackrock_spire = "BlackrockSpireHome",
    upper_blackrock_spire = "UpperBlackrockSpireHome",
    dire_maul_east        = "DireMaulHome",
    dire_maul_west        = "DireMaulWestHome",
    dire_maul_north       = "DireMaulNorthHome",
    scholomance           = "ScholomanceHome",
    stratholme_live       = "StratholmeHome",
    stratholme_dead       = "StratholmeUndeadHome",
}

for key, d in pairs(D.dungeons) do
    local homeFile = HOME_CARDS[key]
    if homeFile then
        d.isHomeCard = true
        d.homeArt = MEDIA .. homeFile
        d.homeTexCoord = {0.0, 1.0, 0.06, 0.94}
        d.railTexCoord = {0.20, 0.80, 0.08, 0.92}
        d.artwork = {texture = d.homeArt, verified = true, aspect = 2.0, texCoord = d.homeTexCoord}
    elseif d.loadScreen then
        -- Crop completely below the WotLK/TBC/Classic WoW expansion logo & above the loading bar!
        d.isHomeCard = false
        d.homeArt = d.loadScreen
        d.homeTexCoord = {0.02, 0.98, 0.275, 0.815}
        d.railTexCoord = {0.23, 0.77, 0.28, 0.82}
        if d.artwork then
            d.artwork.texCoord = d.homeTexCoord
        end
    end
end
