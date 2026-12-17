-- 55_perf: Misc Performance Mode and Boost FPS (restorable client-side tweaks)
local Perf do
  local EFFECT_CLASSES = {
    BlurEffect = true,
    BloomEffect = true,
    SunRaysEffect = true,
    ColorCorrectionEffect = true,
    DepthOfFieldEffect = true,
  }
  local EMITTER_CLASSES = {
    ParticleEmitter = true,
    Smoke = true,
    Fire = true,
    Sparkles = true,
    Trail = true,
    Beam = true,
    PointLight = true,
    SpotLight = true,
    SurfaceLight = true,
  }

  local state = {
    snapped = false,
    light = nil,
    terrain = nil,
    lightSaved = {},
    terrainSaved = {},
    effects = {},
    emitters = {},
    conns = {},
    effectsActive = false,
    emittersActive = false,
    emitterBusy = false,
    emitterDirty = false,
    qualityApplied = false,
    qualitySaved = nil,
    userQualitySaved = nil,
    hasQuality = false,
    hasUserQuality = false,
    renderSaved = nil,
    hasRender = false,
  }

  local function getLighting()
    local ok, lgt = pcall(function() return game:GetService("Lighting") end)
    return ok and lgt or nil
  end

  local function getTerrain()
    local ok, ter = pcall(function() return workspace.Terrain end)
    return ok and ter or nil
  end

  local function getSettings()
    if type(settings) ~= "function" then return nil, nil end
    local ok, st = pcall(settings)
    if not ok or not st then return nil, nil end
    local ok2, rendering = pcall(function() return st.Rendering end)
    if ok2 and rendering then return st, rendering end
    return st, nil
  end

  local function getUserSettings()
    if type(UserSettings) ~= "function" then return nil end
    local ok, us = pcall(UserSettings)
    if not ok or not us then return nil end
    local ok2, ugs = pcall(function() return us:GetService("UserGameSettings") end)
    if ok2 and ugs then return ugs end
    return nil
  end

  local function snapshot()
    if state.snapped then return end
    state.snapped = true

    local lgt = getLighting()
    if lgt then
      state.light = lgt
      for _, key in ipairs({ "GlobalShadows", "EnvironmentDiffuseScale", "EnvironmentSpecularScale", "ShadowSoftness", "Outlines" }) do
        local ok, val = pcall(function() return lgt[key] end)
        if ok then state.lightSaved[key] = val end
      end
    end

    local ter = getTerrain()
    if ter then
      state.terrain = ter
      for _, key in ipairs({ "WaterWaveSize", "WaterWaveSpeed", "WaterReflectance", "Decoration" }) do
        local ok, val = pcall(function() return ter[key] end)
        if ok then state.terrainSaved[key] = val end
      end
    end

    local _, rendering = getSettings()
    if rendering then
      local ok, val = pcall(function() return rendering.QualityLevel end)
      if ok and val ~= nil then
        state.qualitySaved = val
        state.hasQuality = true
      end
    end

    local ugs = getUserSettings()
    if ugs then
      local ok, val = pcall(function() return ugs.SavedQualityLevel end)
      if ok and val ~= nil then
        state.userQualitySaved = val
        state.hasUserQuality = true
      end
    end
  end

  local function restoreLighting()
    local lgt = state.light
    if not lgt then return end
    for key, val in pairs(state.lightSaved) do
      pcall(function() lgt[key] = val end)
    end
  end

  local function applyLighting(perf, boost)
    local lgt = state.light
    if not lgt then return end
    if not perf and not boost then
      restoreLighting()
      return
    end
    pcall(function() lgt.GlobalShadows = false end)
    if perf then
      pcall(function() lgt.EnvironmentDiffuseScale = 0 end)
      pcall(function() lgt.EnvironmentSpecularScale = 0 end)
      pcall(function() lgt.ShadowSoftness = 0 end)
    else
      for _, key in ipairs({ "EnvironmentDiffuseScale", "EnvironmentSpecularScale", "ShadowSoftness" }) do
        local val = state.lightSaved[key]
        if val ~= nil then
          pcall(function() lgt[key] = val end)
        end
      end
    end
  end

  local function applyTerrain(perf)
    local ter = state.terrain
    if not ter then return end
    if perf then
      pcall(function() ter.WaterWaveSize = 0 end)
      pcall(function() ter.WaterWaveSpeed = 0 end)
      pcall(function() ter.WaterReflectance = 0 end)
    else
      for key, val in pairs(state.terrainSaved) do
        pcall(function() ter[key] = val end)
      end
    end
  end

  local function applyReduceExtra(on)
    local lgt = state.light
    if lgt then
      if on then
        pcall(function() lgt.Outlines = false end)
      elseif state.lightSaved.Outlines ~= nil then
        pcall(function() lgt.Outlines = state.lightSaved.Outlines end)
      end
    end
    local ter = state.terrain
    if ter then
      if on then
        pcall(function() ter.Decoration = false end)
      elseif state.terrainSaved.Decoration ~= nil then
        pcall(function() ter.Decoration = state.terrainSaved.Decoration end)
      end
    end
  end

  local function disableEffect(inst)
    if not inst or state.effects[inst] ~= nil then return end
    local ok, val = pcall(function() return inst.Enabled end)
    if ok and val ~= false then
      state.effects[inst] = val
      pcall(function() inst.Enabled = false end)
    end
  end

  local function disableEmitter(inst)
    if not inst or state.emitters[inst] ~= nil then return end
    local ok, val = pcall(function() return inst.Enabled end)
    if ok and val ~= false then
      state.emitters[inst] = val
      pcall(function() inst.Enabled = false end)
    end
  end

  local function restoreTable(tbl, prop)
    local list = {}
    for inst, val in pairs(tbl) do
      list[#list + 1] = { inst, val }
    end
    for i = 1, #list do
      local inst, val = list[i][1], list[i][2]
      if inst and inst.Parent then
        pcall(function() inst[prop] = val end)
      end
    end
    for inst in pairs(tbl) do
      tbl[inst] = nil
    end
  end

  local function scanLightingEffects()
    local lgt = getLighting()
    if not lgt then return end
    local ok, list = pcall(function() return lgt:GetDescendants() end)
    if not ok or type(list) ~= "table" then return end
    for i = 1, #list do
      local inst = list[i]
      if inst and EFFECT_CLASSES[inst.ClassName] then
        disableEffect(inst)
      end
    end
  end

  local scanEmitters
  scanEmitters = function()
    if state.emitterBusy then
      state.emitterDirty = true
      return
    end
    state.emitterBusy = true
    KILL.spawn(function()
      local ok, list = pcall(function() return workspace:GetDescendants() end)
      if ok and type(list) == "table" then
        for i = 1, #list do
          if state.emittersActive and (C.PerfMode == true or C.RenderReduce == true) then
            local inst = list[i]
            if inst and EMITTER_CLASSES[inst.ClassName] then
              disableEmitter(inst)
            end
          end
          if i % 400 == 0 then task.wait() end
        end
      end
      state.emitterBusy = false
      if state.emitterDirty then
        state.emitterDirty = false
        if state.emittersActive and (C.PerfMode == true or C.RenderReduce == true) then
          scanEmitters()
        end
      end
    end)
  end

  local function onDescendant(inst)
    if not inst then return end
    local cls = inst.ClassName
    if not cls then return end
    if EFFECT_CLASSES[cls] and (C.PerfMode == true or C.FpsBoost == true or C.RenderReduce == true) then
      disableEffect(inst)
    end
    if EMITTER_CLASSES[cls] and (C.PerfMode == true or C.RenderReduce == true) then
      disableEmitter(inst)
    end
  end

  local function connectWatchers()
    if #state.conns > 0 then return end
    local function hook(obj)
      if not obj then return end
      local ok, conn = pcall(function() return obj.DescendantAdded:Connect(onDescendant) end)
      if ok and conn then
        state.conns[#state.conns + 1] = conn
        KILL.track(conn)
      end
    end
    hook(getLighting())
    hook(workspace)
  end

  local function disconnectWatchers()
    for i = #state.conns, 1, -1 do
      local conn = state.conns[i]
      pcall(function()
        if conn and conn.Connected then conn:Disconnect() end
      end)
    end
    state.conns = {}
  end

  local function applyQuality(boost)
    local _, rendering = getSettings()
    if state.hasQuality and rendering then
      if boost then
        pcall(function() rendering.QualityLevel = Enum.QualityLevel.Level01 end)
      else
        local saved = state.qualitySaved
        if saved ~= nil then
          pcall(function() rendering.QualityLevel = saved end)
        end
      end
    end
    local ugs = getUserSettings()
    if state.hasUserQuality and ugs then
      if boost then
        pcall(function() ugs.SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1 end)
      else
        local saved = state.userQualitySaved
        if saved ~= nil then
          pcall(function() ugs.SavedQualityLevel = saved end)
        end
      end
    end
  end

  local function restoreAll()
    if state.snapped then
      applyLighting(false, false)
      applyTerrain(false)
      applyReduceExtra(false)
    end
    if state.effectsActive then
      restoreTable(state.effects, "Enabled")
      state.effectsActive = false
    end
    if state.emittersActive then
      restoreTable(state.emitters, "Enabled")
      state.emittersActive = false
    end
    if state.qualityApplied then
      applyQuality(false)
      state.qualityApplied = false
    end
    disconnectWatchers()
    state.lightSaved = {}
    state.terrainSaved = {}
    state.snapped = false
    state.hasQuality = false
    state.qualitySaved = nil
    state.hasUserQuality = false
    state.userQualitySaved = nil
  end

  local function sync()
    local reduce = C.RenderReduce == true
    local perf = C.PerfMode == true or reduce
    local boost = C.FpsBoost == true or reduce
    if not perf and not boost then
      restoreAll()
      return
    end

    snapshot()
    applyLighting(perf, boost)
    applyTerrain(perf)
    applyReduceExtra(reduce)

    if perf or boost then
      if not state.effectsActive then
        state.effectsActive = true
        scanLightingEffects()
      end
    elseif state.effectsActive then
      restoreTable(state.effects, "Enabled")
      state.effectsActive = false
    end

    if perf then
      if not state.emittersActive then
        state.emittersActive = true
        scanEmitters()
      end
    elseif state.emittersActive then
      restoreTable(state.emitters, "Enabled")
      state.emittersActive = false
    end

    if boost then
      state.qualityApplied = true
      applyQuality(true)
    elseif state.qualityApplied then
      applyQuality(false)
      state.qualityApplied = false
    end

    connectWatchers()
  end

  local function notifyPerf(title, content)
    pcall(function()
      f:Notify({ Title = title, Content = content, Duration = 2 })
    end)
  end

  function Z.PerfMode(on)
    on = on and true or false
    C.PerfMode = on
    s()
    j("PerfMode", on)
    sync()
    notifyPerf("Performance Mode", on and "Activated (visual effects reduced)" or "Deactivated (settings restored)")
  end

  function Z.FpsBoost(on)
    on = on and true or false
    C.FpsBoost = on
    s()
    j("FpsBoost", on)
    sync()
    notifyPerf("Boost FPS", on and "Activated (lowest quality, shadows off)" or "Deactivated (settings restored)")
  end

  function Z.RenderReduce(on)
    on = on and true or false
    C.RenderReduce = on
    s()
    j("RenderReduce", on)
    sync()
    notifyPerf("Reduce Rendering", on and "Activated (shadows, effects, emitters and terrain decoration off)" or "Deactivated (settings restored)")
  end

  function Z.PerfReset()
    C.PerfMode = false
    C.FpsBoost = false
    C.RenderReduce = false
    restoreAll()
    j("PerfMode", false)
    j("FpsBoost", false)
    j("RenderReduce", false)
  end

  function Z.PerfSync()
    sync()
  end

  Perf = {
    sync = sync,
    reset = restoreAll,
  }
end
