-- 93b_dungeon_event: Dungeon Event (Yeti Boss, Yeti Peak / Grinch, Xmas Dungeon / Nutcracker King)
local deApply, deYetiApply, deStatus do
  local norm = Z._norm
  local findGuiPath = Z._findGuiPath
  local reallyShown = Z._reallyShown
  local clickGui = Z._clickGui
  local inLobby = Z._inLobby
  local findLobbyEntry = Z._findLobbyEntry

  local YETI_PEAK_POS = Vector3.new(-39995, 903, 54001)
  local BOSS_SAFE = Vector3.new(-39154, 903, 41996)
  local XMAS_TARGETS = {
    [1] = { Vector3.new(-40075, 903, 42000), Vector3.new(-39865, 903, 41999) },
    [2] = Vector3.new(-39737, 903, 42006),
    [3] = Vector3.new(-39605, 926, 42029),
    [5] = Vector3.new(-39285, 903, 41995),
    [6] = Vector3.new(-39154, 903, 41996),
  }

  local YETI_KW = { "yeti", "thegrinch", "grinch", "yulemammoth", "nutcracker", "presentboss", "yulecat" }

  local function isEventBossName(nm, kwList)
    local n = norm(nm)
    if n == "" then return false end
    for _, kw in ipairs(kwList) do
      if n:find(kw, 1, true) then return true end
    end
    return false
  end

  local function inXmas()
    local chain = workspace:FindFirstChild("XmasDungeon_Chain") or workspace:FindFirstChild("XmasDungeon_Chain", true)
    if chain and chain:FindFirstChild("DungeonCheckpoint", true) then return true end
    -- Overworld keeps XmasDungeonGate / XmasDungeon_Gifts, an enabled DungeonHud
    -- and XmasBossBar, so a name/GUI check is true everywhere and hijacks the
    -- open-world farm. Require a real dungeon run first, then Xmas evidence:
    -- a live Xmas boss, or the Xmas room area (93b XMAS_TARGETS, Y ~903; Yeti
    -- Peak is the same height but Z ~54000).
    if inLobby() then return false end
    if not (Z.InDungeon and Z.InDungeon()) then return false end
    if Z._xmasAnimals and Z._xmasAnimals() then return true end
    local hrp = l.Character and l.Character:FindFirstChild("HumanoidRootPart")
    local p = hrp and hrp.Position
    if p and math.abs(p.Y - 903) < 250 and p.Z > 38000 and p.Z < 46000 and p.X > -42000 and p.X < -37000 then
      return true
    end
    return false
  end

  local function grinchEntrance()
    local live = workspace:FindFirstChild("Animal_Live")
    local ag = live and live:FindFirstChild("Aggressors")
    if not ag then return nil end
    for _, m in ipairs(ag:GetChildren()) do
      if m:IsA("Model")
        and norm(m:GetAttribute("Animal")) == "thegrinch"
        and m:GetAttribute("_State") == "ENTRANCE" then
        local hum = m:FindFirstChildOfClass("Humanoid")
        local hp = tonumber(m:GetAttribute("Health"))
        if not ((hp and hp <= 0) or m:GetAttribute("_Dying") or (hum and hum.Health <= 0)) then
          local part = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
          if part then return m, part end
        end
      end
    end
    return nil
  end

  local function inYetiPeak()
    if inXmas() or inLobby() then return false end
    if l:GetAttribute("DungeonRun") ~= nil then return true end
    if grinchEntrance() ~= nil then return true end
    return false
  end

  local function bossInvulnerable()
    local node = findGuiPath({ "XmasBossBar", "Side", "Bar", "Target", "Invulnerable" })
    return reallyShown(node)
  end

  local function getRoom()
    local rv = l:GetAttribute("DungeonRoom")
    if rv == nil and l.Character then
      rv = l.Character:GetAttribute("DungeonRoom")
    end
    return tonumber(rv)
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

  local function scanEnemies(origin, maxRange, onlyYetiEvent)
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
      local an = tostring(m:GetAttribute("Animal") or "")
      local cid = tostring(m:GetAttribute("CharacterId") or "")
      local isYetiExact = norm(an):find("yeti", 1, true) ~= nil or norm(cid):find("yeti", 1, true) ~= nil or norm(m.Name):find("yeti", 1, true) ~= nil
      local isEv = isYetiExact or isEventBossName(an, YETI_KW) or isEventBossName(cid, YETI_KW) or isEventBossName(m.Name, YETI_KW)
      if onlyYetiEvent and not isEv then return end
      local root = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
      local pos = root and root.Position or m:GetPivot().Position
      if not pos then return end
      local d2 = Vector3.new(pos.X - origin.X, 0, pos.Z - origin.Z).Magnitude
      if d2 <= maxRange then
        table.insert(out, {
          m = m,
          part = root,
          p = pos,
          d = d2,
          yeti = isYetiExact,
          ev = isEv,
          an = norm(an),
        })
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

  local st = {
    goal = nil,
    goalY = nil,
    face = nil,
    targetY = nil,
    stop = 0,
    lastDir = nil,
    groundHold = false,
    enteringYeti = false,
    enteredJob = nil,
    stage = {},
    lastRoom = nil,
    lastJoinAt = 0,
    status = "Idle",
  }

  local function setTargetGoal(item, pos, behindDist)
    local h = math.clamp(tonumber(C.DEHeight) or 8, -10, 20)
    local gy = C.DERelTarget and item.p.Y or groundYOf(item.m, item.p)
    st.targetY = gy + h
    if behindDist > 0 and item.part then
      local behind = (item.part.CFrame * CFrame.new(0, 0, behindDist)).Position
      st.goal = Vector3.new(behind.X, 0, behind.Z)
    else
      st.goal = Vector3.new(item.p.X, 0, item.p.Z)
    end
    st.face = item.p
    st.stop = 0.5
  end

  local function tickEvent()
    local ch = l.Character
    local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
    if not (C.DEEnabled or C.DEYetiEnabled) or not hrp then
      e.Active = false
      st.groundHold = false
      st.status = "Off"
      return
    end

    local pos = hrp.Position
    st.goal, st.goalY, st.face, st.targetY, st.stop, st.groundHold = nil, nil, nil, nil, 0, false

    -- Priority 1: Nutcracker King invulnerable safe-ground mechanic in Xmas Dungeon (Room >= 6)
    local xmasOn = inXmas()
    local room = getRoom()
    if xmasOn ~= true then
      st.stage = {}
      st.lastRoom = nil
    elseif room and st.lastRoom and room < st.lastRoom then
      st.stage = {}
    end
    if xmasOn then st.lastRoom = room end

    if C.DEEnabled and xmasOn and C.DENutcracker and (room or 0) >= 6 then
      local list = scanEnemies(pos, 600, false)
      local nut = nil
      for _, item in ipairs(list) do
        if item.an == "nutcrackerking" then
          nut = item
          break
        end
      end
      if nut and bossInvulnerable() then
        e.Active = true
        local flat = Vector3.new(BOSS_SAFE.X - pos.X, 0, BOSS_SAFE.Z - pos.Z).Magnitude
        if flat > 4 then
          st.goal = Vector3.new(BOSS_SAFE.X, 0, BOSS_SAFE.Z)
          st.goalY = BOSS_SAFE.Y + 2
          st.stop = 1
          st.status = "Nutcracker invulnerable: flying to safe spot"
        else
          st.groundHold = true
          st.status = "Nutcracker invulnerable: waiting on ground"
        end
        return
      elseif nut then
        e.Active = true
        setTargetGoal(nut, pos, tonumber(C.DEOffset) or 0)
        st.status = "Farming Boss: Nutcracker King"
        return
      end
    end

    -- Priority 2: Grinch ENTRANCE follow
    if C.DEEnabled and C.DEGrinchFollow then
      local gm, gpart = grinchEntrance()
      if gm and gpart then
        e.Active = true
        local behind = (gpart.CFrame * CFrame.new(0, 0, 10)).Position
        st.goal = Vector3.new(behind.X, 0, behind.Z)
        st.goalY = behind.Y + 2
        st.face = gpart.Position
        st.stop = 0.5
        st.status = "Following Grinch (ENTRANCE)"
        return
      end
    end

    -- Priority 3: Standalone Yeti Boss Auto Farm (works anywhere Yeti/Event boss spawns)
    if C.DEYetiEnabled then
      local list = scanEnemies(pos, 2000, true)
      local bestYeti, bestEv, d1, d2 = nil, nil, math.huge, math.huge
      for _, item in ipairs(list) do
        if item.yeti and item.d < d1 then bestYeti, d1 = item, item.d end
        if item.ev and item.d < d2 then bestEv, d2 = item, item.d end
      end
      local pick = bestYeti or bestEv
      if pick then
        e.Active = true
        setTargetGoal(pick, pos, tonumber(C.DEOffset) or 0)
        st.status = "Farming Yeti Boss: " .. tostring(pick.m:GetAttribute("Animal") or pick.m.Name)
        return
      elseif not C.DEEnabled then
        e.Active = false
        st.status = "Yeti Boss: searching"
        return
      end
    end

    if not C.DEEnabled then
      e.Active = false
      st.status = "Off"
      return
    end

    -- Priority 4: Xmas Dungeon Auto Path & Mobs
    if xmasOn then
      e.Active = true
      local mobs = scanEnemies(pos, 140, false)
      if #mobs > 0 then
        table.sort(mobs, function(a, b2) return a.d < b2.d end)
        setTargetGoal(mobs[1], pos, tonumber(C.DEOffset) or 0)
        st.status = "Xmas Mob: " .. tostring(mobs[1].m:GetAttribute("Animal") or mobs[1].m.Name)
        return
      end
      if C.DEXmasPath and room then
        if room == 4 then
          local all4 = scanEnemies(pos, 800, false)
          local mam = nil
          for _, item in ipairs(all4) do
            if item.an == "yulemammoth" then mam = item break end
          end
          local pick = mam or all4[1]
          if pick then
            setTargetGoal(pick, pos, tonumber(C.DEOffset) or 0)
            st.status = "Xmas Room 4: Yule Mammoth"
            return
          end
        end
        local wp = XMAS_TARGETS[room]
        if wp then
          local dest = wp
          local count = 1
          if type(wp) == "table" then
            count = #wp
            local idx = st.stage[room] or 1
            dest = wp[idx] or wp[count]
          end
          local gap = (dest - pos).Magnitude
          if gap <= 6 and (st.stage[room] or 1) < count then
            st.stage[room] = (st.stage[room] or 1) + 1
            dest = wp[st.stage[room]]
          end
          st.goal = Vector3.new(dest.X, 0, dest.Z)
          st.goalY = dest.Y + 3
          st.stop = 1
          st.status = ("Xmas Room %d path"):format(room)
          return
        end
      end
      st.goalY = pos.Y
      st.status = "Xmas Dungeon active"
      return
    end

    -- Priority 5: Yeti Peak Entrance + Farming
    if C.DEDungeon == "Yeti Peak" and inYetiPeak() then
      e.Active = true
      local mobs = scanEnemies(pos, 800, false)
      if #mobs > 0 then
        st.enteredJob = game.JobId
        st.enteringYeti = false
        table.sort(mobs, function(a, b2)
          if a.ev ~= b2.ev then return a.ev end
          return a.d < b2.d
        end)
        setTargetGoal(mobs[1], pos, tonumber(C.DEOffset) or 0)
        st.status = "Yeti Peak: " .. tostring(mobs[1].m:GetAttribute("Animal") or mobs[1].m.Name)
        return
      end
      if st.enteredJob ~= game.JobId or st.enteringYeti then
        local gap = (YETI_PEAK_POS - pos).Magnitude
        if gap <= 8 then
          st.enteredJob = game.JobId
          st.enteringYeti = false
          st.goalY = pos.Y
          st.status = "Yeti Peak: arrived"
        else
          st.goal = Vector3.new(YETI_PEAK_POS.X, 0, YETI_PEAK_POS.Z)
          st.goalY = YETI_PEAK_POS.Y + 2
          st.stop = 1
          st.status = ("Yeti Peak: flying in (%d studs)"):format(math.floor(gap))
        end
        return
      end
      st.goalY = pos.Y
      st.status = "Yeti Peak: waiting for spawn"
      return
    end

    e.Active = false
    st.status = inLobby() and (C.DEAutoJoin and "In lobby (auto-joining)" or "In lobby") or "Waiting for event"
  end

  function e.Step(hrp, spd)
    if st.groundHold then
      return nil, nil, true
    end
    spd = math.clamp(tonumber(C.DESpeed) or 35, 5, 40)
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
    if st.face and C.DEProne then
      cf = CFrame.lookAt(p, p + dir) * CFrame.Angles(-math.pi / 2, 0, 0)
    elseif st.face and C.DEFace then
      cf = CFrame.lookAt(p, p + dir)
    end
    local vel = hv + Vector3.new(0, vy, 0)
    if vel.Magnitude > spd then vel = vel.Unit * spd end
    return vel, cf, false
  end

  KILL.spawn(function()
    while task.wait(0.1) do
      pcall(tickEvent)
      if e.Active and not st.groundHold then pcall(U) end
    end
  end)

  KILL.spawn(function()
    while task.wait(0.2) do
      local nc = (C.DEEnabled or C.DEYetiEnabled) and e.Active and not st.groundHold and (C.DENoclip or st.enteringYeti or (C.DEDungeon == "Yeti Peak" and st.enteredJob ~= game.JobId and inYetiPeak()))
      pcall(K.farmNoclip, "DE", nc and true or false)
    end
  end)

  KILL.spawn(function()
    while task.wait(0.5) do
      if C.DEEnabled and C.DEAutoJoin and inLobby() then
        local choice = tostring(C.DEDungeon or "Yeti Peak")
        if (choice == "Yeti Peak" or choice == "Christmas") and (os.clock() - st.lastJoinAt) >= 6 then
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

  local function applyEvent(on)
    C.DEEnabled = on and true or false
    s()
    if C.DEEnabled then
      U()
      if not C.AutoAttackEnabled then
        L(true)
        j("AutoAttackEnabled", true)
      end
    elseif not C.DEYetiEnabled then
      e.Active = false
      st.groundHold = false
      st.enteringYeti = false
      K.farmNoclip("DE", false)
      fd()
    end
    f:Notify({
      Title = "Dungeon Event",
      Content = C.DEEnabled and "Activated" or "Deactivated",
      Duration = 2,
    })
  end

  local function applyYeti(on)
    C.DEYetiEnabled = on and true or false
    s()
    if C.DEYetiEnabled then
      U()
      if not C.AutoAttackEnabled then
        L(true)
        j("AutoAttackEnabled", true)
      end
    elseif not C.DEEnabled then
      e.Active = false
      st.groundHold = false
      K.farmNoclip("DE", false)
      fd()
    end
    f:Notify({
      Title = "Yeti Boss Farm",
      Content = C.DEYetiEnabled and "Activated (targets Yeti & Event bosses)" or "Deactivated",
      Duration = 2,
    })
  end

  function Z.DungeonEvent(v)
    applyEvent(v)
    j("DEEnabled", C.DEEnabled)
  end

  function Z.YetiBoss(v)
    applyYeti(v)
    j("DEYetiEnabled", C.DEYetiEnabled)
  end

  function Z.FlyYetiEntrance()
    st.enteredJob = nil
    st.enteringYeti = true
    if not C.DEEnabled then
      applyEvent(true)
      j("DEEnabled", true)
    end
  end

  deApply = applyEvent
  deYetiApply = applyYeti
  deStatus = function() return st.status end
end
