-- ╔══════════════════════════════════════════════╗
-- ║   🌸 KEDİ GUI v5.0 PINK ULTIMATE EDITION 🌸  ║
-- ║   Pembe Feminen Kedi Temalı GUI               ║
-- ║   📱 Tam Mobil Dokunmatik Uyumlu              ║
-- ║   ✨ Diğer Oyunculara Gözüken Efektler        ║
-- ║   💻 Executor + Console Log                   ║
-- ║   🌸 80+ ÖZELLİK - ULTIMATE EDİTİON          ║
-- ╚══════════════════════════════════════════════╝

local Players            = game:GetService("Players")
local RunService         = game:GetService("RunService")
local UserInputService   = game:GetService("UserInputService")
local TweenService       = game:GetService("TweenService")
local CoreGui            = game:GetService("CoreGui")
local Lighting           = game:GetService("Lighting")
local HttpService        = game:GetService("HttpService")
local MarketplaceService = game:GetService("MarketplaceService")
local LocalPlayer        = Players.LocalPlayer
local Mouse              = LocalPlayer:GetMouse()

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 🌸 PEMBE KEDİ TEMA RENKLERİ
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
local Theme = {
    Primary     = Color3.fromRGB(255, 105, 180),  -- Hot Pink
    Secondary   = Color3.fromRGB(255, 182, 193),  -- Light Pink
    Accent      = Color3.fromRGB(255, 20,  147),  -- Deep Pink
    Background  = Color3.fromRGB(30,  15,  28),   -- Dark Rose BG
    DarkCard    = Color3.fromRGB(45,  22,  42),   -- Card BG
    MidCard     = Color3.fromRGB(60,  32,  56),   -- Mid Card
    LightCard   = Color3.fromRGB(75,  40,  70),   -- Light Card
    White       = Color3.fromRGB(255, 240, 248),  -- Pinkish White
    SoftWhite   = Color3.fromRGB(220, 200, 215),  -- Soft White
    Gray        = Color3.fromRGB(150, 120, 145),  -- Pink Gray
    Green       = Color3.fromRGB(100, 255, 170),  -- Mint Green
    Red         = Color3.fromRGB(255,  90, 120),  -- Soft Red
    Gold        = Color3.fromRGB(255, 210, 130),  -- Warm Gold
    Purple      = Color3.fromRGB(200, 130, 255),  -- Lavender
    Blue        = Color3.fromRGB(130, 190, 255),  -- Sky Blue
    Teal        = Color3.fromRGB(100, 230, 220),  -- Teal
}

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 🔧 AYARLAR
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
local Settings = {
    -- Hareket
    FlySpeed            = 50,
    WalkSpeed           = 16,
    JumpPower           = 50,
    FlyHeight           = 50,
    Gravity             = 196.2,
    -- Görsel
    ESPEnabled          = false,
    AimbotEnabled       = false,
    AimbotFOV           = 100,
    FOV                 = 70,
    HitboxExpander      = 1,
    -- Hareket Modları
    NoclipEnabled       = false,
    InfiniteJumpEnabled = false,
    AutoSprintEnabled   = false,
    GodModeEnabled      = false,
    -- Yardımcı
    AntiAFKEnabled      = false,
    SpinBotEnabled      = false,
    SpinSpeed           = 10,
    FollowPlayerEnabled = false,
    FollowPlayer        = "",
    FollowDistance      = 5,
    -- Auto
    AutoClickerEnabled  = false,
    AutoClickerSpeed    = 100,
    BlinkTPEnabled      = false,
    BlinkSpeed          = 5,
    ChatSpamEnabled     = false,
    ChatSpamMessage     = "🌸 Kedi GUI v5.0",
    ChatSpamDelay       = 3,
    -- Efektler (diğer oyunculara gözükür)
    RainbowMode         = false,
    TrailEnabled        = false,
    GlowEnabled         = false,
    ForceFieldEnabled   = false,
    AvatarSize          = 1,
    CharacterTransparency = 0,
    -- YENİ Efektler
    WingsEnabled        = false,
    HaloEnabled         = false,
    AuraEnabled         = false,
    BillboardEnabled    = false,
    BillboardText       = "🌸 Merhaba!",
    BodyColorEnabled    = false,
    BodyColor           = Color3.fromRGB(255, 182, 193),
    ShadowManEnabled    = false,
    NeonMode            = false,
    HeadSizeMultiplier  = 1,
}

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 📊 DURUM DEĞİŞKENLERİ
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
local States = {
    Flying           = false,
    ESP              = {},
    Connections      = {},
    Waypoints        = {},
    TeleportHistory  = {},
    CurrentTrail     = nil,
    CurrentGlow      = false,
    CurrentParticles = {},
    CurrentWings     = nil,
    CurrentHalo      = nil,
    CurrentAura      = nil,
    CurrentBillboard = nil,
    GodLoop          = nil,
    GravityLoop      = nil,
    ConsoleLines     = {},
}

local flyBodyVelocity, flyBodyGyro, flyConnection
local joystickActive    = false
local joystickDirection = Vector2.new(0, 0)
local joystickConn

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 🎯 GUI PARENT
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name            = "KediGUI_v5"
ScreenGui.ResetOnSpawn    = false
ScreenGui.ZIndexBehavior  = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder    = 999

if gethui then
    ScreenGui.Parent = gethui()
elseif syn and syn.protect_gui then
    syn.protect_gui(ScreenGui)
    ScreenGui.Parent = CoreGui
else
    pcall(function() ScreenGui.Parent = CoreGui end)
    if not ScreenGui.Parent then
        ScreenGui.Parent = LocalPlayer.PlayerGui
    end
end

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 🎨 YARDIMCI FONKSİYONLAR
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

local function Corner(p, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 14)
    c.Parent = p
    return c
end

local function Stroke(p, col, thick)
    local s = Instance.new("UIStroke")
    s.Color     = col   or Theme.Primary
    s.Thickness = thick or 2
    s.Parent    = p
    return s
end

local function Grad(p, c0, c1, rot)
    local g = Instance.new("UIGradient")
    g.Color    = ColorSequence.new(c0, c1)
    g.Rotation = rot or 90
    g.Parent   = p
    return g
end

local function Make(cls, props)
    local o = Instance.new(cls)
    for k, v in pairs(props) do
        o[k] = v
    end
    return o
end

-- Buton animasyonu (MOBİL HAPTİC)
local function Pulse(btn)
    local orig = btn.Size
    TweenService:Create(btn, TweenInfo.new(0.08), {Size = orig - UDim2.new(0,6,0,6)}):Play()
    if UserInputService.TouchEnabled then
        local fl = Instance.new("Frame")
        fl.Size                 = UDim2.new(1,0,1,0)
        fl.BackgroundColor3     = Theme.White
        fl.BackgroundTransparency = 0.6
        fl.BorderSizePixel      = 0
        fl.Parent               = btn
        Corner(fl, 14)
        task.wait(0.06)
        fl:Destroy()
    end
    task.wait(0.08)
    TweenService:Create(btn, TweenInfo.new(0.12, Enum.EasingStyle.Back), {Size = orig}):Play()
end

-- Pati parıltısı
local function PawSpark(parent)
    local s = Instance.new("Frame")
    s.Size                 = UDim2.new(0,20,0,20)
    s.Position             = UDim2.new(0.5,0,0.5,0)
    s.AnchorPoint          = Vector2.new(0.5,0.5)
    s.BackgroundColor3     = Theme.Secondary
    s.BackgroundTransparency = 0.3
    s.BorderSizePixel      = 0
    s.Parent               = parent
    Corner(s, 10)
    local tw = TweenService:Create(s, TweenInfo.new(0.5), {
        Size = UDim2.new(0,50,0,50),
        BackgroundTransparency = 1
    })
    tw:Play()
    tw.Completed:Connect(function() s:Destroy() end)
end

-- Pencere aç animasyonu
local function WinOpen(f, w, h)
    w, h = w or 720, h or 520
    f.Size    = UDim2.new(0,0,0,0)
    f.Visible = true
    TweenService:Create(f, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0,w,0,h)
    }):Play()
end

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 📢 NOTİFİKASYON SİSTEMİ
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
local notifQ = {}
local function Notify(txt, dur, color)
    table.insert(notifQ, {text = txt, duration = dur or 3, color = color or Theme.Primary})
end

task.spawn(function()
    while true do
        task.wait(0.12)
        if #notifQ > 0 then
            local d = table.remove(notifQ, 1)
            local n = Make("Frame", {
                Size                 = UDim2.new(0, 330, 0, 72),
                Position             = UDim2.new(1, 14, 0, 110),
                BackgroundColor3     = Theme.DarkCard,
                BorderSizePixel      = 0,
                Parent               = ScreenGui,
            })
            Corner(n, 14)
            Stroke(n, d.color, 2)
            Grad(n, Theme.DarkCard, Theme.Background, 0)

            Make("TextLabel", {
                Size                 = UDim2.new(0,50,1,0),
                BackgroundTransparency = 1,
                Text                 = "🐱",
                TextSize             = 30,
                Parent               = n,
            })
            Make("TextLabel", {
                Size                 = UDim2.new(1,-60,1,0),
                Position             = UDim2.new(0,55,0,0),
                BackgroundTransparency = 1,
                Text                 = d.text,
                TextColor3           = Theme.White,
                TextSize             = 16,
                Font                 = Enum.Font.GothamBold,
                TextXAlignment       = Enum.TextXAlignment.Left,
                TextWrapped          = true,
                Parent               = n,
            })

            TweenService:Create(n, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Position = UDim2.new(1,-345,0,110)
            }):Play()
            task.wait(d.duration)
            TweenService:Create(n, TweenInfo.new(0.3), {Position = UDim2.new(1,14,0,110)}):Play()
            task.wait(0.31)
            n:Destroy()
        end
    end
end)

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 🌸 ANA ÇERÇEVE
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
local Main = Make("Frame", {
    Name             = "Main",
    Size             = UDim2.new(0,720,0,520),
    Position         = UDim2.new(0.5,-360,0.5,-260),
    BackgroundColor3 = Theme.Background,
    BorderSizePixel  = 0,
    Active           = true,
    Visible          = false,
    Parent           = ScreenGui,
})
Corner(Main, 22)
Stroke(Main, Theme.Primary, 3)
Grad(Main, Theme.Background, Theme.DarkCard, 135)

-- 🌸 Dekoratif üst şerit
local TopDecor = Make("Frame", {
    Size             = UDim2.new(1,0,0,5),
    BackgroundColor3 = Theme.Primary,
    BorderSizePixel  = 0,
    Parent           = Main,
})
Corner(TopDecor, 4)
Grad(TopDecor, Theme.Accent, Theme.Secondary, 0)

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 🌸 BAŞLIK ÇUBUĞU (Sürüklenebilir)
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
local TitleBar = Make("Frame", {
    Size             = UDim2.new(1,0,0,62),
    Position         = UDim2.new(0,0,0,5),
    BackgroundColor3 = Theme.Background,
    BackgroundTransparency = 0.2,
    BorderSizePixel  = 0,
    Parent           = Main,
})
Corner(TitleBar, 18)

-- Başlık arka plan gradyanı
Grad(TitleBar, Theme.DarkCard, Theme.Background, 180)

-- Kedi emoji kümesi solda
Make("TextLabel", {
    Size             = UDim2.new(0,55,1,0),
    Position         = UDim2.new(0,8,0,0),
    BackgroundTransparency = 1,
    Text             = "🐱",
    TextSize         = 38,
    Parent           = TitleBar,
})

-- Başlık yazısı
local TitleTxt = Make("TextLabel", {
    Size             = UDim2.new(1,-160,0,36),
    Position         = UDim2.new(0,66,0,6),
    BackgroundTransparency = 1,
    Text             = "🌸 KeDi GUi v5.0 PiNK ULTiMATE",
    TextColor3       = Theme.Primary,
    TextSize         = 20,
    Font             = Enum.Font.GothamBold,
    TextXAlignment   = Enum.TextXAlignment.Left,
    Parent           = TitleBar,
})

local SubTxt = Make("TextLabel", {
    Size             = UDim2.new(1,-160,0,20),
    Position         = UDim2.new(0,66,0,40),
    BackgroundTransparency = 1,
    Text             = "✨ 80+ Özellik · Mobil Uyumlu · Pembe Kedi Teması",
    TextColor3       = Theme.Secondary,
    TextSize         = 12,
    Font             = Enum.Font.Gotham,
    TextXAlignment   = Enum.TextXAlignment.Left,
    Parent           = TitleBar,
})

-- Kapat butonu
local CloseBtn = Make("TextButton", {
    Size             = UDim2.new(0,52,0,52),
    Position         = UDim2.new(1,-60,0,5),
    BackgroundColor3 = Theme.Red,
    Text             = "✕",
    TextColor3       = Theme.White,
    TextSize         = 26,
    Font             = Enum.Font.GothamBold,
    BorderSizePixel  = 0,
    Parent           = TitleBar,
})
Corner(CloseBtn, 26)
Stroke(CloseBtn, Color3.fromRGB(255,150,150), 2)

CloseBtn.MouseButton1Click:Connect(function()
    Pulse(CloseBtn)
    Main.Visible = false
    Notify("🐱 Kedi GUI kapatıldı ~ nyaa~", 2)
end)

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 📱 SÜRÜKLEME SİSTEMİ
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
do
    local dragging, dragInput, dragStart, startPos
    TitleBar.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging  = true
            dragStart = inp.Position
            startPos  = Main.Position
            inp.Changed:Connect(function()
                if inp.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    TitleBar.InputChanged:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
            dragInput = inp
        end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if dragging and inp == dragInput then
            local d = inp.Position - dragStart
            Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X,
                                       startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)
end

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 📑 SEKMELER
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
local TAB_NAMES = {
    "🎮 Kontrol",
    "👥 Oyuncular",
    "👁 Görsel",
    "⚡ Ekstra",
    "🎯 Exploit",
    "✨ Efekt",
    "🌸 Karakter",
    "📍 Waypoint",
    "💻 Executor",
    "ℹ Bilgi",
    "⚙ Ayarlar",
}

-- Sekme kaydırma konteyneri
local TabScroll = Make("ScrollingFrame", {
    Size                  = UDim2.new(1,-10,0,50),
    Position              = UDim2.new(0,5,0,70),
    BackgroundTransparency = 1,
    BorderSizePixel       = 0,
    ScrollBarThickness    = 0,
    CanvasSize            = UDim2.new(0, #TAB_NAMES * 82, 0, 0),
    ScrollingDirection    = Enum.ScrollingDirection.X,
    Parent                = Main,
})

local TabContent = Make("Frame", {
    Size             = UDim2.new(1,-14,1,-136),
    Position         = UDim2.new(0,7,0,128),
    BackgroundTransparency = 1,
    Parent           = Main,
})

local TabScroll2 = Make("ScrollingFrame", {
    Size                 = UDim2.new(1,0,1,0),
    BackgroundTransparency = 1,
    BorderSizePixel      = 0,
    ScrollBarThickness   = 10,
    ScrollBarImageColor3 = Theme.Primary,
    CanvasSize           = UDim2.new(0,0,0,0),
    AutomaticCanvasSize  = Enum.AutomaticSize.Y,
    Parent               = TabContent,
})

local tabBtns   = {}
local tabFrames = {}

local function SwitchTab(idx)
    for i, f in ipairs(tabFrames) do f.Visible = (i == idx) end
    for i, b in ipairs(tabBtns) do
        if i == idx then
            b.BackgroundColor3 = Theme.Primary
            b.TextColor3       = Theme.White
            TweenService:Create(b, TweenInfo.new(0.18), {Size = UDim2.new(0,80,0,46)}):Play()
        else
            b.BackgroundColor3 = Theme.MidCard
            b.TextColor3       = Theme.SoftWhite
            TweenService:Create(b, TweenInfo.new(0.18), {Size = UDim2.new(0,76,0,42)}):Play()
        end
    end
end

for i, name in ipairs(TAB_NAMES) do
    local btn = Make("TextButton", {
        Size             = UDim2.new(0,76,0,42),
        Position         = UDim2.new(0,(i-1)*82+2,0,4),
        BackgroundColor3 = Theme.MidCard,
        Text             = name,
        TextColor3       = Theme.SoftWhite,
        TextSize         = 11,
        Font             = Enum.Font.GothamBold,
        BorderSizePixel  = 0,
        Parent           = TabScroll,
    })
    Corner(btn, 12)
    Stroke(btn, Theme.DarkCard, 1)
    tabBtns[i] = btn

    local frame = Make("Frame", {
        Size             = UDim2.new(1,-10,1,-8),
        Position         = UDim2.new(0,5,0,4),
        BackgroundTransparency = 1,
        Visible          = (i == 1),
        Parent           = TabScroll2,
    })
    tabFrames[i] = frame

    btn.MouseButton1Click:Connect(function()
        Pulse(btn)
        PawSpark(btn)
        SwitchTab(i)
    end)
end
SwitchTab(1)

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 🛠 UI COMPONENT HELPERS
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

-- Büyük mobil buton
local function MakeButton(parent, text, yp, cb)
    local btn = Make("TextButton", {
        Size             = UDim2.new(0,215,0,60),
        Position         = UDim2.new(0, yp.x or 10, 0, yp.y),
        BackgroundColor3 = Theme.Primary,
        Text             = text,
        TextColor3       = Theme.White,
        TextSize         = 18,
        Font             = Enum.Font.GothamBold,
        BorderSizePixel  = 0,
        Parent           = parent,
    })
    Corner(btn, 14)
    Stroke(btn, Theme.Secondary, 2)
    Grad(btn, Theme.Accent, Theme.Primary, 90)
    btn.MouseButton1Click:Connect(function()
        Pulse(btn)
        PawSpark(btn)
        if cb then cb() end
    end)
    return btn
end

-- Toggle
local function MakeToggle(parent, text, yp, cb)
    local row = Make("Frame", {
        Size             = UDim2.new(1,-18,0,62),
        Position         = UDim2.new(0,9,0,yp),
        BackgroundColor3 = Theme.DarkCard,
        BorderSizePixel  = 0,
        Parent           = parent,
    })
    Corner(row, 14)
    Stroke(row, Theme.MidCard, 1)

    Make("TextLabel", {
        Size             = UDim2.new(1,-105,1,0),
        Position         = UDim2.new(0,16,0,0),
        BackgroundTransparency = 1,
        Text             = text,
        TextColor3       = Theme.White,
        TextSize         = 16,
        Font             = Enum.Font.GothamBold,
        TextXAlignment   = Enum.TextXAlignment.Left,
        Parent           = row,
    })

    local tog = Make("TextButton", {
        Size             = UDim2.new(0,78,0,44),
        Position         = UDim2.new(1,-86,0.5,-22),
        BackgroundColor3 = Theme.Red,
        Text             = "OFF",
        TextColor3       = Theme.White,
        TextSize         = 16,
        Font             = Enum.Font.GothamBold,
        BorderSizePixel  = 0,
        Parent           = row,
    })
    Corner(tog, 22)

    local on = false
    tog.MouseButton1Click:Connect(function()
        on = not on
        Pulse(tog)
        tog.BackgroundColor3 = on and Theme.Green or Theme.Red
        tog.Text             = on and "ON"  or "OFF"
        if cb then cb(on) end
    end)
    return row, tog
end

-- Slider
local function MakeSlider(parent, text, mn, mx, def, yp, cb)
    local row = Make("Frame", {
        Size             = UDim2.new(1,-18,0,84),
        Position         = UDim2.new(0,9,0,yp),
        BackgroundColor3 = Theme.DarkCard,
        BorderSizePixel  = 0,
        Parent           = parent,
    })
    Corner(row, 14)
    Stroke(row, Theme.MidCard, 1)

    local lbl = Make("TextLabel", {
        Size             = UDim2.new(1,-16,0,28),
        Position         = UDim2.new(0,12,0,8),
        BackgroundTransparency = 1,
        Text             = text .. ": " .. def,
        TextColor3       = Theme.White,
        TextSize         = 16,
        Font             = Enum.Font.GothamBold,
        TextXAlignment   = Enum.TextXAlignment.Left,
        Parent           = row,
    })

    local track = Make("Frame", {
        Size             = UDim2.new(1,-30,0,16),
        Position         = UDim2.new(0,15,0,50),
        BackgroundColor3 = Theme.Background,
        BorderSizePixel  = 0,
        Parent           = row,
    })
    Corner(track, 8)

    local fill = Make("Frame", {
        Size             = UDim2.new((def-mn)/(mx-mn),0,1,0),
        BackgroundColor3 = Theme.Primary,
        BorderSizePixel  = 0,
        Parent           = track,
    })
    Corner(fill, 8)
    Grad(fill, Theme.Accent, Theme.Secondary, 0)

    local knob = Make("TextButton", {
        Size             = UDim2.new(0,36,0,36),
        Position         = UDim2.new((def-mn)/(mx-mn),-18,0.5,-18),
        BackgroundColor3 = Theme.White,
        Text             = "",
        BorderSizePixel  = 0,
        Parent           = track,
    })
    Corner(knob, 18)
    Stroke(knob, Theme.Primary, 3)

    local drag = false
    local val  = def

    local function upd(inp)
        local rx = math.clamp((inp.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
        val  = math.floor(mn + (mx - mn) * rx)
        fill.Size     = UDim2.new(rx, 0, 1, 0)
        knob.Position = UDim2.new(rx, -18, 0.5, -18)
        lbl.Text      = text .. ": " .. val
        if cb then cb(val) end
    end

    knob.MouseButton1Down:Connect(function() drag = true end)
    UserInputService.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            drag = false
        end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if drag and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
            upd(inp)
        end
    end)
    track.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            upd(inp)
        end
    end)
    return row
end

-- Text Input
local function MakeInput(parent, placeholder, yp, h)
    local box = Make("TextBox", {
        Size             = UDim2.new(1,-18,0,h or 50),
        Position         = UDim2.new(0,9,0,yp),
        BackgroundColor3 = Theme.DarkCard,
        Text             = "",
        PlaceholderText  = placeholder,
        TextColor3       = Theme.White,
        PlaceholderColor3 = Theme.Gray,
        TextSize         = 16,
        Font             = Enum.Font.Gotham,
        ClearTextOnFocus = false,
        BorderSizePixel  = 0,
        TextXAlignment   = Enum.TextXAlignment.Left,
        TextEditable     = true,
        Parent           = parent,
    })
    local p = Make("UIPadding", {
        PaddingLeft = UDim.new(0,12),
        Parent      = box,
    })
    Corner(box, 12)
    Stroke(box, Theme.MidCard, 2)
    box.Focused:Connect(function()
        TweenService:Create(box, TweenInfo.new(0.2), {}):Play()
        Stroke(box, Theme.Primary, 2)
    end)
    box.FocusLost:Connect(function()
        Stroke(box, Theme.MidCard, 2)
    end)
    return box
end

-- Bölüm başlığı
local function SectionHeader(parent, text, yp)
    local lbl = Make("TextLabel", {
        Size             = UDim2.new(1,-18,0,30),
        Position         = UDim2.new(0,9,0,yp),
        BackgroundColor3 = Theme.MidCard,
        Text             = "  " .. text,
        TextColor3       = Theme.Secondary,
        TextSize         = 14,
        Font             = Enum.Font.GothamBold,
        TextXAlignment   = Enum.TextXAlignment.Left,
        BorderSizePixel  = 0,
        Parent           = parent,
    })
    Corner(lbl, 8)
    Stroke(lbl, Theme.Primary, 1)
    return lbl
end

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 🎮 TAB 1 - KONTROL
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
do
    local T = tabFrames[1]
    local y = 8

    SectionHeader(T, "✈️ UÇUŞ & HAREKET", y) y = y + 38

    MakeToggle(T, "🦅 Fly Modu", y, function(v)
        States.Flying = v
        Notify(v and "🦅 Uçuş başladı! Joystick: sağ alt" or "🦅 Uçuş durdu", 2)
    end) y = y + 70

    MakeSlider(T, "✈️ Fly Hızı", 5, 300, Settings.FlySpeed, y, function(v) Settings.FlySpeed = v end) y = y + 92
    MakeSlider(T, "🏃 Yürüme Hızı", 16, 250, Settings.WalkSpeed, y, function(v)
        Settings.WalkSpeed = v
        local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
        if h then h.WalkSpeed = v end
    end) y = y + 92
    MakeSlider(T, "🦘 Zıplama Gücü", 20, 300, Settings.JumpPower, y, function(v)
        Settings.JumpPower = v
        local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
        if h then h.JumpPower = v end
    end) y = y + 92
    MakeSlider(T, "🌍 Yerçekimi", 0, 400, 196, y, function(v)
        workspace.Gravity = v
    end) y = y + 92

    SectionHeader(T, "⚡ MOD TOGGLER", y) y = y + 38

    MakeToggle(T, "👻 Noclip (Hayalet)", y, function(v)
        Settings.NoclipEnabled = v
        Notify(v and "👻 Hayalet modu açıldı!" or "👻 Hayalet modu kapatıldı", 2)
    end) y = y + 70

    MakeToggle(T, "🚀 Infinite Jump", y, function(v)
        Settings.InfiniteJumpEnabled = v
        Notify(v and "🚀 Sonsuz zıplama açıldı!" or "🚀 Kapatıldı", 2)
    end) y = y + 70

    MakeToggle(T, "❤️ God Mode (Sonsuz Can)", y, function(v)
        Settings.GodModeEnabled = v
        Notify(v and "❤️ God Mode açıldı!" or "❤️ God Mode kapatıldı", 2)
    end) y = y + 70

    SectionHeader(T, "🔧 HIZLI EYLEMLER", y) y = y + 38

    MakeButton(T, "🔄 Karakter Reset",    {x=10, y=y}, function()
        LocalPlayer.Character and LocalPlayer.Character:BreakJoints()
        Notify("🔄 Karakter resetlendi!", 2)
    end)
    MakeButton(T, "🌍 Server Hop",        {x=235, y=y}, function()
        Notify("🌍 Server değiştiriliyor...", 2)
        pcall(function()
            game:GetService("TeleportService"):Teleport(game.PlaceId, LocalPlayer)
        end)
    end) y = y + 70
    MakeButton(T, "🪑 Otur / Kalk",       {x=10, y=y}, function()
        local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
        if h then h.Sit = not h.Sit; Notify(h.Sit and "🪑 Oturdun!" or "🚶 Kalktın!", 1) end
    end)
    MakeButton(T, "🏠 Spawn'a Işın",     {x=235, y=y}, function()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local sp = workspace:FindFirstChildOfClass("SpawnLocation")
            hrp.CFrame = sp and (sp.CFrame + Vector3.new(0,3,0)) or CFrame.new(0,50,0)
            Notify("🏠 Spawn'a ışınlandın!", 2)
        end
    end) y = y + 70
end

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 👥 TAB 2 - OYUNCULAR
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
do
    local T = tabFrames[2]

    -- Arama kutusu
    local search = MakeInput(T, "🔍 Oyuncu ara...", 8, 52)

    -- Oyuncu listesi
    local list = Make("ScrollingFrame", {
        Size                 = UDim2.new(1,-18,0,260),
        Position             = UDim2.new(0,9,0,70),
        BackgroundColor3     = Theme.DarkCard,
        BorderSizePixel      = 0,
        ScrollBarThickness   = 8,
        ScrollBarImageColor3 = Theme.Primary,
        CanvasSize           = UDim2.new(0,0,0,0),
        AutomaticCanvasSize  = Enum.AutomaticSize.Y,
        Parent               = T,
    })
    Corner(list, 12)
    Stroke(list, Theme.MidCard, 1)

    local function BuildList(term)
        list:ClearAllChildren()
        local oy = 5
        term = (term or ""):lower()
        for _, pl in ipairs(Players:GetPlayers()) do
            if pl ~= LocalPlayer and (term == "" or pl.Name:lower():find(term, 1, true)) then
                local row = Make("Frame", {
                    Size             = UDim2.new(1,-8,0,72),
                    Position         = UDim2.new(0,4,0,oy),
                    BackgroundColor3 = Theme.MidCard,
                    BorderSizePixel  = 0,
                    Parent           = list,
                })
                Corner(row, 12)

                Make("TextLabel", {
                    Size             = UDim2.new(1,-148,0,34),
                    Position         = UDim2.new(0,10,0,6),
                    BackgroundTransparency = 1,
                    Text             = "👤 " .. pl.Name,
                    TextColor3       = Theme.White,
                    TextSize         = 17,
                    Font             = Enum.Font.GothamBold,
                    TextXAlignment   = Enum.TextXAlignment.Left,
                    Parent           = row,
                })
                Make("TextLabel", {
                    Size             = UDim2.new(1,-148,0,24),
                    Position         = UDim2.new(0,10,0,40),
                    BackgroundTransparency = 1,
                    Text             = "ID: " .. pl.UserId,
                    TextColor3       = Theme.Gray,
                    TextSize         = 13,
                    Font             = Enum.Font.Gotham,
                    TextXAlignment   = Enum.TextXAlignment.Left,
                    Parent           = row,
                })

                local tpBtn = Make("TextButton", {
                    Size             = UDim2.new(0,130,0,52),
                    Position         = UDim2.new(1,-138,0,10),
                    BackgroundColor3 = Theme.Primary,
                    Text             = "📍 Işınlan",
                    TextColor3       = Theme.White,
                    TextSize         = 15,
                    Font             = Enum.Font.GothamBold,
                    BorderSizePixel  = 0,
                    Parent           = row,
                })
                Corner(tpBtn, 12)
                Grad(tpBtn, Theme.Accent, Theme.Primary, 90)

                tpBtn.MouseButton1Click:Connect(function()
                    Pulse(tpBtn)
                    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    local tgt = pl.Character and pl.Character:FindFirstChild("HumanoidRootPart")
                    if hrp and tgt then
                        hrp.CFrame = tgt.CFrame
                        Notify("📍 " .. pl.Name .. " oyuncusuna ışınlandın!", 2)
                    else
                        Notify("❌ Oyuncu şu an mevcut değil!", 2)
                    end
                end)

                oy = oy + 78
            end
        end
    end

    BuildList()
    search:GetPropertyChangedSignal("Text"):Connect(function() BuildList(search.Text) end)
    Players.PlayerAdded:Connect(function() BuildList(search.Text) end)
    Players.PlayerRemoving:Connect(function() BuildList(search.Text) end)

    -- Click TP
    local ctpEnabled = false
    MakeToggle(T, "🖱️ Click TP (Tıklayarak Işın)", 342, function(v)
        ctpEnabled = v
        Notify(v and "🖱️ Haritaya dokunarak ışınlan!" or "🖱️ Click TP kapatıldı", 2)
    end)

    Mouse.Button1Down:Connect(function()
        if ctpEnabled then
            local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.CFrame = CFrame.new(Mouse.Hit.Position + Vector3.new(0,3,0))
                Notify("📍 Işınlandın!", 1)
            end
        end
    end)
end

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 👁️ TAB 3 - GÖRSEL
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
do
    local T = tabFrames[3]
    local y = 8

    SectionHeader(T, "👁️ ESP & HEDEFLEME", y) y = y + 38

    MakeToggle(T, "👁️ ESP (Kedi Gözü)", y, function(v)
        Settings.ESPEnabled = v
        if not v then
            for _, e in pairs(States.ESP) do
                pcall(function()
                    if e[1] then e[1]:Destroy() end
                    if e[2] then e[2]:Destroy() end
                    if e[3] then e[3]:Disconnect() end
                end)
            end
            States.ESP = {}
        end
        Notify(v and "👁️ ESP açıldı!" or "👁️ ESP kapatıldı", 2)
    end) y = y + 70

    MakeToggle(T, "🎯 Aimbot (Otomatik Nişan)", y, function(v)
        Settings.AimbotEnabled = v
        Notify(v and "🎯 Aimbot açıldı!" or "🎯 Aimbot kapatıldı", 2)
    end) y = y + 70

    MakeSlider(T, "🎯 Aimbot FOV", 50, 600, 100, y, function(v) Settings.AimbotFOV = v end) y = y + 92
    MakeSlider(T, "📷 Kamera FOV", 60, 130, 70, y, function(v) workspace.CurrentCamera.FieldOfView = v end) y = y + 92
    MakeSlider(T, "🎯 Hitbox Genişlik", 1, 25, 1, y, function(v)
        Settings.HitboxExpander = v
        for _, pl in ipairs(Players:GetPlayers()) do
            if pl ~= LocalPlayer and pl.Character then
                local hrp = pl.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    hrp.Size        = Vector3.new(v, v, v)
                    hrp.Transparency = 0.8
                    hrp.CanCollide  = false
                end
            end
        end
    end) y = y + 92

    SectionHeader(T, "🌟 AYDINLATMA & ORTAM", y) y = y + 38

    MakeButton(T, "💡 Fullbright", {x=10, y=y}, function()
        Lighting.Brightness      = 2
        Lighting.ClockTime       = 14
        Lighting.FogEnd          = 1e5
        Lighting.GlobalShadows   = false
        Lighting.OutdoorAmbient  = Color3.fromRGB(128,128,128)
        Notify("💡 Fullbright açıldı!", 2)
    end)
    MakeButton(T, "🌫️ Sisi Kaldır", {x=235, y=y}, function()
        Lighting.FogEnd = 1e5
        for _, v in ipairs(Lighting:GetDescendants()) do
            if v:IsA("Atmosphere") then v.Density = 0 end
        end
        Notify("🌫️ Sis kaldırıldı!", 2)
    end) y = y + 70

    MakeButton(T, "☀️ Gündüz", {x=10, y=y}, function()
        Lighting.ClockTime = 14
        Notify("☀️ Gündüz!", 1)
    end)
    MakeButton(T, "🌙 Gece", {x=235, y=y}, function()
        Lighting.ClockTime = 0
        Notify("🌙 Gece!", 1)
    end) y = y + 70

    MakeButton(T, "🌅 Gün Batımı", {x=10, y=y}, function()
        Lighting.ClockTime = 19
        Notify("🌅 Gün batımı!", 1)
    end)
    MakeButton(T, "🌄 Gün Doğumu", {x=235, y=y}, function()
        Lighting.ClockTime = 6
        Notify("🌄 Gün doğumu!", 1)
    end) y = y + 70
end

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- ⚡ TAB 4 - EKSTRA
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
do
    local T = tabFrames[4]
    local y = 8

    SectionHeader(T, "⏰ OTOMATİK ÖZELLİKLER", y) y = y + 38

    MakeToggle(T, "⏰ Anti-AFK", y, function(v) Settings.AntiAFKEnabled = v
        Notify(v and "⏰ Anti-AFK açıldı!" or "⏰ Anti-AFK kapatıldı", 2)
    end) y = y + 70
    MakeToggle(T, "🏃 Auto Sprint", y, function(v) Settings.AutoSprintEnabled = v
        Notify(v and "🏃 Auto Sprint açıldı!" or "🏃 Auto Sprint kapatıldı", 2)
    end) y = y + 70
    MakeToggle(T, "🌀 Spin Bot", y, function(v) Settings.SpinBotEnabled = v
        Notify(v and "🌀 Spin Bot açıldı!" or "🌀 Spin Bot kapatıldı", 2)
    end) y = y + 70
    MakeSlider(T, "🌀 Spin Hızı", 1, 60, 10, y, function(v) Settings.SpinSpeed = v end) y = y + 92

    SectionHeader(T, "🏗️ DÜNYA ARAÇLARI", y) y = y + 38

    MakeButton(T, "🟦 Platform Oluştur", {x=10, y=y}, function()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local p = Instance.new("Part")
            p.Size = Vector3.new(12,1,12)
            p.Position = hrp.Position - Vector3.new(0,3,0)
            p.Anchored = true
            p.BrickColor = BrickColor.new("Hot pink")
            p.Material = Enum.Material.Neon
            p.Parent = workspace
            task.delay(12, function() p:Destroy() end)
            Notify("🟦 Pembe platform oluşturuldu! (12sn)", 2)
        end
    end)
    MakeButton(T, "🚧 Engelleri Kaldır", {x=235, y=y}, function()
        for _, v in ipairs(workspace:GetDescendants()) do
            if v:IsA("Part") and (v.Name:lower():find("barrier") or v.Name:lower():find("kill")) then
                v:Destroy()
            end
        end
        Notify("🚧 Engeller kaldırıldı!", 2)
    end) y = y + 70

    MakeButton(T, "👻 İsim Etiketini Gizle", {x=10, y=y}, function()
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Head") then
            for _, v in ipairs(LocalPlayer.Character.Head:GetChildren()) do
                if v:IsA("BillboardGui") then v:Destroy() end
            end
            Notify("👻 İsim etiketi gizlendi!", 2)
        end
    end)
    local fcam = false
    MakeButton(T, "📹 FreeCam", {x=235, y=y}, function()
        fcam = not fcam
        workspace.CurrentCamera.CameraSubject = fcam and nil or (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid"))
        Notify(fcam and "📹 FreeCam açıldı!" or "📹 FreeCam kapatıldı", 2)
    end) y = y + 70

    MakeButton(T, "⚡ FPS Boost", {x=10, y=y}, function()
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        for _, o in ipairs(workspace:GetDescendants()) do
            if o:IsA("ParticleEmitter") or o:IsA("Trail") or o:IsA("Smoke") or o:IsA("Fire") or o:IsA("Sparkles") then
                o.Enabled = false
            end
        end
        Notify("⚡ FPS Boost uygulandı!", 2)
    end)
    MakeButton(T, "💾 Ekranı Dondur", {x=235, y=y}, function()
        -- Kısa dondurma efekti
        local cam = workspace.CurrentCamera
        local cf  = cam.CFrame
        task.spawn(function()
            for _ = 1, 30 do
                cam.CFrame = cf
                task.wait()
            end
        end)
        Notify("❄️ Ekran 1 saniye donduruldu!", 2)
    end) y = y + 70
end

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 🎯 TAB 5 - EXPLOIT
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
do
    local T = tabFrames[5]
    local y = 8

    SectionHeader(T, "🔄 TAKİP & OTOMASYON", y) y = y + 38

    -- Follow player input
    local fpInput = MakeInput(T, "Takip edilecek oyuncu adı...", y, 52) y = y + 60
    fpInput:GetPropertyChangedSignal("Text"):Connect(function()
        Settings.FollowPlayer = fpInput.Text
    end)

    MakeToggle(T, "🔄 Oyuncu Takip Et", y, function(v)
        Settings.FollowPlayerEnabled = v
        Notify(v and "🔄 Takip başladı! Oyuncu adı gir!" or "🔄 Takip durdu", 2)
    end) y = y + 70
    MakeSlider(T, "📏 Takip Mesafesi", 1, 25, 5, y, function(v) Settings.FollowDistance = v end) y = y + 92

    SectionHeader(T, "🖱️ AUTO CLICKER & TP", y) y = y + 38

    MakeToggle(T, "🖱️ Auto Clicker", y, function(v) Settings.AutoClickerEnabled = v
        Notify(v and "🖱️ Auto Clicker açıldı!" or "🖱️ Auto Clicker kapatıldı", 2)
    end) y = y + 70
    MakeSlider(T, "⚡ Click Hızı (ms)", 10, 1000, 100, y, function(v) Settings.AutoClickerSpeed = v end) y = y + 92

    MakeToggle(T, "⚡ Blink TP (W Tuşu)", y, function(v) Settings.BlinkTPEnabled = v
        Notify(v and "⚡ Blink TP açıldı! W tuşuna bas!" or "⚡ Blink TP kapatıldı", 2)
    end) y = y + 70
    MakeSlider(T, "⚡ Blink Mesafe", 1, 30, 5, y, function(v) Settings.BlinkSpeed = v end) y = y + 92

    SectionHeader(T, "💬 CHAT & DİĞER", y) y = y + 38

    MakeToggle(T, "💬 Chat Spam", y, function(v) Settings.ChatSpamEnabled = v
        Notify(v and "💬 Chat Spam açıldı!" or "💬 Chat Spam kapatıldı", 2)
    end) y = y + 70

    MakeButton(T, "📋 Koordinat Kopyala", {x=10, y=y}, function()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local p = hrp.Position
            local txt = string.format("%.2f, %.2f, %.2f", p.X, p.Y, p.Z)
            if setclipboard then setclipboard(txt) end
            Notify("📋 Kopyalandı: " .. txt, 3)
        end
    end)
    MakeButton(T, "🌍 Tüm Oyunculara TP", {x=235, y=y}, function()
        -- Oyuncuları sırayla ziyaret et
        task.spawn(function()
            local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if not hrp then return end
            for _, pl in ipairs(Players:GetPlayers()) do
                if pl ~= LocalPlayer and pl.Character and pl.Character:FindFirstChild("HumanoidRootPart") then
                    hrp.CFrame = pl.Character.HumanoidRootPart.CFrame
                    task.wait(0.5)
                end
            end
            Notify("🌍 Tüm oyuncular ziyaret edildi!", 2)
        end)
    end) y = y + 70
end

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- ✨ TAB 6 - EFEKT (DİĞER OYUNCULARA GÖZÜKÜR)
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
do
    local T = tabFrames[6]
    local y = 8

    SectionHeader(T, "🌈 KARAKTER EFEKTLERİ (HERKES GÖRÜR!)", y) y = y + 38

    MakeToggle(T, "🌈 Rainbow Mode", y, function(v)
        Settings.RainbowMode = v
        Notify(v and "🌈 Rainbow mod açıldı! Herkes görüyor!" or "🌈 Rainbow mod kapatıldı", 2)
    end) y = y + 70

    MakeToggle(T, "✨ Trail (Hareket İzi)", y, function(v)
        Settings.TrailEnabled = v
        if not v and States.CurrentTrail then
            States.CurrentTrail:Destroy()
            States.CurrentTrail = nil
        end
        Notify(v and "✨ Trail açıldı! Herkes görüyor!" or "✨ Trail kapatıldı", 2)
    end) y = y + 70

    MakeToggle(T, "💫 Glow (Karakter Parıltısı)", y, function(v)
        Settings.GlowEnabled = v
        if not v then
            States.CurrentGlow = false
            if LocalPlayer.Character then
                for _, p in ipairs(LocalPlayer.Character:GetDescendants()) do
                    if p:IsA("PointLight") then p:Destroy() end
                end
            end
        end
        Notify(v and "💫 Glow açıldı! Herkes görüyor!" or "💫 Glow kapatıldı", 2)
    end) y = y + 70

    MakeToggle(T, "🛡️ Force Field", y, function(v)
        Settings.ForceFieldEnabled = v
        if LocalPlayer.Character then
            if v then
                local ff = Instance.new("ForceField")
                ff.Parent = LocalPlayer.Character
            else
                for _, c in ipairs(LocalPlayer.Character:GetChildren()) do
                    if c:IsA("ForceField") then c:Destroy() end
                end
            end
        end
        Notify(v and "🛡️ Force Field açıldı! Herkes görüyor!" or "🛡️ Force Field kapatıldı", 2)
    end) y = y + 70

    MakeSlider(T, "👤 Avatar Boyutu", 1, 12, 1, y, function(v)
        Settings.AvatarSize = v
        if LocalPlayer.Character then
            local h = LocalPlayer.Character:FindFirstChild("Humanoid")
            if h then h.BodyDepthScale.Value  = v
                       h.BodyHeightScale.Value = v
                       h.BodyWidthScale.Value  = v
                       h.HeadScale.Value       = v end
        end
        Notify("👤 Boyut: " .. v .. "x - Herkes görüyor!", 1)
    end) y = y + 92

    MakeSlider(T, "👻 Şeffaflık (%)", 0, 10, 0, y, function(v)
        Settings.CharacterTransparency = v/10
        if LocalPlayer.Character then
            for _, p in ipairs(LocalPlayer.Character:GetDescendants()) do
                if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
                    p.Transparency = v/10
                end
            end
        end
        Notify("👻 Şeffaflık: " .. v*10 .. "%", 1)
    end) y = y + 92

    SectionHeader(T, "🔥 PARTİKEL EFEKTLERİ", y) y = y + 38

    MakeButton(T, "🔥 Ateş Efekti", {x=10, y=y}, function()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local f = Instance.new("Fire") f.Size = 6; f.Heat = 12; f.Parent = hrp
            table.insert(States.CurrentParticles, f)
            Notify("🔥 Ateş açıldı! Herkes görüyor!", 2)
        end
    end)
    MakeButton(T, "⚡ Elektrik", {x=235, y=y}, function()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local s = Instance.new("Sparkles"); s.Parent = hrp
            table.insert(States.CurrentParticles, s)
            Notify("⚡ Elektrik açıldı! Herkes görüyor!", 2)
        end
    end) y = y + 70

    MakeButton(T, "💨 Duman", {x=10, y=y}, function()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local sm = Instance.new("Smoke") sm.Size = 5; sm.Opacity = 0.5; sm.Parent = hrp
            table.insert(States.CurrentParticles, sm)
            Notify("💨 Duman açıldı! Herkes görüyor!", 2)
        end
    end)
    MakeButton(T, "🧹 Hepsini Temizle", {x=235, y=y}, function()
        for _, p in ipairs(States.CurrentParticles) do pcall(function() p:Destroy() end) end
        States.CurrentParticles = {}
        Notify("🧹 Tüm efektler temizlendi!", 2)
    end) y = y + 70
end

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 🌸 TAB 7 - KARAKTER (YENİ! DİĞER OYUNCULARA GÖZÜKÜR)
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
do
    local T = tabFrames[7]
    local y = 8

    SectionHeader(T, "🌸 OVERHEAD EFEKTLER (HERKES GÖRÜR!)", y) y = y + 38

    MakeToggle(T, "🌸 Baş Üstü Yazı (Billboard)", y, function(v)
        Settings.BillboardEnabled = v
        if v then
            local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Head")
            if hrp then
                if States.CurrentBillboard then States.CurrentBillboard:Destroy() end
                local bg = Instance.new("BillboardGui")
                bg.Size        = UDim2.new(0,200,0,60)
                bg.StudsOffset = Vector3.new(0,2.5,0)
                bg.AlwaysOnTop = false
                bg.Parent      = hrp
                local lbl = Instance.new("TextLabel")
                lbl.Size             = UDim2.new(1,0,1,0)
                lbl.BackgroundColor3 = Theme.DarkCard
                lbl.BackgroundTransparency = 0.3
                lbl.Text             = Settings.BillboardText
                lbl.TextColor3       = Theme.Primary
                lbl.TextSize         = 18
                lbl.Font             = Enum.Font.GothamBold
                lbl.TextStrokeTransparency = 0.5
                lbl.TextStrokeColor3 = Theme.Accent
                lbl.Parent           = bg
                Corner(lbl, 10)
                States.CurrentBillboard = bg
                Notify("🌸 Billboard açıldı! Herkes görüyor!", 2)
            end
        else
            if States.CurrentBillboard then
                States.CurrentBillboard:Destroy()
                States.CurrentBillboard = nil
            end
            Notify("🌸 Billboard kapatıldı", 2)
        end
    end) y = y + 70

    local billInput = MakeInput(T, "Baş üstü yazın... (emoji destekli) 🌸", y, 52) y = y + 60
    billInput.Text = Settings.BillboardText
    billInput:GetPropertyChangedSignal("Text"):Connect(function()
        Settings.BillboardText = billInput.Text
        if States.CurrentBillboard then
            local lbl = States.CurrentBillboard:FindFirstChildOfClass("TextLabel")
            if lbl then lbl.Text = billInput.Text end
        end
    end)

    MakeToggle(T, "🕊️ Kanat Efekti (Wings)", y, function(v)
        Settings.WingsEnabled = v
        if v then
            local char = LocalPlayer.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                if States.CurrentWings then States.CurrentWings:Destroy() end
                local wBase = Instance.new("Model")
                wBase.Name = "KediWings"

                local function mkWing(side)
                    local wing = Instance.new("Part")
                    wing.Size          = Vector3.new(0.2, 2.5, 4)
                    wing.CFrame        = char.HumanoidRootPart.CFrame * CFrame.new(side*2, 0.5, 0) * CFrame.Angles(0, 0, math.rad(side * -30))
                    wing.BrickColor    = BrickColor.new("Hot pink")
                    wing.Material      = Enum.Material.Neon
                    wing.Transparency  = 0.3
                    wing.CanCollide    = false
                    wing.Anchored      = false
                    wing.Parent        = wBase

                    local weld = Instance.new("WeldConstraint")
                    weld.Part0 = char.HumanoidRootPart
                    weld.Part1 = wing
                    weld.Parent = wing
                    return wing
                end
                mkWing(1); mkWing(-1)
                wBase.Parent         = workspace
                States.CurrentWings  = wBase
                Notify("🕊️ Kanatlar açıldı! Herkes görüyor!", 2)
            end
        else
            if States.CurrentWings then States.CurrentWings:Destroy(); States.CurrentWings = nil end
            Notify("🕊️ Kanatlar kapatıldı", 2)
        end
    end) y = y + 70

    MakeToggle(T, "👑 Halo (Melek Tacı)", y, function(v)
        Settings.HaloEnabled = v
        if v then
            local head = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Head")
            if head then
                if States.CurrentHalo then States.CurrentHalo:Destroy() end
                local halo = Instance.new("Part")
                halo.Size         = Vector3.new(2.2, 0.25, 2.2)
                halo.BrickColor   = BrickColor.new("Bright yellow")
                halo.Material     = Enum.Material.Neon
                halo.Transparency = 0.3
                halo.CanCollide   = false
                halo.Anchored     = false

                local cyl = Instance.new("CylinderMesh")
                cyl.Scale  = Vector3.new(1, 0.15, 1)
                cyl.Parent = halo

                halo.Parent = workspace
                local weld = Instance.new("WeldConstraint")
                weld.Part0 = head; weld.Part1 = halo
                weld.Parent = halo
                halo.CFrame = head.CFrame * CFrame.new(0, 1.6, 0)

                States.CurrentHalo = halo
                Notify("👑 Halo açıldı! Herkes görüyor!", 2)
            end
        else
            if States.CurrentHalo then States.CurrentHalo:Destroy(); States.CurrentHalo = nil end
            Notify("👑 Halo kapatıldı", 2)
        end
    end) y = y + 70

    MakeToggle(T, "🌀 Zemin Aura (Halka Efekti)", y, function(v)
        Settings.AuraEnabled = v
        if v then
            local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                if States.CurrentAura then States.CurrentAura:Destroy() end
                local aura = Instance.new("Part")
                aura.Size         = Vector3.new(8, 0.1, 8)
                aura.BrickColor   = BrickColor.new("Hot pink")
                aura.Material     = Enum.Material.Neon
                aura.Transparency = 0.4
                aura.CanCollide   = false
                aura.Anchored     = false
                aura.Shape        = Enum.PartType.Cylinder
                aura.Parent       = workspace

                local weld = Instance.new("WeldConstraint")
                weld.Part0 = hrp; weld.Part1 = aura
                weld.Parent = aura
                aura.CFrame = hrp.CFrame * CFrame.new(0,-3,0) * CFrame.Angles(0,0,math.rad(90))

                States.CurrentAura = aura
                Notify("🌀 Aura açıldı! Herkes görüyor!", 2)
            end
        else
            if States.CurrentAura then States.CurrentAura:Destroy(); States.CurrentAura = nil end
            Notify("🌀 Aura kapatıldı", 2)
        end
    end) y = y + 70

    SectionHeader(T, "🎨 VÜCUT RENK & GÖRÜNÜM", y) y = y + 38

    MakeToggle(T, "🩷 Pembe Vücut Rengi", y, function(v)
        Settings.BodyColorEnabled = v
        if LocalPlayer.Character then
            local col = v and BrickColor.new("Hot pink") or BrickColor.new("Light orange")
            for _, p in ipairs(LocalPlayer.Character:GetDescendants()) do
                if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
                    p.BrickColor = col
                end
            end
        end
        Notify(v and "🩷 Pembe vücut açıldı! Herkes görüyor!" or "🩷 Vücut rengi sıfırlandı", 2)
    end) y = y + 70

    MakeToggle(T, "🖤 Shadow Man (Karanlık Mod)", y, function(v)
        Settings.ShadowManEnabled = v
        if LocalPlayer.Character then
            local col = v and BrickColor.new("Really black") or BrickColor.new("Light orange")
            for _, p in ipairs(LocalPlayer.Character:GetDescendants()) do
                if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
                    p.BrickColor = col
                end
            end
        end
        Notify(v and "🖤 Shadow Man açıldı! Herkes görüyor!" or "🖤 Normal renge dönüldü", 2)
    end) y = y + 70

    MakeToggle(T, "💎 Neon Mode (Işıl Işıl)", y, function(v)
        Settings.NeonMode = v
        if LocalPlayer.Character then
            for _, p in ipairs(LocalPlayer.Character:GetDescendants()) do
                if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
                    p.Material = v and Enum.Material.Neon or Enum.Material.SmoothPlastic
                    if v then p.BrickColor = BrickColor.new("Hot pink") end
                end
            end
        end
        Notify(v and "💎 Neon Mode açıldı! Herkes görüyor!" or "💎 Neon Mode kapatıldı", 2)
    end) y = y + 70

    MakeSlider(T, "🧑 Kafa Boyutu", 1, 8, 1, y, function(v)
        Settings.HeadSizeMultiplier = v
        local char = LocalPlayer.Character
        if char then
            local h = char:FindFirstChild("Humanoid")
            if h then h.HeadScale.Value = v end
        end
        Notify("🧑 Kafa boyutu: " .. v .. "x - Herkes görüyor!", 1)
    end) y = y + 92
end

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 📍 TAB 8 - WAYPOINT
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
do
    local T = tabFrames[8]

    local wlist = Make("ScrollingFrame", {
        Size                 = UDim2.new(1,-18,0,270),
        Position             = UDim2.new(0,9,0,8),
        BackgroundColor3     = Theme.DarkCard,
        BorderSizePixel      = 0,
        ScrollBarThickness   = 8,
        ScrollBarImageColor3 = Theme.Primary,
        CanvasSize           = UDim2.new(0,0,0,0),
        AutomaticCanvasSize  = Enum.AutomaticSize.Y,
        Parent               = T,
    })
    Corner(wlist, 12)
    Stroke(wlist, Theme.MidCard, 1)

    local function BuildWP()
        wlist:ClearAllChildren()
        local oy = 5
        if #States.Waypoints == 0 then
            Make("TextLabel", {
                Size             = UDim2.new(1,-16,0,50),
                Position         = UDim2.new(0,8,0,8),
                BackgroundTransparency = 1,
                Text             = "📍 Henüz waypoint yok. Aşağıdan ekle!",
                TextColor3       = Theme.Gray,
                TextSize         = 15,
                Font             = Enum.Font.Gotham,
                TextWrapped      = true,
                Parent           = wlist,
            })
            return
        end
        for i, wp in ipairs(States.Waypoints) do
            local row = Make("Frame", {
                Size             = UDim2.new(1,-8,0,72),
                Position         = UDim2.new(0,4,0,oy),
                BackgroundColor3 = Theme.MidCard,
                BorderSizePixel  = 0,
                Parent           = wlist,
            })
            Corner(row, 12)

            Make("TextLabel", {
                Size             = UDim2.new(1,-216,1,0),
                Position         = UDim2.new(0,10,0,0),
                BackgroundTransparency = 1,
                Text             = "📍 " .. wp.name,
                TextColor3       = Theme.White,
                TextSize         = 16,
                Font             = Enum.Font.GothamBold,
                TextXAlignment   = Enum.TextXAlignment.Left,
                TextWrapped      = true,
                Parent           = row,
            })

            local goBtn = Make("TextButton", {
                Size             = UDim2.new(0,95,0,52),
                Position         = UDim2.new(1,-205,0,10),
                BackgroundColor3 = Theme.Primary,
                Text             = "🚀 Git",
                TextColor3       = Theme.White,
                TextSize         = 16,
                Font             = Enum.Font.GothamBold,
                BorderSizePixel  = 0,
                Parent           = row,
            })
            Corner(goBtn, 12)

            local delBtn = Make("TextButton", {
                Size             = UDim2.new(0,95,0,52),
                Position         = UDim2.new(1,-105,0,10),
                BackgroundColor3 = Theme.Red,
                Text             = "🗑️ Sil",
                TextColor3       = Theme.White,
                TextSize         = 16,
                Font             = Enum.Font.GothamBold,
                BorderSizePixel  = 0,
                Parent           = row,
            })
            Corner(delBtn, 12)

            goBtn.MouseButton1Click:Connect(function()
                Pulse(goBtn)
                local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    hrp.CFrame = CFrame.new(wp.position)
                    Notify("🚀 " .. wp.name .. " konumuna ışınlandın!", 2)
                end
            end)

            local idx = i
            delBtn.MouseButton1Click:Connect(function()
                Pulse(delBtn)
                table.remove(States.Waypoints, idx)
                BuildWP()
                Notify("🗑️ Waypoint silindi!", 2)
            end)

            oy = oy + 78
        end
    end

    BuildWP()

    MakeButton(T, "💾 Konumu Kaydet", {x=9, y=288}, function()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local pos = hrp.Position
            table.insert(States.Waypoints, {name="Waypoint "..#States.Waypoints+1, position=pos})
            BuildWP()
            Notify("💾 Waypoint kaydedildi!", 2)
        end
    end)
    MakeButton(T, "🗑️ Hepsini Temizle", {x=234, y=288}, function()
        States.Waypoints = {}
        BuildWP()
        Notify("🗑️ Tüm waypoint'ler silindi!", 2)
    end)
end

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 💻 TAB 9 - EXECUTOR (TAMAMEN YENİ!)
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
do
    local T = tabFrames[9]

    -- Üst panel - kod editörü
    SectionHeader(T, "💻 LUA KOD ÇALIŞTIRICI", 8)

    -- Kod girişi (büyük multiline textbox)
    local codeBox = Make("TextBox", {
        Size             = UDim2.new(1,-18,0,170),
        Position         = UDim2.new(0,9,0,46),
        BackgroundColor3 = Theme.Background,
        Text             = "-- 🌸 Kedi GUI Executor\n-- Buraya Lua kodunuzu yazın\nprint('🐱 Merhaba Dünya!')",
        TextColor3       = Theme.Teal,
        PlaceholderColor3 = Theme.Gray,
        TextSize         = 14,
        Font             = Enum.Font.Code,
        MultiLine        = true,
        ClearTextOnFocus = false,
        BorderSizePixel  = 0,
        TextXAlignment   = Enum.TextXAlignment.Left,
        TextYAlignment   = Enum.TextYAlignment.Top,
        Parent           = T,
    })
    Corner(codeBox, 12)
    Stroke(codeBox, Theme.Primary, 2)
    local cbPad = Make("UIPadding", {
        PaddingLeft = UDim.new(0,10), PaddingTop = UDim.new(0,8),
        Parent = codeBox,
    })

    -- Butonlar satırı
    local runBtn = Make("TextButton", {
        Size             = UDim2.new(0,130,0,52),
        Position         = UDim2.new(0,9,0,226),
        BackgroundColor3 = Theme.Green,
        Text             = "▶ ÇALIŞTIR",
        TextColor3       = Theme.Background,
        TextSize         = 18,
        Font             = Enum.Font.GothamBold,
        BorderSizePixel  = 0,
        Parent           = T,
    })
    Corner(runBtn, 12)
    Stroke(runBtn, Color3.fromRGB(80,220,140), 2)

    local clrBtn = Make("TextButton", {
        Size             = UDim2.new(0,110,0,52),
        Position         = UDim2.new(0,149,0,226),
        BackgroundColor3 = Theme.Red,
        Text             = "🗑 Temizle",
        TextColor3       = Theme.White,
        TextSize         = 16,
        Font             = Enum.Font.GothamBold,
        BorderSizePixel  = 0,
        Parent           = T,
    })
    Corner(clrBtn, 12)

    local clsBtn = Make("TextButton", {
        Size             = UDim2.new(0,150,0,52),
        Position         = UDim2.new(0,269,0,226),
        BackgroundColor3 = Theme.MidCard,
        Text             = "🧹 Console Temizle",
        TextColor3       = Theme.White,
        TextSize         = 14,
        Font             = Enum.Font.GothamBold,
        BorderSizePixel  = 0,
        Parent           = T,
    })
    Corner(clsBtn, 12)
    Stroke(clsBtn, Theme.MidCard, 1)

    -- Hızlı scriptler
    local qBtn1 = Make("TextButton", {
        Size             = UDim2.new(0,210,0,44),
        Position         = UDim2.new(0,9,0,288),
        BackgroundColor3 = Theme.DarkCard,
        Text             = "📜 Hızlı: WalkSpeed 100",
        TextColor3       = Theme.Secondary,
        TextSize         = 14,
        Font             = Enum.Font.GothamBold,
        BorderSizePixel  = 0,
        Parent           = T,
    })
    Corner(qBtn1, 10)
    Stroke(qBtn1, Theme.MidCard, 1)
    qBtn1.MouseButton1Click:Connect(function()
        codeBox.Text = "game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 100"
    end)

    local qBtn2 = Make("TextButton", {
        Size             = UDim2.new(0,210,0,44),
        Position         = UDim2.new(0,229,0,288),
        BackgroundColor3 = Theme.DarkCard,
        Text             = "📜 Hızlı: JumpPower 150",
        TextColor3       = Theme.Secondary,
        TextSize         = 14,
        Font             = Enum.Font.GothamBold,
        BorderSizePixel  = 0,
        Parent           = T,
    })
    Corner(qBtn2, 10)
    Stroke(qBtn2, Theme.MidCard, 1)
    qBtn2.MouseButton1Click:Connect(function()
        codeBox.Text = "game.Players.LocalPlayer.Character.Humanoid.JumpPower = 150"
    end)

    -- ─── CONSOLE ÇIKTI ALANI ───
    SectionHeader(T, "📟 CONSOLE ÇIKTISI", 342)

    local consoleScroll = Make("ScrollingFrame", {
        Size                 = UDim2.new(1,-18,0,160),
        Position             = UDim2.new(0,9,0,380),
        BackgroundColor3     = Theme.Background,
        BorderSizePixel      = 0,
        ScrollBarThickness   = 8,
        ScrollBarImageColor3 = Theme.Primary,
        CanvasSize           = UDim2.new(0,0,0,0),
        AutomaticCanvasSize  = Enum.AutomaticSize.Y,
        Parent               = T,
    })
    Corner(consoleScroll, 12)
    Stroke(consoleScroll, Theme.MidCard, 2)

    local consoleContent = Make("Frame", {
        Size             = UDim2.new(1,-8,1,0),
        Position         = UDim2.new(0,4,0,0),
        BackgroundTransparency = 1,
        Parent           = consoleScroll,
    })
    local listLayout = Make("UIListLayout", {
        Padding          = UDim.new(0,2),
        SortOrder        = Enum.SortOrder.LayoutOrder,
        Parent           = consoleContent,
    })

    local lineCount = 0

    local function AddConsoleLine(text, lineType)
        lineCount = lineCount + 1
        local col = Theme.White
        local prefix = ">> "
        if lineType == "error"  then col = Theme.Red;    prefix = "❌ " end
        if lineType == "warn"   then col = Theme.Gold;   prefix = "⚠️ " end
        if lineType == "print"  then col = Theme.Teal;   prefix = "🖨 " end
        if lineType == "success"then col = Theme.Green;  prefix = "✅ " end
        if lineType == "system" then col = Theme.Secondary; prefix = "🌸 " end

        local line = Make("TextLabel", {
            Size             = UDim2.new(1,0,0,22),
            BackgroundTransparency = lineCount % 2 == 0 and 1 or 0.92,
            BackgroundColor3 = Theme.DarkCard,
            Text             = prefix .. tostring(text),
            TextColor3       = col,
            TextSize         = 13,
            Font             = Enum.Font.Code,
            TextXAlignment   = Enum.TextXAlignment.Left,
            TextWrapped      = true,
            BorderSizePixel  = 0,
            LayoutOrder      = lineCount,
            Parent           = consoleContent,
        })
        local lp = Make("UIPadding", {PaddingLeft=UDim.new(0,6), Parent=line})

        -- Otomatik scroll alta
        task.wait()
        consoleScroll.CanvasPosition = Vector2.new(0, consoleScroll.AbsoluteCanvasSize.Y)

        table.insert(States.ConsoleLines, line)
        -- Maksimum 200 satır
        if #States.ConsoleLines > 200 then
            States.ConsoleLines[1]:Destroy()
            table.remove(States.ConsoleLines, 1)
        end
    end

    -- print, warn, error yönlendirme
    local origPrint = print
    local origWarn  = warn
    local origError = error

    print = function(...)
        local parts = {}
        for _, v in ipairs({...}) do table.insert(parts, tostring(v)) end
        local msg = table.concat(parts, "\t")
        origPrint(...)
        pcall(AddConsoleLine, msg, "print")
    end

    warn = function(...)
        local parts = {}
        for _, v in ipairs({...}) do table.insert(parts, tostring(v)) end
        local msg = table.concat(parts, "\t")
        origWarn(...)
        pcall(AddConsoleLine, msg, "warn")
    end

    -- Buton işlemleri
    runBtn.MouseButton1Click:Connect(function()
        Pulse(runBtn)
        local code = codeBox.Text
        if code == "" then return end

        AddConsoleLine("Kod çalıştırılıyor...", "system")

        local fn, compErr = loadstring(code)
        if fn then
            local ok, runErr = pcall(fn)
            if ok then
                AddConsoleLine("Kod başarıyla çalıştı!", "success")
            else
                AddConsoleLine(tostring(runErr), "error")
            end
        else
            AddConsoleLine("Sözdizimi Hatası: " .. tostring(compErr), "error")
        end
    end)

    clrBtn.MouseButton1Click:Connect(function()
        Pulse(clrBtn)
        codeBox.Text = ""
    end)

    clsBtn.MouseButton1Click:Connect(function()
        Pulse(clsBtn)
        for _, l in ipairs(States.ConsoleLines) do
            pcall(function() l:Destroy() end)
        end
        States.ConsoleLines = {}
        lineCount = 0
        AddConsoleLine("Console temizlendi.", "system")
    end)

    -- Başlangıç mesajı
    AddConsoleLine("🌸 Kedi GUI v5.0 Executor hazır!", "system")
    AddConsoleLine("Lua kodunuzu yazıp ▶ ÇALIŞTIR butonuna basın.", "system")
    AddConsoleLine("print(), warn() çıktıları burada görünür.", "system")
end

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- ℹ️ TAB 10 - BİLGİ
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
do
    local T   = tabFrames[10]
    local card = Make("Frame", {
        Size             = UDim2.new(1,-18,1,-14),
        Position         = UDim2.new(0,9,0,7),
        BackgroundColor3 = Theme.DarkCard,
        BorderSizePixel  = 0,
        Parent           = T,
    })
    Corner(card, 14)
    Stroke(card, Theme.MidCard, 1)

    local function InfoLabel(txt, y)
        return Make("TextLabel", {
            Size             = UDim2.new(1,-20,0,30),
            Position         = UDim2.new(0,10,0,y),
            BackgroundTransparency = 1,
            Text             = txt,
            TextColor3       = Theme.White,
            TextSize         = 14,
            Font             = Enum.Font.Gotham,
            TextXAlignment   = Enum.TextXAlignment.Left,
            TextWrapped      = true,
            Parent           = card,
        })
    end

    local lbls = {}
    lbls.name   = InfoLabel("👤 Kullanıcı: " .. LocalPlayer.Name, 8)
    lbls.id     = InfoLabel("🆔 User ID: "  .. LocalPlayer.UserId, 42)
    lbls.age    = InfoLabel("📅 Hesap Yaşı: " .. LocalPlayer.AccountAge .. " gün", 76)
    lbls.ws     = InfoLabel("🏃 WalkSpeed: 0", 110)
    lbls.jp     = InfoLabel("🦘 JumpPower: 0", 144)
    lbls.hp     = InfoLabel("❤️ Can: 0/0", 178)
    lbls.game   = InfoLabel("🎮 Oyun: ...", 212)
    lbls.place  = InfoLabel("🏷️ Place ID: " .. game.PlaceId, 246)
    lbls.srv    = InfoLabel("🌐 Job ID: " .. game.JobId:sub(1,18).."...", 280)
    lbls.plrs   = InfoLabel("👥 Oyuncular: 0", 314)
    lbls.fps    = InfoLabel("📊 FPS: 0", 348)
    lbls.ping   = InfoLabel("📡 Ping: 0 ms", 382)
    lbls.pos    = InfoLabel("📍 Pozisyon: X:0 Y:0 Z:0", 416)

    pcall(function()
        lbls.game.Text = "🎮 Oyun: " .. MarketplaceService:GetProductInfo(game.PlaceId).Name
    end)

    task.spawn(function()
        while true do
            task.wait(0.5)
            local char = LocalPlayer.Character
            if char then
                local h = char:FindFirstChild("Humanoid")
                if h then
                    lbls.ws.Text = "🏃 WalkSpeed: " .. math.floor(h.WalkSpeed)
                    lbls.jp.Text = "🦘 JumpPower: " .. math.floor(h.JumpPower or h.JumpHeight or 50)
                    lbls.hp.Text = "❤️ Can: " .. math.floor(h.Health) .. "/" .. math.floor(h.MaxHealth)
                end
                local hrp = char:FindFirstChild("HumanoidRootPart")
                if hrp then
                    lbls.pos.Text = string.format("📍 X:%.1f Y:%.1f Z:%.1f", hrp.Position.X, hrp.Position.Y, hrp.Position.Z)
                end
            end
            local fps = math.floor(1 / RunService.RenderStepped:Wait())
            lbls.fps.Text  = "📊 FPS: " .. fps
            lbls.ping.Text = "📡 Ping: " .. math.floor(LocalPlayer:GetNetworkPing()*1000) .. " ms"
            lbls.plrs.Text = "👥 Oyuncular: " .. #Players:GetPlayers()
        end
    end)
end

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- ⚙️ TAB 11 - AYARLAR
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
do
    local T = tabFrames[11]
    local y = 8

    SectionHeader(T, "🎨 TEMA & GÖRÜNÜM", y) y = y + 38

    local themes = {
        {"🌸 Pembe Kedi",  Color3.fromRGB(255,105,180), Color3.fromRGB(255,20,147)},
        {"💙 Mavi Okyanus",Color3.fromRGB(100,180,255), Color3.fromRGB(50,130,255)},
        {"💜 Mor Büyü",    Color3.fromRGB(180,100,255), Color3.fromRGB(130,50,220)},
        {"💚 Nane Yeşili", Color3.fromRGB(100,220,160), Color3.fromRGB(50,180,120)},
        {"🧡 Turuncu Kedi",Color3.fromRGB(255,140,50),  Color3.fromRGB(255,80,20)},
        {"🤍 Beyaz Kar",   Color3.fromRGB(220,220,240), Color3.fromRGB(180,180,210)},
    }

    for idx, th in ipairs(themes) do
        local row = math.ceil(idx/2)
        local col = (idx-1)%2
        local btn = Make("TextButton", {
            Size             = UDim2.new(0,213,0,52),
            Position         = UDim2.new(0, 9 + col*224, 0, y + (row-1)*60),
            BackgroundColor3 = th[2],
            Text             = th[1],
            TextColor3       = Theme.White,
            TextSize         = 15,
            Font             = Enum.Font.GothamBold,
            BorderSizePixel  = 0,
            Parent           = T,
        })
        Corner(btn, 12)
        Stroke(btn, th[3], 2)
        btn.MouseButton1Click:Connect(function()
            Pulse(btn)
            Theme.Primary   = th[2]
            Theme.Accent    = th[3]
            Theme.Secondary = th[2]
            Notify(th[1] .. " teması uygulandı! 🎨", 2)
        end)
    end
    y = y + math.ceil(#themes/2)*60 + 10

    SectionHeader(T, "💾 VERİ YÖNETİMİ", y) y = y + 38

    MakeButton(T, "💾 Ayarları Kaydet", {x=9, y=y}, function()
        if writefile then
            local ok, err = pcall(function()
                writefile("KediGUI_v5.json", HttpService:JSONEncode({Settings=Settings, Waypoints=States.Waypoints}))
            end)
            Notify(ok and "💾 Ayarlar kaydedildi!" or "❌ Hata: "..tostring(err), 3)
        else
            Notify("❌ Executor dosya yazımını desteklemiyor!", 3)
        end
    end)

    MakeButton(T, "📂 Ayarları Yükle", {x=234, y=y}, function()
        if readfile and isfile and isfile("KediGUI_v5.json") then
            local ok, data = pcall(function()
                return HttpService:JSONDecode(readfile("KediGUI_v5.json"))
            end)
            if ok then
                Settings = data.Settings or Settings
                States.Waypoints = data.Waypoints or States.Waypoints
                Notify("📂 Ayarlar yüklendi!", 2)
            else
                Notify("❌ Dosya okunamadı!", 2)
            end
        else
            Notify("❌ Kayıtlı ayar bulunamadı!", 2)
        end
    end) y = y + 70

    -- Kredi
    local credit = Make("Frame", {
        Size             = UDim2.new(1,-18,0,130),
        Position         = UDim2.new(0,9,0,y+10),
        BackgroundColor3 = Theme.DarkCard,
        BorderSizePixel  = 0,
        Parent           = T,
    })
    Corner(credit, 14)
    Stroke(credit, Theme.Primary, 2)
    Grad(credit, Theme.DarkCard, Theme.Background, 135)

    Make("TextLabel", {
        Size             = UDim2.new(1,-20,1,0),
        Position         = UDim2.new(0,10,0,0),
        BackgroundTransparency = 1,
        Text             = "🌸 KEDİ GUI v5.0 PINK ULTIMATE\n\n"..
                           "📱 Tam Mobil Dokunmatik Uyumlu\n"..
                           "✨ Diğer Oyunculara Gözüken Efektler\n"..
                           "💻 Executor + Console Log\n"..
                           "🌸 Pembe Feminen Kedi Teması\n"..
                           "🚀 80+ Özellik - ULTIMATE EDİTİON",
        TextColor3       = Theme.Secondary,
        TextSize         = 13,
        Font             = Enum.Font.GothamBold,
        TextXAlignment   = Enum.TextXAlignment.Left,
        TextWrapped      = true,
        Parent           = credit,
    })
end

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 🔘 SABİT AÇ/KAPAT BUTONU (MOBİL)
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
local TogBtn = Make("TextButton", {
    Size             = UDim2.new(0,78,0,78),
    Position         = UDim2.new(1,-90,0,12),
    BackgroundColor3 = Theme.Primary,
    Text             = "🐱",
    TextSize         = 44,
    BorderSizePixel  = 0,
    Parent           = ScreenGui,
})
Corner(TogBtn, 39)
Stroke(TogBtn, Theme.Secondary, 3)
Grad(TogBtn, Theme.Accent, Theme.Primary, 135)

-- Pati sayacı animasyonu (dekoratif)
local rotAngle = 0
task.spawn(function()
    while true do
        task.wait(0.05)
        rotAngle = (rotAngle + 1) % 360
    end
end)

TogBtn.MouseButton1Click:Connect(function()
    Pulse(TogBtn)
    PawSpark(TogBtn)
    Main.Visible = not Main.Visible
    if Main.Visible then
        WinOpen(Main, 720, 520)
        Notify("🌸 Kedi GUI açıldı ~ kawaii!", 2)
    end
end)

-- F3 kısayolu
UserInputService.InputBegan:Connect(function(inp, gp)
    if not gp and inp.KeyCode == Enum.KeyCode.F3 then
        Main.Visible = not Main.Visible
        if Main.Visible then WinOpen(Main, 720, 520) end
    end
end)

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 🎯 MOBİL FLY JOYSTICK (SAĞ ALT)
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
local JoyFrame = Make("Frame", {
    Size             = UDim2.new(0,165,0,165),
    Position         = UDim2.new(1,-185,1,-185),
    BackgroundTransparency = 1,
    Visible          = false,
    Parent           = ScreenGui,
})

local JoyBase = Make("Frame", {
    Size             = UDim2.new(1,0,1,0),
    BackgroundColor3 = Theme.Background,
    BackgroundTransparency = 0.35,
    BorderSizePixel  = 0,
    Parent           = JoyFrame,
})
Corner(JoyBase, 82)
Stroke(JoyBase, Theme.Primary, 4)

local JoyKnob = Make("TextButton", {
    Size             = UDim2.new(0,72,0,72),
    Position         = UDim2.new(0.5,-36,0.5,-36),
    BackgroundColor3 = Theme.Primary,
    Text             = "🐾",
    TextSize         = 40,
    BorderSizePixel  = 0,
    Parent           = JoyBase,
})
Corner(JoyKnob, 36)
Stroke(JoyKnob, Theme.Secondary, 3)

-- Joystick girişi
JoyBase.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseButton1 then
        joystickActive = true
        if joystickConn then joystickConn:Disconnect() end
        joystickConn = inp.Changed:Connect(function()
            if inp.UserInputState == Enum.UserInputState.End then
                joystickActive   = false
                joystickDirection = Vector2.new(0,0)
                TweenService:Create(JoyKnob, TweenInfo.new(0.2, Enum.EasingStyle.Elastic), {
                    Position = UDim2.new(0.5,-36,0.5,-36)
                }):Play()
                if joystickConn then joystickConn:Disconnect(); joystickConn = nil end
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(inp)
    if joystickActive and (inp.UserInputType == Enum.UserInputType.Touch or inp.UserInputType == Enum.UserInputType.MouseMovement) then
        local center = JoyBase.AbsolutePosition + JoyBase.AbsoluteSize/2
        local delta  = Vector2.new(inp.Position.X - center.X, inp.Position.Y - center.Y)
        local dist   = math.min(delta.Magnitude, 52)
        if delta.Magnitude > 0 then
            local dir = delta.Unit
            joystickDirection = dir
            JoyKnob.Position = UDim2.new(0.5, dir.X*dist-36, 0.5, dir.Y*dist-36)
        end
    end
end)

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- ✈️ FLY SİSTEMİ (DÜZELTİLMİŞ)
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
local function StopFlying()
    JoyFrame.Visible = false
    if flyConnection then flyConnection:Disconnect(); flyConnection = nil end
    if flyBodyVelocity then flyBodyVelocity:Destroy(); flyBodyVelocity = nil end
    if flyBodyGyro     then flyBodyGyro:Destroy();     flyBodyGyro     = nil end
end

local function StartFlying()
    if flyConnection then return end
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    JoyFrame.Visible = true

    for _, o in ipairs(hrp:GetChildren()) do
        if o:IsA("BodyVelocity") or o:IsA("BodyGyro") then o:Destroy() end
    end

    flyBodyVelocity = Instance.new("BodyVelocity")
    flyBodyVelocity.MaxForce = Vector3.new(9e9,9e9,9e9)
    flyBodyVelocity.Velocity = Vector3.new(0,0,0)
    flyBodyVelocity.Parent   = hrp

    flyBodyGyro = Instance.new("BodyGyro")
    flyBodyGyro.MaxTorque = Vector3.new(9e9,9e9,9e9)
    flyBodyGyro.P = 9e4
    flyBodyGyro.Parent = hrp

    flyConnection = RunService.RenderStepped:Connect(function()
        if not States.Flying or not char or not char.Parent or not hrp or not hrp.Parent then
            StopFlying(); return
        end

        local cam = workspace.CurrentCamera
        local md  = Vector3.new(0,0,0)

        if UserInputService:IsKeyDown(Enum.KeyCode.W) then md = md + cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then md = md - cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then md = md - cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then md = md + cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space)     then md = md + Vector3.new(0,1,0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then md = md - Vector3.new(0,1,0) end

        if joystickDirection.Magnitude > 0.1 then
            md = md + cam.CFrame.LookVector  * (-joystickDirection.Y)
            md = md + cam.CFrame.RightVector * joystickDirection.X
        end

        if md.Magnitude > 0 then md = md.Unit end

        if flyBodyVelocity and flyBodyVelocity.Parent then
            flyBodyVelocity.Velocity = md * Settings.FlySpeed
        end
        if flyBodyGyro and flyBodyGyro.Parent then
            flyBodyGyro.CFrame = cam.CFrame
        end

        -- Pati izi efekti
        if math.random(10) == 1 and md.Magnitude > 0 then
            local paw = Instance.new("Part")
            paw.Size        = Vector3.new(0.4,0.1,0.4)
            paw.Position    = hrp.Position - Vector3.new(0,2.5,0)
            paw.Anchored    = true
            paw.CanCollide  = false
            paw.Color       = Theme.Primary
            paw.Material    = Enum.Material.Neon
            paw.Transparency = 0.4
            paw.Parent      = workspace
            task.delay(1.2, function() if paw and paw.Parent then paw:Destroy() end end)
        end
    end)
end

-- Fly durumu izleme
task.spawn(function()
    while true do
        task.wait(0.1)
        if States.Flying then
            if not flyConnection then StartFlying() end
        elseif flyConnection then
            StopFlying()
        end
    end
end)

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 🔁 DÖNGÜ SİSTEMLERİ
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

-- Noclip
RunService.Stepped:Connect(function()
    if Settings.NoclipEnabled and LocalPlayer.Character then
        for _, p in ipairs(LocalPlayer.Character:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = false end
        end
    end
end)

-- Infinite Jump
UserInputService.JumpRequest:Connect(function()
    if Settings.InfiniteJumpEnabled and LocalPlayer.Character then
        local h = LocalPlayer.Character:FindFirstChild("Humanoid")
        if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

-- God Mode
task.spawn(function()
    while true do
        task.wait(0.25)
        if Settings.GodModeEnabled and LocalPlayer.Character then
            local h = LocalPlayer.Character:FindFirstChild("Humanoid")
            if h then h.Health = h.MaxHealth end
        end
    end
end)

-- Anti-AFK
task.spawn(function()
    while true do
        task.wait(55)
        if Settings.AntiAFKEnabled then
            pcall(function()
                local vu = game:GetService("VirtualUser")
                vu:CaptureController()
                vu:ClickButton2(Vector2.new())
            end)
        end
    end
end)

-- Auto Sprint
RunService.RenderStepped:Connect(function()
    if Settings.AutoSprintEnabled and LocalPlayer.Character then
        local h = LocalPlayer.Character:FindFirstChild("Humanoid")
        if h and h.MoveDirection.Magnitude > 0 then
            h.WalkSpeed = Settings.WalkSpeed
        end
    end
end)

-- Spin Bot
RunService.RenderStepped:Connect(function()
    if Settings.SpinBotEnabled and LocalPlayer.Character then
        local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(Settings.SpinSpeed), 0)
        end
    end
end)

-- Follow Player
task.spawn(function()
    while true do
        task.wait(0.1)
        if Settings.FollowPlayerEnabled and Settings.FollowPlayer ~= "" then
            local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            local tp  = Players:FindFirstChild(Settings.FollowPlayer)
            local thrp = tp and tp.Character and tp.Character:FindFirstChild("HumanoidRootPart")
            if hrp and thrp then
                local dir = (thrp.Position - hrp.Position)
                if dir.Magnitude > Settings.FollowDistance then
                    hrp.CFrame = CFrame.new(thrp.Position - dir.Unit * Settings.FollowDistance, thrp.Position)
                end
            end
        end
    end
end)

-- Auto Clicker
task.spawn(function()
    while true do
        task.wait(Settings.AutoClickerSpeed / 1000)
        if Settings.AutoClickerEnabled then
            pcall(mouse1click)
        end
    end
end)

-- Blink TP
UserInputService.InputBegan:Connect(function(inp, gp)
    if not gp and Settings.BlinkTPEnabled and inp.KeyCode == Enum.KeyCode.W then
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            hrp.CFrame = hrp.CFrame + workspace.CurrentCamera.CFrame.LookVector * Settings.BlinkSpeed
        end
    end
end)

-- Chat Spam
task.spawn(function()
    while true do
        task.wait(Settings.ChatSpamDelay)
        if Settings.ChatSpamEnabled then
            pcall(function()
                game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer(Settings.ChatSpamMessage, "All")
            end)
        end
    end
end)

-- Rainbow Mode
task.spawn(function()
    while true do
        task.wait(0.08)
        if Settings.RainbowMode and LocalPlayer.Character then
            local hue = tick() % 5 / 5
            local col = Color3.fromHSV(hue, 0.9, 1)
            for _, p in ipairs(LocalPlayer.Character:GetDescendants()) do
                if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
                    p.Color = col
                end
            end
        end
    end
end)

-- Trail Efekti
task.spawn(function()
    while true do
        task.wait(0.5)
        if Settings.TrailEnabled and LocalPlayer.Character then
            local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if hrp and not States.CurrentTrail then
                local a0 = Instance.new("Attachment"); a0.Parent = hrp
                local a1 = Instance.new("Attachment"); a1.Position = Vector3.new(0,-2.5,0); a1.Parent = hrp
                local tr = Instance.new("Trail")
                tr.Attachment0    = a0
                tr.Attachment1    = a1
                tr.Lifetime       = 1.2
                tr.LightEmission  = 1
                tr.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Theme.Primary),
                    ColorSequenceKeypoint.new(0.5, Theme.Secondary),
                    ColorSequenceKeypoint.new(1, Theme.Accent),
                })
                tr.Transparency = NumberSequence.new(0.3)
                tr.Parent = hrp
                States.CurrentTrail = tr
            end
        elseif not Settings.TrailEnabled and States.CurrentTrail then
            States.CurrentTrail:Destroy(); States.CurrentTrail = nil
        end
    end
end)

-- Glow Efekti
task.spawn(function()
    while true do
        task.wait(0.5)
        if Settings.GlowEnabled and LocalPlayer.Character and not States.CurrentGlow then
            for _, p in ipairs(LocalPlayer.Character:GetDescendants()) do
                if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
                    local pt = Instance.new("PointLight")
                    pt.Brightness = 2; pt.Range = 18
                    pt.Color = Theme.Primary
                    pt.Parent = p
                end
            end
            States.CurrentGlow = true
        elseif not Settings.GlowEnabled and States.CurrentGlow then
            if LocalPlayer.Character then
                for _, p in ipairs(LocalPlayer.Character:GetDescendants()) do
                    if p:IsA("PointLight") then p:Destroy() end
                end
            end
            States.CurrentGlow = false
        end
    end
end)

-- Aura döndürme animasyonu
RunService.RenderStepped:Connect(function()
    if States.CurrentAura and States.CurrentAura.Parent then
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            States.CurrentAura.CFrame = hrp.CFrame * CFrame.new(0,-3,0) * CFrame.Angles(0,0,math.rad(90))
        end
    end
end)

-- Kanat pozisyon güncelleme
RunService.RenderStepped:Connect(function()
    if States.CurrentWings and LocalPlayer.Character then
        local hrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        -- kanatlar WeldConstraint ile bağlı, otomatik takip eder
    end
end)

-- ESP Sistemi
local function CreateESP(player)
    if player == LocalPlayer or States.ESP[player] then return end

    local function doESP(char)
        pcall(function()
            local hrp = char:WaitForChild("HumanoidRootPart", 5)
            local hum = char:WaitForChild("Humanoid", 5)
            if not hrp or not hum then return end

            local box = Instance.new("BoxHandleAdornment")
            box.Size = Vector3.new(4,5,1); box.Color3 = Theme.Primary
            box.Transparency = 0.65; box.AlwaysOnTop = true; box.ZIndex = 5
            box.Adornee = hrp; box.Parent = hrp

            local bg = Instance.new("BillboardGui")
            bg.Size = UDim2.new(0,200,0,55)
            bg.StudsOffset = Vector3.new(0,3.5,0)
            bg.AlwaysOnTop = true; bg.Adornee = hrp; bg.Parent = hrp

            local nl = Instance.new("TextLabel")
            nl.Size = UDim2.new(1,0,0.5,0); nl.BackgroundTransparency = 1
            nl.Text = player.Name; nl.TextColor3 = Theme.White
            nl.TextSize = 15; nl.Font = Enum.Font.GothamBold
            nl.TextStrokeTransparency = 0.4; nl.Parent = bg

            local dl = Instance.new("TextLabel")
            dl.Size = UDim2.new(1,0,0.5,0); dl.Position = UDim2.new(0,0,0.5,0)
            dl.BackgroundTransparency = 1; dl.TextColor3 = Theme.Secondary
            dl.TextSize = 12; dl.Font = Enum.Font.Gotham
            dl.TextStrokeTransparency = 0.5; dl.Parent = bg

            local conn = RunService.RenderStepped:Connect(function()
                if not Settings.ESPEnabled or not LocalPlayer.Character then return end
                local myHrp = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                if not myHrp then return end
                local dist = (myHrp.Position - hrp.Position).Magnitude
                dl.Text = string.format("%.1f stud  ❤️%.0f", dist, hum.Health)
            end)

            States.ESP[player] = {box, bg, conn}

            char.AncestryChanged:Connect(function()
                if States.ESP[player] then
                    pcall(function() box:Destroy(); bg:Destroy(); conn:Disconnect() end)
                    States.ESP[player] = nil
                end
            end)
        end)
    end

    if player.Character then doESP(player.Character) end
    player.CharacterAdded:Connect(function(c) task.wait(0.5); if Settings.ESPEnabled then doESP(c) end end)
end

-- ESP güncelleme döngüsü
task.spawn(function()
    while true do
        task.wait(0.6)
        if Settings.ESPEnabled then
            for _, pl in ipairs(Players:GetPlayers()) do
                if pl ~= LocalPlayer and not States.ESP[pl] then CreateESP(pl) end
            end
        else
            for pl, esp in pairs(States.ESP) do
                pcall(function()
                    if esp[1] then esp[1]:Destroy() end
                    if esp[2] then esp[2]:Destroy() end
                    if esp[3] then esp[3]:Disconnect() end
                end)
            end
            States.ESP = {}
        end
    end
end)

-- Aimbot
RunService.RenderStepped:Connect(function()
    if not Settings.AimbotEnabled then return end
    local best, bestD = nil, Settings.AimbotFOV
    for _, pl in ipairs(Players:GetPlayers()) do
        if pl ~= LocalPlayer and pl.Character then
            local head = pl.Character:FindFirstChild("Head")
            if head then
                local sp, vis = workspace.CurrentCamera:WorldToScreenPoint(head.Position)
                if vis then
                    local mp   = UserInputService:GetMouseLocation()
                    local dist = (Vector2.new(sp.X,sp.Y) - mp).Magnitude
                    if dist < bestD then best = pl; bestD = dist end
                end
            end
        end
    end
    if best and best.Character and best.Character:FindFirstChild("Head") then
        workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, best.Character.Head.Position)
    end
end)

-- Karakter değişiminde efektleri yenile
LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.5)
    States.CurrentTrail    = nil
    States.CurrentGlow     = false
    States.CurrentWings    = nil
    States.CurrentHalo     = nil
    States.CurrentAura     = nil
    States.CurrentBillboard = nil
    StopFlying()
end)

-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
-- 🚀 BAŞLANGIÇ
-- ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
task.wait(0.8)
WinOpen(Main, 720, 520)
Main.Visible = true
task.wait(0.3)
Notify("🌸 Kedi GUI v5.0 PINK ULTIMATE yüklendi!", 4, Theme.Primary)
task.wait(0.5)
Notify("💻 Executor hazır! Tab 9'dan kullanabilirsin!", 3, Theme.Teal)
task.wait(0.5)
Notify("✨ Yeni efektler: Tab 7 - Karakter!", 3, Theme.Purple)

print("🌸 Kedi GUI v5.0 PINK ULTIMATE başarıyla yüklendi!")
print("📱 Tam Mobil Dokunmatik Uyumlu")
print("💻 Executor: Tab 9")
print("🌸 Karakter Efektleri: Tab 7")
print("✨ 80+ Özellik - ULTIMATE EDITION!")
