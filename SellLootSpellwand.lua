local lootsIds = {3392, 3366}
local spellWandId = 3003
macro(1000, "Sell Loot Spellwand", function()
    --Made By VivoDibra
    local converter = findItem(spellWandId)
    if not converter then return end
    for _, container in pairs(getContainers()) do
        for _, item in ipairs(container:getItems()) do
            if table.find(lootsIds, item:getId()) then
                return g_game.useWith(converter, item)
            end
        end
    end
end)

addButton("", "+ Free Scripts", function()
    g_platform.openUrl("https://discord.gg/RkQ9nyPMBH")
end)

--Join Discord server for free scripts
--https://discord.gg/RkQ9nyPMBH
--Made By VivoDibra
--Tested on vBot 4.8 / OTCV8 3.2 rev 4