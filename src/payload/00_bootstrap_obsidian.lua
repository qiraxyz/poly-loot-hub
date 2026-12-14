-- 00_bootstrap_obsidian.lua
-- Dependency bootstrap for the Obsidian variant.
--
-- Fetches the Obsidian UI library bundled in lib/ObsidianOld.luau (override with
-- getgenv().KAWORU_OBSIDIAN_URL), then adds the small WindUI compatibility
-- touches the payload expects:
--   * Notify({ Title, Content, Duration })  -> Obsidian notification
--   * f:AddTheme / f:SetTheme              -> Library.Scheme colors
--
-- `f` stays in scope for every later module, exactly like the WindUI payload.

local function kaworuEnv()
  if type(getgenv) == "function" then
    local ok, env = pcall(getgenv)
    if ok and type(env) == "table" then
      return env
    end
  end
  return _G
end

local function kaworuRequire(url)
  local ok, src = pcall(function()
    return game:HttpGet(url)
  end)
  if not ok or type(src) ~= "string" or #src == 0 then
    error(("[kaworu] failed to fetch dependency: %s"):format(tostring(src)), 0)
  end
  local compiler = loadstring or load
  local chunk = compiler and compiler(src)
  if not chunk then
    error(("[kaworu] failed to compile dependency: %s"):format(url), 0)
  end
  return chunk()
end

local kaworuObsidianURL = kaworuEnv().KAWORU_OBSIDIAN_URL
  or "https://raw.githubusercontent.com/qiraxyz/poly-loot-hub/main/lib/ObsidianOld.luau"
local f = kaworuRequire(kaworuObsidianURL)

-- Obsidian notifications use Description/Time; the payload still speaks the
-- WindUI dialect (Content/Duration), so translate it once here.
do
  local notify = f.Notify
  f.Notify = function(self, info)
    if (getgenv()).NotifyEnabled == false then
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

-- 93_pumpkin_dungeon.lua drives the winter palette through WindUI's
-- AddTheme/SetTheme. Map the same palette onto Obsidian's Scheme so the
-- "Winter" settings keep working (snow/frost overlays already target frames).
do
  local defaults = {}
  for key, value in pairs(f.Scheme) do
    defaults[key] = value
  end

  local themes = {}
  local schemeMap = {
    Accent = "AccentColor",
    Background = "BackgroundColor",
    Button = "MainColor",
    Dialog = "MainColor",
    Outline = "OutlineColor",
    Text = "FontColor",
    Icon = "AccentColor",
  }

  if f.AddTheme == nil then
    function f:AddTheme(theme)
      if type(theme) == "table" and type(theme.Name) == "string" then
        themes[theme.Name] = theme
      end
    end
  end

  if f.SetTheme == nil then
    function f:SetTheme(name)
      local theme = themes[name]
      if theme then
        for source, target in pairs(schemeMap) do
          local color = theme[source]
          if typeof(color) == "Color3" then
            f.Scheme[target] = color
          end
        end
      else
        for key, value in pairs(defaults) do
          f.Scheme[key] = value
        end
      end
      pcall(function()
        f:UpdateColorsUsingRegistry()
      end)
    end
  end
end
