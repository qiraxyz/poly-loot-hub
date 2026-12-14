--[[
  arveliohub Loader Library
  -------------------------
  Small, dependency-free loader used by the arveliohub payload and by any other
  module bundle.

  Features
    * fetch remote sources with cache + retry
    * register local / remote / embedded modules
    * compose every registered module into ONE Lua source string
    * compile + run the composed source with a clear error prefix

  Usage (module):
    local Loader = loadstring(game:HttpGet(".../lib/loader.lua"))()
    local L = Loader.new({ name = "arveliohub" })
    L:add("module-a", "...lua...")
    L:addRemote("module-b", "https://example/module-b.lua")
    L:run(L:compose())

  Usage (remote payload):
    local L = Loader.new({ url = "https://example/payload.lua" })
    L:load()
]]

local Loader = {}
Loader.__index = Loader
Loader.VERSION = "1.0.0"
Loader.DEFAULT_RETRIES = 3

local function executorEnv()
  if type(getgenv) == "function" then
    local ok, env = pcall(getgenv)
    if ok and type(env) == "table" then
      return env
    end
  end
  return _G
end

local function defaultHttpGet(url)
  return game:HttpGet(url)
end

local function readLocalFile(path)
  if type(readfile) ~= "function" then
    return nil, "readfile is not available in this executor"
  end
  local ok, data = pcall(readfile, path)
  if not ok then
    return nil, tostring(data)
  end
  if type(data) ~= "string" then
    return nil, "readfile returned a non-string value"
  end
  return data
end

local function compileSource(source, chunkName)
  local compiler = loadstring or load
  if type(compiler) ~= "function" then
    return nil, "no compiler available (loadstring/load missing)"
  end
  local chunk, err = compiler(source, chunkName or "=arveliohub")
  if not chunk then
    return nil, err or "compile failed"
  end
  return chunk
end

function Loader.new(options)
  options = options or {}
  local self = setmetatable({}, Loader)
  self.name = options.name or "arveliohub"
  self.env = options.env or executorEnv()
  self.httpGet = options.httpGet or defaultHttpGet
  self.retries = tonumber(options.retries) or Loader.DEFAULT_RETRIES
  self.url = options.url
  self.modules = {}
  self.order = {}
  self.cache = {}
  return self
end

function Loader:add(name, source)
  if type(name) ~= "string" or name == "" then
    error("Loader:add expects a non-empty module name", 2)
  end
  if type(source) ~= "string" then
    error(("Loader:add(%q) expects a source string"):format(name), 2)
  end
  if not self.modules[name] then
    table.insert(self.order, name)
  end
  self.modules[name] = source
  return self
end

function Loader:addFile(name, path)
  local source, err = readLocalFile(path)
  if not source then
    error(("Loader:addFile(%q): %s"):format(name, tostring(err)), 2)
  end
  return self:add(name, source)
end

function Loader:fetch(url, force)
  if type(url) ~= "string" or url == "" then
    return nil, "invalid url"
  end
  if not force and self.cache[url] then
    return self.cache[url]
  end

  local lastError
  for _ = 1, self.retries do
    local ok, result = pcall(self.httpGet, url)
    if ok and type(result) == "string" and #result > 0 then
      self.cache[url] = result
      return result
    end
    lastError = result
  end

  return nil, tostring(lastError)
end

function Loader:addRemote(name, url)
  local source, err = self:fetch(url)
  if not source then
    error(("Loader:addRemote(%q): %s"):format(name, tostring(err)), 2)
  end
  return self:add(name, source)
end

-- Concatenate every registered module into a single Lua source string.
function Loader:compose(header)
  local parts = {}
  if header ~= false then
    table.insert(parts, header or ("-- composed by arveliohub Loader v" .. Loader.VERSION))
  end
  for _, name in ipairs(self.order) do
    table.insert(parts, ("-- module: %s"):format(name))
    table.insert(parts, self.modules[name])
  end
  return table.concat(parts, "\n")
end

function Loader:run(source, ...)
  local chunk, err = compileSource(source, "=" .. self.name .. "_payload")
  if not chunk then
    error(("[%s] %s"):format(self.name, tostring(err)), 0)
  end
  return chunk(...)
end

-- Load from self.url when present, otherwise from the registered modules.
function Loader:load(...)
  if self.url then
    local source, err = self:fetch(self.url)
    if not source then
      error(("[%s] fetch failed: %s"):format(self.name, tostring(err)), 0)
    end
    return self:run(source, ...)
  end
  return self:run(self:compose(), ...)
end

return Loader
