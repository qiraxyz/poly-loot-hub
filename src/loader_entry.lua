-- src/loader_entry.lua
-- Entrypoint used by dist/arveliohub_loader.lua.
--
-- Override the payload location before running:
--   getgenv().ARVELIOHUB_PAYLOAD_URL = "https://your.host/arveliohub_payload.lua"
--
-- `Loader` is provided by lib/loader.lua (the build wraps it in a closure).

local function entryEnv()
  if type(getgenv) == "function" then
    local ok, env = pcall(getgenv)
    if ok and type(env) == "table" then
      return env
    end
  end
  return _G
end

local env = entryEnv()
local payloadUrl = env.ARVELIOHUB_PAYLOAD_URL
  or "https://raw.githubusercontent.com/qiraxyz/poly-loot-hub/main/dist/arveliohub_payload.lua"

-- Let the payload know where it came from so "Auto execute after teleport" can
-- queue the same script without the user filling in a URL.
env.ARVELIOHUB_SELF_URL = payloadUrl

local loader = Loader.new({
  name = "arveliohub",
  url = payloadUrl,
  retries = 3,
})

local ok, err = pcall(function()
  return loader:load()
end)

if not ok then
  warn(("[arveliohub] load failed: %s"):format(tostring(err)))
end
