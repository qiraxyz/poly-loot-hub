-- 00_bootstrap_obsidian.lua
-- Dependency bootstrap for the arveliohub Obsidian variant.
--
-- Fetches the Obsidian UI library bundled in lib/ObsidianOld.luau (override with
-- getgenv().ARVELIOHUB_OBSIDIAN_URL), then applies the arveliohub look:
--   * Notify({ Title, Content, Duration })  -> Obsidian notification
--   * pure-black window background + colorful accent
--
-- `f` stays in scope for every later module, exactly like the WindUI payload.

local function arveliohubEnv()
  if type(getgenv) == "function" then
    local ok, env = pcall(getgenv)
    if ok and type(env) == "table" then
      return env
    end
  end
  return _G
end

local arveliohubEnvTbl = arveliohubEnv()
arveliohubEnvTbl.ARVELIOHUB_VERSION = arveliohubEnvTbl.ARVELIOHUB_VERSION or "v1.0.0"

if not arveliohubEnvTbl.ARVELIOHUB_LOAD_UI then
  pcall(function()
    local cg = game:GetService("CoreGui")
    local pl = game:GetService("Players").LocalPlayer
    local sg = Instance.new("ScreenGui")
    sg.Name = "arveliohub_loading"
    sg.ResetOnSpawn = false
    sg.IgnoreGuiInset = true
    sg.DisplayOrder = 1000
    if syn and syn.protect_gui then pcall(syn.protect_gui, sg) end
    pcall(function() sg.Parent = (gethui and gethui()) or cg end)
    if not sg.Parent and pl then sg.Parent = pl:WaitForChild("PlayerGui") end

    local box = Instance.new("Frame")
    box.AnchorPoint = Vector2.new(0.5, 0.5)
    box.Position = UDim2.fromScale(0.5, 0.5)
    box.Size = UDim2.fromOffset(260, 84)
    box.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    box.BorderSizePixel = 0
    box.Parent = sg
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 8)
    local st = Instance.new("UIStroke", box)
    st.Color = Color3.fromRGB(220, 50, 50)
    st.Thickness = 1

    local title = Instance.new("TextLabel", box)
    title.BackgroundTransparency = 1
    title.Position = UDim2.fromOffset(14, 12)
    title.Size = UDim2.new(1, -80, 0, 20)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 15
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.TextColor3 = Color3.fromRGB(240, 240, 240)
    title.Text = "arveliohub"

    local vLbl = Instance.new("TextLabel", box)
    vLbl.BackgroundTransparency = 1
    vLbl.Position = UDim2.new(1, -74, 0, 12)
    vLbl.Size = UDim2.fromOffset(60, 20)
    vLbl.Font = Enum.Font.GothamMedium
    vLbl.TextSize = 12
    vLbl.TextXAlignment = Enum.TextXAlignment.Right
    vLbl.TextColor3 = Color3.fromRGB(220, 50, 50)
    vLbl.Text = arveliohubEnvTbl.ARVELIOHUB_VERSION

    local sub = Instance.new("TextLabel", box)
    sub.BackgroundTransparency = 1
    sub.Position = UDim2.fromOffset(14, 36)
    sub.Size = UDim2.new(1, -28, 0, 16)
    sub.Font = Enum.Font.Gotham
    sub.TextSize = 12
    sub.TextXAlignment = Enum.TextXAlignment.Left
    sub.TextColor3 = Color3.fromRGB(170, 170, 170)
    sub.Text = "Loading..."

    local track = Instance.new("Frame", box)
    track.Position = UDim2.new(0, 14, 1, -18)
    track.Size = UDim2.new(1, -28, 0, 4)
    track.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
    track.BorderSizePixel = 0
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame", track)
    fill.Size = UDim2.fromScale(0.35, 1)
    fill.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
    fill.BorderSizePixel = 0
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    arveliohubEnvTbl.ARVELIOHUB_LOAD_UI = {
      gui = sg,
      setStatus = function(txt, pct)
        if txt then sub.Text = tostring(txt) end
        if type(pct) == "number" then
          fill.Size = UDim2.fromScale(math.clamp(pct, 0, 1), 1)
        end
      end,
      close = function()
        pcall(function() sg:Destroy() end)
        if arveliohubEnvTbl.ARVELIOHUB_LOAD_UI and arveliohubEnvTbl.ARVELIOHUB_LOAD_UI.gui == sg then
          arveliohubEnvTbl.ARVELIOHUB_LOAD_UI = nil
        end
      end,
    }
  end)
end

if arveliohubEnvTbl.ARVELIOHUB_LOAD_UI and arveliohubEnvTbl.ARVELIOHUB_LOAD_UI.setStatus then
  pcall(arveliohubEnvTbl.ARVELIOHUB_LOAD_UI.setStatus, "Loading UI library...", 0.45)
end

local function arveliohubRequire(url)
  local ok, src = pcall(function()
    return game:HttpGet(url)
  end)
  if not ok or type(src) ~= "string" or #src == 0 then
    if arveliohubEnvTbl.ARVELIOHUB_LOAD_UI and arveliohubEnvTbl.ARVELIOHUB_LOAD_UI.close then
      pcall(arveliohubEnvTbl.ARVELIOHUB_LOAD_UI.close)
    end
    error(("[arveliohub] failed to fetch dependency: %s"):format(tostring(src)), 0)
  end
  local compiler = loadstring or load
  local chunk = compiler and compiler(src)
  if not chunk then
    if arveliohubEnvTbl.ARVELIOHUB_LOAD_UI and arveliohubEnvTbl.ARVELIOHUB_LOAD_UI.close then
      pcall(arveliohubEnvTbl.ARVELIOHUB_LOAD_UI.close)
    end
    error(("[arveliohub] failed to compile dependency: %s"):format(url), 0)
  end
  return chunk()
end

local arveliohubObsidianURL = arveliohubEnvTbl.ARVELIOHUB_OBSIDIAN_URL
  or "https://raw.githubusercontent.com/qiraxyz/poly-loot-hub/main/lib/ObsidianOld.luau"
local f = arveliohubRequire(arveliohubObsidianURL)

-- Obsidian notifications use Description/Time; the payload still speaks the
-- WindUI dialect (Content/Duration), so translate it once here.
do
  local notify = f.Notify
  f.Notify = function(self, info)
    if not (getgenv()).NotifyEnabled and not (type(info) == "table" and info.Force) then
      return nil
    end
    if type(info) == "table" then
      return notify(self, {
        Title = info.Title,
        Description = info.Content or info.Desc or info.Description,
        Time = tonumber(info.Duration) or tonumber(info.Time) or 4,
        Icon = info.Icon,
        BigIcon = info.BigIcon,
        SoundId = info.SoundId,
      })
    end
    return notify(self, info)
  end
end

-- Menu palette: black background, neutral dark controls, colorful accent.
do
  local scheme = f.Scheme
  if type(scheme) == "table" then
    scheme.BackgroundColor = Color3.fromRGB(0, 0, 0)
    scheme.MainColor = Color3.fromRGB(18, 18, 18)
    scheme.OutlineColor = Color3.fromRGB(45, 45, 45)
    scheme.FontColor = Color3.fromRGB(240, 240, 240)
    scheme.AccentColor = Color3.fromRGB(220, 50, 50)
    scheme.DarkColor = Color3.fromRGB(0, 0, 0)
    scheme.WhiteColor = Color3.new(1, 1, 1)
    f.IsLightTheme = false
    pcall(function()
      f:UpdateColorsUsingRegistry()
    end)
  end
end
