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
local ver = env.ARVELIOHUB_VERSION or "v1.0.0"
env.ARVELIOHUB_VERSION = ver

if not env.ARVELIOHUB_LOAD_UI then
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
    vLbl.Text = ver

    local sub = Instance.new("TextLabel", box)
    sub.BackgroundTransparency = 1
    sub.Position = UDim2.fromOffset(14, 36)
    sub.Size = UDim2.new(1, -28, 0, 16)
    sub.Font = Enum.Font.Gotham
    sub.TextSize = 12
    sub.TextXAlignment = Enum.TextXAlignment.Left
    sub.TextColor3 = Color3.fromRGB(170, 170, 170)
    sub.Text = "Fetching payload..."

    local track = Instance.new("Frame", box)
    track.Position = UDim2.new(0, 14, 1, -18)
    track.Size = UDim2.new(1, -28, 0, 4)
    track.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
    track.BorderSizePixel = 0
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame", track)
    fill.Size = UDim2.fromScale(0.2, 1)
    fill.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
    fill.BorderSizePixel = 0
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    env.ARVELIOHUB_LOAD_UI = {
      gui = sg,
      setStatus = function(txt, pct)
        if txt then sub.Text = tostring(txt) end
        if type(pct) == "number" then
          fill.Size = UDim2.fromScale(math.clamp(pct, 0, 1), 1)
        end
      end,
      close = function()
        pcall(function() sg:Destroy() end)
        if env.ARVELIOHUB_LOAD_UI and env.ARVELIOHUB_LOAD_UI.gui == sg then
          env.ARVELIOHUB_LOAD_UI = nil
        end
      end,
    }
  end)
end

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
  if env.ARVELIOHUB_LOAD_UI and env.ARVELIOHUB_LOAD_UI.close then
    pcall(env.ARVELIOHUB_LOAD_UI.close)
  end
  warn(("[arveliohub] load failed: %s"):format(tostring(err)))
end
