-- src/loader_entry.lua
-- Entrypoint used by dist/kaworu_free_loader.lua.
--
-- Override the payload location before running:
--   getgenv().KAWORU_PAYLOAD_URL = "https://your.host/kaworu_free_payload.lua"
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
local payloadUrl = env.KAWORU_PAYLOAD_URL
  or "https://raw.githubusercontent.com/cosxdeced-bot/kaw0rufree/refs/heads/main/kaw0ru_free.lua"

local loader = Loader.new({
  name = "kaworu",
  url = payloadUrl,
  retries = 3,
})

local ok, err = pcall(function()
  return loader:load()
end)

if not ok then
  warn(("[kaworu] load failed: %s"):format(tostring(err)))
end
