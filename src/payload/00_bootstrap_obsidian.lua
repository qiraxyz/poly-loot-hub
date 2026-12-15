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

local function arveliohubRequire(url)
  local ok, src = pcall(function()
    return game:HttpGet(url)
  end)
  if not ok or type(src) ~= "string" or #src == 0 then
    error(("[arveliohub] failed to fetch dependency: %s"):format(tostring(src)), 0)
  end
  local compiler = loadstring or load
  local chunk = compiler and compiler(src)
  if not chunk then
    error(("[arveliohub] failed to compile dependency: %s"):format(url), 0)
  end
  return chunk()
end

local arveliohubObsidianURL = arveliohubEnv().ARVELIOHUB_OBSIDIAN_URL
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
