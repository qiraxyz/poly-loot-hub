-- 58_auto_consume: Inventory Auto Heal and Auto Item (consumable items)
local AutoConsume do
  local KNOWN = {
    HealthPotion = { name = "Health Potion", heal = true, priority = 6 },
    Apple = { name = "Apple", heal = true, priority = 1 },
    GoldenApple = { name = "Golden Apple", heal = true, priority = 5 },
    Milk = { name = "Milk", heal = true, priority = 2 },
    Egg = { name = "Egg", heal = true, priority = 3 },
    Coconut = { name = "Coconut", heal = true, priority = 4 },
    InvincibilityPotion = { name = "Invincibility Potion", heal = false, priority = 50 },
  }

  local function norm(v)
    return (tostring(v or ""):lower():gsub("[%s_%-]", ""))
  end

  local KNOWN_BY_NORM = {}
  for id, info in pairs(KNOWN) do
    KNOWN_BY_NORM[norm(id)] = id
    KNOWN_BY_NORM[norm(info.name)] = id
  end

  local state = {
    registry = nil,
    registryTried = -1e9,
    pdModule = nil,
    pdTried = -1e9,
    meta = {},
    healActive = false,
    busy = false,
    lastConsume = -1e9,
    lastFind = -1e9,
    autoItemAt = 0,
    usedSerial = {},
    notifyAt = {},
    retreatFrom = nil,
    drinkSince = 0,
    healSince = 0,
    healHP = 0,
    diag = { phase = "idle", reason = "" },
  }

  -- Last failure/step for the "Test heal now" button. Cheap: one string write.
  local function diag(phase, reason)
    state.diag.phase = phase
    state.diag.reason = reason or ""
    state.diag.at = os.clock()
  end

  -- Heal mode flag read by Auto Dodge (70_farm_utils) and the movement loop
  -- (80_movement): while set, nothing may drag the player back into the mob.
  local function setHealHold(on, sec)
    Z._healActive = on and true or false
    if not on then
      Z._healHold = false
      Z._healHoldUntil = 0
      return
    end
    Z._healHold = true
    local untilT = os.clock() + (sec or 1)
    if (Z._healHoldUntil or 0) < untilT then Z._healHoldUntil = untilT end
  end

  -- Walking (Fly off): farm/dodge move the character through its velocity, so
  -- hold it still while the potion is being used.
  local function holdPosition()
    if C.FlyEnabled == true then return end
    local ch = l.Character
    local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
    if hrp then
      pcall(function()
        hrp.AssemblyLinearVelocity = Vector3.new(0, hrp.AssemblyLinearVelocity.Y, 0)
      end)
    end
  end

  -- Extend the shared inventory lock (Auto Equip Weapon, Auto Attack, captain
  -- blackpowder all read Z.InvBusyUntil). Re-armed every tick while healing:
  -- a fixed window expires mid-drink and the weapon swap cancels the potion.
  local function holdInventory(sec)
    local untilT = os.clock() + sec
    if (Z.InvBusyUntil or 0) < untilT then Z.InvBusyUntil = untilT end
  end

  local function notify(title, content)
    local now = os.clock()
    if now - (state.notifyAt[title] or -1e9) < 1.5 then return end
    state.notifyAt[title] = now
    pcall(function()
      f:Notify({ Title = title, Content = content, Duration = 2 })
    end)
  end

  local function prettyName(id)
    local cid = KNOWN_BY_NORM[norm(id)]
    if cid then return KNOWN[cid].name end
    local s = tostring(id or ""):gsub("_", " ")
    s = s:gsub("(%l)(%u)", "%1 %2")
    return s
  end

  local function getRegistry()
    if state.registry then return state.registry end
    local now = os.clock()
    if now - state.registryTried < 3 then return nil end
    state.registryTried = now
    local ok, reg = pcall(function()
      local inv = F:FindFirstChild("Inventory_Engine")
      local mods = inv and inv:FindFirstChild("Modules")
      local node = mods and mods:FindFirstChild("ItemRegistry")
      if not node then return nil end
      local res = require(node)
      if type(res) ~= "table" then return nil end
      return res
    end)
    if ok and type(reg) == "table" then
      for _ in pairs(reg) do
        state.registry = reg
        break
      end
    end
    return state.registry
  end

  local function regEntry(id, reg)
    reg = reg or getRegistry()
    if not reg then return nil end
    local e = reg[id]
    if type(e) == "table" then return e end
    for _, k in ipairs({ "Items", "items", "ItemList", "Definitions", "ById" }) do
      local sub = reg[k]
      if type(sub) == "table" and type(sub[id]) == "table" then return sub[id] end
    end
    return nil
  end

  local KIND_KEYS = { kind = true, type = true, category = true, class = true, itemtype = true, tags = true, tag = true, subtype = true }
  local function isKindKey(k)
    return k ~= "" and KIND_KEYS[k] == true
  end

  -- Item ids that are obviously not edible, so a food word in the name cannot
  -- turn a piece of gear or a material into a "heal" item.
  local NOT_FOOD = {
    "chest", "helmet", "legging", "boot", "armor", "plate", "sword", "axe", "spear",
    "dagger", "bow", "hammer", "scythe", "katana", "greatsword", "striker", "twinblade",
    "shard", "ore", "wood", "book", "scroll", "rune", "key", "fabric", "web", "bone",
    "crown", "chestplate",
  }
  -- Words that mean "this refills HP". Covers the dungeon/event consumables whose
  -- ids are not in KNOWN (Xmas food, boss drops, renamed potions).
  local HEAL_WORDS = {
    "heal", "health", "regen", "restore", "potion", "elixir", "brew", "tonic",
    "apple", "milk", "egg", "coconut", "cookie", "candy", "cake", "pie", "bread",
    "meat", "soup", "cocoa", "chocolate", "ginger", "fruit", "berry", "juice",
    "water", "herb", "mushroom", "carrot", "banana", "corn", "ham", "turkey",
  }
  local function looksHeal(name)
    local nm = norm(name)
    if nm == "" then return false end
    for _, w in ipairs(NOT_FOOD) do if nm:find(w, 1, true) then return false end end
    for _, w in ipairs(HEAL_WORDS) do if nm:find(w, 1, true) then return true end end
    return false
  end

  local function classify(id, entry)
    local raw = tostring(id or "")
    local knownId = KNOWN_BY_NORM[norm(raw)]
    local cid = knownId or raw
    local m = { id = cid, name = knownId and KNOWN[knownId].name or prettyName(cid), consumable = false, heal = false, healValue = nil, priority = knownId and KNOWN[knownId].priority or 50 }

    local kindConsumable = false
    local healFlag = knownId ~= nil and KNOWN[knownId].heal == true
    if knownId then
      m.consumable = true
      if KNOWN[knownId].heal then m.heal = true end
    else
      local idl = raw:lower()
      if idl:sub(-6) == "potion" and not idl:find("spear", 1, true) then m.consumable = true end
      if looksHeal(raw) then m.consumable = true; healFlag = true end
    end

    if type(entry) == "table" then
      local seen = {}
      local function visit(tbl, depth, kindCtx)
        if type(tbl) ~= "table" or depth > 3 or seen[tbl] then return end
        seen[tbl] = true
        for k, v in pairs(tbl) do
          local kl = type(k) == "string" and k:lower() or ""
          local kCtx = kindCtx or isKindKey(kl)
          if type(v) == "string" then
            local vl = v:lower()
            if kl == "display" or kl == "name" or kl == "title" or kl:find("display", 1, true) then
              if v ~= "" and not knownId then m.name = v end
            end
            if kCtx and (vl:find("consum", 1, true) or vl == "food" or vl == "drink" or vl == "potion") then
              kindConsumable = true
            end
            if vl:find("heal", 1, true) then healFlag = true end
            if vl:find("restore", 1, true) and (vl:find("health", 1, true) or vl:find("hp", 1, true)) then healFlag = true end
          elseif type(v) == "number" then
            local bad = kl:find("max", 1, true) or kl:find("min", 1, true) or kl:find("price", 1, true) or kl:find("sell", 1, true) or kl:find("cost", 1, true) or kl:find("cool", 1, true) or kl:find("time", 1, true) or kl:find("chance", 1, true) or kl:find("level", 1, true) or kl:find("tier", 1, true)
            if not bad and kl ~= "" and v > 0 and (kl:find("heal", 1, true) or kl:find("restore", 1, true) or kl:find("regen", 1, true) or kl == "health" or kl == "hp") then
              healFlag = true
              if not m.healValue then m.healValue = v end
            end
          elseif type(v) == "boolean" then
            if v and (kl:find("consum", 1, true) or kl == "food" or kl == "heal") then
              if kl:find("consum", 1, true) then kindConsumable = true end
              if kl:find("heal", 1, true) then healFlag = true end
            end
          elseif type(v) == "table" then
            if depth < 3 and (kCtx or kl == "" or kl:find("effect", 1, true) or kl:find("consum", 1, true) or kl:find("heal", 1, true) or kl:find("use", 1, true) or kl:find("data", 1, true) or kl:find("stat", 1, true) or kl:find("prop", 1, true)) then
              visit(v, depth + 1, kCtx)
            end
          end
        end
      end
      visit(entry, 0, false)
    end

    if kindConsumable then m.consumable = true end
    if m.consumable and healFlag then m.heal = true end
    if m.heal and not m.consumable then m.consumable = true end
    return m
  end

  local function itemMeta(id)
    local raw = tostring(id or "")
    if raw == "" then return { id = "", name = "", consumable = false, heal = false } end
    local canonical = KNOWN_BY_NORM[norm(raw)]
    local key = canonical or raw
    local reg = getRegistry()
    local cached = state.meta[key]
    if cached and cached._reg == reg then return cached end
    local m = classify(key, regEntry(key, reg))
    m._reg = reg
    state.meta[key] = m
    return m
  end

  local function pickSet(v)
    local out = {}
    if type(v) == "table" then
      for k, x in pairs(v) do
        if type(x) == "boolean" then
          if x then out[tostring(k)] = true end
        elseif type(x) == "string" then
          out[x] = true
        elseif type(x) == "table" then
          local nm = x.Title or x.Name or x.Value
          if nm ~= nil then out[tostring(nm)] = true end
        end
      end
    end
    return out
  end

  local function registryCollect(reg)
    local out = {}
    if type(reg) ~= "table" then return out end
    local seen = {}
    local function walk(tbl, depth)
      if type(tbl) ~= "table" or depth > 2 or seen[tbl] then return end
      seen[tbl] = true
      for k, v in pairs(tbl) do
        if type(k) == "string" and type(v) == "table" then
          local m = itemMeta(k)
          if m.consumable then out[m.id] = true end
          local kl = k:lower()
          if kl == "items" or kl == "itemlist" or kl == "definitions" or kl == "byid" then
            walk(v, depth + 1)
          end
        end
      end
    end
    walk(reg, 0)
    return out
  end

  local function listConsumables(onlyHeal)
    local ids = {}
    for id in pairs(KNOWN) do ids[id] = true end
    local reg = getRegistry()
    if reg then
      for id in pairs(registryCollect(reg)) do ids[id] = true end
    end
    local arr = {}
    for id in pairs(ids) do
      local m = itemMeta(id)
      if m.consumable and (not onlyHeal or m.heal) then
        arr[#arr + 1] = { id = m.id, name = m.name, heal = m.heal, healValue = m.healValue, priority = m.priority or 50 }
      end
    end
    table.sort(arr, function(a, b)
      if a.name ~= b.name then return a.name:lower() < b.name:lower() end
      return a.id < b.id
    end)
    return arr
  end

  local function getPlayerData()
    local now = os.clock()
    if not state.pdModule and now - state.pdTried > 3 then
      state.pdTried = now
      local ok, mod = pcall(function()
        local roots = {}
        local sp = game:GetService("StarterPlayer")
        local sps = sp and sp:FindFirstChild("StarterPlayerScripts")
        if sps then roots[#roots + 1] = sps end
        local ps = l and l:FindFirstChild("PlayerScripts")
        if ps then roots[#roots + 1] = ps end
        for _, root in ipairs(roots) do
          local dc = root:FindFirstChild("Data_Client")
          local node = dc and dc:FindFirstChild("PlayerData")
          if node then return require(node) end
        end
        return nil
      end)
      if ok and mod then state.pdModule = mod end
    end
    if state.pdModule then
      local ok, res = pcall(function() return state.pdModule:Get() end)
      if ok and type(res) == "table" then return res end
    end
    return nil
  end

  local function dataOf(pd)
    if type(pd) ~= "table" then return nil end
    if type(pd.Data) == "table" then return pd.Data end
    return pd
  end

  local function inventoryItems(data)
    local out = {}
    local inv = data and data.Inventory
    if type(inv) ~= "table" then return out end
    local slots = {}
    if type(data.Hotbar) == "table" then
      for slot = 1, 9 do
        local serial = data.Hotbar[slot]
        if type(serial) == "string" then slots[serial] = slot end
      end
    end
    local seen = {}
    for container, bag in pairs(inv) do
      if type(bag) == "table" then
        for k, v in pairs(bag) do
          local id, serial, info
          if type(v) == "table" then
            id = v.Id or v.id or v.ItemId or v.itemId
            if type(id) == "string" then
              serial = v.Serial or v.serial or v.InventorySerial or v.inventorySerial
              if not serial and type(k) == "string" then serial = k end
              info = v
            end
          elseif type(v) == "string" and type(k) == "string" then
            id = v
            serial = k
          end
          if type(id) == "string" and id ~= "" then
            local key = serial or (tostring(container) .. ":" .. id .. ":" .. tostring(k))
            if not seen[key] then
              seen[key] = true
              local amount = info and (tonumber(info.Amount) or tonumber(info.Count) or tonumber(info.Quantity) or tonumber(info.Stack)) or 1
              if amount > 0 then
                out[#out + 1] = { id = id, serial = serial, amount = amount, slot = serial and slots[serial] or nil }
              end
            end
          end
        end
      end
    end
    return out
  end

  local function hotbarGuiItems()
    local out = {}
    pcall(function()
      local pg = l:FindFirstChildOfClass("PlayerGui") or l:FindFirstChild("PlayerGui")
      local hb = pg and pg:FindFirstChild("Hotbar")
      local holder = hb and hb:FindFirstChild("Holder")
      if holder then
        for slot = 1, 9 do
          local node = holder:FindFirstChild("Slot" .. slot)
          if node then
            local id = node:GetAttribute("ItemId") or node:GetAttribute("itemId")
            if type(id) == "string" and id ~= "" then
              out[#out + 1] = { id = id, slot = slot, serial = node:GetAttribute("InventorySerial") or node:GetAttribute("Serial") }
            end
          end
        end
      end
    end)
    return out
  end

  local function toolItemId(tool)
    for _, attr in ipairs({ "ItemId", "itemId", "ConsumableId", "ToolId", "Id" }) do
      local v = tool:GetAttribute(attr)
      if type(v) == "string" and v ~= "" then return v end
    end
    local nm = norm(tool.Name)
    local knownId = KNOWN_BY_NORM[nm]
    if knownId then return knownId end
    local reg = getRegistry()
    if reg then
      local ids = {}
      local function addKeys(tbl)
        if type(tbl) ~= "table" then return end
        for k in pairs(tbl) do if type(k) == "string" then ids[#ids + 1] = k end end
      end
      addKeys(reg)
      for _, k in ipairs({ "Items", "items", "ItemList", "Definitions", "ById" }) do addKeys(reg[k]) end
      for _, id in ipairs(ids) do
        local m = itemMeta(id)
        if m.consumable and (norm(m.name) == nm or norm(m.id) == nm) then return m.id end
      end
    end
    return nil
  end

  local function scanTools()
    local out = {}
    local containers = {}
    local ch = l.Character
    if ch then containers[#containers + 1] = { node = ch, held = true } end
    local bp = l:FindFirstChildOfClass("Backpack") or l:FindFirstChild("Backpack")
    if bp then containers[#containers + 1] = { node = bp, held = false } end
    for _, c in ipairs(containers) do
      local ok, list = pcall(function() return c.node:GetChildren() end)
      if ok and type(list) == "table" then
        for _, tool in ipairs(list) do
          if tool and tool:IsA("Tool") then
            local id = toolItemId(tool)
            if not id and tool:GetAttribute("IsConsumableTool") == true then
              id = tostring(tool.Name or "")
            end
            if id and id ~= "" then
              local m = itemMeta(id)
              if m.consumable then
                out[#out + 1] = { id = m.id, serial = tool:GetAttribute("InventorySerial"), tool = tool, held = c.held }
              end
            end
          end
        end
      end
    end
    return out
  end

  local function availableItems()
    local now = os.clock()
    local items = {}
    local bySerial = {}
    local tools = scanTools()

    local function add(entry)
      if type(entry.id) ~= "string" or entry.id == "" then return end
      local m = itemMeta(entry.id)
      if not m.consumable then return end
      entry.id = m.id
      entry.meta = m
      if entry.serial then
        if state.usedSerial[entry.serial] and state.usedSerial[entry.serial] > now then return end
        local existing = bySerial[entry.serial]
        if existing then
          if entry.slot and not existing.slot then existing.slot = entry.slot end
          if entry.tool and not existing.tool then existing.tool = entry.tool; existing.held = entry.held end
        else
          local copy = { id = entry.id, serial = entry.serial, slot = entry.slot, tool = entry.tool, held = entry.held, meta = m }
          bySerial[entry.serial] = copy
          items[#items + 1] = copy
        end
      else
        local key = entry.id .. "|" .. tostring(entry.slot or "")
        local dup = false
        for _, ex in ipairs(items) do
          if ex._key == key then dup = true break end
        end
        if not dup then
          items[#items + 1] = { id = entry.id, serial = nil, slot = entry.slot, tool = entry.tool, held = entry.held, meta = m, _key = key }
        end
      end
    end

    for _, t in ipairs(tools) do add(t) end

    local pd = getPlayerData()
    local data = dataOf(pd)
    local hbSlots = {}
    if data then
      if type(data.Hotbar) == "table" then
        for slot = 1, 9 do
          local serial = data.Hotbar[slot]
          if type(serial) == "string" then hbSlots[serial] = slot end
        end
      end
      for _, it in ipairs(inventoryItems(data)) do
        if not it.slot and it.serial then it.slot = hbSlots[it.serial] end
        add(it)
      end
    end

    for _, hs in ipairs(hotbarGuiItems()) do add(hs) end

    for _, item in ipairs(items) do
      if not item.tool then
        for _, t in ipairs(tools) do
          local match = false
          if item.serial and t.serial then
            match = tostring(item.serial) == tostring(t.serial)
          elseif t.id == item.id then
            match = not item.serial or not t.serial or tostring(item.serial) == tostring(t.serial)
          end
          if match then
            item.tool = t.tool
            item.held = t.held
            break
          end
        end
      end
    end
    return items
  end

  local function hasSelection(key)
    local sel = pickSet(C[key])
    for _ in pairs(sel) do return true end
    return false
  end

  local function isSelected(key, item)
    if not hasSelection(key) then return true, false end
    local sel = pickSet(C[key])
    if sel[item.id] or sel[item.meta.name] or sel[item.meta.id] then return true, true end
    return false, true
  end

  local function pickHealItem()
    local items = availableItems()
    local cands, all = {}, {}
    for _, it in ipairs(items) do
      if it.meta.heal then
        all[#all + 1] = it
        if isSelected("HealFood", it) then cands[#cands + 1] = it end
      end
    end
    -- A saved HealFood selection can point at ids/names that no longer exist
    -- (item renamed, config from an older build). Falling back to every heal
    -- item is better than silently never healing.
    if #cands == 0 then cands = all end
    if #cands == 0 then return nil end
    table.sort(cands, function(a, b)
      local av, bv = a.meta.healValue, b.meta.healValue
      if type(av) == "number" and type(bv) == "number" and av ~= bv then return av < bv end
      local ap = a.meta.priority or 50
      local bp = b.meta.priority or 50
      if ap ~= bp then return ap < bp end
      return tostring(a.id) < tostring(b.id)
    end)
    return cands[1]
  end

  local function pickAutoItem()
    local items = availableItems()
    local cands = {}
    for _, it in ipairs(items) do
      local allowed, explicit = isSelected("AutoItemList", it)
      if allowed then
        if it.meta.heal and C.HealEnabled == true and not explicit then
          -- Auto Heal owns healing items when its filter is on "all"
        else
          cands[#cands + 1] = it
        end
      end
    end
    if #cands == 0 then return nil end
    table.sort(cands, function(a, b)
      -- Prefer non-healing consumables (buffs/utility) so healing items are kept for Auto Heal.
      local ah = a.meta.heal and 1 or 0
      local bh = b.meta.heal and 1 or 0
      if ah ~= bh then return ah < bh end
      return tostring(a.id) < tostring(b.id)
    end)
    return cands[1]
  end

  local function getChar()
    local ch = l.Character
    if not ch then return nil end
    local hum = ch:FindFirstChildOfClass("Humanoid")
    if not hum then return nil end
    return ch, hum
  end

  local function inventoryRemotes()
    local inv = F:FindFirstChild("Inventory_Engine")
    return inv and inv:FindFirstChild("Remotes")
  end

  local function remoteNamed(name)
    local rem = inventoryRemotes()
    return rem and rem:FindFirstChild(name)
  end

  -- Retreat helpers: step out of the enemy attack area before eating, so Auto
  -- Equip Weapon cannot swap the weapon back while the potion is mid-use.
  local ENEMY_TAGS = { "Mob", "Combatant", "Boss", "WorldBoss", "DungeonBoss", "Hero" }

  local function nearestEnemy(pos, radius)
    local best, bestD = nil, radius * radius
    local ch = l.Character
    for _, tag in ipairs(ENEMY_TAGS) do
      for _, item in ipairs(b:GetTagged(tag)) do
        local hum = item:IsA("Humanoid") and item or item:FindFirstChildOfClass("Humanoid")
        local m = hum and hum.Parent or item
        if m and m.Parent and m ~= ch and not c:GetPlayerFromCharacter(m) then
          local hp = tonumber(m:GetAttribute("Health"))
          local alive = (not hp or hp > 0) and not m:GetAttribute("_Dying") and (not hum or hum.Health > 0)
          if alive then
            local root = m:FindFirstChild("HumanoidRootPart") or (m:IsA("Model") and m.PrimaryPart)
            local p = root and root.Position or (m:IsA("Model") and m:GetPivot().Position)
            if p then
              local d = p - pos
              local d2 = d.X * d.X + d.Z * d.Z
              if d2 < bestD then bestD = d2; best = p end
            end
          end
        end
      end
    end
    if not best then return nil end
    return best, math.sqrt(bestD)
  end

  local function retreatParams()
    local ok, params = pcall(function() return RaycastParams.new() end)
    if not ok or not params then return nil end
    local ch = l.Character
    pcall(function()
      params.FilterType = Enum.RaycastFilterType.Exclude
      params.FilterDescendantsInstances = ch and { ch } or {}
    end)
    return params
  end

  local function findSafeSpot(p, threatPos)
    local away = threatPos and Vector3.new(p.X - threatPos.X, 0, p.Z - threatPos.Z) or Vector3.new(0, 0, 1)
    if away.Magnitude < 0.01 then away = Vector3.new(0, 0, 1) end
    away = away.Unit
    local dist = math.clamp(tonumber(C.HealRetreatDist) or 25, 10, 80)
    local rp = retreatParams()
    for _, ang in ipairs({ 0, 40, -40, 80, -80, 120, -120, 180 }) do
      local a = math.rad(ang)
      local dir = Vector3.new(away.X * math.cos(a) - away.Z * math.sin(a), 0, away.X * math.sin(a) + away.Z * math.cos(a))
      local blocked = rp and workspace:Raycast(p + Vector3.new(0, 2, 0), dir * dist, rp)
      if not blocked then
        local cand = p + dir * dist
        if rp then
          local down = workspace:Raycast(cand + Vector3.new(0, 8, 0), Vector3.new(0, -40, 0), rp)
          if down then cand = Vector3.new(cand.X, down.Position.Y + 3, cand.Z) end
        end
        if not nearestEnemy(cand, 16) then return cand end
      end
    end
    return nil
  end

  -- Move to a spot: fly mode is driven by 80_movement (Z._healGoal), walking by
  -- setting the horizontal velocity here.
  local function moveTo(goal, timeout)
    local t0 = os.clock()
    local ch, hum = getChar()
    local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
    if not hrp or not goal then return false end
    local flying = C.FlyEnabled == true
    if flying then
      Z._healGoal = goal
      Z._healUntil = t0 + timeout
    end
    -- Keep the heal hold armed during the whole walk: the farm step, magnet and
    -- Auto Dodge check it every tick and would otherwise pull the player back
    -- into the mob mid-retreat.
    setHealHold(true, 2)
    while os.clock() - t0 < timeout do
      setHealHold(true, 2)
      local c2 = l.Character
      local h2 = c2 and c2:FindFirstChild("HumanoidRootPart")
      local hum2 = c2 and c2:FindFirstChildOfClass("Humanoid")
      if not h2 or not hum2 or hum2.Health <= 0 then break end
      local p = h2.Position
      local d = Vector3.new(goal.X - p.X, 0, goal.Z - p.Z)
      if d.Magnitude <= 1.5 then break end
      if not flying then
        local spd = math.min(d.Magnitude * 8, 60)
        h2.AssemblyLinearVelocity = Vector3.new((d.Unit.X) * spd, h2.AssemblyLinearVelocity.Y, (d.Unit.Z) * spd)
      end
      task.wait(0.05)
    end
    Z._healGoal = nil
    Z._healUntil = 0
    if not flying then
      local h3 = l.Character and l.Character:FindFirstChild("HumanoidRootPart")
      if h3 then h3.AssemblyLinearVelocity = Vector3.new(0, h3.AssemblyLinearVelocity.Y, 0) end
    end
    return true
  end

  local function toolMatches(t, id, serial)
    if not t or not t:IsA("Tool") then return false end
    if serial then
      local ts = t:GetAttribute("InventorySerial")
      if ts ~= nil and tostring(ts) == tostring(serial) then return true end
    end
    local tid = toolItemId(t)
    if id and tid and (tid == id or norm(tid) == norm(id)) then return true end
    if id then
      local m = itemMeta(id)
      local nm = norm(t.Name)
      if nm ~= "" and (nm == norm(m.name) or nm == norm(m.id) or nm == norm(id)) then return true end
    end
    return false
  end

  local function scanContainer(container, id, serial, serialOnly)
    if not container then return nil end
    local ok, list = pcall(function() return container:GetChildren() end)
    if not ok or type(list) ~= "table" then return nil end
    for _, t in ipairs(list) do
      if t and t:IsA("Tool") then
        if serialOnly then
          local ts = t:GetAttribute("InventorySerial")
          if serial and ts ~= nil and tostring(ts) == tostring(serial) then return t end
        elseif toolMatches(t, id, serial) then
          return t
        end
      end
    end
    return nil
  end

  local function findTool(id, serial)
    local ch = l.Character
    local bp = l:FindFirstChildOfClass("Backpack") or l:FindFirstChild("Backpack")
    if serial then
      local t = scanContainer(ch, id, serial, true)
      if t then return t, true end
      t = scanContainer(bp, id, serial, true)
      if t then return t, false end
    end
    local t = scanContainer(ch, id, serial, false)
    if t then return t, true end
    t = scanContainer(bp, id, serial, false)
    if t then return t, false end
    return nil, false
  end

  local function waitForTool(id, serial, timeout)
    local t0 = os.clock()
    repeat
      local tool, held = findTool(id, serial)
      if tool then return tool, held end
      task.wait(0.08)
    until os.clock() - t0 >= timeout
    return nil, false
  end

  local function heldWeaponSerial()
    local ch = l.Character
    if not ch then return nil end
    local ok, list = pcall(function() return ch:GetChildren() end)
    if ok and type(list) == "table" then
      for _, t in ipairs(list) do
        if t:IsA("Tool") and t:GetAttribute("WeaponId") ~= nil then
          local s = t:GetAttribute("InventorySerial")
          if s ~= nil then return s end
        end
      end
    end
    return nil
  end

  local function restoreWeapon(serial)
    if not serial then return end
    local ch = l.Character
    if not ch then return end
    local ok, list = pcall(function() return ch:GetChildren() end)
    if ok and type(list) == "table" then
      for _, t in ipairs(list) do
        if t:IsA("Tool") and t:GetAttribute("WeaponId") ~= nil then return end
      end
    end
    local equip = remoteNamed("EquipRequest")
    if equip then pcall(function() equip:FireServer(serial) end) end
  end

  local function pressHotbarSlot(slot)
    if type(slot) ~= "number" or slot < 1 or slot > 9 then return end
    -- Click the Hotbar GUI slot first: this game consumes from its own GUI
    -- handler, so a synthetic number-key press is often ignored.
    local clicked = false
    pcall(function()
      local pg = l:FindFirstChildOfClass("PlayerGui") or l:FindFirstChild("PlayerGui")
      local hb = pg and pg:FindFirstChild("Hotbar")
      local holder = hb and hb:FindFirstChild("Holder")
      local node = holder and holder:FindFirstChild("Slot" .. slot)
      if not node then return end
      local btn = node:IsA("GuiButton") and node or node:FindFirstChildWhichIsA("GuiButton", true)
      if btn and Z._clickGui then
        clicked = Z._clickGui(btn) and true or false
      elseif btn and firesignal then
        pcall(function() firesignal(btn.MouseButton1Click) end)
        clicked = true
      end
    end)
    if clicked then return end
    pcall(function()
      local names = { "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine" }
      local key = Enum.KeyCode[names[slot]]
      local vim = game:GetService("VirtualInputManager")
      vim:SendKeyEvent(true, key, false, game)
      task.wait(0.06)
      vim:SendKeyEvent(false, key, false, game)
    end)
  end

  local function freeHotbarSlot()
    local pd = getPlayerData()
    local data = dataOf(pd)
    if data and type(data.Hotbar) == "table" then
      for slot = 2, 9 do
        local v = data.Hotbar[slot]
        if type(v) ~= "string" or v == "" then return slot end
      end
      return nil
    end
    local used = {}
    for _, hs in ipairs(hotbarGuiItems()) do used[hs.slot] = true end
    for slot = 2, 9 do
      if not used[slot] then return slot end
    end
    return nil
  end

  local useRemCache, useRemAt = nil, 0
  local USE_HITS = { "use", "consum", "drink", "eat", "potion", "food" }
  local USE_BAD = { "equip", "sell", "bind", "buy", "craft", "drop", "delete", "trade", "gift" }
  local function nameLooksUse(name)
    local n = tostring(name or ""):lower()
    for _, w in ipairs(USE_BAD) do if n:find(w, 1, true) then return false end end
    for _, w in ipairs(USE_HITS) do if n:find(w, 1, true) then return true end end
    return false
  end

  -- Every remote whose name looks like "use this item" (use/consume/drink/eat/
  -- potion/food). Not only Inventory_Engine: the dungeon build moves the item
  -- remotes around, so ReplicatedStorage and the other engines are scanned too.
  -- RemoteFunctions are collected as well (some builds consume via InvokeServer).
  -- Cached: the farm would otherwise walk whole subtrees on every potion.
  local function useRemotes()
    local now = os.clock()
    if useRemCache and now - useRemAt < 5 then return useRemCache end
    useRemAt = now
    local out, seen = {}, {}
    local function scan(node)
      if not node or #out >= 12 then return end
      local ok, list = pcall(function() return node:GetDescendants() end)
      if not ok or type(list) ~= "table" then return end
      for _, n in ipairs(list) do
        if #out >= 12 then return end
        if (n:IsA("RemoteEvent") or n:IsA("RemoteFunction")) and not seen[n] and nameLooksUse(n.Name) then
          seen[n] = true
          out[#out + 1] = n
        end
      end
    end
    pcall(function()
      scan(F:FindFirstChild("Inventory_Engine"))
      scan(F:FindFirstChild("Weapon_Engine"))
      local rs = game:GetService("ReplicatedStorage")
      scan(rs:FindFirstChild("Remotes"))
      scan(rs:FindFirstChild("RemoteEvents"))
      scan(rs:FindFirstChild("Item_Engine") or rs:FindFirstChild("Items_Engine"))
    end)
    useRemCache = out
    return out
  end

  -- Fire a collected remote with the argument shapes the game builds use.
  local function fireUseRemote(rem, serial, id)
    local args = {}
    if serial ~= nil then args[#args + 1] = serial end
    if id ~= nil and id ~= serial then args[#args + 1] = id end
    if #args == 0 then return end
    local ok = pcall(function()
      if rem:IsA("RemoteFunction") then
        rem:InvokeServer(table.unpack(args))
      else
        rem:FireServer(table.unpack(args))
      end
    end)
    if ok then return end
    pcall(function()
      if rem:IsA("RemoteFunction") then rem:InvokeServer(args[1]) else rem:FireServer(args[1]) end
    end)
  end


  -- A real click in the 3D viewport: games that consume potions from their own
  -- input handler (UserInputService / ContextActionService) ignore
  -- Tool:Activate(), this is the path a human takes.
  local function clickViewport()
    pcall(function()
      local vim = game:GetService("VirtualInputManager")
      local cam = workspace.CurrentCamera
      local vp = cam and cam.ViewportSize or Vector2.new(512, 512)
      local x, y = vp.X * 0.5, vp.Y * 0.5
      vim:SendMouseButtonEvent(x, y, 0, true, game, 0)
      task.wait(0.05)
      vim:SendMouseButtonEvent(x, y, 0, false, game, 0)
    end)
  end

  local function useConsumable(cand)
    if state.busy or not cand then return false end
    local ch, hum = getChar()
    if not ch or not hum or hum.Health <= 0 then return false end
    if ch:GetAttribute("IsDrinking") == true then return false end
    local now = os.clock()
    if cand.serial and state.usedSerial[cand.serial] and state.usedSerial[cand.serial] > now then return false end

    local startHP = hum.Health
    state.busy = true
    -- Shared inventory lock (Auto Equip Weapon reads it): the consumable must
    -- own the hand until it is activated, HP rises and the weapon is restored.
    holdInventory(16)
    -- Keep the heal hold armed for the whole (possibly slow) drink. Auto Item
    -- buffs do not stop the farm, only healing does.
    if cand.heal then setHealHold(true, 6) end
    local prevWeapon = heldWeaponSerial()
    local ok, result = pcall(function()
      local id, serial = cand.id, cand.serial
      local tool, held = findTool(id, serial)
      if not tool and cand.tool and cand.tool.Parent ~= nil then tool, held = cand.tool, cand.held end
      local equip = remoteNamed("EquipRequest")

      if serial and equip and not (tool and held and tool.Parent == ch) then
        pcall(function() equip:FireServer(serial) end)
        local found, isHeld = waitForTool(id, serial, 0.45)
        if found then tool, held = found, isHeld end
      end

      if not tool and serial then
        local bind = remoteNamed("HotbarBindRequest")
        if bind then
          local slot = freeHotbarSlot()
          local variants = { function() bind:FireServer(serial) end }
          if slot then
            variants[#variants + 1] = function() bind:FireServer(serial, slot) end
            variants[#variants + 1] = function() bind:FireServer(slot, serial) end
          end
          for _, fn in ipairs(variants) do
            pcall(fn)
            local found, isHeld = waitForTool(id, serial, 0.25)
            if found then tool, held = found, isHeld break end
          end
        end
      end

      if not tool and cand.slot then
        pressHotbarSlot(cand.slot)
        task.wait(0.2)
        local found, isHeld = waitForTool(id, serial, 0.5)
        if found then tool, held = found, isHeld end
      end

      if tool and tool.Parent ~= nil and not held and tool.Parent ~= ch then
        if serial and equip then pcall(function() equip:FireServer(serial) end) end
        pcall(function() hum:EquipTool(tool) end)
        local found, isHeld = waitForTool(id, serial, 0.6)
        if found then tool, held = found, isHeld end
      end

      local activated = false
      local function effectSeen()
        local cur = l.Character
        if not cur then return false end
        local drinking = false
        pcall(function() drinking = cur:GetAttribute("IsDrinking") == true end)
        local h = 0
        local humCur = cur:FindFirstChildOfClass("Humanoid")
        if humCur then h = humCur.Health end
        return drinking or (h > startHP + 0.5)
      end
      local function waitEffect(sec)
        local t0 = os.clock()
        while os.clock() - t0 < sec do
          if effectSeen() then return true end
          if tool and not tool.Parent then return true end
          task.wait(0.06)
        end
        return effectSeen()
      end

      if tool and tool.Parent ~= nil then
        task.wait(0.12)
      end

      -- 1) Tool:Activate() — the normal path.
      if tool and tool.Parent == l.Character then
        pcall(function() tool:Activate() end)
        activated = waitEffect(0.45)
        if not activated then
          -- Second try, some tools debounce Activate.
          pcall(function() tool:Activate() end)
          activated = waitEffect(0.35)
        end
      end

      -- 2) Viewport click — some game modes (dungeons) consume through their
      -- own input handler and ignore Tool:Activate().
      if not activated and tool and tool.Parent == l.Character then
        diag("activate", "Tool:Activate had no effect, clicking")
        clickViewport()
        activated = waitEffect(0.4)
      end

      -- 3) Re-equip then Activate once more (server may have dropped the hand).
      if not activated and serial and equip then
        diag("activate", "click had no effect, re-equipping")
        pcall(function() equip:FireServer(serial) end)
        local found, isHeld = waitForTool(id, serial, 0.5)
        if found then tool, held = found, isHeld end
        if tool and tool.Parent == l.Character then
          pcall(function() tool:Activate() end)
          activated = waitEffect(0.45)
        end
      end

      -- 4) Use/consume remotes (and RemoteFunctions) around the item engines.
      if not activated and (serial or id) then
        for _, useRem in ipairs(useRemotes()) do
          fireUseRemote(useRem, serial, id)
          activated = waitEffect(0.3)
          if activated then break end
        end
      end
      if not activated then
        diag("activate-failed", ("tool=%s inHand=%s serial=%s remotes=%d"):format(
          tostring(tool and tool.Name), tostring(tool ~= nil and tool.Parent == l.Character), tostring(serial), #useRemotes()))
        return false
      end
      diag("activated", tostring(cand.id))

      local t1 = os.clock()
      while os.clock() - t1 < 3 do
        local cur = l.Character
        local drinking = false
        if cur then pcall(function() drinking = cur:GetAttribute("IsDrinking") == true end) end
        if cand.heal then setHealHold(true, 2) end
        if not drinking and (os.clock() - t1 > 0.5) then break end
        task.wait(0.1)
      end
      -- Wait until the health actually goes up before handing the weapon back:
      -- restoring too early cancels the drink server-side and HP never rises.
      if cand.heal then
        local t2 = os.clock()
        while os.clock() - t2 < 4 do
          if cand.heal then setHealHold(true, 2) end
          local c2, h2 = getChar()
          if not c2 or not h2 or h2.Health <= 0 then break end
          if h2.Health > startHP + 0.5 then break end
          local drinking2 = false
          pcall(function() drinking2 = c2:GetAttribute("IsDrinking") == true end)
          -- Not drinking any more and no heal landed after a grace period: the
          -- activation failed, do not stall the loop for the full timeout.
          if not drinking2 and os.clock() - t2 > 1.5 then break end
          task.wait(0.1)
        end
      end
      if serial then state.usedSerial[serial] = os.clock() + 2 end
      return true
    end)
    -- Always restore the weapon, even if the consume attempt failed after equipping the item.
    if prevWeapon then pcall(restoreWeapon, prevWeapon) end
    state.busy = false
    -- HP still below the stop value: keep the hand so Auto Equip Weapon and the
    -- attack loops stay out until the next potion lands (tickHeal re-arms this
    -- every tick). Only when the heal is done leave a short equip grace.
    local c3, h3 = getChar()
    local stillLow = false
    if c3 and h3 and h3.Health > 0 then
      local mx = (h3.MaxHealth and h3.MaxHealth > 0) and h3.MaxHealth or 100
      local stopAt = math.clamp(tonumber(C.HealStop) or 90, 10, 100)
      stillLow = (h3.Health / mx) * 100 < stopAt
    end
    if stillLow then
      holdInventory(2)
    else
      Z.InvBusyUntil = os.clock() + 0.6
    end
    return ok and result == true
  end

  local function tickHeal()
    if C.HealEnabled ~= true then
      state.healActive = false
      setHealHold(false)
      return
    end
    local ch, hum = getChar()
    if not ch or not hum or hum.Health <= 0 then
      state.healActive = false
      setHealHold(false)
      return
    end
    local maxH = (hum.MaxHealth and hum.MaxHealth > 0) and hum.MaxHealth or 100
    local pct = (hum.Health / maxH) * 100
    local startAt = math.clamp(tonumber(C.HealStart) or 50, 5, 95)
    local stopAt = math.clamp(tonumber(C.HealStop) or 90, 10, 100)
    if stopAt <= startAt then stopAt = math.min(100, startAt + 5) end
    if pct >= stopAt then
      -- Healed: release the hold. Farm/magnet/dungeon path/Auto Attack take over
      -- again and go back to the mobs by themselves.
      state.healActive = false
      setHealHold(false)
      diag("done", ("hp %.0f%%"):format(pct))
      return
    end
    if not state.healActive then
      if pct > startAt then return end
      state.healActive = true
      state.healSince = os.clock()
      state.healHP = hum.Health
    end
    if hum.Health > (state.healHP or 0) then
      state.healHP = hum.Health
      state.healSince = os.clock()
    end
    -- Safety valve: if the heal window has run for 12 s without any HP gain
    -- (item rejected by the server, drink cancelled every time), release the
    -- hold so Auto Dodge / farm are not blocked forever.
    if (os.clock() - (state.healSince or 0)) > 12 then
      state.healActive = false
      setHealHold(false)
      state.lastConsume = os.clock() + 3
      diag("stalled", "no HP gain in 12s, retrying later")
      return
    end
    -- Hold farm movement / Auto Dodge for as long as the heal window lasts:
    -- without this the magnet or dungeon path walks back into the mob and the
    -- drink gets cancelled before any HP is gained.
    setHealHold(true, 1.5)
    diag("healing", ("hp %.0f%%"):format(pct))
    -- Keep re-arming the lock every tick while healing: a fixed window expires
    -- in the middle of a slow drink and Auto Equip Weapon cuts it off.
    if state.busy or ch:GetAttribute("IsDrinking") == true then
      holdInventory(2)
      holdPosition()
      return
    end
    local now = os.clock()
    if now - state.lastConsume < 0.9 then return end
    if now - state.lastFind < 0.25 then return end
    state.lastFind = now
    local item = pickHealItem()
    if not item then
      -- Nothing to drink: end the heal window so Auto Item and Auto Equip are
      -- not blocked by a heal that can never happen.
      state.healActive = false
      setHealHold(false)
      diag("noitem", "no heal item available")
      return
    end
    holdInventory(2)
    setHealHold(true, 3)
    state.lastConsume = now
    -- Step away from enemies before eating when HP is low. Auto Equip Weapon
    -- and Auto Weapon keep swapping the weapon back while the potion is held,
    -- so the potion only activates safely once no enemy is on top of us.
    if C.HealRetreat ~= false then
      local hrp = ch:FindFirstChild("HumanoidRootPart") or ch.PrimaryPart
      local p = hrp and hrp.Position
      local threat, td = nil, 0
      if p then threat, td = nearestEnemy(p, 45) end
      if p and threat and td < math.clamp(tonumber(C.HealRetreatDist) or 25, 10, 80) then
        local goal = findSafeSpot(p, threat)
        if goal then
          -- Cover the whole retreat + drink, not just this tick's window.
          holdInventory(8)
          moveTo(goal, 2.5)
          -- Do not return into the mob's reach until the drink is finished; the
          -- magnet/attack loop will pull us back on its own afterwards.
          local used = useConsumable(item)
          pcall(function()
            task.wait(used and 0.6 or 0.25)
          end)
          state.lastConsume = os.clock()
          return
        end
      end
    end
    useConsumable(item)
  end

  local function tickAutoItem()
    if C.AutoItemEnabled ~= true then return end
    if state.busy then return end
    -- Auto Heal is mid-drink or retreating: let it finish so the two do not
    -- swap the hand back and forth every tick.
    if state.healActive then return end
    local now = os.clock()
    if now < (state.autoItemAt or 0) then return end
    local ch, hum = getChar()
    if not ch or not hum or hum.Health <= 0 then return end
    if ch:GetAttribute("IsDrinking") == true then return end
    local item = pickAutoItem()
    if not item then
      state.autoItemAt = now + 1
      return
    end
    local delay = math.clamp(tonumber(C.AutoItemDelay) or 5, 1, 60)
    state.lastConsume = now
    local used = useConsumable(item)
    local finish = os.clock()
    state.autoItemAt = finish + (used and delay or math.min(delay, 1))
  end

  local function tick()
    tickHeal()
    tickAutoItem()
  end

  KILL.spawn(function()
    while task.wait(0.25) do
      if C.HealEnabled == true or C.AutoItemEnabled == true then
        pcall(tick)
      else
        state.healActive = false
        setHealHold(false)
      end
    end
  end)

  function Z.AutoHeal(on)
    on = on and true or false
    C.HealEnabled = on
    state.healActive = false
    setHealHold(false)
    if not on then state.lastConsume = -1e9 end
    s()
    j("HealEnabled", on)
    notify("Auto Heal", on and "Activated (consumes healing items)" or "Deactivated")
  end

  function Z.AutoItem(on)
    on = on and true or false
    C.AutoItemEnabled = on
    if not on then state.autoItemAt = 0 end
    s()
    j("AutoItemEnabled", on)
    notify("Auto Item", on and "Activated (auto consumes items)" or "Deactivated")
  end

  AutoConsume = {
    tick = tick,
    use = useConsumable,
    -- Diagnostics for the Auto Heal "Test now" button: what the tick decided and
    -- whether a manual consume attempt succeeded.
    testHeal = function()
      local item = pickHealItem()
      if not item then
        local any = false
        for _, it in ipairs(availableItems()) do
          if it.meta.heal then any = true break end
        end
        return false, any and "heal item found but not selected" or "no heal item in inventory"
      end
      local ok, res = pcall(useConsumable, item)
      return ok and res == true, ("%s (serial %s)"):format(tostring(item.id), tostring(item.serial))
    end,
    state = function()
      return state.diag.phase, state.diag.reason, state.busy, state.healActive
    end,
    -- Full picture for the "Heal debug" button: what the picker sees, whether a
    -- Tool exists, which hotbar slot it sits in, and which use remotes were found.
    debug = function()
      local lines = {}
      local items = availableItems()
      lines[#lines + 1] = ("heal items: %d"):format(#listConsumables(true))
      for _, it in ipairs(items) do
        lines[#lines + 1] = ("  %s%s serial=%s slot=%s tool=%s heal=%s"):format(
          tostring(it.id), it.meta.heal and " [HEAL]" or "",
          tostring(it.serial), tostring(it.slot),
          tostring(it.tool and it.tool.Name or "nil"), tostring(it.meta.heal))
      end
      local rems = {}
      for _, r in ipairs(useRemotes()) do rems[#rems + 1] = r:GetFullName() end
      lines[#lines + 1] = ("use remotes (%d): %s"):format(#rems, table.concat(rems, ", "))
      local ch = l.Character
      lines[#lines + 1] = ("drinking=%s invLock=%s"):format(
        tostring(ch and ch:GetAttribute("IsDrinking")),
        tostring(Z.InvBusyUntil and os.clock() < Z.InvBusyUntil))
      return table.concat(lines, "\n")
    end,
    healItems = function() return listConsumables(true) end,
    consumableItems = function() return listConsumables(false) end,
    healValues = function()
      local out = {}
      for _, it in ipairs(listConsumables(true)) do out[#out + 1] = it.name end
      return out
    end,
    consumableValues = function()
      local out = {}
      for _, it in ipairs(listConsumables(false)) do out[#out + 1] = it.name end
      return out
    end,
    idForName = function(kind, name)
      local onlyHeal = kind == "heal"
      for _, it in ipairs(listConsumables(onlyHeal)) do
        if it.name == name or it.id == name then return it.id end
      end
      return nil
    end,
    pickDisplay = function(kind, value)
      local onlyHeal = kind == "heal"
      local sel = pickSet(value)
      local out = {}
      for _, it in ipairs(listConsumables(onlyHeal)) do
        if sel[it.id] or sel[it.name] then out[#out + 1] = it.name end
      end
      return out
    end,
    refresh = function()
      state.meta = {}
      state.registry = nil
      state.registryTried = -1e9
      state.pdModule = nil
      state.pdTried = -1e9
    end,
  }
  Z.AutoConsume = AutoConsume
end
