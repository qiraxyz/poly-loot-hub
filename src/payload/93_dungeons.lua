-- 93_dungeons: shared dungeon GUI/lobby helpers and general multi-dungeon auto farm
local dgApply, dgStatus do
  local gs = game:GetService("GuiService")
  local okVim, vim = pcall(function() return game:GetService("VirtualInputManager") end)
  if not okVim then vim = nil end

  local function norm(s)
    return (tostring(s or ""):lower():gsub("[%s_%-]", ""))
  end
  Z._norm = norm

  local function findGuiPath(path)
    local node = l:FindFirstChildOfClass("PlayerGui")
    for _, name in ipairs(path) do
      node = node and node:FindFirstChild(name)
    end
    return node
  end
  Z._findGuiPath = findGuiPath

  local function reallyShown(o)
    if not o then return false end
    local n = o
    while n do
      if n:IsA("GuiObject") and not n.Visible then return false end
      if n:IsA("LayerCollector") then
        if not n.Enabled then return false end
        break
      end
      n = n.Parent
    end
    return o.AbsoluteSize.X > 0 and o.AbsoluteSize.Y > 0
  end
  Z._reallyShown = reallyShown

  local SIGNALS = { "Activated", "MouseButton1Down", "MouseButton1Up", "MouseButton1Click" }
  local function clickGui(btn)
    if not btn then return false end
    if firesignal and btn:IsA("GuiButton") then
      local fired = false
      for _, sname in ipairs(SIGNALS) do
        local ok = pcall(function() firesignal(btn[sname]) end)
        if ok then fired = true end
      end
      if fired then return true end
    end
    if getconnections and btn:IsA("GuiButton") then
      local n = 0
      for _, sname in ipairs(SIGNALS) do
        local ok, conns = pcall(function() return getconnections(btn[sname]) end)
        if ok and type(conns) == "table" then
          for _, conn in ipairs(conns) do
            pcall(function() conn:Fire() end)
            n = n + 1
          end
        end
      end
      if n > 0 then return true end
    end
    local gui = btn:FindFirstAncestorWhichIsA("LayerCollector")
    if not vim then return false end
    local center = btn.AbsolutePosition + btn.AbsoluteSize * 0.5
    if not (gui and gui:IsA("ScreenGui") and gui.IgnoreGuiInset) then
      center = center + gs:GetGuiInset()
    end
    pcall(function()
      vim:SendMouseButtonEvent(center.X, center.Y, 0, true, game, 0)
      task.wait(0.05)
      vim:SendMouseButtonEvent(center.X, center.Y, 0, false, game, 0)
    end)
    return true
  end
  Z._clickGui = clickGui

  local function inLobby()
    local btn = findGuiPath({ "DungeonLobby", "Launch", "Start", "Btn" })
    if not btn then return false end
    local gui = btn:FindFirstAncestorWhichIsA("LayerCollector")
    if gui and not gui.Enabled then return false end
    local n = btn
    while n and n ~= gui do
      if n:IsA("GuiObject") and not n.Visible then return false end
      n = n.Parent
    end
    return true
  end
  Z._inLobby = inLobby

  local LOBBY_ALIAS = {
    ["Yeti Peak"] = { "A_Grinch", "Grinch", "YetiPeak", "Yeti" },
    ["Christmas"] = { "A_Xmas", "Xmas", "Christmas" },
    ["Dark Dungeon"] = { "A_Dark", "Dark", "DarkDungeon" },
    ["Dracula Castle"] = { "A_Dracula", "Dracula", "DraculaCastle" },
    ["Sand Temple"] = { "A_Sand", "Sand", "SandTemple", "Desert" },
    ["Inferno"] = { "A_Inferno", "Inferno", "Volcano", "Magma" },
    ["Jungle / Cobra"] = { "A_Cobra", "A_Jungle", "Cobra", "Jungle" },
  }

  local function findLobbyEntry(choice)
    local list = findGuiPath({ "DungeonLobby", "Select", "Body", "ListView", "ListMask", "List" })
    if not list then return nil end
    local aliases = LOBBY_ALIAS[choice] or { choice }
    for _, key in ipairs(aliases) do
      local child = list:FindFirstChild(key)
      if child then
        return child:FindFirstChild("Btn") or child
      end
    end
    local want = norm(choice)
    for _, child in ipairs(list:GetChildren()) do
      if child:IsA("GuiObject") then
        local cname = norm(child.Name)
        if cname ~= "" and (cname:find(want, 1, true) or want:find(cname, 1, true)) then
          return child:FindFirstChild("Btn") or child
        end
        for _, desc in ipairs(child:GetDescendants()) do
          if desc:IsA("TextLabel") or desc:IsA("TextButton") then
            local txt = norm(desc.Text)
            if txt ~= "" and (txt:find(want, 1, true) or want:find(txt, 1, true)) then
              return child:FindFirstChild("Btn") or child
            end
          end
        end
      end
    end
    return nil
  end
  Z._findLobbyEntry = findLobbyEntry

  -- Auto Continue Reward & Auto Again UI clicker
  KILL.spawn(function()
    local lastCont, lastAgain = 0, 0
    while task.wait(0.25) do
      local now = os.clock()
      if C.DGAutoContinue or C.DEAutoContinue then
        local btn = findGuiPath({ "RewardScreen", "Main", "Footer", "Continue" })
        if btn and reallyShown(btn) and (now - lastCont) >= 1.0 then
          lastCont = now
          pcall(clickGui, btn)
        end
      end
      if C.DGAutoAgain or C.DEAutoAgain then
        local inDun = (not inLobby()) and (
          workspace:FindFirstChild("XmasDungeon_Chain") ~= nil
          or l:GetAttribute("DungeonRun") ~= nil
          or l:GetAttribute("DraculaCastleRun") ~= nil
          or l:GetAttribute("HDRun") ~= nil
          or findGuiPath({ "DungeonHud" }) ~= nil
        )
        if inDun then
          local btn = findGuiPath({ "DungeonHud", "Result", "Again" })
          if btn and reallyShown(btn) and (now - lastAgain) >= 1.0 then
            lastAgain = now
            pcall(clickGui, btn)
          end
        end
      end
    end
  end)

  -- General Multi-Dungeon Auto Farm (uses A.Active / A.Step in 80_movement.lua)
  local BOSS_KW = {
    "boss", "king", "dracula", "voodoo", "sandworm", "scarab", "inferno",
    "demon", "magma", "cobra", "guardian", "warden", "golem", "kraken",
    "pirate", "mage", "skeletonking", "ancientelephant", "steelrhino", "titanscorpion",
  }

  local function isBossModel(m, hum)
    if b:HasTag(m, "Boss") or b:HasTag(m, "WorldBoss") or b:HasTag(m, "DungeonBoss")
      or b:HasTag(m, "Combatant") or (hum and b:HasTag(hum, "Combatant")) then
      return true
    end
    if m:GetAttribute("IsBoss") == true or m:GetAttribute("Boss") == true or m:GetAttribute("_Boss") == true then
      return true
    end
    local nm = norm(m:GetAttribute("CharacterId") or m:GetAttribute("Animal") or m.Name)
    for _, kw in ipairs(BOSS_KW) do
      if nm:find(kw, 1, true) then
        return true
      end
    end
    return false
  end

  local st = {
    goal = nil,
    goalY = nil,
    face = nil,
    targetY = nil,
    stop = 0,
    lastDir = nil,
    status = "Idle",
    lastJoinAt = 0,
  }

  local function inStdDungeon()
    if e.Active then return false end
    if inLobby() then return false end
    if workspace:FindFirstChild("XmasDungeon_Chain") ~= nil then return false end
    if w.Active or e.Active then return false end
    if l:GetAttribute("DungeonRun") ~= nil or l:GetAttribute("DraculaCastleRun") ~= nil then
      return true
    end
    if findGuiPath({ "DungeonHud" }) ~= nil and l:GetAttribute("HDRun") == nil then
      return true
    end
    return false
  end

  local function groundYOf(m, p)
    local gy = tonumber(m:GetAttribute("_GroundY"))
    if gy then return gy end
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    local ex = { m }
    if l.Character then table.insert(ex, l.Character) end
    local live = workspace:FindFirstChild("Animal_Live")
    if live then table.insert(ex, live) end
    rp.FilterDescendantsInstances = ex
    local res = workspace:Raycast(p + Vector3.new(0, 2, 0), Vector3.new(0, -300, 0), rp)
    return res and res.Position.Y or p.Y
  end

  local function findTargets(origin)
    local out = {}
    local seen = {}
    local rm = workspace:FindFirstChild("RuntimeMounts")
    local ch = l.Character
    local function add(m)
      if seen[m] then return end
      seen[m] = true
      if not (m and m:IsA("Model") and m.Parent) then return end
      if m == ch or c:GetPlayerFromCharacter(m) then return end
      if rm and m:IsDescendantOf(rm) then return end
      local hum = m:FindFirstChildOfClass("Humanoid")
      local hp = tonumber(m:GetAttribute("Health"))
      if (hp and hp <= 0) or m:GetAttribute("_Dying") or (hum and hum.Health <= 0) then return end
      local root = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
      local pos = root and root.Position or m:GetPivot().Position
      if not pos then return end
      local d2 = Vector3.new(pos.X - origin.X, 0, pos.Z - origin.Z).Magnitude
      if d2 <= 800 then
        table.insert(out, { m = m, p = pos, d = d2, boss = isBossModel(m, hum) })
      end
    end
    local live = workspace:FindFirstChild("Animal_Live")
    local ag = live and live:FindFirstChild("Aggressors")
    if ag then
      for _, m in ipairs(ag:GetChildren()) do add(m) end
    end
    for _, tag in ipairs({ "Mob", "Combatant" }) do
      for _, item in ipairs(b:GetTagged(tag)) do
        local m = item:IsA("Humanoid") and item.Parent or item
        add(m)
      end
    end
    return out
  end

  local function tickDungeon()
    local ch = l.Character
    local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
    if not C.DGEnabled or not hrp then
      A.Active = false
      st.status = "Off"
      return
    end
    if not inStdDungeon() then
      A.Active = false
      if inLobby() then
        st.status = C.DGAutoJoin and "In lobby (auto-joining)" or "In lobby"
      else
        st.status = "Waiting for dungeon"
      end
      return
    end

    A.Active = true
    st.goal, st.goalY, st.face, st.targetY, st.stop = nil, nil, nil, nil, 0
    local pos = hrp.Position
    local list = findTargets(pos)
    local best, bestBoss, bd1, bd2 = nil, nil, math.huge, math.huge
    for _, item in ipairs(list) do
      if item.boss and item.d < bd2 then
        bestBoss, bd2 = item, item.d
      end
      if item.d < bd1 then
        best, bd1 = item, item.d
      end
    end
    local pick = (C.DGBossFirst and bestBoss) or best
    if pick then
      O()
      local h = math.clamp(tonumber(C.DGHeight) or 8, -10, 20)
      local gy = C.DGRelTarget and pick.p.Y or groundYOf(pick.m, pick.p)
      st.targetY = gy + h
      st.goal = Vector3.new(pick.p.X, 0, pick.p.Z)
      st.face = pick.p
      st.status = "Farming: " .. tostring(pick.m:GetAttribute("Animal") or pick.m.Name)
      return
    end

    local sw = u()
    if type(sw) == "table" then
      st.goal = Vector3.new(sw.pos.X, 0, sw.pos.Z)
      st.goalY = sw.pos.Y + 2
      st.stop = 1
      J(sw)
      st.status = "Collecting drops"
      return
    end

    st.goalY = pos.Y
    st.status = "Waiting for enemies"
  end

  function A.Step(hrp, spd)
    spd = math.clamp(tonumber(C.DGSpeed) or 35, 5, 40)
    local p = hrp.Position
    local ty = st.goalY or st.targetY
    if not ty then return nil end
    local vy = math.clamp((ty - p.Y) * 6, -spd, spd)
    local hv = Vector3.zero
    if st.goal then
      local flat = Vector3.new(st.goal.X - p.X, 0, st.goal.Z - p.Z)
      local dist = flat.Magnitude
      if dist > st.stop + 0.1 then
        hv = flat.Unit * math.min(spd, (dist - st.stop) * 8)
      end
    end
    local dir = st.lastDir
    if st.face then
      local flat = Vector3.new(st.face.X - p.X, 0, st.face.Z - p.Z)
      if flat.Magnitude > 1.5 then dir = flat.Unit end
    elseif hv.Magnitude > 1 then
      dir = hv.Unit
    end
    if not dir then
      local lv = d.CFrame.LookVector
      local flat = Vector3.new(lv.X, 0, lv.Z)
      dir = flat.Magnitude > 0.01 and flat.Unit or Vector3.new(0, 0, -1)
    end
    st.lastDir = dir
    local cf = nil
    if st.face and C.DGProne then
      cf = CFrame.lookAt(p, p + dir) * CFrame.Angles(-math.pi / 2, 0, 0)
    elseif st.face and C.DGFace then
      cf = CFrame.lookAt(p, p + dir)
    end
    local vel = hv + Vector3.new(0, vy, 0)
    if vel.Magnitude > spd then vel = vel.Unit * spd end
    return vel, cf
  end

  KILL.spawn(function()
    while task.wait(0.1) do
      pcall(tickDungeon)
      if A.Active then pcall(U) end
    end
  end)

  KILL.spawn(function()
    while task.wait(0.2) do
      local nc = C.DGEnabled and C.DGNoclip and A.Active
      pcall(K.farmNoclip, "DG", nc and true or false)
    end
  end)

  KILL.spawn(function()
    while task.wait(0.5) do
      if C.DGEnabled and C.DGAutoJoin and inLobby() and not (C.DEEnabled and C.DEAutoJoin) then
        local choice = tostring(C.DGDungeon or "Auto (Any)")
        if choice ~= "Auto (Any)" and (os.clock() - st.lastJoinAt) >= 6 then
          local selBtn = findLobbyEntry(choice)
          if selBtn then
            st.lastJoinAt = os.clock()
            pcall(clickGui, selBtn)
            task.wait(1.5)
            local sb = findGuiPath({ "DungeonLobby", "Launch", "Start", "Btn" })
            if sb then pcall(clickGui, sb) end
          end
        end
      end
    end
  end)

  local function applyGeneral(on)
    C.DGEnabled = on and true or false
    s()
    if C.DGEnabled then
      U()
      if not C.AutoAttackEnabled then
        L(true)
        j("AutoAttackEnabled", true)
      end
    else
      A.Active = false
      K.farmNoclip("DG", false)
      fd()
    end
    f:Notify({
      Title = "Dungeon Farm",
      Content = C.DGEnabled and "Activated (works inside standard dungeons)" or "Deactivated",
      Duration = 2,
    })
  end

  function Z.DungeonGeneral(v)
    applyGeneral(v)
    j("DGEnabled", C.DGEnabled)
  end

  dgApply = applyGeneral
  dgStatus = function() return st.status end
end
