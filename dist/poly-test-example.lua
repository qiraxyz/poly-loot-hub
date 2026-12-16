-- CrezHub: UI library + Auto Farm + Dungeon (+ Auto Equip Weapon) + Xmas Dungeon Path + Auto Again
-- INSERT / RightShift / tombol "C" = buka tutup menu

if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local VIM = game:GetService("VirtualInputManager")

local LP = Players.LocalPlayer

-- eksekusi ulang: matikan instance lama dulu
local env = (getgenv and getgenv()) or shared
if env.CrezUnload then env.CrezUnload() end
if env.XmasUnload then env.XmasUnload() end -- script Xmas versi terpisah, kalau masih jalan

-- status Xmas dungeon, dipakai bareng farm loop / dungeon loop
local xmas = {
    checking = true,  -- masih deteksi awal
    detected = false, -- lagi di Xmas dungeon
    busy = false,     -- path Xmas lagi pegang karakter
    walking = false,  -- mode jalan: Custom WalkSpeed jangan nimpa
}

----------------------------------------------------------------------
-- LIBRARY
----------------------------------------------------------------------
local Theme = {
    Black   = Color3.fromRGB(10, 10, 10),
    Panel   = Color3.fromRGB(20, 16, 17),
    Element = Color3.fromRGB(30, 24, 26),
    Red     = Color3.fromRGB(200, 25, 40),
    DarkRed = Color3.fromRGB(85, 5, 15),
    Text    = Color3.fromRGB(240, 240, 240),
    Sub     = Color3.fromRGB(255, 255, 255),
    Off     = Color3.fromRGB(60, 52, 54),
}

local Library = { Flags = {}, Alive = true, _conns = {} }

local function new(class, props, parent)
    local o = Instance.new(class)
    for k, v in pairs(props) do o[k] = v end
    o.Parent = parent
    return o
end

local function corner(o, r)
    new("UICorner", { CornerRadius = UDim.new(0, r or 6) }, o)
end

local function gradient(o, a, b, rot)
    o.BackgroundColor3 = Color3.new(1, 1, 1) -- UIGradient mengalikan warna dasar
    new("UIGradient", { Color = ColorSequence.new(a, b), Rotation = rot or 0 }, o)
end

local function tween(o, props)
    TweenService:Create(o, TweenInfo.new(0.15), props):Play()
end

local function connect(signal, fn)
    local c = signal:Connect(fn)
    table.insert(Library._conns, c)
    return c
end

local function isPress(i)
    return i.UserInputType == Enum.UserInputType.MouseButton1
        or i.UserInputType == Enum.UserInputType.Touch
end

local function isMove(i)
    return i.UserInputType == Enum.UserInputType.MouseMovement
        or i.UserInputType == Enum.UserInputType.Touch
end

-- drag generik, dipakai window dan slider
local function draggable(handle, onStart, onMove)
    local active
    connect(handle.InputBegan, function(i)
        if isPress(i) then
            active = i
            onStart(i)
        end
    end)
    connect(UIS.InputChanged, function(i)
        if active and isMove(i) then onMove(i) end
    end)
    connect(UIS.InputEnded, function(i)
        if active and (i == active or i.UserInputType == Enum.UserInputType.MouseButton1) then
            active = nil
        end
    end)
end

local function guiParent()
    if gethui then return gethui() end
    local ok, core = pcall(function()
        local c = game:GetService("CoreGui")
        local probe = Instance.new("Folder")
        probe.Parent = c
        probe:Destroy()
        return c
    end)
    return ok and core or LP:WaitForChild("PlayerGui")
end

function Library:Window(title)
    local gui = new("ScreenGui", {
        Name = "CrezHub", ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999,
    }, guiParent())
    self.Gui = gui

    local main = new("Frame", {
        Size = UDim2.fromOffset(520, 330),
        Position = UDim2.new(0.5, -260, 0.5, -165),
        BorderSizePixel = 0, Active = true,
    }, gui)
    corner(main, 10)
    gradient(main, Theme.Black, Theme.DarkRed, 45)
    new("UIStroke", { Color = Theme.Red, Thickness = 1.5 }, main)

    local top = new("Frame", {
        Size = UDim2.new(1, 0, 0, 36), BackgroundTransparency = 1, Active = true,
    }, main)
    new("TextLabel", {
        Size = UDim2.new(1, -50, 1, 0), Position = UDim2.fromOffset(14, 0),
        BackgroundTransparency = 1, Text = title, TextColor3 = Theme.Text,
        Font = Enum.Font.GothamBold, TextSize = 15,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, top)
    local close = new("TextButton", {
        Size = UDim2.fromOffset(26, 26), Position = UDim2.new(1, -32, 0, 5),
        BackgroundColor3 = Theme.Element, Text = "X", TextColor3 = Theme.Text,
        Font = Enum.Font.GothamBold, TextSize = 13,
    }, top)
    corner(close)

    local dragFrom, startPos
    draggable(top, function(i)
        dragFrom, startPos = i.Position, main.Position
    end, function(i)
        local d = i.Position - dragFrom
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X,
                                  startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end)

    local sidebar = new("Frame", {
        Size = UDim2.new(0, 130, 1, -46), Position = UDim2.fromOffset(8, 38),
        BackgroundColor3 = Theme.Black, BackgroundTransparency = 0.25, BorderSizePixel = 0,
    }, main)
    corner(sidebar, 8)
    new("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }, sidebar)
    new("UIPadding", {
        PaddingTop = UDim.new(0, 6), PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6),
    }, sidebar)

    local content = new("Frame", {
        Size = UDim2.new(1, -154, 1, -46), Position = UDim2.fromOffset(146, 38),
        BackgroundColor3 = Theme.Black, BackgroundTransparency = 0.25, BorderSizePixel = 0,
    }, main)
    corner(content, 8)

    -- tombol bulat buat HP
    local opener = new("TextButton", {
        Size = UDim2.fromOffset(42, 42), Position = UDim2.new(0, 12, 0.4, 0),
        Text = "",
    }, gui)
    corner(opener, 21)
    gradient(opener, Theme.Red, Theme.Black, 45)
    -- teks di child label, UIGradient parent ga ngewarnain child
    new("TextLabel", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "C",
        TextColor3 = Theme.Text, Font = Enum.Font.GothamBlack, TextSize = 18,
    }, opener)

    local function flip() main.Visible = not main.Visible end
    connect(opener.Activated, flip)
    connect(close.Activated, flip)
    connect(UIS.InputBegan, function(i)
        if i.KeyCode == Enum.KeyCode.Insert or i.KeyCode == Enum.KeyCode.RightShift then flip() end
    end)

    local Window = {}
    local tabs = {}

    function Window:Tab(name)
        local btn = new("TextButton", {
            Size = UDim2.new(1, 0, 0, 30), BorderSizePixel = 0, AutoButtonColor = false,
            BackgroundColor3 = Theme.Element, Text = "", LayoutOrder = #tabs + 1,
        }, sidebar)
        corner(btn)
        new("TextLabel", {
            Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = name,
            TextColor3 = Theme.Text, Font = Enum.Font.GothamMedium, TextSize = 13,
        }, btn)
        local grad = new("UIGradient", {
            Color = ColorSequence.new(Theme.Red, Theme.DarkRed), Enabled = false,
        }, btn)

        local page = new("ScrollingFrame", {
            Size = UDim2.new(1, -8, 1, -8), Position = UDim2.fromOffset(4, 4),
            BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false,
            ScrollBarThickness = 3, ScrollBarImageColor3 = Theme.Red,
            CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollingDirection = Enum.ScrollingDirection.Y,
        }, content)
        new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, page)
        new("UIPadding", {
            PaddingTop = UDim.new(0, 2), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 8),
        }, page)

        local entry = { btn = btn, page = page, grad = grad }
        table.insert(tabs, entry)

        local function select()
            for _, t in ipairs(tabs) do
                local on = t == entry
                t.page.Visible = on
                t.grad.Enabled = on
                t.btn.BackgroundColor3 = on and Color3.new(1, 1, 1) or Theme.Element
            end
        end
        connect(btn.Activated, select)
        if #tabs == 1 then select() end

        local Tab = {}
        local order = 0

        local function row(height, class)
            order = order + 1
            local f = new(class or "Frame", {
                Size = UDim2.new(1, 0, 0, height), BackgroundColor3 = Theme.Element,
                BorderSizePixel = 0, LayoutOrder = order,
            }, page)
            corner(f)
            return f
        end

        local function label(parent, text, size, pos)
            return new("TextLabel", {
                Size = size, Position = pos, BackgroundTransparency = 1, Text = text,
                TextColor3 = Theme.Text, Font = Enum.Font.Gotham, TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Left,
            }, parent)
        end

        function Tab:Section(text)
            local f = row(20)
            f.BackgroundTransparency = 1
            local l = label(f, text:upper(), UDim2.fromScale(1, 1), UDim2.new())
            l.TextColor3 = Theme.Red
            l.Font = Enum.Font.GothamBold
        end

        function Tab:Label(text)
            local f = row(34)
            local l = label(f, text, UDim2.new(1, -20, 1, 0), UDim2.fromOffset(10, 0))
            l.TextWrapped = true
            return l
        end

        function Tab:Button(text, callback)
            local b = row(34, "TextButton")
            b.Text, b.TextColor3 = text, Theme.Text
            b.Font, b.TextSize = Enum.Font.GothamMedium, 13
            b.AutoButtonColor = false
            connect(b.Activated, function()
                b.BackgroundColor3 = Theme.Red
                tween(b, { BackgroundColor3 = Theme.Element })
                task.spawn(callback)
            end)
        end

        function Tab:Toggle(text, flag, default, callback)
            local b = row(34, "TextButton")
            b.Text, b.AutoButtonColor = "", false
            label(b, text, UDim2.new(1, -60, 1, 0), UDim2.fromOffset(10, 0))
            local track = new("Frame", {
                Size = UDim2.fromOffset(36, 18), Position = UDim2.new(1, -46, 0.5, -9),
                BackgroundColor3 = Theme.Off, BorderSizePixel = 0,
            }, b)
            corner(track, 9)
            local knob = new("Frame", {
                Size = UDim2.fromOffset(14, 14), Position = UDim2.fromOffset(2, 2),
                BackgroundColor3 = Theme.Text, BorderSizePixel = 0,
            }, track)
            corner(knob, 7)

            local state = false
            local obj = {}
            function obj:Set(v)
                state = v and true or false
                tween(track, { BackgroundColor3 = state and Theme.Red or Theme.Off })
                tween(knob, { Position = UDim2.fromOffset(state and 20 or 2, 2) })
                if callback then task.spawn(callback, state) end
            end
            function obj:Get() return state end
            connect(b.Activated, function() obj:Set(not state) end)
            if default then obj:Set(true) end
            Library.Flags[flag] = obj
            return obj
        end

        function Tab:Slider(text, flag, min, max, default, step, callback)
            local f = row(48)
            label(f, text, UDim2.new(1, -80, 0, 24), UDim2.fromOffset(10, 2))
            local val = label(f, "", UDim2.fromOffset(60, 24), UDim2.new(1, -70, 0, 2))
            val.TextXAlignment = Enum.TextXAlignment.Right
            val.TextColor3 = Theme.Sub
            local bar = new("TextButton", {
                Size = UDim2.new(1, -20, 0, 8), Position = UDim2.fromOffset(10, 31),
                BackgroundColor3 = Theme.Off, BorderSizePixel = 0, Text = "", AutoButtonColor = false,
            }, f)
            corner(bar, 4)
            local fill = new("Frame", { Size = UDim2.new(), BorderSizePixel = 0 }, bar)
            corner(fill, 4)
            gradient(fill, Theme.DarkRed, Theme.Red)

            local value
            local obj = {}
            function obj:Set(v)
                v = math.clamp(math.floor((v - min) / step + 0.5) * step + min, min, max)
                v = tonumber(string.format("%.2f", v))
                value = v
                val.Text = tostring(v)
                fill.Size = UDim2.fromScale((v - min) / (max - min), 1)
                if callback then task.spawn(callback, v) end
            end
            function obj:Get() return value end

            local function fromInput(i)
                local a = math.clamp((i.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
                obj:Set(min + (max - min) * a)
            end
            draggable(bar, function(i)
                page.ScrollingEnabled = false
                fromInput(i)
            end, fromInput)
            connect(UIS.InputEnded, function(i)
                if isPress(i) then page.ScrollingEnabled = true end
            end)

            obj:Set(default)
            Library.Flags[flag] = obj
            return obj
        end

        -- textbox khusus angka
        function Tab:NumberBox(text, flag, min, max, default, callback)
            local f = row(34)
            label(f, text, UDim2.new(1, -110, 1, 0), UDim2.fromOffset(10, 0))
            local box = new("TextBox", {
                Size = UDim2.fromOffset(84, 24), Position = UDim2.new(1, -92, 0.5, -12),
                BackgroundColor3 = Theme.Black, BorderSizePixel = 0, TextColor3 = Theme.Text,
                Font = Enum.Font.GothamMedium, TextSize = 13, ClearTextOnFocus = false,
            }, f)
            corner(box, 5)
            new("UIStroke", {
                Color = Theme.DarkRed, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            }, box)

            local value = default
            local obj = {}
            function obj:Set(v)
                v = tonumber(v)
                if v and v == v then value = math.clamp(v, min, max) end
                box.Text = tostring(value) -- input ngawur balik ke nilai terakhir
                if callback then task.spawn(callback, value) end
            end
            function obj:Get() return value end
            connect(box.FocusLost, function() obj:Set(box.Text) end)

            obj:Set(default)
            Library.Flags[flag] = obj
            return obj
        end

        -- dropdown single-select + search. Get() = string nama, nil kalau options kosong
        function Tab:Dropdown(text, flag, options, default, callback)
            local HEAD, LISTH = 34, 110
            local OPEN = HEAD + 30 + LISTH + 6

            local f = row(HEAD)
            f.ClipsDescendants = true
            label(f, text, UDim2.new(1, -176, 0, HEAD), UDim2.fromOffset(10, 0))

            local head = new("TextButton", {
                Size = UDim2.fromOffset(160, 24), Position = UDim2.new(1, -168, 0, 5),
                BackgroundColor3 = Theme.Black, BorderSizePixel = 0, Text = "-",
                TextColor3 = Theme.Text, Font = Enum.Font.GothamMedium, TextSize = 13,
                TextTruncate = Enum.TextTruncate.AtEnd, AutoButtonColor = false,
            }, f)
            corner(head, 5)
            new("UIStroke", {
                Color = Theme.DarkRed, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            }, head)

            local search = new("TextBox", {
                Size = UDim2.new(1, -20, 0, 24), Position = UDim2.fromOffset(10, HEAD),
                BackgroundColor3 = Theme.Black, BorderSizePixel = 0, Text = "",
                PlaceholderText = "cari...", PlaceholderColor3 = Theme.Off,
                TextColor3 = Theme.Text, Font = Enum.Font.Gotham, TextSize = 13,
                ClearTextOnFocus = false, Visible = false,
            }, f)
            corner(search, 5)

            local list = new("ScrollingFrame", {
                Size = UDim2.new(1, -20, 0, LISTH), Position = UDim2.fromOffset(10, HEAD + 30),
                BackgroundColor3 = Theme.Black, BorderSizePixel = 0, Visible = false,
                ScrollBarThickness = 3, ScrollBarImageColor3 = Theme.Red,
                CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
            }, f)
            corner(list, 5)
            new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, list)

            local value
            local obj = {}
            local buttons = {}

            local function setOpen(o)
                search.Visible, list.Visible = o, o
                f.Size = UDim2.new(1, 0, 0, o and OPEN or HEAD)
            end

            function obj:Set(v)
                if not buttons[v] then return end -- nama ga ada di options: abaikan
                value = v
                head.Text = v
                for name, b in pairs(buttons) do
                    b.TextColor3 = name == v and Theme.Red or Theme.Text
                end
                if callback then task.spawn(callback, v) end
            end
            function obj:Get() return value end

            for i, name in ipairs(options) do
                local b = new("TextButton", {
                    Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1,
                    BorderSizePixel = 0, Text = name, TextColor3 = Theme.Text,
                    Font = Enum.Font.Gotham, TextSize = 13, AutoButtonColor = false,
                    LayoutOrder = i,
                }, list)
                buttons[name] = b
                connect(b.Activated, function()
                    obj:Set(name)
                    setOpen(false)
                end)
            end

            connect(head.Activated, function() setOpen(not list.Visible) end)
            connect(search:GetPropertyChangedSignal("Text"), function()
                local q = search.Text:lower()
                for name, b in pairs(buttons) do
                    b.Visible = q == "" or name:lower():find(q, 1, true) ~= nil
                end
            end)

            if not buttons[default] then default = options[1] end
            if default then obj:Set(default) else head.Text = "(kosong)" end
            Library.Flags[flag] = obj
            return obj
        end

        return Tab
    end

    return Window
end

----------------------------------------------------------------------
-- FITUR
----------------------------------------------------------------------
local function character()
    local c = LP.Character
    if not c then return end
    local hum = c:FindFirstChildOfClass("Humanoid")
    local root = c:FindFirstChild("HumanoidRootPart")
    if hum and root and hum.Health > 0 then return c, hum, root end
end

-- target: workspace.Animal_Live.{Aggressors,Passives}.<model nama acak>
-- yang dipegang referensi Instance, nama model ga dipakai
local function animalPart(m, folders)
    if not (m and m:IsA("Model") and folders[m.Parent]) then return end
    local hum = m:FindFirstChildOfClass("Humanoid")
    if hum and hum.Health <= 0 then return end
    return m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
        or m:FindFirstChildWhichIsA("BasePart", true)
end

-- "Polar Bear" / "polar_bear" / "PolarBear" -> "polarbear"
local function norm(s)
    return (tostring(s):lower():gsub("[%s_%-]", ""))
end

-- attribute "Animal" di model harus sama dengan yang dipilih; wanted nil = semua
local function isAnimal(m, wanted)
    if not wanted then return true end
    local a = m:GetAttribute("Animal")
    return a ~= nil and norm(a) == wanted
end

-- nil = mode distance (semua animal), string = mode select
-- "" (belum ada pilihan) ga cocok sama apa pun
local function wantedAnimal()
    if not Library.Flags.BySelect:Get() then return nil end
    return norm(Library.Flags.Animal:Get() or "")
end

local function enabledFolders()
    local set = {}
    local live = workspace:FindFirstChild("Animal_Live")
    if not live then return set end
    for flag, name in pairs({ Aggro = "Aggressors", Passive = "Passives" }) do
        local folder = live:FindFirstChild(name)
        if folder and Library.Flags[flag]:Get() then set[folder] = true end
    end
    return set
end

local function nearestAnimal(from, range, folders, wanted)
    local best, bestPart, bestDist = nil, nil, range
    for folder in pairs(folders) do
        for _, m in ipairs(folder:GetChildren()) do
            local part = animalPart(m, folders)
            if part and isAnimal(m, wanted) then
                local d = (part.Position - from).Magnitude
                if d <= bestDist then best, bestPart, bestDist = m, part, d end
            end
        end
    end
    return best, bestPart
end

local function attackRemote()
    local node = game:GetService("ReplicatedStorage")
    for _, name in ipairs({ "Weapon_Engine", "Remotes", "WeaponAttack" }) do
        node = node and node:FindFirstChild(name)
    end
    return node
end

----------------------------------------------------------------------
-- AUTO EQUIP WEAPON
-- belum dipakai: LocalPlayer.Backpack.<Tool>   (attribute WeaponId, InventorySerial)
-- sudah dipakai: workspace.<username>.<Tool>   (attribute WeaponId, InventorySerial)
-- equip: fire ReplicatedStorage.Inventory_Engine.Remotes.EquipRequest(InventorySerial)
----------------------------------------------------------------------
local EQUIP_COOLDOWN = 0.8 -- detik antar percobaan equip (jangan terlalu kecil biar ga ke-toggle 2x)
local lastEquip = 0

local function weaponIn(container)
    if not container then return end
    for _, t in ipairs(container:GetChildren()) do
        if t:IsA("Tool") and t:GetAttribute("WeaponId") ~= nil then return t end
    end
end

local function equipRemote()
    local node = game:GetService("ReplicatedStorage")
    for _, name in ipairs({ "Inventory_Engine", "Remotes", "EquipRequest" }) do
        node = node and node:FindFirstChild(name)
    end
    return node
end

-- return tool weapon (sudah / lagi di-equip), nil kalau ga ada tool WeaponId sama sekali
local function ensureWeapon(char, hum)
    local held = weaponIn(char)
    if held then return held end

    local tool = weaponIn(LP:FindFirstChildOfClass("Backpack") or LP:FindFirstChild("Backpack"))
    if not tool then return end

    if os.clock() - lastEquip >= EQUIP_COOLDOWN then
        lastEquip = os.clock()

        -- request equip ke server pakai InventorySerial dari attribute tool
        local serial = tool:GetAttribute("InventorySerial")
        local remote = equipRemote()
        if remote and serial ~= nil then
            pcall(function() remote:FireServer(serial) end)
        end

        -- cadangan kalau remote ga ngefek
        pcall(function() hum:EquipTool(tool) end)
    end
    return tool
end

-- daftar nama animal: key dari ReplicatedStorage.Animal_Engine.AnimalImages
-- dedupe by norm (TitanScorpion = Titan Scorpion), fallback scan attribute di Animal_Live
local function animalNames()
    local seen, names = {}, {}
    local function add(n)
        if type(n) ~= "string" or n == "" then return end
        local k = norm(n)
        if seen[k] then return end
        seen[k] = true
        table.insert(names, n)
    end

    local ok, list = pcall(function()
        local eng = game:GetService("ReplicatedStorage"):WaitForChild("Animal_Engine", 5)
        return require(eng:WaitForChild("AnimalImages", 5))
    end)
    if ok and type(list) == "table" then
        local keys = {}
        for k in pairs(list) do
            if type(k) == "string" then table.insert(keys, k) end
        end
        table.sort(keys)
        for _, k in ipairs(keys) do add(k) end
    else
        warn("[CrezHub] require AnimalImages gagal: " .. tostring(list))
    end

    if #names == 0 then
        local live = workspace:FindFirstChild("Animal_Live")
        if live then
            for _, d in ipairs(live:GetDescendants()) do
                if d:IsA("Model") then add(d:GetAttribute("Animal")) end
            end
            table.sort(names)
        end
    end
    return names
end

----------------------------------------------------------------------
-- TRACER + BULATAN
----------------------------------------------------------------------
local overlay = new("ScreenGui", {
    Name = "CrezTracer", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 998,
}, guiParent())

local lines = {} -- pool, dipakai ulang tiap frame
local function getLine(i)
    local l = lines[i]
    if not l then
        l = new("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0,
            BackgroundColor3 = Color3.fromRGB(40, 140, 255),
        }, overlay)
        lines[i] = l
    end
    return l
end

-- BillboardGui ga render kalau di dalam ScreenGui, jadi parent-nya terpisah
local marker = new("BillboardGui", {
    Name = "CrezMarker", ResetOnSpawn = false, AlwaysOnTop = true,
    Size = UDim2.fromOffset(34, 34), Enabled = false,
}, guiParent())
local ring = new("Frame", {
    Size = UDim2.new(1, -6, 1, -6), Position = UDim2.fromOffset(3, 3),
    BackgroundColor3 = Color3.fromRGB(40, 230, 80), BackgroundTransparency = 0.35,
}, marker)
corner(ring, 17)
new("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 2 }, ring)

local targetPart -- diisi farm loop, cuma saat lagi nyerang

local function drawTracers()
    local used = 0
    local _, _, root = character()
    if root and Library.Flags.Tracer:Get() then
        local cam = workspace.CurrentCamera
        local from = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y)
        local range = Library.Flags.Distance:Get()
        local folders = enabledFolders()
        local wanted = wantedAnimal()
        for folder in pairs(folders) do
            for _, m in ipairs(folder:GetChildren()) do
                local part = animalPart(m, folders)
                if part and isAnimal(m, wanted)
                    and (part.Position - root.Position).Magnitude <= range then
                    local v = cam:WorldToViewportPoint(part.Position)
                    if v.Z > 0 then -- yang di belakang kamera di-skip
                        used = used + 1
                        local d = Vector2.new(v.X, v.Y) - from
                        local l = getLine(used)
                        l.Position = UDim2.fromOffset(from.X + d.X / 2, from.Y + d.Y / 2)
                        l.Size = UDim2.fromOffset(d.Magnitude, 2)
                        l.Rotation = math.deg(math.atan2(d.Y, d.X))
                        l.Visible = true
                    end
                end
            end
        end
    end
    for i = used + 1, #lines do lines[i].Visible = false end
end

----------------------------------------------------------------------
-- VISUAL CLONE (client-side, pemain lain cuma liat karakter asli)
----------------------------------------------------------------------
local visual

-- CFrame root yang berdiri pas di tanah di bawah pos
local function groundCFrame(pos, lookAt, height)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.RespectCanCollide = true
    local ignore = { LP.Character, workspace.CurrentCamera }
    local live = workspace:FindFirstChild("Animal_Live")
    if live then table.insert(ignore, live) end
    params.FilterDescendantsInstances = ignore

    local hit = workspace:Raycast(pos + Vector3.new(0, 10, 0), Vector3.new(0, -500, 0), params)
    local y = hit and (hit.Position.Y + height) or pos.Y
    local at = Vector3.new(pos.X, y, pos.Z)
    local look = Vector3.new(lookAt.X, y, lookAt.Z)
    if (look - at).Magnitude < 0.1 then return CFrame.new(at) end
    return CFrame.lookAt(at, look)
end

local function pivotRoot(model, root, cf)
    model:PivotTo(cf * root.CFrame:ToObjectSpace(model:GetPivot()))
end

-- hide karakter asli (client-side doang)
local hidden = {}
local function hideChar(char)
    for _, d in ipairs(char:GetDescendants()) do
        if d:IsA("BasePart") or d:IsA("Decal") then
            if hidden[d] == nil then hidden[d] = d.Transparency end
            d.Transparency = 1
        end
    end
end
local function showChar()
    for d, t in pairs(hidden) do d.Transparency = t end
    table.clear(hidden)
end

-- noclip selama farming, biar tween nembus tembok
local noclipChar
local solid = {}
local function stopNoclip()
    noclipChar = nil
    for d in pairs(solid) do d.CanCollide = true end
    table.clear(solid)
end
connect(RunService.Stepped, function()
    if not noclipChar then return end
    for _, d in ipairs(noclipChar:GetDescendants()) do
        if d:IsA("BasePart") and d.CanCollide then
            solid[d] = true
            d.CanCollide = false
        end
    end
end)

local function stopVisual(returnChar)
    local v = visual
    if not v then return end
    visual = nil
    v.model:Destroy()
    showChar()
    local char, hum, root = character()
    if char then
        workspace.CurrentCamera.CameraSubject = hum
        if returnChar and char == v.char then -- balik ke posisi clone
            pivotRoot(char, root, v.goal)
            root.AssemblyLinearVelocity = Vector3.zero
        end
    end
end

-- template diambil pas karakter masih berdiri normal, biar pose clone ga aneh
local template, templateChar
local function dropTemplate()
    if template then template:Destroy() end
    template, templateChar = nil, nil
end

local function makeTemplate(char)
    dropTemplate()
    local was = char.Archivable
    char.Archivable = true
    local model = char:Clone()
    char.Archivable = was
    if not model then return end

    for _, d in ipairs(model:GetDescendants()) do
        if d:IsA("BaseScript") or d:IsA("Sound") then
            d:Destroy()
        elseif d:IsA("BasePart") then
            d.Anchored = true
            d.CanCollide, d.CanTouch, d.CanQuery = false, false, false
        end
    end
    model.Name = "CrezVisual"
    template, templateChar = model, char
end

local function startVisual(char, hum, root)
    if not template then return end
    local model = template:Clone()
    local cRoot = model:FindFirstChild("HumanoidRootPart")
    local cHum = model:FindFirstChildOfClass("Humanoid")
    if not (cRoot and cHum) then return model:Destroy() end
    cHum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
    model.Parent = workspace.CurrentCamera

    local height = root.Size.Y / 2 + (hum.RigType == Enum.HumanoidRigType.R6 and 2 or hum.HipHeight)
    local cf = groundCFrame(root.Position, root.Position + root.CFrame.LookVector, height)
    pivotRoot(model, cRoot, cf)
    visual = { model = model, root = cRoot, hum = cHum, char = char, height = height, cf = cf, goal = cf }
end

-- clone diam; baru pindah kalau target ganti atau kabur jauh
local function aimVisual(target, part)
    local v = visual
    if not v then return end
    if v.target == target and (part.Position - v.goal.Position).Magnitude <= 25 then return end
    local first = v.target == nil
    v.target = target
    local back = Vector3.new(-part.CFrame.LookVector.X, 0, -part.CFrame.LookVector.Z)
    back = back.Magnitude > 0.1 and back.Unit or Vector3.zAxis
    local spot = part.Position + back * (Library.Flags.Offset:Get() + 5)
    v.goal = groundCFrame(spot, part.Position, v.height)
    if first then v.cf = v.goal end
end

connect(RunService.RenderStepped, function(dt)
    drawTracers()

    local part = targetPart
    local show = part ~= nil and part.Parent ~= nil
    marker.Enabled = show
    marker.Adornee = show and part or nil

    if visual then
        hideChar(visual.char)
        visual.cf = visual.cf:Lerp(visual.goal, 1 - math.exp(-10 * dt))
        pivotRoot(visual.model, visual.root, visual.cf)
        workspace.CurrentCamera.CameraSubject = visual.hum
    end
end)

----------------------------------------------------------------------
-- OBSTACLE: naik lewat tembok / gunung
----------------------------------------------------------------------
local LOOK = 12       -- jarak raycast ke depan (stud)
local MAX_CLIMB = 400 -- lebih tinggi dari ini: fallback tembus (noclip)
local cruiseY         -- ketinggian terbang saat ngelewatin halangan, nil = lurus

local function rayParams()
    local ignore = { workspace.CurrentCamera }
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Character then table.insert(ignore, p.Character) end
    end
    local live = workspace:FindFirstChild("Animal_Live")
    if live then table.insert(ignore, live) end
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = ignore
    params.RespectCanCollide = true -- part CanCollide=false (dekor) dilewati
    return params
end

-- Y permukaan tertinggi di atas titik xz
local function topAt(pos, params, fromY)
    local hit = workspace:Raycast(Vector3.new(pos.X, fromY, pos.Z), Vector3.new(0, -(MAX_CLIMB * 2 + 1000), 0), params)
    return hit and hit.Position.Y
end

-- posisi root frame berikutnya menuju `behind`
local function nextPos(root, behind, gap, step)
    local rp = root.Position
    local flat = Vector3.new(gap.X, 0, gap.Z)
    if not Library.Flags.Climb:Get() or flat.Magnitude < 1 then
        cruiseY = nil
        return rp + gap.Unit * step
    end

    local dir = flat.Unit
    local clear = Library.Flags.Clearance:Get()
    local params = rayParams()

    local hit = workspace:Raycast(rp, dir * LOOK, params)
    local probe = hit and (hit.Position + dir * 1.5) or (rp + dir * LOOK)
    local top = topAt(probe, params, rp.Y + MAX_CLIMB)

    if hit then
        local want = (top or hit.Position.Y) + clear
        if want - rp.Y > MAX_CLIMB then
            cruiseY = nil -- ketinggian ga masuk akal, tembus aja
            return rp + gap.Unit * step
        end
        cruiseY = math.max(cruiseY or want, want)
    elseif cruiseY then
        if not top or top <= behind.Y then
            cruiseY = nil -- depan sudah rata/lebih rendah dari target, turun lurus
        elseif top + clear > cruiseY then
            cruiseY = top + clear -- depan masih naik
        elseif top + clear < cruiseY - 2 then
            cruiseY = math.max(top + clear, behind.Y) -- turun pelan, histeresis 2 stud
        end
    end

    if not cruiseY then return rp + gap.Unit * step end

    local dy = cruiseY - rp.Y
    if dy > 1 then
        return rp + Vector3.new(0, math.min(dy, step), 0) -- naik dulu, belum maju
    end
    return Vector3.new(rp.X, rp.Y + math.clamp(dy, -step, step), rp.Z) + dir * step
end

----------------------------------------------------------------------
-- DETEKSI XMAS DUNGEON
----------------------------------------------------------------------
local function inXmasDungeon()
    local chain = workspace:FindFirstChild("XmasDungeon_Chain")
    if not chain then return false, "workspace.XmasDungeon_Chain ga ada" end
    local cp = chain:FindFirstChild("DungeonCheckpoint", true)
    if not cp then return false, "DungeonCheckpoint ga ada" end
    return true, cp:GetFullName() .. " [" .. cp.ClassName .. "]"
end

----------------------------------------------------------------------
-- DUNGEON: klik Select -> set AreaLookHold -> klik Start -> (teleport) -> script jalan lagi -> farm
----------------------------------------------------------------------
local DUNGEONS = {
    ["Yeti Peak"] = "YetiPeakLobby",
    ["Christmas"] = "ChristmasLobby", -- FILL: cek nilai asli attribute-nya
}
local DUNGEON_LIST = { "Yeti Peak", "Christmas" }

-- tombol pilih dungeon di menu Select, diklik dulu sebelum Start
local SELECT_PATHS = {
    ["Yeti Peak"] = { "DungeonLobby", "Select", "Body", "ListView", "ListMask", "List", "A_Grinch", "Btn" },
    ["Christmas"] = { "DungeonLobby", "Select", "Body", "ListView", "ListMask", "List", "A_Xmas", "Btn" },
}
local SELECT_WAIT = 1.5 -- detik jeda habis klik Select sebelum klik Start

local STATE_FILE = "CrezDungeon.json"
local SCRIPT_FILE = "CrezHub.lua" -- simpan script ini dengan nama ini di folder workspace executor
local SCRIPT_URL = nil            -- atau isi raw URL script, kalau diisi ini yang dipakai
local CLICK_COOLDOWN = 6          -- detik antar klik Start di lobby

local BTN_PATH = { "DungeonLobby", "Launch", "Start", "Btn" }
local SIGNALS = { "Activated", "MouseButton1Down", "MouseButton1Up", "MouseButton1Click" }

local lobbyPlace -- PlaceId lobby, kesimpan di state file

local wantAuto = false -- niat user: loop dungeon aktif. disimpan ke state, ga ikut mati pas masuk dungeon
local flying = false   -- lagi tween masuk dungeon, farm loop jangan matiin noclip
local setting = false  -- toggle lagi di-set script, bukan klik user

local DUNGEON_ZONES = {
    ["Yeti Peak"] = { pos = Vector3.new(-39995, 903, 54001) },
    -- Christmas ga perlu di sini: diurus bagian XMAS PATH di bawah
}
local ENTER_SPEED = 250 -- stud/detik pas tween masuk dungeon
local ENTER_REACH = 8   -- dianggap sampai kalau sejarak ini

-- deteksi dungeon MURNI dari PlaceId (ga ada lagi deteksi boss / animal).
-- dungeon = place yang ditandai manual (dungeonPlace), atau place yang bukan lobby (lobbyPlace).
-- hasilnya stabil sepanjang di server itu, jadi fase kejar / fight di tempat lain ga ngaruh.
local dungeonPlace -- PlaceId dungeon (opsional, ditandai lewat tombol di tab Dungeon)
local function currentDungeon()
    if xmas.detected then return end -- Xmas punya jalur sendiri
    local inside = (dungeonPlace ~= nil and game.PlaceId == dungeonPlace)
        or (lobbyPlace ~= nil and game.PlaceId ~= lobbyPlace)
    if not inside then return end
    local sel = Library.Flags.Dungeon
    local name = sel and sel:Get()
    local cfg = name and DUNGEON_ZONES[name]
    if cfg then return name, cfg end
end

-- GRINCH ENTRANCE: model di workspace.Animal_Live.Aggressors dengan attribute
-- Animal = "The Grinch" dan _state = "ENTRANCE" -> player nempel di belakangnya.
-- cuma dipakai buat fase ENTRANCE (BUKAN buat deteksi dungeon).
local ENTRANCE_DIST = 10        -- jarak nempel (stud)
local ENTRANCE_STATE = "ENTRANCE"
local following = false         -- lagi nempel Grinch: farm loop jangan ikut gerakin karakter

local function grinchEntrance()
    local live = workspace:FindFirstChild("Animal_Live")
    local ag = live and live:FindFirstChild("Aggressors")
    if not ag then return end
    for _, m in ipairs(ag:GetChildren()) do
        if m:IsA("Model")
            and norm(m:GetAttribute("Animal") or "") == "thegrinch"
            and m:GetAttribute("_State") == ENTRANCE_STATE then
            local hum = m:FindFirstChildOfClass("Humanoid")
            if not (hum and hum.Health <= 0) then
                local part = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
                    or m:FindFirstChildWhichIsA("BasePart", true)
                if part then return m, part end
            end
        end
    end
end

-- tween lurus ke pos pakai noclip. true kalau sampai, false kalau batal
local function flyTo(pos, say)
    flying = true
    local lastCheck = os.clock()
    local reached = false
    while Library.Alive do
        local dt = task.wait()
        if grinchEntrance() then -- Grinch sudah kebangun (ENTRANCE): tugas tween awal selesai
            reached = true
            break
        end
        if os.clock() - lastCheck >= 1 then
            lastCheck = os.clock()
            if not currentDungeon() then break end -- keluar dungeon, batal
        end
        local char, _, root = character()
        if char then
            noclipChar = char
            local gap = pos - root.Position
            if gap.Magnitude <= ENTER_REACH then
                reached = true
                break
            end
            local p = root.Position + gap.Unit * math.min(ENTER_SPEED * dt, gap.Magnitude)
            pivotRoot(char, root, CFrame.new(p) * root.CFrame.Rotation)
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
            say(string.format("Status: tween ke dungeon (%d stud)", gap.Magnitude))
        end
    end
    flying = false
    stopNoclip()
    return reached
end

local function findPath(path)
    local node = LP:FindFirstChild("PlayerGui")
    for _, name in ipairs(path) do
        node = node and node:FindFirstChild(name)
    end
    return node
end

local function startBtn()
    return findPath(BTN_PATH)
end

local function clickButton(btn)
    -- 1) firesignal ke semua signal klik
    if firesignal then
        local fired = false
        for _, s in ipairs(SIGNALS) do
            local ok = pcall(function() firesignal(btn[s]) end)
            fired = fired or ok
        end
        if fired then return "firesignal" end
    end

    -- 2) fire langsung connection yang kepasang
    if getconnections then
        local n = 0
        for _, s in ipairs(SIGNALS) do
            local ok, conns = pcall(function() return getconnections(btn[s]) end)
            if ok then
                for _, c in ipairs(conns) do
                    pcall(function() c:Fire() end)
                    n = n + 1
                end
            end
        end
        if n > 0 then return "getconnections" end
    end

    -- 3) klik mouse beneran di tengah button
    local p = btn.AbsolutePosition + btn.AbsoluteSize / 2 + GuiService:GetGuiInset()
    VIM:SendMouseButtonEvent(p.X, p.Y, 0, true, game, 0)
    task.wait(0.05)
    VIM:SendMouseButtonEvent(p.X, p.Y, 0, false, game, 0)
    return "virtual input"
end

-- log ke workspace/CrezDebug.log buat ngecek apa script jalan habis teleport
local function dlog(msg)
    if not appendfile then return end
    pcall(appendfile, "CrezDebug.log",
        ("[%s] place=%s %s\n"):format(os.date("%H:%M:%S"), tostring(game.PlaceId), msg))
end
dlog("script loaded")

local QOT = queue_on_teleport or queueonteleport
    or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport)

-- script di-queue buat jalan otomatis di server/map berikutnya
local queued = false
local function queueReload()
    if queued then return end
    if not QOT then
        dlog("queue_on_teleport ga ada di executor ini")
        return warn("[CrezHub] queue_on_teleport ga tersedia")
    end
    local src
    if SCRIPT_URL then
        src = ("loadstring(game:HttpGet(%q))()"):format(SCRIPT_URL)
    else
        if not (isfile and isfile(SCRIPT_FILE)) then
            dlog(SCRIPT_FILE .. " ga ada")
            return warn("[CrezHub] " .. SCRIPT_FILE .. " ga ada di workspace")
        end
        src = ("loadstring(readfile(%q))()"):format(SCRIPT_FILE)
    end
    local ok, err = pcall(QOT, src)
    dlog(ok and "queue_on_teleport dipanggil" or ("queue error: " .. tostring(err)))
    queued = ok
end

-- setting farm yang ikut disimpan, biar habis reload ga balik default
local KEEP = { "Distance", "Offset", "TweenSpeed", "Clearance",
               "Attack", "Delay", "Aggro", "Passive", "Tracer", "Visual", "GrinchFollow", "XmasPath", "BossNutcracker",
               "AutoAgain", "XmasWalkSpeed" }
local lastSaved

local function saveState()
    if not writefile then return end
    local F = Library.Flags
    if not (F.DungeonAuto and F.Dungeon) then return end
    local flags = {}
    for _, k in ipairs(KEEP) do
        if F[k] then flags[k] = F[k]:Get() end
    end
    local json = HttpService:JSONEncode({
        auto = wantAuto,
        dungeon = F.Dungeon:Get(),
        lobbyPlace = lobbyPlace,
        dungeonPlace = dungeonPlace,
        flags = flags,
    })
    if json == lastSaved then return end -- ga ada yang berubah, skip tulis file
    lastSaved = json
    pcall(writefile, STATE_FILE, json)
end

local function loadState()
    if not (readfile and isfile and isfile(STATE_FILE)) then return end
    local ok, data = pcall(function() return HttpService:JSONDecode(readfile(STATE_FILE)) end)
    return ok and type(data) == "table" and data or nil
end

----------------------------------------------------------------------
-- MENU
----------------------------------------------------------------------
local Window = Library:Window("Crez Hub")
local Home = Window:Tab("Home")
local Main = Window:Tab("Main")
local Farm = Window:Tab("Farm")
local Dungeon = Window:Tab("Dungeon")
local Settings = Window:Tab("Settings")

local F = Library.Flags

-- HOME
Home:Section("Info")
Home:Label("Halo, " .. LP.DisplayName)
Home:Label("INSERT / RightShift / tombol C buat buka tutup")
Home:Button("Reset Character", function()
    local _, hum = character()
    if hum then hum.Health = 0 end
end)

-- MAIN
local original -- walkspeed asli sebelum di-override
local function restoreSpeed()
    local _, hum = character()
    if hum and original then hum.WalkSpeed = original end
    original = nil
end

Main:Section("Movement")
Main:Toggle("Custom WalkSpeed", "SpeedOn", false, function(on)
    if not on then restoreSpeed() end
end)
Main:Slider("WalkSpeed", "Speed", 16, 150, 32, 1)
Main:Toggle("Infinite Jump", "InfJump", false)

connect(RunService.Heartbeat, function()
    if xmas.walking then return end
    if not (F.SpeedOn and F.SpeedOn:Get()) then return end
    local _, hum = character()
    if hum then
        original = original or hum.WalkSpeed
        hum.WalkSpeed = F.Speed:Get()
    end
end)
connect(LP.CharacterAdded, function() original = nil end)
connect(UIS.JumpRequest, function()
    if F.InfJump:Get() then
        local _, hum = character()
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

-- FARM
Farm:Section("Auto Farm")
Farm:Toggle("Auto Farm", "AutoFarm", false)
Farm:NumberBox("Enemy Distance", "Distance", 1, 100000, 100)
Farm:Slider("Jarak Nempel", "Offset", 2, 15, 4, 0.5)
Farm:Slider("Tween Speed", "TweenSpeed", 20, 300, 80, 5)
Farm:Toggle("Climb Obstacle", "Climb", false)
Farm:Slider("Climb Clearance", "Clearance", 2, 20, 5, 1)
Farm:Section("Attack")
Farm:Toggle("Auto Attack", "Attack", true)
Farm:Slider("Attack Delay", "Delay", 0.1, 2, 0.25, 0.05)

-- dua mode saling kunci: salah satu selalu nyala
Farm:Section("Mode")
Farm:Toggle("Target By Enemy Distance", "ByDistance", true, function(on)
    local sel = F.BySelect
    if not sel then return end -- masih bikin UI
    if on then
        sel:Set(false)
    elseif not sel:Get() then
        F.ByDistance:Set(true)
    end
end)
Farm:Toggle("Target By Select", "BySelect", false, function(on)
    local dist = F.ByDistance
    if on then
        dist:Set(false)
    elseif not dist:Get() then
        F.BySelect:Set(true)
    end
end)
local names = animalNames()
Farm:Dropdown("Select Animal", "Animal", names, "Wolf")

Farm:Section("Target")
Farm:Toggle("Aggressors", "Aggro", true)
Farm:Toggle("Passives", "Passive", true)
Farm:Toggle("Tracer ESP", "Tracer", true)
Farm:Toggle("Visual Clone", "Visual", true)
local status = Farm:Label("Status: idle")

-- AUTO CONTINUE: klik RewardScreen.Main.Footer.Continue pas muncul
-- AUTO AGAIN: klik DungeonHud.Result.Again pas muncul (cuma kalau lagi di dalam dungeon)
Farm:Section("Reward")
Farm:Toggle("Auto Continue Reward", "AutoContinue", true)
Farm:Toggle("Auto Again (Dungeon)", "AutoAgain", true)

do
    local PATH  = { "RewardScreen", "Main", "Footer", "Continue" }
    local POLL  = 0.2 -- detik antar cek
    local RETRY = 1   -- klik ulang tiap segini selama masih keliatan

    local function findContinue()
        local node = LP:FindFirstChildOfClass("PlayerGui")
        for _, name in ipairs(PATH) do
            node = node and node:FindFirstChild(name)
        end
        return node
    end

    -- visible beneran: label + semua parent Visible, ScreenGui Enabled
    local function reallyShown(o)
        local n = o
        while n do
            if n:IsA("GuiObject") and not n.Visible then return false end
            if n:IsA("LayerCollector") then
                if not n.Enabled then return false end
                break
            end
            n = n.Parent
        end
        return o.AbsoluteSize.X > 0 and o.AbsoluteSize.Y > 0
    end

    local function clickLabel(label)
        local gui = label:FindFirstAncestorWhichIsA("LayerCollector")
        local center = label.AbsolutePosition + label.AbsoluteSize / 2
        -- IgnoreGuiInset=true: AbsolutePosition sudah koordinat layar, selain itu tambah inset
        if not (gui and gui:IsA("ScreenGui") and gui.IgnoreGuiInset) then
            center += GuiService:GetGuiInset()
        end
        VIM:SendMouseButtonEvent(center.X, center.Y, 0, true, game, 0)
        task.wait(0.05)
        VIM:SendMouseButtonEvent(center.X, center.Y, 0, false, game, 0)
    end

    task.spawn(function()
        local lastClick, wasShown = 0, false
        while Library.Alive do
            task.wait(POLL)
            if not Library.Alive then break end
            if not F.AutoContinue:Get() then wasShown = false; continue end

            local label = findContinue()
            local vis = label ~= nil and reallyShown(label)
            if vis ~= wasShown then
                wasShown = vis
                dlog("Continue visible: " .. tostring(vis))
            end
            if vis and os.clock() - lastClick >= RETRY then
                lastClick = os.clock()
                pcall(clickLabel, label)
            end
        end
    end)

    task.spawn(function()
        -- semua helper Again sengaja local di dalam closure ini (batas 200 local di scope utama)
        local function inAnyDungeon()
            if xmas.detected then return true end
            if currentDungeon() then return true end
            if dungeonPlace ~= nil and game.PlaceId == dungeonPlace then return true end
            if lobbyPlace ~= nil and game.PlaceId ~= lobbyPlace then return true end
            return false
        end

        local function findAgain()
            local node = LP:FindFirstChildOfClass("PlayerGui")
            for _, name in ipairs({ "DungeonHud", "Result", "Again" }) do
                node = node and node:FindFirstChild(name)
            end
            return node
        end

        -- firesignal dulu (kalau GuiButton), cadangan klik mouse virtual
        local function clickAgain(btn)
            if firesignal and btn:IsA("GuiButton") then
                local fired = false
                for _, s in ipairs(SIGNALS) do
                    local ok = pcall(function() firesignal(btn[s]) end)
                    fired = fired or ok
                end
                if fired then return "firesignal" end
            end
            clickLabel(btn)
            return "virtual input"
        end

        local lastClick, wasShown = 0, false
        while Library.Alive do
            task.wait(POLL)
            if not Library.Alive then break end
            if not F.AutoAgain:Get() then wasShown = false; continue end

            local btn = findAgain()
            local vis = btn ~= nil and reallyShown(btn) and inAnyDungeon()
            if vis ~= wasShown then
                wasShown = vis
                dlog("Again visible (dungeon): " .. tostring(vis))
            end
            if vis and os.clock() - lastClick >= RETRY then
                lastClick = os.clock()
                local ok, how = pcall(clickAgain, btn)
                dlog("Again diklik: " .. tostring(ok) .. " via " .. tostring(how))
            end
        end
    end)
end

-- DUNGEON
Dungeon:Section("Auto Dungeon")
Dungeon:Toggle("Auto Farm Dungeon", "DungeonAuto", false, function(on)
    if setting then return end -- di-set script, bukan niat user
    wantAuto = on
    -- toggle dinyalain di lobby: ingat PlaceId-nya
    if on and not lobbyPlace and startBtn() then lobbyPlace = game.PlaceId end
    saveState()
end)
Dungeon:Dropdown("Select Dungeon", "Dungeon", DUNGEON_LIST, "Yeti Peak", function()
    saveState()
end)
local dStatus = Dungeon:Label("Status: idle")

-- ubah tampilan toggle tanpa ngubah niat user
local function setAutoUI(v)
    if F.DungeonAuto:Get() == v then return end
    setting = true
    F.DungeonAuto:Set(v)
    setting = false
end

Dungeon:Button("Stop Auto Dungeon", function()
    wantAuto = false
    setAutoUI(false)
    saveState()
    dStatus.Text = "Status: dihentikan"
end)

-- cadangan kalau lobbyPlace ga kedeteksi: klik ini pas lagi di dalam dungeon
Dungeon:Button("Tandai Place Ini = Dungeon", function()
    dungeonPlace = game.PlaceId
    saveState()
    dStatus.Text = "Status: place " .. tostring(dungeonPlace) .. " ditandai dungeon"
end)

Dungeon:Section("Grinch")
Dungeon:Toggle("Nempel Grinch (ENTRANCE)", "GrinchFollow", true)

Dungeon:Section("Xmas Dungeon")
Dungeon:Toggle("Auto Path Xmas", "XmasPath", true)
Dungeon:Toggle("Boss Nutcracker King", "BossNutcracker", true)
Dungeon:Slider("Xmas Walk Speed", "XmasWalkSpeed", 16, 100, 16, 1)

-- selama _state Grinch = ENTRANCE: nempel ke belakang modelnya (ENTRANCE_DIST stud), ikut jalan.
-- state lain: lepas, Auto Farm jalan normal lagi
connect(RunService.Heartbeat, function(dt)
    local active = false
    if F.GrinchFollow:Get() and not flying then
        local char, _, root = character()
        local m, part = grinchEntrance()
        if char and m then
            active = true
            noclipChar = char
            local goal = (part.CFrame * CFrame.new(0, 0, ENTRANCE_DIST)).Position
            local gap = goal - root.Position
            local pos = goal
            if gap.Magnitude > 0.01 then
                pos = root.Position + gap.Unit * math.min(ENTER_SPEED * dt, gap.Magnitude)
            end
            local look = Vector3.new(part.Position.X, pos.Y, part.Position.Z)
            local cf = (look - pos).Magnitude > 0.1 and CFrame.lookAt(pos, look) or CFrame.new(pos)
            pivotRoot(char, root, cf)
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
        end
    end
    following = active
end)

local function stopFarm()
    stopVisual(true)
    stopNoclip()
    dropTemplate()
end

----------------------------------------------------------------------
-- BOSS NUTCRACKER KING (Xmas, DungeonRoom >= 6)
-- Invulnerable visible = karakter asli turun ke titik aman dan napak tanah
----------------------------------------------------------------------
local BOSS_ROOM = 6
local BOSS_NAME = "nutcrackerking" -- hasil norm("Nutcracker King")
local BOSS_SAFE = Vector3.new(-39154, 903, 41996)
local BOSS_SAFE_REACH = 4 -- jarak datar, dianggap sudah sampai

local function findBoss()
    if not (xmas.detected and F.BossNutcracker:Get()) then return end
    local room = LP:GetAttribute("DungeonRoom")
    if room == nil and LP.Character then room = LP.Character:GetAttribute("DungeonRoom") end
    if (tonumber(room) or 0) < BOSS_ROOM then return end
    local live = workspace:FindFirstChild("Animal_Live")
    local ag = live and live:FindFirstChild("Aggressors")
    if not ag then return end
    for _, m in ipairs(ag:GetChildren()) do
        if m:IsA("Model") and norm(m:GetAttribute("Animal") or "") == BOSS_NAME
            and animalPart(m, { [ag] = true }) then
            return m
        end
    end
end

-- true kalau label Invulnerable beneran tampil (semua parent ikut dicek)
local function bossInvulnerable()
    local node = LP:FindFirstChildOfClass("PlayerGui")
    for _, name in ipairs({ "XmasBossBar", "Side", "Bar", "Target", "Invulnerable" }) do
        node = node and node:FindFirstChild(name)
    end
    local n = node
    while n do
        if n:IsA("GuiObject") and not n.Visible then return false end
        if n:IsA("LayerCollector") then return n.Enabled end
        n = n.Parent
    end
    return false
end

-- gerakin karakter ASLI ke titik aman; sudah sampai = noclip mati, biar napak
local function goGround(char, hum, root, dt)
    local height = root.Size.Y / 2 + (hum.RigType == Enum.HumanoidRigType.R6 and 2 or hum.HipHeight)
    local goal = groundCFrame(BOSS_SAFE, BOSS_SAFE + Vector3.zAxis, height).Position
    local gap = goal - root.Position
    local flat = Vector3.new(gap.X, 0, gap.Z).Magnitude

    if flat > BOSS_SAFE_REACH then
        noclipChar = char
        local p = root.Position + gap.Unit * math.min(F.TweenSpeed:Get() * dt, gap.Magnitude)
        pivotRoot(char, root, CFrame.new(p) * root.CFrame.Rotation)
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
        return string.format("Status: boss kebal, turun ke titik aman (%d stud)", flat)
    end

    stopNoclip()
    -- masih melayang / kependem: taruh pas di atas tanah, sisanya biar fisika
    if hum.FloorMaterial == Enum.Material.Air and math.abs(gap.Y) > 1.5 then
        pivotRoot(char, root, CFrame.new(goal) * root.CFrame.Rotation)
        root.AssemblyLinearVelocity = Vector3.zero
    end
    return "Status: boss kebal, nunggu di tanah"
end

-- mob biasa di Xmas dungeon: selama ada yang dekat, path ngalah dan Auto Farm lawan dulu
local MOB_RANGE = 120 -- batas biar ga ngejar mob di room lain

local function findMob(current, from)
    if not (xmas.detected and F.AutoFarm:Get()) then return end
    local live = workspace:FindFirstChild("Animal_Live")
    local ag = live and live:FindFirstChild("Aggressors")
    if not ag then return end
    local folders = { [ag] = true }
    local range = math.min(F.Distance:Get(), MOB_RANGE)

    -- tetap di mob yang sama sampai mati / kejauhan
    local part = animalPart(current, folders)
    if part and (part.Position - from).Magnitude <= range + 30 then return current end
    return (nearestAnimal(from, range, folders, nil))
end

task.spawn(function()
    local target, attachedTo, lastTarget
    local mob
    local lastAttack = 0
    local seenBoss, grounded
    while Library.Alive do
        local dt = task.wait()
        if not Library.Alive then break end

        local text = "Status: idle"
        local char, hum, root = character()
        local boss = findBoss()
        xmas.boss = boss
        if boss and boss ~= seenBoss then
            seenBoss = boss
            F.AutoFarm:Set(true) -- sekali per boss, masih bisa dimatiin manual
        end
        local prevMob = mob
        mob = char and not following and not boss and findMob(mob, root.Position) or nil
        xmas.mob = mob
        if mob and not prevMob then hum:MoveTo(root.Position) end -- stop sisa mode jalan
        local forced = boss or mob -- target wajib, abaikan filter di tab Farm
        local farming = F.AutoFarm:Get() and not following and (forced ~= nil or not xmas.busy)
        local safe = char ~= nil and boss ~= nil and farming and bossInvulnerable()
        local part, attacking
        local weapon

        if char and farming and not safe then
            -- wajib equip tool WeaponId dulu tiap Auto Farm nyala
            weapon = ensureWeapon(char, hum)

            if not weapon then
                text = "Status: tool weapon (attribute WeaponId) ga ketemu"
            else
                local folders = enabledFolders()
                local range = F.Distance:Get()
                local wanted = wantedAnimal()

                -- target dikunci sampai mati / hilang / kejauhan / ga cocok attribute lagi
                part = animalPart(target, folders)
                if part and not isAnimal(target, wanted) then part = nil end
                if not part or (part.Position - root.Position).Magnitude > range then
                    target, part = nearestAnimal(root.Position, range, folders, wanted)
                end

                -- boss / mob dungeon: kunci ke situ
                if forced then
                    target, part = forced, animalPart(forced, { [forced.Parent] = true })
                end

                if not workspace:FindFirstChild("Animal_Live") then
                    text = "Status: workspace.Animal_Live ga ketemu"
                elseif not part then
                    if wanted then
                        text = "Status: ga ada " .. tostring(F.Animal:Get()) .. " di jarak " .. range
                    else
                        text = "Status: ga ada target di jarak " .. range
                    end
                end
            end
        end

        if safe then
            if not grounded then
                grounded = true
                stopVisual(false) -- clone dibuang, karakter asli ditampilin lagi
                hum:MoveTo(root.Position)
            end
            target, attachedTo, cruiseY = nil, nil, nil
            text = goGround(char, hum, root, dt)
        elseif part then
            grounded = false
            if templateChar ~= char then
                stopVisual(false)
                stopNoclip()
                makeTemplate(char)
                attachedTo = nil
            end
            noclipChar = char
            if lastTarget ~= target then lastTarget, cruiseY = target, nil end

            local behind = (part.CFrame * CFrame.new(0, 0, F.Offset:Get())).Position
            local gap = behind - root.Position

            -- ganti target / target kabur jauh: lepas, tween lagi
            if attachedTo and (attachedTo ~= target or gap.Magnitude > 30) then
                attachedTo = nil
                stopVisual(false)
            end

            local step = F.TweenSpeed:Get() * dt
            if not attachedTo and gap.Magnitude <= math.max(step, 6) then
                attachedTo = target
            end

            local pos = attachedTo and behind or nextPos(root, behind, gap, step)
            local look = Vector3.new(part.Position.X, pos.Y, part.Position.Z)
            local goal = (look - pos).Magnitude > 0.1 and CFrame.lookAt(pos, look) or CFrame.new(pos)

            if attachedTo then
                attacking = part
                text = "Status: farming (" .. target.Parent.Name .. ")"
                if not F.Visual:Get() then
                    stopVisual(false)
                elseif not visual then
                    startVisual(char, hum, root)
                end
                aimVisual(target, part)
            else
                text = string.format("Status: otw target (%d stud)", gap.Magnitude)
            end

            pivotRoot(char, root, goal)
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero

            if attacking and F.Attack:Get() and os.clock() - lastAttack >= F.Delay:Get() then
                lastAttack = os.clock()
                local remote = attackRemote()
                if remote then
                    remote:FireServer(1)
                else
                    text = "Status: remote WeaponAttack ga ketemu"
                end
            end
        else
            grounded = false
            target, attachedTo, cruiseY = nil, nil, nil
            stopVisual(true)
            if not flying and not following then stopNoclip() end
            if not farming then dropTemplate() end
        end
        targetPart = attacking

        if status.Parent and status.Text ~= text then status.Text = text end
    end
end)

-- dungeon loop: di dungeon -> tween masuk (sekali per server) + farm; di lobby -> klik Select -> klik Start
task.spawn(function()
    local function say(t)
        if dStatus.Parent and dStatus.Text ~= t then dStatus.Text = t end
    end
    local enteredJob -- JobId server yang sudah di-tween, biar cuma sekali per server
    local grinchFarm -- sudah nyalain Auto Farm gara-gara Grinch muncul di Xmas
    local xmasFarm   -- sudah nyalain Auto Farm buat loop Xmas

    while Library.Alive do
        task.wait(1)
        if not Library.Alive then break end

        if xmas.checking then
            say("Status: deteksi dungeon...")
            continue
        end

        -- 0) Xmas dungeon: gerak diurus XMAS PATH
        if xmas.detected then
            if wantAuto then
                queueReload()
                saveState()
            end
            setAutoUI(false)
            if wantAuto and not xmasFarm then
                xmasFarm = true
                F.AutoFarm:Set(true)
            end
            if following then
                if not grinchFarm then
                    grinchFarm = true
                    F.AutoFarm:Set(true) -- habis ENTRANCE langsung farm
                end
                say("Status: Xmas, nempel Grinch (ENTRANCE)")
            else
                say("Status: Xmas dungeon terdeteksi")
            end
            continue
        end

        -- lobby otomatis ke-catat begitu GUI Start ada (jadi ga tergantung toggle dinyalain dulu)
        if not lobbyPlace and not dungeonPlace and startBtn() then
            lobbyPlace = game.PlaceId
            saveState()
        end

        -- 1) lagi di dungeon? (murni dari PlaceId)
        local zone, cfg = currentDungeon()
        if zone then
            if wantAuto then
                queueReload() -- biar habis dungeon balik ke lobby script jalan lagi
                saveState()
            end
            setAutoUI(false) -- toggle mati selama di dungeon, wantAuto tetap
            if enteredJob ~= game.JobId then
                enteredJob = game.JobId
                if F.AutoFarm:Get() then F.AutoFarm:Set(false) end
                say("Status: " .. zone .. " terdeteksi, tween masuk")
                if flyTo(cfg.pos, say) then
                    F.AutoFarm:Set(true) -- sampai: boss kebangun, mulai farm
                else
                    enteredJob = nil -- batal (keluar dungeon), coba lagi nanti
                end
            end
            if following then
                say("Status: nempel Grinch (ENTRANCE)")
            elseif enteredJob == game.JobId then
                say("Status: farming " .. zone .. (wantAuto and " (loop aktif)" or ""))
            end
            continue
        end
        enteredJob = nil

        -- 2) bukan dungeon
        if not wantAuto then
            setAutoUI(false)
            say("Status: off")
            continue
        end
        setAutoUI(true)
        queueReload() -- teleport masuk dan keluar dungeon sama-sama ke-queue
        saveState()

        local startButton = startBtn()
        local inLobby = startButton ~= nil and (lobbyPlace == nil or game.PlaceId == lobbyPlace)
        if not inLobby then
            say("Status: nunggu lobby / dungeon")
            continue
        end

        if not F.AutoFarm:Get() then F.AutoFarm:Set(true) end

        local dungeon = F.Dungeon:Get()
        local selPath = SELECT_PATHS[dungeon]
        if not selPath then
            say("Status: dungeon ga valid")
            continue
        end
        if not character() then
            say("Status: nunggu karakter")
            continue
        end

        -- klik tombol Select dungeon yang dipilih
        local selBtn = findPath(selPath)
        if not selBtn then
            say("Status: tombol Select " .. dungeon .. " belum ke-load")
            continue
        end
        say("Status: " .. dungeon .. " -> klik Select")
        local ok, how = pcall(clickButton, selBtn)
        if not ok then
            say("Status: klik Select gagal: " .. tostring(how))
            continue
        end
        task.wait(SELECT_WAIT)

        -- lanjut klik Start (path ke-resolve ulang, UI bisa berubah habis Select)
        startButton = startBtn()
        if not startButton then
            say("Status: tombol Start ga ketemu")
            continue
        end
        say("Status: " .. dungeon .. " -> klik Start")
        ok, how = pcall(clickButton, startButton)
        say(ok and ("Status: Start diklik (" .. how .. "), nunggu teleport")
            or ("Status: klik Start gagal: " .. tostring(how)))
        task.wait(CLICK_COOLDOWN)
    end
end)

-- teleport mulai: pastiin script ke-queue (queue_on_teleport cuma berlaku 1x teleport)
connect(LP.OnTeleport, function()
    if F.DungeonAuto:Get() then
        saveState()
        queueReload()
    end
end)

do
    local st = loadState()
    if st then
        wantAuto = st.auto == true
        lobbyPlace = tonumber(st.lobbyPlace)
        dungeonPlace = tonumber(st.dungeonPlace)
        if type(st.flags) == "table" then
            for k, v in pairs(st.flags) do
                if F[k] then F[k]:Set(v) end
            end
        end
        if type(st.dungeon) == "string" then F.Dungeon:Set(st.dungeon) end
    end
end

----------------------------------------------------------------------
-- XMAS PATH
-- titik tetap per DungeonRoom, room 1 jalan normal, room 4 nargetin Yule Mammoth,
-- fallback -> jalan normal. Cuma jalan kalau Xmas dungeon terdeteksi.
-- dibungkus function biar ga kena limit 200 local di Luau
----------------------------------------------------------------------
local function runXmas()
    local PathfindingService = game:GetService("PathfindingService")

    local CFG = {
        TARGETS = {
            [1] = { Vector3.new(-40075, 903, 42000), Vector3.new(-39865, 903, 41999) }, -- list = tahap berurutan
            [2] = Vector3.new(-39737, 903, 42006),
            [3] = Vector3.new(-39605, 926, 42029),
            [5] = Vector3.new(-39285, 903, 41995),
            [6] = Vector3.new(-39154, 903, 41996),
        },
        ENEMY_ROOMS  = { [4] = true }, -- room yang nargetin musuh di Animal_Live.Aggressors
        ENEMY_NAME   = "Yule Mammoth", -- attribute Animal yang dicari; nil = musuh terdekat apa aja
        WALK_ALL     = true, -- true = SEMUA room jalan normal (napak tanah, ada animasi, ga tembus part)
        WALK_ROOMS   = { [1] = true }, -- dipakai kalau WALK_ALL = false: room yang selalu jalan normal
        ENEMY_STOP   = 10,   -- berhenti segini stud dari musuh
        ENEMY_REACH  = 4,    -- dianggap sampai (dari titik berhenti)
        ENEMY_REPLAN = 15,   -- musuh geser lebih jauh dari ini -> rute ulang
        ATTACK_RANGE = 18,   -- serang kalau musuh sedekat ini
        SPEED        = 30,   -- stud/detik (mode tween)
        REACH        = 1,
        DRIFT        = 3,
        VERIFY       = 3,
        MAX_RETRY    = 5,
        FALLBACK_MAX = 4,
        WALK_REACH   = 2.8,
        WALK_TIMEOUT = 150,
        WALK_SPEED   = 16,   -- WalkSpeed pas mode jalan (default Roblox 16)
        GRID         = 6,
        MARGIN       = 0.6,
        HWEIGHT      = 1.4,
    }

    local held

    local function log(...) print("[XmasDungeon]", ...) end

    local function active()
        return Library.Alive and F.XmasPath:Get() and not following and not xmas.boss and not xmas.mob
    end

    local function roomValue()
        local v, src = LP:GetAttribute("DungeonRoom"), "LocalPlayer"
        if v == nil and LP.Character then
            v, src = LP.Character:GetAttribute("DungeonRoom"), "Character"
        end
        return v, src
    end

    ------------------------------------------------------------------
    -- TARGET MUSUH (Animal_Live.Aggressors)
    ------------------------------------------------------------------
    local lockEnemy, lockDir

    local function enemyPart(m)
        if not (m and m.Parent) then return end
        local hum = m:FindFirstChildOfClass("Humanoid")
        if hum and hum.Health <= 0 then return end
        return m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart
            or m:FindFirstChildWhichIsA("BasePart", true)
    end

    local function enemyMatch(m)
        if not CFG.ENEMY_NAME then return true end
        local a = m:GetAttribute("Animal")
        return a ~= nil and norm(a) == norm(CFG.ENEMY_NAME)
    end

    -- titik berhenti ENEMY_STOP stud dari musuh yang dikunci; ikut musuh kalau dia gerak
    local function enemyGoal(root)
        local live = workspace:FindFirstChild("Animal_Live")
        local ag = live and live:FindFirstChild("Aggressors")
        if not ag then return end

        local part = enemyPart(lockEnemy)
        if part and not enemyMatch(lockEnemy) then part = nil end
        if not part or lockEnemy.Parent ~= ag then
            lockEnemy, part = nil, nil
            local best = math.huge
            for _, m in ipairs(ag:GetChildren()) do
                if m:IsA("Model") and enemyMatch(m) then
                    local p = enemyPart(m)
                    if p then
                        local d = (p.Position - root.Position).Magnitude
                        if d < best then best, lockEnemy, part = d, m, p end
                    end
                end
            end
            if not part then return end
            local flat = Vector3.new(root.Position.X - part.Position.X, 0, root.Position.Z - part.Position.Z)
            lockDir = flat.Magnitude > 0.1 and flat.Unit or Vector3.zAxis
            log("target musuh:", lockEnemy:GetFullName(), "Animal=" .. tostring(lockEnemy:GetAttribute("Animal")))
        end
        return part.Position + lockDir * CFG.ENEMY_STOP
    end

    ------------------------------------------------------------------
    -- COLLISION SWEEP
    ------------------------------------------------------------------
    local boxSize, boxOff, height = Vector3.new(4, 4, 4), Vector3.zero, 3
    local params
    local lastParams = 0

    local function buildParams()
        params = rayParams()
        lastParams = os.clock()
    end

    local function refreshChar(char, hum, root)
        local cf, size = char:GetBoundingBox()
        local w = math.max(size.X, size.Z) + CFG.MARGIN
        boxSize = Vector3.new(w, math.max(size.Y - 1, 1), w)
        boxOff = (cf.Position - root.Position) + Vector3.new(0, 0.5, 0)
        height = root.Size.Y / 2 + (hum.RigType == Enum.HumanoidRigType.R6 and 2 or hum.HipHeight)
        buildParams()
    end

    local function clear(a, b)
        local d = b - a
        if d.Magnitude < 0.05 then return true end
        return workspace:Blockcast(CFrame.new(a + boxOff), boxSize, d, params) == nil
    end

    ------------------------------------------------------------------
    -- A* 3D
    ------------------------------------------------------------------
    local Heap = {}
    Heap.__index = Heap
    function Heap.new() return setmetatable({ n = 0, k = {}, v = {} }, Heap) end
    function Heap:push(key, val)
        local n = self.n + 1
        self.n = n
        local k, v = self.k, self.v
        local i = n
        while i > 1 do
            local p = i // 2
            if k[p] <= key then break end
            k[i], v[i] = k[p], v[p]
            i = p
        end
        k[i], v[i] = key, val
    end
    function Heap:pop()
        local n = self.n
        if n == 0 then return end
        local k, v = self.k, self.v
        local top = v[1]
        local lk, lv = k[n], v[n]
        k[n], v[n] = nil, nil
        n -= 1
        self.n = n
        if n > 0 then
            local i = 1
            while true do
                local c = i * 2
                if c > n then break end
                if c < n and k[c + 1] < k[c] then c += 1 end
                if k[c] >= lk then break end
                k[i], v[i] = k[c], v[c]
                i = c
            end
            k[i], v[i] = lk, lv
        end
        return top
    end

    local DIRS = {}
    for _, d in ipairs({
        { 1, 0, 0 }, { -1, 0, 0 }, { 0, 0, 1 }, { 0, 0, -1 },
        { 1, 0, 1 }, { 1, 0, -1 }, { -1, 0, 1 }, { -1, 0, -1 },
        { 0, 1, 0 }, { 0, -1, 0 },
        { 1, 1, 0 }, { -1, 1, 0 }, { 0, 1, 1 }, { 0, 1, -1 },
        { 1, -1, 0 }, { -1, -1, 0 }, { 0, -1, 1 }, { 0, -1, -1 },
    }) do
        DIRS[#DIRS + 1] = { d[1], d[2], d[3], Vector3.new(d[1], d[2], d[3]).Magnitude * CFG.GRID }
    end

    local function key(x, y, z)
        return ((x + 2048) * 4096 + (y + 2048)) * 4096 + (z + 2048)
    end

    local function smooth(pts)
        local out = { pts[1] }
        local i = 1
        while i < #pts do
            local j = math.min(#pts, i + 10)
            while j > i + 1 and not clear(pts[i], pts[j]) do j -= 1 end
            out[#out + 1] = pts[j]
            i = j
        end
        return out
    end

    local function astar(start, goal, maxNodes)
        if clear(start, goal) then return { start, goal } end

        local GRID, HWEIGHT = CFG.GRID, CFG.HWEIGHT
        local total = (goal - start).Magnitude
        local minY = math.min(start.Y, goal.Y) - 200
        local maxY = math.max(start.Y, goal.Y) + 200
        local maxR = total * 1.5 + 150

        local open = Heap.new()
        local nodes = {}
        local s = { ix = 0, iy = 0, iz = 0, g = 0 }
        nodes[key(0, 0, 0)] = s
        open:push(total * HWEIGHT, s)

        local expanded, casts = 0, 0
        while active() do
            local n = open:pop()
            if not n then break end
            if not n.closed then
                n.closed = true
                expanded += 1
                if expanded > maxNodes then break end

                local pos = start + Vector3.new(n.ix, n.iy, n.iz) * GRID
                if (goal - pos).Magnitude <= GRID * 1.5 and clear(pos, goal) then
                    local rev = { goal }
                    local c = n
                    while c do
                        rev[#rev + 1] = start + Vector3.new(c.ix, c.iy, c.iz) * GRID
                        c = c.parent
                    end
                    local pts = {}
                    for i = #rev, 1, -1 do pts[#pts + 1] = rev[i] end
                    pts[1] = start
                    return smooth(pts)
                end

                for _, d in ipairs(DIRS) do
                    local ix, iy, iz = n.ix + d[1], n.iy + d[2], n.iz + d[3]
                    local k = key(ix, iy, iz)
                    local m = nodes[k]
                    if not (m and m.closed) then
                        local ng = n.g + d[4]
                        if not m or ng < m.g then
                            local np = start + Vector3.new(ix, iy, iz) * GRID
                            if np.Y >= minY and np.Y <= maxY and (np - start).Magnitude <= maxR then
                                casts += 1
                                if casts % 200 == 0 then task.wait() end
                                if clear(pos, np) then
                                    if not m then
                                        m = { ix = ix, iy = iy, iz = iz }
                                        nodes[k] = m
                                    end
                                    m.g, m.parent = ng, n
                                    open:push(ng + HWEIGHT * (goal - np).Magnitude, m)
                                end
                            end
                        end
                    end
                end
            end
        end
        return nil
    end

    ------------------------------------------------------------------
    -- PLANNER (tween)
    ------------------------------------------------------------------
    local function planPF(start, goal)
        local up = Vector3.new(0, height, 0)
        local ok, path = pcall(function()
            return PathfindingService:CreatePath({
                AgentRadius = boxSize.X / 2,
                AgentHeight = boxSize.Y + 1,
                AgentCanJump = true,
                WaypointSpacing = 8,
            })
        end)
        if not ok then return nil end
        local ok2 = pcall(function() path:ComputeAsync(start - up, goal - up) end)
        if not ok2 or path.Status ~= Enum.PathStatus.Success then return nil end

        local pts = { start }
        for _, wp in ipairs(path:GetWaypoints()) do
            pts[#pts + 1] = wp.Position + up
        end
        pts[#pts + 1] = goal
        return smooth(pts)
    end

    local function route(from, to, onlyAstar)
        if not onlyAstar then
            local pts = planPF(from, to)
            if pts then return pts, "PathfindingService" end
            log("PathfindingService gagal, pakai A*")
        end
        return astar(from, to, 6000), "A*"
    end

    local function hold(root, on)
        held = on and root or nil
        pcall(function() root.Anchored = on end)
    end

    xmas.release = function()
        if held then pcall(function() held.Anchored = false end); held = nil end
    end

    ------------------------------------------------------------------
    -- MODE JALAN: PathfindingService + Humanoid:MoveTo + lompat
    ------------------------------------------------------------------
    local function jump(hum)
        hum.Jump = true
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.Jumping) end)
    end

    -- follow (opsional): function yang return titik tujuan terbaru (dipakai buat room musuh yang gerak)
    local function walkTo(room, target, char, hum, root, follow)
        hold(root, false)
        local function valid()
            return active() and character() == char and tonumber((roomValue())) == room
        end
        local reach = follow and CFG.ENEMY_REACH or CFG.WALK_REACH
        local function arrived()
            return (target - root.Position).Magnitude <= reach
        end

        local up = Vector3.new(0, height, 0)
        local t0 = os.clock()
        local fails = 0

        while valid() do
            if follow then
                local g = follow()
                if g then target = g end
            end
            if arrived() then
                if not follow then return true end
                -- room musuh: diem dulu di titik berhenti, jalan lagi kalau musuh geser
                t0 = os.clock()
                hum:MoveTo(root.Position)
                task.wait(0.1)
                continue
            end
            if os.clock() - t0 > CFG.WALK_TIMEOUT then log("walk timeout"); return false end
            local pathTarget = target

            local path = PathfindingService:CreatePath({
                AgentRadius = 2,
                AgentHeight = 5,
                AgentCanJump = true,
                AgentCanClimb = true,
                WaypointSpacing = 4,
            })
            local ok = pcall(function() path:ComputeAsync(root.Position - up, target - up) end)
            if not ok or path.Status ~= Enum.PathStatus.Success then
                fails += 1
                log(("walk: path ga ketemu (%d/3)"):format(fails))
                if fails >= 3 then return false end
                jump(hum)
                task.wait(1)
                continue
            end
            fails = 0

            local wps = path:GetWaypoints()
            log(("walk: %d waypoint"):format(#wps))

            local blocked = false
            local conn = path.Blocked:Connect(function() blocked = true end)
            local replan = false
            local reached = false

            for i = 2, #wps do
                local wp = wps[i]
                if wp.Action == Enum.PathWaypointAction.Jump then jump(hum) end
                hum:MoveTo(wp.Position)

                local lastD, lastProg = math.huge, os.clock()
                while valid() do
                    task.wait()
                    hum.WalkSpeed = F.XmasWalkSpeed:Get() -- slider bisa diubah pas lagi jalan
                    if follow then
                        local g = follow()
                        if g then target = g end
                        if (target - pathTarget).Magnitude > CFG.ENEMY_REPLAN then replan = true; break end
                    end
                    if arrived() then reached = true; break end
                    local p = root.Position
                    local flat = Vector3.new(wp.Position.X - p.X, 0, wp.Position.Z - p.Z).Magnitude
                    if flat <= 2.5 then break end
                    if flat < lastD - 0.5 then lastD, lastProg = flat, os.clock() end

                    local stall = os.clock() - lastProg
                    if stall > 1.5 then jump(hum) end
                    if stall > 3 or blocked then replan = true; break end
                    hum:MoveTo(wp.Position)
                end
                if replan or reached or not valid() then break end
            end
            conn:Disconnect()

            if not valid() then return false end
            if replan then log("walk: macet/ketutup, replan") end
        end
        return false
    end

    ------------------------------------------------------------------
    -- STATE
    ------------------------------------------------------------------
    local done       = {}
    local stage      = {}  -- [room] = tahap waypoint saat ini
    local stageCount = 1
    local doneAt     = {}
    local retries    = {}
    local fallbacks  = {}
    local mode       = {}
    local planRoom
    local lastRoom
    local queue, qi = nil, 1
    local queueGoal
    local repairs = 0
    local forceAstar = false
    local lastMsg

    local function addFallback(why)
        if not planRoom then return end
        fallbacks[planRoom] = (fallbacks[planRoom] or 0) + 1
        log(("fallback %d/%d (%s)"):format(fallbacks[planRoom], CFG.FALLBACK_MAX, why))
    end

    local function rebuild(mids, skip)
        local nq = {}
        for _, p in ipairs(mids) do nq[#nq + 1] = p end
        for i = qi + skip, #queue do nq[#nq + 1] = queue[i] end
        queue, qi = nq, 1
    end

    local function repair(pos)
        repairs += 1
        addFallback("kena part")
        buildParams()
        local q = queue[qi]
        local nxt = queue[qi + 1]

        if repairs > 6 then
            log("repair kebanyakan, replan total pakai A*")
            queue, forceAstar, repairs = nil, true, 0
            return
        end

        for _, mid in ipairs({ Vector3.new(pos.X, q.Y, pos.Z), Vector3.new(q.X, pos.Y, q.Z) }) do
            if clear(pos, mid) and clear(mid, q) then
                rebuild({ mid, q }, 1)
                return
            end
        end

        local sub = astar(pos, q, 1500)
        if sub then
            table.remove(sub, 1)
            rebuild(sub, 1)
            return
        end

        if nxt then
            sub = astar(pos, nxt, 3000)
            if sub then
                table.remove(sub, 1)
                rebuild(sub, 2)
                return
            end
        end

        log("repair lokal gagal, replan total")
        queue, forceAstar = nil, true
    end

    local function moveRoot(char, root, p)
        pivotRoot(char, root, CFrame.new(p) * root.CFrame.Rotation)
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
    end

    local function goWalk(room, why)
        mode[room] = "walk"
        queue, repairs, forceAstar = nil, 0, false
        log(("room %d: pindah ke mode JALAN (%s)"):format(room, why))
    end

    local function arrive(room, how)
        if (stage[room] or 1) < stageCount then
            stage[room] = (stage[room] or 1) + 1
            queue = nil
            log(("room %d: tahap %d/%d selesai (%s), lanjut"):format(room, stage[room] - 1, stageCount, how))
        else
            done[room], doneAt[room] = true, os.clock()
            log(("sampai (%s) di room %d"):format(how, room))
        end
    end

    ------------------------------------------------------------------
    -- AUTO ATTACK di room musuh (ikut toggle Auto Attack + Attack Delay)
    ------------------------------------------------------------------
    task.spawn(function()
        while Library.Alive do
            task.wait(F.Delay:Get())
            local room = tonumber((roomValue()))
            local char, hum, root = character()
            local part = enemyPart(lockEnemy)
            if xmas.busy and F.Attack:Get() and char and part and room and CFG.ENEMY_ROOMS[room]
                and (part.Position - root.Position).Magnitude <= CFG.ATTACK_RANGE then
                if ensureWeapon(char, hum) then
                    local remote = attackRemote()
                    if remote then remote:FireServer(1) end
                end
            end
        end
    end)

    ------------------------------------------------------------------
    -- LOOP UTAMA
    ------------------------------------------------------------------
    local function main()
        log("loop jalan, place", game.PlaceId)
        while Library.Alive do
            local dt = task.wait()

            local inside, why = inXmasDungeon()
            local rv, rsrc = roomValue()
            local room = tonumber(rv)
            local isEnemy = room ~= nil and CFG.ENEMY_ROOMS[room] == true

            -- busy = room ini diurus path, Auto Farm ngalah
            xmas.busy = inside and active() and room ~= nil
                and (isEnemy or CFG.TARGETS[room] ~= nil)

            local target
            if isEnemy then
                local _, _, r0 = character()
                target = r0 and enemyGoal(r0) or nil
            else
                local t = room and CFG.TARGETS[room]
                if typeof(t) == "table" then
                    target = t[stage[room] or 1]
                    stageCount = #t
                else
                    target, stageCount = t, 1
                end
            end
            local running = xmas.busy and target ~= nil

            local msg = ("inside=%s (%s) | DungeonRoom=%s (%s, %s) | enemyRoom=%s | active=%s | done=%s | mode=%s"):format(
                tostring(inside), tostring(why), tostring(rv), typeof(rv), rsrc,
                tostring(isEnemy), tostring(running), tostring(room and done[room] or false),
                tostring(room and mode[room] or "tween"))
            if msg ~= lastMsg then
                lastMsg = msg
                log(msg)
            end

            if not inside or (room and lastRoom and room < lastRoom) then
                done, doneAt, retries, fallbacks, mode, stage = {}, {}, {}, {}, {}, {}
            end
            if room ~= lastRoom then lockEnemy = nil end
            lastRoom = room

            -- habis lawan mob, balik lagi ke titik room
            if xmas.mob and room then done[room] = nil end

            if not running then
                queue, repairs, forceAstar, planRoom = nil, 0, false, nil
                continue
            end

            if done[room] then
                local _, _, r = character()
                local inWindow = os.clock() - doneAt[room] <= CFG.VERIFY
                if inWindow and r and (target - r.Position).Magnitude > CFG.DRIFT then
                    retries[room] = (retries[room] or 0) + 1
                    if retries[room] > CFG.MAX_RETRY then
                        if mode[room] ~= "walk" then
                            retries[room] = 0
                            goWalk(room, "drift terus")
                        else
                            log(("room %d: retry habis (%d), berhenti"):format(room, CFG.MAX_RETRY))
                            doneAt[room] = -math.huge
                            continue
                        end
                    end
                    log(("room %d: posisi geser %.1f stud, ulang (%d/%d)"):format(
                        room, (target - r.Position).Magnitude, retries[room], CFG.MAX_RETRY))
                    done[room], queue, repairs, forceAstar = nil, nil, 0, false
                else
                    continue
                end
            end

            if planRoom ~= room then queue, repairs, forceAstar, planRoom = nil, 0, false, room end

            local char, hum, root = character()
            if not char then queue = nil; continue end

            if (CFG.WALK_ALL or CFG.WALK_ROOMS[room]) and mode[room] ~= "walk" then mode[room] = "walk" end

            if mode[room] ~= "walk" and (fallbacks[room] or 0) >= CFG.FALLBACK_MAX then
                goWalk(room, "fallback " .. fallbacks[room] .. "x")
            end

            if mode[room] == "walk" then
                refreshChar(char, hum, root)
                local oldSpeed = hum.WalkSpeed
                xmas.walking = true
                hum.WalkSpeed = F.XmasWalkSpeed:Get()
                local follow = isEnemy and function() return enemyGoal(root) end or nil
                local ok = walkTo(room, target, char, hum, root, follow)
                if hum.Parent then hum.WalkSpeed = oldSpeed end
                xmas.walking = false
                if ok then
                    if not isEnemy then arrive(room, "jalan") end
                elseif active() then
                    task.wait(2) -- jalan gagal (path ga ketemu / timeout), coba lagi
                end
                continue
            end

            -- ===== mode tween =====
            local pos = root.Position

            if (target - pos).Magnitude <= (isEnemy and CFG.ENEMY_REACH or CFG.REACH) then
                queue = nil
                if not isEnemy then arrive(room, "tween") end
                continue
            end

            -- musuh geser jauh: rute ulang
            if isEnemy and queue and queueGoal and (target - queueGoal).Magnitude > CFG.ENEMY_REPLAN then
                queue = nil
            end

            if not queue then
                refreshChar(char, hum, root)
                hold(root, true)
                local pts, how = route(pos, target, forceAstar)
                hold(root, false)
                forceAstar = false
                if not Library.Alive then return end

                if character() ~= char or not active() then continue end
                if not pts then
                    addFallback("rute ga ketemu")
                    log("ga ketemu jalan, coba lagi 2 detik")
                    task.wait(2)
                    continue
                end
                log(("room %d: rute via %s, %d titik"):format(room, how, #pts - 1))
                queue, qi, repairs, queueGoal = pts, 2, 0, target
                continue
            end

            if os.clock() - lastParams > 3 then buildParams() end

            local q = queue[qi]
            if not q then queue = nil; continue end

            local step = CFG.SPEED * dt
            local gap = q - pos
            if gap.Magnitude <= math.max(step, 0.5) then
                if clear(pos, q) then moveRoot(char, root, q) end
                qi += 1
                repairs = 0
                if not queue[qi] then queue = nil end
                continue
            end

            local np = pos + gap.Unit * step
            if clear(pos, np) then
                moveRoot(char, root, np)
            else
                root.AssemblyLinearVelocity = Vector3.zero
                hold(root, true)
                repair(pos)
                hold(root, false)
            end
        end
    end

    -- supervisor: error di main di-log, karakter di-unanchor, loop jalan lagi
    while Library.Alive do
        local ok, err = pcall(main)
        if not ok and Library.Alive then
            warn("[XmasDungeon] ERROR: " .. tostring(err))
            xmas.release()
            xmas.busy, xmas.walking = false, false
            queue, repairs, forceAstar, planRoom, lockEnemy = nil, 0, false, nil, nil
            task.wait(1)
        end
    end
end

-- auto detect pas execute: map bisa telat load, jadi dicek sampai 10 detik
task.spawn(function()
    local t0 = os.clock()
    while Library.Alive and os.clock() - t0 < 10 do
        if inXmasDungeon() then
            xmas.detected = true
            break
        end
        if startBtn() then break end -- ini lobby, ga usah nunggu
        task.wait(0.5)
    end
    xmas.checking = false
    dlog("xmas detected: " .. tostring(xmas.detected))
    if xmas.detected and Library.Alive then runXmas() end
end)

-- SETTINGS
local FILE = "CrezHub.json"

Settings:Section("Config")
Settings:Button("Save Config", function()
    if not writefile then return warn("[CrezHub] writefile ga tersedia") end
    local data = {}
    for flag, obj in pairs(F) do data[flag] = obj:Get() end
    writefile(FILE, HttpService:JSONEncode(data))
end)
Settings:Button("Load Config", function()
    if not (readfile and isfile and isfile(FILE)) then return warn("[CrezHub] config ga ada") end
    local ok, data = pcall(HttpService.JSONDecode, HttpService, readfile(FILE))
    if not ok then return warn("[CrezHub] config rusak") end
    for flag, v in pairs(data) do
        if F[flag] then F[flag]:Set(v) end
    end
end)

local function unload()
    if not Library.Alive then return end
    Library.Alive = false
    if xmas.release then xmas.release() end
    restoreSpeed()
    stopFarm()
    for _, c in ipairs(Library._conns) do c:Disconnect() end
    Library.Gui:Destroy()
    overlay:Destroy()
    marker:Destroy()
    env.CrezUnload = nil
end
env.CrezUnload = unload
Settings:Button("Unload Script", unload)