-- 57_fix_stuck: Misc Fix Stuck button and Auto Fix Stuck monitor
local FixStuck do
  local state = {
    anchor = nil,
    stillSince = nil,
    lastAttempt = -1e9,
  }

  local function notify(content)
    pcall(function()
      f:Notify({
        Title = "Fix Stuck",
        Content = content,
        Duration = 2,
      })
    end)
  end

  local function getCharacter()
    local char = l.Character
    if not char then return nil end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp and char.PrimaryPart then
      hrp = char.PrimaryPart
    end
    if not hum or not hrp then return nil end
    return char, hum, hrp
  end

  local function newOverlapParams(char)
    local ok, params = pcall(function()
      if OverlapParams and OverlapParams.new then
        return OverlapParams.new()
      end
      return nil
    end)
    if not ok or not params then return nil end
    pcall(function()
      params.FilterDescendantsInstances = { char }
      params.FilterType = Enum.RaycastFilterType.Exclude
    end)
    return params
  end

  local function isSpotFree(hrp, params, pos)
    if not params then return true end
    local ok, parts = pcall(function()
      local size = hrp.Size
      if not size then
        size = Vector3.new(4, 5, 4)
      end
      local probe = Vector3.new(
        math.max(size.X * 0.85, 1),
        math.max(size.Y * 0.85, 1),
        math.max(size.Z * 0.85, 1)
      )
      return workspace:GetPartBoundsInBox(CFrame.new(pos), probe, params)
    end)
    if not ok or type(parts) ~= "table" then
      return true
    end
    for _, part in ipairs(parts) do
      local collide = true
      pcall(function()
        collide = part.CanCollide ~= false
      end)
      if collide then
        return false
      end
    end
    return true
  end

  local function findFreeSpot(char, hrp)
    local params = newOverlapParams(char)
    local p = hrp.Position
    local upOffsets = { 4, 8, 12, 16, 24 }
    for _, dy in ipairs(upOffsets) do
      local cand = Vector3.new(p.X, p.Y + dy, p.Z)
      if isSpotFree(hrp, params, cand) then
        return cand
      end
    end
    local sideOffsets = {
      { 6, 2, 0 }, { -6, 2, 0 }, { 0, 2, 6 }, { 0, 2, -6 },
      { 6, 2, 6 }, { 6, 2, -6 }, { -6, 2, 6 }, { -6, 2, -6 },
    }
    for _, d in ipairs(sideOffsets) do
      local cand = Vector3.new(p.X + d[1], p.Y + d[2], p.Z + d[3])
      if isSpotFree(hrp, params, cand) then
        return cand
      end
    end
    return Vector3.new(p.X, p.Y + 8, p.Z)
  end

  local function moveCharacter(char, hrp, target)
    local delta = target - hrp.Position
    local moved = false
    pcall(function()
      if char.PivotTo then
        char:PivotTo(char:GetPivot() + delta)
        moved = true
      end
    end)
    if not moved then
      pcall(function()
        hrp.CFrame = hrp.CFrame + delta
        moved = true
      end)
    end
    return moved
  end

  local function clearMotion(char, hum, hrp)
    local flying = C.FlyEnabled == true or C.MagnetFarmEnabled == true
    pcall(function() hum.Sit = false end)
    if not flying then
      pcall(function() hum.PlatformStand = false end)
      pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
    end
    pcall(function()
      hrp.AssemblyLinearVelocity = Vector3.zero
      hrp.AssemblyAngularVelocity = Vector3.zero
      hrp.Velocity = Vector3.zero
      hrp.RotVelocity = Vector3.zero
    end)
    pcall(function()
      for _, d in ipairs(char:GetDescendants()) do
        if d:IsA("BasePart") then
          d.AssemblyLinearVelocity = Vector3.zero
          d.AssemblyAngularVelocity = Vector3.zero
        end
      end
    end)
  end

  local function doUnstuck(silent)
    local char, hum, hrp = getCharacter()
    if not char then
      if not silent then notify("No active character") end
      return false
    end
    if hum.Health <= 0 then
      if not silent then notify("Character is respawning") end
      return false
    end

    clearMotion(char, hum, hrp)
    local ok = pcall(function()
      local target = findFreeSpot(char, hrp)
      if not moveCharacter(char, hrp, target) then
        error("could not move character")
      end
      clearMotion(char, hum, hrp)
    end)
    if not ok then
      local p = hrp.Position
      moveCharacter(char, hrp, Vector3.new(p.X, p.Y + 8, p.Z))
      clearMotion(char, hum, hrp)
    end

    state.anchor = nil
    state.stillSince = nil
    state.lastAttempt = os.clock()
    if not silent then notify("Character unstuck") end
    return true
  end

  local function autoTick()
    if C.AutoFixStuckEnabled ~= true then
      state.anchor = nil
      state.stillSince = nil
      return
    end
    -- Auto Heal holds the character still while drinking; do not teleport it.
    if Z._healActive and os.clock() < (Z._healHoldUntil or 0) then
      state.anchor = nil
      state.stillSince = nil
      return
    end
    local char, hum, hrp = getCharacter()
    if not char or hum.Health <= 0 then
      state.anchor = nil
      state.stillSince = nil
      return
    end
    local now = os.clock()
    local pos = hrp.Position

    local seated = false
    pcall(function() seated = hum.Sit == true end)
    local stateName = ""
    pcall(function() stateName = tostring(hum:GetState()) end)
    local airborne = (stateName:find("Jumping", 1, true) ~= nil)
      or (stateName:find("Freefall", 1, true) ~= nil)
    local moving = false
    pcall(function()
      moving = hum.MoveDirection.Magnitude > 0.1
    end)

    if seated or airborne or not moving then
      state.anchor = pos
      state.stillSince = nil
      return
    end

    local delay = math.clamp(tonumber(C.AutoFixStuckDelay) or 4, 1, 15)
    if not state.anchor or state.stillSince == nil then
      state.anchor = pos
      state.stillSince = now
      return
    end

    local delta = pos - state.anchor
    if delta.Magnitude > 0.75 then
      state.anchor = pos
      state.stillSince = now
      return
    end
    if (now - state.stillSince) < delay then return end
    if (now - state.lastAttempt) < 3 then return end

    state.anchor = pos
    state.stillSince = now
    if doUnstuck(true) then
      notify("Auto-unstuck triggered")
    end
  end

  function Z.FixStuck(silent)
    return doUnstuck(silent == true)
  end

  function Z.AutoFixStuck(on)
    on = on and true or false
    C.AutoFixStuckEnabled = on
    state.anchor = nil
    state.stillSince = nil
    state.lastAttempt = -1e9
    s()
    j("AutoFixStuckEnabled", on)
    notify(on and "Auto Fix Stuck activated" or "Auto Fix Stuck deactivated")
  end

  KILL.spawn(function()
    while task.wait(0.25) do
      if C.AutoFixStuckEnabled == true then
        pcall(autoTick)
      else
        state.anchor = nil
        state.stillSince = nil
      end
    end
  end)

  FixStuck = {
    run = doUnstuck,
    tick = autoTick,
  }
end
