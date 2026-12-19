-- 56_auto_equip: Misc Auto Equip Weapon
local AutoEquip do
  local EQUIP_COOLDOWN = 0.8
  local lastEquip = -1e9

  local function weaponIn(container)
    if not container then return nil end
    local ok, list = pcall(function() return container:GetChildren() end)
    if not ok or type(list) ~= "table" then return nil end
    for i = 1, #list do
      local tool = list[i]
      if tool and tool:IsA("Tool") and tool:GetAttribute("WeaponId") ~= nil then
        return tool
      end
    end
    return nil
  end

  local function equipRemote()
    local ok, node = pcall(function()
      local inv = F:FindFirstChild("Inventory_Engine")
      if not inv then return nil end
      local remotes = inv:FindFirstChild("Remotes")
      if not remotes then return nil end
      return remotes:FindFirstChild("EquipRequest")
    end)
    if ok and node and node:IsA("RemoteEvent") then return node end
    -- Fallback: search a RemoteEvent named EquipRequest anywhere under Inventory_Engine.
    local ok2, found = pcall(function()
      local inv = F:FindFirstChild("Inventory_Engine")
      if not inv then return nil end
      for _, inst in ipairs(inv:GetDescendants()) do
        if inst.Name == "EquipRequest" and inst:IsA("RemoteEvent") then
          return inst
        end
      end
      return nil
    end)
    if ok2 and found then return found end
    return nil
  end

  local function tickEquip()
    if C.AutoEquipEnabled ~= true then return end
    -- Auto Heal / Auto Item hold this lock while they equip and activate a
    -- consumable. Without it the weapon gets swapped back mid-use and both
    -- features keep fighting each other (item never activates, character stuck).
    if Z.InvBusyUntil and os.clock() < Z.InvBusyUntil then return end
    -- Auto Heal window: while HP is below HealStop, 58_auto_consume keeps
    -- Z._healActive / Z._healHoldUntil armed. Do not put the weapon back until
    -- that clears (drink animation done, HP back at HealStop); equipping it
    -- earlier cancels the potion and the two features swap the hand every tick.
    if C.HealEnabled == true and Z._healActive and os.clock() < (Z._healHoldUntil or 0) then return end
    local ch = l.Character
    if not ch then return end
    local hum = ch:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return end
    if ch:GetAttribute("IsDrinking") == true then return end

    if weaponIn(ch) then return end

    local backpack = l:FindFirstChildOfClass("Backpack") or l:FindFirstChild("Backpack")
    local tool = weaponIn(backpack)
    if not tool then return end

    local now = os.clock()
    if (now - lastEquip) < EQUIP_COOLDOWN then return end
    lastEquip = now

    local serial = tool:GetAttribute("InventorySerial")
    local remote = equipRemote()
    if remote and serial ~= nil then
      pcall(function() remote:FireServer(serial) end)
    end
    pcall(function() hum:EquipTool(tool) end)
  end

  KILL.spawn(function()
    while task.wait(0.25) do
      if C.AutoEquipEnabled == true then
        pcall(tickEquip)
      end
    end
  end)

  function Z.AutoEquipWeapon(on)
    on = on and true or false
    C.AutoEquipEnabled = on
    s()
    j("AutoEquipEnabled", on)
    if not on then
      lastEquip = -1e9
    end
    pcall(function()
      f:Notify({
        Title = "Auto Equip Weapon",
        Content = on and "Activated (keeps a weapon equipped)" or "Deactivated",
        Duration = 2,
      })
    end)
  end

  AutoEquip = {
    tick = tickEquip,
  }
end
