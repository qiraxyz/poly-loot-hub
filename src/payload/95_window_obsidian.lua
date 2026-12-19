-- 95_window_obsidian: Obsidian window plus a WindUI-compatible adapter.
--
-- The tab modules (97_tabs.lua) were written against WindUI's API:
--   window:Section{Title = ...}:Tab{Title = ...}
--   tab:Section{Title = ...}:Group{}:Toggle/Slider/Dropdown/...
--
-- This module keeps every call site untouched by wrapping Obsidian's
-- Window/Tab/Groupbox objects in small adapter tables:
--   * window:Section -> folder object; folder:Tab -> real Obsidian tab
--   * tab:Section -> AddGroupbox, alternating the left/right column
--   * Group -> passthrough (Obsidian groupboxes have no nested boxes)
--   * Paragraph/Toggle/Slider/Dropdown/Input/Button/Keybind/Colorpicker
--   * adapter:Set(value, fire) mirrors WindUI's option object
--
-- Obsidian does not expose Tab.Selected, so the adapter computes it from
-- Library.ActiveTab; this is what the lazy-tab loader below polls.

local library = f
local optionSeq = 0

local function optionId(kind)
  optionSeq = optionSeq + 1
  return string.format("arveliohub_%s_%d", kind, optionSeq)
end

-- Run an Obsidian setter without firing the payload callback (WindUI's
-- `option:Set(value, false)` contract).
local function setSilently(raw, method, ...)
  local callback = raw.Callback
  local changed = raw.Changed
  local changedCallback = raw.ChangedCallback

  raw.Callback = nil
  raw.Changed = nil
  raw.ChangedCallback = nil

  local ok, err = pcall(raw[method], raw, ...)

  raw.Callback = callback
  raw.Changed = changed
  raw.ChangedCallback = changedCallback

  if not ok then
    error(err, 0)
  end
end

-- Wrap a raw Obsidian option. Unknown fields and methods are forwarded, so
-- code that used the WindUI option object keeps working.
local function wrapOption(raw, setter)
  local object = {}

  function object:Set(value, fire)
    if setter then
      return setter(raw, value, fire)
    end
    if fire == false then
      return setSilently(raw, "SetValue", value)
    end
    return raw:SetValue(value)
  end

  return setmetatable(object, {
    __index = function(_, key)
      local value = raw[key]
      if type(value) == "function" then
        return function(_, ...)
          return value(raw, ...)
        end
      end
      return value
    end,
  })
end

local function setPlain(raw, value, fire)
  if fire == false then
    return setSilently(raw, "SetValue", value)
  end
  return raw:SetValue(value)
end

local function setColor(raw, value, fire)
  if typeof(value) ~= "Color3" then
    return nil
  end
  if fire == false then
    return setSilently(raw, "SetValueRGB", value)
  end
  return raw:SetValueRGB(value)
end

local function keyName(value)
  if value == nil then
    return "None"
  end
  if typeof(value) == "EnumItem" then
    return value.Name
  end
  return tostring(value)
end

local function setKey(raw, value, fire)
  local mode = raw.Mode or "Toggle"
  local data = { keyName(value), mode }
  if fire == false then
    return setSilently(raw, "SetValue", data)
  end
  return raw:SetValue(data)
end

local function sliderRounding(step)
  step = tonumber(step) or 0
  if step <= 0 or step >= 1 then
    return 0
  end
  local text = string.format("%.6f", step):gsub("0+$", "")
  local decimals = text:match("%.(%d+)")
  return decimals and #decimals or 0
end

------------------------------------------------------------------------
-- Paragraph (WindUI's rich text block)
------------------------------------------------------------------------

local function createParagraph(group, info)
  info = info or {}

  local container = group._real.Container
  local image

  if container then
    image = Instance.new("ImageLabel")
    image.BackgroundTransparency = 1
    image.BorderSizePixel = 0
    image.Size = UDim2.new(1, 0, 0, tonumber(info.ImageSize) or 48)
    image.ScaleType = Enum.ScaleType.Fit
    image.Visible = false
    image.Parent = container
  end

  local title = group._real:AddLabel({
    Text = tostring(info.Title or ""),
    DoesWrap = true,
  })

  local desc = group._real:AddLabel({
    Text = "",
    DoesWrap = true,
    Size = 13,
  })
  desc:SetVisible(false)

  local paragraph = {}

  function paragraph:SetTitle(text)
    if title then
      title:SetText(tostring(text or ""))
    end
  end

  function paragraph:SetDesc(text)
    if not desc then
      return
    end
    local value = tostring(text or "")
    if value == "" then
      desc:SetVisible(false)
    else
      desc:SetVisible(true)
      desc:SetText(value)
    end
  end

  function paragraph:SetImage(url, height)
    if not image then
      return
    end
    if type(url) == "string" and url ~= "" then
      image.Image = url
      if tonumber(height) then
        image.Size = UDim2.new(1, 0, 0, tonumber(height))
      end
      image.Visible = true
    else
      image.Visible = false
    end
    pcall(function()
      group._real:Resize()
    end)
  end

  function paragraph:Destroy()
    if image then
      pcall(function()
        image:Destroy()
      end)
      image = nil
    end
    if title then
      pcall(function()
        title:Destroy()
      end)
      title = nil
    end
    if desc then
      pcall(function()
        desc:Destroy()
      end)
      desc = nil
    end
  end

  paragraph:SetDesc(info.Desc)
  if info.Image then
    paragraph:SetImage(info.Image, info.ImageSize)
  end

  return paragraph
end

------------------------------------------------------------------------
-- Groupbox (WindUI "section")
------------------------------------------------------------------------

local Groupbox = {}
Groupbox.__index = Groupbox

function Groupbox:Group()
  return self
end

function Groupbox:Notify(info)
  return library:Notify(info)
end

function Groupbox:Section(info)
  return self._tab:Section(info)
end

function Groupbox:Space()
  return self._real:AddDivider()
end

function Groupbox:Divider()
  return self._real:AddDivider()
end

function Groupbox:Paragraph(info)
  return createParagraph(self, info)
end

function Groupbox:Toggle(info)
  info = info or {}
  local id = optionId("toggle")
  local default = info.Value
  if default == nil then
    default = info.Default
  end
  local raw = self._real:AddToggle(id, {
    Text = info.Title or info.Text or "Toggle",
    Default = default == true,
    Tooltip = info.Desc,
    Callback = info.Callback,
    Changed = info.Changed,
  })
  return wrapOption(raw, setPlain)
end

function Groupbox:Slider(info)
  info = info or {}
  local value = type(info.Value) == "table" and info.Value or {}
  local id = optionId("slider")
  local raw = self._real:AddSlider(id, {
    Text = info.Title or "Slider",
    Default = tonumber(value.Default or info.Default) or 0,
    Min = tonumber(value.Min or info.Min) or 0,
    Max = tonumber(value.Max or info.Max) or 100,
    Rounding = sliderRounding(info.Step),
    Tooltip = info.Desc,
    Callback = info.Callback,
  })
  return wrapOption(raw, setPlain)
end

function Groupbox:Dropdown(info)
  info = info or {}
  local values = info.Values or {}
  local default = info.Value
  if default == nil then
    default = info.Default
  end
  local multi = info.Multi == true
  local id = optionId("dropdown")

  local callback = info.Callback and function(selected)
    if not multi then
      return info.Callback(selected)
    end
    local list = {}
    for key in pairs(selected or {}) do
      list[#list + 1] = tostring(key)
    end
    return info.Callback(list)
  end

  local raw = self._real:AddDropdown(id, {
    Text = info.Title or "Dropdown",
    Values = values,
    Default = default,
    Multi = multi,
    AllowNull = info.AllowNone == true or multi,
    Searchable = #values > 10,
    Tooltip = info.Desc,
    Callback = callback,
  })
  return wrapOption(raw, setPlain)
end

function Groupbox:Input(info)
  info = info or {}
  local id = optionId("input")
  local raw = self._real:AddInput(id, {
    Text = info.Title or "Input",
    Default = tostring(info.Value or info.Default or ""),
    Placeholder = info.Placeholder or "",
    Tooltip = info.Desc,
    Callback = info.Callback,
  })
  return wrapOption(raw, function(target, value, fire)
    return setPlain(target, tostring(value or ""), fire)
  end)
end

function Groupbox:Button(info)
  info = info or {}
  return self._real:AddButton({
    Text = info.Title or info.Text or "Button",
    Func = info.Callback,
    Tooltip = info.Desc,
    Risky = info.Risky,
  })
end

function Groupbox:Keybind(info)
  info = info or {}
  local id = optionId("key")
  local label = self._real:AddLabel({
    Text = info.Title or "Keybind",
    DoesWrap = false,
  })
  label:AddKeyPicker(id, {
    Text = info.Title or "Keybind",
    Default = keyName(info.Value),
    Mode = "Toggle",
    NoUI = false,
    ChangedCallback = function(key)
      if info.Callback then
        info.Callback(keyName(key))
      end
    end,
  })
  local raw = library.Options[id]
  if not raw then
    return nil
  end
  return wrapOption(raw, setKey)
end

function Groupbox:Colorpicker(info)
  info = info or {}
  local id = optionId("color")
  local label = self._real:AddLabel({
    Text = info.Title or "Color",
    DoesWrap = false,
  })
  local default = info.Default
  if typeof(default) ~= "Color3" then
    default = Color3.fromRGB(255, 255, 255)
  end
  label:AddColorPicker(id, {
    Default = default,
    Title = info.Title or "Color",
    Callback = info.Callback,
  })
  local raw = library.Options[id]
  if not raw then
    error("arveliohub: color picker was not created", 0)
  end
  return wrapOption(raw, setColor)
end

------------------------------------------------------------------------
-- Tab
------------------------------------------------------------------------

local Tabbox = {}
Tabbox.__index = Tabbox

function Tabbox:Tab(info)
  info = info or {}
  local real = self._real:AddTab(info.Title or info.Name or "Tab", info.Icon)
  return setmetatable({ _real = real, _tab = self._tab }, Groupbox)
end

local Tab = {}

function Tab:_newGroupbox(info)
  info = info or {}
  local side = info.Side
  if side ~= 1 and side ~= 2 then
    self._side = (self._side or 0) + 1
    side = (self._side % 2 == 1) and 1 or 2
  end
  local real = self._real:AddGroupbox({
    Side = side,
    Name = info.Title or "Options",
    IconName = info.Icon,
  })
  return setmetatable({ _real = real, _tab = self }, Groupbox)
end

function Tab:Tabbox(info)
  info = info or {}
  local side = info.Side
  if side ~= 1 and side ~= 2 then
    self._side = (self._side or 0) + 1
    side = (self._side % 2 == 1) and 1 or 2
  end
  local real = self._real:AddTabbox({
    Side = side,
    Name = info.Title or info.Name,
  })
  return setmetatable({ _real = real, _tab = self }, Tabbox)
end

function Tab:_defaultGroup()
  if not self._fallback then
    self._fallback = self:_newGroupbox({ Title = "Controls" })
  end
  return self._fallback
end

function Tab:Section(info)
  return self:_newGroupbox(info)
end

function Tab:Group()
  return self:_defaultGroup()
end

function Tab:Paragraph(info)
  return self:_defaultGroup():Paragraph(info)
end

function Tab:Toggle(info)
  return self:_defaultGroup():Toggle(info)
end

function Tab:Slider(info)
  return self:_defaultGroup():Slider(info)
end

function Tab:Dropdown(info)
  return self:_defaultGroup():Dropdown(info)
end

function Tab:Input(info)
  return self:_defaultGroup():Input(info)
end

function Tab:Button(info)
  return self:_defaultGroup():Button(info)
end

function Tab:Keybind(info)
  return self:_defaultGroup():Keybind(info)
end

function Tab:Colorpicker(info)
  return self:_defaultGroup():Colorpicker(info)
end

function Tab:Space()
  return self:_defaultGroup():Space()
end

function Tab:Divider()
  return self:_defaultGroup():Divider()
end

function Tab:Notify(info)
  return library:Notify(info)
end

Tab.__index = function(self, key)
  if key == "Selected" then
    return library.ActiveTab == self._real
  end

  local method = rawget(Tab, key)
  if method ~= nil then
    return method
  end

  local value = self._real[key]
  if type(value) == "function" then
    return function(_, ...)
      return value(self._real, ...)
    end
  end
  return value
end

------------------------------------------------------------------------
-- Window and Z.fold folders
------------------------------------------------------------------------

local Folder = {}
Folder.__index = Folder

function Folder:Tab(info)
  return self._window:_newTab(info)
end

function Folder:Section()
  return self
end

function Folder:Notify(info)
  return library:Notify(info)
end

local Window = {}

function Window:_newTab(info)
  info = info or {}
  local real = self._real:AddTab({
    Name = info.Title or "Tab",
    Icon = info.Icon,
  })
  local tab = setmetatable({
    _real = real,
    _window = self,
    UIElements = {
      Main = real.Sides and real.Sides[1] and real.Sides[1].Parent,
    },
  }, Tab)
  self._tabs[#self._tabs + 1] = tab
  return tab
end

function Window:Tab(info)
  return self:_newTab(info)
end

function Window:Section(info)
  info = info or {}
  return setmetatable({
    _window = self,
    _name = info.Title,
    _icon = info.Icon,
  }, Folder)
end

function Window:SetToggleKey(key)
  if key ~= nil then
    library.ToggleKeybind = key
  end
end

function Window:Notify(info)
  return library:Notify(info)
end

Window.__index = function(self, key)
  if key == "Size" then
    local main = self.UIElements and self.UIElements.Main
    if main then
      return main.Size
    end
    return UDim2.fromOffset(640, 480)
  end

  local method = rawget(Window, key)
  if method ~= nil then
    return method
  end

  local value = self._real[key]
  if type(value) == "function" then
    return function(_, ...)
      return value(self._real, ...)
    end
  end
  return value
end

local viewport = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or Vector2.new(1280, 720)
local savedWidth = tonumber(C.MenuW) or 0
local savedHeight = tonumber(C.MenuH) or 0
local width = savedWidth >= 480 and savedWidth or 620
local height = savedHeight >= 360 and savedHeight or 520
width = math.clamp(width, 480, math.max(480, viewport.X - 80))
height = math.clamp(height, 360, math.max(360, viewport.Y - 80))

local function applyAccentHex(hex)
  local clean = tostring(hex or ""):gsub("[^%x]", "")
  if #clean ~= 6 then
    return false
  end
  local r = tonumber(clean:sub(1, 2), 16)
  local g = tonumber(clean:sub(3, 4), 16)
  local b = tonumber(clean:sub(5, 6), 16)
  if not (r and g and b) then
    return false
  end
  local scheme = library.Scheme
  if type(scheme) == "table" then
    scheme.AccentColor = Color3.fromRGB(r, g, b)
    pcall(function()
      library:UpdateColorsUsingRegistry()
    end)
  end
  return true
end

Z.SetAccent = applyAccentHex
applyAccentHex((type(getgenv) == "function" and getgenv().AccentCol) or "DC3232")

do
  local lu = (type(getgenv) == "function" and getgenv().ARVELIOHUB_LOAD_UI) or _G.ARVELIOHUB_LOAD_UI
  if lu and lu.setStatus then
    pcall(lu.setStatus, "Building menu...", 0.75)
  end
end

local realWindow = library:CreateWindow({
  Title = "arveliohub",
  Footer = "free build " .. tostring((type(getgenv) == "function" and getgenv().ARVELIOHUB_VERSION) or "v1.0.0"),
  Icon = "crosshair",
  NotifySide = "Right",
  Size = UDim2.fromOffset(width, height),
  ToggleKeybind = Enum.KeyCode[C.MenuBind] or Enum.KeyCode.Zero,
  AutoShow = C.AutoHideMenu ~= true,
})

local dd = setmetatable({
  _real = realWindow,
  _tabs = {},
}, Window)

do
  local screen = library.ScreenGui
  local main
  if screen then
    main = screen:FindFirstChild("Main")
    if not main then
      for _, child in ipairs(screen:GetDescendants()) do
        if child.Name == "Main" and child:IsA("GuiObject") then
          main = child
          break
        end
      end
    end
  end
  dd.UIElements = { Main = main }
end

Z.Win = dd
Z.TABS_OPT = {
  "Combat",
  "Movement",
  "Inventory",
  "Collect",
  "Dungeon",
  "Dungeon Event",
  "Heroes",
  "Misc",
}
Z.LAZY = {
  Inventory = true,
  Collect = true,
  Dungeon = true,
  ["Dungeon Event"] = true,
  Heroes = true,
}

------------------------------------------------------------------------
-- Lazy tabs
------------------------------------------------------------------------

Z._stub = nil
Z._lazyList = {}

do
  local constructors = {
    Section = true,
    Tabbox = true,
    Group = true,
    Toggle = true,
    Slider = true,
    Button = true,
    Keybind = true,
    Input = true,
    Dropdown = true,
    Paragraph = true,
    Space = true,
    Divider = true,
    Colorpicker = true,
    Tab = true,
  }

  local Stub = {}

  local function newNode(method, args)
    return setmetatable({
      __m = method,
      __a = args,
      __kids = {},
      __acts = {},
      __real = nil,
    }, Stub)
  end

  Stub.__index = function(self, key)
    return function(_, ...)
      if _ ~= self then
        return nil
      end

      local real = rawget(self, "__real")
      if real then
        local value = real[key]
        if type(value) == "function" then
          return value(real, ...)
        end
        return value
      end

      local args = { ... }

      if constructors[key] then
        local child = newNode(key, args)
        local kids = rawget(self, "__kids")
        kids[#kids + 1] = child
        return child
      end

      local first = (rawget(self, "__a"))[1]
      local method = rawget(self, "__m")

      if type(first) == "table" and (key == "Set" or key == "SetValue" or key == "SetDesc" or key == "SetTitle") then
        if key == "SetDesc" then
          first.Desc = args[1]
        elseif key == "SetTitle" then
          first.Title = args[1]
        elseif method == "Slider" then
          if type(first.Value) == "table" then
            first.Value.Default = args[1]
          end
        elseif method == "Colorpicker" then
          first.Default = args[1]
        else
          first.Value = args[1]
        end
        return nil
      end

      local acts = rawget(self, "__acts")
      acts[#acts + 1] = { key, args }
      return nil
    end
  end

  Stub.__call = function(self)
    return self
  end

  local function applyNode(node, target)
    local ok, real = pcall(function()
      local method = node.__m
      return target[method](target, table.unpack(node.__a))
    end)
    if not ok or real == nil then
      return
    end

    node.__real = real

    for _, act in ipairs(node.__acts) do
      local fn = real[act[1]]
      if type(fn) == "function" then
        pcall(fn, real, table.unpack(act[2]))
      end
    end

    for index = 1, #node.__kids do
      applyNode(node.__kids[index], real)
      if index % 4 == 0 then
        task.wait()
      end
    end
  end

  local function applyRoot(node)
    local target = node.__tab
    for index = 1, #node.__kids do
      applyNode(node.__kids[index], target)
      task.wait()
    end
    node.__real = target
    for _, act in ipairs(node.__acts) do
      local fn = target[act[1]]
      if type(fn) == "function" then
        pcall(fn, target, table.unpack(act[2]))
      end
    end
  end

  function Z.LazyWrap(tab, title)
    local node = newNode("Tab", { {} })
    node.__tab = tab
    node.__title = title
    Z._lazyList[#Z._lazyList + 1] = node
    Z._stub = node
    return node
  end

  KILL.spawn(function()
    while task.wait(0.5) do
      local list = Z._lazyList
      for index = #list, 1, -1 do
        local node = list[index]
        local selected = false
        pcall(function()
          selected = node.__tab.Selected == true
        end)
        if selected then
          table.remove(list, index)
          KILL.spawn(function()
            pcall(applyRoot, node)
          end)
        end
      end
    end
  end)
end
