local _, DJ = ...
local UI = DJ.UI
function UI:RenderDungeons(page)
    self:Text(page, DJ.L["Dungeons"], "GameFontNormalLarge")
    for _, key in ipairs(self.GetSortedDungeonOrder and self:GetSortedDungeonOrder() or DJ.Data:GetDungeonOrder()) do
        if self:IsDungeonVisible(key) then self:DungeonCard(page, key) end
    end
end
