local mwHotkey = "f7"
local wgHotkey = "f8"

--Join Discord server for free scripts
--https://discord.gg/RkQ9nyPMBH
--Made By VivoDibra
--Tested on vBot 4.8 / OTCV8 3.2 rev 4

storage.mwPoses = storage.mwPoses or {}
storage.wgPoses = storage.wgPoses or {}

local mwId = 3180
local wgId = 3156
local wallIds = {2128, 2129, 2130}

macro(50, "Force Hold Wg", function()
  for _, pos in ipairs(storage.wgPoses) do
    local tile = g_map.getTile(pos)
    if tile and tile:canShoot() then
      local top = tile:getTopUseThing()
      if not top or not table.find(wallIds, top:getId()) then
        tile:setText("WG")
        useWith(wgId, tile:getGround())
        delay(1000)
        break
      end
    end
  end
end)

macro(50, "Force Hold Mw", function()
  for _, pos in ipairs(storage.mwPoses) do
    local tile = g_map.getTile(pos)
    if tile and tile:canShoot() then
      local top = tile:getTopUseThing()
      if not top or not table.find(wallIds, top:getId()) then
        tile:setText("MW")
        useWith(mwId, tile:getGround())
        delay(1000)
        break
      end
    end
  end
end)

function table.findTable(tbl, value)
  for i, v in ipairs(tbl) do
    if table.equal(v, value) then
      return i
    end
  end
  return nil
end

addButton("", "+ Free Scripts", function()
  g_platform.openUrl("https://discord.gg/RkQ9nyPMBH")
end)

local function togglePos(tbl, label)
  local tile = getTileUnderCursor()
  if not tile then return end
  
  local pos = tile:getPosition()
  local index = table.findTable(tbl, pos)
  
  if index then
    tile:setText("")
    table.remove(tbl, index)
  else
    tile:setText(label)
    table.insert(tbl, pos)
  end
end

onKeyDown(function(keys)
  keys = keys:lower()
  
  if keys == mwHotkey then
    togglePos(storage.mwPoses, "MW")
  elseif keys == wgHotkey then
    togglePos(storage.wgPoses, "WG")
  end
end)

addButton("", "Clean All Positions", function()
  for _, pos in ipairs(storage.mwPoses) do
    local tile = g_map.getTile(pos)
    if tile then tile:setText("") end
  end
  
  for _, pos in ipairs(storage.wgPoses) do
    local tile = g_map.getTile(pos)
    if tile then tile:setText("") end
  end
  
  storage.mwPoses = {}
  storage.wgPoses = {}
end)

--Join Discord server for free scripts
--https://discord.gg/RkQ9nyPMBH
--Made By VivoDibra
--Tested on vBot 4.8 / OTCV8 3.2 rev 4