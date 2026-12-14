-- 00_bootstrap.lua
-- Dependency bootstrap: fetch + compile WindUI through a small helper so the
-- payload does not hard-code its loader. `f` stays in scope for later modules.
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

local ARVELIOHUB_WINDUI_URL = arveliohubEnv().ARVELIOHUB_WINDUI_URL
  or "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"
local f = arveliohubRequire(ARVELIOHUB_WINDUI_URL)

do
  local c = f.Notify
  f.Notify = function(f, I)
    if (getgenv()).NotifyEnabled == false then
      return
    end
    return c(f, I)
  end
end
