-- 97_tabs: all tab content and watchers (one source function)
function Z.fold(f, c)
  local I = Z._folds[f]
  if I == nil then
    local E, Y = pcall(function()
      return dd:Section({ Title = f, Icon = c, Opened = true })
    end)
    I = (E and Y) or false
    Z._folds[f] = I
  end
  return I or dd
end

dd:SetToggleKey(Enum.KeyCode[C.MenuBind] or Enum.KeyCode.Zero)

KILL.spawn(function()
  local f, c
  while task.wait(2) do
    local I, E = pcall(function() return dd.Size end)
    if I and typeof(E) == "UDim2" then
      local w, h = math.floor(E.X.Offset + 0.5), math.floor(E.Y.Offset + 0.5)
      if w == f and h == c and (w ~= C.MenuW or h ~= C.MenuH) then
        C.MenuW, C.MenuH = w, h
        s()
        task.delay(1.2, s)
      end
      f, c = w, h
    end
  end
end)

-- Home
do
  local f = Z.mkTab(dd, { Title = "Home", Icon = "house" })

  local exec = "Unknown"
  pcall(function()
    if identifyexecutor then
      local a, b2 = identifyexecutor()
      exec = tostring(a) .. (b2 and (" " .. tostring(b2)) or "")
    end
  end)
  local thumb = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(l.UserId) .. "&w=150&h=150"
  local mask = string.rep("•", 7)
  local reveal = false
  local function profText()
    local function firstChar(str)
      local pos = utf8.offset(str, 2)
      return pos and str:sub(1, pos - 1) or str
    end
    if reveal then
      return l.DisplayName, string.format("@%s  |  ID %d\nAccount age: %d days\nExecutor: %s", l.Name, l.UserId, l.AccountAge, exec)
    end
    return firstChar(l.DisplayName) .. mask, string.format("@%s  |  ID %s\nAccount age: %d days\nExecutor: %s", firstChar(l.Name) .. mask, mask, l.AccountAge, exec)
  end

  local pSec = f:Section({ Title = "Profile", Side = 1 })
  local pCard = pSec:Paragraph({
    Title = profText(),
    Desc = select(2, profText()),
    Image = "rbxasset://textures/ui/GuiImagePlaceholder.png",
    ImageSize = 56,
  })
  pSec:Toggle({
    Title = "Show nickname, ID and avatar",
    Value = false,
    Callback = function(v)
      reveal = v
      local title, desc = profText()
      pcall(function()
        pCard:SetTitle(title)
        pCard:SetDesc(desc)
        pCard:SetImage(v and thumb or "rbxasset://textures/ui/GuiImagePlaceholder.png", 56)
      end)
    end,
  })

  local privSec = f:Section({ Title = "Privacy", Side = 2 })
  privSec:Toggle({
    Title = "Hide overhead nickname",
    Value = C.HideNick,
    Callback = function(v)
      C.HideNick = v
      s()
    end,
  })

  local hidden = {}
  local hidDist = false
  KILL.spawn(function()
    while task.wait(0.7) do
      pcall(function()
        local ch = l.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        if C.HideNick and ch then
          if hum and hum.DisplayDistanceType ~= Enum.HumanoidDisplayDistanceType.None then
            hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
            hidDist = true
          end
          for _, bb in ipairs(ch:GetDescendants()) do
            if bb:IsA("BillboardGui") and bb.Enabled then
              for _, lbl in ipairs(bb:GetDescendants()) do
                if lbl:IsA("TextLabel") or lbl:IsA("TextButton") then
                  local txt = lbl.Text
                  if txt ~= "" and (txt:find(l.Name, 1, true) or txt:find(l.DisplayName, 1, true)) then
                    bb.Enabled = false
                    hidden[#hidden + 1] = bb
                    break
                  end
                end
              end
            end
          end
        else
          if hidDist and hum then
            hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.Viewer
          end
          hidDist = false
          for i2 = #hidden, 1, -1 do
            local bb = hidden[i2]
            if bb and bb.Parent then bb.Enabled = true end
            hidden[i2] = nil
          end
        end
      end)
    end
  end)
end

task.wait()

-- Combat
do
  local f = Z.mkTab(dd, { Title = "Combat", Icon = "swords" })

  local leftBox = f:Tabbox({ Side = 1 })
  local cMain = leftBox:Tab({ Title = "Combat" })
  local cSet = leftBox:Tab({ Title = "Settings" })

  t.AutoAttackEnabled = cMain:Toggle({
    Title = "Enable Auto Attack",
    Value = C.AutoAttackEnabled,
    Callback = function(v) L(v) end,
  })
  Z.Kb(cMain, {
    Title = "Auto Attack Key",
    Value = C.AutoAttackBind,
    Callback = function(v) C.AutoAttackBind = v; s() end,
  })
  t.AutoAttackSync = cMain:Toggle({
    Title = "Match weapon speed",
    Value = C.AutoAttackSync == true,
    Callback = function(v) C.AutoAttackSync = v; s() end,
  })
  t.AutoCastEnabled = cMain:Toggle({
    Title = "Auto Cast Q (ability)",
    Value = C.AutoCastEnabled,
    Callback = function(v) C.AutoCastEnabled = v; s() end,
  })
  Z.Kb(cMain, {
    Title = "Auto Cast Key",
    Value = C.AutoCastBind,
    Callback = function(v) C.AutoCastBind = v; s() end,
  })
  t.AutoDodgeEnabled = cMain:Toggle({
    Title = "Enable Auto Dodge",
    Value = C.AutoDodgeEnabled == true,
    Callback = function(v) Z.AutoDodge(v) end,
  })
  Z.Kb(cMain, {
    Title = "Auto Dodge Key",
    Value = C.AutoDodgeBind,
    Callback = function(v) C.AutoDodgeBind = v; s() end,
  })

  cSet:Slider({
    Title = "Attack Radius",
    Step = 1,
    Value = { Min = 3, Max = 60, Default = C.AutoAttackRadius },
    Callback = function(v) C.AutoAttackRadius = v; s() end,
  })
  cSet:Slider({
    Title = "Hit speed (weapon sync)",
    Step = 0.1,
    Value = { Min = 0.1, Max = 1, Default = math.clamp(tonumber(C.AutoAttackSyncSpeed) or 1, 0.1, 1) },
    Callback = function(v) C.AutoAttackSyncSpeed = v; s() end,
  })
  cSet:Slider({
    Title = "Cast Radius",
    Step = 1,
    Value = { Min = 5, Max = 80, Default = C.AutoCastRadius },
    Callback = function(v) C.AutoCastRadius = v; s() end,
  })
  do
    local castList = {
      "Chicken", "Sheep", "Cow", "Pig", "Wolf", "Bear", "Bat", "Skeleton", "Snail", "Silverfish",
      "Gargoyle", "Frog", "Tiger", "Crocodile", "Cobra", "Gorilla", "Moth", "Phantom Dog",
      "Chupacabra", "Specter", "Haunted Tree", "Coral Turtle", "Divecrab", "Bloomlotl", "Octopus",
      "Reef Lobster", "Coral Knight", "Crow", "Mimic", "Wraith", "King Chicken", "Spider",
      "Triple Head Cobra", "Cursed Owl", "Skullcrab", "Pumpkin Golem", "Headless Horseman",
      "Living Pumpkin", "Vex (Archmage)", "Captain Blackpowder", "Abyssor (Kraken)", "Other enemies",
    }
    Z.CAST_PICK_VALUES = castList
    local cur = Z.PickArray(castList, C.CastPick)
    t.CastPick = cSet:Dropdown({
      Title = "Cast only on (none = all)",
      Values = castList,
      Value = (#cur > 0) and cur or nil,
      Multi = true,
      AllowNone = true,
      Callback = function(v) C.CastPick = Z.PickMap(v); s() end,
    })
  end
  cSet:Slider({
    Title = "Dodge Detect Radius",
    Step = 1,
    Value = { Min = 6, Max = 40, Default = C.AutoDodgeRadius },
    Callback = function(v) C.AutoDodgeRadius = v; s() end,
  })
  cSet:Slider({
    Title = "Dodge Distance",
    Step = 1,
    Value = { Min = 4, Max = 30, Default = C.AutoDodgeDist },
    Callback = function(v) C.AutoDodgeDist = v; s() end,
  })
  cSet:Slider({
    Title = "Dodge Cooldown (s)",
    Step = 0.1,
    Value = { Min = 0.2, Max = 3, Default = math.clamp(tonumber(C.AutoDodgeCooldown) or 0.8, 0.2, 3) },
    Callback = function(v) C.AutoDodgeCooldown = v; s() end,
  })

  KILL.spawn(function()
    local nextCast = 0
    pcall(function()
      local rem = ((F:WaitForChild("Ability_Engine", 30)):WaitForChild("Remotes", 30)):WaitForChild("AbilityCastResult", 30)
      KILL.track(rem.OnClientEvent:Connect(function(_, _, ok, _, cd2)
        local dly = tonumber(cd2) or 0
        if ok == true or dly > 0 then
          nextCast = os.clock() + dly + 0.15
        else
          nextCast = os.clock() + 1
        end
      end))
    end)
    local vim = game:GetService("VirtualInputManager")
    local uis = game:GetService("UserInputService")
    local function hasTarget(rad)
      if Z.abFight then return true end
      local ch = l.Character
      local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
      local hum = ch and ch:FindFirstChildOfClass("Humanoid")
      if not hrp or (hum and hum.Health <= 0) then return false end
      local p = hrp.Position
      local rx, rz, r2 = p.X, p.Z, rad * rad
      for _, mob in ipairs(b:GetTagged("Mob")) do
        local root = mob.PrimaryPart
        local mp = root and root.Position
        if not mp and mob:IsA("Model") then mp = mob:GetPivot().Position end
        if mp and mob.Parent and ((mob:GetAttribute("Health") or 0) > 0 and not mob:GetAttribute("_Dying")) then
          local dx, dz = mp.X - rx, mp.Z - rz
          if dx * dx + dz * dz <= r2 and (not Z.CastFilter or Z.CastFilter(mob)) then
            return true
          end
        end
      end
      for _, h2 in ipairs(b:GetTagged("Combatant")) do
        if h2:IsA("Humanoid") and h2.Health > 0 then
          local m = h2.Parent
          if m and m ~= ch and not c:GetPlayerFromCharacter(m) then
            local root = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
            if root then
              local mp = root.Position
              local dx, dz = mp.X - rx, mp.Z - rz
              if dx * dx + dz * dz <= r2 and (not Z.CastFilter or Z.CastFilter(m)) then
                return true
              end
            end
          end
        end
      end
      return false
    end
    local qAt, useKP = 0, false
    pcall(function()
      KILL.track(uis.InputBegan:Connect(function(inp)
        if inp.KeyCode == Enum.KeyCode.Q then qAt = os.clock() end
      end))
    end)
    local function sendQ_VIM()
      pcall(function() vim:SendKeyEvent(true, Enum.KeyCode.Q, false, game) end)
      task.wait(0.06)
      pcall(function() vim:SendKeyEvent(false, Enum.KeyCode.Q, false, game) end)
    end
    local hasKeyPress = type(keypress) == "function" and type(keyrelease) == "function"
    local function sendQ_KP()
      if hasKeyPress then
        local ok = pcall(function() keypress(81); task.wait(0.06); keyrelease(81) end)
        if not ok then pcall(keyrelease, 81) end
      end
    end
    while task.wait(0.25) do
      if C.AutoCastEnabled and os.clock() >= nextCast and not uis:GetFocusedTextBox() then
        pcall(function()
          local ab = l:GetAttribute("EquippedAbility")
          if type(ab) ~= "string" then return end
          if not hasTarget(tonumber(C.AutoCastRadius) or 40) then return end
          nextCast = os.clock() + 1
          local t0 = os.clock()
          if useKP and hasKeyPress then sendQ_KP() else sendQ_VIM() end
          task.wait(0.1)
          if qAt < t0 and hasKeyPress then
            useKP = not useKP
            if useKP then sendQ_KP() else sendQ_VIM() end
          end
        end)
      end
    end
  end)

  local rightBox = f:Tabbox({ Side = 2 })
  local uMain = rightBox:Tab({ Title = "Utility" })
  local uSet = rightBox:Tab({ Title = "Settings" })

  t.CombatNoHitRespawnEnabled = uMain:Toggle({
    Title = "Auto Respawn (dungeon only)",
    Value = C.CombatNoHitRespawnEnabled == true,
    Callback = function(v)
      C.CombatNoHitRespawnEnabled = v and true or false
      s()
      j("CombatNoHitRespawnEnabled", v)
    end,
  })
  uMain:Button({
    Title = "Check dungeon detection",
    Callback = function()
      local ok, res = pcall(function()
        if not Z.DungeonSignals then return "Auto Respawn not loaded" end
        local d = Z.DungeonSignals()
        local out = {}
        for _, k in ipairs({ "lobby", "chain", "DungeonRun", "HDRun", "DraculaCastleRun", "DungeonRoom", "charRoom", "xmasAnimals", "hud", "xmasBar" }) do
          out[#out + 1] = k .. "=" .. tostring(d[k])
        end
        local det = Z.InDungeon and Z.InDungeon() or false
        local lines = { "inDungeon=" .. tostring(det), table.concat(out, "  ") }
        if type(d.names) == "table" and #d.names > 0 then lines[#lines + 1] = "ws: " .. table.concat(d.names, ", ") end
        if type(d.attrs) == "table" and #d.attrs > 0 then lines[#lines + 1] = "attrs: " .. table.concat(d.attrs, ", ") end
        return table.concat(lines, "\n")
      end)
      local txt = ok and tostring(res) or ("check failed: " .. tostring(res))
      print("[Auto Respawn] " .. txt)
      pcall(function() f:Notify({ Title = "Auto Respawn detect", Content = txt, Duration = 10 }) end)
    end,
  })
  t.AntiKnockbackEnabled = uMain:Toggle({
    Title = "Enable Anti Knockback",
    Value = C.AntiKnockbackEnabled,
    Callback = function(v) i(v) end,
  })
  t.MagnetFarmEnabled = uMain:Toggle({
    Title = "Enable Magnet Auto Farm",
    Value = C.MagnetFarmEnabled == true,
    Callback = function(v) Z.MagnetFarm(v) end,
  })
  Z.Kb(uMain, {
    Title = "Magnet Farm Key",
    Value = C.MagnetFarmBind,
    Callback = function(v) C.MagnetFarmBind = v; s() end,
  })

  uSet:Slider({
    Title = "No-hit timeout (s)",
    Step = 5,
    Value = { Min = 30, Max = 60, Default = math.clamp(tonumber(C.CombatNoHitRespawnTime) or 45, 30, 60) },
    Callback = function(v) C.CombatNoHitRespawnTime = v; s() end,
  })
  uSet:Slider({
    Title = "Stiffness (Density)",
    Step = 10,
    Value = { Min = 10, Max = 1000, Default = C.AntiKnockbackDensity },
    Callback = function(v) C.AntiKnockbackDensity = v; s(); T() end,
  })
  uSet:Slider({
    Title = "Search Radius",
    Step = 25,
    Value = { Min = 20, Max = 5000, Default = math.clamp(tonumber(C.MagnetRadius) or 2000, 20, 5000) },
    Callback = function(v) C.MagnetRadius = v; s() end,
  })
  uSet:Slider({
    Title = "Move Speed",
    Step = 5,
    Value = { Min = 15, Max = 40, Default = math.clamp(tonumber(C.MagnetSpeed) or 35, 15, 40) },
    Callback = function(v) C.MagnetSpeed = v; s() end,
  })
  uSet:Slider({
    Title = "Safe Distance (studs)",
    Step = 1,
    Value = { Min = 2, Max = 25, Default = C.MagnetDist },
    Callback = function(v) C.MagnetDist = v; s() end,
  })
  t.MagnetMode = uSet:Dropdown({
    Title = "Target Mode",
    Values = { "Nearest All", "Nearest Mob", "Nearest Boss" },
    Value = C.MagnetMode or "Nearest All",
    Multi = false,
    AllowNone = false,
    Callback = function(v)
      if type(v) == "table" then v = v.Title or v.Name or v.Value or next(v) end
      C.MagnetMode = tostring(v or "Nearest All")
      s()
      if Z.MagnetReset then Z.MagnetReset() end
    end,
  })
  do
    local vals = {
      "Chicken", "Sheep", "Cow", "Pig", "Wolf", "Bear", "Bat", "Skeleton", "Snail", "Silverfish",
      "Gargoyle", "Frog", "Tiger", "Crocodile", "Cobra", "Gorilla", "Moth", "Phantom Dog",
      "Chupacabra", "Specter", "Haunted Tree", "Coral Turtle", "Divecrab", "Bloomlotl", "Octopus",
      "Reef Lobster", "Coral Knight", "Crow", "Mimic", "Wraith", "King Chicken", "Spider",
      "Triple Head Cobra", "Cursed Owl", "Skullcrab", "Pumpkin Golem", "Headless Horseman",
      "Living Pumpkin", "Vex (Archmage)", "Captain Blackpowder", "Abyssor (Kraken)", "Other enemies",
    }
    Z.MAGNET_PICK_VALUES = vals
    local cur = Z.PickArray(vals, C.MagnetPick)
    t.MagnetPick = uSet:Dropdown({
      Title = "Magnet targets (none = all)",
      Values = vals,
      Value = (#cur > 0) and cur or nil,
      Multi = true,
      AllowNone = true,
      Callback = function(v) C.MagnetPick = Z.PickMap(v); s() end,
    })
  end
end

task.wait()

-- Movement
do
  local f = Z.mkTab(dd, { Title = "Movement", Icon = "move" })

  local flyBox = f:Tabbox({ Side = 1 })
  local flyMain = flyBox:Tab({ Title = "Fly" })
  local flySet = flyBox:Tab({ Title = "Settings" })

  t.FlyEnabled = flyMain:Toggle({
    Title = "Enable Fly",
    Value = C.FlyEnabled,
    Callback = function(v) G(v) end,
  })
  Z.Kb(flyMain, {
    Title = "Fly Key",
    Value = C.FlyBind,
    Callback = function(v) C.FlyBind = v; s() end,
  })
  t.FlyBtns = flyMain:Toggle({
    Title = "Up/Down buttons (mobile)",
    Value = C.FlyBtns,
    Callback = function(v)
      C.FlyBtns = v
      s()
      if x.active then x.mkButtons() end
    end,
  })
  flySet:Slider({
    Title = "Fly Speed",
    Step = 5,
    Value = { Min = 5, Max = 40, Default = C.FlySpeed },
    Callback = function(v) C.FlySpeed = v; s() end,
  })
  flySet:Slider({
    Title = "Vertical Speed",
    Step = 1,
    Value = { Min = 1, Max = 11, Default = math.clamp(tonumber(C.FlyVert) or 6, 1, 11) },
    Callback = function(v) C.FlyVert = v; s() end,
  })

  local spdBox = f:Tabbox({ Side = 2 })
  local spdMain = spdBox:Tab({ Title = "Speed" })
  local spdSet = spdBox:Tab({ Title = "Settings" })

  t.SpeedEnabled = spdMain:Toggle({
    Title = "Enable Speed",
    Value = C.SpeedEnabled,
    Callback = function(v) W(v) end,
  })
  Z.Kb(spdMain, {
    Title = "Speed Key",
    Value = C.SpeedBind,
    Callback = function(v) C.SpeedBind = v; s() end,
  })
  spdSet:Slider({
    Title = "Walk Speed",
    Step = 2,
    Value = { Min = 16, Max = 70, Default = C.WalkSpeed },
    Callback = function(v)
      C.WalkSpeed = v
      s()
      if C.SpeedEnabled then
        local ch = l.Character
        local hum = ch and ch:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = v end
      end
    end,
  })
end

task.wait()

-- Inventory
do
  local f = Z.mkTab(dd, { Title = "Inventory", Icon = "backpack" })
  local sellCatalog = {
    Common = {
      "Leather Helmet", "Leather Leggings", "Leather Boots", "Leather ChestPlate",
      "Basic Katana", "Basic Dagger", "Basic Axe", "Basic Great Axe", "Basic Great Sword",
      "Basic Hammer", "Basic Scythe", "Basic Spear", "Basic Twinblade Axe", "Primal Axe",
    },
    Rare = {
      "Iron Helmet", "Iron Leggings", "Iron Boots", "Iron ChestPlate",
      "Gold Helmet", "Gold Leggings", "Gold Boots", "Gold ChestPlate",
      "Emerald Helmet", "Emerald ChestPlate", "Emerald Leggings", "Emerald Boots",
      "Ruby Helmet", "Ruby ChestPlate", "Ruby Leggings", "Ruby Boots",
      "Diamond Helmet", "Diamond ChestPlate", "Diamond Leggings", "Diamond Boots",
      "Diamond Sword", "Emerald Hammer", "Ruby Sword", "Ruby Spear",
      "Ruby Twinblade Axe", "Rune Sword", "Quartz Hammer", "Hunter Spear",
    },
    Epic = {
      "Rune Helmet", "Rune Leggings", "Rune Boots", "Rune ChestPlate",
      "Jungle Helmet", "Jungle ChestPlate", "Jungle Leggings", "Jungle Boots",
      "Dark Helmet", "Dark ChestPlate", "Dark Leggings", "Dark Boots",
      "Sea Helmet", "Sea ChestPlate", "Sea Leggings", "Sea Boots",
      "Jungle Great Sword", "Jungle Hammer", "Dark Dagger", "Dark Axe",
      "Sea Spear", "Sea Twinblade Axe", "Phantom Katana", "Rune Greatsword",
      "Venom Dagger", "Potion Spear",
    },
    Legendary = {
      "Spider ChestPlate", "Spider Helmet", "Spider Leggings", "Spider Boots",
      "Cobra Helmet", "Cobra ChestPlate", "Cobra Leggings", "Cobra Boots",
      "Soul Helmet", "Soul ChestPlate", "Soul Leggings", "Soul Boots",
      "Cursed Helmet", "Cursed ChestPlate", "Cursed Leggings", "Cursed Boots",
      "Crab Helmet", "Crab ChestPlate", "Crab Leggings", "Crab Boots",
      "Cobra Spear", "Cursed Sword", "Cursed Greataxe", "Crab Katana",
      "Crab Spear", "Amethyst Sword", "Spider Dagger", "Coral Axe", "Royal Axe",
    },
    Godly = {
      "Chicken Crown", "Vampire Bat Helmet", "Vampire Bat ChestPlate",
      "Vampire Bat Leggings", "Vampire Bat Boots", "Cobra Twinblade Axe",
      "Crab Hammer", "Bat Greataxe", "Anchor Blade", "Coffin Blade", "Soul Scythe",
    },
  }
  local rarities = { "Common", "Rare", "Epic", "Legendary", "Godly" }
  local validSell = {}
  for _, r in ipairs(rarities) do
    for _, nm in ipairs(sellCatalog[r]) do validSell[nm] = true end
  end
  local sellSel = {}
  if type(C.AutoSellItems) == "table" then
    for _, nm in pairs(C.AutoSellItems) do
      local k = tostring(nm)
      if validSell[k] then sellSel[k] = true end
    end
  end
  local function syncSellList()
    local arr = {}
    for k in pairs(sellSel) do arr[#arr + 1] = k end
    table.sort(arr)
    C.AutoSellItems = arr
  end
  syncSellList()

  local leftBox = f:Tabbox({ Side = 1 })
  local consMain = leftBox:Tab({ Title = "Heal & Item" })
  local consSet = leftBox:Tab({ Title = "Settings" })

  do
    local ac = Z.AutoConsume
    local healNames, consNames, healIdByName, consIdByName = {}, {}, {}, {}
    if ac then
      for _, it in ipairs(ac.healItems()) do
        healNames[#healNames + 1] = it.name
        healIdByName[it.name] = it.id
      end
      for _, it in ipairs(ac.consumableItems()) do
        consNames[#consNames + 1] = it.name
        consIdByName[it.name] = it.id
      end
    end
    local function selNames(v)
      local out = {}
      if type(v) == "table" then
        for k, x2 in pairs(v) do
          if type(x2) == "boolean" then
            if x2 then out[#out + 1] = tostring(k) end
          elseif type(x2) == "string" then
            out[#out + 1] = x2
          elseif type(x2) == "table" then
            local nm = x2.Title or x2.Name or x2.Value
            if nm ~= nil then out[#out + 1] = tostring(nm) end
          end
        end
      end
      return out
    end

    t.HealEnabled = consMain:Toggle({
      Title = "Enable Auto Heal",
      Value = C.HealEnabled == true,
      Callback = function(v) if Z.AutoHeal then Z.AutoHeal(v) end end,
    })
    Z.Kb(consMain, {
      Title = "Auto Heal Key",
      Value = C.HealBind,
      Callback = function(v) C.HealBind = v; s() end,
    })
    consMain:Toggle({
      Title = "Retreat before healing",
      Value = C.HealRetreat ~= false,
      Callback = function(v) C.HealRetreat = v; s() end,
    })
    consMain:Button({
      Title = "Test heal now",
      Callback = function()
        local ok, res = pcall(function()
          if not Z.AutoConsume or not Z.AutoConsume.testHeal then return false, "Auto Heal not loaded" end
          return Z.AutoConsume.testHeal()
        end)
        local phase, reason, busy, active = "", "", false, false
        pcall(function()
          if Z.AutoConsume and Z.AutoConsume.state then
            phase, reason, busy, active = Z.AutoConsume.state()
          end
        end)
        local msg = ("result=%s info=%s | phase=%s %s busy=%s active=%s"):format(tostring(ok), tostring(res), tostring(phase), tostring(reason), tostring(busy), tostring(active))
        print("[Auto Heal] " .. msg)
        pcall(function() f:Notify({ Title = "Auto Heal test", Content = msg, Duration = 8 }) end)
      end,
    })
    consMain:Button({
      Title = "Heal debug (console)",
      Callback = function()
        local text = "(Auto Heal debug not available)"
        pcall(function()
          if Z.AutoConsume and Z.AutoConsume.debug then text = Z.AutoConsume.debug() end
        end)
        print("[Auto Heal debug]\n" .. text)
        pcall(function() f:Notify({ Title = "Auto Heal debug", Content = "printed to console", Duration = 4 }) end)
      end,
    })
    t.AutoItemEnabled = consMain:Toggle({
      Title = "Enable Auto Item",
      Value = C.AutoItemEnabled == true,
      Callback = function(v) if Z.AutoItem then Z.AutoItem(v) end end,
    })
    Z.Kb(consMain, {
      Title = "Auto Item Key",
      Value = C.AutoItemBind,
      Callback = function(v) C.AutoItemBind = v; s() end,
    })

    consSet:Slider({
      Title = "Heal at HP %",
      Step = 1,
      Value = { Min = 5, Max = 95, Default = math.clamp(tonumber(C.HealStart) or 50, 5, 95) },
      Callback = function(v) C.HealStart = v; s() end,
    })
    consSet:Slider({
      Title = "Heal until HP %",
      Step = 1,
      Value = { Min = 10, Max = 100, Default = math.clamp(tonumber(C.HealStop) or 90, 10, 100) },
      Callback = function(v) C.HealStop = v; s() end,
    })
    t.HealRetreat = consSet:Slider({
      Title = "Retreat distance (studs)",
      Step = 5,
      Value = { Min = 10, Max = 80, Default = math.clamp(tonumber(C.HealRetreatDist) or 25, 10, 80) },
      Callback = function(v) C.HealRetreatDist = v; s() end,
    })
    if #healNames > 0 then
      local sel = (ac and ac.pickDisplay and ac.pickDisplay("heal", C.HealFood)) or {}
      t.HealFood = consSet:Dropdown({
        Title = "Healing items (none = all)",
        Values = healNames,
        Value = (#sel > 0) and sel or nil,
        Multi = true,
        AllowNone = true,
        Callback = function(v)
          local out = {}
          for _, nm in ipairs(selNames(v)) do out[healIdByName[nm] or nm] = true end
          C.HealFood = out
          s()
        end,
      })
    end
    consSet:Slider({
      Title = "Auto Item interval (sec)",
      Step = 1,
      Value = { Min = 1, Max = 60, Default = math.clamp(tonumber(C.AutoItemDelay) or 5, 1, 60) },
      Callback = function(v) C.AutoItemDelay = v; s() end,
    })
    if #consNames > 0 then
      local sel = (ac and ac.pickDisplay and ac.pickDisplay("item", C.AutoItemList)) or {}
      t.AutoItemList = consSet:Dropdown({
        Title = "Items to auto-use (none = all)",
        Values = consNames,
        Value = (#sel > 0) and sel or nil,
        Multi = true,
        AllowNone = true,
        Callback = function(v)
          local out = {}
          for _, nm in ipairs(selNames(v)) do out[consIdByName[nm] or nm] = true end
          C.AutoItemList = out
          s()
        end,
      })
    end
  end

  local rightBox = f:Tabbox({ Side = 2 })
  local sellMain = rightBox:Tab({ Title = "Auto Sell" })
  local sellSet = rightBox:Tab({ Title = "Settings" })

  t.AutoSellOn = sellMain:Toggle({
    Title = "Auto Sell",
    Value = C.AutoSellOn == true,
    Callback = function(v)
      C.AutoSellOn = v
      s()
      if Z.SellInit then Z.SellInit(v) end
    end,
  })
  sellMain:Button({
    Title = "Sell now",
    Icon = "coins",
    Justify = "Center",
    Callback = function() if Z.SellNow then Z.SellNow() end end,
  })

  sellSet:Slider({
    Title = "Sell when items to sell >=",
    Step = 1,
    Value = { Min = 1, Max = 50, Default = math.clamp(tonumber(C.AutoSellMin) or 5, 1, 50) },
    Callback = function(v) C.AutoSellMin = v; s() end,
  })
  sellSet:Slider({
    Title = "Sell when free slots <=",
    Step = 1,
    Value = { Min = 0, Max = 20, Default = math.clamp(tonumber(C.AutoSellFree) or 3, 0, 20) },
    Callback = function(v) C.AutoSellFree = v; s() end,
  })
  for _, rarity in ipairs(rarities) do
    local pool, picked = sellCatalog[rarity], {}
    for _, nm in ipairs(pool) do
      if sellSel[nm] then picked[#picked + 1] = nm end
    end
    if #pool > 0 then
      sellSet:Dropdown({
        Title = rarity .. " (" .. #pool .. ")",
        Values = pool,
        Value = picked,
        Multi = true,
        AllowNone = true,
        Callback = function(v)
          for _, nm in ipairs(pool) do sellSel[nm] = nil end
          if type(v) == "table" then
            for _, item in pairs(v) do
              if type(item) == "table" then item = item.Title or item.Name or item.Value end
              item = tostring(item)
              if validSell[item] then sellSel[item] = true end
            end
          end
          syncSellList()
          s()
        end,
      })
    end
  end
end

task.wait()

-- Collect
do
  local f = Z.mkTab(dd, { Title = "Collect", Icon = "candy-cane" })

  local leftBox = f:Tabbox({ Side = 1 })
  local colMain = leftBox:Tab({ Title = "Collect" })
  local colSet = leftBox:Tab({ Title = "Settings" })

  t.AutoCollectEnabled = colMain:Toggle({
    Title = "Enable Auto Collect",
    Value = C.AutoCollectEnabled,
    Callback = function(v) R(v) end,
  })
  Z.Kb(colMain, {
    Title = "Auto Collect Key",
    Value = C.AutoCollectBind,
    Callback = function(v) C.AutoCollectBind = v; s() end,
  })
  colMain:Toggle({
    Title = "Collect all items",
    Value = C.CollectAll,
    Callback = function(v) C.CollectAll = v; s() end,
  })
  colMain:Toggle({
    Title = "Extended range",
    Value = C.CollectIgnoreRange,
    Callback = function(v) C.CollectIgnoreRange = v; s() end,
  })
  colMain:Toggle({
    Title = "Walk to drops",
    Value = C.CollectWalk,
    Callback = function(v) C.CollectWalk = v; s() end,
  })
  colMain:Toggle({
    Title = "Sweep room before leaving",
    Value = C.SweepEnabled,
    Callback = function(v) C.SweepEnabled = v; s() end,
  })

  colSet:Slider({
    Title = "Pickup Radius",
    Step = 1,
    Value = { Min = 2, Max = 50, Default = C.CollectRadius },
    Callback = function(v) C.CollectRadius = v; s() end,
  })
  colSet:Slider({
    Title = "Walk Radius",
    Step = 5,
    Value = { Min = 10, Max = 120, Default = C.CollectWalkRadius },
    Callback = function(v) C.CollectWalkRadius = v; s() end,
  })
  colSet:Slider({
    Title = "Sweep search radius",
    Step = 5,
    Value = { Min = 10, Max = 200, Default = C.SweepRadius },
    Callback = function(v) C.SweepRadius = v; s() end,
  })
  colSet:Slider({
    Title = "Wait for drops (sec)",
    Step = 1,
    Value = { Min = 0, Max = 8, Default = C.SweepGrace },
    Callback = function(v) C.SweepGrace = v; s() end,
  })
  colSet:Slider({
    Title = "Max sweep time (sec)",
    Step = 5,
    Value = { Min = 5, Max = 90, Default = C.SweepMaxTime },
    Callback = function(v) C.SweepMaxTime = v; s() end,
  })

  local rightBox = f:Tabbox({ Side = 2 })
  local fltTab = rightBox:Tab({ Title = "Filter" })
  local wepTab = rightBox:Tab({ Title = "Weapons" })

  fltTab:Dropdown({
    Title = "Whole categories",
    Values = { "Material", "Consumable", "Armor", "Weapon" },
    Value = (#C.CollectKinds > 0) and C.CollectKinds or nil,
    Multi = true,
    AllowNone = true,
    Callback = function(v)
      local out = {}
      if type(v) == "table" then
        for _, item in pairs(v) do
          if type(item) == "table" then item = item.Title or item.Name or item.Value end
          if item ~= nil then table.insert(out, tostring(item)) end
        end
      end
      C.CollectKinds = out
      s()
    end,
  })

  local function addKindDropdown(kind, label)
    local vals, map = {}, {}
    for _, it in ipairs(H) do
      if it.kind == kind then
        table.insert(vals, it.name)
        map[it.id] = true
      end
    end
    local picked = {}
    for _, id in ipairs(C.CollectItems) do
      if map[id] then table.insert(picked, g(id)) end
    end
    fltTab:Dropdown({
      Title = ("%s (%d)"):format(label, #vals),
      Values = vals,
      Value = (#picked > 0) and picked or nil,
      Multi = true,
      AllowNone = true,
      Callback = function(v)
        local out = {}
        for _, id in ipairs(C.CollectItems) do
          if not map[id] then table.insert(out, id) end
        end
        for _, id in ipairs(h(v)) do table.insert(out, id) end
        C.CollectItems = out
        s()
      end,
    })
  end
  addKindDropdown("Material", "Materials")
  addKindDropdown("Consumable", "Consumables")
  for _, it in ipairs(H) do
    if it.kind == "Chest" then
      addKindDropdown("Chest", "Chests")
      break
    end
  end

  do
    local sets = {}
    for _, k in ipairs(q) do table.insert(sets, z[k]) end
    local cur = {}
    for _, k in ipairs(C.CollectArmorSets) do
      if z[k] then table.insert(cur, z[k]) end
    end
    fltTab:Dropdown({
      Title = ("Armor sets (%d)"):format(#sets),
      Values = sets,
      Value = (#cur > 0) and cur or nil,
      Multi = true,
      AllowNone = true,
      Callback = function(v)
        local out = {}
        if type(v) == "table" then
          for _, item in pairs(v) do
            if type(item) == "table" then item = item.Title or item.Name or item.Value end
            local key = item ~= nil and y[tostring(item)]
            if key then table.insert(out, key) end
          end
        end
        C.CollectArmorSets = out
        s()
      end,
    })
    fltTab:Dropdown({
      Title = "Armor pieces (none = all)",
      Values = { "Helmet", "ChestPlate", "Leggings", "Boots" },
      Value = (#C.CollectArmorPieces > 0) and C.CollectArmorPieces or nil,
      Multi = true,
      AllowNone = true,
      Callback = function(v)
        local out = {}
        if type(v) == "table" then
          for _, item in pairs(v) do
            if type(item) == "table" then item = item.Title or item.Name or item.Value end
            if item ~= nil then table.insert(out, tostring(item)) end
          end
        end
        C.CollectArmorPieces = out
        s()
      end,
    })
  end

  do
    local wTypes = {
      { t = "Sword", title = "Swords" },
      { t = "GreatSword", title = "Great Swords" },
      { t = "Katana", title = "Katanas" },
      { t = "Dagger", title = "Daggers" },
      { t = "Axe", title = "Axes" },
      { t = "GreatAxe", title = "Great Axes" },
      { t = "TwinbladeAxe", title = "Twinblade Axes" },
      { t = "Hammer", title = "Hammers" },
      { t = "Scythe", title = "Scythes" },
      { t = "Spear", title = "Spears" },
      { t = "Bow", title = "Bows" },
    }
    for _, wt in ipairs(wTypes) do
      local vals, map = {}, {}
      for _, it in ipairs(H) do
        if it.kind == "Weapon" and it.wtype == wt.t then
          table.insert(vals, it.name)
          map[it.id] = true
        end
      end
      if #vals > 0 then
        local picked = {}
        for _, id in ipairs(C.CollectItems) do
          if map[id] then table.insert(picked, g(id)) end
        end
        wepTab:Dropdown({
          Title = ("%s (%d)"):format(wt.title, #vals),
          Values = vals,
          Value = (#picked > 0) and picked or nil,
          Multi = true,
          AllowNone = true,
          Callback = function(v)
            local out = {}
            for _, id in ipairs(C.CollectItems) do
              if not map[id] then table.insert(out, id) end
            end
            for _, id in ipairs(h(v)) do table.insert(out, id) end
            C.CollectItems = out
            s()
          end,
        })
      end
    end
  end
end

task.wait()

-- Dungeon
do
  local f = Z.mkTab(function() return Z.fold("Farm", "swords") end, { Title = "Dungeon", Icon = "castle" })

  local leftBox = f:Tabbox({ Side = 1 })
  local dgMain = leftBox:Tab({ Title = "Multi-Dungeon" })
  local dgSet = leftBox:Tab({ Title = "Settings" })

  t.DGEnabled = dgMain:Toggle({
    Title = "Enable Multi-Dungeon Farm",
    Value = C.DGEnabled,
    Callback = function(v) dgApply(v) end,
  })
  Z.Kb(dgMain, {
    Title = "Dungeon Farm Key",
    Value = C.DGBind,
    Callback = function(v) C.DGBind = v; s() end,
  })
  dgMain:Toggle({ Title = "Relative height", Value = C.DGRelTarget, Callback = function(v) C.DGRelTarget = v; s() end })
  dgMain:Toggle({ Title = "Prioritize bosses", Value = C.DGBossFirst, Callback = function(v) C.DGBossFirst = v; s() end })
  dgMain:Toggle({ Title = "Face the enemy", Value = C.DGFace, Callback = function(v) C.DGFace = v; s() end })
  dgMain:Toggle({ Title = "Lie flat", Value = C.DGProne, Callback = function(v) C.DGProne = v; s() end })
  dgMain:Toggle({ Title = "Noclip while farming", Value = C.DGNoclip, Callback = function(v) C.DGNoclip = v; s() end })
  dgMain:Toggle({ Title = "Auto join from lobby", Value = C.DGAutoJoin, Callback = function(v) C.DGAutoJoin = v; s() end })
  dgMain:Toggle({ Title = "Auto Continue reward", Value = C.DGAutoContinue, Callback = function(v) C.DGAutoContinue = v; s() end })
  dgMain:Toggle({ Title = "Auto Again (repeat)", Value = C.DGAutoAgain, Callback = function(v) C.DGAutoAgain = v; s() end })
  dgMain:Toggle({ Title = "Repeat after defeat", Value = C.DGRetryDefeat, Callback = function(v) C.DGRetryDefeat = v; s() end })

  t.DGDungeon = dgSet:Dropdown({
    Title = "Select Dungeon",
    Values = { "Auto (Any)", "Dark Dungeon", "Dracula Castle", "Sand Temple", "Inferno", "Jungle / Cobra" },
    Value = C.DGDungeon or "Auto (Any)",
    Multi = false,
    AllowNone = false,
    Callback = function(v) C.DGDungeon = v; s() end,
  })
  dgSet:Slider({
    Title = "Fly speed",
    Step = 1,
    Value = { Min = 5, Max = 40, Default = math.clamp(tonumber(C.DGSpeed) or 35, 5, 40) },
    Callback = function(v) C.DGSpeed = v; s() end,
  })
  dgSet:Slider({
    Title = "Height above enemy",
    Step = 1,
    Value = { Min = -10, Max = 20, Default = math.clamp(tonumber(C.DGHeight) or 8, -10, 20) },
    Callback = function(v) C.DGHeight = v; s() end,
  })

  local rightBox = f:Tabbox({ Side = 2 })
  local dkMain = rightBox:Tab({ Title = "Dark Dungeon" })
  local dkSet = rightBox:Tab({ Title = "Settings" })

  t.DKEnabled = dkMain:Toggle({
    Title = "Enable Dark Dungeon Farm",
    Value = C.DKEnabled,
    Callback = function(v) Yd(v) end,
  })
  Z.Kb(dkMain, {
    Title = "Dark Dungeon Farm Key",
    Value = C.DKBind,
    Callback = function(v) C.DKBind = v; s() end,
  })
  dkMain:Toggle({ Title = "Auto break Effigy", Value = C.DKEffigy, Callback = function(v) C.DKEffigy = v; s() end })
  dkMain:Toggle({ Title = "Relative height", Value = C.DKRelTarget, Callback = function(v) C.DKRelTarget = v; s() end })
  dkMain:Toggle({ Title = "Lie flat", Value = C.DKProne, Callback = function(v) C.DKProne = v; s() end })
  dkMain:Toggle({ Title = "Face the enemy", Value = C.DKFace, Callback = function(v) C.DKFace = v; s() end })
  dkMain:Toggle({ Title = "Noclip while farming", Value = C.DKNoclip, Callback = function(v) C.DKNoclip = v; s() end })
  dkMain:Toggle({ Title = "Auto advance", Value = C.DKAutoAdvance, Callback = function(v) C.DKAutoAdvance = v; s() end })
  dkMain:Toggle({ Title = "Auto repeat dungeon", Value = C.DKAutoRepeat, Callback = function(v) C.DKAutoRepeat = v; s() end })
  dkMain:Toggle({ Title = "Repeat after defeat", Value = C.DKRetryDefeat, Callback = function(v) C.DKRetryDefeat = v; s() end })

  dkSet:Slider({
    Title = "Fly speed",
    Step = 1,
    Value = { Min = 5, Max = 40, Default = math.clamp(tonumber(C.DKSpeed) or 35, 5, 40) },
    Callback = function(v) C.DKSpeed = v; s() end,
  })
  local function addDkHeight(label, key)
    dkSet:Slider({
      Title = label,
      Step = 1,
      Value = { Min = -10, Max = 20, Default = Fd(C[key]) },
      Callback = function(v) C[key] = v; s() end,
    })
  end
  addDkHeight("Shadow Dog height", "DKHeightDog")
  addDkHeight("Jumping Spider height", "DKHeightSpider")
  addDkHeight("Hellhound height", "DKHeightHound")
  addDkHeight("Voodoo Doll height", "DKHeightBoss")
  addDkHeight("Effigy height", "DKHeightEffigy")
end

task.wait()

-- Dungeon Event
do
  local f = Z.mkTab(function() return Z.fold("Farm", "swords") end, { Title = "Dungeon Event", Icon = "sparkles" })

  local leftBox = f:Tabbox({ Side = 1 })
  local evMain = leftBox:Tab({ Title = "Event Farm" })
  local evSet = leftBox:Tab({ Title = "Settings" })

  t.DEYetiEnabled = evMain:Toggle({
    Title = "Enable Yeti Boss Farm",
    Value = C.DEYetiEnabled,
    Callback = function(v) deYetiApply(v) end,
  })
  Z.Kb(evMain, {
    Title = "Yeti Boss Key",
    Value = C.DEYetiBind,
    Callback = function(v) C.DEYetiBind = v; s() end,
  })
  t.DEEnabled = evMain:Toggle({
    Title = "Enable Event Dungeon Farm",
    Value = C.DEEnabled,
    Callback = function(v) deApply(v) end,
  })
  Z.Kb(evMain, {
    Title = "Event Dungeon Key",
    Value = C.DEBind,
    Callback = function(v) C.DEBind = v; s() end,
  })
  evMain:Button({
    Title = "Fly to Yeti Peak Entrance",
    Icon = "navigation",
    Justify = "Center",
    Callback = function() if Z.FlyYetiEntrance then Z.FlyYetiEntrance() end end,
  })

  t.DEDungeon = evSet:Dropdown({
    Title = "Select Event",
    Values = { "Yeti Peak", "Christmas" },
    Value = C.DEDungeon or "Yeti Peak",
    Multi = false,
    AllowNone = false,
    Callback = function(v) C.DEDungeon = v; s() end,
  })
  evSet:Slider({
    Title = "Fly speed",
    Step = 1,
    Value = { Min = 5, Max = 40, Default = math.clamp(tonumber(C.DESpeed) or 35, 5, 40) },
    Callback = function(v) C.DESpeed = v; s() end,
  })
  evSet:Slider({
    Title = "Height above enemy",
    Step = 1,
    Value = { Min = -10, Max = 20, Default = math.clamp(tonumber(C.DEHeight) or 8, -10, 20) },
    Callback = function(v) C.DEHeight = v; s() end,
  })
  evSet:Slider({
    Title = "Behind enemy offset",
    Step = 1,
    Value = { Min = 0, Max = 15, Default = math.clamp(tonumber(C.DEOffset) or 5, 0, 15) },
    Callback = function(v) C.DEOffset = v; s() end,
  })

  local rightBox = f:Tabbox({ Side = 2 })
  local evMech = rightBox:Tab({ Title = "Mechanics" })
  local evMove = rightBox:Tab({ Title = "Movement" })

  evMech:Toggle({ Title = "Follow Grinch (ENTRANCE)", Value = C.DEGrinchFollow, Callback = function(v) C.DEGrinchFollow = v; s() end })
  evMech:Toggle({ Title = "Auto Path Xmas", Value = C.DEXmasPath, Callback = function(v) C.DEXmasPath = v; s() end })
  evMech:Toggle({ Title = "Boss Nutcracker King", Value = C.DENutcracker, Callback = function(v) C.DENutcracker = v; s() end })
  evMech:Toggle({ Title = "Auto join from lobby", Value = C.DEAutoJoin, Callback = function(v) C.DEAutoJoin = v; s() end })
  evMech:Toggle({ Title = "Auto Continue reward", Value = C.DEAutoContinue, Callback = function(v) C.DEAutoContinue = v; s() end })
  evMech:Toggle({ Title = "Auto Again (repeat)", Value = C.DEAutoAgain, Callback = function(v) C.DEAutoAgain = v; s() end })
  evMech:Toggle({ Title = "Repeat after defeat", Value = C.DERetryDefeat, Callback = function(v) C.DERetryDefeat = v; s() end })

  evMove:Toggle({ Title = "Relative height", Value = C.DERelTarget, Callback = function(v) C.DERelTarget = v; s() end })
  evMove:Toggle({ Title = "Face the enemy", Value = C.DEFace, Callback = function(v) C.DEFace = v; s() end })
  evMove:Toggle({ Title = "Lie flat", Value = C.DEProne, Callback = function(v) C.DEProne = v; s() end })
  evMove:Toggle({ Title = "Noclip while farming", Value = C.DENoclip, Callback = function(v) C.DENoclip = v; s() end })
end

task.wait()

-- Heroes
do
  local f = Z.mkTab(function() return Z.fold("Farm", "swords") end, { Title = "Heroes", Icon = "wand" })

  local vexBox = f:Tabbox({ Side = 1 })
  local vexMain = vexBox:Tab({ Title = "Vex" })
  local vexSet = vexBox:Tab({ Title = "Settings" })

  t.VXEnabled = vexMain:Toggle({
    Title = "Enable Vex Farm",
    Value = C.VXEnabled,
    Callback = function(v) cd(v) end,
  })
  Z.Kb(vexMain, {
    Title = "Vex Farm Key",
    Value = C.VXBind,
    Callback = function(v) C.VXBind = v; s() end,
  })
  vexMain:Toggle({ Title = "Auto repeat (Rift Key)", Value = C.VXAutoRift, Callback = function(v) C.VXAutoRift = v; s() end })
  vexMain:Toggle({ Title = "Starfall escape", Value = C.VXSafe, Callback = function(v) C.VXSafe = v; s() end })
  vexMain:Toggle({ Title = "Lie flat", Value = C.VXProne, Callback = function(v) C.VXProne = v; s() end })
  vexMain:Toggle({ Title = "Face the boss", Value = C.VXFace, Callback = function(v) C.VXFace = v; s() end })

  vexSet:Slider({
    Title = "Height above Vex",
    Step = 1,
    Value = { Min = 0, Max = 10, Default = Id(C.VXHeight) },
    Callback = function(v) C.VXHeight = v; s() end,
  })
  vexSet:Slider({
    Title = "Fly speed",
    Step = 1,
    Value = { Min = 5, Max = 20, Default = math.clamp(tonumber(C.VXSpeed) or 20, 5, 20) },
    Callback = function(v) C.VXSpeed = v; s() end,
  })

  local cpBox = f:Tabbox({ Side = 2 })
  local cpMain = cpBox:Tab({ Title = "Captain" })
  local cpSet = cpBox:Tab({ Title = "Settings" })

  t.CPEnabled = cpMain:Toggle({
    Title = "Enable Captain Auto Kill",
    Value = C.CPEnabled,
    Callback = function(v) Ed(v) end,
  })
  Z.Kb(cpMain, {
    Title = "Captain Auto Kill Key",
    Value = C.CPBind,
    Callback = function(v) C.CPBind = v; s() end,
  })
  cpMain:Toggle({ Title = "Lie flat", Value = C.CPProne, Callback = function(v) C.CPProne = v; s() end })
  cpMain:Toggle({ Title = "Face the boss", Value = C.CPFace, Callback = function(v) C.CPFace = v; s() end })

  cpSet:Slider({
    Title = "Fly speed",
    Step = 1,
    Value = { Min = 5, Max = 30, Default = math.clamp(tonumber(C.CPSpeed) or 20, 5, 30) },
    Callback = function(v) C.CPSpeed = v; s() end,
  })
  cpSet:Slider({
    Title = "Height above Captain",
    Step = 1,
    Value = { Min = 0, Max = 10, Default = math.clamp(tonumber(C.CPHeight) or 8, 0, 10) },
    Callback = function(v) C.CPHeight = v; s() end,
  })
end

task.wait()

-- Misc
do
  local f = Z.mkTab(dd, { Title = "Misc", Icon = "gauge" })

  local leftBox = f:Tabbox({ Side = 1 })
  local miscMain = leftBox:Tab({ Title = "Misc" })
  local miscSet = leftBox:Tab({ Title = "Settings" })

  t.PerfMode = miscMain:Toggle({ Title = "Performance Mode", Value = C.PerfMode == true, Callback = function(v) Z.PerfMode(v) end })
  t.FpsBoost = miscMain:Toggle({ Title = "Boost FPS", Value = C.FpsBoost == true, Callback = function(v) Z.FpsBoost(v) end })
  t.RenderReduce = miscMain:Toggle({ Title = "Reduce Rendering", Value = C.RenderReduce == true, Callback = function(v) Z.RenderReduce(v) end })
  t.AutoEquipEnabled = miscMain:Toggle({ Title = "Auto Equip Weapon", Value = C.AutoEquipEnabled == true, Callback = function(v) Z.AutoEquipWeapon(v) end })
  t.InfJumpEnabled = miscMain:Toggle({ Title = "Enable Infinite Jump", Value = C.InfJumpEnabled, Callback = function(v) Q(v) end })
  Z.Kb(miscMain, { Title = "Inf Jump Key", Value = C.InfJumpBind, Callback = function(v) C.InfJumpBind = v; s() end })
  t.NoclipEnabled = miscMain:Toggle({ Title = "Enable Noclip", Value = C.NoclipEnabled, Callback = function(v) N(v) end })
  Z.Kb(miscMain, { Title = "Noclip Key", Value = C.NoclipBind, Callback = function(v) C.NoclipBind = v; s() end })
  t.AutoLootEnabled = miscMain:Toggle({ Title = "Auto Loot (skip reward)", Value = C.AutoLootEnabled, Callback = function(v) C.AutoLootEnabled = v; s() end })
  t.AutoFixStuckEnabled = miscMain:Toggle({
    Title = "Auto Fix Stuck",
    Value = C.AutoFixStuckEnabled == true,
    Callback = function(v) if Z.AutoFixStuck then Z.AutoFixStuck(v) end end,
  })
  miscMain:Button({
    Title = "Fix Stuck",
    Icon = "life-buoy",
    Justify = "Center",
    Callback = function() if Z.FixStuck then pcall(Z.FixStuck) end end,
  })
  Z.Kb(miscMain, {
    Title = "Fix Stuck Key",
    Value = C.FixStuckBind,
    Callback = function(v) C.FixStuckBind = v; s() end,
  })

  miscSet:Slider({
    Title = "Stuck detect time (s)",
    Step = 0.5,
    Value = { Min = 1, Max = 15, Default = math.clamp(tonumber(C.AutoFixStuckDelay) or 4, 1, 15) },
    Callback = function(v) C.AutoFixStuckDelay = v; s() end,
  })

  local lootSec = f:Section({ Title = "Loot farmed", Side = 2 })
  lootSec:Button({
    Title = "Reset Loot Stats",
    Icon = "rotate-ccw",
    Justify = "Center",
    Callback = function() getgenv().kw_loot = { coins = 0, xp = 0, items = {} } end,
  })
  t.LootStatsPar = lootSec:Paragraph({ Title = "Total", Desc = "Nothing yet" })
  local lastLineCnt = 1
  local function setLootText(txt, lineCnt)
    local cur = t.LootStatsPar
    if lineCnt ~= lastLineCnt then
      local ok, np = pcall(function() return lootSec:Paragraph({ Title = "Total", Desc = txt }) end)
      if ok and np then
        if cur then pcall(function() cur:Destroy() end) end
        t.LootStatsPar = np
        lastLineCnt = lineCnt
        return
      end
    end
    if cur then pcall(function() cur:SetDesc(txt) end) end
  end

  KILL.spawn(function()
    local filePath = V .. "/lootstats.json"
    local gv = getgenv()
    if type(gv.kw_loot) ~= "table" then
      gv.kw_loot = { coins = 0, xp = 0, items = {} }
      pcall(function()
        if isfile(filePath) then
          local dec = Y:JSONDecode(readfile(filePath))
          if type(dec) == "table" and type(dec.items) == "table" then
            gv.kw_loot = { coins = tonumber(dec.coins) or 0, xp = tonumber(dec.xp) or 0, items = dec.items }
          end
        end
      end)
    end
    local reg
    pcall(function()
      reg = require(((F:WaitForChild("Inventory_Engine", 30)):WaitForChild("Modules", 30)):WaitForChild("ItemRegistry", 30))
    end)
    local function dispName(id)
      local ok, res = pcall(function() return reg and reg[id] and reg[id].Display end)
      if ok and type(res) == "string" and res ~= "" then return res end
      return tostring(id)
    end
    local function fmtNum(n)
      local str = (((tostring(math.floor(tonumber(n) or 0))):reverse()):gsub("(%d%d%d)", "%1,")):reverse()
      return str:gsub("^,", "")
    end
    local dirty = true
    local d1, d2 = {}, {}
    local function takeDup(tbl, k, n)
      local rec = tbl[k]
      if rec and os.clock() - rec.t < 120 and rec.n > 0 then
        local take = math.min(rec.n, n)
        rec.n = rec.n - take
        return take
      end
      return 0
    end
    local function addDup(tbl, k, n)
      local rec = tbl[k]
      if not rec or os.clock() - rec.t >= 120 then
        rec = { n = 0, t = 0 }
        tbl[k] = rec
      end
      rec.n = rec.n + n
      rec.t = os.clock()
    end
    local function addItem(id, n)
      local lt = gv.kw_loot
      lt.items[id] = (tonumber(lt.items[id]) or 0) + n
      dirty = true
    end
    pcall(function()
      local rem = ((F:WaitForChild("Reward_Engine", 30)):WaitForChild("Remotes", 30)):WaitForChild("ShowRewardPopup", 30)
      KILL.track(rem.OnClientEvent:Connect(function(list)
        if type(list) ~= "table" then return end
        for _, it in ipairs(list) do
          if type(it) == "table" then
            local lt = gv.kw_loot
            local amt = tonumber(it.Amount) or 1
            if it.Kind == "Coins" then
              lt.coins = (tonumber(lt.coins) or 0) + amt
              dirty = true
            elseif it.Kind == "XP" then
              lt.xp = (tonumber(lt.xp) or 0) + math.max(amt, tonumber(it.Boosted) or 0)
              dirty = true
            elseif (it.Kind == "Item" or it.Kind == "Weapon") and it.Id then
              local id = tostring(it.Id)
              local rem2 = amt - takeDup(d2, id, amt)
              if rem2 > 0 then
                addItem(id, rem2)
                addDup(d1, id, rem2)
              end
            end
          end
        end
      end))
    end)
    pcall(function()
      local rem = ((F:WaitForChild("UI_Engine", 30)):WaitForChild("Remotes", 30)):WaitForChild("NewItemPickup", 30)
      KILL.track(rem.OnClientEvent:Connect(function(list)
        if type(list) ~= "table" then return end
        if list.id then list = { list } end
        for _, it in ipairs(list) do
          if type(it) == "table" and it.id then
            local id = tostring(it.id)
            local amt = tonumber(it.count) or 1
            local rem2 = amt - takeDup(d1, id, amt)
            if rem2 > 0 then
              addItem(id, rem2)
              addDup(d2, id, rem2)
            end
          end
        end
      end))
    end)
    local prevRef, savedAt = nil, 0
    while task.wait(1) do
      local lt = gv.kw_loot
      if lt ~= prevRef then prevRef = lt; dirty = true end
      if dirty then
        dirty = false
        local lines = {}
        if (tonumber(lt.coins) or 0) > 0 then lines[#lines + 1] = "Coins: " .. fmtNum(lt.coins) end
        if (tonumber(lt.xp) or 0) > 0 then lines[#lines + 1] = "XP: " .. fmtNum(lt.xp) end
        local arr = {}
        for id, cnt in pairs(lt.items) do arr[#arr + 1] = { dispName(id), tonumber(cnt) or 0 } end
        table.sort(arr, function(a, b2)
          if a[2] ~= b2[2] then return a[2] > b2[2] end
          return a[1] < b2[1]
        end)
        for idx = 1, math.min(#arr, 25) do
          lines[#lines + 1] = arr[idx][1] .. " x" .. fmtNum(arr[idx][2])
        end
        if #arr > 25 then lines[#lines + 1] = "... +" .. (#arr - 25) .. " more" end
        local txt = #lines > 0 and table.concat(lines, "\n") or "Nothing yet"
        setLootText(txt, math.max(#lines, 1))
        if os.clock() - savedAt > 5 then
          savedAt = os.clock()
          pcall(function()
            if not isfolder(V) then makefolder(V) end
            writefile(filePath, Y:JSONEncode(lt))
          end)
        else
          dirty = true
        end
      end
    end
  end)

  KILL.spawn(function()
    local ok, mod = pcall(function()
      local re = F:WaitForChild("Reward_Engine", 30)
      local mods = re and re:WaitForChild("Modules", 30)
      local rs = mods and mods:WaitForChild("RewardScreen", 30)
      return rs and require(rs)
    end)
    local gv = getgenv()
    if gv.kw_rewardHook then return end
    if not ok or type(mod) ~= "table" or type(mod.Show) ~= "function" then
      gv.kw_rewardHook = true
      KILL.spawn(function()
        local pg = l:WaitForChild("PlayerGui", 30)
        local sg = pg and pg:WaitForChild("RewardScreen", 30)
        if not (sg and sg:IsA("ScreenGui")) then return end
        local vim = game:GetService("VirtualInputManager")
        local pts = { { 0.5, 0.5 }, { 0.5, 0.92 }, { 0.08, 0.92 }, { 0.92, 0.08 } }
        local idx, last = 0, 0
        while task.wait(0.1) do
          if C.AutoLootEnabled and sg.Enabled then
            if os.clock() - last > 0.3 then
              last = os.clock()
              idx = idx % #pts + 1
              pcall(function()
                local vp = workspace.CurrentCamera.ViewportSize
                local px, py = vp.X * pts[idx][1], vp.Y * pts[idx][2]
                vim:SendMouseButtonEvent(px, py, 0, true, game, 0)
                vim:SendMouseButtonEvent(px, py, 0, false, game, 0)
              end)
            end
          else
            last = 0
          end
        end
      end)
      return
    end
    gv.kw_rewardHook = true
    local origShow = mod.Show
    local function skipShow(objs, cb, opts)
      if C.AutoLootEnabled and type(opts) == "table" and opts.pages then
        task.delay(0.25, function()
          if type(objs) == "table" then
            for _, obj in ipairs(objs) do
              if typeof(obj) == "Instance" and obj:IsA("GuiObject") then
                local done = false
                if cb then done = pcall(cb, obj) end
                if not done then pcall(function() obj:Destroy() end) end
              end
            end
          end
        end)
        return true
      end
      return false
    end
    local hooked = false
    if type(hookfunction) == "function" then
      pcall(function()
        local prev
        prev = hookfunction(origShow, function(objs, cb, opts)
          if skipShow(objs, cb, opts) then return end
          return prev(objs, cb, opts)
        end)
        hooked = type(prev) == "function"
      end)
    end
    if not hooked then
      pcall(function()
        mod.Show = function(objs, cb, opts)
          if skipShow(objs, cb, opts) then return end
          return origShow(objs, cb, opts)
        end
      end)
    end
  end)
end

task.wait()

-- Settings
do
  local c = Z.mkTab(dd, { Title = "Settings", Icon = "settings" })

  local menuBox = c:Tabbox({ Side = 1 })
  local menuMain = menuBox:Tab({ Title = "Menu" })
  local menuSet = menuBox:Tab({ Title = "Settings" })

  Z.Kb(menuMain, {
    Title = "Menu Toggle Key",
    Value = C.MenuBind,
    Callback = function(v)
      C.MenuBind = v
      s()
      pcall(function() dd:SetToggleKey(Enum.KeyCode[v] or Enum.KeyCode.Zero) end)
    end,
  })
  t.NotifyEnabled = menuMain:Toggle({
    Title = "Notifications",
    Value = C.NotifyEnabled == true,
    Callback = function(v) C.NotifyEnabled = v; s() end,
  })
  if not Z.Mobile then
    t.KeyWidget = menuMain:Toggle({
      Title = "Keybind UI (drag me)",
      Value = C.KeyWidget == true,
      Callback = function(v)
        C.KeyWidget = v
        s()
        local kw = t.KW
        if kw and kw.refresh then pcall(kw.refresh) end
      end,
    })
  end
  t.AutoHideMenu = menuMain:Toggle({
    Title = "Hide menu on load",
    Value = C.AutoHideMenu == true,
    Callback = function(v)
      C.AutoHideMenu = v
      s()
      local key = (C.MenuBind == "Zero" and "0") or tostring(C.MenuBind or "0")
      pcall(function()
        c:Notify({ Title = "Hide menu on load", Content = v and ("Menu will start hidden. Press [" .. key .. "] to open.") or "Menu will open on load.", Duration = 3, Force = true })
      end)
    end,
  })
  t.AutoExec = menuMain:Toggle({
    Title = "Auto execute after teleport",
    Value = C.AutoExec == true,
    Callback = function(v)
      C.AutoExec = v
      s()
      if v then
        local ok2, msg = false, nil
        if Z.QueueExec then ok2, msg = Z.QueueExec() end
        if ok2 then
          c:Notify({ Title = "Auto Execute", Content = "Queued for the next server.", Duration = 3 })
        else
          c:Notify({ Title = "Auto Execute", Content = tostring(msg or "queue_on_teleport is not supported here."), Duration = 4 })
        end
      elseif Z.ClearQueue then
        pcall(Z.ClearQueue)
      end
    end,
  })
  menuMain:Button({
    Title = "Reset accent (red)",
    Icon = "rotate-ccw",
    Justify = "Center",
    Callback = function()
      C.AccentCol = "DC3232"
      if Z.SetAccent then pcall(Z.SetAccent, "DC3232") end
      if t.AccentCol then
        pcall(function()
          if t.AccentCol.Set then t.AccentCol:Set(Color3.fromRGB(220, 50, 50), false) end
        end)
      end
      s()
    end,
  })
  menuMain:Button({
    Title = "Kill Script",
    Icon = "power",
    Risky = true,
    Justify = "Center",
    Callback = function() if Z.Kill then Z.Kill() end end,
  })

  do
    local function accClean(v)
      local hx = tostring(v or ""):gsub("[^%x]", "")
      if #hx ~= 6 then return "DC3232" end
      return hx:upper()
    end
    local function accColor(hx)
      return Color3.fromRGB(tonumber(hx:sub(1, 2), 16), tonumber(hx:sub(3, 4), 16), tonumber(hx:sub(5, 6), 16))
    end
    local function accHex(col)
      return string.format("%02X%02X%02X", math.floor(col.R * 255 + 0.5), math.floor(col.G * 255 + 0.5), math.floor(col.B * 255 + 0.5))
    end
    local ok = pcall(function()
      t.AccentCol = menuSet:Colorpicker({
        Title = "Menu accent color",
        Default = accColor(accClean(C.AccentCol)),
        Callback = function(col)
          if typeof(col) == "Color3" then
            local hx = accHex(col)
            C.AccentCol = hx
            if Z.SetAccent then pcall(Z.SetAccent, hx) end
            s()
          end
        end,
      })
    end)
    if not ok then
      t.AccentCol = menuSet:Input({
        Title = "Menu accent (hex RRGGBB)",
        Value = accClean(C.AccentCol),
        Placeholder = "DC3232",
        Callback = function(v)
          local hx = tostring(v or ""):gsub("[^%x]", "")
          if #hx == 6 then
            hx = hx:upper()
            C.AccentCol = hx
            if Z.SetAccent then pcall(Z.SetAccent, hx) end
            s()
          end
        end,
      })
    end
  end
  t.AutoExecURL = menuSet:Input({
    Title = "Script URL",
    Value = tostring(C.AutoExecURL or ""),
    Placeholder = "https://...",
    Callback = function(v)
      C.AutoExecURL = tostring(v or "")
      s()
      if C.AutoExec and Z.QueueExec then pcall(Z.QueueExec) end
    end,
  })

  local espBox = c:Tabbox({ Side = 1 })
  local espMain = espBox:Tab({ Title = "ESP" })
  local espSet = espBox:Tab({ Title = "Settings" })

  t.EspEntityEnabled = espMain:Toggle({ Title = "Entity ESP", Value = C.EspEntityEnabled == true, Callback = function(v) Z.EntityEsp(v) end })
  t.EspEntityMob = espMain:Toggle({ Title = "Mobs", Value = C.EspEntityMob ~= false, Callback = function(v) C.EspEntityMob = v; s(); Z.EntityEspTick() end })
  t.EspEntityBoss = espMain:Toggle({ Title = "Bosses", Value = C.EspEntityBoss ~= false, Callback = function(v) C.EspEntityBoss = v; s(); Z.EntityEspTick() end })
  t.EspEntityHero = espMain:Toggle({ Title = "Heroes", Value = C.EspEntityHero ~= false, Callback = function(v) C.EspEntityHero = v; s(); Z.EntityEspTick() end })
  t.EspEntityPlayer = espMain:Toggle({ Title = "Enemy players", Value = C.EspEntityPlayer ~= false, Callback = function(v) C.EspEntityPlayer = v; s(); Z.EntityEspTick() end })
  t.EspPortals = espMain:Toggle({ Title = "Portal ESP", Value = C.EspPortals, Callback = function(v) Z.PortalEsp(v) end })
  espMain:Toggle({ Title = "Vex portal", Value = C.EspVex == true, Callback = function(v) C.EspVex = v; s() end })
  espMain:Toggle({ Title = "Abyssor portal", Value = C.EspKraken == true, Callback = function(v) C.EspKraken = v; s() end })
  t.EspArrows = espMain:Toggle({ Title = "Portal arrows", Value = C.EspArrows, Callback = function(v) Z.PortalArrows(v) end })

  local espCols = { EspVexCol = "36E07A", EspKrakenCol = "2F8CFF" }
  local function cleanHex(v, fb)
    local hx = tostring(v or ""):gsub("[^%x]", "")
    return (#hx == 6) and hx or fb
  end
  local function hexToCol(hx)
    return Color3.fromRGB(tonumber(hx:sub(1, 2), 16), tonumber(hx:sub(3, 4), 16), tonumber(hx:sub(5, 6), 16))
  end
  local function colToHex(col)
    return string.format("%02X%02X%02X", math.floor(col.R * 255 + 0.5), math.floor(col.G * 255 + 0.5), math.floor(col.B * 255 + 0.5))
  end
  espMain:Button({
    Title = "Reset ESP colors",
    Icon = "rotate-ccw",
    Justify = "Center",
    Callback = function()
      for k, hx in pairs(espCols) do
        C[k] = hx
        local ctrl = t["Col_" .. k]
        if ctrl then
          pcall(function()
            if ctrl.Set then ctrl:Set(hexToCol(hx))
            elseif ctrl.Update then ctrl:Update(hexToCol(hx)) end
          end)
        end
      end
      s()
      c:Notify({ Title = "ESP", Content = "Colors reset.", Duration = 2 })
    end,
  })

  espSet:Slider({
    Title = "Entity max distance",
    Step = 50,
    Value = { Min = 50, Max = 5000, Default = math.clamp(tonumber(C.EspEntityDist) or 1000, 50, 5000) },
    Callback = function(v) C.EspEntityDist = v; s(); Z.EntityEspTick() end,
  })
  espSet:Slider({
    Title = "Portal max distance",
    Step = 50,
    Value = { Min = 100, Max = 5000, Default = math.clamp(tonumber(C.EspDist) or 1000, 100, 5000) },
    Callback = function(v) C.EspDist = v; s() end,
  })
  espSet:Slider({
    Title = "Arrow ring radius (px)",
    Step = 10,
    Value = { Min = 40, Max = 300, Default = math.clamp(tonumber(C.EspArrowR) or 90, 40, 300) },
    Callback = function(v) C.EspArrowR = v; s() end,
  })
  espSet:Slider({
    Title = "Arrow max distance",
    Step = 500,
    Value = { Min = 500, Max = 20000, Default = math.clamp(tonumber(C.EspArrowD) or 15000, 500, 20000) },
    Callback = function(v) C.EspArrowD = v; s() end,
  })
  local function addEspColor(title, key)
    local ok = pcall(function()
      t["Col_" .. key] = espSet:Colorpicker({
        Title = title,
        Default = hexToCol(cleanHex(C[key], espCols[key])),
        Callback = function(col)
          if typeof(col) == "Color3" then C[key] = colToHex(col); s() end
        end,
      })
    end)
    if not ok then
      espSet:Input({
        Title = title .. " (hex)",
        Value = cleanHex(C[key], espCols[key]),
        Placeholder = "RRGGBB",
        Callback = function(v)
          local hx = tostring(v or ""):gsub("[^%x]", "")
          if #hx == 6 then C[key] = hx:upper(); s() end
        end,
      })
    end
  end
  addEspColor("Vex portal color", "EspVexCol")
  addEspColor("Abyssor portal color", "EspKrakenCol")

  local cfgBox = c:Tabbox({ Side = 2 })
  local cfgMain = cfgBox:Tab({ Title = "Configs" })
  local cfgSet = cfgBox:Tab({ Title = "Settings" })

  local cfgName = cfgSet:Input({ Title = "Config name", Value = "", Placeholder = "e.g. farm-main" })
  local cfgPick = cfgSet:Dropdown({ Title = "Select config", Values = { "(no configs)" }, Value = "(no configs)" })
  local function cfgSelected()
    local v = cfgPick and cfgPick.Value
    if type(v) == "table" then v = v[1] end
    v = tostring(v or "")
    if v == "(no configs)" then return "" end
    return v
  end
  local function cfgCurrent()
    return cfgClean(cfgName and cfgName.Value or "")
  end
  local cfgDesc = cfgMain:Paragraph({ Title = "", Desc = "" })
  local function cfgRefresh(pick)
    local list = cfgList()
    local vals = {}
    if #list == 0 then
      vals = { "(no configs)" }
    else
      for _, name in ipairs(list) do vals[#vals + 1] = name end
    end
    pcall(function() cfgPick:SetValues(vals) end)
    local auto = cfgAutoloadName()
    if #list == 0 then
      pcall(function() cfgPick:Set("(no configs)", false) end)
    elseif pick and pick ~= "" then
      pcall(function() cfgPick:Set(pick, false) end)
    else
      pcall(function() cfgPick:Set(list[1], false) end)
    end
    cfgDesc:SetTitle("Autoload: " .. (auto ~= "" and auto or "none"))
    cfgDesc:SetDesc("Stored configs: " .. tostring(#list))
  end
  local function cfgDone(title, msg)
    task.defer(function() c:Notify({ Title = title, Content = msg, Duration = 3 }) end)
  end
  local function cfgConfirm(title, desc, label, risky, onConfirm)
    local real = Z.Win and Z.Win._real
    if not (real and type(real.AddDialog) == "function") then
      onConfirm()
      return
    end
    local id = ("cfg_%d_%d"):format(math.floor(os.clock() * 1000) % 1e7, math.random(1, 9999))
    pcall(function()
      real:AddDialog(id, {
        Title = title,
        Description = desc,
        AutoDismiss = true,
        OutsideClickDismiss = true,
        FooterButtons = {
          { Title = "Cancel", Variant = "Secondary", Order = 1 },
          { Title = label, Variant = risky and "Destructive" or "Primary", Order = 2, Callback = function() onConfirm() end },
        },
      })
    end)
  end

  cfgMain:Button({
    Title = "Save new / current",
    Icon = "save",
    Justify = "Center",
    Callback = function()
      local nm = cfgCurrent()
      if not nm then c:Notify({ Title = "Config", Content = "Enter a config name first.", Duration = 3 }) return end
      local function doSave()
        local ok2, res = cfgSave(nm)
        if ok2 then cfgRefresh(nm); cfgDone("Config", "Saved: " .. tostring(res))
        else c:Notify({ Title = "Config", Content = tostring(res), Duration = 3 }) end
      end
      if isfile(cfgPath(nm)) then
        cfgConfirm("Overwrite config?", ("Replace \"%s\" with current settings?"):format(nm), "Overwrite", false, doSave)
      else
        doSave()
      end
    end,
  })
  cfgMain:Button({
    Title = "Load selected",
    Icon = "download",
    Justify = "Center",
    Callback = function()
      local nm = cfgSelected()
      if nm == "" then c:Notify({ Title = "Config", Content = "Select a config first.", Duration = 3 }) return end
      if not isfile(cfgPath(nm)) then c:Notify({ Title = "Config", Content = "Config not found.", Duration = 3 }) return end
      cfgConfirm("Load config?", ("Stop running features and apply \"%s\"?"):format(nm), "Load", false, function()
        if Z.StopAll then pcall(Z.StopAll) end
        local ok2, res = cfgLoad(nm)
        if not ok2 then c:Notify({ Title = "Config", Content = tostring(res), Duration = 3 }) return end
        if Z.Restore then pcall(Z.Restore) end
        cfgRefresh(nm)
        cfgDone("Config", "Loaded: " .. tostring(res))
      end)
    end,
  })
  cfgMain:Button({
    Title = "Overwrite selected",
    Icon = "file-down",
    Justify = "Center",
    Callback = function()
      local nm = cfgSelected()
      if nm == "" then c:Notify({ Title = "Config", Content = "Select a config first.", Duration = 3 }) return end
      if not isfile(cfgPath(nm)) then c:Notify({ Title = "Config", Content = "Config not found.", Duration = 3 }) return end
      cfgConfirm("Overwrite config?", ("Replace \"%s\" with current settings?"):format(nm), "Overwrite", true, function()
        local ok2, res = cfgSave(nm)
        if ok2 then cfgRefresh(nm); cfgDone("Config", "Overwritten: " .. tostring(res))
        else c:Notify({ Title = "Config", Content = tostring(res), Duration = 3 }) end
      end)
    end,
  })
  cfgMain:Button({
    Title = "Delete selected",
    Icon = "trash-2",
    Risky = true,
    Justify = "Center",
    Callback = function()
      local nm = cfgSelected()
      if nm == "" then c:Notify({ Title = "Config", Content = "Select a config first.", Duration = 3 }) return end
      if not isfile(cfgPath(nm)) then c:Notify({ Title = "Config", Content = "Config not found.", Duration = 3 }) return end
      cfgConfirm("Delete config?", ("Delete \"%s\" permanently?"):format(nm), "Delete", true, function()
        local ok2, res = cfgDelete(nm)
        if ok2 then cfgRefresh(); cfgDone("Config", "Deleted: " .. tostring(nm))
        else c:Notify({ Title = "Config", Content = tostring(res), Duration = 3 }) end
      end)
    end,
  })
  cfgMain:Button({
    Title = "Set autoload",
    Icon = "pin",
    Justify = "Center",
    Callback = function()
      local nm = cfgSelected()
      if nm == "" then c:Notify({ Title = "Config", Content = "Select a config first.", Duration = 3 }) return end
      if not isfile(cfgPath(nm)) then c:Notify({ Title = "Config", Content = "Config not found.", Duration = 3 }) return end
      local cur = cfgAutoloadName()
      cfgConfirm("Set autoload?", (cur ~= "" and ("Change autoload from \"%s\" to \"%s\"?"):format(cur, nm)) or ("Autoload \"%s\" on rejoin/teleport?"):format(nm), "Set autoload", false, function()
        local ok2, res = cfgAutoloadSet(nm)
        if ok2 then cfgRefresh(nm); cfgDone("Config", "Autoload: " .. tostring(nm))
        else c:Notify({ Title = "Config", Content = tostring(res), Duration = 3 }) end
      end)
    end,
  })
  cfgMain:Button({
    Title = "Clear autoload",
    Icon = "pin-off",
    Justify = "Center",
    Callback = function()
      local cur = cfgAutoloadName()
      if cur == "" then c:Notify({ Title = "Config", Content = "No autoload config is set.", Duration = 3 }) return end
      cfgConfirm("Clear autoload?", ("Stop autoloading \"%s\"?"):format(cur), "Clear", false, function()
        cfgAutoloadSet(nil)
        cfgRefresh()
        cfgDone("Config", "Autoload cleared")
      end)
    end,
  })
  cfgMain:Button({
    Title = "Refresh config list",
    Icon = "refresh-cw",
    Justify = "Center",
    Callback = function()
      cfgRefresh()
      cfgDone("Config", "List refreshed")
    end,
  })

  cfgRefresh()
end
