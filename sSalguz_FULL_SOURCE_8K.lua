--[[
    ================================================================================
    sSalguz SECOND DUAL SRC (v1.9.1) - UNROLLED REAL SOURCE CODE
    ================================================================================
    DEOB BY KYIEL - TOOLS = LINUX
    ================================================================================
]]

-- Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")
local StatsService = game:GetService("Stats")
local TextService = game:GetService("TextService")
local SoundService = game:GetService("SoundService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui")

-- Local References
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- Anti-Duplication
pcall(function()
    local existing = CoreGui:FindFirstChild("ssalguz") or (LocalPlayer:FindFirstChild("PlayerGui") and LocalPlayer.PlayerGui:FindFirstChild("ssalguz"))
    if existing then existing:Destroy() end
    local oldBlur = Lighting:FindFirstChild("SSalguzBlur")
    if oldBlur then oldBlur:Destroy() end
    if _G.SSALGUZ and _G.SSALGUZ.unload then _G.SSALGUZ.unload() end
end)

-- Theme Configuration
local Theme = {
    Background = Color3.fromRGB(18, 18, 22),
    Sidebar = Color3.fromRGB(24, 24, 30),
    Card = Color3.fromRGB(30, 30, 38),
    CardHover = Color3.fromRGB(38, 38, 48),
    CardActive = Color3.fromRGB(45, 45, 60),
    Accent = Color3.fromRGB(110, 86, 240),
    AccentGlow = Color3.fromRGB(140, 115, 255),
    Text = Color3.fromRGB(245, 245, 250),
    SubText = Color3.fromRGB(160, 160, 175),
    Border = Color3.fromRGB(48, 48, 62)
}

-- Sound Helper
local function PlayClickSound()
    pcall(function()
        local sound = Instance.new("Sound")
        sound.SoundId = "rbxassetid://6895079853"
        sound.Volume = 0.5
        sound.Parent = SoundService
        sound:Play()
        sound.Ended:Connect(function() sound:Destroy() end)
    end)
end

-- Notification Toast
local function ShowToast(message, duration)
    duration = duration or 2.5
    print("[sSalguz] " .. tostring(message))
end

-- ScreenGui Root
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ssalguz"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

pcall(function() ScreenGui.Parent = CoreGui end)
if ScreenGui.Parent ~= CoreGui then
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

-- Blur Effect
local Blur = Instance.new("BlurEffect")
Blur.Name = "SSalguzBlur"
Blur.Size = 8
Blur.Enabled = true
Blur.Parent = Lighting

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 680, 0, 440)
MainFrame.Position = UDim2.new(0.5, -340, 0.5, -220)
MainFrame.BackgroundColor3 = Theme.Background
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Theme.Border
MainStroke.Thickness = 1.2
MainStroke.Parent = MainFrame

-- Topbar
local Topbar = Instance.new("Frame")
Topbar.Name = "Topbar"
Topbar.Size = UDim2.new(1, 0, 0, 48)
Topbar.BackgroundColor3 = Theme.Sidebar
Topbar.BorderSizePixel = 0
Topbar.Parent = MainFrame

local TopbarCorner = Instance.new("UICorner")
TopbarCorner.CornerRadius = UDim.new(0, 12)
TopbarCorner.Parent = Topbar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Name = "Title"
TitleLabel.Size = UDim2.new(0, 160, 1, 0)
TitleLabel.Position = UDim2.new(0, 16, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Text = "ssalguz 1.9.1"
TitleLabel.TextColor3 = Theme.Text
TitleLabel.TextSize = 16
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = Topbar

local GreetingLabel = Instance.new("TextLabel")
GreetingLabel.Name = "Greeting"
GreetingLabel.Size = UDim2.new(0, 180, 1, 0)
GreetingLabel.Position = UDim2.new(0, 150, 0, 0)
GreetingLabel.BackgroundTransparency = 1
GreetingLabel.Font = Enum.Font.Gotham
GreetingLabel.Text = "hello, " .. LocalPlayer.DisplayName
GreetingLabel.TextColor3 = Theme.SubText
GreetingLabel.TextSize = 13
GreetingLabel.TextXAlignment = Enum.TextXAlignment.Left
GreetingLabel.Parent = Topbar

local SearchBox = Instance.new("TextBox")
SearchBox.Name = "SearchBox"
SearchBox.Size = UDim2.new(0, 140, 0, 28)
SearchBox.Position = UDim2.new(1, -260, 0.5, -14)
SearchBox.BackgroundColor3 = Theme.Card
SearchBox.TextColor3 = Theme.Text
SearchBox.PlaceholderColor3 = Theme.SubText
SearchBox.PlaceholderText = "search"
SearchBox.Font = Enum.Font.Gotham
SearchBox.TextSize = 12
SearchBox.Parent = Topbar

local SearchCorner = Instance.new("UICorner")
SearchCorner.CornerRadius = UDim.new(0, 6)
SearchCorner.Parent = SearchBox

local CentralBtn = Instance.new("TextButton")
CentralBtn.Name = "CentralButton"
CentralBtn.Size = UDim2.new(0, 80, 0, 28)
CentralBtn.Position = UDim2.new(1, -110, 0.5, -14)
CentralBtn.BackgroundColor3 = Theme.Card
CentralBtn.TextColor3 = Theme.SubText
CentralBtn.Font = Enum.Font.GothamMedium
CentralBtn.Text = "⇄ central"
CentralBtn.TextSize = 12
CentralBtn.Parent = Topbar

local CentralCorner = Instance.new("UICorner")
CentralCorner.CornerRadius = UDim.new(0, 6)
CentralCorner.Parent = CentralBtn

local CloseBtn = Instance.new("TextButton")
CloseBtn.Name = "CloseButton"
CloseBtn.Size = UDim2.new(0, 24, 0, 24)
CloseBtn.Position = UDim2.new(1, -34, 0.5, -12)
CloseBtn.BackgroundTransparency = 1
CloseBtn.TextColor3 = Theme.SubText
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "x"
CloseBtn.TextSize = 16
CloseBtn.Parent = Topbar

-- Sidebar Navigation
local Sidebar = Instance.new("Frame")
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0, 150, 1, -48)
Sidebar.Position = UDim2.new(0, 0, 0, 48)
Sidebar.BackgroundColor3 = Theme.Sidebar
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame

local CategoryList = Instance.new("UIListLayout")
CategoryList.Padding = UDim.new(0, 6)
CategoryList.HorizontalAlignment = Enum.HorizontalAlignment.Center
CategoryList.VerticalAlignment = Enum.VerticalAlignment.Top
CategoryList.Parent = Sidebar

local Content = Instance.new("Frame")
Content.Name = "Content"
Content.Size = UDim2.new(1, -150, 1, -48)
Content.Position = UDim2.new(0, 150, 0, 48)
Content.BackgroundTransparency = 1
Content.Parent = MainFrame

local CategoryScroll_follow = Instance.new("ScrollingFrame")
CategoryScroll_follow.Name = "followPage"
CategoryScroll_follow.Size = UDim2.new(1, -16, 1, -16)
CategoryScroll_follow.Position = UDim2.new(0, 8, 0, 8)
CategoryScroll_follow.BackgroundTransparency = 1
CategoryScroll_follow.ScrollBarThickness = 4
CategoryScroll_follow.ScrollBarImageColor3 = Theme.Border
CategoryScroll_follow.Visible = true
CategoryScroll_follow.Parent = Content
CategoryScroll_follow:SetAttribute("cat", "follow")

local List_follow = Instance.new("UIListLayout")
List_follow.Padding = UDim.new(0, 8)
List_follow.HorizontalAlignment = Enum.HorizontalAlignment.Center
List_follow.Parent = CategoryScroll_follow

local CategoryScroll_movement = Instance.new("ScrollingFrame")
CategoryScroll_movement.Name = "movementPage"
CategoryScroll_movement.Size = UDim2.new(1, -16, 1, -16)
CategoryScroll_movement.Position = UDim2.new(0, 8, 0, 8)
CategoryScroll_movement.BackgroundTransparency = 1
CategoryScroll_movement.ScrollBarThickness = 4
CategoryScroll_movement.ScrollBarImageColor3 = Theme.Border
CategoryScroll_movement.Visible = false
CategoryScroll_movement.Parent = Content
CategoryScroll_movement:SetAttribute("cat", "movement")

local List_movement = Instance.new("UIListLayout")
List_movement.Padding = UDim.new(0, 8)
List_movement.HorizontalAlignment = Enum.HorizontalAlignment.Center
List_movement.Parent = CategoryScroll_movement

local CategoryScroll_visuals = Instance.new("ScrollingFrame")
CategoryScroll_visuals.Name = "visualsPage"
CategoryScroll_visuals.Size = UDim2.new(1, -16, 1, -16)
CategoryScroll_visuals.Position = UDim2.new(0, 8, 0, 8)
CategoryScroll_visuals.BackgroundTransparency = 1
CategoryScroll_visuals.ScrollBarThickness = 4
CategoryScroll_visuals.ScrollBarImageColor3 = Theme.Border
CategoryScroll_visuals.Visible = false
CategoryScroll_visuals.Parent = Content
CategoryScroll_visuals:SetAttribute("cat", "visuals")

local List_visuals = Instance.new("UIListLayout")
List_visuals.Padding = UDim.new(0, 8)
List_visuals.HorizontalAlignment = Enum.HorizontalAlignment.Center
List_visuals.Parent = CategoryScroll_visuals

local CategoryScroll_misc = Instance.new("ScrollingFrame")
CategoryScroll_misc.Name = "miscPage"
CategoryScroll_misc.Size = UDim2.new(1, -16, 1, -16)
CategoryScroll_misc.Position = UDim2.new(0, 8, 0, 8)
CategoryScroll_misc.BackgroundTransparency = 1
CategoryScroll_misc.ScrollBarThickness = 4
CategoryScroll_misc.ScrollBarImageColor3 = Theme.Border
CategoryScroll_misc.Visible = false
CategoryScroll_misc.Parent = Content
CategoryScroll_misc:SetAttribute("cat", "misc")

local List_misc = Instance.new("UIListLayout")
List_misc.Padding = UDim.new(0, 8)
List_misc.HorizontalAlignment = Enum.HorizontalAlignment.Center
List_misc.Parent = CategoryScroll_misc

local TabButton_follow = Instance.new("TextButton")
TabButton_follow.Name = "followTab"
TabButton_follow.Size = UDim2.new(0.9, 0, 0, 36)
TabButton_follow.BackgroundColor3 = Theme.CardActive
TabButton_follow.TextColor3 = Theme.Accent
TabButton_follow.Font = Enum.Font.GothamBold
TabButton_follow.Text = "FOLLOW"
TabButton_follow.TextSize = 12
TabButton_follow.Parent = Sidebar

local Corner_Tab_follow = Instance.new("UICorner")
Corner_Tab_follow.CornerRadius = UDim.new(0, 8)
Corner_Tab_follow.Parent = TabButton_follow

local TabButton_movement = Instance.new("TextButton")
TabButton_movement.Name = "movementTab"
TabButton_movement.Size = UDim2.new(0.9, 0, 0, 36)
TabButton_movement.BackgroundColor3 = Theme.Card
TabButton_movement.TextColor3 = Theme.SubText
TabButton_movement.Font = Enum.Font.GothamBold
TabButton_movement.Text = "MOVEMENT"
TabButton_movement.TextSize = 12
TabButton_movement.Parent = Sidebar

local Corner_Tab_movement = Instance.new("UICorner")
Corner_Tab_movement.CornerRadius = UDim.new(0, 8)
Corner_Tab_movement.Parent = TabButton_movement

local TabButton_visuals = Instance.new("TextButton")
TabButton_visuals.Name = "visualsTab"
TabButton_visuals.Size = UDim2.new(0.9, 0, 0, 36)
TabButton_visuals.BackgroundColor3 = Theme.Card
TabButton_visuals.TextColor3 = Theme.SubText
TabButton_visuals.Font = Enum.Font.GothamBold
TabButton_visuals.Text = "VISUALS"
TabButton_visuals.TextSize = 12
TabButton_visuals.Parent = Sidebar

local Corner_Tab_visuals = Instance.new("UICorner")
Corner_Tab_visuals.CornerRadius = UDim.new(0, 8)
Corner_Tab_visuals.Parent = TabButton_visuals

local TabButton_misc = Instance.new("TextButton")
TabButton_misc.Name = "miscTab"
TabButton_misc.Size = UDim2.new(0.9, 0, 0, 36)
TabButton_misc.BackgroundColor3 = Theme.Card
TabButton_misc.TextColor3 = Theme.SubText
TabButton_misc.Font = Enum.Font.GothamBold
TabButton_misc.Text = "MISC"
TabButton_misc.TextSize = 12
TabButton_misc.Parent = Sidebar

local Corner_Tab_misc = Instance.new("UICorner")
Corner_Tab_misc.CornerRadius = UDim.new(0, 8)
Corner_Tab_misc.Parent = TabButton_misc

local function SwitchTab(tabName)
    PlayClickSound()
    CategoryScroll_follow.Visible = (tabName == "follow")
    CategoryScroll_movement.Visible = (tabName == "movement")
    CategoryScroll_visuals.Visible = (tabName == "visuals")
    CategoryScroll_misc.Visible = (tabName == "misc")

    TabButton_follow.BackgroundColor3 = (tabName == "follow") and Theme.CardActive or Theme.Card
    TabButton_follow.TextColor3 = (tabName == "follow") and Theme.Accent or Theme.SubText

    TabButton_movement.BackgroundColor3 = (tabName == "movement") and Theme.CardActive or Theme.Card
    TabButton_movement.TextColor3 = (tabName == "movement") and Theme.Accent or Theme.SubText

    TabButton_visuals.BackgroundColor3 = (tabName == "visuals") and Theme.CardActive or Theme.Card
    TabButton_visuals.TextColor3 = (tabName == "visuals") and Theme.Accent or Theme.SubText

    TabButton_misc.BackgroundColor3 = (tabName == "misc") and Theme.CardActive or Theme.Card
    TabButton_misc.TextColor3 = (tabName == "misc") and Theme.Accent or Theme.SubText
end

TabButton_follow.MouseButton1Click:Connect(function() SwitchTab("follow") end)
TabButton_movement.MouseButton1Click:Connect(function() SwitchTab("movement") end)
TabButton_visuals.MouseButton1Click:Connect(function() SwitchTab("visuals") end)
TabButton_misc.MouseButton1Click:Connect(function() SwitchTab("misc") end)


-- ================================================================================
-- MODULES DATA STORE (33 MODULES)
-- ================================================================================

local ModuleState = {}

ModuleState["Follow"] = {
    Name = "Follow",
    Category = "follow",
    Description = 'Main dual / alt follower bot engine. Automatically moves character to target position, matches elevation, and triggers jump over obstacles.',
    Enabled = false,
    Settings = {
        Distance = 5,
        Smoothness = 0.8,
        JumpOver = true,
        MatchAltitude = true,
    }
}

ModuleState["TeamCheck"] = {
    Name = "TeamCheck",
    Category = "follow",
    Description = 'Prevents following or targeting players on the same team.',
    Enabled = false,
    Settings = {
        StrictCheck = true,
    }
}

ModuleState["BombAware"] = {
    Name = "BombAware",
    Category = "follow",
    Description = 'Scans workspace for bombs and explosive hazards to avoid dying.',
    Enabled = false,
    Settings = {
        AvoidDistance = 15,
        ScanInterval = 0.25,
    }
}

ModuleState["HeadSeek"] = {
    Name = "HeadSeek",
    Category = "follow",
    Description = 'Calculates target head position and orients the local character or camera directly to it.',
    Enabled = false,
    Settings = {
        HeightOffset = 2.8,
        Prediction = 0.12,
    }
}

ModuleState["WallHop"] = {
    Name = "WallHop",
    Category = "movement",
    Description = 'Glitch wall-hop automation using forward raycasting while airborne.',
    Enabled = false,
    Settings = {
        Boost = 35,
        DetectionRange = 2.8,
    }
}

ModuleState["LedgeBounce"] = {
    Name = "LedgeBounce",
    Category = "movement",
    Description = 'Detects platform edges and imparts upward bounce impulses for parkour.',
    Enabled = false,
    Settings = {
        Force = 45,
        EdgeThreshold = 1.5,
    }
}

ModuleState["TrussJump"] = {
    Name = "TrussJump",
    Category = "movement",
    Description = 'Accelerates climbing speed and dismount jump impulse on truss ladders.',
    Enabled = false,
    Settings = {
        Multiplier = 1.45,
        AutoDismount = true,
    }
}

ModuleState["Step"] = {
    Name = "Step",
    Category = "movement",
    Description = 'Bypasses stairs and steep slopes by raising MaxSlopeAngle and adjusting step height.',
    Enabled = false,
    Settings = {
        Height = 2.5,
        SlopeAngle = 89,
    }
}

ModuleState["HeadTapper"] = {
    Name = "HeadTapper",
    Category = "movement",
    Description = 'Detects enemy player heads beneath character and auto-bounces off them.',
    Enabled = false,
    Settings = {
        BouncePower = 52,
    }
}

ModuleState["BlockHelper"] = {
    Name = "BlockHelper",
    Category = "movement",
    Description = 'Assists with block placement and hitbox positioning during defense.',
    Enabled = false,
    Settings = {
        SnapGrid = 3,
        AutoPlace = false,
    }
}

ModuleState["Speed"] = {
    Name = "Speed",
    Category = "movement",
    Description = 'Custom WalkSpeed modifier for character movement.',
    Enabled = false,
    Settings = {
        Value = 28,
        BypassMethod = 'Default',
    }
}

ModuleState["RotateSnap"] = {
    Name = "RotateSnap",
    Category = "movement",
    Description = 'Snaps character CFrame orientation instantaneously towards active target coordinates.',
    Enabled = false,
    Settings = {
        Speed = 30,
    }
}

ModuleState["ddnoobz"] = {
    Name = "ddnoobz",
    Category = "movement",
    Description = 'Specialized dual-account synchronized movement exploit.',
    Enabled = false,
    Settings = {
        SyncPosition = true,
        SyncJump = true,
    }
}

ModuleState["Fling"] = {
    Name = "Fling",
    Category = "movement",
    Description = 'Applies extreme rotational velocity to character root part to disrupt colliding players.',
    Enabled = false,
    Settings = {
        Power = 100000,
        NoCollide = true,
    }
}

ModuleState["Tracers"] = {
    Name = "Tracers",
    Category = "visuals",
    Description = 'Draws vector lines connecting screen center or local character to enemy players.',
    Enabled = false,
    Settings = {
        Thickness = 1.5,
        ColorR = 0,
        ColorG = 255,
        ColorB = 180,
    }
}

ModuleState["Rings"] = {
    Name = "Rings",
    Category = "visuals",
    Description = 'Renders visual proximity distance circles around active target characters.',
    Enabled = false,
    Settings = {
        Radius = 10,
        Segments = 32,
    }
}

ModuleState["SpotESP"] = {
    Name = "SpotESP",
    Category = "visuals",
    Description = 'Full-body player highlighting / Chams with customizable fill and outline colors.',
    Enabled = false,
    Settings = {
        FillTransparency = 0.5,
        OutlineTransparency = 0.0,
    }
}

ModuleState["LookSnap"] = {
    Name = "LookSnap",
    Category = "visuals",
    Description = 'Locks camera look vector to target head position.',
    Enabled = false,
    Settings = {
        Smoothness = 0.5,
    }
}

ModuleState["HitboxExpander"] = {
    Name = "HitboxExpander",
    Category = "visuals",
    Description = 'Expands enemy player Head and HumanoidRootPart hitbox sizes for easier hits.',
    Enabled = false,
    Settings = {
        Size = 4,
        Transparency = 0.5,
        TargetPart = 'Head',
    }
}

ModuleState["Camera"] = {
    Name = "Camera",
    Category = "visuals",
    Description = 'Field of view (FOV) and maximum zoom distance controls.',
    Enabled = false,
    Settings = {
        FOV = 90,
        MaxZoom = 128,
    }
}

ModuleState["Trails"] = {
    Name = "Trails",
    Category = "visuals",
    Description = 'Attaches client-side cosmetic particle trails to character movement limbs.',
    Enabled = false,
    Settings = {
        Lifetime = 0.6,
        Width = 0.8,
    }
}

ModuleState["Headfire"] = {
    Name = "Headfire",
    Category = "visuals",
    Description = 'Emits client-side fire particles from player head.',
    Enabled = false,
    Settings = {
        Size = 4,
        Heat = 5,
    }
}

ModuleState["Ambience"] = {
    Name = "Ambience",
    Category = "visuals",
    Description = 'Atmosphere lighting modifications, time of day controls, and fog elimination.',
    Enabled = false,
    Settings = {
        Time = 14,
        NoFog = true,
    }
}

ModuleState["FakeHeadless"] = {
    Name = "FakeHeadless",
    Category = "visuals",
    Description = 'Client-side Headless Horseman visual effect (transparent head and removed face).',
    Enabled = false,
    Settings = {
        HideHatAccessories = false,
    }
}

ModuleState["Stats"] = {
    Name = "Stats",
    Category = "misc",
    Description = 'Real-time on-screen HUD showing FPS, ping, jump, airjump, head, chance, fling, target.',
    Enabled = false,
    Settings = {
        PositionX = 210,
        PositionY = 20,
    }
}

ModuleState["FPSUnlocker"] = {
    Name = "FPSUnlocker",
    Category = "misc",
    Description = 'Removes default Roblox 60 FPS cap using executor setfpscap.',
    Enabled = false,
    Settings = {
        TargetFPS = 0,
    }
}

ModuleState["HUD"] = {
    Name = "HUD",
    Category = "misc",
    Description = 'Active features watermark and on-screen status display.',
    Enabled = false,
    Settings = {
        ShowWatermark = true,
        ShowActiveCount = true,
    }
}

ModuleState["Interface"] = {
    Name = "Interface",
    Category = "misc",
    Description = 'Menu UI scale, mobile layout toggle, and toggle keybind.',
    Enabled = false,
    Settings = {
        Scale = 1.0,
        ToggleKey = 'RightShift',
    }
}

ModuleState["Themes"] = {
    Name = "Themes",
    Category = "misc",
    Description = 'Theme palette selector (Dark, Midnight, Amethyst, Emerald, Crimson).',
    Enabled = false,
    Settings = {
        SelectedTheme = 'Dark',
    }
}

ModuleState["Server"] = {
    Name = "Server",
    Category = "misc",
    Description = 'Server utilities including Instant Rejoin, Server Hop, and Copy JobId.',
    Enabled = false,
    Settings = {
        AutoRejoinOnKick = true,
    }
}

ModuleState["Configs"] = {
    Name = "Configs",
    Category = "misc",
    Description = 'Persistent preset configuration manager saving settings to local executor storage.',
    Enabled = false,
    Settings = {
        AutoSave = true,
        ConfigName = 'default',
    }
}

ModuleState["Panic"] = {
    Name = "Panic",
    Category = "misc",
    Description = 'Emergency master switch that immediately turns off all 33 active modules.',
    Enabled = false,
    Settings = {
    }
}

ModuleState["Unload"] = {
    Name = "Unload",
    Category = "misc",
    Description = 'Graceful script cleanup, unbinding from RenderStep, and destroying GUI.',
    Enabled = false,
    Settings = {
    }
}


-- ================================================================================
-- EXPLICIT UNROLLED MODULE CARDS & SETTINGS PAGES (ALL 33 MODULES)
-- ================================================================================

local ModuleCards = {}

local ModuleSettingsPages = {}


-- --------------------------------------------------------------------------------
-- MODULE: Follow (FOLLOW)
-- --------------------------------------------------------------------------------
local Card_Follow = Instance.new("Frame")
Card_Follow.Name = "FollowCard"
Card_Follow.Size = UDim2.new(1, -8, 0, 44)
Card_Follow.BackgroundColor3 = Theme.Card
Card_Follow.BorderSizePixel = 0
Card_Follow.Parent = CategoryScroll_follow

local Corner_Follow = Instance.new("UICorner")
Corner_Follow.CornerRadius = UDim.new(0, 8)
Corner_Follow.Parent = Card_Follow

local Stroke_Follow = Instance.new("UIStroke")
Stroke_Follow.Color = Theme.Border
Stroke_Follow.Thickness = 1
Stroke_Follow.Parent = Card_Follow

local Label_Follow = Instance.new("TextLabel")
Label_Follow.Name = "FollowLabel"
Label_Follow.Size = UDim2.new(0.6, 0, 1, 0)
Label_Follow.Position = UDim2.new(0, 14, 0, 0)
Label_Follow.BackgroundTransparency = 1
Label_Follow.Font = Enum.Font.GothamMedium
Label_Follow.Text = "Follow"
Label_Follow.TextColor3 = Theme.Text
Label_Follow.TextSize = 13
Label_Follow.TextXAlignment = Enum.TextXAlignment.Left
Label_Follow.Parent = Card_Follow

local ToggleBtn_Follow = Instance.new("TextButton")
ToggleBtn_Follow.Name = "FollowToggle"
ToggleBtn_Follow.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_Follow.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_Follow.BackgroundColor3 = Theme.CardHover
ToggleBtn_Follow.TextColor3 = Theme.Text
ToggleBtn_Follow.Font = Enum.Font.GothamBold
ToggleBtn_Follow.Text = "OFF"
ToggleBtn_Follow.TextSize = 11
ToggleBtn_Follow.Parent = Card_Follow

local ToggleCorner_Follow = Instance.new("UICorner")
ToggleCorner_Follow.CornerRadius = UDim.new(0, 6)
ToggleCorner_Follow.Parent = ToggleBtn_Follow

local GearBtn_Follow = Instance.new("TextButton")
GearBtn_Follow.Name = "FollowGear"
GearBtn_Follow.Size = UDim2.new(0, 28, 0, 24)
GearBtn_Follow.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_Follow.BackgroundColor3 = Theme.CardHover
GearBtn_Follow.TextColor3 = Theme.SubText
GearBtn_Follow.Font = Enum.Font.Gotham
GearBtn_Follow.Text = "⚙"
GearBtn_Follow.TextSize = 14
GearBtn_Follow.Parent = Card_Follow

local GearCorner_Follow = Instance.new("UICorner")
GearCorner_Follow.CornerRadius = UDim.new(0, 6)
GearCorner_Follow.Parent = GearBtn_Follow

-- Dedicated Settings Page for Follow
local SettingsPage_Follow = Instance.new("Frame")
SettingsPage_Follow.Name = "FollowSettingsPage"
SettingsPage_Follow.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_Follow.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_Follow.BackgroundColor3 = Theme.Sidebar
SettingsPage_Follow.BorderSizePixel = 0
SettingsPage_Follow.Visible = false
SettingsPage_Follow.Parent = Content

local SettingsCorner_Follow = Instance.new("UICorner")
SettingsCorner_Follow.CornerRadius = UDim.new(0, 10)
SettingsCorner_Follow.Parent = SettingsPage_Follow

local SettingsHeader_Follow = Instance.new("Frame")
SettingsHeader_Follow.Name = "Header"
SettingsHeader_Follow.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_Follow.BackgroundTransparency = 1
SettingsHeader_Follow.Parent = SettingsPage_Follow

local BackBtn_Follow = Instance.new("TextButton")
BackBtn_Follow.Name = "BackButton"
BackBtn_Follow.Size = UDim2.new(0, 32, 0, 28)
BackBtn_Follow.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_Follow.BackgroundColor3 = Theme.Card
BackBtn_Follow.TextColor3 = Theme.Text
BackBtn_Follow.Font = Enum.Font.GothamBold
BackBtn_Follow.Text = "<"
BackBtn_Follow.TextSize = 14
BackBtn_Follow.Parent = SettingsHeader_Follow

local BackCorner_Follow = Instance.new("UICorner")
BackCorner_Follow.CornerRadius = UDim.new(0, 6)
BackCorner_Follow.Parent = BackBtn_Follow

local HeaderTitle_Follow = Instance.new("TextLabel")
HeaderTitle_Follow.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_Follow.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_Follow.BackgroundTransparency = 1
HeaderTitle_Follow.Font = Enum.Font.GothamBold
HeaderTitle_Follow.Text = "Follow Settings"
HeaderTitle_Follow.TextColor3 = Theme.Text
HeaderTitle_Follow.TextSize = 14
HeaderTitle_Follow.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_Follow.Parent = SettingsHeader_Follow

local DescLabel_Follow = Instance.new("TextLabel")
DescLabel_Follow.Size = UDim2.new(1, -24, 0, 36)
DescLabel_Follow.Position = UDim2.new(0, 12, 0, 44)
DescLabel_Follow.BackgroundTransparency = 1
DescLabel_Follow.Font = Enum.Font.Gotham
DescLabel_Follow.Text = 'Main dual / alt follower bot engine. Automatically moves character to target position, matches elevation, and triggers jump over obstacles.'
DescLabel_Follow.TextColor3 = Theme.SubText
DescLabel_Follow.TextSize = 11
DescLabel_Follow.TextWrapped = true
DescLabel_Follow.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_Follow.Parent = SettingsPage_Follow

local OptionsContainer_Follow = Instance.new("ScrollingFrame")
OptionsContainer_Follow.Name = "Options"
OptionsContainer_Follow.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_Follow.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_Follow.BackgroundTransparency = 1
OptionsContainer_Follow.ScrollBarThickness = 3
OptionsContainer_Follow.Parent = SettingsPage_Follow

local OptionsList_Follow = Instance.new("UIListLayout")
OptionsList_Follow.Padding = UDim.new(0, 8)
OptionsList_Follow.Parent = OptionsContainer_Follow


-- Option: Follow.Distance
local OptRow_Follow_Distance = Instance.new("Frame")
OptRow_Follow_Distance.Name = "Row_Distance"
OptRow_Follow_Distance.Size = UDim2.new(1, -8, 0, 38)
OptRow_Follow_Distance.BackgroundColor3 = Theme.Card
OptRow_Follow_Distance.Parent = OptionsContainer_Follow

local OptCorner_Follow_Distance = Instance.new("UICorner")
OptCorner_Follow_Distance.CornerRadius = UDim.new(0, 6)
OptCorner_Follow_Distance.Parent = OptRow_Follow_Distance

local OptTitle_Follow_Distance = Instance.new("TextLabel")
OptTitle_Follow_Distance.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Follow_Distance.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Follow_Distance.BackgroundTransparency = 1
OptTitle_Follow_Distance.Font = Enum.Font.Gotham
OptTitle_Follow_Distance.Text = "Distance"
OptTitle_Follow_Distance.TextColor3 = Theme.Text
OptTitle_Follow_Distance.TextSize = 12
OptTitle_Follow_Distance.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Follow_Distance.Parent = OptRow_Follow_Distance


local OptInput_Follow_Distance = Instance.new("TextBox")
OptInput_Follow_Distance.Size = UDim2.new(0, 60, 0, 22)
OptInput_Follow_Distance.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Follow_Distance.BackgroundColor3 = Theme.CardHover
OptInput_Follow_Distance.TextColor3 = Theme.Accent
OptInput_Follow_Distance.Font = Enum.Font.GothamBold
OptInput_Follow_Distance.Text = tostring(ModuleState["Follow"].Settings.Distance)
OptInput_Follow_Distance.TextSize = 11
OptInput_Follow_Distance.Parent = OptRow_Follow_Distance

local OptInputCorner_Follow_Distance = Instance.new("UICorner")
OptInputCorner_Follow_Distance.CornerRadius = UDim.new(0, 4)
OptInputCorner_Follow_Distance.Parent = OptInput_Follow_Distance

OptInput_Follow_Distance.FocusLost:Connect(function()
    local n = tonumber(OptInput_Follow_Distance.Text)
    if n then
        ModuleState["Follow"].Settings.Distance = n
        ShowToast("Follow Distance set to " .. tostring(n))
    else
        OptInput_Follow_Distance.Text = tostring(ModuleState["Follow"].Settings.Distance)
    end
end)


-- Option: Follow.Smoothness
local OptRow_Follow_Smoothness = Instance.new("Frame")
OptRow_Follow_Smoothness.Name = "Row_Smoothness"
OptRow_Follow_Smoothness.Size = UDim2.new(1, -8, 0, 38)
OptRow_Follow_Smoothness.BackgroundColor3 = Theme.Card
OptRow_Follow_Smoothness.Parent = OptionsContainer_Follow

local OptCorner_Follow_Smoothness = Instance.new("UICorner")
OptCorner_Follow_Smoothness.CornerRadius = UDim.new(0, 6)
OptCorner_Follow_Smoothness.Parent = OptRow_Follow_Smoothness

local OptTitle_Follow_Smoothness = Instance.new("TextLabel")
OptTitle_Follow_Smoothness.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Follow_Smoothness.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Follow_Smoothness.BackgroundTransparency = 1
OptTitle_Follow_Smoothness.Font = Enum.Font.Gotham
OptTitle_Follow_Smoothness.Text = "Smoothness"
OptTitle_Follow_Smoothness.TextColor3 = Theme.Text
OptTitle_Follow_Smoothness.TextSize = 12
OptTitle_Follow_Smoothness.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Follow_Smoothness.Parent = OptRow_Follow_Smoothness


local OptInput_Follow_Smoothness = Instance.new("TextBox")
OptInput_Follow_Smoothness.Size = UDim2.new(0, 60, 0, 22)
OptInput_Follow_Smoothness.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Follow_Smoothness.BackgroundColor3 = Theme.CardHover
OptInput_Follow_Smoothness.TextColor3 = Theme.Accent
OptInput_Follow_Smoothness.Font = Enum.Font.GothamBold
OptInput_Follow_Smoothness.Text = tostring(ModuleState["Follow"].Settings.Smoothness)
OptInput_Follow_Smoothness.TextSize = 11
OptInput_Follow_Smoothness.Parent = OptRow_Follow_Smoothness

local OptInputCorner_Follow_Smoothness = Instance.new("UICorner")
OptInputCorner_Follow_Smoothness.CornerRadius = UDim.new(0, 4)
OptInputCorner_Follow_Smoothness.Parent = OptInput_Follow_Smoothness

OptInput_Follow_Smoothness.FocusLost:Connect(function()
    local n = tonumber(OptInput_Follow_Smoothness.Text)
    if n then
        ModuleState["Follow"].Settings.Smoothness = n
        ShowToast("Follow Smoothness set to " .. tostring(n))
    else
        OptInput_Follow_Smoothness.Text = tostring(ModuleState["Follow"].Settings.Smoothness)
    end
end)


-- Option: Follow.JumpOver
local OptRow_Follow_JumpOver = Instance.new("Frame")
OptRow_Follow_JumpOver.Name = "Row_JumpOver"
OptRow_Follow_JumpOver.Size = UDim2.new(1, -8, 0, 38)
OptRow_Follow_JumpOver.BackgroundColor3 = Theme.Card
OptRow_Follow_JumpOver.Parent = OptionsContainer_Follow

local OptCorner_Follow_JumpOver = Instance.new("UICorner")
OptCorner_Follow_JumpOver.CornerRadius = UDim.new(0, 6)
OptCorner_Follow_JumpOver.Parent = OptRow_Follow_JumpOver

local OptTitle_Follow_JumpOver = Instance.new("TextLabel")
OptTitle_Follow_JumpOver.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Follow_JumpOver.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Follow_JumpOver.BackgroundTransparency = 1
OptTitle_Follow_JumpOver.Font = Enum.Font.Gotham
OptTitle_Follow_JumpOver.Text = "JumpOver"
OptTitle_Follow_JumpOver.TextColor3 = Theme.Text
OptTitle_Follow_JumpOver.TextSize = 12
OptTitle_Follow_JumpOver.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Follow_JumpOver.Parent = OptRow_Follow_JumpOver


local OptBtn_Follow_JumpOver = Instance.new("TextButton")
OptBtn_Follow_JumpOver.Size = UDim2.new(0, 40, 0, 22)
OptBtn_Follow_JumpOver.Position = UDim2.new(1, -50, 0.5, -11)
OptBtn_Follow_JumpOver.BackgroundColor3 = ModuleState["Follow"].Settings.JumpOver and Theme.Accent or Theme.CardHover
OptBtn_Follow_JumpOver.TextColor3 = Theme.Text
OptBtn_Follow_JumpOver.Font = Enum.Font.GothamBold
OptBtn_Follow_JumpOver.Text = ModuleState["Follow"].Settings.JumpOver and "ON" or "OFF"
OptBtn_Follow_JumpOver.TextSize = 10
OptBtn_Follow_JumpOver.Parent = OptRow_Follow_JumpOver

local OptBtnCorner_Follow_JumpOver = Instance.new("UICorner")
OptBtnCorner_Follow_JumpOver.CornerRadius = UDim.new(0, 4)
OptBtnCorner_Follow_JumpOver.Parent = OptBtn_Follow_JumpOver

OptBtn_Follow_JumpOver.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Follow"].Settings.JumpOver = not ModuleState["Follow"].Settings.JumpOver
    OptBtn_Follow_JumpOver.BackgroundColor3 = ModuleState["Follow"].Settings.JumpOver and Theme.Accent or Theme.CardHover
    OptBtn_Follow_JumpOver.Text = ModuleState["Follow"].Settings.JumpOver and "ON" or "OFF"
end)


-- Option: Follow.MatchAltitude
local OptRow_Follow_MatchAltitude = Instance.new("Frame")
OptRow_Follow_MatchAltitude.Name = "Row_MatchAltitude"
OptRow_Follow_MatchAltitude.Size = UDim2.new(1, -8, 0, 38)
OptRow_Follow_MatchAltitude.BackgroundColor3 = Theme.Card
OptRow_Follow_MatchAltitude.Parent = OptionsContainer_Follow

local OptCorner_Follow_MatchAltitude = Instance.new("UICorner")
OptCorner_Follow_MatchAltitude.CornerRadius = UDim.new(0, 6)
OptCorner_Follow_MatchAltitude.Parent = OptRow_Follow_MatchAltitude

local OptTitle_Follow_MatchAltitude = Instance.new("TextLabel")
OptTitle_Follow_MatchAltitude.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Follow_MatchAltitude.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Follow_MatchAltitude.BackgroundTransparency = 1
OptTitle_Follow_MatchAltitude.Font = Enum.Font.Gotham
OptTitle_Follow_MatchAltitude.Text = "MatchAltitude"
OptTitle_Follow_MatchAltitude.TextColor3 = Theme.Text
OptTitle_Follow_MatchAltitude.TextSize = 12
OptTitle_Follow_MatchAltitude.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Follow_MatchAltitude.Parent = OptRow_Follow_MatchAltitude


local OptBtn_Follow_MatchAltitude = Instance.new("TextButton")
OptBtn_Follow_MatchAltitude.Size = UDim2.new(0, 40, 0, 22)
OptBtn_Follow_MatchAltitude.Position = UDim2.new(1, -50, 0.5, -11)
OptBtn_Follow_MatchAltitude.BackgroundColor3 = ModuleState["Follow"].Settings.MatchAltitude and Theme.Accent or Theme.CardHover
OptBtn_Follow_MatchAltitude.TextColor3 = Theme.Text
OptBtn_Follow_MatchAltitude.Font = Enum.Font.GothamBold
OptBtn_Follow_MatchAltitude.Text = ModuleState["Follow"].Settings.MatchAltitude and "ON" or "OFF"
OptBtn_Follow_MatchAltitude.TextSize = 10
OptBtn_Follow_MatchAltitude.Parent = OptRow_Follow_MatchAltitude

local OptBtnCorner_Follow_MatchAltitude = Instance.new("UICorner")
OptBtnCorner_Follow_MatchAltitude.CornerRadius = UDim.new(0, 4)
OptBtnCorner_Follow_MatchAltitude.Parent = OptBtn_Follow_MatchAltitude

OptBtn_Follow_MatchAltitude.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Follow"].Settings.MatchAltitude = not ModuleState["Follow"].Settings.MatchAltitude
    OptBtn_Follow_MatchAltitude.BackgroundColor3 = ModuleState["Follow"].Settings.MatchAltitude and Theme.Accent or Theme.CardHover
    OptBtn_Follow_MatchAltitude.Text = ModuleState["Follow"].Settings.MatchAltitude and "ON" or "OFF"
end)


-- Module Event Connections for Follow
ToggleBtn_Follow.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Follow"].Enabled = not ModuleState["Follow"].Enabled
    ToggleBtn_Follow.BackgroundColor3 = ModuleState["Follow"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_Follow.Text = ModuleState["Follow"].Enabled and "ON" or "OFF"
    ShowToast("Follow: " .. (ModuleState["Follow"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_Follow.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_follow.Visible = false
    SettingsPage_Follow.Visible = true
end)

BackBtn_Follow.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_Follow.Visible = false
    CategoryScroll_follow.Visible = true
end)

ModuleCards["Follow"] = Card_Follow
ModuleSettingsPages["Follow"] = SettingsPage_Follow


-- --------------------------------------------------------------------------------
-- MODULE: TeamCheck (FOLLOW)
-- --------------------------------------------------------------------------------
local Card_TeamCheck = Instance.new("Frame")
Card_TeamCheck.Name = "TeamCheckCard"
Card_TeamCheck.Size = UDim2.new(1, -8, 0, 44)
Card_TeamCheck.BackgroundColor3 = Theme.Card
Card_TeamCheck.BorderSizePixel = 0
Card_TeamCheck.Parent = CategoryScroll_follow

local Corner_TeamCheck = Instance.new("UICorner")
Corner_TeamCheck.CornerRadius = UDim.new(0, 8)
Corner_TeamCheck.Parent = Card_TeamCheck

local Stroke_TeamCheck = Instance.new("UIStroke")
Stroke_TeamCheck.Color = Theme.Border
Stroke_TeamCheck.Thickness = 1
Stroke_TeamCheck.Parent = Card_TeamCheck

local Label_TeamCheck = Instance.new("TextLabel")
Label_TeamCheck.Name = "TeamCheckLabel"
Label_TeamCheck.Size = UDim2.new(0.6, 0, 1, 0)
Label_TeamCheck.Position = UDim2.new(0, 14, 0, 0)
Label_TeamCheck.BackgroundTransparency = 1
Label_TeamCheck.Font = Enum.Font.GothamMedium
Label_TeamCheck.Text = "TeamCheck"
Label_TeamCheck.TextColor3 = Theme.Text
Label_TeamCheck.TextSize = 13
Label_TeamCheck.TextXAlignment = Enum.TextXAlignment.Left
Label_TeamCheck.Parent = Card_TeamCheck

local ToggleBtn_TeamCheck = Instance.new("TextButton")
ToggleBtn_TeamCheck.Name = "TeamCheckToggle"
ToggleBtn_TeamCheck.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_TeamCheck.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_TeamCheck.BackgroundColor3 = Theme.CardHover
ToggleBtn_TeamCheck.TextColor3 = Theme.Text
ToggleBtn_TeamCheck.Font = Enum.Font.GothamBold
ToggleBtn_TeamCheck.Text = "OFF"
ToggleBtn_TeamCheck.TextSize = 11
ToggleBtn_TeamCheck.Parent = Card_TeamCheck

local ToggleCorner_TeamCheck = Instance.new("UICorner")
ToggleCorner_TeamCheck.CornerRadius = UDim.new(0, 6)
ToggleCorner_TeamCheck.Parent = ToggleBtn_TeamCheck

local GearBtn_TeamCheck = Instance.new("TextButton")
GearBtn_TeamCheck.Name = "TeamCheckGear"
GearBtn_TeamCheck.Size = UDim2.new(0, 28, 0, 24)
GearBtn_TeamCheck.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_TeamCheck.BackgroundColor3 = Theme.CardHover
GearBtn_TeamCheck.TextColor3 = Theme.SubText
GearBtn_TeamCheck.Font = Enum.Font.Gotham
GearBtn_TeamCheck.Text = "⚙"
GearBtn_TeamCheck.TextSize = 14
GearBtn_TeamCheck.Parent = Card_TeamCheck

local GearCorner_TeamCheck = Instance.new("UICorner")
GearCorner_TeamCheck.CornerRadius = UDim.new(0, 6)
GearCorner_TeamCheck.Parent = GearBtn_TeamCheck

-- Dedicated Settings Page for TeamCheck
local SettingsPage_TeamCheck = Instance.new("Frame")
SettingsPage_TeamCheck.Name = "TeamCheckSettingsPage"
SettingsPage_TeamCheck.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_TeamCheck.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_TeamCheck.BackgroundColor3 = Theme.Sidebar
SettingsPage_TeamCheck.BorderSizePixel = 0
SettingsPage_TeamCheck.Visible = false
SettingsPage_TeamCheck.Parent = Content

local SettingsCorner_TeamCheck = Instance.new("UICorner")
SettingsCorner_TeamCheck.CornerRadius = UDim.new(0, 10)
SettingsCorner_TeamCheck.Parent = SettingsPage_TeamCheck

local SettingsHeader_TeamCheck = Instance.new("Frame")
SettingsHeader_TeamCheck.Name = "Header"
SettingsHeader_TeamCheck.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_TeamCheck.BackgroundTransparency = 1
SettingsHeader_TeamCheck.Parent = SettingsPage_TeamCheck

local BackBtn_TeamCheck = Instance.new("TextButton")
BackBtn_TeamCheck.Name = "BackButton"
BackBtn_TeamCheck.Size = UDim2.new(0, 32, 0, 28)
BackBtn_TeamCheck.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_TeamCheck.BackgroundColor3 = Theme.Card
BackBtn_TeamCheck.TextColor3 = Theme.Text
BackBtn_TeamCheck.Font = Enum.Font.GothamBold
BackBtn_TeamCheck.Text = "<"
BackBtn_TeamCheck.TextSize = 14
BackBtn_TeamCheck.Parent = SettingsHeader_TeamCheck

local BackCorner_TeamCheck = Instance.new("UICorner")
BackCorner_TeamCheck.CornerRadius = UDim.new(0, 6)
BackCorner_TeamCheck.Parent = BackBtn_TeamCheck

local HeaderTitle_TeamCheck = Instance.new("TextLabel")
HeaderTitle_TeamCheck.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_TeamCheck.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_TeamCheck.BackgroundTransparency = 1
HeaderTitle_TeamCheck.Font = Enum.Font.GothamBold
HeaderTitle_TeamCheck.Text = "TeamCheck Settings"
HeaderTitle_TeamCheck.TextColor3 = Theme.Text
HeaderTitle_TeamCheck.TextSize = 14
HeaderTitle_TeamCheck.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_TeamCheck.Parent = SettingsHeader_TeamCheck

local DescLabel_TeamCheck = Instance.new("TextLabel")
DescLabel_TeamCheck.Size = UDim2.new(1, -24, 0, 36)
DescLabel_TeamCheck.Position = UDim2.new(0, 12, 0, 44)
DescLabel_TeamCheck.BackgroundTransparency = 1
DescLabel_TeamCheck.Font = Enum.Font.Gotham
DescLabel_TeamCheck.Text = 'Prevents following or targeting players on the same team.'
DescLabel_TeamCheck.TextColor3 = Theme.SubText
DescLabel_TeamCheck.TextSize = 11
DescLabel_TeamCheck.TextWrapped = true
DescLabel_TeamCheck.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_TeamCheck.Parent = SettingsPage_TeamCheck

local OptionsContainer_TeamCheck = Instance.new("ScrollingFrame")
OptionsContainer_TeamCheck.Name = "Options"
OptionsContainer_TeamCheck.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_TeamCheck.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_TeamCheck.BackgroundTransparency = 1
OptionsContainer_TeamCheck.ScrollBarThickness = 3
OptionsContainer_TeamCheck.Parent = SettingsPage_TeamCheck

local OptionsList_TeamCheck = Instance.new("UIListLayout")
OptionsList_TeamCheck.Padding = UDim.new(0, 8)
OptionsList_TeamCheck.Parent = OptionsContainer_TeamCheck


-- Option: TeamCheck.StrictCheck
local OptRow_TeamCheck_StrictCheck = Instance.new("Frame")
OptRow_TeamCheck_StrictCheck.Name = "Row_StrictCheck"
OptRow_TeamCheck_StrictCheck.Size = UDim2.new(1, -8, 0, 38)
OptRow_TeamCheck_StrictCheck.BackgroundColor3 = Theme.Card
OptRow_TeamCheck_StrictCheck.Parent = OptionsContainer_TeamCheck

local OptCorner_TeamCheck_StrictCheck = Instance.new("UICorner")
OptCorner_TeamCheck_StrictCheck.CornerRadius = UDim.new(0, 6)
OptCorner_TeamCheck_StrictCheck.Parent = OptRow_TeamCheck_StrictCheck

local OptTitle_TeamCheck_StrictCheck = Instance.new("TextLabel")
OptTitle_TeamCheck_StrictCheck.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_TeamCheck_StrictCheck.Position = UDim2.new(0, 10, 0, 0)
OptTitle_TeamCheck_StrictCheck.BackgroundTransparency = 1
OptTitle_TeamCheck_StrictCheck.Font = Enum.Font.Gotham
OptTitle_TeamCheck_StrictCheck.Text = "StrictCheck"
OptTitle_TeamCheck_StrictCheck.TextColor3 = Theme.Text
OptTitle_TeamCheck_StrictCheck.TextSize = 12
OptTitle_TeamCheck_StrictCheck.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_TeamCheck_StrictCheck.Parent = OptRow_TeamCheck_StrictCheck


local OptBtn_TeamCheck_StrictCheck = Instance.new("TextButton")
OptBtn_TeamCheck_StrictCheck.Size = UDim2.new(0, 40, 0, 22)
OptBtn_TeamCheck_StrictCheck.Position = UDim2.new(1, -50, 0.5, -11)
OptBtn_TeamCheck_StrictCheck.BackgroundColor3 = ModuleState["TeamCheck"].Settings.StrictCheck and Theme.Accent or Theme.CardHover
OptBtn_TeamCheck_StrictCheck.TextColor3 = Theme.Text
OptBtn_TeamCheck_StrictCheck.Font = Enum.Font.GothamBold
OptBtn_TeamCheck_StrictCheck.Text = ModuleState["TeamCheck"].Settings.StrictCheck and "ON" or "OFF"
OptBtn_TeamCheck_StrictCheck.TextSize = 10
OptBtn_TeamCheck_StrictCheck.Parent = OptRow_TeamCheck_StrictCheck

local OptBtnCorner_TeamCheck_StrictCheck = Instance.new("UICorner")
OptBtnCorner_TeamCheck_StrictCheck.CornerRadius = UDim.new(0, 4)
OptBtnCorner_TeamCheck_StrictCheck.Parent = OptBtn_TeamCheck_StrictCheck

OptBtn_TeamCheck_StrictCheck.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["TeamCheck"].Settings.StrictCheck = not ModuleState["TeamCheck"].Settings.StrictCheck
    OptBtn_TeamCheck_StrictCheck.BackgroundColor3 = ModuleState["TeamCheck"].Settings.StrictCheck and Theme.Accent or Theme.CardHover
    OptBtn_TeamCheck_StrictCheck.Text = ModuleState["TeamCheck"].Settings.StrictCheck and "ON" or "OFF"
end)


-- Module Event Connections for TeamCheck
ToggleBtn_TeamCheck.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["TeamCheck"].Enabled = not ModuleState["TeamCheck"].Enabled
    ToggleBtn_TeamCheck.BackgroundColor3 = ModuleState["TeamCheck"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_TeamCheck.Text = ModuleState["TeamCheck"].Enabled and "ON" or "OFF"
    ShowToast("TeamCheck: " .. (ModuleState["TeamCheck"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_TeamCheck.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_follow.Visible = false
    SettingsPage_TeamCheck.Visible = true
end)

BackBtn_TeamCheck.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_TeamCheck.Visible = false
    CategoryScroll_follow.Visible = true
end)

ModuleCards["TeamCheck"] = Card_TeamCheck
ModuleSettingsPages["TeamCheck"] = SettingsPage_TeamCheck


-- --------------------------------------------------------------------------------
-- MODULE: BombAware (FOLLOW)
-- --------------------------------------------------------------------------------
local Card_BombAware = Instance.new("Frame")
Card_BombAware.Name = "BombAwareCard"
Card_BombAware.Size = UDim2.new(1, -8, 0, 44)
Card_BombAware.BackgroundColor3 = Theme.Card
Card_BombAware.BorderSizePixel = 0
Card_BombAware.Parent = CategoryScroll_follow

local Corner_BombAware = Instance.new("UICorner")
Corner_BombAware.CornerRadius = UDim.new(0, 8)
Corner_BombAware.Parent = Card_BombAware

local Stroke_BombAware = Instance.new("UIStroke")
Stroke_BombAware.Color = Theme.Border
Stroke_BombAware.Thickness = 1
Stroke_BombAware.Parent = Card_BombAware

local Label_BombAware = Instance.new("TextLabel")
Label_BombAware.Name = "BombAwareLabel"
Label_BombAware.Size = UDim2.new(0.6, 0, 1, 0)
Label_BombAware.Position = UDim2.new(0, 14, 0, 0)
Label_BombAware.BackgroundTransparency = 1
Label_BombAware.Font = Enum.Font.GothamMedium
Label_BombAware.Text = "BombAware"
Label_BombAware.TextColor3 = Theme.Text
Label_BombAware.TextSize = 13
Label_BombAware.TextXAlignment = Enum.TextXAlignment.Left
Label_BombAware.Parent = Card_BombAware

local ToggleBtn_BombAware = Instance.new("TextButton")
ToggleBtn_BombAware.Name = "BombAwareToggle"
ToggleBtn_BombAware.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_BombAware.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_BombAware.BackgroundColor3 = Theme.CardHover
ToggleBtn_BombAware.TextColor3 = Theme.Text
ToggleBtn_BombAware.Font = Enum.Font.GothamBold
ToggleBtn_BombAware.Text = "OFF"
ToggleBtn_BombAware.TextSize = 11
ToggleBtn_BombAware.Parent = Card_BombAware

local ToggleCorner_BombAware = Instance.new("UICorner")
ToggleCorner_BombAware.CornerRadius = UDim.new(0, 6)
ToggleCorner_BombAware.Parent = ToggleBtn_BombAware

local GearBtn_BombAware = Instance.new("TextButton")
GearBtn_BombAware.Name = "BombAwareGear"
GearBtn_BombAware.Size = UDim2.new(0, 28, 0, 24)
GearBtn_BombAware.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_BombAware.BackgroundColor3 = Theme.CardHover
GearBtn_BombAware.TextColor3 = Theme.SubText
GearBtn_BombAware.Font = Enum.Font.Gotham
GearBtn_BombAware.Text = "⚙"
GearBtn_BombAware.TextSize = 14
GearBtn_BombAware.Parent = Card_BombAware

local GearCorner_BombAware = Instance.new("UICorner")
GearCorner_BombAware.CornerRadius = UDim.new(0, 6)
GearCorner_BombAware.Parent = GearBtn_BombAware

-- Dedicated Settings Page for BombAware
local SettingsPage_BombAware = Instance.new("Frame")
SettingsPage_BombAware.Name = "BombAwareSettingsPage"
SettingsPage_BombAware.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_BombAware.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_BombAware.BackgroundColor3 = Theme.Sidebar
SettingsPage_BombAware.BorderSizePixel = 0
SettingsPage_BombAware.Visible = false
SettingsPage_BombAware.Parent = Content

local SettingsCorner_BombAware = Instance.new("UICorner")
SettingsCorner_BombAware.CornerRadius = UDim.new(0, 10)
SettingsCorner_BombAware.Parent = SettingsPage_BombAware

local SettingsHeader_BombAware = Instance.new("Frame")
SettingsHeader_BombAware.Name = "Header"
SettingsHeader_BombAware.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_BombAware.BackgroundTransparency = 1
SettingsHeader_BombAware.Parent = SettingsPage_BombAware

local BackBtn_BombAware = Instance.new("TextButton")
BackBtn_BombAware.Name = "BackButton"
BackBtn_BombAware.Size = UDim2.new(0, 32, 0, 28)
BackBtn_BombAware.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_BombAware.BackgroundColor3 = Theme.Card
BackBtn_BombAware.TextColor3 = Theme.Text
BackBtn_BombAware.Font = Enum.Font.GothamBold
BackBtn_BombAware.Text = "<"
BackBtn_BombAware.TextSize = 14
BackBtn_BombAware.Parent = SettingsHeader_BombAware

local BackCorner_BombAware = Instance.new("UICorner")
BackCorner_BombAware.CornerRadius = UDim.new(0, 6)
BackCorner_BombAware.Parent = BackBtn_BombAware

local HeaderTitle_BombAware = Instance.new("TextLabel")
HeaderTitle_BombAware.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_BombAware.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_BombAware.BackgroundTransparency = 1
HeaderTitle_BombAware.Font = Enum.Font.GothamBold
HeaderTitle_BombAware.Text = "BombAware Settings"
HeaderTitle_BombAware.TextColor3 = Theme.Text
HeaderTitle_BombAware.TextSize = 14
HeaderTitle_BombAware.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_BombAware.Parent = SettingsHeader_BombAware

local DescLabel_BombAware = Instance.new("TextLabel")
DescLabel_BombAware.Size = UDim2.new(1, -24, 0, 36)
DescLabel_BombAware.Position = UDim2.new(0, 12, 0, 44)
DescLabel_BombAware.BackgroundTransparency = 1
DescLabel_BombAware.Font = Enum.Font.Gotham
DescLabel_BombAware.Text = 'Scans workspace for bombs and explosive hazards to avoid dying.'
DescLabel_BombAware.TextColor3 = Theme.SubText
DescLabel_BombAware.TextSize = 11
DescLabel_BombAware.TextWrapped = true
DescLabel_BombAware.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_BombAware.Parent = SettingsPage_BombAware

local OptionsContainer_BombAware = Instance.new("ScrollingFrame")
OptionsContainer_BombAware.Name = "Options"
OptionsContainer_BombAware.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_BombAware.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_BombAware.BackgroundTransparency = 1
OptionsContainer_BombAware.ScrollBarThickness = 3
OptionsContainer_BombAware.Parent = SettingsPage_BombAware

local OptionsList_BombAware = Instance.new("UIListLayout")
OptionsList_BombAware.Padding = UDim.new(0, 8)
OptionsList_BombAware.Parent = OptionsContainer_BombAware


-- Option: BombAware.AvoidDistance
local OptRow_BombAware_AvoidDistance = Instance.new("Frame")
OptRow_BombAware_AvoidDistance.Name = "Row_AvoidDistance"
OptRow_BombAware_AvoidDistance.Size = UDim2.new(1, -8, 0, 38)
OptRow_BombAware_AvoidDistance.BackgroundColor3 = Theme.Card
OptRow_BombAware_AvoidDistance.Parent = OptionsContainer_BombAware

local OptCorner_BombAware_AvoidDistance = Instance.new("UICorner")
OptCorner_BombAware_AvoidDistance.CornerRadius = UDim.new(0, 6)
OptCorner_BombAware_AvoidDistance.Parent = OptRow_BombAware_AvoidDistance

local OptTitle_BombAware_AvoidDistance = Instance.new("TextLabel")
OptTitle_BombAware_AvoidDistance.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_BombAware_AvoidDistance.Position = UDim2.new(0, 10, 0, 0)
OptTitle_BombAware_AvoidDistance.BackgroundTransparency = 1
OptTitle_BombAware_AvoidDistance.Font = Enum.Font.Gotham
OptTitle_BombAware_AvoidDistance.Text = "AvoidDistance"
OptTitle_BombAware_AvoidDistance.TextColor3 = Theme.Text
OptTitle_BombAware_AvoidDistance.TextSize = 12
OptTitle_BombAware_AvoidDistance.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_BombAware_AvoidDistance.Parent = OptRow_BombAware_AvoidDistance


local OptInput_BombAware_AvoidDistance = Instance.new("TextBox")
OptInput_BombAware_AvoidDistance.Size = UDim2.new(0, 60, 0, 22)
OptInput_BombAware_AvoidDistance.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_BombAware_AvoidDistance.BackgroundColor3 = Theme.CardHover
OptInput_BombAware_AvoidDistance.TextColor3 = Theme.Accent
OptInput_BombAware_AvoidDistance.Font = Enum.Font.GothamBold
OptInput_BombAware_AvoidDistance.Text = tostring(ModuleState["BombAware"].Settings.AvoidDistance)
OptInput_BombAware_AvoidDistance.TextSize = 11
OptInput_BombAware_AvoidDistance.Parent = OptRow_BombAware_AvoidDistance

local OptInputCorner_BombAware_AvoidDistance = Instance.new("UICorner")
OptInputCorner_BombAware_AvoidDistance.CornerRadius = UDim.new(0, 4)
OptInputCorner_BombAware_AvoidDistance.Parent = OptInput_BombAware_AvoidDistance

OptInput_BombAware_AvoidDistance.FocusLost:Connect(function()
    local n = tonumber(OptInput_BombAware_AvoidDistance.Text)
    if n then
        ModuleState["BombAware"].Settings.AvoidDistance = n
        ShowToast("BombAware AvoidDistance set to " .. tostring(n))
    else
        OptInput_BombAware_AvoidDistance.Text = tostring(ModuleState["BombAware"].Settings.AvoidDistance)
    end
end)


-- Option: BombAware.ScanInterval
local OptRow_BombAware_ScanInterval = Instance.new("Frame")
OptRow_BombAware_ScanInterval.Name = "Row_ScanInterval"
OptRow_BombAware_ScanInterval.Size = UDim2.new(1, -8, 0, 38)
OptRow_BombAware_ScanInterval.BackgroundColor3 = Theme.Card
OptRow_BombAware_ScanInterval.Parent = OptionsContainer_BombAware

local OptCorner_BombAware_ScanInterval = Instance.new("UICorner")
OptCorner_BombAware_ScanInterval.CornerRadius = UDim.new(0, 6)
OptCorner_BombAware_ScanInterval.Parent = OptRow_BombAware_ScanInterval

local OptTitle_BombAware_ScanInterval = Instance.new("TextLabel")
OptTitle_BombAware_ScanInterval.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_BombAware_ScanInterval.Position = UDim2.new(0, 10, 0, 0)
OptTitle_BombAware_ScanInterval.BackgroundTransparency = 1
OptTitle_BombAware_ScanInterval.Font = Enum.Font.Gotham
OptTitle_BombAware_ScanInterval.Text = "ScanInterval"
OptTitle_BombAware_ScanInterval.TextColor3 = Theme.Text
OptTitle_BombAware_ScanInterval.TextSize = 12
OptTitle_BombAware_ScanInterval.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_BombAware_ScanInterval.Parent = OptRow_BombAware_ScanInterval


local OptInput_BombAware_ScanInterval = Instance.new("TextBox")
OptInput_BombAware_ScanInterval.Size = UDim2.new(0, 60, 0, 22)
OptInput_BombAware_ScanInterval.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_BombAware_ScanInterval.BackgroundColor3 = Theme.CardHover
OptInput_BombAware_ScanInterval.TextColor3 = Theme.Accent
OptInput_BombAware_ScanInterval.Font = Enum.Font.GothamBold
OptInput_BombAware_ScanInterval.Text = tostring(ModuleState["BombAware"].Settings.ScanInterval)
OptInput_BombAware_ScanInterval.TextSize = 11
OptInput_BombAware_ScanInterval.Parent = OptRow_BombAware_ScanInterval

local OptInputCorner_BombAware_ScanInterval = Instance.new("UICorner")
OptInputCorner_BombAware_ScanInterval.CornerRadius = UDim.new(0, 4)
OptInputCorner_BombAware_ScanInterval.Parent = OptInput_BombAware_ScanInterval

OptInput_BombAware_ScanInterval.FocusLost:Connect(function()
    local n = tonumber(OptInput_BombAware_ScanInterval.Text)
    if n then
        ModuleState["BombAware"].Settings.ScanInterval = n
        ShowToast("BombAware ScanInterval set to " .. tostring(n))
    else
        OptInput_BombAware_ScanInterval.Text = tostring(ModuleState["BombAware"].Settings.ScanInterval)
    end
end)


-- Module Event Connections for BombAware
ToggleBtn_BombAware.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["BombAware"].Enabled = not ModuleState["BombAware"].Enabled
    ToggleBtn_BombAware.BackgroundColor3 = ModuleState["BombAware"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_BombAware.Text = ModuleState["BombAware"].Enabled and "ON" or "OFF"
    ShowToast("BombAware: " .. (ModuleState["BombAware"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_BombAware.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_follow.Visible = false
    SettingsPage_BombAware.Visible = true
end)

BackBtn_BombAware.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_BombAware.Visible = false
    CategoryScroll_follow.Visible = true
end)

ModuleCards["BombAware"] = Card_BombAware
ModuleSettingsPages["BombAware"] = SettingsPage_BombAware


-- --------------------------------------------------------------------------------
-- MODULE: HeadSeek (FOLLOW)
-- --------------------------------------------------------------------------------
local Card_HeadSeek = Instance.new("Frame")
Card_HeadSeek.Name = "HeadSeekCard"
Card_HeadSeek.Size = UDim2.new(1, -8, 0, 44)
Card_HeadSeek.BackgroundColor3 = Theme.Card
Card_HeadSeek.BorderSizePixel = 0
Card_HeadSeek.Parent = CategoryScroll_follow

local Corner_HeadSeek = Instance.new("UICorner")
Corner_HeadSeek.CornerRadius = UDim.new(0, 8)
Corner_HeadSeek.Parent = Card_HeadSeek

local Stroke_HeadSeek = Instance.new("UIStroke")
Stroke_HeadSeek.Color = Theme.Border
Stroke_HeadSeek.Thickness = 1
Stroke_HeadSeek.Parent = Card_HeadSeek

local Label_HeadSeek = Instance.new("TextLabel")
Label_HeadSeek.Name = "HeadSeekLabel"
Label_HeadSeek.Size = UDim2.new(0.6, 0, 1, 0)
Label_HeadSeek.Position = UDim2.new(0, 14, 0, 0)
Label_HeadSeek.BackgroundTransparency = 1
Label_HeadSeek.Font = Enum.Font.GothamMedium
Label_HeadSeek.Text = "HeadSeek"
Label_HeadSeek.TextColor3 = Theme.Text
Label_HeadSeek.TextSize = 13
Label_HeadSeek.TextXAlignment = Enum.TextXAlignment.Left
Label_HeadSeek.Parent = Card_HeadSeek

local ToggleBtn_HeadSeek = Instance.new("TextButton")
ToggleBtn_HeadSeek.Name = "HeadSeekToggle"
ToggleBtn_HeadSeek.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_HeadSeek.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_HeadSeek.BackgroundColor3 = Theme.CardHover
ToggleBtn_HeadSeek.TextColor3 = Theme.Text
ToggleBtn_HeadSeek.Font = Enum.Font.GothamBold
ToggleBtn_HeadSeek.Text = "OFF"
ToggleBtn_HeadSeek.TextSize = 11
ToggleBtn_HeadSeek.Parent = Card_HeadSeek

local ToggleCorner_HeadSeek = Instance.new("UICorner")
ToggleCorner_HeadSeek.CornerRadius = UDim.new(0, 6)
ToggleCorner_HeadSeek.Parent = ToggleBtn_HeadSeek

local GearBtn_HeadSeek = Instance.new("TextButton")
GearBtn_HeadSeek.Name = "HeadSeekGear"
GearBtn_HeadSeek.Size = UDim2.new(0, 28, 0, 24)
GearBtn_HeadSeek.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_HeadSeek.BackgroundColor3 = Theme.CardHover
GearBtn_HeadSeek.TextColor3 = Theme.SubText
GearBtn_HeadSeek.Font = Enum.Font.Gotham
GearBtn_HeadSeek.Text = "⚙"
GearBtn_HeadSeek.TextSize = 14
GearBtn_HeadSeek.Parent = Card_HeadSeek

local GearCorner_HeadSeek = Instance.new("UICorner")
GearCorner_HeadSeek.CornerRadius = UDim.new(0, 6)
GearCorner_HeadSeek.Parent = GearBtn_HeadSeek

-- Dedicated Settings Page for HeadSeek
local SettingsPage_HeadSeek = Instance.new("Frame")
SettingsPage_HeadSeek.Name = "HeadSeekSettingsPage"
SettingsPage_HeadSeek.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_HeadSeek.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_HeadSeek.BackgroundColor3 = Theme.Sidebar
SettingsPage_HeadSeek.BorderSizePixel = 0
SettingsPage_HeadSeek.Visible = false
SettingsPage_HeadSeek.Parent = Content

local SettingsCorner_HeadSeek = Instance.new("UICorner")
SettingsCorner_HeadSeek.CornerRadius = UDim.new(0, 10)
SettingsCorner_HeadSeek.Parent = SettingsPage_HeadSeek

local SettingsHeader_HeadSeek = Instance.new("Frame")
SettingsHeader_HeadSeek.Name = "Header"
SettingsHeader_HeadSeek.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_HeadSeek.BackgroundTransparency = 1
SettingsHeader_HeadSeek.Parent = SettingsPage_HeadSeek

local BackBtn_HeadSeek = Instance.new("TextButton")
BackBtn_HeadSeek.Name = "BackButton"
BackBtn_HeadSeek.Size = UDim2.new(0, 32, 0, 28)
BackBtn_HeadSeek.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_HeadSeek.BackgroundColor3 = Theme.Card
BackBtn_HeadSeek.TextColor3 = Theme.Text
BackBtn_HeadSeek.Font = Enum.Font.GothamBold
BackBtn_HeadSeek.Text = "<"
BackBtn_HeadSeek.TextSize = 14
BackBtn_HeadSeek.Parent = SettingsHeader_HeadSeek

local BackCorner_HeadSeek = Instance.new("UICorner")
BackCorner_HeadSeek.CornerRadius = UDim.new(0, 6)
BackCorner_HeadSeek.Parent = BackBtn_HeadSeek

local HeaderTitle_HeadSeek = Instance.new("TextLabel")
HeaderTitle_HeadSeek.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_HeadSeek.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_HeadSeek.BackgroundTransparency = 1
HeaderTitle_HeadSeek.Font = Enum.Font.GothamBold
HeaderTitle_HeadSeek.Text = "HeadSeek Settings"
HeaderTitle_HeadSeek.TextColor3 = Theme.Text
HeaderTitle_HeadSeek.TextSize = 14
HeaderTitle_HeadSeek.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_HeadSeek.Parent = SettingsHeader_HeadSeek

local DescLabel_HeadSeek = Instance.new("TextLabel")
DescLabel_HeadSeek.Size = UDim2.new(1, -24, 0, 36)
DescLabel_HeadSeek.Position = UDim2.new(0, 12, 0, 44)
DescLabel_HeadSeek.BackgroundTransparency = 1
DescLabel_HeadSeek.Font = Enum.Font.Gotham
DescLabel_HeadSeek.Text = 'Calculates target head position and orients the local character or camera directly to it.'
DescLabel_HeadSeek.TextColor3 = Theme.SubText
DescLabel_HeadSeek.TextSize = 11
DescLabel_HeadSeek.TextWrapped = true
DescLabel_HeadSeek.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_HeadSeek.Parent = SettingsPage_HeadSeek

local OptionsContainer_HeadSeek = Instance.new("ScrollingFrame")
OptionsContainer_HeadSeek.Name = "Options"
OptionsContainer_HeadSeek.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_HeadSeek.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_HeadSeek.BackgroundTransparency = 1
OptionsContainer_HeadSeek.ScrollBarThickness = 3
OptionsContainer_HeadSeek.Parent = SettingsPage_HeadSeek

local OptionsList_HeadSeek = Instance.new("UIListLayout")
OptionsList_HeadSeek.Padding = UDim.new(0, 8)
OptionsList_HeadSeek.Parent = OptionsContainer_HeadSeek


-- Option: HeadSeek.HeightOffset
local OptRow_HeadSeek_HeightOffset = Instance.new("Frame")
OptRow_HeadSeek_HeightOffset.Name = "Row_HeightOffset"
OptRow_HeadSeek_HeightOffset.Size = UDim2.new(1, -8, 0, 38)
OptRow_HeadSeek_HeightOffset.BackgroundColor3 = Theme.Card
OptRow_HeadSeek_HeightOffset.Parent = OptionsContainer_HeadSeek

local OptCorner_HeadSeek_HeightOffset = Instance.new("UICorner")
OptCorner_HeadSeek_HeightOffset.CornerRadius = UDim.new(0, 6)
OptCorner_HeadSeek_HeightOffset.Parent = OptRow_HeadSeek_HeightOffset

local OptTitle_HeadSeek_HeightOffset = Instance.new("TextLabel")
OptTitle_HeadSeek_HeightOffset.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_HeadSeek_HeightOffset.Position = UDim2.new(0, 10, 0, 0)
OptTitle_HeadSeek_HeightOffset.BackgroundTransparency = 1
OptTitle_HeadSeek_HeightOffset.Font = Enum.Font.Gotham
OptTitle_HeadSeek_HeightOffset.Text = "HeightOffset"
OptTitle_HeadSeek_HeightOffset.TextColor3 = Theme.Text
OptTitle_HeadSeek_HeightOffset.TextSize = 12
OptTitle_HeadSeek_HeightOffset.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_HeadSeek_HeightOffset.Parent = OptRow_HeadSeek_HeightOffset


local OptInput_HeadSeek_HeightOffset = Instance.new("TextBox")
OptInput_HeadSeek_HeightOffset.Size = UDim2.new(0, 60, 0, 22)
OptInput_HeadSeek_HeightOffset.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_HeadSeek_HeightOffset.BackgroundColor3 = Theme.CardHover
OptInput_HeadSeek_HeightOffset.TextColor3 = Theme.Accent
OptInput_HeadSeek_HeightOffset.Font = Enum.Font.GothamBold
OptInput_HeadSeek_HeightOffset.Text = tostring(ModuleState["HeadSeek"].Settings.HeightOffset)
OptInput_HeadSeek_HeightOffset.TextSize = 11
OptInput_HeadSeek_HeightOffset.Parent = OptRow_HeadSeek_HeightOffset

local OptInputCorner_HeadSeek_HeightOffset = Instance.new("UICorner")
OptInputCorner_HeadSeek_HeightOffset.CornerRadius = UDim.new(0, 4)
OptInputCorner_HeadSeek_HeightOffset.Parent = OptInput_HeadSeek_HeightOffset

OptInput_HeadSeek_HeightOffset.FocusLost:Connect(function()
    local n = tonumber(OptInput_HeadSeek_HeightOffset.Text)
    if n then
        ModuleState["HeadSeek"].Settings.HeightOffset = n
        ShowToast("HeadSeek HeightOffset set to " .. tostring(n))
    else
        OptInput_HeadSeek_HeightOffset.Text = tostring(ModuleState["HeadSeek"].Settings.HeightOffset)
    end
end)


-- Option: HeadSeek.Prediction
local OptRow_HeadSeek_Prediction = Instance.new("Frame")
OptRow_HeadSeek_Prediction.Name = "Row_Prediction"
OptRow_HeadSeek_Prediction.Size = UDim2.new(1, -8, 0, 38)
OptRow_HeadSeek_Prediction.BackgroundColor3 = Theme.Card
OptRow_HeadSeek_Prediction.Parent = OptionsContainer_HeadSeek

local OptCorner_HeadSeek_Prediction = Instance.new("UICorner")
OptCorner_HeadSeek_Prediction.CornerRadius = UDim.new(0, 6)
OptCorner_HeadSeek_Prediction.Parent = OptRow_HeadSeek_Prediction

local OptTitle_HeadSeek_Prediction = Instance.new("TextLabel")
OptTitle_HeadSeek_Prediction.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_HeadSeek_Prediction.Position = UDim2.new(0, 10, 0, 0)
OptTitle_HeadSeek_Prediction.BackgroundTransparency = 1
OptTitle_HeadSeek_Prediction.Font = Enum.Font.Gotham
OptTitle_HeadSeek_Prediction.Text = "Prediction"
OptTitle_HeadSeek_Prediction.TextColor3 = Theme.Text
OptTitle_HeadSeek_Prediction.TextSize = 12
OptTitle_HeadSeek_Prediction.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_HeadSeek_Prediction.Parent = OptRow_HeadSeek_Prediction


local OptInput_HeadSeek_Prediction = Instance.new("TextBox")
OptInput_HeadSeek_Prediction.Size = UDim2.new(0, 60, 0, 22)
OptInput_HeadSeek_Prediction.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_HeadSeek_Prediction.BackgroundColor3 = Theme.CardHover
OptInput_HeadSeek_Prediction.TextColor3 = Theme.Accent
OptInput_HeadSeek_Prediction.Font = Enum.Font.GothamBold
OptInput_HeadSeek_Prediction.Text = tostring(ModuleState["HeadSeek"].Settings.Prediction)
OptInput_HeadSeek_Prediction.TextSize = 11
OptInput_HeadSeek_Prediction.Parent = OptRow_HeadSeek_Prediction

local OptInputCorner_HeadSeek_Prediction = Instance.new("UICorner")
OptInputCorner_HeadSeek_Prediction.CornerRadius = UDim.new(0, 4)
OptInputCorner_HeadSeek_Prediction.Parent = OptInput_HeadSeek_Prediction

OptInput_HeadSeek_Prediction.FocusLost:Connect(function()
    local n = tonumber(OptInput_HeadSeek_Prediction.Text)
    if n then
        ModuleState["HeadSeek"].Settings.Prediction = n
        ShowToast("HeadSeek Prediction set to " .. tostring(n))
    else
        OptInput_HeadSeek_Prediction.Text = tostring(ModuleState["HeadSeek"].Settings.Prediction)
    end
end)


-- Module Event Connections for HeadSeek
ToggleBtn_HeadSeek.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["HeadSeek"].Enabled = not ModuleState["HeadSeek"].Enabled
    ToggleBtn_HeadSeek.BackgroundColor3 = ModuleState["HeadSeek"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_HeadSeek.Text = ModuleState["HeadSeek"].Enabled and "ON" or "OFF"
    ShowToast("HeadSeek: " .. (ModuleState["HeadSeek"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_HeadSeek.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_follow.Visible = false
    SettingsPage_HeadSeek.Visible = true
end)

BackBtn_HeadSeek.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_HeadSeek.Visible = false
    CategoryScroll_follow.Visible = true
end)

ModuleCards["HeadSeek"] = Card_HeadSeek
ModuleSettingsPages["HeadSeek"] = SettingsPage_HeadSeek


-- --------------------------------------------------------------------------------
-- MODULE: WallHop (MOVEMENT)
-- --------------------------------------------------------------------------------
local Card_WallHop = Instance.new("Frame")
Card_WallHop.Name = "WallHopCard"
Card_WallHop.Size = UDim2.new(1, -8, 0, 44)
Card_WallHop.BackgroundColor3 = Theme.Card
Card_WallHop.BorderSizePixel = 0
Card_WallHop.Parent = CategoryScroll_movement

local Corner_WallHop = Instance.new("UICorner")
Corner_WallHop.CornerRadius = UDim.new(0, 8)
Corner_WallHop.Parent = Card_WallHop

local Stroke_WallHop = Instance.new("UIStroke")
Stroke_WallHop.Color = Theme.Border
Stroke_WallHop.Thickness = 1
Stroke_WallHop.Parent = Card_WallHop

local Label_WallHop = Instance.new("TextLabel")
Label_WallHop.Name = "WallHopLabel"
Label_WallHop.Size = UDim2.new(0.6, 0, 1, 0)
Label_WallHop.Position = UDim2.new(0, 14, 0, 0)
Label_WallHop.BackgroundTransparency = 1
Label_WallHop.Font = Enum.Font.GothamMedium
Label_WallHop.Text = "WallHop"
Label_WallHop.TextColor3 = Theme.Text
Label_WallHop.TextSize = 13
Label_WallHop.TextXAlignment = Enum.TextXAlignment.Left
Label_WallHop.Parent = Card_WallHop

local ToggleBtn_WallHop = Instance.new("TextButton")
ToggleBtn_WallHop.Name = "WallHopToggle"
ToggleBtn_WallHop.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_WallHop.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_WallHop.BackgroundColor3 = Theme.CardHover
ToggleBtn_WallHop.TextColor3 = Theme.Text
ToggleBtn_WallHop.Font = Enum.Font.GothamBold
ToggleBtn_WallHop.Text = "OFF"
ToggleBtn_WallHop.TextSize = 11
ToggleBtn_WallHop.Parent = Card_WallHop

local ToggleCorner_WallHop = Instance.new("UICorner")
ToggleCorner_WallHop.CornerRadius = UDim.new(0, 6)
ToggleCorner_WallHop.Parent = ToggleBtn_WallHop

local GearBtn_WallHop = Instance.new("TextButton")
GearBtn_WallHop.Name = "WallHopGear"
GearBtn_WallHop.Size = UDim2.new(0, 28, 0, 24)
GearBtn_WallHop.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_WallHop.BackgroundColor3 = Theme.CardHover
GearBtn_WallHop.TextColor3 = Theme.SubText
GearBtn_WallHop.Font = Enum.Font.Gotham
GearBtn_WallHop.Text = "⚙"
GearBtn_WallHop.TextSize = 14
GearBtn_WallHop.Parent = Card_WallHop

local GearCorner_WallHop = Instance.new("UICorner")
GearCorner_WallHop.CornerRadius = UDim.new(0, 6)
GearCorner_WallHop.Parent = GearBtn_WallHop

-- Dedicated Settings Page for WallHop
local SettingsPage_WallHop = Instance.new("Frame")
SettingsPage_WallHop.Name = "WallHopSettingsPage"
SettingsPage_WallHop.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_WallHop.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_WallHop.BackgroundColor3 = Theme.Sidebar
SettingsPage_WallHop.BorderSizePixel = 0
SettingsPage_WallHop.Visible = false
SettingsPage_WallHop.Parent = Content

local SettingsCorner_WallHop = Instance.new("UICorner")
SettingsCorner_WallHop.CornerRadius = UDim.new(0, 10)
SettingsCorner_WallHop.Parent = SettingsPage_WallHop

local SettingsHeader_WallHop = Instance.new("Frame")
SettingsHeader_WallHop.Name = "Header"
SettingsHeader_WallHop.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_WallHop.BackgroundTransparency = 1
SettingsHeader_WallHop.Parent = SettingsPage_WallHop

local BackBtn_WallHop = Instance.new("TextButton")
BackBtn_WallHop.Name = "BackButton"
BackBtn_WallHop.Size = UDim2.new(0, 32, 0, 28)
BackBtn_WallHop.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_WallHop.BackgroundColor3 = Theme.Card
BackBtn_WallHop.TextColor3 = Theme.Text
BackBtn_WallHop.Font = Enum.Font.GothamBold
BackBtn_WallHop.Text = "<"
BackBtn_WallHop.TextSize = 14
BackBtn_WallHop.Parent = SettingsHeader_WallHop

local BackCorner_WallHop = Instance.new("UICorner")
BackCorner_WallHop.CornerRadius = UDim.new(0, 6)
BackCorner_WallHop.Parent = BackBtn_WallHop

local HeaderTitle_WallHop = Instance.new("TextLabel")
HeaderTitle_WallHop.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_WallHop.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_WallHop.BackgroundTransparency = 1
HeaderTitle_WallHop.Font = Enum.Font.GothamBold
HeaderTitle_WallHop.Text = "WallHop Settings"
HeaderTitle_WallHop.TextColor3 = Theme.Text
HeaderTitle_WallHop.TextSize = 14
HeaderTitle_WallHop.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_WallHop.Parent = SettingsHeader_WallHop

local DescLabel_WallHop = Instance.new("TextLabel")
DescLabel_WallHop.Size = UDim2.new(1, -24, 0, 36)
DescLabel_WallHop.Position = UDim2.new(0, 12, 0, 44)
DescLabel_WallHop.BackgroundTransparency = 1
DescLabel_WallHop.Font = Enum.Font.Gotham
DescLabel_WallHop.Text = 'Glitch wall-hop automation using forward raycasting while airborne.'
DescLabel_WallHop.TextColor3 = Theme.SubText
DescLabel_WallHop.TextSize = 11
DescLabel_WallHop.TextWrapped = true
DescLabel_WallHop.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_WallHop.Parent = SettingsPage_WallHop

local OptionsContainer_WallHop = Instance.new("ScrollingFrame")
OptionsContainer_WallHop.Name = "Options"
OptionsContainer_WallHop.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_WallHop.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_WallHop.BackgroundTransparency = 1
OptionsContainer_WallHop.ScrollBarThickness = 3
OptionsContainer_WallHop.Parent = SettingsPage_WallHop

local OptionsList_WallHop = Instance.new("UIListLayout")
OptionsList_WallHop.Padding = UDim.new(0, 8)
OptionsList_WallHop.Parent = OptionsContainer_WallHop


-- Option: WallHop.Boost
local OptRow_WallHop_Boost = Instance.new("Frame")
OptRow_WallHop_Boost.Name = "Row_Boost"
OptRow_WallHop_Boost.Size = UDim2.new(1, -8, 0, 38)
OptRow_WallHop_Boost.BackgroundColor3 = Theme.Card
OptRow_WallHop_Boost.Parent = OptionsContainer_WallHop

local OptCorner_WallHop_Boost = Instance.new("UICorner")
OptCorner_WallHop_Boost.CornerRadius = UDim.new(0, 6)
OptCorner_WallHop_Boost.Parent = OptRow_WallHop_Boost

local OptTitle_WallHop_Boost = Instance.new("TextLabel")
OptTitle_WallHop_Boost.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_WallHop_Boost.Position = UDim2.new(0, 10, 0, 0)
OptTitle_WallHop_Boost.BackgroundTransparency = 1
OptTitle_WallHop_Boost.Font = Enum.Font.Gotham
OptTitle_WallHop_Boost.Text = "Boost"
OptTitle_WallHop_Boost.TextColor3 = Theme.Text
OptTitle_WallHop_Boost.TextSize = 12
OptTitle_WallHop_Boost.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_WallHop_Boost.Parent = OptRow_WallHop_Boost


local OptInput_WallHop_Boost = Instance.new("TextBox")
OptInput_WallHop_Boost.Size = UDim2.new(0, 60, 0, 22)
OptInput_WallHop_Boost.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_WallHop_Boost.BackgroundColor3 = Theme.CardHover
OptInput_WallHop_Boost.TextColor3 = Theme.Accent
OptInput_WallHop_Boost.Font = Enum.Font.GothamBold
OptInput_WallHop_Boost.Text = tostring(ModuleState["WallHop"].Settings.Boost)
OptInput_WallHop_Boost.TextSize = 11
OptInput_WallHop_Boost.Parent = OptRow_WallHop_Boost

local OptInputCorner_WallHop_Boost = Instance.new("UICorner")
OptInputCorner_WallHop_Boost.CornerRadius = UDim.new(0, 4)
OptInputCorner_WallHop_Boost.Parent = OptInput_WallHop_Boost

OptInput_WallHop_Boost.FocusLost:Connect(function()
    local n = tonumber(OptInput_WallHop_Boost.Text)
    if n then
        ModuleState["WallHop"].Settings.Boost = n
        ShowToast("WallHop Boost set to " .. tostring(n))
    else
        OptInput_WallHop_Boost.Text = tostring(ModuleState["WallHop"].Settings.Boost)
    end
end)


-- Option: WallHop.DetectionRange
local OptRow_WallHop_DetectionRange = Instance.new("Frame")
OptRow_WallHop_DetectionRange.Name = "Row_DetectionRange"
OptRow_WallHop_DetectionRange.Size = UDim2.new(1, -8, 0, 38)
OptRow_WallHop_DetectionRange.BackgroundColor3 = Theme.Card
OptRow_WallHop_DetectionRange.Parent = OptionsContainer_WallHop

local OptCorner_WallHop_DetectionRange = Instance.new("UICorner")
OptCorner_WallHop_DetectionRange.CornerRadius = UDim.new(0, 6)
OptCorner_WallHop_DetectionRange.Parent = OptRow_WallHop_DetectionRange

local OptTitle_WallHop_DetectionRange = Instance.new("TextLabel")
OptTitle_WallHop_DetectionRange.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_WallHop_DetectionRange.Position = UDim2.new(0, 10, 0, 0)
OptTitle_WallHop_DetectionRange.BackgroundTransparency = 1
OptTitle_WallHop_DetectionRange.Font = Enum.Font.Gotham
OptTitle_WallHop_DetectionRange.Text = "DetectionRange"
OptTitle_WallHop_DetectionRange.TextColor3 = Theme.Text
OptTitle_WallHop_DetectionRange.TextSize = 12
OptTitle_WallHop_DetectionRange.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_WallHop_DetectionRange.Parent = OptRow_WallHop_DetectionRange


local OptInput_WallHop_DetectionRange = Instance.new("TextBox")
OptInput_WallHop_DetectionRange.Size = UDim2.new(0, 60, 0, 22)
OptInput_WallHop_DetectionRange.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_WallHop_DetectionRange.BackgroundColor3 = Theme.CardHover
OptInput_WallHop_DetectionRange.TextColor3 = Theme.Accent
OptInput_WallHop_DetectionRange.Font = Enum.Font.GothamBold
OptInput_WallHop_DetectionRange.Text = tostring(ModuleState["WallHop"].Settings.DetectionRange)
OptInput_WallHop_DetectionRange.TextSize = 11
OptInput_WallHop_DetectionRange.Parent = OptRow_WallHop_DetectionRange

local OptInputCorner_WallHop_DetectionRange = Instance.new("UICorner")
OptInputCorner_WallHop_DetectionRange.CornerRadius = UDim.new(0, 4)
OptInputCorner_WallHop_DetectionRange.Parent = OptInput_WallHop_DetectionRange

OptInput_WallHop_DetectionRange.FocusLost:Connect(function()
    local n = tonumber(OptInput_WallHop_DetectionRange.Text)
    if n then
        ModuleState["WallHop"].Settings.DetectionRange = n
        ShowToast("WallHop DetectionRange set to " .. tostring(n))
    else
        OptInput_WallHop_DetectionRange.Text = tostring(ModuleState["WallHop"].Settings.DetectionRange)
    end
end)


-- Module Event Connections for WallHop
ToggleBtn_WallHop.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["WallHop"].Enabled = not ModuleState["WallHop"].Enabled
    ToggleBtn_WallHop.BackgroundColor3 = ModuleState["WallHop"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_WallHop.Text = ModuleState["WallHop"].Enabled and "ON" or "OFF"
    ShowToast("WallHop: " .. (ModuleState["WallHop"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_WallHop.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_movement.Visible = false
    SettingsPage_WallHop.Visible = true
end)

BackBtn_WallHop.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_WallHop.Visible = false
    CategoryScroll_movement.Visible = true
end)

ModuleCards["WallHop"] = Card_WallHop
ModuleSettingsPages["WallHop"] = SettingsPage_WallHop


-- --------------------------------------------------------------------------------
-- MODULE: LedgeBounce (MOVEMENT)
-- --------------------------------------------------------------------------------
local Card_LedgeBounce = Instance.new("Frame")
Card_LedgeBounce.Name = "LedgeBounceCard"
Card_LedgeBounce.Size = UDim2.new(1, -8, 0, 44)
Card_LedgeBounce.BackgroundColor3 = Theme.Card
Card_LedgeBounce.BorderSizePixel = 0
Card_LedgeBounce.Parent = CategoryScroll_movement

local Corner_LedgeBounce = Instance.new("UICorner")
Corner_LedgeBounce.CornerRadius = UDim.new(0, 8)
Corner_LedgeBounce.Parent = Card_LedgeBounce

local Stroke_LedgeBounce = Instance.new("UIStroke")
Stroke_LedgeBounce.Color = Theme.Border
Stroke_LedgeBounce.Thickness = 1
Stroke_LedgeBounce.Parent = Card_LedgeBounce

local Label_LedgeBounce = Instance.new("TextLabel")
Label_LedgeBounce.Name = "LedgeBounceLabel"
Label_LedgeBounce.Size = UDim2.new(0.6, 0, 1, 0)
Label_LedgeBounce.Position = UDim2.new(0, 14, 0, 0)
Label_LedgeBounce.BackgroundTransparency = 1
Label_LedgeBounce.Font = Enum.Font.GothamMedium
Label_LedgeBounce.Text = "LedgeBounce"
Label_LedgeBounce.TextColor3 = Theme.Text
Label_LedgeBounce.TextSize = 13
Label_LedgeBounce.TextXAlignment = Enum.TextXAlignment.Left
Label_LedgeBounce.Parent = Card_LedgeBounce

local ToggleBtn_LedgeBounce = Instance.new("TextButton")
ToggleBtn_LedgeBounce.Name = "LedgeBounceToggle"
ToggleBtn_LedgeBounce.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_LedgeBounce.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_LedgeBounce.BackgroundColor3 = Theme.CardHover
ToggleBtn_LedgeBounce.TextColor3 = Theme.Text
ToggleBtn_LedgeBounce.Font = Enum.Font.GothamBold
ToggleBtn_LedgeBounce.Text = "OFF"
ToggleBtn_LedgeBounce.TextSize = 11
ToggleBtn_LedgeBounce.Parent = Card_LedgeBounce

local ToggleCorner_LedgeBounce = Instance.new("UICorner")
ToggleCorner_LedgeBounce.CornerRadius = UDim.new(0, 6)
ToggleCorner_LedgeBounce.Parent = ToggleBtn_LedgeBounce

local GearBtn_LedgeBounce = Instance.new("TextButton")
GearBtn_LedgeBounce.Name = "LedgeBounceGear"
GearBtn_LedgeBounce.Size = UDim2.new(0, 28, 0, 24)
GearBtn_LedgeBounce.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_LedgeBounce.BackgroundColor3 = Theme.CardHover
GearBtn_LedgeBounce.TextColor3 = Theme.SubText
GearBtn_LedgeBounce.Font = Enum.Font.Gotham
GearBtn_LedgeBounce.Text = "⚙"
GearBtn_LedgeBounce.TextSize = 14
GearBtn_LedgeBounce.Parent = Card_LedgeBounce

local GearCorner_LedgeBounce = Instance.new("UICorner")
GearCorner_LedgeBounce.CornerRadius = UDim.new(0, 6)
GearCorner_LedgeBounce.Parent = GearBtn_LedgeBounce

-- Dedicated Settings Page for LedgeBounce
local SettingsPage_LedgeBounce = Instance.new("Frame")
SettingsPage_LedgeBounce.Name = "LedgeBounceSettingsPage"
SettingsPage_LedgeBounce.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_LedgeBounce.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_LedgeBounce.BackgroundColor3 = Theme.Sidebar
SettingsPage_LedgeBounce.BorderSizePixel = 0
SettingsPage_LedgeBounce.Visible = false
SettingsPage_LedgeBounce.Parent = Content

local SettingsCorner_LedgeBounce = Instance.new("UICorner")
SettingsCorner_LedgeBounce.CornerRadius = UDim.new(0, 10)
SettingsCorner_LedgeBounce.Parent = SettingsPage_LedgeBounce

local SettingsHeader_LedgeBounce = Instance.new("Frame")
SettingsHeader_LedgeBounce.Name = "Header"
SettingsHeader_LedgeBounce.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_LedgeBounce.BackgroundTransparency = 1
SettingsHeader_LedgeBounce.Parent = SettingsPage_LedgeBounce

local BackBtn_LedgeBounce = Instance.new("TextButton")
BackBtn_LedgeBounce.Name = "BackButton"
BackBtn_LedgeBounce.Size = UDim2.new(0, 32, 0, 28)
BackBtn_LedgeBounce.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_LedgeBounce.BackgroundColor3 = Theme.Card
BackBtn_LedgeBounce.TextColor3 = Theme.Text
BackBtn_LedgeBounce.Font = Enum.Font.GothamBold
BackBtn_LedgeBounce.Text = "<"
BackBtn_LedgeBounce.TextSize = 14
BackBtn_LedgeBounce.Parent = SettingsHeader_LedgeBounce

local BackCorner_LedgeBounce = Instance.new("UICorner")
BackCorner_LedgeBounce.CornerRadius = UDim.new(0, 6)
BackCorner_LedgeBounce.Parent = BackBtn_LedgeBounce

local HeaderTitle_LedgeBounce = Instance.new("TextLabel")
HeaderTitle_LedgeBounce.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_LedgeBounce.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_LedgeBounce.BackgroundTransparency = 1
HeaderTitle_LedgeBounce.Font = Enum.Font.GothamBold
HeaderTitle_LedgeBounce.Text = "LedgeBounce Settings"
HeaderTitle_LedgeBounce.TextColor3 = Theme.Text
HeaderTitle_LedgeBounce.TextSize = 14
HeaderTitle_LedgeBounce.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_LedgeBounce.Parent = SettingsHeader_LedgeBounce

local DescLabel_LedgeBounce = Instance.new("TextLabel")
DescLabel_LedgeBounce.Size = UDim2.new(1, -24, 0, 36)
DescLabel_LedgeBounce.Position = UDim2.new(0, 12, 0, 44)
DescLabel_LedgeBounce.BackgroundTransparency = 1
DescLabel_LedgeBounce.Font = Enum.Font.Gotham
DescLabel_LedgeBounce.Text = 'Detects platform edges and imparts upward bounce impulses for parkour.'
DescLabel_LedgeBounce.TextColor3 = Theme.SubText
DescLabel_LedgeBounce.TextSize = 11
DescLabel_LedgeBounce.TextWrapped = true
DescLabel_LedgeBounce.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_LedgeBounce.Parent = SettingsPage_LedgeBounce

local OptionsContainer_LedgeBounce = Instance.new("ScrollingFrame")
OptionsContainer_LedgeBounce.Name = "Options"
OptionsContainer_LedgeBounce.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_LedgeBounce.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_LedgeBounce.BackgroundTransparency = 1
OptionsContainer_LedgeBounce.ScrollBarThickness = 3
OptionsContainer_LedgeBounce.Parent = SettingsPage_LedgeBounce

local OptionsList_LedgeBounce = Instance.new("UIListLayout")
OptionsList_LedgeBounce.Padding = UDim.new(0, 8)
OptionsList_LedgeBounce.Parent = OptionsContainer_LedgeBounce


-- Option: LedgeBounce.Force
local OptRow_LedgeBounce_Force = Instance.new("Frame")
OptRow_LedgeBounce_Force.Name = "Row_Force"
OptRow_LedgeBounce_Force.Size = UDim2.new(1, -8, 0, 38)
OptRow_LedgeBounce_Force.BackgroundColor3 = Theme.Card
OptRow_LedgeBounce_Force.Parent = OptionsContainer_LedgeBounce

local OptCorner_LedgeBounce_Force = Instance.new("UICorner")
OptCorner_LedgeBounce_Force.CornerRadius = UDim.new(0, 6)
OptCorner_LedgeBounce_Force.Parent = OptRow_LedgeBounce_Force

local OptTitle_LedgeBounce_Force = Instance.new("TextLabel")
OptTitle_LedgeBounce_Force.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_LedgeBounce_Force.Position = UDim2.new(0, 10, 0, 0)
OptTitle_LedgeBounce_Force.BackgroundTransparency = 1
OptTitle_LedgeBounce_Force.Font = Enum.Font.Gotham
OptTitle_LedgeBounce_Force.Text = "Force"
OptTitle_LedgeBounce_Force.TextColor3 = Theme.Text
OptTitle_LedgeBounce_Force.TextSize = 12
OptTitle_LedgeBounce_Force.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_LedgeBounce_Force.Parent = OptRow_LedgeBounce_Force


local OptInput_LedgeBounce_Force = Instance.new("TextBox")
OptInput_LedgeBounce_Force.Size = UDim2.new(0, 60, 0, 22)
OptInput_LedgeBounce_Force.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_LedgeBounce_Force.BackgroundColor3 = Theme.CardHover
OptInput_LedgeBounce_Force.TextColor3 = Theme.Accent
OptInput_LedgeBounce_Force.Font = Enum.Font.GothamBold
OptInput_LedgeBounce_Force.Text = tostring(ModuleState["LedgeBounce"].Settings.Force)
OptInput_LedgeBounce_Force.TextSize = 11
OptInput_LedgeBounce_Force.Parent = OptRow_LedgeBounce_Force

local OptInputCorner_LedgeBounce_Force = Instance.new("UICorner")
OptInputCorner_LedgeBounce_Force.CornerRadius = UDim.new(0, 4)
OptInputCorner_LedgeBounce_Force.Parent = OptInput_LedgeBounce_Force

OptInput_LedgeBounce_Force.FocusLost:Connect(function()
    local n = tonumber(OptInput_LedgeBounce_Force.Text)
    if n then
        ModuleState["LedgeBounce"].Settings.Force = n
        ShowToast("LedgeBounce Force set to " .. tostring(n))
    else
        OptInput_LedgeBounce_Force.Text = tostring(ModuleState["LedgeBounce"].Settings.Force)
    end
end)


-- Option: LedgeBounce.EdgeThreshold
local OptRow_LedgeBounce_EdgeThreshold = Instance.new("Frame")
OptRow_LedgeBounce_EdgeThreshold.Name = "Row_EdgeThreshold"
OptRow_LedgeBounce_EdgeThreshold.Size = UDim2.new(1, -8, 0, 38)
OptRow_LedgeBounce_EdgeThreshold.BackgroundColor3 = Theme.Card
OptRow_LedgeBounce_EdgeThreshold.Parent = OptionsContainer_LedgeBounce

local OptCorner_LedgeBounce_EdgeThreshold = Instance.new("UICorner")
OptCorner_LedgeBounce_EdgeThreshold.CornerRadius = UDim.new(0, 6)
OptCorner_LedgeBounce_EdgeThreshold.Parent = OptRow_LedgeBounce_EdgeThreshold

local OptTitle_LedgeBounce_EdgeThreshold = Instance.new("TextLabel")
OptTitle_LedgeBounce_EdgeThreshold.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_LedgeBounce_EdgeThreshold.Position = UDim2.new(0, 10, 0, 0)
OptTitle_LedgeBounce_EdgeThreshold.BackgroundTransparency = 1
OptTitle_LedgeBounce_EdgeThreshold.Font = Enum.Font.Gotham
OptTitle_LedgeBounce_EdgeThreshold.Text = "EdgeThreshold"
OptTitle_LedgeBounce_EdgeThreshold.TextColor3 = Theme.Text
OptTitle_LedgeBounce_EdgeThreshold.TextSize = 12
OptTitle_LedgeBounce_EdgeThreshold.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_LedgeBounce_EdgeThreshold.Parent = OptRow_LedgeBounce_EdgeThreshold


local OptInput_LedgeBounce_EdgeThreshold = Instance.new("TextBox")
OptInput_LedgeBounce_EdgeThreshold.Size = UDim2.new(0, 60, 0, 22)
OptInput_LedgeBounce_EdgeThreshold.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_LedgeBounce_EdgeThreshold.BackgroundColor3 = Theme.CardHover
OptInput_LedgeBounce_EdgeThreshold.TextColor3 = Theme.Accent
OptInput_LedgeBounce_EdgeThreshold.Font = Enum.Font.GothamBold
OptInput_LedgeBounce_EdgeThreshold.Text = tostring(ModuleState["LedgeBounce"].Settings.EdgeThreshold)
OptInput_LedgeBounce_EdgeThreshold.TextSize = 11
OptInput_LedgeBounce_EdgeThreshold.Parent = OptRow_LedgeBounce_EdgeThreshold

local OptInputCorner_LedgeBounce_EdgeThreshold = Instance.new("UICorner")
OptInputCorner_LedgeBounce_EdgeThreshold.CornerRadius = UDim.new(0, 4)
OptInputCorner_LedgeBounce_EdgeThreshold.Parent = OptInput_LedgeBounce_EdgeThreshold

OptInput_LedgeBounce_EdgeThreshold.FocusLost:Connect(function()
    local n = tonumber(OptInput_LedgeBounce_EdgeThreshold.Text)
    if n then
        ModuleState["LedgeBounce"].Settings.EdgeThreshold = n
        ShowToast("LedgeBounce EdgeThreshold set to " .. tostring(n))
    else
        OptInput_LedgeBounce_EdgeThreshold.Text = tostring(ModuleState["LedgeBounce"].Settings.EdgeThreshold)
    end
end)


-- Module Event Connections for LedgeBounce
ToggleBtn_LedgeBounce.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["LedgeBounce"].Enabled = not ModuleState["LedgeBounce"].Enabled
    ToggleBtn_LedgeBounce.BackgroundColor3 = ModuleState["LedgeBounce"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_LedgeBounce.Text = ModuleState["LedgeBounce"].Enabled and "ON" or "OFF"
    ShowToast("LedgeBounce: " .. (ModuleState["LedgeBounce"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_LedgeBounce.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_movement.Visible = false
    SettingsPage_LedgeBounce.Visible = true
end)

BackBtn_LedgeBounce.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_LedgeBounce.Visible = false
    CategoryScroll_movement.Visible = true
end)

ModuleCards["LedgeBounce"] = Card_LedgeBounce
ModuleSettingsPages["LedgeBounce"] = SettingsPage_LedgeBounce


-- --------------------------------------------------------------------------------
-- MODULE: TrussJump (MOVEMENT)
-- --------------------------------------------------------------------------------
local Card_TrussJump = Instance.new("Frame")
Card_TrussJump.Name = "TrussJumpCard"
Card_TrussJump.Size = UDim2.new(1, -8, 0, 44)
Card_TrussJump.BackgroundColor3 = Theme.Card
Card_TrussJump.BorderSizePixel = 0
Card_TrussJump.Parent = CategoryScroll_movement

local Corner_TrussJump = Instance.new("UICorner")
Corner_TrussJump.CornerRadius = UDim.new(0, 8)
Corner_TrussJump.Parent = Card_TrussJump

local Stroke_TrussJump = Instance.new("UIStroke")
Stroke_TrussJump.Color = Theme.Border
Stroke_TrussJump.Thickness = 1
Stroke_TrussJump.Parent = Card_TrussJump

local Label_TrussJump = Instance.new("TextLabel")
Label_TrussJump.Name = "TrussJumpLabel"
Label_TrussJump.Size = UDim2.new(0.6, 0, 1, 0)
Label_TrussJump.Position = UDim2.new(0, 14, 0, 0)
Label_TrussJump.BackgroundTransparency = 1
Label_TrussJump.Font = Enum.Font.GothamMedium
Label_TrussJump.Text = "TrussJump"
Label_TrussJump.TextColor3 = Theme.Text
Label_TrussJump.TextSize = 13
Label_TrussJump.TextXAlignment = Enum.TextXAlignment.Left
Label_TrussJump.Parent = Card_TrussJump

local ToggleBtn_TrussJump = Instance.new("TextButton")
ToggleBtn_TrussJump.Name = "TrussJumpToggle"
ToggleBtn_TrussJump.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_TrussJump.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_TrussJump.BackgroundColor3 = Theme.CardHover
ToggleBtn_TrussJump.TextColor3 = Theme.Text
ToggleBtn_TrussJump.Font = Enum.Font.GothamBold
ToggleBtn_TrussJump.Text = "OFF"
ToggleBtn_TrussJump.TextSize = 11
ToggleBtn_TrussJump.Parent = Card_TrussJump

local ToggleCorner_TrussJump = Instance.new("UICorner")
ToggleCorner_TrussJump.CornerRadius = UDim.new(0, 6)
ToggleCorner_TrussJump.Parent = ToggleBtn_TrussJump

local GearBtn_TrussJump = Instance.new("TextButton")
GearBtn_TrussJump.Name = "TrussJumpGear"
GearBtn_TrussJump.Size = UDim2.new(0, 28, 0, 24)
GearBtn_TrussJump.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_TrussJump.BackgroundColor3 = Theme.CardHover
GearBtn_TrussJump.TextColor3 = Theme.SubText
GearBtn_TrussJump.Font = Enum.Font.Gotham
GearBtn_TrussJump.Text = "⚙"
GearBtn_TrussJump.TextSize = 14
GearBtn_TrussJump.Parent = Card_TrussJump

local GearCorner_TrussJump = Instance.new("UICorner")
GearCorner_TrussJump.CornerRadius = UDim.new(0, 6)
GearCorner_TrussJump.Parent = GearBtn_TrussJump

-- Dedicated Settings Page for TrussJump
local SettingsPage_TrussJump = Instance.new("Frame")
SettingsPage_TrussJump.Name = "TrussJumpSettingsPage"
SettingsPage_TrussJump.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_TrussJump.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_TrussJump.BackgroundColor3 = Theme.Sidebar
SettingsPage_TrussJump.BorderSizePixel = 0
SettingsPage_TrussJump.Visible = false
SettingsPage_TrussJump.Parent = Content

local SettingsCorner_TrussJump = Instance.new("UICorner")
SettingsCorner_TrussJump.CornerRadius = UDim.new(0, 10)
SettingsCorner_TrussJump.Parent = SettingsPage_TrussJump

local SettingsHeader_TrussJump = Instance.new("Frame")
SettingsHeader_TrussJump.Name = "Header"
SettingsHeader_TrussJump.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_TrussJump.BackgroundTransparency = 1
SettingsHeader_TrussJump.Parent = SettingsPage_TrussJump

local BackBtn_TrussJump = Instance.new("TextButton")
BackBtn_TrussJump.Name = "BackButton"
BackBtn_TrussJump.Size = UDim2.new(0, 32, 0, 28)
BackBtn_TrussJump.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_TrussJump.BackgroundColor3 = Theme.Card
BackBtn_TrussJump.TextColor3 = Theme.Text
BackBtn_TrussJump.Font = Enum.Font.GothamBold
BackBtn_TrussJump.Text = "<"
BackBtn_TrussJump.TextSize = 14
BackBtn_TrussJump.Parent = SettingsHeader_TrussJump

local BackCorner_TrussJump = Instance.new("UICorner")
BackCorner_TrussJump.CornerRadius = UDim.new(0, 6)
BackCorner_TrussJump.Parent = BackBtn_TrussJump

local HeaderTitle_TrussJump = Instance.new("TextLabel")
HeaderTitle_TrussJump.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_TrussJump.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_TrussJump.BackgroundTransparency = 1
HeaderTitle_TrussJump.Font = Enum.Font.GothamBold
HeaderTitle_TrussJump.Text = "TrussJump Settings"
HeaderTitle_TrussJump.TextColor3 = Theme.Text
HeaderTitle_TrussJump.TextSize = 14
HeaderTitle_TrussJump.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_TrussJump.Parent = SettingsHeader_TrussJump

local DescLabel_TrussJump = Instance.new("TextLabel")
DescLabel_TrussJump.Size = UDim2.new(1, -24, 0, 36)
DescLabel_TrussJump.Position = UDim2.new(0, 12, 0, 44)
DescLabel_TrussJump.BackgroundTransparency = 1
DescLabel_TrussJump.Font = Enum.Font.Gotham
DescLabel_TrussJump.Text = 'Accelerates climbing speed and dismount jump impulse on truss ladders.'
DescLabel_TrussJump.TextColor3 = Theme.SubText
DescLabel_TrussJump.TextSize = 11
DescLabel_TrussJump.TextWrapped = true
DescLabel_TrussJump.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_TrussJump.Parent = SettingsPage_TrussJump

local OptionsContainer_TrussJump = Instance.new("ScrollingFrame")
OptionsContainer_TrussJump.Name = "Options"
OptionsContainer_TrussJump.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_TrussJump.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_TrussJump.BackgroundTransparency = 1
OptionsContainer_TrussJump.ScrollBarThickness = 3
OptionsContainer_TrussJump.Parent = SettingsPage_TrussJump

local OptionsList_TrussJump = Instance.new("UIListLayout")
OptionsList_TrussJump.Padding = UDim.new(0, 8)
OptionsList_TrussJump.Parent = OptionsContainer_TrussJump


-- Option: TrussJump.Multiplier
local OptRow_TrussJump_Multiplier = Instance.new("Frame")
OptRow_TrussJump_Multiplier.Name = "Row_Multiplier"
OptRow_TrussJump_Multiplier.Size = UDim2.new(1, -8, 0, 38)
OptRow_TrussJump_Multiplier.BackgroundColor3 = Theme.Card
OptRow_TrussJump_Multiplier.Parent = OptionsContainer_TrussJump

local OptCorner_TrussJump_Multiplier = Instance.new("UICorner")
OptCorner_TrussJump_Multiplier.CornerRadius = UDim.new(0, 6)
OptCorner_TrussJump_Multiplier.Parent = OptRow_TrussJump_Multiplier

local OptTitle_TrussJump_Multiplier = Instance.new("TextLabel")
OptTitle_TrussJump_Multiplier.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_TrussJump_Multiplier.Position = UDim2.new(0, 10, 0, 0)
OptTitle_TrussJump_Multiplier.BackgroundTransparency = 1
OptTitle_TrussJump_Multiplier.Font = Enum.Font.Gotham
OptTitle_TrussJump_Multiplier.Text = "Multiplier"
OptTitle_TrussJump_Multiplier.TextColor3 = Theme.Text
OptTitle_TrussJump_Multiplier.TextSize = 12
OptTitle_TrussJump_Multiplier.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_TrussJump_Multiplier.Parent = OptRow_TrussJump_Multiplier


local OptInput_TrussJump_Multiplier = Instance.new("TextBox")
OptInput_TrussJump_Multiplier.Size = UDim2.new(0, 60, 0, 22)
OptInput_TrussJump_Multiplier.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_TrussJump_Multiplier.BackgroundColor3 = Theme.CardHover
OptInput_TrussJump_Multiplier.TextColor3 = Theme.Accent
OptInput_TrussJump_Multiplier.Font = Enum.Font.GothamBold
OptInput_TrussJump_Multiplier.Text = tostring(ModuleState["TrussJump"].Settings.Multiplier)
OptInput_TrussJump_Multiplier.TextSize = 11
OptInput_TrussJump_Multiplier.Parent = OptRow_TrussJump_Multiplier

local OptInputCorner_TrussJump_Multiplier = Instance.new("UICorner")
OptInputCorner_TrussJump_Multiplier.CornerRadius = UDim.new(0, 4)
OptInputCorner_TrussJump_Multiplier.Parent = OptInput_TrussJump_Multiplier

OptInput_TrussJump_Multiplier.FocusLost:Connect(function()
    local n = tonumber(OptInput_TrussJump_Multiplier.Text)
    if n then
        ModuleState["TrussJump"].Settings.Multiplier = n
        ShowToast("TrussJump Multiplier set to " .. tostring(n))
    else
        OptInput_TrussJump_Multiplier.Text = tostring(ModuleState["TrussJump"].Settings.Multiplier)
    end
end)


-- Option: TrussJump.AutoDismount
local OptRow_TrussJump_AutoDismount = Instance.new("Frame")
OptRow_TrussJump_AutoDismount.Name = "Row_AutoDismount"
OptRow_TrussJump_AutoDismount.Size = UDim2.new(1, -8, 0, 38)
OptRow_TrussJump_AutoDismount.BackgroundColor3 = Theme.Card
OptRow_TrussJump_AutoDismount.Parent = OptionsContainer_TrussJump

local OptCorner_TrussJump_AutoDismount = Instance.new("UICorner")
OptCorner_TrussJump_AutoDismount.CornerRadius = UDim.new(0, 6)
OptCorner_TrussJump_AutoDismount.Parent = OptRow_TrussJump_AutoDismount

local OptTitle_TrussJump_AutoDismount = Instance.new("TextLabel")
OptTitle_TrussJump_AutoDismount.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_TrussJump_AutoDismount.Position = UDim2.new(0, 10, 0, 0)
OptTitle_TrussJump_AutoDismount.BackgroundTransparency = 1
OptTitle_TrussJump_AutoDismount.Font = Enum.Font.Gotham
OptTitle_TrussJump_AutoDismount.Text = "AutoDismount"
OptTitle_TrussJump_AutoDismount.TextColor3 = Theme.Text
OptTitle_TrussJump_AutoDismount.TextSize = 12
OptTitle_TrussJump_AutoDismount.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_TrussJump_AutoDismount.Parent = OptRow_TrussJump_AutoDismount


local OptBtn_TrussJump_AutoDismount = Instance.new("TextButton")
OptBtn_TrussJump_AutoDismount.Size = UDim2.new(0, 40, 0, 22)
OptBtn_TrussJump_AutoDismount.Position = UDim2.new(1, -50, 0.5, -11)
OptBtn_TrussJump_AutoDismount.BackgroundColor3 = ModuleState["TrussJump"].Settings.AutoDismount and Theme.Accent or Theme.CardHover
OptBtn_TrussJump_AutoDismount.TextColor3 = Theme.Text
OptBtn_TrussJump_AutoDismount.Font = Enum.Font.GothamBold
OptBtn_TrussJump_AutoDismount.Text = ModuleState["TrussJump"].Settings.AutoDismount and "ON" or "OFF"
OptBtn_TrussJump_AutoDismount.TextSize = 10
OptBtn_TrussJump_AutoDismount.Parent = OptRow_TrussJump_AutoDismount

local OptBtnCorner_TrussJump_AutoDismount = Instance.new("UICorner")
OptBtnCorner_TrussJump_AutoDismount.CornerRadius = UDim.new(0, 4)
OptBtnCorner_TrussJump_AutoDismount.Parent = OptBtn_TrussJump_AutoDismount

OptBtn_TrussJump_AutoDismount.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["TrussJump"].Settings.AutoDismount = not ModuleState["TrussJump"].Settings.AutoDismount
    OptBtn_TrussJump_AutoDismount.BackgroundColor3 = ModuleState["TrussJump"].Settings.AutoDismount and Theme.Accent or Theme.CardHover
    OptBtn_TrussJump_AutoDismount.Text = ModuleState["TrussJump"].Settings.AutoDismount and "ON" or "OFF"
end)


-- Module Event Connections for TrussJump
ToggleBtn_TrussJump.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["TrussJump"].Enabled = not ModuleState["TrussJump"].Enabled
    ToggleBtn_TrussJump.BackgroundColor3 = ModuleState["TrussJump"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_TrussJump.Text = ModuleState["TrussJump"].Enabled and "ON" or "OFF"
    ShowToast("TrussJump: " .. (ModuleState["TrussJump"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_TrussJump.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_movement.Visible = false
    SettingsPage_TrussJump.Visible = true
end)

BackBtn_TrussJump.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_TrussJump.Visible = false
    CategoryScroll_movement.Visible = true
end)

ModuleCards["TrussJump"] = Card_TrussJump
ModuleSettingsPages["TrussJump"] = SettingsPage_TrussJump


-- --------------------------------------------------------------------------------
-- MODULE: Step (MOVEMENT)
-- --------------------------------------------------------------------------------
local Card_Step = Instance.new("Frame")
Card_Step.Name = "StepCard"
Card_Step.Size = UDim2.new(1, -8, 0, 44)
Card_Step.BackgroundColor3 = Theme.Card
Card_Step.BorderSizePixel = 0
Card_Step.Parent = CategoryScroll_movement

local Corner_Step = Instance.new("UICorner")
Corner_Step.CornerRadius = UDim.new(0, 8)
Corner_Step.Parent = Card_Step

local Stroke_Step = Instance.new("UIStroke")
Stroke_Step.Color = Theme.Border
Stroke_Step.Thickness = 1
Stroke_Step.Parent = Card_Step

local Label_Step = Instance.new("TextLabel")
Label_Step.Name = "StepLabel"
Label_Step.Size = UDim2.new(0.6, 0, 1, 0)
Label_Step.Position = UDim2.new(0, 14, 0, 0)
Label_Step.BackgroundTransparency = 1
Label_Step.Font = Enum.Font.GothamMedium
Label_Step.Text = "Step"
Label_Step.TextColor3 = Theme.Text
Label_Step.TextSize = 13
Label_Step.TextXAlignment = Enum.TextXAlignment.Left
Label_Step.Parent = Card_Step

local ToggleBtn_Step = Instance.new("TextButton")
ToggleBtn_Step.Name = "StepToggle"
ToggleBtn_Step.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_Step.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_Step.BackgroundColor3 = Theme.CardHover
ToggleBtn_Step.TextColor3 = Theme.Text
ToggleBtn_Step.Font = Enum.Font.GothamBold
ToggleBtn_Step.Text = "OFF"
ToggleBtn_Step.TextSize = 11
ToggleBtn_Step.Parent = Card_Step

local ToggleCorner_Step = Instance.new("UICorner")
ToggleCorner_Step.CornerRadius = UDim.new(0, 6)
ToggleCorner_Step.Parent = ToggleBtn_Step

local GearBtn_Step = Instance.new("TextButton")
GearBtn_Step.Name = "StepGear"
GearBtn_Step.Size = UDim2.new(0, 28, 0, 24)
GearBtn_Step.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_Step.BackgroundColor3 = Theme.CardHover
GearBtn_Step.TextColor3 = Theme.SubText
GearBtn_Step.Font = Enum.Font.Gotham
GearBtn_Step.Text = "⚙"
GearBtn_Step.TextSize = 14
GearBtn_Step.Parent = Card_Step

local GearCorner_Step = Instance.new("UICorner")
GearCorner_Step.CornerRadius = UDim.new(0, 6)
GearCorner_Step.Parent = GearBtn_Step

-- Dedicated Settings Page for Step
local SettingsPage_Step = Instance.new("Frame")
SettingsPage_Step.Name = "StepSettingsPage"
SettingsPage_Step.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_Step.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_Step.BackgroundColor3 = Theme.Sidebar
SettingsPage_Step.BorderSizePixel = 0
SettingsPage_Step.Visible = false
SettingsPage_Step.Parent = Content

local SettingsCorner_Step = Instance.new("UICorner")
SettingsCorner_Step.CornerRadius = UDim.new(0, 10)
SettingsCorner_Step.Parent = SettingsPage_Step

local SettingsHeader_Step = Instance.new("Frame")
SettingsHeader_Step.Name = "Header"
SettingsHeader_Step.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_Step.BackgroundTransparency = 1
SettingsHeader_Step.Parent = SettingsPage_Step

local BackBtn_Step = Instance.new("TextButton")
BackBtn_Step.Name = "BackButton"
BackBtn_Step.Size = UDim2.new(0, 32, 0, 28)
BackBtn_Step.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_Step.BackgroundColor3 = Theme.Card
BackBtn_Step.TextColor3 = Theme.Text
BackBtn_Step.Font = Enum.Font.GothamBold
BackBtn_Step.Text = "<"
BackBtn_Step.TextSize = 14
BackBtn_Step.Parent = SettingsHeader_Step

local BackCorner_Step = Instance.new("UICorner")
BackCorner_Step.CornerRadius = UDim.new(0, 6)
BackCorner_Step.Parent = BackBtn_Step

local HeaderTitle_Step = Instance.new("TextLabel")
HeaderTitle_Step.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_Step.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_Step.BackgroundTransparency = 1
HeaderTitle_Step.Font = Enum.Font.GothamBold
HeaderTitle_Step.Text = "Step Settings"
HeaderTitle_Step.TextColor3 = Theme.Text
HeaderTitle_Step.TextSize = 14
HeaderTitle_Step.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_Step.Parent = SettingsHeader_Step

local DescLabel_Step = Instance.new("TextLabel")
DescLabel_Step.Size = UDim2.new(1, -24, 0, 36)
DescLabel_Step.Position = UDim2.new(0, 12, 0, 44)
DescLabel_Step.BackgroundTransparency = 1
DescLabel_Step.Font = Enum.Font.Gotham
DescLabel_Step.Text = 'Bypasses stairs and steep slopes by raising MaxSlopeAngle and adjusting step height.'
DescLabel_Step.TextColor3 = Theme.SubText
DescLabel_Step.TextSize = 11
DescLabel_Step.TextWrapped = true
DescLabel_Step.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_Step.Parent = SettingsPage_Step

local OptionsContainer_Step = Instance.new("ScrollingFrame")
OptionsContainer_Step.Name = "Options"
OptionsContainer_Step.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_Step.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_Step.BackgroundTransparency = 1
OptionsContainer_Step.ScrollBarThickness = 3
OptionsContainer_Step.Parent = SettingsPage_Step

local OptionsList_Step = Instance.new("UIListLayout")
OptionsList_Step.Padding = UDim.new(0, 8)
OptionsList_Step.Parent = OptionsContainer_Step


-- Option: Step.Height
local OptRow_Step_Height = Instance.new("Frame")
OptRow_Step_Height.Name = "Row_Height"
OptRow_Step_Height.Size = UDim2.new(1, -8, 0, 38)
OptRow_Step_Height.BackgroundColor3 = Theme.Card
OptRow_Step_Height.Parent = OptionsContainer_Step

local OptCorner_Step_Height = Instance.new("UICorner")
OptCorner_Step_Height.CornerRadius = UDim.new(0, 6)
OptCorner_Step_Height.Parent = OptRow_Step_Height

local OptTitle_Step_Height = Instance.new("TextLabel")
OptTitle_Step_Height.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Step_Height.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Step_Height.BackgroundTransparency = 1
OptTitle_Step_Height.Font = Enum.Font.Gotham
OptTitle_Step_Height.Text = "Height"
OptTitle_Step_Height.TextColor3 = Theme.Text
OptTitle_Step_Height.TextSize = 12
OptTitle_Step_Height.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Step_Height.Parent = OptRow_Step_Height


local OptInput_Step_Height = Instance.new("TextBox")
OptInput_Step_Height.Size = UDim2.new(0, 60, 0, 22)
OptInput_Step_Height.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Step_Height.BackgroundColor3 = Theme.CardHover
OptInput_Step_Height.TextColor3 = Theme.Accent
OptInput_Step_Height.Font = Enum.Font.GothamBold
OptInput_Step_Height.Text = tostring(ModuleState["Step"].Settings.Height)
OptInput_Step_Height.TextSize = 11
OptInput_Step_Height.Parent = OptRow_Step_Height

local OptInputCorner_Step_Height = Instance.new("UICorner")
OptInputCorner_Step_Height.CornerRadius = UDim.new(0, 4)
OptInputCorner_Step_Height.Parent = OptInput_Step_Height

OptInput_Step_Height.FocusLost:Connect(function()
    local n = tonumber(OptInput_Step_Height.Text)
    if n then
        ModuleState["Step"].Settings.Height = n
        ShowToast("Step Height set to " .. tostring(n))
    else
        OptInput_Step_Height.Text = tostring(ModuleState["Step"].Settings.Height)
    end
end)


-- Option: Step.SlopeAngle
local OptRow_Step_SlopeAngle = Instance.new("Frame")
OptRow_Step_SlopeAngle.Name = "Row_SlopeAngle"
OptRow_Step_SlopeAngle.Size = UDim2.new(1, -8, 0, 38)
OptRow_Step_SlopeAngle.BackgroundColor3 = Theme.Card
OptRow_Step_SlopeAngle.Parent = OptionsContainer_Step

local OptCorner_Step_SlopeAngle = Instance.new("UICorner")
OptCorner_Step_SlopeAngle.CornerRadius = UDim.new(0, 6)
OptCorner_Step_SlopeAngle.Parent = OptRow_Step_SlopeAngle

local OptTitle_Step_SlopeAngle = Instance.new("TextLabel")
OptTitle_Step_SlopeAngle.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Step_SlopeAngle.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Step_SlopeAngle.BackgroundTransparency = 1
OptTitle_Step_SlopeAngle.Font = Enum.Font.Gotham
OptTitle_Step_SlopeAngle.Text = "SlopeAngle"
OptTitle_Step_SlopeAngle.TextColor3 = Theme.Text
OptTitle_Step_SlopeAngle.TextSize = 12
OptTitle_Step_SlopeAngle.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Step_SlopeAngle.Parent = OptRow_Step_SlopeAngle


local OptInput_Step_SlopeAngle = Instance.new("TextBox")
OptInput_Step_SlopeAngle.Size = UDim2.new(0, 60, 0, 22)
OptInput_Step_SlopeAngle.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Step_SlopeAngle.BackgroundColor3 = Theme.CardHover
OptInput_Step_SlopeAngle.TextColor3 = Theme.Accent
OptInput_Step_SlopeAngle.Font = Enum.Font.GothamBold
OptInput_Step_SlopeAngle.Text = tostring(ModuleState["Step"].Settings.SlopeAngle)
OptInput_Step_SlopeAngle.TextSize = 11
OptInput_Step_SlopeAngle.Parent = OptRow_Step_SlopeAngle

local OptInputCorner_Step_SlopeAngle = Instance.new("UICorner")
OptInputCorner_Step_SlopeAngle.CornerRadius = UDim.new(0, 4)
OptInputCorner_Step_SlopeAngle.Parent = OptInput_Step_SlopeAngle

OptInput_Step_SlopeAngle.FocusLost:Connect(function()
    local n = tonumber(OptInput_Step_SlopeAngle.Text)
    if n then
        ModuleState["Step"].Settings.SlopeAngle = n
        ShowToast("Step SlopeAngle set to " .. tostring(n))
    else
        OptInput_Step_SlopeAngle.Text = tostring(ModuleState["Step"].Settings.SlopeAngle)
    end
end)


-- Module Event Connections for Step
ToggleBtn_Step.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Step"].Enabled = not ModuleState["Step"].Enabled
    ToggleBtn_Step.BackgroundColor3 = ModuleState["Step"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_Step.Text = ModuleState["Step"].Enabled and "ON" or "OFF"
    ShowToast("Step: " .. (ModuleState["Step"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_Step.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_movement.Visible = false
    SettingsPage_Step.Visible = true
end)

BackBtn_Step.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_Step.Visible = false
    CategoryScroll_movement.Visible = true
end)

ModuleCards["Step"] = Card_Step
ModuleSettingsPages["Step"] = SettingsPage_Step


-- --------------------------------------------------------------------------------
-- MODULE: HeadTapper (MOVEMENT)
-- --------------------------------------------------------------------------------
local Card_HeadTapper = Instance.new("Frame")
Card_HeadTapper.Name = "HeadTapperCard"
Card_HeadTapper.Size = UDim2.new(1, -8, 0, 44)
Card_HeadTapper.BackgroundColor3 = Theme.Card
Card_HeadTapper.BorderSizePixel = 0
Card_HeadTapper.Parent = CategoryScroll_movement

local Corner_HeadTapper = Instance.new("UICorner")
Corner_HeadTapper.CornerRadius = UDim.new(0, 8)
Corner_HeadTapper.Parent = Card_HeadTapper

local Stroke_HeadTapper = Instance.new("UIStroke")
Stroke_HeadTapper.Color = Theme.Border
Stroke_HeadTapper.Thickness = 1
Stroke_HeadTapper.Parent = Card_HeadTapper

local Label_HeadTapper = Instance.new("TextLabel")
Label_HeadTapper.Name = "HeadTapperLabel"
Label_HeadTapper.Size = UDim2.new(0.6, 0, 1, 0)
Label_HeadTapper.Position = UDim2.new(0, 14, 0, 0)
Label_HeadTapper.BackgroundTransparency = 1
Label_HeadTapper.Font = Enum.Font.GothamMedium
Label_HeadTapper.Text = "HeadTapper"
Label_HeadTapper.TextColor3 = Theme.Text
Label_HeadTapper.TextSize = 13
Label_HeadTapper.TextXAlignment = Enum.TextXAlignment.Left
Label_HeadTapper.Parent = Card_HeadTapper

local ToggleBtn_HeadTapper = Instance.new("TextButton")
ToggleBtn_HeadTapper.Name = "HeadTapperToggle"
ToggleBtn_HeadTapper.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_HeadTapper.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_HeadTapper.BackgroundColor3 = Theme.CardHover
ToggleBtn_HeadTapper.TextColor3 = Theme.Text
ToggleBtn_HeadTapper.Font = Enum.Font.GothamBold
ToggleBtn_HeadTapper.Text = "OFF"
ToggleBtn_HeadTapper.TextSize = 11
ToggleBtn_HeadTapper.Parent = Card_HeadTapper

local ToggleCorner_HeadTapper = Instance.new("UICorner")
ToggleCorner_HeadTapper.CornerRadius = UDim.new(0, 6)
ToggleCorner_HeadTapper.Parent = ToggleBtn_HeadTapper

local GearBtn_HeadTapper = Instance.new("TextButton")
GearBtn_HeadTapper.Name = "HeadTapperGear"
GearBtn_HeadTapper.Size = UDim2.new(0, 28, 0, 24)
GearBtn_HeadTapper.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_HeadTapper.BackgroundColor3 = Theme.CardHover
GearBtn_HeadTapper.TextColor3 = Theme.SubText
GearBtn_HeadTapper.Font = Enum.Font.Gotham
GearBtn_HeadTapper.Text = "⚙"
GearBtn_HeadTapper.TextSize = 14
GearBtn_HeadTapper.Parent = Card_HeadTapper

local GearCorner_HeadTapper = Instance.new("UICorner")
GearCorner_HeadTapper.CornerRadius = UDim.new(0, 6)
GearCorner_HeadTapper.Parent = GearBtn_HeadTapper

-- Dedicated Settings Page for HeadTapper
local SettingsPage_HeadTapper = Instance.new("Frame")
SettingsPage_HeadTapper.Name = "HeadTapperSettingsPage"
SettingsPage_HeadTapper.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_HeadTapper.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_HeadTapper.BackgroundColor3 = Theme.Sidebar
SettingsPage_HeadTapper.BorderSizePixel = 0
SettingsPage_HeadTapper.Visible = false
SettingsPage_HeadTapper.Parent = Content

local SettingsCorner_HeadTapper = Instance.new("UICorner")
SettingsCorner_HeadTapper.CornerRadius = UDim.new(0, 10)
SettingsCorner_HeadTapper.Parent = SettingsPage_HeadTapper

local SettingsHeader_HeadTapper = Instance.new("Frame")
SettingsHeader_HeadTapper.Name = "Header"
SettingsHeader_HeadTapper.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_HeadTapper.BackgroundTransparency = 1
SettingsHeader_HeadTapper.Parent = SettingsPage_HeadTapper

local BackBtn_HeadTapper = Instance.new("TextButton")
BackBtn_HeadTapper.Name = "BackButton"
BackBtn_HeadTapper.Size = UDim2.new(0, 32, 0, 28)
BackBtn_HeadTapper.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_HeadTapper.BackgroundColor3 = Theme.Card
BackBtn_HeadTapper.TextColor3 = Theme.Text
BackBtn_HeadTapper.Font = Enum.Font.GothamBold
BackBtn_HeadTapper.Text = "<"
BackBtn_HeadTapper.TextSize = 14
BackBtn_HeadTapper.Parent = SettingsHeader_HeadTapper

local BackCorner_HeadTapper = Instance.new("UICorner")
BackCorner_HeadTapper.CornerRadius = UDim.new(0, 6)
BackCorner_HeadTapper.Parent = BackBtn_HeadTapper

local HeaderTitle_HeadTapper = Instance.new("TextLabel")
HeaderTitle_HeadTapper.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_HeadTapper.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_HeadTapper.BackgroundTransparency = 1
HeaderTitle_HeadTapper.Font = Enum.Font.GothamBold
HeaderTitle_HeadTapper.Text = "HeadTapper Settings"
HeaderTitle_HeadTapper.TextColor3 = Theme.Text
HeaderTitle_HeadTapper.TextSize = 14
HeaderTitle_HeadTapper.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_HeadTapper.Parent = SettingsHeader_HeadTapper

local DescLabel_HeadTapper = Instance.new("TextLabel")
DescLabel_HeadTapper.Size = UDim2.new(1, -24, 0, 36)
DescLabel_HeadTapper.Position = UDim2.new(0, 12, 0, 44)
DescLabel_HeadTapper.BackgroundTransparency = 1
DescLabel_HeadTapper.Font = Enum.Font.Gotham
DescLabel_HeadTapper.Text = 'Detects enemy player heads beneath character and auto-bounces off them.'
DescLabel_HeadTapper.TextColor3 = Theme.SubText
DescLabel_HeadTapper.TextSize = 11
DescLabel_HeadTapper.TextWrapped = true
DescLabel_HeadTapper.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_HeadTapper.Parent = SettingsPage_HeadTapper

local OptionsContainer_HeadTapper = Instance.new("ScrollingFrame")
OptionsContainer_HeadTapper.Name = "Options"
OptionsContainer_HeadTapper.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_HeadTapper.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_HeadTapper.BackgroundTransparency = 1
OptionsContainer_HeadTapper.ScrollBarThickness = 3
OptionsContainer_HeadTapper.Parent = SettingsPage_HeadTapper

local OptionsList_HeadTapper = Instance.new("UIListLayout")
OptionsList_HeadTapper.Padding = UDim.new(0, 8)
OptionsList_HeadTapper.Parent = OptionsContainer_HeadTapper


-- Option: HeadTapper.BouncePower
local OptRow_HeadTapper_BouncePower = Instance.new("Frame")
OptRow_HeadTapper_BouncePower.Name = "Row_BouncePower"
OptRow_HeadTapper_BouncePower.Size = UDim2.new(1, -8, 0, 38)
OptRow_HeadTapper_BouncePower.BackgroundColor3 = Theme.Card
OptRow_HeadTapper_BouncePower.Parent = OptionsContainer_HeadTapper

local OptCorner_HeadTapper_BouncePower = Instance.new("UICorner")
OptCorner_HeadTapper_BouncePower.CornerRadius = UDim.new(0, 6)
OptCorner_HeadTapper_BouncePower.Parent = OptRow_HeadTapper_BouncePower

local OptTitle_HeadTapper_BouncePower = Instance.new("TextLabel")
OptTitle_HeadTapper_BouncePower.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_HeadTapper_BouncePower.Position = UDim2.new(0, 10, 0, 0)
OptTitle_HeadTapper_BouncePower.BackgroundTransparency = 1
OptTitle_HeadTapper_BouncePower.Font = Enum.Font.Gotham
OptTitle_HeadTapper_BouncePower.Text = "BouncePower"
OptTitle_HeadTapper_BouncePower.TextColor3 = Theme.Text
OptTitle_HeadTapper_BouncePower.TextSize = 12
OptTitle_HeadTapper_BouncePower.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_HeadTapper_BouncePower.Parent = OptRow_HeadTapper_BouncePower


local OptInput_HeadTapper_BouncePower = Instance.new("TextBox")
OptInput_HeadTapper_BouncePower.Size = UDim2.new(0, 60, 0, 22)
OptInput_HeadTapper_BouncePower.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_HeadTapper_BouncePower.BackgroundColor3 = Theme.CardHover
OptInput_HeadTapper_BouncePower.TextColor3 = Theme.Accent
OptInput_HeadTapper_BouncePower.Font = Enum.Font.GothamBold
OptInput_HeadTapper_BouncePower.Text = tostring(ModuleState["HeadTapper"].Settings.BouncePower)
OptInput_HeadTapper_BouncePower.TextSize = 11
OptInput_HeadTapper_BouncePower.Parent = OptRow_HeadTapper_BouncePower

local OptInputCorner_HeadTapper_BouncePower = Instance.new("UICorner")
OptInputCorner_HeadTapper_BouncePower.CornerRadius = UDim.new(0, 4)
OptInputCorner_HeadTapper_BouncePower.Parent = OptInput_HeadTapper_BouncePower

OptInput_HeadTapper_BouncePower.FocusLost:Connect(function()
    local n = tonumber(OptInput_HeadTapper_BouncePower.Text)
    if n then
        ModuleState["HeadTapper"].Settings.BouncePower = n
        ShowToast("HeadTapper BouncePower set to " .. tostring(n))
    else
        OptInput_HeadTapper_BouncePower.Text = tostring(ModuleState["HeadTapper"].Settings.BouncePower)
    end
end)


-- Module Event Connections for HeadTapper
ToggleBtn_HeadTapper.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["HeadTapper"].Enabled = not ModuleState["HeadTapper"].Enabled
    ToggleBtn_HeadTapper.BackgroundColor3 = ModuleState["HeadTapper"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_HeadTapper.Text = ModuleState["HeadTapper"].Enabled and "ON" or "OFF"
    ShowToast("HeadTapper: " .. (ModuleState["HeadTapper"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_HeadTapper.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_movement.Visible = false
    SettingsPage_HeadTapper.Visible = true
end)

BackBtn_HeadTapper.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_HeadTapper.Visible = false
    CategoryScroll_movement.Visible = true
end)

ModuleCards["HeadTapper"] = Card_HeadTapper
ModuleSettingsPages["HeadTapper"] = SettingsPage_HeadTapper


-- --------------------------------------------------------------------------------
-- MODULE: BlockHelper (MOVEMENT)
-- --------------------------------------------------------------------------------
local Card_BlockHelper = Instance.new("Frame")
Card_BlockHelper.Name = "BlockHelperCard"
Card_BlockHelper.Size = UDim2.new(1, -8, 0, 44)
Card_BlockHelper.BackgroundColor3 = Theme.Card
Card_BlockHelper.BorderSizePixel = 0
Card_BlockHelper.Parent = CategoryScroll_movement

local Corner_BlockHelper = Instance.new("UICorner")
Corner_BlockHelper.CornerRadius = UDim.new(0, 8)
Corner_BlockHelper.Parent = Card_BlockHelper

local Stroke_BlockHelper = Instance.new("UIStroke")
Stroke_BlockHelper.Color = Theme.Border
Stroke_BlockHelper.Thickness = 1
Stroke_BlockHelper.Parent = Card_BlockHelper

local Label_BlockHelper = Instance.new("TextLabel")
Label_BlockHelper.Name = "BlockHelperLabel"
Label_BlockHelper.Size = UDim2.new(0.6, 0, 1, 0)
Label_BlockHelper.Position = UDim2.new(0, 14, 0, 0)
Label_BlockHelper.BackgroundTransparency = 1
Label_BlockHelper.Font = Enum.Font.GothamMedium
Label_BlockHelper.Text = "BlockHelper"
Label_BlockHelper.TextColor3 = Theme.Text
Label_BlockHelper.TextSize = 13
Label_BlockHelper.TextXAlignment = Enum.TextXAlignment.Left
Label_BlockHelper.Parent = Card_BlockHelper

local ToggleBtn_BlockHelper = Instance.new("TextButton")
ToggleBtn_BlockHelper.Name = "BlockHelperToggle"
ToggleBtn_BlockHelper.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_BlockHelper.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_BlockHelper.BackgroundColor3 = Theme.CardHover
ToggleBtn_BlockHelper.TextColor3 = Theme.Text
ToggleBtn_BlockHelper.Font = Enum.Font.GothamBold
ToggleBtn_BlockHelper.Text = "OFF"
ToggleBtn_BlockHelper.TextSize = 11
ToggleBtn_BlockHelper.Parent = Card_BlockHelper

local ToggleCorner_BlockHelper = Instance.new("UICorner")
ToggleCorner_BlockHelper.CornerRadius = UDim.new(0, 6)
ToggleCorner_BlockHelper.Parent = ToggleBtn_BlockHelper

local GearBtn_BlockHelper = Instance.new("TextButton")
GearBtn_BlockHelper.Name = "BlockHelperGear"
GearBtn_BlockHelper.Size = UDim2.new(0, 28, 0, 24)
GearBtn_BlockHelper.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_BlockHelper.BackgroundColor3 = Theme.CardHover
GearBtn_BlockHelper.TextColor3 = Theme.SubText
GearBtn_BlockHelper.Font = Enum.Font.Gotham
GearBtn_BlockHelper.Text = "⚙"
GearBtn_BlockHelper.TextSize = 14
GearBtn_BlockHelper.Parent = Card_BlockHelper

local GearCorner_BlockHelper = Instance.new("UICorner")
GearCorner_BlockHelper.CornerRadius = UDim.new(0, 6)
GearCorner_BlockHelper.Parent = GearBtn_BlockHelper

-- Dedicated Settings Page for BlockHelper
local SettingsPage_BlockHelper = Instance.new("Frame")
SettingsPage_BlockHelper.Name = "BlockHelperSettingsPage"
SettingsPage_BlockHelper.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_BlockHelper.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_BlockHelper.BackgroundColor3 = Theme.Sidebar
SettingsPage_BlockHelper.BorderSizePixel = 0
SettingsPage_BlockHelper.Visible = false
SettingsPage_BlockHelper.Parent = Content

local SettingsCorner_BlockHelper = Instance.new("UICorner")
SettingsCorner_BlockHelper.CornerRadius = UDim.new(0, 10)
SettingsCorner_BlockHelper.Parent = SettingsPage_BlockHelper

local SettingsHeader_BlockHelper = Instance.new("Frame")
SettingsHeader_BlockHelper.Name = "Header"
SettingsHeader_BlockHelper.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_BlockHelper.BackgroundTransparency = 1
SettingsHeader_BlockHelper.Parent = SettingsPage_BlockHelper

local BackBtn_BlockHelper = Instance.new("TextButton")
BackBtn_BlockHelper.Name = "BackButton"
BackBtn_BlockHelper.Size = UDim2.new(0, 32, 0, 28)
BackBtn_BlockHelper.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_BlockHelper.BackgroundColor3 = Theme.Card
BackBtn_BlockHelper.TextColor3 = Theme.Text
BackBtn_BlockHelper.Font = Enum.Font.GothamBold
BackBtn_BlockHelper.Text = "<"
BackBtn_BlockHelper.TextSize = 14
BackBtn_BlockHelper.Parent = SettingsHeader_BlockHelper

local BackCorner_BlockHelper = Instance.new("UICorner")
BackCorner_BlockHelper.CornerRadius = UDim.new(0, 6)
BackCorner_BlockHelper.Parent = BackBtn_BlockHelper

local HeaderTitle_BlockHelper = Instance.new("TextLabel")
HeaderTitle_BlockHelper.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_BlockHelper.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_BlockHelper.BackgroundTransparency = 1
HeaderTitle_BlockHelper.Font = Enum.Font.GothamBold
HeaderTitle_BlockHelper.Text = "BlockHelper Settings"
HeaderTitle_BlockHelper.TextColor3 = Theme.Text
HeaderTitle_BlockHelper.TextSize = 14
HeaderTitle_BlockHelper.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_BlockHelper.Parent = SettingsHeader_BlockHelper

local DescLabel_BlockHelper = Instance.new("TextLabel")
DescLabel_BlockHelper.Size = UDim2.new(1, -24, 0, 36)
DescLabel_BlockHelper.Position = UDim2.new(0, 12, 0, 44)
DescLabel_BlockHelper.BackgroundTransparency = 1
DescLabel_BlockHelper.Font = Enum.Font.Gotham
DescLabel_BlockHelper.Text = 'Assists with block placement and hitbox positioning during defense.'
DescLabel_BlockHelper.TextColor3 = Theme.SubText
DescLabel_BlockHelper.TextSize = 11
DescLabel_BlockHelper.TextWrapped = true
DescLabel_BlockHelper.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_BlockHelper.Parent = SettingsPage_BlockHelper

local OptionsContainer_BlockHelper = Instance.new("ScrollingFrame")
OptionsContainer_BlockHelper.Name = "Options"
OptionsContainer_BlockHelper.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_BlockHelper.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_BlockHelper.BackgroundTransparency = 1
OptionsContainer_BlockHelper.ScrollBarThickness = 3
OptionsContainer_BlockHelper.Parent = SettingsPage_BlockHelper

local OptionsList_BlockHelper = Instance.new("UIListLayout")
OptionsList_BlockHelper.Padding = UDim.new(0, 8)
OptionsList_BlockHelper.Parent = OptionsContainer_BlockHelper


-- Option: BlockHelper.SnapGrid
local OptRow_BlockHelper_SnapGrid = Instance.new("Frame")
OptRow_BlockHelper_SnapGrid.Name = "Row_SnapGrid"
OptRow_BlockHelper_SnapGrid.Size = UDim2.new(1, -8, 0, 38)
OptRow_BlockHelper_SnapGrid.BackgroundColor3 = Theme.Card
OptRow_BlockHelper_SnapGrid.Parent = OptionsContainer_BlockHelper

local OptCorner_BlockHelper_SnapGrid = Instance.new("UICorner")
OptCorner_BlockHelper_SnapGrid.CornerRadius = UDim.new(0, 6)
OptCorner_BlockHelper_SnapGrid.Parent = OptRow_BlockHelper_SnapGrid

local OptTitle_BlockHelper_SnapGrid = Instance.new("TextLabel")
OptTitle_BlockHelper_SnapGrid.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_BlockHelper_SnapGrid.Position = UDim2.new(0, 10, 0, 0)
OptTitle_BlockHelper_SnapGrid.BackgroundTransparency = 1
OptTitle_BlockHelper_SnapGrid.Font = Enum.Font.Gotham
OptTitle_BlockHelper_SnapGrid.Text = "SnapGrid"
OptTitle_BlockHelper_SnapGrid.TextColor3 = Theme.Text
OptTitle_BlockHelper_SnapGrid.TextSize = 12
OptTitle_BlockHelper_SnapGrid.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_BlockHelper_SnapGrid.Parent = OptRow_BlockHelper_SnapGrid


local OptInput_BlockHelper_SnapGrid = Instance.new("TextBox")
OptInput_BlockHelper_SnapGrid.Size = UDim2.new(0, 60, 0, 22)
OptInput_BlockHelper_SnapGrid.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_BlockHelper_SnapGrid.BackgroundColor3 = Theme.CardHover
OptInput_BlockHelper_SnapGrid.TextColor3 = Theme.Accent
OptInput_BlockHelper_SnapGrid.Font = Enum.Font.GothamBold
OptInput_BlockHelper_SnapGrid.Text = tostring(ModuleState["BlockHelper"].Settings.SnapGrid)
OptInput_BlockHelper_SnapGrid.TextSize = 11
OptInput_BlockHelper_SnapGrid.Parent = OptRow_BlockHelper_SnapGrid

local OptInputCorner_BlockHelper_SnapGrid = Instance.new("UICorner")
OptInputCorner_BlockHelper_SnapGrid.CornerRadius = UDim.new(0, 4)
OptInputCorner_BlockHelper_SnapGrid.Parent = OptInput_BlockHelper_SnapGrid

OptInput_BlockHelper_SnapGrid.FocusLost:Connect(function()
    local n = tonumber(OptInput_BlockHelper_SnapGrid.Text)
    if n then
        ModuleState["BlockHelper"].Settings.SnapGrid = n
        ShowToast("BlockHelper SnapGrid set to " .. tostring(n))
    else
        OptInput_BlockHelper_SnapGrid.Text = tostring(ModuleState["BlockHelper"].Settings.SnapGrid)
    end
end)


-- Option: BlockHelper.AutoPlace
local OptRow_BlockHelper_AutoPlace = Instance.new("Frame")
OptRow_BlockHelper_AutoPlace.Name = "Row_AutoPlace"
OptRow_BlockHelper_AutoPlace.Size = UDim2.new(1, -8, 0, 38)
OptRow_BlockHelper_AutoPlace.BackgroundColor3 = Theme.Card
OptRow_BlockHelper_AutoPlace.Parent = OptionsContainer_BlockHelper

local OptCorner_BlockHelper_AutoPlace = Instance.new("UICorner")
OptCorner_BlockHelper_AutoPlace.CornerRadius = UDim.new(0, 6)
OptCorner_BlockHelper_AutoPlace.Parent = OptRow_BlockHelper_AutoPlace

local OptTitle_BlockHelper_AutoPlace = Instance.new("TextLabel")
OptTitle_BlockHelper_AutoPlace.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_BlockHelper_AutoPlace.Position = UDim2.new(0, 10, 0, 0)
OptTitle_BlockHelper_AutoPlace.BackgroundTransparency = 1
OptTitle_BlockHelper_AutoPlace.Font = Enum.Font.Gotham
OptTitle_BlockHelper_AutoPlace.Text = "AutoPlace"
OptTitle_BlockHelper_AutoPlace.TextColor3 = Theme.Text
OptTitle_BlockHelper_AutoPlace.TextSize = 12
OptTitle_BlockHelper_AutoPlace.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_BlockHelper_AutoPlace.Parent = OptRow_BlockHelper_AutoPlace


local OptBtn_BlockHelper_AutoPlace = Instance.new("TextButton")
OptBtn_BlockHelper_AutoPlace.Size = UDim2.new(0, 40, 0, 22)
OptBtn_BlockHelper_AutoPlace.Position = UDim2.new(1, -50, 0.5, -11)
OptBtn_BlockHelper_AutoPlace.BackgroundColor3 = ModuleState["BlockHelper"].Settings.AutoPlace and Theme.Accent or Theme.CardHover
OptBtn_BlockHelper_AutoPlace.TextColor3 = Theme.Text
OptBtn_BlockHelper_AutoPlace.Font = Enum.Font.GothamBold
OptBtn_BlockHelper_AutoPlace.Text = ModuleState["BlockHelper"].Settings.AutoPlace and "ON" or "OFF"
OptBtn_BlockHelper_AutoPlace.TextSize = 10
OptBtn_BlockHelper_AutoPlace.Parent = OptRow_BlockHelper_AutoPlace

local OptBtnCorner_BlockHelper_AutoPlace = Instance.new("UICorner")
OptBtnCorner_BlockHelper_AutoPlace.CornerRadius = UDim.new(0, 4)
OptBtnCorner_BlockHelper_AutoPlace.Parent = OptBtn_BlockHelper_AutoPlace

OptBtn_BlockHelper_AutoPlace.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["BlockHelper"].Settings.AutoPlace = not ModuleState["BlockHelper"].Settings.AutoPlace
    OptBtn_BlockHelper_AutoPlace.BackgroundColor3 = ModuleState["BlockHelper"].Settings.AutoPlace and Theme.Accent or Theme.CardHover
    OptBtn_BlockHelper_AutoPlace.Text = ModuleState["BlockHelper"].Settings.AutoPlace and "ON" or "OFF"
end)


-- Module Event Connections for BlockHelper
ToggleBtn_BlockHelper.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["BlockHelper"].Enabled = not ModuleState["BlockHelper"].Enabled
    ToggleBtn_BlockHelper.BackgroundColor3 = ModuleState["BlockHelper"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_BlockHelper.Text = ModuleState["BlockHelper"].Enabled and "ON" or "OFF"
    ShowToast("BlockHelper: " .. (ModuleState["BlockHelper"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_BlockHelper.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_movement.Visible = false
    SettingsPage_BlockHelper.Visible = true
end)

BackBtn_BlockHelper.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_BlockHelper.Visible = false
    CategoryScroll_movement.Visible = true
end)

ModuleCards["BlockHelper"] = Card_BlockHelper
ModuleSettingsPages["BlockHelper"] = SettingsPage_BlockHelper


-- --------------------------------------------------------------------------------
-- MODULE: Speed (MOVEMENT)
-- --------------------------------------------------------------------------------
local Card_Speed = Instance.new("Frame")
Card_Speed.Name = "SpeedCard"
Card_Speed.Size = UDim2.new(1, -8, 0, 44)
Card_Speed.BackgroundColor3 = Theme.Card
Card_Speed.BorderSizePixel = 0
Card_Speed.Parent = CategoryScroll_movement

local Corner_Speed = Instance.new("UICorner")
Corner_Speed.CornerRadius = UDim.new(0, 8)
Corner_Speed.Parent = Card_Speed

local Stroke_Speed = Instance.new("UIStroke")
Stroke_Speed.Color = Theme.Border
Stroke_Speed.Thickness = 1
Stroke_Speed.Parent = Card_Speed

local Label_Speed = Instance.new("TextLabel")
Label_Speed.Name = "SpeedLabel"
Label_Speed.Size = UDim2.new(0.6, 0, 1, 0)
Label_Speed.Position = UDim2.new(0, 14, 0, 0)
Label_Speed.BackgroundTransparency = 1
Label_Speed.Font = Enum.Font.GothamMedium
Label_Speed.Text = "Speed"
Label_Speed.TextColor3 = Theme.Text
Label_Speed.TextSize = 13
Label_Speed.TextXAlignment = Enum.TextXAlignment.Left
Label_Speed.Parent = Card_Speed

local ToggleBtn_Speed = Instance.new("TextButton")
ToggleBtn_Speed.Name = "SpeedToggle"
ToggleBtn_Speed.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_Speed.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_Speed.BackgroundColor3 = Theme.CardHover
ToggleBtn_Speed.TextColor3 = Theme.Text
ToggleBtn_Speed.Font = Enum.Font.GothamBold
ToggleBtn_Speed.Text = "OFF"
ToggleBtn_Speed.TextSize = 11
ToggleBtn_Speed.Parent = Card_Speed

local ToggleCorner_Speed = Instance.new("UICorner")
ToggleCorner_Speed.CornerRadius = UDim.new(0, 6)
ToggleCorner_Speed.Parent = ToggleBtn_Speed

local GearBtn_Speed = Instance.new("TextButton")
GearBtn_Speed.Name = "SpeedGear"
GearBtn_Speed.Size = UDim2.new(0, 28, 0, 24)
GearBtn_Speed.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_Speed.BackgroundColor3 = Theme.CardHover
GearBtn_Speed.TextColor3 = Theme.SubText
GearBtn_Speed.Font = Enum.Font.Gotham
GearBtn_Speed.Text = "⚙"
GearBtn_Speed.TextSize = 14
GearBtn_Speed.Parent = Card_Speed

local GearCorner_Speed = Instance.new("UICorner")
GearCorner_Speed.CornerRadius = UDim.new(0, 6)
GearCorner_Speed.Parent = GearBtn_Speed

-- Dedicated Settings Page for Speed
local SettingsPage_Speed = Instance.new("Frame")
SettingsPage_Speed.Name = "SpeedSettingsPage"
SettingsPage_Speed.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_Speed.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_Speed.BackgroundColor3 = Theme.Sidebar
SettingsPage_Speed.BorderSizePixel = 0
SettingsPage_Speed.Visible = false
SettingsPage_Speed.Parent = Content

local SettingsCorner_Speed = Instance.new("UICorner")
SettingsCorner_Speed.CornerRadius = UDim.new(0, 10)
SettingsCorner_Speed.Parent = SettingsPage_Speed

local SettingsHeader_Speed = Instance.new("Frame")
SettingsHeader_Speed.Name = "Header"
SettingsHeader_Speed.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_Speed.BackgroundTransparency = 1
SettingsHeader_Speed.Parent = SettingsPage_Speed

local BackBtn_Speed = Instance.new("TextButton")
BackBtn_Speed.Name = "BackButton"
BackBtn_Speed.Size = UDim2.new(0, 32, 0, 28)
BackBtn_Speed.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_Speed.BackgroundColor3 = Theme.Card
BackBtn_Speed.TextColor3 = Theme.Text
BackBtn_Speed.Font = Enum.Font.GothamBold
BackBtn_Speed.Text = "<"
BackBtn_Speed.TextSize = 14
BackBtn_Speed.Parent = SettingsHeader_Speed

local BackCorner_Speed = Instance.new("UICorner")
BackCorner_Speed.CornerRadius = UDim.new(0, 6)
BackCorner_Speed.Parent = BackBtn_Speed

local HeaderTitle_Speed = Instance.new("TextLabel")
HeaderTitle_Speed.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_Speed.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_Speed.BackgroundTransparency = 1
HeaderTitle_Speed.Font = Enum.Font.GothamBold
HeaderTitle_Speed.Text = "Speed Settings"
HeaderTitle_Speed.TextColor3 = Theme.Text
HeaderTitle_Speed.TextSize = 14
HeaderTitle_Speed.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_Speed.Parent = SettingsHeader_Speed

local DescLabel_Speed = Instance.new("TextLabel")
DescLabel_Speed.Size = UDim2.new(1, -24, 0, 36)
DescLabel_Speed.Position = UDim2.new(0, 12, 0, 44)
DescLabel_Speed.BackgroundTransparency = 1
DescLabel_Speed.Font = Enum.Font.Gotham
DescLabel_Speed.Text = 'Custom WalkSpeed modifier for character movement.'
DescLabel_Speed.TextColor3 = Theme.SubText
DescLabel_Speed.TextSize = 11
DescLabel_Speed.TextWrapped = true
DescLabel_Speed.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_Speed.Parent = SettingsPage_Speed

local OptionsContainer_Speed = Instance.new("ScrollingFrame")
OptionsContainer_Speed.Name = "Options"
OptionsContainer_Speed.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_Speed.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_Speed.BackgroundTransparency = 1
OptionsContainer_Speed.ScrollBarThickness = 3
OptionsContainer_Speed.Parent = SettingsPage_Speed

local OptionsList_Speed = Instance.new("UIListLayout")
OptionsList_Speed.Padding = UDim.new(0, 8)
OptionsList_Speed.Parent = OptionsContainer_Speed


-- Option: Speed.Value
local OptRow_Speed_Value = Instance.new("Frame")
OptRow_Speed_Value.Name = "Row_Value"
OptRow_Speed_Value.Size = UDim2.new(1, -8, 0, 38)
OptRow_Speed_Value.BackgroundColor3 = Theme.Card
OptRow_Speed_Value.Parent = OptionsContainer_Speed

local OptCorner_Speed_Value = Instance.new("UICorner")
OptCorner_Speed_Value.CornerRadius = UDim.new(0, 6)
OptCorner_Speed_Value.Parent = OptRow_Speed_Value

local OptTitle_Speed_Value = Instance.new("TextLabel")
OptTitle_Speed_Value.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Speed_Value.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Speed_Value.BackgroundTransparency = 1
OptTitle_Speed_Value.Font = Enum.Font.Gotham
OptTitle_Speed_Value.Text = "Value"
OptTitle_Speed_Value.TextColor3 = Theme.Text
OptTitle_Speed_Value.TextSize = 12
OptTitle_Speed_Value.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Speed_Value.Parent = OptRow_Speed_Value


local OptInput_Speed_Value = Instance.new("TextBox")
OptInput_Speed_Value.Size = UDim2.new(0, 60, 0, 22)
OptInput_Speed_Value.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Speed_Value.BackgroundColor3 = Theme.CardHover
OptInput_Speed_Value.TextColor3 = Theme.Accent
OptInput_Speed_Value.Font = Enum.Font.GothamBold
OptInput_Speed_Value.Text = tostring(ModuleState["Speed"].Settings.Value)
OptInput_Speed_Value.TextSize = 11
OptInput_Speed_Value.Parent = OptRow_Speed_Value

local OptInputCorner_Speed_Value = Instance.new("UICorner")
OptInputCorner_Speed_Value.CornerRadius = UDim.new(0, 4)
OptInputCorner_Speed_Value.Parent = OptInput_Speed_Value

OptInput_Speed_Value.FocusLost:Connect(function()
    local n = tonumber(OptInput_Speed_Value.Text)
    if n then
        ModuleState["Speed"].Settings.Value = n
        ShowToast("Speed Value set to " .. tostring(n))
    else
        OptInput_Speed_Value.Text = tostring(ModuleState["Speed"].Settings.Value)
    end
end)


-- Option: Speed.BypassMethod
local OptRow_Speed_BypassMethod = Instance.new("Frame")
OptRow_Speed_BypassMethod.Name = "Row_BypassMethod"
OptRow_Speed_BypassMethod.Size = UDim2.new(1, -8, 0, 38)
OptRow_Speed_BypassMethod.BackgroundColor3 = Theme.Card
OptRow_Speed_BypassMethod.Parent = OptionsContainer_Speed

local OptCorner_Speed_BypassMethod = Instance.new("UICorner")
OptCorner_Speed_BypassMethod.CornerRadius = UDim.new(0, 6)
OptCorner_Speed_BypassMethod.Parent = OptRow_Speed_BypassMethod

local OptTitle_Speed_BypassMethod = Instance.new("TextLabel")
OptTitle_Speed_BypassMethod.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Speed_BypassMethod.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Speed_BypassMethod.BackgroundTransparency = 1
OptTitle_Speed_BypassMethod.Font = Enum.Font.Gotham
OptTitle_Speed_BypassMethod.Text = "BypassMethod"
OptTitle_Speed_BypassMethod.TextColor3 = Theme.Text
OptTitle_Speed_BypassMethod.TextSize = 12
OptTitle_Speed_BypassMethod.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Speed_BypassMethod.Parent = OptRow_Speed_BypassMethod


local OptInput_Speed_BypassMethod = Instance.new("TextBox")
OptInput_Speed_BypassMethod.Size = UDim2.new(0, 80, 0, 22)
OptInput_Speed_BypassMethod.Position = UDim2.new(1, -90, 0.5, -11)
OptInput_Speed_BypassMethod.BackgroundColor3 = Theme.CardHover
OptInput_Speed_BypassMethod.TextColor3 = Theme.Accent
OptInput_Speed_BypassMethod.Font = Enum.Font.Gotham
OptInput_Speed_BypassMethod.Text = tostring(ModuleState["Speed"].Settings.BypassMethod)
OptInput_Speed_BypassMethod.TextSize = 11
OptInput_Speed_BypassMethod.Parent = OptRow_Speed_BypassMethod

local OptInputCorner_Speed_BypassMethod = Instance.new("UICorner")
OptInputCorner_Speed_BypassMethod.CornerRadius = UDim.new(0, 4)
OptInputCorner_Speed_BypassMethod.Parent = OptInput_Speed_BypassMethod

OptInput_Speed_BypassMethod.FocusLost:Connect(function()
    ModuleState["Speed"].Settings.BypassMethod = OptInput_Speed_BypassMethod.Text
    ShowToast("Speed BypassMethod updated")
end)


-- Module Event Connections for Speed
ToggleBtn_Speed.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Speed"].Enabled = not ModuleState["Speed"].Enabled
    ToggleBtn_Speed.BackgroundColor3 = ModuleState["Speed"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_Speed.Text = ModuleState["Speed"].Enabled and "ON" or "OFF"
    ShowToast("Speed: " .. (ModuleState["Speed"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_Speed.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_movement.Visible = false
    SettingsPage_Speed.Visible = true
end)

BackBtn_Speed.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_Speed.Visible = false
    CategoryScroll_movement.Visible = true
end)

ModuleCards["Speed"] = Card_Speed
ModuleSettingsPages["Speed"] = SettingsPage_Speed


-- --------------------------------------------------------------------------------
-- MODULE: RotateSnap (MOVEMENT)
-- --------------------------------------------------------------------------------
local Card_RotateSnap = Instance.new("Frame")
Card_RotateSnap.Name = "RotateSnapCard"
Card_RotateSnap.Size = UDim2.new(1, -8, 0, 44)
Card_RotateSnap.BackgroundColor3 = Theme.Card
Card_RotateSnap.BorderSizePixel = 0
Card_RotateSnap.Parent = CategoryScroll_movement

local Corner_RotateSnap = Instance.new("UICorner")
Corner_RotateSnap.CornerRadius = UDim.new(0, 8)
Corner_RotateSnap.Parent = Card_RotateSnap

local Stroke_RotateSnap = Instance.new("UIStroke")
Stroke_RotateSnap.Color = Theme.Border
Stroke_RotateSnap.Thickness = 1
Stroke_RotateSnap.Parent = Card_RotateSnap

local Label_RotateSnap = Instance.new("TextLabel")
Label_RotateSnap.Name = "RotateSnapLabel"
Label_RotateSnap.Size = UDim2.new(0.6, 0, 1, 0)
Label_RotateSnap.Position = UDim2.new(0, 14, 0, 0)
Label_RotateSnap.BackgroundTransparency = 1
Label_RotateSnap.Font = Enum.Font.GothamMedium
Label_RotateSnap.Text = "RotateSnap"
Label_RotateSnap.TextColor3 = Theme.Text
Label_RotateSnap.TextSize = 13
Label_RotateSnap.TextXAlignment = Enum.TextXAlignment.Left
Label_RotateSnap.Parent = Card_RotateSnap

local ToggleBtn_RotateSnap = Instance.new("TextButton")
ToggleBtn_RotateSnap.Name = "RotateSnapToggle"
ToggleBtn_RotateSnap.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_RotateSnap.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_RotateSnap.BackgroundColor3 = Theme.CardHover
ToggleBtn_RotateSnap.TextColor3 = Theme.Text
ToggleBtn_RotateSnap.Font = Enum.Font.GothamBold
ToggleBtn_RotateSnap.Text = "OFF"
ToggleBtn_RotateSnap.TextSize = 11
ToggleBtn_RotateSnap.Parent = Card_RotateSnap

local ToggleCorner_RotateSnap = Instance.new("UICorner")
ToggleCorner_RotateSnap.CornerRadius = UDim.new(0, 6)
ToggleCorner_RotateSnap.Parent = ToggleBtn_RotateSnap

local GearBtn_RotateSnap = Instance.new("TextButton")
GearBtn_RotateSnap.Name = "RotateSnapGear"
GearBtn_RotateSnap.Size = UDim2.new(0, 28, 0, 24)
GearBtn_RotateSnap.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_RotateSnap.BackgroundColor3 = Theme.CardHover
GearBtn_RotateSnap.TextColor3 = Theme.SubText
GearBtn_RotateSnap.Font = Enum.Font.Gotham
GearBtn_RotateSnap.Text = "⚙"
GearBtn_RotateSnap.TextSize = 14
GearBtn_RotateSnap.Parent = Card_RotateSnap

local GearCorner_RotateSnap = Instance.new("UICorner")
GearCorner_RotateSnap.CornerRadius = UDim.new(0, 6)
GearCorner_RotateSnap.Parent = GearBtn_RotateSnap

-- Dedicated Settings Page for RotateSnap
local SettingsPage_RotateSnap = Instance.new("Frame")
SettingsPage_RotateSnap.Name = "RotateSnapSettingsPage"
SettingsPage_RotateSnap.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_RotateSnap.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_RotateSnap.BackgroundColor3 = Theme.Sidebar
SettingsPage_RotateSnap.BorderSizePixel = 0
SettingsPage_RotateSnap.Visible = false
SettingsPage_RotateSnap.Parent = Content

local SettingsCorner_RotateSnap = Instance.new("UICorner")
SettingsCorner_RotateSnap.CornerRadius = UDim.new(0, 10)
SettingsCorner_RotateSnap.Parent = SettingsPage_RotateSnap

local SettingsHeader_RotateSnap = Instance.new("Frame")
SettingsHeader_RotateSnap.Name = "Header"
SettingsHeader_RotateSnap.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_RotateSnap.BackgroundTransparency = 1
SettingsHeader_RotateSnap.Parent = SettingsPage_RotateSnap

local BackBtn_RotateSnap = Instance.new("TextButton")
BackBtn_RotateSnap.Name = "BackButton"
BackBtn_RotateSnap.Size = UDim2.new(0, 32, 0, 28)
BackBtn_RotateSnap.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_RotateSnap.BackgroundColor3 = Theme.Card
BackBtn_RotateSnap.TextColor3 = Theme.Text
BackBtn_RotateSnap.Font = Enum.Font.GothamBold
BackBtn_RotateSnap.Text = "<"
BackBtn_RotateSnap.TextSize = 14
BackBtn_RotateSnap.Parent = SettingsHeader_RotateSnap

local BackCorner_RotateSnap = Instance.new("UICorner")
BackCorner_RotateSnap.CornerRadius = UDim.new(0, 6)
BackCorner_RotateSnap.Parent = BackBtn_RotateSnap

local HeaderTitle_RotateSnap = Instance.new("TextLabel")
HeaderTitle_RotateSnap.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_RotateSnap.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_RotateSnap.BackgroundTransparency = 1
HeaderTitle_RotateSnap.Font = Enum.Font.GothamBold
HeaderTitle_RotateSnap.Text = "RotateSnap Settings"
HeaderTitle_RotateSnap.TextColor3 = Theme.Text
HeaderTitle_RotateSnap.TextSize = 14
HeaderTitle_RotateSnap.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_RotateSnap.Parent = SettingsHeader_RotateSnap

local DescLabel_RotateSnap = Instance.new("TextLabel")
DescLabel_RotateSnap.Size = UDim2.new(1, -24, 0, 36)
DescLabel_RotateSnap.Position = UDim2.new(0, 12, 0, 44)
DescLabel_RotateSnap.BackgroundTransparency = 1
DescLabel_RotateSnap.Font = Enum.Font.Gotham
DescLabel_RotateSnap.Text = 'Snaps character CFrame orientation instantaneously towards active target coordinates.'
DescLabel_RotateSnap.TextColor3 = Theme.SubText
DescLabel_RotateSnap.TextSize = 11
DescLabel_RotateSnap.TextWrapped = true
DescLabel_RotateSnap.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_RotateSnap.Parent = SettingsPage_RotateSnap

local OptionsContainer_RotateSnap = Instance.new("ScrollingFrame")
OptionsContainer_RotateSnap.Name = "Options"
OptionsContainer_RotateSnap.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_RotateSnap.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_RotateSnap.BackgroundTransparency = 1
OptionsContainer_RotateSnap.ScrollBarThickness = 3
OptionsContainer_RotateSnap.Parent = SettingsPage_RotateSnap

local OptionsList_RotateSnap = Instance.new("UIListLayout")
OptionsList_RotateSnap.Padding = UDim.new(0, 8)
OptionsList_RotateSnap.Parent = OptionsContainer_RotateSnap


-- Option: RotateSnap.Speed
local OptRow_RotateSnap_Speed = Instance.new("Frame")
OptRow_RotateSnap_Speed.Name = "Row_Speed"
OptRow_RotateSnap_Speed.Size = UDim2.new(1, -8, 0, 38)
OptRow_RotateSnap_Speed.BackgroundColor3 = Theme.Card
OptRow_RotateSnap_Speed.Parent = OptionsContainer_RotateSnap

local OptCorner_RotateSnap_Speed = Instance.new("UICorner")
OptCorner_RotateSnap_Speed.CornerRadius = UDim.new(0, 6)
OptCorner_RotateSnap_Speed.Parent = OptRow_RotateSnap_Speed

local OptTitle_RotateSnap_Speed = Instance.new("TextLabel")
OptTitle_RotateSnap_Speed.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_RotateSnap_Speed.Position = UDim2.new(0, 10, 0, 0)
OptTitle_RotateSnap_Speed.BackgroundTransparency = 1
OptTitle_RotateSnap_Speed.Font = Enum.Font.Gotham
OptTitle_RotateSnap_Speed.Text = "Speed"
OptTitle_RotateSnap_Speed.TextColor3 = Theme.Text
OptTitle_RotateSnap_Speed.TextSize = 12
OptTitle_RotateSnap_Speed.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_RotateSnap_Speed.Parent = OptRow_RotateSnap_Speed


local OptInput_RotateSnap_Speed = Instance.new("TextBox")
OptInput_RotateSnap_Speed.Size = UDim2.new(0, 60, 0, 22)
OptInput_RotateSnap_Speed.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_RotateSnap_Speed.BackgroundColor3 = Theme.CardHover
OptInput_RotateSnap_Speed.TextColor3 = Theme.Accent
OptInput_RotateSnap_Speed.Font = Enum.Font.GothamBold
OptInput_RotateSnap_Speed.Text = tostring(ModuleState["RotateSnap"].Settings.Speed)
OptInput_RotateSnap_Speed.TextSize = 11
OptInput_RotateSnap_Speed.Parent = OptRow_RotateSnap_Speed

local OptInputCorner_RotateSnap_Speed = Instance.new("UICorner")
OptInputCorner_RotateSnap_Speed.CornerRadius = UDim.new(0, 4)
OptInputCorner_RotateSnap_Speed.Parent = OptInput_RotateSnap_Speed

OptInput_RotateSnap_Speed.FocusLost:Connect(function()
    local n = tonumber(OptInput_RotateSnap_Speed.Text)
    if n then
        ModuleState["RotateSnap"].Settings.Speed = n
        ShowToast("RotateSnap Speed set to " .. tostring(n))
    else
        OptInput_RotateSnap_Speed.Text = tostring(ModuleState["RotateSnap"].Settings.Speed)
    end
end)


-- Module Event Connections for RotateSnap
ToggleBtn_RotateSnap.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["RotateSnap"].Enabled = not ModuleState["RotateSnap"].Enabled
    ToggleBtn_RotateSnap.BackgroundColor3 = ModuleState["RotateSnap"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_RotateSnap.Text = ModuleState["RotateSnap"].Enabled and "ON" or "OFF"
    ShowToast("RotateSnap: " .. (ModuleState["RotateSnap"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_RotateSnap.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_movement.Visible = false
    SettingsPage_RotateSnap.Visible = true
end)

BackBtn_RotateSnap.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_RotateSnap.Visible = false
    CategoryScroll_movement.Visible = true
end)

ModuleCards["RotateSnap"] = Card_RotateSnap
ModuleSettingsPages["RotateSnap"] = SettingsPage_RotateSnap


-- --------------------------------------------------------------------------------
-- MODULE: ddnoobz (MOVEMENT)
-- --------------------------------------------------------------------------------
local Card_ddnoobz = Instance.new("Frame")
Card_ddnoobz.Name = "ddnoobzCard"
Card_ddnoobz.Size = UDim2.new(1, -8, 0, 44)
Card_ddnoobz.BackgroundColor3 = Theme.Card
Card_ddnoobz.BorderSizePixel = 0
Card_ddnoobz.Parent = CategoryScroll_movement

local Corner_ddnoobz = Instance.new("UICorner")
Corner_ddnoobz.CornerRadius = UDim.new(0, 8)
Corner_ddnoobz.Parent = Card_ddnoobz

local Stroke_ddnoobz = Instance.new("UIStroke")
Stroke_ddnoobz.Color = Theme.Border
Stroke_ddnoobz.Thickness = 1
Stroke_ddnoobz.Parent = Card_ddnoobz

local Label_ddnoobz = Instance.new("TextLabel")
Label_ddnoobz.Name = "ddnoobzLabel"
Label_ddnoobz.Size = UDim2.new(0.6, 0, 1, 0)
Label_ddnoobz.Position = UDim2.new(0, 14, 0, 0)
Label_ddnoobz.BackgroundTransparency = 1
Label_ddnoobz.Font = Enum.Font.GothamMedium
Label_ddnoobz.Text = "ddnoobz"
Label_ddnoobz.TextColor3 = Theme.Text
Label_ddnoobz.TextSize = 13
Label_ddnoobz.TextXAlignment = Enum.TextXAlignment.Left
Label_ddnoobz.Parent = Card_ddnoobz

local ToggleBtn_ddnoobz = Instance.new("TextButton")
ToggleBtn_ddnoobz.Name = "ddnoobzToggle"
ToggleBtn_ddnoobz.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_ddnoobz.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_ddnoobz.BackgroundColor3 = Theme.CardHover
ToggleBtn_ddnoobz.TextColor3 = Theme.Text
ToggleBtn_ddnoobz.Font = Enum.Font.GothamBold
ToggleBtn_ddnoobz.Text = "OFF"
ToggleBtn_ddnoobz.TextSize = 11
ToggleBtn_ddnoobz.Parent = Card_ddnoobz

local ToggleCorner_ddnoobz = Instance.new("UICorner")
ToggleCorner_ddnoobz.CornerRadius = UDim.new(0, 6)
ToggleCorner_ddnoobz.Parent = ToggleBtn_ddnoobz

local GearBtn_ddnoobz = Instance.new("TextButton")
GearBtn_ddnoobz.Name = "ddnoobzGear"
GearBtn_ddnoobz.Size = UDim2.new(0, 28, 0, 24)
GearBtn_ddnoobz.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_ddnoobz.BackgroundColor3 = Theme.CardHover
GearBtn_ddnoobz.TextColor3 = Theme.SubText
GearBtn_ddnoobz.Font = Enum.Font.Gotham
GearBtn_ddnoobz.Text = "⚙"
GearBtn_ddnoobz.TextSize = 14
GearBtn_ddnoobz.Parent = Card_ddnoobz

local GearCorner_ddnoobz = Instance.new("UICorner")
GearCorner_ddnoobz.CornerRadius = UDim.new(0, 6)
GearCorner_ddnoobz.Parent = GearBtn_ddnoobz

-- Dedicated Settings Page for ddnoobz
local SettingsPage_ddnoobz = Instance.new("Frame")
SettingsPage_ddnoobz.Name = "ddnoobzSettingsPage"
SettingsPage_ddnoobz.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_ddnoobz.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_ddnoobz.BackgroundColor3 = Theme.Sidebar
SettingsPage_ddnoobz.BorderSizePixel = 0
SettingsPage_ddnoobz.Visible = false
SettingsPage_ddnoobz.Parent = Content

local SettingsCorner_ddnoobz = Instance.new("UICorner")
SettingsCorner_ddnoobz.CornerRadius = UDim.new(0, 10)
SettingsCorner_ddnoobz.Parent = SettingsPage_ddnoobz

local SettingsHeader_ddnoobz = Instance.new("Frame")
SettingsHeader_ddnoobz.Name = "Header"
SettingsHeader_ddnoobz.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_ddnoobz.BackgroundTransparency = 1
SettingsHeader_ddnoobz.Parent = SettingsPage_ddnoobz

local BackBtn_ddnoobz = Instance.new("TextButton")
BackBtn_ddnoobz.Name = "BackButton"
BackBtn_ddnoobz.Size = UDim2.new(0, 32, 0, 28)
BackBtn_ddnoobz.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_ddnoobz.BackgroundColor3 = Theme.Card
BackBtn_ddnoobz.TextColor3 = Theme.Text
BackBtn_ddnoobz.Font = Enum.Font.GothamBold
BackBtn_ddnoobz.Text = "<"
BackBtn_ddnoobz.TextSize = 14
BackBtn_ddnoobz.Parent = SettingsHeader_ddnoobz

local BackCorner_ddnoobz = Instance.new("UICorner")
BackCorner_ddnoobz.CornerRadius = UDim.new(0, 6)
BackCorner_ddnoobz.Parent = BackBtn_ddnoobz

local HeaderTitle_ddnoobz = Instance.new("TextLabel")
HeaderTitle_ddnoobz.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_ddnoobz.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_ddnoobz.BackgroundTransparency = 1
HeaderTitle_ddnoobz.Font = Enum.Font.GothamBold
HeaderTitle_ddnoobz.Text = "ddnoobz Settings"
HeaderTitle_ddnoobz.TextColor3 = Theme.Text
HeaderTitle_ddnoobz.TextSize = 14
HeaderTitle_ddnoobz.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_ddnoobz.Parent = SettingsHeader_ddnoobz

local DescLabel_ddnoobz = Instance.new("TextLabel")
DescLabel_ddnoobz.Size = UDim2.new(1, -24, 0, 36)
DescLabel_ddnoobz.Position = UDim2.new(0, 12, 0, 44)
DescLabel_ddnoobz.BackgroundTransparency = 1
DescLabel_ddnoobz.Font = Enum.Font.Gotham
DescLabel_ddnoobz.Text = 'Specialized dual-account synchronized movement exploit.'
DescLabel_ddnoobz.TextColor3 = Theme.SubText
DescLabel_ddnoobz.TextSize = 11
DescLabel_ddnoobz.TextWrapped = true
DescLabel_ddnoobz.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_ddnoobz.Parent = SettingsPage_ddnoobz

local OptionsContainer_ddnoobz = Instance.new("ScrollingFrame")
OptionsContainer_ddnoobz.Name = "Options"
OptionsContainer_ddnoobz.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_ddnoobz.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_ddnoobz.BackgroundTransparency = 1
OptionsContainer_ddnoobz.ScrollBarThickness = 3
OptionsContainer_ddnoobz.Parent = SettingsPage_ddnoobz

local OptionsList_ddnoobz = Instance.new("UIListLayout")
OptionsList_ddnoobz.Padding = UDim.new(0, 8)
OptionsList_ddnoobz.Parent = OptionsContainer_ddnoobz


-- Option: ddnoobz.SyncPosition
local OptRow_ddnoobz_SyncPosition = Instance.new("Frame")
OptRow_ddnoobz_SyncPosition.Name = "Row_SyncPosition"
OptRow_ddnoobz_SyncPosition.Size = UDim2.new(1, -8, 0, 38)
OptRow_ddnoobz_SyncPosition.BackgroundColor3 = Theme.Card
OptRow_ddnoobz_SyncPosition.Parent = OptionsContainer_ddnoobz

local OptCorner_ddnoobz_SyncPosition = Instance.new("UICorner")
OptCorner_ddnoobz_SyncPosition.CornerRadius = UDim.new(0, 6)
OptCorner_ddnoobz_SyncPosition.Parent = OptRow_ddnoobz_SyncPosition

local OptTitle_ddnoobz_SyncPosition = Instance.new("TextLabel")
OptTitle_ddnoobz_SyncPosition.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_ddnoobz_SyncPosition.Position = UDim2.new(0, 10, 0, 0)
OptTitle_ddnoobz_SyncPosition.BackgroundTransparency = 1
OptTitle_ddnoobz_SyncPosition.Font = Enum.Font.Gotham
OptTitle_ddnoobz_SyncPosition.Text = "SyncPosition"
OptTitle_ddnoobz_SyncPosition.TextColor3 = Theme.Text
OptTitle_ddnoobz_SyncPosition.TextSize = 12
OptTitle_ddnoobz_SyncPosition.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_ddnoobz_SyncPosition.Parent = OptRow_ddnoobz_SyncPosition


local OptBtn_ddnoobz_SyncPosition = Instance.new("TextButton")
OptBtn_ddnoobz_SyncPosition.Size = UDim2.new(0, 40, 0, 22)
OptBtn_ddnoobz_SyncPosition.Position = UDim2.new(1, -50, 0.5, -11)
OptBtn_ddnoobz_SyncPosition.BackgroundColor3 = ModuleState["ddnoobz"].Settings.SyncPosition and Theme.Accent or Theme.CardHover
OptBtn_ddnoobz_SyncPosition.TextColor3 = Theme.Text
OptBtn_ddnoobz_SyncPosition.Font = Enum.Font.GothamBold
OptBtn_ddnoobz_SyncPosition.Text = ModuleState["ddnoobz"].Settings.SyncPosition and "ON" or "OFF"
OptBtn_ddnoobz_SyncPosition.TextSize = 10
OptBtn_ddnoobz_SyncPosition.Parent = OptRow_ddnoobz_SyncPosition

local OptBtnCorner_ddnoobz_SyncPosition = Instance.new("UICorner")
OptBtnCorner_ddnoobz_SyncPosition.CornerRadius = UDim.new(0, 4)
OptBtnCorner_ddnoobz_SyncPosition.Parent = OptBtn_ddnoobz_SyncPosition

OptBtn_ddnoobz_SyncPosition.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["ddnoobz"].Settings.SyncPosition = not ModuleState["ddnoobz"].Settings.SyncPosition
    OptBtn_ddnoobz_SyncPosition.BackgroundColor3 = ModuleState["ddnoobz"].Settings.SyncPosition and Theme.Accent or Theme.CardHover
    OptBtn_ddnoobz_SyncPosition.Text = ModuleState["ddnoobz"].Settings.SyncPosition and "ON" or "OFF"
end)


-- Option: ddnoobz.SyncJump
local OptRow_ddnoobz_SyncJump = Instance.new("Frame")
OptRow_ddnoobz_SyncJump.Name = "Row_SyncJump"
OptRow_ddnoobz_SyncJump.Size = UDim2.new(1, -8, 0, 38)
OptRow_ddnoobz_SyncJump.BackgroundColor3 = Theme.Card
OptRow_ddnoobz_SyncJump.Parent = OptionsContainer_ddnoobz

local OptCorner_ddnoobz_SyncJump = Instance.new("UICorner")
OptCorner_ddnoobz_SyncJump.CornerRadius = UDim.new(0, 6)
OptCorner_ddnoobz_SyncJump.Parent = OptRow_ddnoobz_SyncJump

local OptTitle_ddnoobz_SyncJump = Instance.new("TextLabel")
OptTitle_ddnoobz_SyncJump.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_ddnoobz_SyncJump.Position = UDim2.new(0, 10, 0, 0)
OptTitle_ddnoobz_SyncJump.BackgroundTransparency = 1
OptTitle_ddnoobz_SyncJump.Font = Enum.Font.Gotham
OptTitle_ddnoobz_SyncJump.Text = "SyncJump"
OptTitle_ddnoobz_SyncJump.TextColor3 = Theme.Text
OptTitle_ddnoobz_SyncJump.TextSize = 12
OptTitle_ddnoobz_SyncJump.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_ddnoobz_SyncJump.Parent = OptRow_ddnoobz_SyncJump


local OptBtn_ddnoobz_SyncJump = Instance.new("TextButton")
OptBtn_ddnoobz_SyncJump.Size = UDim2.new(0, 40, 0, 22)
OptBtn_ddnoobz_SyncJump.Position = UDim2.new(1, -50, 0.5, -11)
OptBtn_ddnoobz_SyncJump.BackgroundColor3 = ModuleState["ddnoobz"].Settings.SyncJump and Theme.Accent or Theme.CardHover
OptBtn_ddnoobz_SyncJump.TextColor3 = Theme.Text
OptBtn_ddnoobz_SyncJump.Font = Enum.Font.GothamBold
OptBtn_ddnoobz_SyncJump.Text = ModuleState["ddnoobz"].Settings.SyncJump and "ON" or "OFF"
OptBtn_ddnoobz_SyncJump.TextSize = 10
OptBtn_ddnoobz_SyncJump.Parent = OptRow_ddnoobz_SyncJump

local OptBtnCorner_ddnoobz_SyncJump = Instance.new("UICorner")
OptBtnCorner_ddnoobz_SyncJump.CornerRadius = UDim.new(0, 4)
OptBtnCorner_ddnoobz_SyncJump.Parent = OptBtn_ddnoobz_SyncJump

OptBtn_ddnoobz_SyncJump.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["ddnoobz"].Settings.SyncJump = not ModuleState["ddnoobz"].Settings.SyncJump
    OptBtn_ddnoobz_SyncJump.BackgroundColor3 = ModuleState["ddnoobz"].Settings.SyncJump and Theme.Accent or Theme.CardHover
    OptBtn_ddnoobz_SyncJump.Text = ModuleState["ddnoobz"].Settings.SyncJump and "ON" or "OFF"
end)


-- Module Event Connections for ddnoobz
ToggleBtn_ddnoobz.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["ddnoobz"].Enabled = not ModuleState["ddnoobz"].Enabled
    ToggleBtn_ddnoobz.BackgroundColor3 = ModuleState["ddnoobz"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_ddnoobz.Text = ModuleState["ddnoobz"].Enabled and "ON" or "OFF"
    ShowToast("ddnoobz: " .. (ModuleState["ddnoobz"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_ddnoobz.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_movement.Visible = false
    SettingsPage_ddnoobz.Visible = true
end)

BackBtn_ddnoobz.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_ddnoobz.Visible = false
    CategoryScroll_movement.Visible = true
end)

ModuleCards["ddnoobz"] = Card_ddnoobz
ModuleSettingsPages["ddnoobz"] = SettingsPage_ddnoobz


-- --------------------------------------------------------------------------------
-- MODULE: Fling (MOVEMENT)
-- --------------------------------------------------------------------------------
local Card_Fling = Instance.new("Frame")
Card_Fling.Name = "FlingCard"
Card_Fling.Size = UDim2.new(1, -8, 0, 44)
Card_Fling.BackgroundColor3 = Theme.Card
Card_Fling.BorderSizePixel = 0
Card_Fling.Parent = CategoryScroll_movement

local Corner_Fling = Instance.new("UICorner")
Corner_Fling.CornerRadius = UDim.new(0, 8)
Corner_Fling.Parent = Card_Fling

local Stroke_Fling = Instance.new("UIStroke")
Stroke_Fling.Color = Theme.Border
Stroke_Fling.Thickness = 1
Stroke_Fling.Parent = Card_Fling

local Label_Fling = Instance.new("TextLabel")
Label_Fling.Name = "FlingLabel"
Label_Fling.Size = UDim2.new(0.6, 0, 1, 0)
Label_Fling.Position = UDim2.new(0, 14, 0, 0)
Label_Fling.BackgroundTransparency = 1
Label_Fling.Font = Enum.Font.GothamMedium
Label_Fling.Text = "Fling"
Label_Fling.TextColor3 = Theme.Text
Label_Fling.TextSize = 13
Label_Fling.TextXAlignment = Enum.TextXAlignment.Left
Label_Fling.Parent = Card_Fling

local ToggleBtn_Fling = Instance.new("TextButton")
ToggleBtn_Fling.Name = "FlingToggle"
ToggleBtn_Fling.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_Fling.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_Fling.BackgroundColor3 = Theme.CardHover
ToggleBtn_Fling.TextColor3 = Theme.Text
ToggleBtn_Fling.Font = Enum.Font.GothamBold
ToggleBtn_Fling.Text = "OFF"
ToggleBtn_Fling.TextSize = 11
ToggleBtn_Fling.Parent = Card_Fling

local ToggleCorner_Fling = Instance.new("UICorner")
ToggleCorner_Fling.CornerRadius = UDim.new(0, 6)
ToggleCorner_Fling.Parent = ToggleBtn_Fling

local GearBtn_Fling = Instance.new("TextButton")
GearBtn_Fling.Name = "FlingGear"
GearBtn_Fling.Size = UDim2.new(0, 28, 0, 24)
GearBtn_Fling.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_Fling.BackgroundColor3 = Theme.CardHover
GearBtn_Fling.TextColor3 = Theme.SubText
GearBtn_Fling.Font = Enum.Font.Gotham
GearBtn_Fling.Text = "⚙"
GearBtn_Fling.TextSize = 14
GearBtn_Fling.Parent = Card_Fling

local GearCorner_Fling = Instance.new("UICorner")
GearCorner_Fling.CornerRadius = UDim.new(0, 6)
GearCorner_Fling.Parent = GearBtn_Fling

-- Dedicated Settings Page for Fling
local SettingsPage_Fling = Instance.new("Frame")
SettingsPage_Fling.Name = "FlingSettingsPage"
SettingsPage_Fling.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_Fling.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_Fling.BackgroundColor3 = Theme.Sidebar
SettingsPage_Fling.BorderSizePixel = 0
SettingsPage_Fling.Visible = false
SettingsPage_Fling.Parent = Content

local SettingsCorner_Fling = Instance.new("UICorner")
SettingsCorner_Fling.CornerRadius = UDim.new(0, 10)
SettingsCorner_Fling.Parent = SettingsPage_Fling

local SettingsHeader_Fling = Instance.new("Frame")
SettingsHeader_Fling.Name = "Header"
SettingsHeader_Fling.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_Fling.BackgroundTransparency = 1
SettingsHeader_Fling.Parent = SettingsPage_Fling

local BackBtn_Fling = Instance.new("TextButton")
BackBtn_Fling.Name = "BackButton"
BackBtn_Fling.Size = UDim2.new(0, 32, 0, 28)
BackBtn_Fling.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_Fling.BackgroundColor3 = Theme.Card
BackBtn_Fling.TextColor3 = Theme.Text
BackBtn_Fling.Font = Enum.Font.GothamBold
BackBtn_Fling.Text = "<"
BackBtn_Fling.TextSize = 14
BackBtn_Fling.Parent = SettingsHeader_Fling

local BackCorner_Fling = Instance.new("UICorner")
BackCorner_Fling.CornerRadius = UDim.new(0, 6)
BackCorner_Fling.Parent = BackBtn_Fling

local HeaderTitle_Fling = Instance.new("TextLabel")
HeaderTitle_Fling.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_Fling.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_Fling.BackgroundTransparency = 1
HeaderTitle_Fling.Font = Enum.Font.GothamBold
HeaderTitle_Fling.Text = "Fling Settings"
HeaderTitle_Fling.TextColor3 = Theme.Text
HeaderTitle_Fling.TextSize = 14
HeaderTitle_Fling.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_Fling.Parent = SettingsHeader_Fling

local DescLabel_Fling = Instance.new("TextLabel")
DescLabel_Fling.Size = UDim2.new(1, -24, 0, 36)
DescLabel_Fling.Position = UDim2.new(0, 12, 0, 44)
DescLabel_Fling.BackgroundTransparency = 1
DescLabel_Fling.Font = Enum.Font.Gotham
DescLabel_Fling.Text = 'Applies extreme rotational velocity to character root part to disrupt colliding players.'
DescLabel_Fling.TextColor3 = Theme.SubText
DescLabel_Fling.TextSize = 11
DescLabel_Fling.TextWrapped = true
DescLabel_Fling.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_Fling.Parent = SettingsPage_Fling

local OptionsContainer_Fling = Instance.new("ScrollingFrame")
OptionsContainer_Fling.Name = "Options"
OptionsContainer_Fling.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_Fling.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_Fling.BackgroundTransparency = 1
OptionsContainer_Fling.ScrollBarThickness = 3
OptionsContainer_Fling.Parent = SettingsPage_Fling

local OptionsList_Fling = Instance.new("UIListLayout")
OptionsList_Fling.Padding = UDim.new(0, 8)
OptionsList_Fling.Parent = OptionsContainer_Fling


-- Option: Fling.Power
local OptRow_Fling_Power = Instance.new("Frame")
OptRow_Fling_Power.Name = "Row_Power"
OptRow_Fling_Power.Size = UDim2.new(1, -8, 0, 38)
OptRow_Fling_Power.BackgroundColor3 = Theme.Card
OptRow_Fling_Power.Parent = OptionsContainer_Fling

local OptCorner_Fling_Power = Instance.new("UICorner")
OptCorner_Fling_Power.CornerRadius = UDim.new(0, 6)
OptCorner_Fling_Power.Parent = OptRow_Fling_Power

local OptTitle_Fling_Power = Instance.new("TextLabel")
OptTitle_Fling_Power.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Fling_Power.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Fling_Power.BackgroundTransparency = 1
OptTitle_Fling_Power.Font = Enum.Font.Gotham
OptTitle_Fling_Power.Text = "Power"
OptTitle_Fling_Power.TextColor3 = Theme.Text
OptTitle_Fling_Power.TextSize = 12
OptTitle_Fling_Power.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Fling_Power.Parent = OptRow_Fling_Power


local OptInput_Fling_Power = Instance.new("TextBox")
OptInput_Fling_Power.Size = UDim2.new(0, 60, 0, 22)
OptInput_Fling_Power.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Fling_Power.BackgroundColor3 = Theme.CardHover
OptInput_Fling_Power.TextColor3 = Theme.Accent
OptInput_Fling_Power.Font = Enum.Font.GothamBold
OptInput_Fling_Power.Text = tostring(ModuleState["Fling"].Settings.Power)
OptInput_Fling_Power.TextSize = 11
OptInput_Fling_Power.Parent = OptRow_Fling_Power

local OptInputCorner_Fling_Power = Instance.new("UICorner")
OptInputCorner_Fling_Power.CornerRadius = UDim.new(0, 4)
OptInputCorner_Fling_Power.Parent = OptInput_Fling_Power

OptInput_Fling_Power.FocusLost:Connect(function()
    local n = tonumber(OptInput_Fling_Power.Text)
    if n then
        ModuleState["Fling"].Settings.Power = n
        ShowToast("Fling Power set to " .. tostring(n))
    else
        OptInput_Fling_Power.Text = tostring(ModuleState["Fling"].Settings.Power)
    end
end)


-- Option: Fling.NoCollide
local OptRow_Fling_NoCollide = Instance.new("Frame")
OptRow_Fling_NoCollide.Name = "Row_NoCollide"
OptRow_Fling_NoCollide.Size = UDim2.new(1, -8, 0, 38)
OptRow_Fling_NoCollide.BackgroundColor3 = Theme.Card
OptRow_Fling_NoCollide.Parent = OptionsContainer_Fling

local OptCorner_Fling_NoCollide = Instance.new("UICorner")
OptCorner_Fling_NoCollide.CornerRadius = UDim.new(0, 6)
OptCorner_Fling_NoCollide.Parent = OptRow_Fling_NoCollide

local OptTitle_Fling_NoCollide = Instance.new("TextLabel")
OptTitle_Fling_NoCollide.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Fling_NoCollide.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Fling_NoCollide.BackgroundTransparency = 1
OptTitle_Fling_NoCollide.Font = Enum.Font.Gotham
OptTitle_Fling_NoCollide.Text = "NoCollide"
OptTitle_Fling_NoCollide.TextColor3 = Theme.Text
OptTitle_Fling_NoCollide.TextSize = 12
OptTitle_Fling_NoCollide.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Fling_NoCollide.Parent = OptRow_Fling_NoCollide


local OptBtn_Fling_NoCollide = Instance.new("TextButton")
OptBtn_Fling_NoCollide.Size = UDim2.new(0, 40, 0, 22)
OptBtn_Fling_NoCollide.Position = UDim2.new(1, -50, 0.5, -11)
OptBtn_Fling_NoCollide.BackgroundColor3 = ModuleState["Fling"].Settings.NoCollide and Theme.Accent or Theme.CardHover
OptBtn_Fling_NoCollide.TextColor3 = Theme.Text
OptBtn_Fling_NoCollide.Font = Enum.Font.GothamBold
OptBtn_Fling_NoCollide.Text = ModuleState["Fling"].Settings.NoCollide and "ON" or "OFF"
OptBtn_Fling_NoCollide.TextSize = 10
OptBtn_Fling_NoCollide.Parent = OptRow_Fling_NoCollide

local OptBtnCorner_Fling_NoCollide = Instance.new("UICorner")
OptBtnCorner_Fling_NoCollide.CornerRadius = UDim.new(0, 4)
OptBtnCorner_Fling_NoCollide.Parent = OptBtn_Fling_NoCollide

OptBtn_Fling_NoCollide.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Fling"].Settings.NoCollide = not ModuleState["Fling"].Settings.NoCollide
    OptBtn_Fling_NoCollide.BackgroundColor3 = ModuleState["Fling"].Settings.NoCollide and Theme.Accent or Theme.CardHover
    OptBtn_Fling_NoCollide.Text = ModuleState["Fling"].Settings.NoCollide and "ON" or "OFF"
end)


-- Module Event Connections for Fling
ToggleBtn_Fling.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Fling"].Enabled = not ModuleState["Fling"].Enabled
    ToggleBtn_Fling.BackgroundColor3 = ModuleState["Fling"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_Fling.Text = ModuleState["Fling"].Enabled and "ON" or "OFF"
    ShowToast("Fling: " .. (ModuleState["Fling"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_Fling.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_movement.Visible = false
    SettingsPage_Fling.Visible = true
end)

BackBtn_Fling.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_Fling.Visible = false
    CategoryScroll_movement.Visible = true
end)

ModuleCards["Fling"] = Card_Fling
ModuleSettingsPages["Fling"] = SettingsPage_Fling


-- --------------------------------------------------------------------------------
-- MODULE: Tracers (VISUALS)
-- --------------------------------------------------------------------------------
local Card_Tracers = Instance.new("Frame")
Card_Tracers.Name = "TracersCard"
Card_Tracers.Size = UDim2.new(1, -8, 0, 44)
Card_Tracers.BackgroundColor3 = Theme.Card
Card_Tracers.BorderSizePixel = 0
Card_Tracers.Parent = CategoryScroll_visuals

local Corner_Tracers = Instance.new("UICorner")
Corner_Tracers.CornerRadius = UDim.new(0, 8)
Corner_Tracers.Parent = Card_Tracers

local Stroke_Tracers = Instance.new("UIStroke")
Stroke_Tracers.Color = Theme.Border
Stroke_Tracers.Thickness = 1
Stroke_Tracers.Parent = Card_Tracers

local Label_Tracers = Instance.new("TextLabel")
Label_Tracers.Name = "TracersLabel"
Label_Tracers.Size = UDim2.new(0.6, 0, 1, 0)
Label_Tracers.Position = UDim2.new(0, 14, 0, 0)
Label_Tracers.BackgroundTransparency = 1
Label_Tracers.Font = Enum.Font.GothamMedium
Label_Tracers.Text = "Tracers"
Label_Tracers.TextColor3 = Theme.Text
Label_Tracers.TextSize = 13
Label_Tracers.TextXAlignment = Enum.TextXAlignment.Left
Label_Tracers.Parent = Card_Tracers

local ToggleBtn_Tracers = Instance.new("TextButton")
ToggleBtn_Tracers.Name = "TracersToggle"
ToggleBtn_Tracers.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_Tracers.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_Tracers.BackgroundColor3 = Theme.CardHover
ToggleBtn_Tracers.TextColor3 = Theme.Text
ToggleBtn_Tracers.Font = Enum.Font.GothamBold
ToggleBtn_Tracers.Text = "OFF"
ToggleBtn_Tracers.TextSize = 11
ToggleBtn_Tracers.Parent = Card_Tracers

local ToggleCorner_Tracers = Instance.new("UICorner")
ToggleCorner_Tracers.CornerRadius = UDim.new(0, 6)
ToggleCorner_Tracers.Parent = ToggleBtn_Tracers

local GearBtn_Tracers = Instance.new("TextButton")
GearBtn_Tracers.Name = "TracersGear"
GearBtn_Tracers.Size = UDim2.new(0, 28, 0, 24)
GearBtn_Tracers.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_Tracers.BackgroundColor3 = Theme.CardHover
GearBtn_Tracers.TextColor3 = Theme.SubText
GearBtn_Tracers.Font = Enum.Font.Gotham
GearBtn_Tracers.Text = "⚙"
GearBtn_Tracers.TextSize = 14
GearBtn_Tracers.Parent = Card_Tracers

local GearCorner_Tracers = Instance.new("UICorner")
GearCorner_Tracers.CornerRadius = UDim.new(0, 6)
GearCorner_Tracers.Parent = GearBtn_Tracers

-- Dedicated Settings Page for Tracers
local SettingsPage_Tracers = Instance.new("Frame")
SettingsPage_Tracers.Name = "TracersSettingsPage"
SettingsPage_Tracers.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_Tracers.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_Tracers.BackgroundColor3 = Theme.Sidebar
SettingsPage_Tracers.BorderSizePixel = 0
SettingsPage_Tracers.Visible = false
SettingsPage_Tracers.Parent = Content

local SettingsCorner_Tracers = Instance.new("UICorner")
SettingsCorner_Tracers.CornerRadius = UDim.new(0, 10)
SettingsCorner_Tracers.Parent = SettingsPage_Tracers

local SettingsHeader_Tracers = Instance.new("Frame")
SettingsHeader_Tracers.Name = "Header"
SettingsHeader_Tracers.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_Tracers.BackgroundTransparency = 1
SettingsHeader_Tracers.Parent = SettingsPage_Tracers

local BackBtn_Tracers = Instance.new("TextButton")
BackBtn_Tracers.Name = "BackButton"
BackBtn_Tracers.Size = UDim2.new(0, 32, 0, 28)
BackBtn_Tracers.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_Tracers.BackgroundColor3 = Theme.Card
BackBtn_Tracers.TextColor3 = Theme.Text
BackBtn_Tracers.Font = Enum.Font.GothamBold
BackBtn_Tracers.Text = "<"
BackBtn_Tracers.TextSize = 14
BackBtn_Tracers.Parent = SettingsHeader_Tracers

local BackCorner_Tracers = Instance.new("UICorner")
BackCorner_Tracers.CornerRadius = UDim.new(0, 6)
BackCorner_Tracers.Parent = BackBtn_Tracers

local HeaderTitle_Tracers = Instance.new("TextLabel")
HeaderTitle_Tracers.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_Tracers.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_Tracers.BackgroundTransparency = 1
HeaderTitle_Tracers.Font = Enum.Font.GothamBold
HeaderTitle_Tracers.Text = "Tracers Settings"
HeaderTitle_Tracers.TextColor3 = Theme.Text
HeaderTitle_Tracers.TextSize = 14
HeaderTitle_Tracers.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_Tracers.Parent = SettingsHeader_Tracers

local DescLabel_Tracers = Instance.new("TextLabel")
DescLabel_Tracers.Size = UDim2.new(1, -24, 0, 36)
DescLabel_Tracers.Position = UDim2.new(0, 12, 0, 44)
DescLabel_Tracers.BackgroundTransparency = 1
DescLabel_Tracers.Font = Enum.Font.Gotham
DescLabel_Tracers.Text = 'Draws vector lines connecting screen center or local character to enemy players.'
DescLabel_Tracers.TextColor3 = Theme.SubText
DescLabel_Tracers.TextSize = 11
DescLabel_Tracers.TextWrapped = true
DescLabel_Tracers.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_Tracers.Parent = SettingsPage_Tracers

local OptionsContainer_Tracers = Instance.new("ScrollingFrame")
OptionsContainer_Tracers.Name = "Options"
OptionsContainer_Tracers.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_Tracers.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_Tracers.BackgroundTransparency = 1
OptionsContainer_Tracers.ScrollBarThickness = 3
OptionsContainer_Tracers.Parent = SettingsPage_Tracers

local OptionsList_Tracers = Instance.new("UIListLayout")
OptionsList_Tracers.Padding = UDim.new(0, 8)
OptionsList_Tracers.Parent = OptionsContainer_Tracers


-- Option: Tracers.Thickness
local OptRow_Tracers_Thickness = Instance.new("Frame")
OptRow_Tracers_Thickness.Name = "Row_Thickness"
OptRow_Tracers_Thickness.Size = UDim2.new(1, -8, 0, 38)
OptRow_Tracers_Thickness.BackgroundColor3 = Theme.Card
OptRow_Tracers_Thickness.Parent = OptionsContainer_Tracers

local OptCorner_Tracers_Thickness = Instance.new("UICorner")
OptCorner_Tracers_Thickness.CornerRadius = UDim.new(0, 6)
OptCorner_Tracers_Thickness.Parent = OptRow_Tracers_Thickness

local OptTitle_Tracers_Thickness = Instance.new("TextLabel")
OptTitle_Tracers_Thickness.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Tracers_Thickness.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Tracers_Thickness.BackgroundTransparency = 1
OptTitle_Tracers_Thickness.Font = Enum.Font.Gotham
OptTitle_Tracers_Thickness.Text = "Thickness"
OptTitle_Tracers_Thickness.TextColor3 = Theme.Text
OptTitle_Tracers_Thickness.TextSize = 12
OptTitle_Tracers_Thickness.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Tracers_Thickness.Parent = OptRow_Tracers_Thickness


local OptInput_Tracers_Thickness = Instance.new("TextBox")
OptInput_Tracers_Thickness.Size = UDim2.new(0, 60, 0, 22)
OptInput_Tracers_Thickness.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Tracers_Thickness.BackgroundColor3 = Theme.CardHover
OptInput_Tracers_Thickness.TextColor3 = Theme.Accent
OptInput_Tracers_Thickness.Font = Enum.Font.GothamBold
OptInput_Tracers_Thickness.Text = tostring(ModuleState["Tracers"].Settings.Thickness)
OptInput_Tracers_Thickness.TextSize = 11
OptInput_Tracers_Thickness.Parent = OptRow_Tracers_Thickness

local OptInputCorner_Tracers_Thickness = Instance.new("UICorner")
OptInputCorner_Tracers_Thickness.CornerRadius = UDim.new(0, 4)
OptInputCorner_Tracers_Thickness.Parent = OptInput_Tracers_Thickness

OptInput_Tracers_Thickness.FocusLost:Connect(function()
    local n = tonumber(OptInput_Tracers_Thickness.Text)
    if n then
        ModuleState["Tracers"].Settings.Thickness = n
        ShowToast("Tracers Thickness set to " .. tostring(n))
    else
        OptInput_Tracers_Thickness.Text = tostring(ModuleState["Tracers"].Settings.Thickness)
    end
end)


-- Option: Tracers.ColorR
local OptRow_Tracers_ColorR = Instance.new("Frame")
OptRow_Tracers_ColorR.Name = "Row_ColorR"
OptRow_Tracers_ColorR.Size = UDim2.new(1, -8, 0, 38)
OptRow_Tracers_ColorR.BackgroundColor3 = Theme.Card
OptRow_Tracers_ColorR.Parent = OptionsContainer_Tracers

local OptCorner_Tracers_ColorR = Instance.new("UICorner")
OptCorner_Tracers_ColorR.CornerRadius = UDim.new(0, 6)
OptCorner_Tracers_ColorR.Parent = OptRow_Tracers_ColorR

local OptTitle_Tracers_ColorR = Instance.new("TextLabel")
OptTitle_Tracers_ColorR.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Tracers_ColorR.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Tracers_ColorR.BackgroundTransparency = 1
OptTitle_Tracers_ColorR.Font = Enum.Font.Gotham
OptTitle_Tracers_ColorR.Text = "ColorR"
OptTitle_Tracers_ColorR.TextColor3 = Theme.Text
OptTitle_Tracers_ColorR.TextSize = 12
OptTitle_Tracers_ColorR.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Tracers_ColorR.Parent = OptRow_Tracers_ColorR


local OptInput_Tracers_ColorR = Instance.new("TextBox")
OptInput_Tracers_ColorR.Size = UDim2.new(0, 60, 0, 22)
OptInput_Tracers_ColorR.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Tracers_ColorR.BackgroundColor3 = Theme.CardHover
OptInput_Tracers_ColorR.TextColor3 = Theme.Accent
OptInput_Tracers_ColorR.Font = Enum.Font.GothamBold
OptInput_Tracers_ColorR.Text = tostring(ModuleState["Tracers"].Settings.ColorR)
OptInput_Tracers_ColorR.TextSize = 11
OptInput_Tracers_ColorR.Parent = OptRow_Tracers_ColorR

local OptInputCorner_Tracers_ColorR = Instance.new("UICorner")
OptInputCorner_Tracers_ColorR.CornerRadius = UDim.new(0, 4)
OptInputCorner_Tracers_ColorR.Parent = OptInput_Tracers_ColorR

OptInput_Tracers_ColorR.FocusLost:Connect(function()
    local n = tonumber(OptInput_Tracers_ColorR.Text)
    if n then
        ModuleState["Tracers"].Settings.ColorR = n
        ShowToast("Tracers ColorR set to " .. tostring(n))
    else
        OptInput_Tracers_ColorR.Text = tostring(ModuleState["Tracers"].Settings.ColorR)
    end
end)


-- Option: Tracers.ColorG
local OptRow_Tracers_ColorG = Instance.new("Frame")
OptRow_Tracers_ColorG.Name = "Row_ColorG"
OptRow_Tracers_ColorG.Size = UDim2.new(1, -8, 0, 38)
OptRow_Tracers_ColorG.BackgroundColor3 = Theme.Card
OptRow_Tracers_ColorG.Parent = OptionsContainer_Tracers

local OptCorner_Tracers_ColorG = Instance.new("UICorner")
OptCorner_Tracers_ColorG.CornerRadius = UDim.new(0, 6)
OptCorner_Tracers_ColorG.Parent = OptRow_Tracers_ColorG

local OptTitle_Tracers_ColorG = Instance.new("TextLabel")
OptTitle_Tracers_ColorG.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Tracers_ColorG.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Tracers_ColorG.BackgroundTransparency = 1
OptTitle_Tracers_ColorG.Font = Enum.Font.Gotham
OptTitle_Tracers_ColorG.Text = "ColorG"
OptTitle_Tracers_ColorG.TextColor3 = Theme.Text
OptTitle_Tracers_ColorG.TextSize = 12
OptTitle_Tracers_ColorG.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Tracers_ColorG.Parent = OptRow_Tracers_ColorG


local OptInput_Tracers_ColorG = Instance.new("TextBox")
OptInput_Tracers_ColorG.Size = UDim2.new(0, 60, 0, 22)
OptInput_Tracers_ColorG.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Tracers_ColorG.BackgroundColor3 = Theme.CardHover
OptInput_Tracers_ColorG.TextColor3 = Theme.Accent
OptInput_Tracers_ColorG.Font = Enum.Font.GothamBold
OptInput_Tracers_ColorG.Text = tostring(ModuleState["Tracers"].Settings.ColorG)
OptInput_Tracers_ColorG.TextSize = 11
OptInput_Tracers_ColorG.Parent = OptRow_Tracers_ColorG

local OptInputCorner_Tracers_ColorG = Instance.new("UICorner")
OptInputCorner_Tracers_ColorG.CornerRadius = UDim.new(0, 4)
OptInputCorner_Tracers_ColorG.Parent = OptInput_Tracers_ColorG

OptInput_Tracers_ColorG.FocusLost:Connect(function()
    local n = tonumber(OptInput_Tracers_ColorG.Text)
    if n then
        ModuleState["Tracers"].Settings.ColorG = n
        ShowToast("Tracers ColorG set to " .. tostring(n))
    else
        OptInput_Tracers_ColorG.Text = tostring(ModuleState["Tracers"].Settings.ColorG)
    end
end)


-- Option: Tracers.ColorB
local OptRow_Tracers_ColorB = Instance.new("Frame")
OptRow_Tracers_ColorB.Name = "Row_ColorB"
OptRow_Tracers_ColorB.Size = UDim2.new(1, -8, 0, 38)
OptRow_Tracers_ColorB.BackgroundColor3 = Theme.Card
OptRow_Tracers_ColorB.Parent = OptionsContainer_Tracers

local OptCorner_Tracers_ColorB = Instance.new("UICorner")
OptCorner_Tracers_ColorB.CornerRadius = UDim.new(0, 6)
OptCorner_Tracers_ColorB.Parent = OptRow_Tracers_ColorB

local OptTitle_Tracers_ColorB = Instance.new("TextLabel")
OptTitle_Tracers_ColorB.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Tracers_ColorB.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Tracers_ColorB.BackgroundTransparency = 1
OptTitle_Tracers_ColorB.Font = Enum.Font.Gotham
OptTitle_Tracers_ColorB.Text = "ColorB"
OptTitle_Tracers_ColorB.TextColor3 = Theme.Text
OptTitle_Tracers_ColorB.TextSize = 12
OptTitle_Tracers_ColorB.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Tracers_ColorB.Parent = OptRow_Tracers_ColorB


local OptInput_Tracers_ColorB = Instance.new("TextBox")
OptInput_Tracers_ColorB.Size = UDim2.new(0, 60, 0, 22)
OptInput_Tracers_ColorB.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Tracers_ColorB.BackgroundColor3 = Theme.CardHover
OptInput_Tracers_ColorB.TextColor3 = Theme.Accent
OptInput_Tracers_ColorB.Font = Enum.Font.GothamBold
OptInput_Tracers_ColorB.Text = tostring(ModuleState["Tracers"].Settings.ColorB)
OptInput_Tracers_ColorB.TextSize = 11
OptInput_Tracers_ColorB.Parent = OptRow_Tracers_ColorB

local OptInputCorner_Tracers_ColorB = Instance.new("UICorner")
OptInputCorner_Tracers_ColorB.CornerRadius = UDim.new(0, 4)
OptInputCorner_Tracers_ColorB.Parent = OptInput_Tracers_ColorB

OptInput_Tracers_ColorB.FocusLost:Connect(function()
    local n = tonumber(OptInput_Tracers_ColorB.Text)
    if n then
        ModuleState["Tracers"].Settings.ColorB = n
        ShowToast("Tracers ColorB set to " .. tostring(n))
    else
        OptInput_Tracers_ColorB.Text = tostring(ModuleState["Tracers"].Settings.ColorB)
    end
end)


-- Module Event Connections for Tracers
ToggleBtn_Tracers.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Tracers"].Enabled = not ModuleState["Tracers"].Enabled
    ToggleBtn_Tracers.BackgroundColor3 = ModuleState["Tracers"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_Tracers.Text = ModuleState["Tracers"].Enabled and "ON" or "OFF"
    ShowToast("Tracers: " .. (ModuleState["Tracers"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_Tracers.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_visuals.Visible = false
    SettingsPage_Tracers.Visible = true
end)

BackBtn_Tracers.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_Tracers.Visible = false
    CategoryScroll_visuals.Visible = true
end)

ModuleCards["Tracers"] = Card_Tracers
ModuleSettingsPages["Tracers"] = SettingsPage_Tracers


-- --------------------------------------------------------------------------------
-- MODULE: Rings (VISUALS)
-- --------------------------------------------------------------------------------
local Card_Rings = Instance.new("Frame")
Card_Rings.Name = "RingsCard"
Card_Rings.Size = UDim2.new(1, -8, 0, 44)
Card_Rings.BackgroundColor3 = Theme.Card
Card_Rings.BorderSizePixel = 0
Card_Rings.Parent = CategoryScroll_visuals

local Corner_Rings = Instance.new("UICorner")
Corner_Rings.CornerRadius = UDim.new(0, 8)
Corner_Rings.Parent = Card_Rings

local Stroke_Rings = Instance.new("UIStroke")
Stroke_Rings.Color = Theme.Border
Stroke_Rings.Thickness = 1
Stroke_Rings.Parent = Card_Rings

local Label_Rings = Instance.new("TextLabel")
Label_Rings.Name = "RingsLabel"
Label_Rings.Size = UDim2.new(0.6, 0, 1, 0)
Label_Rings.Position = UDim2.new(0, 14, 0, 0)
Label_Rings.BackgroundTransparency = 1
Label_Rings.Font = Enum.Font.GothamMedium
Label_Rings.Text = "Rings"
Label_Rings.TextColor3 = Theme.Text
Label_Rings.TextSize = 13
Label_Rings.TextXAlignment = Enum.TextXAlignment.Left
Label_Rings.Parent = Card_Rings

local ToggleBtn_Rings = Instance.new("TextButton")
ToggleBtn_Rings.Name = "RingsToggle"
ToggleBtn_Rings.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_Rings.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_Rings.BackgroundColor3 = Theme.CardHover
ToggleBtn_Rings.TextColor3 = Theme.Text
ToggleBtn_Rings.Font = Enum.Font.GothamBold
ToggleBtn_Rings.Text = "OFF"
ToggleBtn_Rings.TextSize = 11
ToggleBtn_Rings.Parent = Card_Rings

local ToggleCorner_Rings = Instance.new("UICorner")
ToggleCorner_Rings.CornerRadius = UDim.new(0, 6)
ToggleCorner_Rings.Parent = ToggleBtn_Rings

local GearBtn_Rings = Instance.new("TextButton")
GearBtn_Rings.Name = "RingsGear"
GearBtn_Rings.Size = UDim2.new(0, 28, 0, 24)
GearBtn_Rings.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_Rings.BackgroundColor3 = Theme.CardHover
GearBtn_Rings.TextColor3 = Theme.SubText
GearBtn_Rings.Font = Enum.Font.Gotham
GearBtn_Rings.Text = "⚙"
GearBtn_Rings.TextSize = 14
GearBtn_Rings.Parent = Card_Rings

local GearCorner_Rings = Instance.new("UICorner")
GearCorner_Rings.CornerRadius = UDim.new(0, 6)
GearCorner_Rings.Parent = GearBtn_Rings

-- Dedicated Settings Page for Rings
local SettingsPage_Rings = Instance.new("Frame")
SettingsPage_Rings.Name = "RingsSettingsPage"
SettingsPage_Rings.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_Rings.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_Rings.BackgroundColor3 = Theme.Sidebar
SettingsPage_Rings.BorderSizePixel = 0
SettingsPage_Rings.Visible = false
SettingsPage_Rings.Parent = Content

local SettingsCorner_Rings = Instance.new("UICorner")
SettingsCorner_Rings.CornerRadius = UDim.new(0, 10)
SettingsCorner_Rings.Parent = SettingsPage_Rings

local SettingsHeader_Rings = Instance.new("Frame")
SettingsHeader_Rings.Name = "Header"
SettingsHeader_Rings.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_Rings.BackgroundTransparency = 1
SettingsHeader_Rings.Parent = SettingsPage_Rings

local BackBtn_Rings = Instance.new("TextButton")
BackBtn_Rings.Name = "BackButton"
BackBtn_Rings.Size = UDim2.new(0, 32, 0, 28)
BackBtn_Rings.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_Rings.BackgroundColor3 = Theme.Card
BackBtn_Rings.TextColor3 = Theme.Text
BackBtn_Rings.Font = Enum.Font.GothamBold
BackBtn_Rings.Text = "<"
BackBtn_Rings.TextSize = 14
BackBtn_Rings.Parent = SettingsHeader_Rings

local BackCorner_Rings = Instance.new("UICorner")
BackCorner_Rings.CornerRadius = UDim.new(0, 6)
BackCorner_Rings.Parent = BackBtn_Rings

local HeaderTitle_Rings = Instance.new("TextLabel")
HeaderTitle_Rings.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_Rings.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_Rings.BackgroundTransparency = 1
HeaderTitle_Rings.Font = Enum.Font.GothamBold
HeaderTitle_Rings.Text = "Rings Settings"
HeaderTitle_Rings.TextColor3 = Theme.Text
HeaderTitle_Rings.TextSize = 14
HeaderTitle_Rings.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_Rings.Parent = SettingsHeader_Rings

local DescLabel_Rings = Instance.new("TextLabel")
DescLabel_Rings.Size = UDim2.new(1, -24, 0, 36)
DescLabel_Rings.Position = UDim2.new(0, 12, 0, 44)
DescLabel_Rings.BackgroundTransparency = 1
DescLabel_Rings.Font = Enum.Font.Gotham
DescLabel_Rings.Text = 'Renders visual proximity distance circles around active target characters.'
DescLabel_Rings.TextColor3 = Theme.SubText
DescLabel_Rings.TextSize = 11
DescLabel_Rings.TextWrapped = true
DescLabel_Rings.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_Rings.Parent = SettingsPage_Rings

local OptionsContainer_Rings = Instance.new("ScrollingFrame")
OptionsContainer_Rings.Name = "Options"
OptionsContainer_Rings.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_Rings.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_Rings.BackgroundTransparency = 1
OptionsContainer_Rings.ScrollBarThickness = 3
OptionsContainer_Rings.Parent = SettingsPage_Rings

local OptionsList_Rings = Instance.new("UIListLayout")
OptionsList_Rings.Padding = UDim.new(0, 8)
OptionsList_Rings.Parent = OptionsContainer_Rings


-- Option: Rings.Radius
local OptRow_Rings_Radius = Instance.new("Frame")
OptRow_Rings_Radius.Name = "Row_Radius"
OptRow_Rings_Radius.Size = UDim2.new(1, -8, 0, 38)
OptRow_Rings_Radius.BackgroundColor3 = Theme.Card
OptRow_Rings_Radius.Parent = OptionsContainer_Rings

local OptCorner_Rings_Radius = Instance.new("UICorner")
OptCorner_Rings_Radius.CornerRadius = UDim.new(0, 6)
OptCorner_Rings_Radius.Parent = OptRow_Rings_Radius

local OptTitle_Rings_Radius = Instance.new("TextLabel")
OptTitle_Rings_Radius.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Rings_Radius.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Rings_Radius.BackgroundTransparency = 1
OptTitle_Rings_Radius.Font = Enum.Font.Gotham
OptTitle_Rings_Radius.Text = "Radius"
OptTitle_Rings_Radius.TextColor3 = Theme.Text
OptTitle_Rings_Radius.TextSize = 12
OptTitle_Rings_Radius.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Rings_Radius.Parent = OptRow_Rings_Radius


local OptInput_Rings_Radius = Instance.new("TextBox")
OptInput_Rings_Radius.Size = UDim2.new(0, 60, 0, 22)
OptInput_Rings_Radius.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Rings_Radius.BackgroundColor3 = Theme.CardHover
OptInput_Rings_Radius.TextColor3 = Theme.Accent
OptInput_Rings_Radius.Font = Enum.Font.GothamBold
OptInput_Rings_Radius.Text = tostring(ModuleState["Rings"].Settings.Radius)
OptInput_Rings_Radius.TextSize = 11
OptInput_Rings_Radius.Parent = OptRow_Rings_Radius

local OptInputCorner_Rings_Radius = Instance.new("UICorner")
OptInputCorner_Rings_Radius.CornerRadius = UDim.new(0, 4)
OptInputCorner_Rings_Radius.Parent = OptInput_Rings_Radius

OptInput_Rings_Radius.FocusLost:Connect(function()
    local n = tonumber(OptInput_Rings_Radius.Text)
    if n then
        ModuleState["Rings"].Settings.Radius = n
        ShowToast("Rings Radius set to " .. tostring(n))
    else
        OptInput_Rings_Radius.Text = tostring(ModuleState["Rings"].Settings.Radius)
    end
end)


-- Option: Rings.Segments
local OptRow_Rings_Segments = Instance.new("Frame")
OptRow_Rings_Segments.Name = "Row_Segments"
OptRow_Rings_Segments.Size = UDim2.new(1, -8, 0, 38)
OptRow_Rings_Segments.BackgroundColor3 = Theme.Card
OptRow_Rings_Segments.Parent = OptionsContainer_Rings

local OptCorner_Rings_Segments = Instance.new("UICorner")
OptCorner_Rings_Segments.CornerRadius = UDim.new(0, 6)
OptCorner_Rings_Segments.Parent = OptRow_Rings_Segments

local OptTitle_Rings_Segments = Instance.new("TextLabel")
OptTitle_Rings_Segments.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Rings_Segments.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Rings_Segments.BackgroundTransparency = 1
OptTitle_Rings_Segments.Font = Enum.Font.Gotham
OptTitle_Rings_Segments.Text = "Segments"
OptTitle_Rings_Segments.TextColor3 = Theme.Text
OptTitle_Rings_Segments.TextSize = 12
OptTitle_Rings_Segments.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Rings_Segments.Parent = OptRow_Rings_Segments


local OptInput_Rings_Segments = Instance.new("TextBox")
OptInput_Rings_Segments.Size = UDim2.new(0, 60, 0, 22)
OptInput_Rings_Segments.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Rings_Segments.BackgroundColor3 = Theme.CardHover
OptInput_Rings_Segments.TextColor3 = Theme.Accent
OptInput_Rings_Segments.Font = Enum.Font.GothamBold
OptInput_Rings_Segments.Text = tostring(ModuleState["Rings"].Settings.Segments)
OptInput_Rings_Segments.TextSize = 11
OptInput_Rings_Segments.Parent = OptRow_Rings_Segments

local OptInputCorner_Rings_Segments = Instance.new("UICorner")
OptInputCorner_Rings_Segments.CornerRadius = UDim.new(0, 4)
OptInputCorner_Rings_Segments.Parent = OptInput_Rings_Segments

OptInput_Rings_Segments.FocusLost:Connect(function()
    local n = tonumber(OptInput_Rings_Segments.Text)
    if n then
        ModuleState["Rings"].Settings.Segments = n
        ShowToast("Rings Segments set to " .. tostring(n))
    else
        OptInput_Rings_Segments.Text = tostring(ModuleState["Rings"].Settings.Segments)
    end
end)


-- Module Event Connections for Rings
ToggleBtn_Rings.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Rings"].Enabled = not ModuleState["Rings"].Enabled
    ToggleBtn_Rings.BackgroundColor3 = ModuleState["Rings"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_Rings.Text = ModuleState["Rings"].Enabled and "ON" or "OFF"
    ShowToast("Rings: " .. (ModuleState["Rings"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_Rings.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_visuals.Visible = false
    SettingsPage_Rings.Visible = true
end)

BackBtn_Rings.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_Rings.Visible = false
    CategoryScroll_visuals.Visible = true
end)

ModuleCards["Rings"] = Card_Rings
ModuleSettingsPages["Rings"] = SettingsPage_Rings


-- --------------------------------------------------------------------------------
-- MODULE: SpotESP (VISUALS)
-- --------------------------------------------------------------------------------
local Card_SpotESP = Instance.new("Frame")
Card_SpotESP.Name = "SpotESPCard"
Card_SpotESP.Size = UDim2.new(1, -8, 0, 44)
Card_SpotESP.BackgroundColor3 = Theme.Card
Card_SpotESP.BorderSizePixel = 0
Card_SpotESP.Parent = CategoryScroll_visuals

local Corner_SpotESP = Instance.new("UICorner")
Corner_SpotESP.CornerRadius = UDim.new(0, 8)
Corner_SpotESP.Parent = Card_SpotESP

local Stroke_SpotESP = Instance.new("UIStroke")
Stroke_SpotESP.Color = Theme.Border
Stroke_SpotESP.Thickness = 1
Stroke_SpotESP.Parent = Card_SpotESP

local Label_SpotESP = Instance.new("TextLabel")
Label_SpotESP.Name = "SpotESPLabel"
Label_SpotESP.Size = UDim2.new(0.6, 0, 1, 0)
Label_SpotESP.Position = UDim2.new(0, 14, 0, 0)
Label_SpotESP.BackgroundTransparency = 1
Label_SpotESP.Font = Enum.Font.GothamMedium
Label_SpotESP.Text = "SpotESP"
Label_SpotESP.TextColor3 = Theme.Text
Label_SpotESP.TextSize = 13
Label_SpotESP.TextXAlignment = Enum.TextXAlignment.Left
Label_SpotESP.Parent = Card_SpotESP

local ToggleBtn_SpotESP = Instance.new("TextButton")
ToggleBtn_SpotESP.Name = "SpotESPToggle"
ToggleBtn_SpotESP.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_SpotESP.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_SpotESP.BackgroundColor3 = Theme.CardHover
ToggleBtn_SpotESP.TextColor3 = Theme.Text
ToggleBtn_SpotESP.Font = Enum.Font.GothamBold
ToggleBtn_SpotESP.Text = "OFF"
ToggleBtn_SpotESP.TextSize = 11
ToggleBtn_SpotESP.Parent = Card_SpotESP

local ToggleCorner_SpotESP = Instance.new("UICorner")
ToggleCorner_SpotESP.CornerRadius = UDim.new(0, 6)
ToggleCorner_SpotESP.Parent = ToggleBtn_SpotESP

local GearBtn_SpotESP = Instance.new("TextButton")
GearBtn_SpotESP.Name = "SpotESPGear"
GearBtn_SpotESP.Size = UDim2.new(0, 28, 0, 24)
GearBtn_SpotESP.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_SpotESP.BackgroundColor3 = Theme.CardHover
GearBtn_SpotESP.TextColor3 = Theme.SubText
GearBtn_SpotESP.Font = Enum.Font.Gotham
GearBtn_SpotESP.Text = "⚙"
GearBtn_SpotESP.TextSize = 14
GearBtn_SpotESP.Parent = Card_SpotESP

local GearCorner_SpotESP = Instance.new("UICorner")
GearCorner_SpotESP.CornerRadius = UDim.new(0, 6)
GearCorner_SpotESP.Parent = GearBtn_SpotESP

-- Dedicated Settings Page for SpotESP
local SettingsPage_SpotESP = Instance.new("Frame")
SettingsPage_SpotESP.Name = "SpotESPSettingsPage"
SettingsPage_SpotESP.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_SpotESP.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_SpotESP.BackgroundColor3 = Theme.Sidebar
SettingsPage_SpotESP.BorderSizePixel = 0
SettingsPage_SpotESP.Visible = false
SettingsPage_SpotESP.Parent = Content

local SettingsCorner_SpotESP = Instance.new("UICorner")
SettingsCorner_SpotESP.CornerRadius = UDim.new(0, 10)
SettingsCorner_SpotESP.Parent = SettingsPage_SpotESP

local SettingsHeader_SpotESP = Instance.new("Frame")
SettingsHeader_SpotESP.Name = "Header"
SettingsHeader_SpotESP.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_SpotESP.BackgroundTransparency = 1
SettingsHeader_SpotESP.Parent = SettingsPage_SpotESP

local BackBtn_SpotESP = Instance.new("TextButton")
BackBtn_SpotESP.Name = "BackButton"
BackBtn_SpotESP.Size = UDim2.new(0, 32, 0, 28)
BackBtn_SpotESP.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_SpotESP.BackgroundColor3 = Theme.Card
BackBtn_SpotESP.TextColor3 = Theme.Text
BackBtn_SpotESP.Font = Enum.Font.GothamBold
BackBtn_SpotESP.Text = "<"
BackBtn_SpotESP.TextSize = 14
BackBtn_SpotESP.Parent = SettingsHeader_SpotESP

local BackCorner_SpotESP = Instance.new("UICorner")
BackCorner_SpotESP.CornerRadius = UDim.new(0, 6)
BackCorner_SpotESP.Parent = BackBtn_SpotESP

local HeaderTitle_SpotESP = Instance.new("TextLabel")
HeaderTitle_SpotESP.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_SpotESP.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_SpotESP.BackgroundTransparency = 1
HeaderTitle_SpotESP.Font = Enum.Font.GothamBold
HeaderTitle_SpotESP.Text = "SpotESP Settings"
HeaderTitle_SpotESP.TextColor3 = Theme.Text
HeaderTitle_SpotESP.TextSize = 14
HeaderTitle_SpotESP.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_SpotESP.Parent = SettingsHeader_SpotESP

local DescLabel_SpotESP = Instance.new("TextLabel")
DescLabel_SpotESP.Size = UDim2.new(1, -24, 0, 36)
DescLabel_SpotESP.Position = UDim2.new(0, 12, 0, 44)
DescLabel_SpotESP.BackgroundTransparency = 1
DescLabel_SpotESP.Font = Enum.Font.Gotham
DescLabel_SpotESP.Text = 'Full-body player highlighting / Chams with customizable fill and outline colors.'
DescLabel_SpotESP.TextColor3 = Theme.SubText
DescLabel_SpotESP.TextSize = 11
DescLabel_SpotESP.TextWrapped = true
DescLabel_SpotESP.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_SpotESP.Parent = SettingsPage_SpotESP

local OptionsContainer_SpotESP = Instance.new("ScrollingFrame")
OptionsContainer_SpotESP.Name = "Options"
OptionsContainer_SpotESP.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_SpotESP.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_SpotESP.BackgroundTransparency = 1
OptionsContainer_SpotESP.ScrollBarThickness = 3
OptionsContainer_SpotESP.Parent = SettingsPage_SpotESP

local OptionsList_SpotESP = Instance.new("UIListLayout")
OptionsList_SpotESP.Padding = UDim.new(0, 8)
OptionsList_SpotESP.Parent = OptionsContainer_SpotESP


-- Option: SpotESP.FillTransparency
local OptRow_SpotESP_FillTransparency = Instance.new("Frame")
OptRow_SpotESP_FillTransparency.Name = "Row_FillTransparency"
OptRow_SpotESP_FillTransparency.Size = UDim2.new(1, -8, 0, 38)
OptRow_SpotESP_FillTransparency.BackgroundColor3 = Theme.Card
OptRow_SpotESP_FillTransparency.Parent = OptionsContainer_SpotESP

local OptCorner_SpotESP_FillTransparency = Instance.new("UICorner")
OptCorner_SpotESP_FillTransparency.CornerRadius = UDim.new(0, 6)
OptCorner_SpotESP_FillTransparency.Parent = OptRow_SpotESP_FillTransparency

local OptTitle_SpotESP_FillTransparency = Instance.new("TextLabel")
OptTitle_SpotESP_FillTransparency.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_SpotESP_FillTransparency.Position = UDim2.new(0, 10, 0, 0)
OptTitle_SpotESP_FillTransparency.BackgroundTransparency = 1
OptTitle_SpotESP_FillTransparency.Font = Enum.Font.Gotham
OptTitle_SpotESP_FillTransparency.Text = "FillTransparency"
OptTitle_SpotESP_FillTransparency.TextColor3 = Theme.Text
OptTitle_SpotESP_FillTransparency.TextSize = 12
OptTitle_SpotESP_FillTransparency.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_SpotESP_FillTransparency.Parent = OptRow_SpotESP_FillTransparency


local OptInput_SpotESP_FillTransparency = Instance.new("TextBox")
OptInput_SpotESP_FillTransparency.Size = UDim2.new(0, 60, 0, 22)
OptInput_SpotESP_FillTransparency.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_SpotESP_FillTransparency.BackgroundColor3 = Theme.CardHover
OptInput_SpotESP_FillTransparency.TextColor3 = Theme.Accent
OptInput_SpotESP_FillTransparency.Font = Enum.Font.GothamBold
OptInput_SpotESP_FillTransparency.Text = tostring(ModuleState["SpotESP"].Settings.FillTransparency)
OptInput_SpotESP_FillTransparency.TextSize = 11
OptInput_SpotESP_FillTransparency.Parent = OptRow_SpotESP_FillTransparency

local OptInputCorner_SpotESP_FillTransparency = Instance.new("UICorner")
OptInputCorner_SpotESP_FillTransparency.CornerRadius = UDim.new(0, 4)
OptInputCorner_SpotESP_FillTransparency.Parent = OptInput_SpotESP_FillTransparency

OptInput_SpotESP_FillTransparency.FocusLost:Connect(function()
    local n = tonumber(OptInput_SpotESP_FillTransparency.Text)
    if n then
        ModuleState["SpotESP"].Settings.FillTransparency = n
        ShowToast("SpotESP FillTransparency set to " .. tostring(n))
    else
        OptInput_SpotESP_FillTransparency.Text = tostring(ModuleState["SpotESP"].Settings.FillTransparency)
    end
end)


-- Option: SpotESP.OutlineTransparency
local OptRow_SpotESP_OutlineTransparency = Instance.new("Frame")
OptRow_SpotESP_OutlineTransparency.Name = "Row_OutlineTransparency"
OptRow_SpotESP_OutlineTransparency.Size = UDim2.new(1, -8, 0, 38)
OptRow_SpotESP_OutlineTransparency.BackgroundColor3 = Theme.Card
OptRow_SpotESP_OutlineTransparency.Parent = OptionsContainer_SpotESP

local OptCorner_SpotESP_OutlineTransparency = Instance.new("UICorner")
OptCorner_SpotESP_OutlineTransparency.CornerRadius = UDim.new(0, 6)
OptCorner_SpotESP_OutlineTransparency.Parent = OptRow_SpotESP_OutlineTransparency

local OptTitle_SpotESP_OutlineTransparency = Instance.new("TextLabel")
OptTitle_SpotESP_OutlineTransparency.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_SpotESP_OutlineTransparency.Position = UDim2.new(0, 10, 0, 0)
OptTitle_SpotESP_OutlineTransparency.BackgroundTransparency = 1
OptTitle_SpotESP_OutlineTransparency.Font = Enum.Font.Gotham
OptTitle_SpotESP_OutlineTransparency.Text = "OutlineTransparency"
OptTitle_SpotESP_OutlineTransparency.TextColor3 = Theme.Text
OptTitle_SpotESP_OutlineTransparency.TextSize = 12
OptTitle_SpotESP_OutlineTransparency.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_SpotESP_OutlineTransparency.Parent = OptRow_SpotESP_OutlineTransparency


local OptInput_SpotESP_OutlineTransparency = Instance.new("TextBox")
OptInput_SpotESP_OutlineTransparency.Size = UDim2.new(0, 60, 0, 22)
OptInput_SpotESP_OutlineTransparency.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_SpotESP_OutlineTransparency.BackgroundColor3 = Theme.CardHover
OptInput_SpotESP_OutlineTransparency.TextColor3 = Theme.Accent
OptInput_SpotESP_OutlineTransparency.Font = Enum.Font.GothamBold
OptInput_SpotESP_OutlineTransparency.Text = tostring(ModuleState["SpotESP"].Settings.OutlineTransparency)
OptInput_SpotESP_OutlineTransparency.TextSize = 11
OptInput_SpotESP_OutlineTransparency.Parent = OptRow_SpotESP_OutlineTransparency

local OptInputCorner_SpotESP_OutlineTransparency = Instance.new("UICorner")
OptInputCorner_SpotESP_OutlineTransparency.CornerRadius = UDim.new(0, 4)
OptInputCorner_SpotESP_OutlineTransparency.Parent = OptInput_SpotESP_OutlineTransparency

OptInput_SpotESP_OutlineTransparency.FocusLost:Connect(function()
    local n = tonumber(OptInput_SpotESP_OutlineTransparency.Text)
    if n then
        ModuleState["SpotESP"].Settings.OutlineTransparency = n
        ShowToast("SpotESP OutlineTransparency set to " .. tostring(n))
    else
        OptInput_SpotESP_OutlineTransparency.Text = tostring(ModuleState["SpotESP"].Settings.OutlineTransparency)
    end
end)


-- Module Event Connections for SpotESP
ToggleBtn_SpotESP.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["SpotESP"].Enabled = not ModuleState["SpotESP"].Enabled
    ToggleBtn_SpotESP.BackgroundColor3 = ModuleState["SpotESP"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_SpotESP.Text = ModuleState["SpotESP"].Enabled and "ON" or "OFF"
    ShowToast("SpotESP: " .. (ModuleState["SpotESP"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_SpotESP.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_visuals.Visible = false
    SettingsPage_SpotESP.Visible = true
end)

BackBtn_SpotESP.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_SpotESP.Visible = false
    CategoryScroll_visuals.Visible = true
end)

ModuleCards["SpotESP"] = Card_SpotESP
ModuleSettingsPages["SpotESP"] = SettingsPage_SpotESP


-- --------------------------------------------------------------------------------
-- MODULE: LookSnap (VISUALS)
-- --------------------------------------------------------------------------------
local Card_LookSnap = Instance.new("Frame")
Card_LookSnap.Name = "LookSnapCard"
Card_LookSnap.Size = UDim2.new(1, -8, 0, 44)
Card_LookSnap.BackgroundColor3 = Theme.Card
Card_LookSnap.BorderSizePixel = 0
Card_LookSnap.Parent = CategoryScroll_visuals

local Corner_LookSnap = Instance.new("UICorner")
Corner_LookSnap.CornerRadius = UDim.new(0, 8)
Corner_LookSnap.Parent = Card_LookSnap

local Stroke_LookSnap = Instance.new("UIStroke")
Stroke_LookSnap.Color = Theme.Border
Stroke_LookSnap.Thickness = 1
Stroke_LookSnap.Parent = Card_LookSnap

local Label_LookSnap = Instance.new("TextLabel")
Label_LookSnap.Name = "LookSnapLabel"
Label_LookSnap.Size = UDim2.new(0.6, 0, 1, 0)
Label_LookSnap.Position = UDim2.new(0, 14, 0, 0)
Label_LookSnap.BackgroundTransparency = 1
Label_LookSnap.Font = Enum.Font.GothamMedium
Label_LookSnap.Text = "LookSnap"
Label_LookSnap.TextColor3 = Theme.Text
Label_LookSnap.TextSize = 13
Label_LookSnap.TextXAlignment = Enum.TextXAlignment.Left
Label_LookSnap.Parent = Card_LookSnap

local ToggleBtn_LookSnap = Instance.new("TextButton")
ToggleBtn_LookSnap.Name = "LookSnapToggle"
ToggleBtn_LookSnap.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_LookSnap.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_LookSnap.BackgroundColor3 = Theme.CardHover
ToggleBtn_LookSnap.TextColor3 = Theme.Text
ToggleBtn_LookSnap.Font = Enum.Font.GothamBold
ToggleBtn_LookSnap.Text = "OFF"
ToggleBtn_LookSnap.TextSize = 11
ToggleBtn_LookSnap.Parent = Card_LookSnap

local ToggleCorner_LookSnap = Instance.new("UICorner")
ToggleCorner_LookSnap.CornerRadius = UDim.new(0, 6)
ToggleCorner_LookSnap.Parent = ToggleBtn_LookSnap

local GearBtn_LookSnap = Instance.new("TextButton")
GearBtn_LookSnap.Name = "LookSnapGear"
GearBtn_LookSnap.Size = UDim2.new(0, 28, 0, 24)
GearBtn_LookSnap.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_LookSnap.BackgroundColor3 = Theme.CardHover
GearBtn_LookSnap.TextColor3 = Theme.SubText
GearBtn_LookSnap.Font = Enum.Font.Gotham
GearBtn_LookSnap.Text = "⚙"
GearBtn_LookSnap.TextSize = 14
GearBtn_LookSnap.Parent = Card_LookSnap

local GearCorner_LookSnap = Instance.new("UICorner")
GearCorner_LookSnap.CornerRadius = UDim.new(0, 6)
GearCorner_LookSnap.Parent = GearBtn_LookSnap

-- Dedicated Settings Page for LookSnap
local SettingsPage_LookSnap = Instance.new("Frame")
SettingsPage_LookSnap.Name = "LookSnapSettingsPage"
SettingsPage_LookSnap.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_LookSnap.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_LookSnap.BackgroundColor3 = Theme.Sidebar
SettingsPage_LookSnap.BorderSizePixel = 0
SettingsPage_LookSnap.Visible = false
SettingsPage_LookSnap.Parent = Content

local SettingsCorner_LookSnap = Instance.new("UICorner")
SettingsCorner_LookSnap.CornerRadius = UDim.new(0, 10)
SettingsCorner_LookSnap.Parent = SettingsPage_LookSnap

local SettingsHeader_LookSnap = Instance.new("Frame")
SettingsHeader_LookSnap.Name = "Header"
SettingsHeader_LookSnap.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_LookSnap.BackgroundTransparency = 1
SettingsHeader_LookSnap.Parent = SettingsPage_LookSnap

local BackBtn_LookSnap = Instance.new("TextButton")
BackBtn_LookSnap.Name = "BackButton"
BackBtn_LookSnap.Size = UDim2.new(0, 32, 0, 28)
BackBtn_LookSnap.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_LookSnap.BackgroundColor3 = Theme.Card
BackBtn_LookSnap.TextColor3 = Theme.Text
BackBtn_LookSnap.Font = Enum.Font.GothamBold
BackBtn_LookSnap.Text = "<"
BackBtn_LookSnap.TextSize = 14
BackBtn_LookSnap.Parent = SettingsHeader_LookSnap

local BackCorner_LookSnap = Instance.new("UICorner")
BackCorner_LookSnap.CornerRadius = UDim.new(0, 6)
BackCorner_LookSnap.Parent = BackBtn_LookSnap

local HeaderTitle_LookSnap = Instance.new("TextLabel")
HeaderTitle_LookSnap.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_LookSnap.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_LookSnap.BackgroundTransparency = 1
HeaderTitle_LookSnap.Font = Enum.Font.GothamBold
HeaderTitle_LookSnap.Text = "LookSnap Settings"
HeaderTitle_LookSnap.TextColor3 = Theme.Text
HeaderTitle_LookSnap.TextSize = 14
HeaderTitle_LookSnap.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_LookSnap.Parent = SettingsHeader_LookSnap

local DescLabel_LookSnap = Instance.new("TextLabel")
DescLabel_LookSnap.Size = UDim2.new(1, -24, 0, 36)
DescLabel_LookSnap.Position = UDim2.new(0, 12, 0, 44)
DescLabel_LookSnap.BackgroundTransparency = 1
DescLabel_LookSnap.Font = Enum.Font.Gotham
DescLabel_LookSnap.Text = 'Locks camera look vector to target head position.'
DescLabel_LookSnap.TextColor3 = Theme.SubText
DescLabel_LookSnap.TextSize = 11
DescLabel_LookSnap.TextWrapped = true
DescLabel_LookSnap.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_LookSnap.Parent = SettingsPage_LookSnap

local OptionsContainer_LookSnap = Instance.new("ScrollingFrame")
OptionsContainer_LookSnap.Name = "Options"
OptionsContainer_LookSnap.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_LookSnap.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_LookSnap.BackgroundTransparency = 1
OptionsContainer_LookSnap.ScrollBarThickness = 3
OptionsContainer_LookSnap.Parent = SettingsPage_LookSnap

local OptionsList_LookSnap = Instance.new("UIListLayout")
OptionsList_LookSnap.Padding = UDim.new(0, 8)
OptionsList_LookSnap.Parent = OptionsContainer_LookSnap


-- Option: LookSnap.Smoothness
local OptRow_LookSnap_Smoothness = Instance.new("Frame")
OptRow_LookSnap_Smoothness.Name = "Row_Smoothness"
OptRow_LookSnap_Smoothness.Size = UDim2.new(1, -8, 0, 38)
OptRow_LookSnap_Smoothness.BackgroundColor3 = Theme.Card
OptRow_LookSnap_Smoothness.Parent = OptionsContainer_LookSnap

local OptCorner_LookSnap_Smoothness = Instance.new("UICorner")
OptCorner_LookSnap_Smoothness.CornerRadius = UDim.new(0, 6)
OptCorner_LookSnap_Smoothness.Parent = OptRow_LookSnap_Smoothness

local OptTitle_LookSnap_Smoothness = Instance.new("TextLabel")
OptTitle_LookSnap_Smoothness.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_LookSnap_Smoothness.Position = UDim2.new(0, 10, 0, 0)
OptTitle_LookSnap_Smoothness.BackgroundTransparency = 1
OptTitle_LookSnap_Smoothness.Font = Enum.Font.Gotham
OptTitle_LookSnap_Smoothness.Text = "Smoothness"
OptTitle_LookSnap_Smoothness.TextColor3 = Theme.Text
OptTitle_LookSnap_Smoothness.TextSize = 12
OptTitle_LookSnap_Smoothness.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_LookSnap_Smoothness.Parent = OptRow_LookSnap_Smoothness


local OptInput_LookSnap_Smoothness = Instance.new("TextBox")
OptInput_LookSnap_Smoothness.Size = UDim2.new(0, 60, 0, 22)
OptInput_LookSnap_Smoothness.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_LookSnap_Smoothness.BackgroundColor3 = Theme.CardHover
OptInput_LookSnap_Smoothness.TextColor3 = Theme.Accent
OptInput_LookSnap_Smoothness.Font = Enum.Font.GothamBold
OptInput_LookSnap_Smoothness.Text = tostring(ModuleState["LookSnap"].Settings.Smoothness)
OptInput_LookSnap_Smoothness.TextSize = 11
OptInput_LookSnap_Smoothness.Parent = OptRow_LookSnap_Smoothness

local OptInputCorner_LookSnap_Smoothness = Instance.new("UICorner")
OptInputCorner_LookSnap_Smoothness.CornerRadius = UDim.new(0, 4)
OptInputCorner_LookSnap_Smoothness.Parent = OptInput_LookSnap_Smoothness

OptInput_LookSnap_Smoothness.FocusLost:Connect(function()
    local n = tonumber(OptInput_LookSnap_Smoothness.Text)
    if n then
        ModuleState["LookSnap"].Settings.Smoothness = n
        ShowToast("LookSnap Smoothness set to " .. tostring(n))
    else
        OptInput_LookSnap_Smoothness.Text = tostring(ModuleState["LookSnap"].Settings.Smoothness)
    end
end)


-- Module Event Connections for LookSnap
ToggleBtn_LookSnap.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["LookSnap"].Enabled = not ModuleState["LookSnap"].Enabled
    ToggleBtn_LookSnap.BackgroundColor3 = ModuleState["LookSnap"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_LookSnap.Text = ModuleState["LookSnap"].Enabled and "ON" or "OFF"
    ShowToast("LookSnap: " .. (ModuleState["LookSnap"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_LookSnap.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_visuals.Visible = false
    SettingsPage_LookSnap.Visible = true
end)

BackBtn_LookSnap.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_LookSnap.Visible = false
    CategoryScroll_visuals.Visible = true
end)

ModuleCards["LookSnap"] = Card_LookSnap
ModuleSettingsPages["LookSnap"] = SettingsPage_LookSnap


-- --------------------------------------------------------------------------------
-- MODULE: HitboxExpander (VISUALS)
-- --------------------------------------------------------------------------------
local Card_HitboxExpander = Instance.new("Frame")
Card_HitboxExpander.Name = "HitboxExpanderCard"
Card_HitboxExpander.Size = UDim2.new(1, -8, 0, 44)
Card_HitboxExpander.BackgroundColor3 = Theme.Card
Card_HitboxExpander.BorderSizePixel = 0
Card_HitboxExpander.Parent = CategoryScroll_visuals

local Corner_HitboxExpander = Instance.new("UICorner")
Corner_HitboxExpander.CornerRadius = UDim.new(0, 8)
Corner_HitboxExpander.Parent = Card_HitboxExpander

local Stroke_HitboxExpander = Instance.new("UIStroke")
Stroke_HitboxExpander.Color = Theme.Border
Stroke_HitboxExpander.Thickness = 1
Stroke_HitboxExpander.Parent = Card_HitboxExpander

local Label_HitboxExpander = Instance.new("TextLabel")
Label_HitboxExpander.Name = "HitboxExpanderLabel"
Label_HitboxExpander.Size = UDim2.new(0.6, 0, 1, 0)
Label_HitboxExpander.Position = UDim2.new(0, 14, 0, 0)
Label_HitboxExpander.BackgroundTransparency = 1
Label_HitboxExpander.Font = Enum.Font.GothamMedium
Label_HitboxExpander.Text = "HitboxExpander"
Label_HitboxExpander.TextColor3 = Theme.Text
Label_HitboxExpander.TextSize = 13
Label_HitboxExpander.TextXAlignment = Enum.TextXAlignment.Left
Label_HitboxExpander.Parent = Card_HitboxExpander

local ToggleBtn_HitboxExpander = Instance.new("TextButton")
ToggleBtn_HitboxExpander.Name = "HitboxExpanderToggle"
ToggleBtn_HitboxExpander.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_HitboxExpander.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_HitboxExpander.BackgroundColor3 = Theme.CardHover
ToggleBtn_HitboxExpander.TextColor3 = Theme.Text
ToggleBtn_HitboxExpander.Font = Enum.Font.GothamBold
ToggleBtn_HitboxExpander.Text = "OFF"
ToggleBtn_HitboxExpander.TextSize = 11
ToggleBtn_HitboxExpander.Parent = Card_HitboxExpander

local ToggleCorner_HitboxExpander = Instance.new("UICorner")
ToggleCorner_HitboxExpander.CornerRadius = UDim.new(0, 6)
ToggleCorner_HitboxExpander.Parent = ToggleBtn_HitboxExpander

local GearBtn_HitboxExpander = Instance.new("TextButton")
GearBtn_HitboxExpander.Name = "HitboxExpanderGear"
GearBtn_HitboxExpander.Size = UDim2.new(0, 28, 0, 24)
GearBtn_HitboxExpander.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_HitboxExpander.BackgroundColor3 = Theme.CardHover
GearBtn_HitboxExpander.TextColor3 = Theme.SubText
GearBtn_HitboxExpander.Font = Enum.Font.Gotham
GearBtn_HitboxExpander.Text = "⚙"
GearBtn_HitboxExpander.TextSize = 14
GearBtn_HitboxExpander.Parent = Card_HitboxExpander

local GearCorner_HitboxExpander = Instance.new("UICorner")
GearCorner_HitboxExpander.CornerRadius = UDim.new(0, 6)
GearCorner_HitboxExpander.Parent = GearBtn_HitboxExpander

-- Dedicated Settings Page for HitboxExpander
local SettingsPage_HitboxExpander = Instance.new("Frame")
SettingsPage_HitboxExpander.Name = "HitboxExpanderSettingsPage"
SettingsPage_HitboxExpander.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_HitboxExpander.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_HitboxExpander.BackgroundColor3 = Theme.Sidebar
SettingsPage_HitboxExpander.BorderSizePixel = 0
SettingsPage_HitboxExpander.Visible = false
SettingsPage_HitboxExpander.Parent = Content

local SettingsCorner_HitboxExpander = Instance.new("UICorner")
SettingsCorner_HitboxExpander.CornerRadius = UDim.new(0, 10)
SettingsCorner_HitboxExpander.Parent = SettingsPage_HitboxExpander

local SettingsHeader_HitboxExpander = Instance.new("Frame")
SettingsHeader_HitboxExpander.Name = "Header"
SettingsHeader_HitboxExpander.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_HitboxExpander.BackgroundTransparency = 1
SettingsHeader_HitboxExpander.Parent = SettingsPage_HitboxExpander

local BackBtn_HitboxExpander = Instance.new("TextButton")
BackBtn_HitboxExpander.Name = "BackButton"
BackBtn_HitboxExpander.Size = UDim2.new(0, 32, 0, 28)
BackBtn_HitboxExpander.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_HitboxExpander.BackgroundColor3 = Theme.Card
BackBtn_HitboxExpander.TextColor3 = Theme.Text
BackBtn_HitboxExpander.Font = Enum.Font.GothamBold
BackBtn_HitboxExpander.Text = "<"
BackBtn_HitboxExpander.TextSize = 14
BackBtn_HitboxExpander.Parent = SettingsHeader_HitboxExpander

local BackCorner_HitboxExpander = Instance.new("UICorner")
BackCorner_HitboxExpander.CornerRadius = UDim.new(0, 6)
BackCorner_HitboxExpander.Parent = BackBtn_HitboxExpander

local HeaderTitle_HitboxExpander = Instance.new("TextLabel")
HeaderTitle_HitboxExpander.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_HitboxExpander.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_HitboxExpander.BackgroundTransparency = 1
HeaderTitle_HitboxExpander.Font = Enum.Font.GothamBold
HeaderTitle_HitboxExpander.Text = "HitboxExpander Settings"
HeaderTitle_HitboxExpander.TextColor3 = Theme.Text
HeaderTitle_HitboxExpander.TextSize = 14
HeaderTitle_HitboxExpander.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_HitboxExpander.Parent = SettingsHeader_HitboxExpander

local DescLabel_HitboxExpander = Instance.new("TextLabel")
DescLabel_HitboxExpander.Size = UDim2.new(1, -24, 0, 36)
DescLabel_HitboxExpander.Position = UDim2.new(0, 12, 0, 44)
DescLabel_HitboxExpander.BackgroundTransparency = 1
DescLabel_HitboxExpander.Font = Enum.Font.Gotham
DescLabel_HitboxExpander.Text = 'Expands enemy player Head and HumanoidRootPart hitbox sizes for easier hits.'
DescLabel_HitboxExpander.TextColor3 = Theme.SubText
DescLabel_HitboxExpander.TextSize = 11
DescLabel_HitboxExpander.TextWrapped = true
DescLabel_HitboxExpander.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_HitboxExpander.Parent = SettingsPage_HitboxExpander

local OptionsContainer_HitboxExpander = Instance.new("ScrollingFrame")
OptionsContainer_HitboxExpander.Name = "Options"
OptionsContainer_HitboxExpander.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_HitboxExpander.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_HitboxExpander.BackgroundTransparency = 1
OptionsContainer_HitboxExpander.ScrollBarThickness = 3
OptionsContainer_HitboxExpander.Parent = SettingsPage_HitboxExpander

local OptionsList_HitboxExpander = Instance.new("UIListLayout")
OptionsList_HitboxExpander.Padding = UDim.new(0, 8)
OptionsList_HitboxExpander.Parent = OptionsContainer_HitboxExpander


-- Option: HitboxExpander.Size
local OptRow_HitboxExpander_Size = Instance.new("Frame")
OptRow_HitboxExpander_Size.Name = "Row_Size"
OptRow_HitboxExpander_Size.Size = UDim2.new(1, -8, 0, 38)
OptRow_HitboxExpander_Size.BackgroundColor3 = Theme.Card
OptRow_HitboxExpander_Size.Parent = OptionsContainer_HitboxExpander

local OptCorner_HitboxExpander_Size = Instance.new("UICorner")
OptCorner_HitboxExpander_Size.CornerRadius = UDim.new(0, 6)
OptCorner_HitboxExpander_Size.Parent = OptRow_HitboxExpander_Size

local OptTitle_HitboxExpander_Size = Instance.new("TextLabel")
OptTitle_HitboxExpander_Size.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_HitboxExpander_Size.Position = UDim2.new(0, 10, 0, 0)
OptTitle_HitboxExpander_Size.BackgroundTransparency = 1
OptTitle_HitboxExpander_Size.Font = Enum.Font.Gotham
OptTitle_HitboxExpander_Size.Text = "Size"
OptTitle_HitboxExpander_Size.TextColor3 = Theme.Text
OptTitle_HitboxExpander_Size.TextSize = 12
OptTitle_HitboxExpander_Size.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_HitboxExpander_Size.Parent = OptRow_HitboxExpander_Size


local OptInput_HitboxExpander_Size = Instance.new("TextBox")
OptInput_HitboxExpander_Size.Size = UDim2.new(0, 60, 0, 22)
OptInput_HitboxExpander_Size.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_HitboxExpander_Size.BackgroundColor3 = Theme.CardHover
OptInput_HitboxExpander_Size.TextColor3 = Theme.Accent
OptInput_HitboxExpander_Size.Font = Enum.Font.GothamBold
OptInput_HitboxExpander_Size.Text = tostring(ModuleState["HitboxExpander"].Settings.Size)
OptInput_HitboxExpander_Size.TextSize = 11
OptInput_HitboxExpander_Size.Parent = OptRow_HitboxExpander_Size

local OptInputCorner_HitboxExpander_Size = Instance.new("UICorner")
OptInputCorner_HitboxExpander_Size.CornerRadius = UDim.new(0, 4)
OptInputCorner_HitboxExpander_Size.Parent = OptInput_HitboxExpander_Size

OptInput_HitboxExpander_Size.FocusLost:Connect(function()
    local n = tonumber(OptInput_HitboxExpander_Size.Text)
    if n then
        ModuleState["HitboxExpander"].Settings.Size = n
        ShowToast("HitboxExpander Size set to " .. tostring(n))
    else
        OptInput_HitboxExpander_Size.Text = tostring(ModuleState["HitboxExpander"].Settings.Size)
    end
end)


-- Option: HitboxExpander.Transparency
local OptRow_HitboxExpander_Transparency = Instance.new("Frame")
OptRow_HitboxExpander_Transparency.Name = "Row_Transparency"
OptRow_HitboxExpander_Transparency.Size = UDim2.new(1, -8, 0, 38)
OptRow_HitboxExpander_Transparency.BackgroundColor3 = Theme.Card
OptRow_HitboxExpander_Transparency.Parent = OptionsContainer_HitboxExpander

local OptCorner_HitboxExpander_Transparency = Instance.new("UICorner")
OptCorner_HitboxExpander_Transparency.CornerRadius = UDim.new(0, 6)
OptCorner_HitboxExpander_Transparency.Parent = OptRow_HitboxExpander_Transparency

local OptTitle_HitboxExpander_Transparency = Instance.new("TextLabel")
OptTitle_HitboxExpander_Transparency.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_HitboxExpander_Transparency.Position = UDim2.new(0, 10, 0, 0)
OptTitle_HitboxExpander_Transparency.BackgroundTransparency = 1
OptTitle_HitboxExpander_Transparency.Font = Enum.Font.Gotham
OptTitle_HitboxExpander_Transparency.Text = "Transparency"
OptTitle_HitboxExpander_Transparency.TextColor3 = Theme.Text
OptTitle_HitboxExpander_Transparency.TextSize = 12
OptTitle_HitboxExpander_Transparency.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_HitboxExpander_Transparency.Parent = OptRow_HitboxExpander_Transparency


local OptInput_HitboxExpander_Transparency = Instance.new("TextBox")
OptInput_HitboxExpander_Transparency.Size = UDim2.new(0, 60, 0, 22)
OptInput_HitboxExpander_Transparency.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_HitboxExpander_Transparency.BackgroundColor3 = Theme.CardHover
OptInput_HitboxExpander_Transparency.TextColor3 = Theme.Accent
OptInput_HitboxExpander_Transparency.Font = Enum.Font.GothamBold
OptInput_HitboxExpander_Transparency.Text = tostring(ModuleState["HitboxExpander"].Settings.Transparency)
OptInput_HitboxExpander_Transparency.TextSize = 11
OptInput_HitboxExpander_Transparency.Parent = OptRow_HitboxExpander_Transparency

local OptInputCorner_HitboxExpander_Transparency = Instance.new("UICorner")
OptInputCorner_HitboxExpander_Transparency.CornerRadius = UDim.new(0, 4)
OptInputCorner_HitboxExpander_Transparency.Parent = OptInput_HitboxExpander_Transparency

OptInput_HitboxExpander_Transparency.FocusLost:Connect(function()
    local n = tonumber(OptInput_HitboxExpander_Transparency.Text)
    if n then
        ModuleState["HitboxExpander"].Settings.Transparency = n
        ShowToast("HitboxExpander Transparency set to " .. tostring(n))
    else
        OptInput_HitboxExpander_Transparency.Text = tostring(ModuleState["HitboxExpander"].Settings.Transparency)
    end
end)


-- Option: HitboxExpander.TargetPart
local OptRow_HitboxExpander_TargetPart = Instance.new("Frame")
OptRow_HitboxExpander_TargetPart.Name = "Row_TargetPart"
OptRow_HitboxExpander_TargetPart.Size = UDim2.new(1, -8, 0, 38)
OptRow_HitboxExpander_TargetPart.BackgroundColor3 = Theme.Card
OptRow_HitboxExpander_TargetPart.Parent = OptionsContainer_HitboxExpander

local OptCorner_HitboxExpander_TargetPart = Instance.new("UICorner")
OptCorner_HitboxExpander_TargetPart.CornerRadius = UDim.new(0, 6)
OptCorner_HitboxExpander_TargetPart.Parent = OptRow_HitboxExpander_TargetPart

local OptTitle_HitboxExpander_TargetPart = Instance.new("TextLabel")
OptTitle_HitboxExpander_TargetPart.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_HitboxExpander_TargetPart.Position = UDim2.new(0, 10, 0, 0)
OptTitle_HitboxExpander_TargetPart.BackgroundTransparency = 1
OptTitle_HitboxExpander_TargetPart.Font = Enum.Font.Gotham
OptTitle_HitboxExpander_TargetPart.Text = "TargetPart"
OptTitle_HitboxExpander_TargetPart.TextColor3 = Theme.Text
OptTitle_HitboxExpander_TargetPart.TextSize = 12
OptTitle_HitboxExpander_TargetPart.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_HitboxExpander_TargetPart.Parent = OptRow_HitboxExpander_TargetPart


local OptInput_HitboxExpander_TargetPart = Instance.new("TextBox")
OptInput_HitboxExpander_TargetPart.Size = UDim2.new(0, 80, 0, 22)
OptInput_HitboxExpander_TargetPart.Position = UDim2.new(1, -90, 0.5, -11)
OptInput_HitboxExpander_TargetPart.BackgroundColor3 = Theme.CardHover
OptInput_HitboxExpander_TargetPart.TextColor3 = Theme.Accent
OptInput_HitboxExpander_TargetPart.Font = Enum.Font.Gotham
OptInput_HitboxExpander_TargetPart.Text = tostring(ModuleState["HitboxExpander"].Settings.TargetPart)
OptInput_HitboxExpander_TargetPart.TextSize = 11
OptInput_HitboxExpander_TargetPart.Parent = OptRow_HitboxExpander_TargetPart

local OptInputCorner_HitboxExpander_TargetPart = Instance.new("UICorner")
OptInputCorner_HitboxExpander_TargetPart.CornerRadius = UDim.new(0, 4)
OptInputCorner_HitboxExpander_TargetPart.Parent = OptInput_HitboxExpander_TargetPart

OptInput_HitboxExpander_TargetPart.FocusLost:Connect(function()
    ModuleState["HitboxExpander"].Settings.TargetPart = OptInput_HitboxExpander_TargetPart.Text
    ShowToast("HitboxExpander TargetPart updated")
end)


-- Module Event Connections for HitboxExpander
ToggleBtn_HitboxExpander.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["HitboxExpander"].Enabled = not ModuleState["HitboxExpander"].Enabled
    ToggleBtn_HitboxExpander.BackgroundColor3 = ModuleState["HitboxExpander"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_HitboxExpander.Text = ModuleState["HitboxExpander"].Enabled and "ON" or "OFF"
    ShowToast("HitboxExpander: " .. (ModuleState["HitboxExpander"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_HitboxExpander.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_visuals.Visible = false
    SettingsPage_HitboxExpander.Visible = true
end)

BackBtn_HitboxExpander.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_HitboxExpander.Visible = false
    CategoryScroll_visuals.Visible = true
end)

ModuleCards["HitboxExpander"] = Card_HitboxExpander
ModuleSettingsPages["HitboxExpander"] = SettingsPage_HitboxExpander


-- --------------------------------------------------------------------------------
-- MODULE: Camera (VISUALS)
-- --------------------------------------------------------------------------------
local Card_Camera = Instance.new("Frame")
Card_Camera.Name = "CameraCard"
Card_Camera.Size = UDim2.new(1, -8, 0, 44)
Card_Camera.BackgroundColor3 = Theme.Card
Card_Camera.BorderSizePixel = 0
Card_Camera.Parent = CategoryScroll_visuals

local Corner_Camera = Instance.new("UICorner")
Corner_Camera.CornerRadius = UDim.new(0, 8)
Corner_Camera.Parent = Card_Camera

local Stroke_Camera = Instance.new("UIStroke")
Stroke_Camera.Color = Theme.Border
Stroke_Camera.Thickness = 1
Stroke_Camera.Parent = Card_Camera

local Label_Camera = Instance.new("TextLabel")
Label_Camera.Name = "CameraLabel"
Label_Camera.Size = UDim2.new(0.6, 0, 1, 0)
Label_Camera.Position = UDim2.new(0, 14, 0, 0)
Label_Camera.BackgroundTransparency = 1
Label_Camera.Font = Enum.Font.GothamMedium
Label_Camera.Text = "Camera"
Label_Camera.TextColor3 = Theme.Text
Label_Camera.TextSize = 13
Label_Camera.TextXAlignment = Enum.TextXAlignment.Left
Label_Camera.Parent = Card_Camera

local ToggleBtn_Camera = Instance.new("TextButton")
ToggleBtn_Camera.Name = "CameraToggle"
ToggleBtn_Camera.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_Camera.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_Camera.BackgroundColor3 = Theme.CardHover
ToggleBtn_Camera.TextColor3 = Theme.Text
ToggleBtn_Camera.Font = Enum.Font.GothamBold
ToggleBtn_Camera.Text = "OFF"
ToggleBtn_Camera.TextSize = 11
ToggleBtn_Camera.Parent = Card_Camera

local ToggleCorner_Camera = Instance.new("UICorner")
ToggleCorner_Camera.CornerRadius = UDim.new(0, 6)
ToggleCorner_Camera.Parent = ToggleBtn_Camera

local GearBtn_Camera = Instance.new("TextButton")
GearBtn_Camera.Name = "CameraGear"
GearBtn_Camera.Size = UDim2.new(0, 28, 0, 24)
GearBtn_Camera.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_Camera.BackgroundColor3 = Theme.CardHover
GearBtn_Camera.TextColor3 = Theme.SubText
GearBtn_Camera.Font = Enum.Font.Gotham
GearBtn_Camera.Text = "⚙"
GearBtn_Camera.TextSize = 14
GearBtn_Camera.Parent = Card_Camera

local GearCorner_Camera = Instance.new("UICorner")
GearCorner_Camera.CornerRadius = UDim.new(0, 6)
GearCorner_Camera.Parent = GearBtn_Camera

-- Dedicated Settings Page for Camera
local SettingsPage_Camera = Instance.new("Frame")
SettingsPage_Camera.Name = "CameraSettingsPage"
SettingsPage_Camera.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_Camera.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_Camera.BackgroundColor3 = Theme.Sidebar
SettingsPage_Camera.BorderSizePixel = 0
SettingsPage_Camera.Visible = false
SettingsPage_Camera.Parent = Content

local SettingsCorner_Camera = Instance.new("UICorner")
SettingsCorner_Camera.CornerRadius = UDim.new(0, 10)
SettingsCorner_Camera.Parent = SettingsPage_Camera

local SettingsHeader_Camera = Instance.new("Frame")
SettingsHeader_Camera.Name = "Header"
SettingsHeader_Camera.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_Camera.BackgroundTransparency = 1
SettingsHeader_Camera.Parent = SettingsPage_Camera

local BackBtn_Camera = Instance.new("TextButton")
BackBtn_Camera.Name = "BackButton"
BackBtn_Camera.Size = UDim2.new(0, 32, 0, 28)
BackBtn_Camera.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_Camera.BackgroundColor3 = Theme.Card
BackBtn_Camera.TextColor3 = Theme.Text
BackBtn_Camera.Font = Enum.Font.GothamBold
BackBtn_Camera.Text = "<"
BackBtn_Camera.TextSize = 14
BackBtn_Camera.Parent = SettingsHeader_Camera

local BackCorner_Camera = Instance.new("UICorner")
BackCorner_Camera.CornerRadius = UDim.new(0, 6)
BackCorner_Camera.Parent = BackBtn_Camera

local HeaderTitle_Camera = Instance.new("TextLabel")
HeaderTitle_Camera.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_Camera.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_Camera.BackgroundTransparency = 1
HeaderTitle_Camera.Font = Enum.Font.GothamBold
HeaderTitle_Camera.Text = "Camera Settings"
HeaderTitle_Camera.TextColor3 = Theme.Text
HeaderTitle_Camera.TextSize = 14
HeaderTitle_Camera.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_Camera.Parent = SettingsHeader_Camera

local DescLabel_Camera = Instance.new("TextLabel")
DescLabel_Camera.Size = UDim2.new(1, -24, 0, 36)
DescLabel_Camera.Position = UDim2.new(0, 12, 0, 44)
DescLabel_Camera.BackgroundTransparency = 1
DescLabel_Camera.Font = Enum.Font.Gotham
DescLabel_Camera.Text = 'Field of view (FOV) and maximum zoom distance controls.'
DescLabel_Camera.TextColor3 = Theme.SubText
DescLabel_Camera.TextSize = 11
DescLabel_Camera.TextWrapped = true
DescLabel_Camera.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_Camera.Parent = SettingsPage_Camera

local OptionsContainer_Camera = Instance.new("ScrollingFrame")
OptionsContainer_Camera.Name = "Options"
OptionsContainer_Camera.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_Camera.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_Camera.BackgroundTransparency = 1
OptionsContainer_Camera.ScrollBarThickness = 3
OptionsContainer_Camera.Parent = SettingsPage_Camera

local OptionsList_Camera = Instance.new("UIListLayout")
OptionsList_Camera.Padding = UDim.new(0, 8)
OptionsList_Camera.Parent = OptionsContainer_Camera


-- Option: Camera.FOV
local OptRow_Camera_FOV = Instance.new("Frame")
OptRow_Camera_FOV.Name = "Row_FOV"
OptRow_Camera_FOV.Size = UDim2.new(1, -8, 0, 38)
OptRow_Camera_FOV.BackgroundColor3 = Theme.Card
OptRow_Camera_FOV.Parent = OptionsContainer_Camera

local OptCorner_Camera_FOV = Instance.new("UICorner")
OptCorner_Camera_FOV.CornerRadius = UDim.new(0, 6)
OptCorner_Camera_FOV.Parent = OptRow_Camera_FOV

local OptTitle_Camera_FOV = Instance.new("TextLabel")
OptTitle_Camera_FOV.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Camera_FOV.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Camera_FOV.BackgroundTransparency = 1
OptTitle_Camera_FOV.Font = Enum.Font.Gotham
OptTitle_Camera_FOV.Text = "FOV"
OptTitle_Camera_FOV.TextColor3 = Theme.Text
OptTitle_Camera_FOV.TextSize = 12
OptTitle_Camera_FOV.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Camera_FOV.Parent = OptRow_Camera_FOV


local OptInput_Camera_FOV = Instance.new("TextBox")
OptInput_Camera_FOV.Size = UDim2.new(0, 60, 0, 22)
OptInput_Camera_FOV.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Camera_FOV.BackgroundColor3 = Theme.CardHover
OptInput_Camera_FOV.TextColor3 = Theme.Accent
OptInput_Camera_FOV.Font = Enum.Font.GothamBold
OptInput_Camera_FOV.Text = tostring(ModuleState["Camera"].Settings.FOV)
OptInput_Camera_FOV.TextSize = 11
OptInput_Camera_FOV.Parent = OptRow_Camera_FOV

local OptInputCorner_Camera_FOV = Instance.new("UICorner")
OptInputCorner_Camera_FOV.CornerRadius = UDim.new(0, 4)
OptInputCorner_Camera_FOV.Parent = OptInput_Camera_FOV

OptInput_Camera_FOV.FocusLost:Connect(function()
    local n = tonumber(OptInput_Camera_FOV.Text)
    if n then
        ModuleState["Camera"].Settings.FOV = n
        ShowToast("Camera FOV set to " .. tostring(n))
    else
        OptInput_Camera_FOV.Text = tostring(ModuleState["Camera"].Settings.FOV)
    end
end)


-- Option: Camera.MaxZoom
local OptRow_Camera_MaxZoom = Instance.new("Frame")
OptRow_Camera_MaxZoom.Name = "Row_MaxZoom"
OptRow_Camera_MaxZoom.Size = UDim2.new(1, -8, 0, 38)
OptRow_Camera_MaxZoom.BackgroundColor3 = Theme.Card
OptRow_Camera_MaxZoom.Parent = OptionsContainer_Camera

local OptCorner_Camera_MaxZoom = Instance.new("UICorner")
OptCorner_Camera_MaxZoom.CornerRadius = UDim.new(0, 6)
OptCorner_Camera_MaxZoom.Parent = OptRow_Camera_MaxZoom

local OptTitle_Camera_MaxZoom = Instance.new("TextLabel")
OptTitle_Camera_MaxZoom.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Camera_MaxZoom.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Camera_MaxZoom.BackgroundTransparency = 1
OptTitle_Camera_MaxZoom.Font = Enum.Font.Gotham
OptTitle_Camera_MaxZoom.Text = "MaxZoom"
OptTitle_Camera_MaxZoom.TextColor3 = Theme.Text
OptTitle_Camera_MaxZoom.TextSize = 12
OptTitle_Camera_MaxZoom.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Camera_MaxZoom.Parent = OptRow_Camera_MaxZoom


local OptInput_Camera_MaxZoom = Instance.new("TextBox")
OptInput_Camera_MaxZoom.Size = UDim2.new(0, 60, 0, 22)
OptInput_Camera_MaxZoom.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Camera_MaxZoom.BackgroundColor3 = Theme.CardHover
OptInput_Camera_MaxZoom.TextColor3 = Theme.Accent
OptInput_Camera_MaxZoom.Font = Enum.Font.GothamBold
OptInput_Camera_MaxZoom.Text = tostring(ModuleState["Camera"].Settings.MaxZoom)
OptInput_Camera_MaxZoom.TextSize = 11
OptInput_Camera_MaxZoom.Parent = OptRow_Camera_MaxZoom

local OptInputCorner_Camera_MaxZoom = Instance.new("UICorner")
OptInputCorner_Camera_MaxZoom.CornerRadius = UDim.new(0, 4)
OptInputCorner_Camera_MaxZoom.Parent = OptInput_Camera_MaxZoom

OptInput_Camera_MaxZoom.FocusLost:Connect(function()
    local n = tonumber(OptInput_Camera_MaxZoom.Text)
    if n then
        ModuleState["Camera"].Settings.MaxZoom = n
        ShowToast("Camera MaxZoom set to " .. tostring(n))
    else
        OptInput_Camera_MaxZoom.Text = tostring(ModuleState["Camera"].Settings.MaxZoom)
    end
end)


-- Module Event Connections for Camera
ToggleBtn_Camera.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Camera"].Enabled = not ModuleState["Camera"].Enabled
    ToggleBtn_Camera.BackgroundColor3 = ModuleState["Camera"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_Camera.Text = ModuleState["Camera"].Enabled and "ON" or "OFF"
    ShowToast("Camera: " .. (ModuleState["Camera"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_Camera.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_visuals.Visible = false
    SettingsPage_Camera.Visible = true
end)

BackBtn_Camera.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_Camera.Visible = false
    CategoryScroll_visuals.Visible = true
end)

ModuleCards["Camera"] = Card_Camera
ModuleSettingsPages["Camera"] = SettingsPage_Camera


-- --------------------------------------------------------------------------------
-- MODULE: Trails (VISUALS)
-- --------------------------------------------------------------------------------
local Card_Trails = Instance.new("Frame")
Card_Trails.Name = "TrailsCard"
Card_Trails.Size = UDim2.new(1, -8, 0, 44)
Card_Trails.BackgroundColor3 = Theme.Card
Card_Trails.BorderSizePixel = 0
Card_Trails.Parent = CategoryScroll_visuals

local Corner_Trails = Instance.new("UICorner")
Corner_Trails.CornerRadius = UDim.new(0, 8)
Corner_Trails.Parent = Card_Trails

local Stroke_Trails = Instance.new("UIStroke")
Stroke_Trails.Color = Theme.Border
Stroke_Trails.Thickness = 1
Stroke_Trails.Parent = Card_Trails

local Label_Trails = Instance.new("TextLabel")
Label_Trails.Name = "TrailsLabel"
Label_Trails.Size = UDim2.new(0.6, 0, 1, 0)
Label_Trails.Position = UDim2.new(0, 14, 0, 0)
Label_Trails.BackgroundTransparency = 1
Label_Trails.Font = Enum.Font.GothamMedium
Label_Trails.Text = "Trails"
Label_Trails.TextColor3 = Theme.Text
Label_Trails.TextSize = 13
Label_Trails.TextXAlignment = Enum.TextXAlignment.Left
Label_Trails.Parent = Card_Trails

local ToggleBtn_Trails = Instance.new("TextButton")
ToggleBtn_Trails.Name = "TrailsToggle"
ToggleBtn_Trails.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_Trails.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_Trails.BackgroundColor3 = Theme.CardHover
ToggleBtn_Trails.TextColor3 = Theme.Text
ToggleBtn_Trails.Font = Enum.Font.GothamBold
ToggleBtn_Trails.Text = "OFF"
ToggleBtn_Trails.TextSize = 11
ToggleBtn_Trails.Parent = Card_Trails

local ToggleCorner_Trails = Instance.new("UICorner")
ToggleCorner_Trails.CornerRadius = UDim.new(0, 6)
ToggleCorner_Trails.Parent = ToggleBtn_Trails

local GearBtn_Trails = Instance.new("TextButton")
GearBtn_Trails.Name = "TrailsGear"
GearBtn_Trails.Size = UDim2.new(0, 28, 0, 24)
GearBtn_Trails.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_Trails.BackgroundColor3 = Theme.CardHover
GearBtn_Trails.TextColor3 = Theme.SubText
GearBtn_Trails.Font = Enum.Font.Gotham
GearBtn_Trails.Text = "⚙"
GearBtn_Trails.TextSize = 14
GearBtn_Trails.Parent = Card_Trails

local GearCorner_Trails = Instance.new("UICorner")
GearCorner_Trails.CornerRadius = UDim.new(0, 6)
GearCorner_Trails.Parent = GearBtn_Trails

-- Dedicated Settings Page for Trails
local SettingsPage_Trails = Instance.new("Frame")
SettingsPage_Trails.Name = "TrailsSettingsPage"
SettingsPage_Trails.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_Trails.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_Trails.BackgroundColor3 = Theme.Sidebar
SettingsPage_Trails.BorderSizePixel = 0
SettingsPage_Trails.Visible = false
SettingsPage_Trails.Parent = Content

local SettingsCorner_Trails = Instance.new("UICorner")
SettingsCorner_Trails.CornerRadius = UDim.new(0, 10)
SettingsCorner_Trails.Parent = SettingsPage_Trails

local SettingsHeader_Trails = Instance.new("Frame")
SettingsHeader_Trails.Name = "Header"
SettingsHeader_Trails.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_Trails.BackgroundTransparency = 1
SettingsHeader_Trails.Parent = SettingsPage_Trails

local BackBtn_Trails = Instance.new("TextButton")
BackBtn_Trails.Name = "BackButton"
BackBtn_Trails.Size = UDim2.new(0, 32, 0, 28)
BackBtn_Trails.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_Trails.BackgroundColor3 = Theme.Card
BackBtn_Trails.TextColor3 = Theme.Text
BackBtn_Trails.Font = Enum.Font.GothamBold
BackBtn_Trails.Text = "<"
BackBtn_Trails.TextSize = 14
BackBtn_Trails.Parent = SettingsHeader_Trails

local BackCorner_Trails = Instance.new("UICorner")
BackCorner_Trails.CornerRadius = UDim.new(0, 6)
BackCorner_Trails.Parent = BackBtn_Trails

local HeaderTitle_Trails = Instance.new("TextLabel")
HeaderTitle_Trails.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_Trails.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_Trails.BackgroundTransparency = 1
HeaderTitle_Trails.Font = Enum.Font.GothamBold
HeaderTitle_Trails.Text = "Trails Settings"
HeaderTitle_Trails.TextColor3 = Theme.Text
HeaderTitle_Trails.TextSize = 14
HeaderTitle_Trails.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_Trails.Parent = SettingsHeader_Trails

local DescLabel_Trails = Instance.new("TextLabel")
DescLabel_Trails.Size = UDim2.new(1, -24, 0, 36)
DescLabel_Trails.Position = UDim2.new(0, 12, 0, 44)
DescLabel_Trails.BackgroundTransparency = 1
DescLabel_Trails.Font = Enum.Font.Gotham
DescLabel_Trails.Text = 'Attaches client-side cosmetic particle trails to character movement limbs.'
DescLabel_Trails.TextColor3 = Theme.SubText
DescLabel_Trails.TextSize = 11
DescLabel_Trails.TextWrapped = true
DescLabel_Trails.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_Trails.Parent = SettingsPage_Trails

local OptionsContainer_Trails = Instance.new("ScrollingFrame")
OptionsContainer_Trails.Name = "Options"
OptionsContainer_Trails.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_Trails.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_Trails.BackgroundTransparency = 1
OptionsContainer_Trails.ScrollBarThickness = 3
OptionsContainer_Trails.Parent = SettingsPage_Trails

local OptionsList_Trails = Instance.new("UIListLayout")
OptionsList_Trails.Padding = UDim.new(0, 8)
OptionsList_Trails.Parent = OptionsContainer_Trails


-- Option: Trails.Lifetime
local OptRow_Trails_Lifetime = Instance.new("Frame")
OptRow_Trails_Lifetime.Name = "Row_Lifetime"
OptRow_Trails_Lifetime.Size = UDim2.new(1, -8, 0, 38)
OptRow_Trails_Lifetime.BackgroundColor3 = Theme.Card
OptRow_Trails_Lifetime.Parent = OptionsContainer_Trails

local OptCorner_Trails_Lifetime = Instance.new("UICorner")
OptCorner_Trails_Lifetime.CornerRadius = UDim.new(0, 6)
OptCorner_Trails_Lifetime.Parent = OptRow_Trails_Lifetime

local OptTitle_Trails_Lifetime = Instance.new("TextLabel")
OptTitle_Trails_Lifetime.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Trails_Lifetime.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Trails_Lifetime.BackgroundTransparency = 1
OptTitle_Trails_Lifetime.Font = Enum.Font.Gotham
OptTitle_Trails_Lifetime.Text = "Lifetime"
OptTitle_Trails_Lifetime.TextColor3 = Theme.Text
OptTitle_Trails_Lifetime.TextSize = 12
OptTitle_Trails_Lifetime.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Trails_Lifetime.Parent = OptRow_Trails_Lifetime


local OptInput_Trails_Lifetime = Instance.new("TextBox")
OptInput_Trails_Lifetime.Size = UDim2.new(0, 60, 0, 22)
OptInput_Trails_Lifetime.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Trails_Lifetime.BackgroundColor3 = Theme.CardHover
OptInput_Trails_Lifetime.TextColor3 = Theme.Accent
OptInput_Trails_Lifetime.Font = Enum.Font.GothamBold
OptInput_Trails_Lifetime.Text = tostring(ModuleState["Trails"].Settings.Lifetime)
OptInput_Trails_Lifetime.TextSize = 11
OptInput_Trails_Lifetime.Parent = OptRow_Trails_Lifetime

local OptInputCorner_Trails_Lifetime = Instance.new("UICorner")
OptInputCorner_Trails_Lifetime.CornerRadius = UDim.new(0, 4)
OptInputCorner_Trails_Lifetime.Parent = OptInput_Trails_Lifetime

OptInput_Trails_Lifetime.FocusLost:Connect(function()
    local n = tonumber(OptInput_Trails_Lifetime.Text)
    if n then
        ModuleState["Trails"].Settings.Lifetime = n
        ShowToast("Trails Lifetime set to " .. tostring(n))
    else
        OptInput_Trails_Lifetime.Text = tostring(ModuleState["Trails"].Settings.Lifetime)
    end
end)


-- Option: Trails.Width
local OptRow_Trails_Width = Instance.new("Frame")
OptRow_Trails_Width.Name = "Row_Width"
OptRow_Trails_Width.Size = UDim2.new(1, -8, 0, 38)
OptRow_Trails_Width.BackgroundColor3 = Theme.Card
OptRow_Trails_Width.Parent = OptionsContainer_Trails

local OptCorner_Trails_Width = Instance.new("UICorner")
OptCorner_Trails_Width.CornerRadius = UDim.new(0, 6)
OptCorner_Trails_Width.Parent = OptRow_Trails_Width

local OptTitle_Trails_Width = Instance.new("TextLabel")
OptTitle_Trails_Width.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Trails_Width.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Trails_Width.BackgroundTransparency = 1
OptTitle_Trails_Width.Font = Enum.Font.Gotham
OptTitle_Trails_Width.Text = "Width"
OptTitle_Trails_Width.TextColor3 = Theme.Text
OptTitle_Trails_Width.TextSize = 12
OptTitle_Trails_Width.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Trails_Width.Parent = OptRow_Trails_Width


local OptInput_Trails_Width = Instance.new("TextBox")
OptInput_Trails_Width.Size = UDim2.new(0, 60, 0, 22)
OptInput_Trails_Width.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Trails_Width.BackgroundColor3 = Theme.CardHover
OptInput_Trails_Width.TextColor3 = Theme.Accent
OptInput_Trails_Width.Font = Enum.Font.GothamBold
OptInput_Trails_Width.Text = tostring(ModuleState["Trails"].Settings.Width)
OptInput_Trails_Width.TextSize = 11
OptInput_Trails_Width.Parent = OptRow_Trails_Width

local OptInputCorner_Trails_Width = Instance.new("UICorner")
OptInputCorner_Trails_Width.CornerRadius = UDim.new(0, 4)
OptInputCorner_Trails_Width.Parent = OptInput_Trails_Width

OptInput_Trails_Width.FocusLost:Connect(function()
    local n = tonumber(OptInput_Trails_Width.Text)
    if n then
        ModuleState["Trails"].Settings.Width = n
        ShowToast("Trails Width set to " .. tostring(n))
    else
        OptInput_Trails_Width.Text = tostring(ModuleState["Trails"].Settings.Width)
    end
end)


-- Module Event Connections for Trails
ToggleBtn_Trails.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Trails"].Enabled = not ModuleState["Trails"].Enabled
    ToggleBtn_Trails.BackgroundColor3 = ModuleState["Trails"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_Trails.Text = ModuleState["Trails"].Enabled and "ON" or "OFF"
    ShowToast("Trails: " .. (ModuleState["Trails"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_Trails.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_visuals.Visible = false
    SettingsPage_Trails.Visible = true
end)

BackBtn_Trails.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_Trails.Visible = false
    CategoryScroll_visuals.Visible = true
end)

ModuleCards["Trails"] = Card_Trails
ModuleSettingsPages["Trails"] = SettingsPage_Trails


-- --------------------------------------------------------------------------------
-- MODULE: Headfire (VISUALS)
-- --------------------------------------------------------------------------------
local Card_Headfire = Instance.new("Frame")
Card_Headfire.Name = "HeadfireCard"
Card_Headfire.Size = UDim2.new(1, -8, 0, 44)
Card_Headfire.BackgroundColor3 = Theme.Card
Card_Headfire.BorderSizePixel = 0
Card_Headfire.Parent = CategoryScroll_visuals

local Corner_Headfire = Instance.new("UICorner")
Corner_Headfire.CornerRadius = UDim.new(0, 8)
Corner_Headfire.Parent = Card_Headfire

local Stroke_Headfire = Instance.new("UIStroke")
Stroke_Headfire.Color = Theme.Border
Stroke_Headfire.Thickness = 1
Stroke_Headfire.Parent = Card_Headfire

local Label_Headfire = Instance.new("TextLabel")
Label_Headfire.Name = "HeadfireLabel"
Label_Headfire.Size = UDim2.new(0.6, 0, 1, 0)
Label_Headfire.Position = UDim2.new(0, 14, 0, 0)
Label_Headfire.BackgroundTransparency = 1
Label_Headfire.Font = Enum.Font.GothamMedium
Label_Headfire.Text = "Headfire"
Label_Headfire.TextColor3 = Theme.Text
Label_Headfire.TextSize = 13
Label_Headfire.TextXAlignment = Enum.TextXAlignment.Left
Label_Headfire.Parent = Card_Headfire

local ToggleBtn_Headfire = Instance.new("TextButton")
ToggleBtn_Headfire.Name = "HeadfireToggle"
ToggleBtn_Headfire.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_Headfire.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_Headfire.BackgroundColor3 = Theme.CardHover
ToggleBtn_Headfire.TextColor3 = Theme.Text
ToggleBtn_Headfire.Font = Enum.Font.GothamBold
ToggleBtn_Headfire.Text = "OFF"
ToggleBtn_Headfire.TextSize = 11
ToggleBtn_Headfire.Parent = Card_Headfire

local ToggleCorner_Headfire = Instance.new("UICorner")
ToggleCorner_Headfire.CornerRadius = UDim.new(0, 6)
ToggleCorner_Headfire.Parent = ToggleBtn_Headfire

local GearBtn_Headfire = Instance.new("TextButton")
GearBtn_Headfire.Name = "HeadfireGear"
GearBtn_Headfire.Size = UDim2.new(0, 28, 0, 24)
GearBtn_Headfire.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_Headfire.BackgroundColor3 = Theme.CardHover
GearBtn_Headfire.TextColor3 = Theme.SubText
GearBtn_Headfire.Font = Enum.Font.Gotham
GearBtn_Headfire.Text = "⚙"
GearBtn_Headfire.TextSize = 14
GearBtn_Headfire.Parent = Card_Headfire

local GearCorner_Headfire = Instance.new("UICorner")
GearCorner_Headfire.CornerRadius = UDim.new(0, 6)
GearCorner_Headfire.Parent = GearBtn_Headfire

-- Dedicated Settings Page for Headfire
local SettingsPage_Headfire = Instance.new("Frame")
SettingsPage_Headfire.Name = "HeadfireSettingsPage"
SettingsPage_Headfire.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_Headfire.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_Headfire.BackgroundColor3 = Theme.Sidebar
SettingsPage_Headfire.BorderSizePixel = 0
SettingsPage_Headfire.Visible = false
SettingsPage_Headfire.Parent = Content

local SettingsCorner_Headfire = Instance.new("UICorner")
SettingsCorner_Headfire.CornerRadius = UDim.new(0, 10)
SettingsCorner_Headfire.Parent = SettingsPage_Headfire

local SettingsHeader_Headfire = Instance.new("Frame")
SettingsHeader_Headfire.Name = "Header"
SettingsHeader_Headfire.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_Headfire.BackgroundTransparency = 1
SettingsHeader_Headfire.Parent = SettingsPage_Headfire

local BackBtn_Headfire = Instance.new("TextButton")
BackBtn_Headfire.Name = "BackButton"
BackBtn_Headfire.Size = UDim2.new(0, 32, 0, 28)
BackBtn_Headfire.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_Headfire.BackgroundColor3 = Theme.Card
BackBtn_Headfire.TextColor3 = Theme.Text
BackBtn_Headfire.Font = Enum.Font.GothamBold
BackBtn_Headfire.Text = "<"
BackBtn_Headfire.TextSize = 14
BackBtn_Headfire.Parent = SettingsHeader_Headfire

local BackCorner_Headfire = Instance.new("UICorner")
BackCorner_Headfire.CornerRadius = UDim.new(0, 6)
BackCorner_Headfire.Parent = BackBtn_Headfire

local HeaderTitle_Headfire = Instance.new("TextLabel")
HeaderTitle_Headfire.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_Headfire.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_Headfire.BackgroundTransparency = 1
HeaderTitle_Headfire.Font = Enum.Font.GothamBold
HeaderTitle_Headfire.Text = "Headfire Settings"
HeaderTitle_Headfire.TextColor3 = Theme.Text
HeaderTitle_Headfire.TextSize = 14
HeaderTitle_Headfire.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_Headfire.Parent = SettingsHeader_Headfire

local DescLabel_Headfire = Instance.new("TextLabel")
DescLabel_Headfire.Size = UDim2.new(1, -24, 0, 36)
DescLabel_Headfire.Position = UDim2.new(0, 12, 0, 44)
DescLabel_Headfire.BackgroundTransparency = 1
DescLabel_Headfire.Font = Enum.Font.Gotham
DescLabel_Headfire.Text = 'Emits client-side fire particles from player head.'
DescLabel_Headfire.TextColor3 = Theme.SubText
DescLabel_Headfire.TextSize = 11
DescLabel_Headfire.TextWrapped = true
DescLabel_Headfire.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_Headfire.Parent = SettingsPage_Headfire

local OptionsContainer_Headfire = Instance.new("ScrollingFrame")
OptionsContainer_Headfire.Name = "Options"
OptionsContainer_Headfire.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_Headfire.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_Headfire.BackgroundTransparency = 1
OptionsContainer_Headfire.ScrollBarThickness = 3
OptionsContainer_Headfire.Parent = SettingsPage_Headfire

local OptionsList_Headfire = Instance.new("UIListLayout")
OptionsList_Headfire.Padding = UDim.new(0, 8)
OptionsList_Headfire.Parent = OptionsContainer_Headfire


-- Option: Headfire.Size
local OptRow_Headfire_Size = Instance.new("Frame")
OptRow_Headfire_Size.Name = "Row_Size"
OptRow_Headfire_Size.Size = UDim2.new(1, -8, 0, 38)
OptRow_Headfire_Size.BackgroundColor3 = Theme.Card
OptRow_Headfire_Size.Parent = OptionsContainer_Headfire

local OptCorner_Headfire_Size = Instance.new("UICorner")
OptCorner_Headfire_Size.CornerRadius = UDim.new(0, 6)
OptCorner_Headfire_Size.Parent = OptRow_Headfire_Size

local OptTitle_Headfire_Size = Instance.new("TextLabel")
OptTitle_Headfire_Size.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Headfire_Size.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Headfire_Size.BackgroundTransparency = 1
OptTitle_Headfire_Size.Font = Enum.Font.Gotham
OptTitle_Headfire_Size.Text = "Size"
OptTitle_Headfire_Size.TextColor3 = Theme.Text
OptTitle_Headfire_Size.TextSize = 12
OptTitle_Headfire_Size.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Headfire_Size.Parent = OptRow_Headfire_Size


local OptInput_Headfire_Size = Instance.new("TextBox")
OptInput_Headfire_Size.Size = UDim2.new(0, 60, 0, 22)
OptInput_Headfire_Size.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Headfire_Size.BackgroundColor3 = Theme.CardHover
OptInput_Headfire_Size.TextColor3 = Theme.Accent
OptInput_Headfire_Size.Font = Enum.Font.GothamBold
OptInput_Headfire_Size.Text = tostring(ModuleState["Headfire"].Settings.Size)
OptInput_Headfire_Size.TextSize = 11
OptInput_Headfire_Size.Parent = OptRow_Headfire_Size

local OptInputCorner_Headfire_Size = Instance.new("UICorner")
OptInputCorner_Headfire_Size.CornerRadius = UDim.new(0, 4)
OptInputCorner_Headfire_Size.Parent = OptInput_Headfire_Size

OptInput_Headfire_Size.FocusLost:Connect(function()
    local n = tonumber(OptInput_Headfire_Size.Text)
    if n then
        ModuleState["Headfire"].Settings.Size = n
        ShowToast("Headfire Size set to " .. tostring(n))
    else
        OptInput_Headfire_Size.Text = tostring(ModuleState["Headfire"].Settings.Size)
    end
end)


-- Option: Headfire.Heat
local OptRow_Headfire_Heat = Instance.new("Frame")
OptRow_Headfire_Heat.Name = "Row_Heat"
OptRow_Headfire_Heat.Size = UDim2.new(1, -8, 0, 38)
OptRow_Headfire_Heat.BackgroundColor3 = Theme.Card
OptRow_Headfire_Heat.Parent = OptionsContainer_Headfire

local OptCorner_Headfire_Heat = Instance.new("UICorner")
OptCorner_Headfire_Heat.CornerRadius = UDim.new(0, 6)
OptCorner_Headfire_Heat.Parent = OptRow_Headfire_Heat

local OptTitle_Headfire_Heat = Instance.new("TextLabel")
OptTitle_Headfire_Heat.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Headfire_Heat.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Headfire_Heat.BackgroundTransparency = 1
OptTitle_Headfire_Heat.Font = Enum.Font.Gotham
OptTitle_Headfire_Heat.Text = "Heat"
OptTitle_Headfire_Heat.TextColor3 = Theme.Text
OptTitle_Headfire_Heat.TextSize = 12
OptTitle_Headfire_Heat.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Headfire_Heat.Parent = OptRow_Headfire_Heat


local OptInput_Headfire_Heat = Instance.new("TextBox")
OptInput_Headfire_Heat.Size = UDim2.new(0, 60, 0, 22)
OptInput_Headfire_Heat.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Headfire_Heat.BackgroundColor3 = Theme.CardHover
OptInput_Headfire_Heat.TextColor3 = Theme.Accent
OptInput_Headfire_Heat.Font = Enum.Font.GothamBold
OptInput_Headfire_Heat.Text = tostring(ModuleState["Headfire"].Settings.Heat)
OptInput_Headfire_Heat.TextSize = 11
OptInput_Headfire_Heat.Parent = OptRow_Headfire_Heat

local OptInputCorner_Headfire_Heat = Instance.new("UICorner")
OptInputCorner_Headfire_Heat.CornerRadius = UDim.new(0, 4)
OptInputCorner_Headfire_Heat.Parent = OptInput_Headfire_Heat

OptInput_Headfire_Heat.FocusLost:Connect(function()
    local n = tonumber(OptInput_Headfire_Heat.Text)
    if n then
        ModuleState["Headfire"].Settings.Heat = n
        ShowToast("Headfire Heat set to " .. tostring(n))
    else
        OptInput_Headfire_Heat.Text = tostring(ModuleState["Headfire"].Settings.Heat)
    end
end)


-- Module Event Connections for Headfire
ToggleBtn_Headfire.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Headfire"].Enabled = not ModuleState["Headfire"].Enabled
    ToggleBtn_Headfire.BackgroundColor3 = ModuleState["Headfire"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_Headfire.Text = ModuleState["Headfire"].Enabled and "ON" or "OFF"
    ShowToast("Headfire: " .. (ModuleState["Headfire"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_Headfire.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_visuals.Visible = false
    SettingsPage_Headfire.Visible = true
end)

BackBtn_Headfire.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_Headfire.Visible = false
    CategoryScroll_visuals.Visible = true
end)

ModuleCards["Headfire"] = Card_Headfire
ModuleSettingsPages["Headfire"] = SettingsPage_Headfire


-- --------------------------------------------------------------------------------
-- MODULE: Ambience (VISUALS)
-- --------------------------------------------------------------------------------
local Card_Ambience = Instance.new("Frame")
Card_Ambience.Name = "AmbienceCard"
Card_Ambience.Size = UDim2.new(1, -8, 0, 44)
Card_Ambience.BackgroundColor3 = Theme.Card
Card_Ambience.BorderSizePixel = 0
Card_Ambience.Parent = CategoryScroll_visuals

local Corner_Ambience = Instance.new("UICorner")
Corner_Ambience.CornerRadius = UDim.new(0, 8)
Corner_Ambience.Parent = Card_Ambience

local Stroke_Ambience = Instance.new("UIStroke")
Stroke_Ambience.Color = Theme.Border
Stroke_Ambience.Thickness = 1
Stroke_Ambience.Parent = Card_Ambience

local Label_Ambience = Instance.new("TextLabel")
Label_Ambience.Name = "AmbienceLabel"
Label_Ambience.Size = UDim2.new(0.6, 0, 1, 0)
Label_Ambience.Position = UDim2.new(0, 14, 0, 0)
Label_Ambience.BackgroundTransparency = 1
Label_Ambience.Font = Enum.Font.GothamMedium
Label_Ambience.Text = "Ambience"
Label_Ambience.TextColor3 = Theme.Text
Label_Ambience.TextSize = 13
Label_Ambience.TextXAlignment = Enum.TextXAlignment.Left
Label_Ambience.Parent = Card_Ambience

local ToggleBtn_Ambience = Instance.new("TextButton")
ToggleBtn_Ambience.Name = "AmbienceToggle"
ToggleBtn_Ambience.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_Ambience.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_Ambience.BackgroundColor3 = Theme.CardHover
ToggleBtn_Ambience.TextColor3 = Theme.Text
ToggleBtn_Ambience.Font = Enum.Font.GothamBold
ToggleBtn_Ambience.Text = "OFF"
ToggleBtn_Ambience.TextSize = 11
ToggleBtn_Ambience.Parent = Card_Ambience

local ToggleCorner_Ambience = Instance.new("UICorner")
ToggleCorner_Ambience.CornerRadius = UDim.new(0, 6)
ToggleCorner_Ambience.Parent = ToggleBtn_Ambience

local GearBtn_Ambience = Instance.new("TextButton")
GearBtn_Ambience.Name = "AmbienceGear"
GearBtn_Ambience.Size = UDim2.new(0, 28, 0, 24)
GearBtn_Ambience.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_Ambience.BackgroundColor3 = Theme.CardHover
GearBtn_Ambience.TextColor3 = Theme.SubText
GearBtn_Ambience.Font = Enum.Font.Gotham
GearBtn_Ambience.Text = "⚙"
GearBtn_Ambience.TextSize = 14
GearBtn_Ambience.Parent = Card_Ambience

local GearCorner_Ambience = Instance.new("UICorner")
GearCorner_Ambience.CornerRadius = UDim.new(0, 6)
GearCorner_Ambience.Parent = GearBtn_Ambience

-- Dedicated Settings Page for Ambience
local SettingsPage_Ambience = Instance.new("Frame")
SettingsPage_Ambience.Name = "AmbienceSettingsPage"
SettingsPage_Ambience.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_Ambience.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_Ambience.BackgroundColor3 = Theme.Sidebar
SettingsPage_Ambience.BorderSizePixel = 0
SettingsPage_Ambience.Visible = false
SettingsPage_Ambience.Parent = Content

local SettingsCorner_Ambience = Instance.new("UICorner")
SettingsCorner_Ambience.CornerRadius = UDim.new(0, 10)
SettingsCorner_Ambience.Parent = SettingsPage_Ambience

local SettingsHeader_Ambience = Instance.new("Frame")
SettingsHeader_Ambience.Name = "Header"
SettingsHeader_Ambience.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_Ambience.BackgroundTransparency = 1
SettingsHeader_Ambience.Parent = SettingsPage_Ambience

local BackBtn_Ambience = Instance.new("TextButton")
BackBtn_Ambience.Name = "BackButton"
BackBtn_Ambience.Size = UDim2.new(0, 32, 0, 28)
BackBtn_Ambience.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_Ambience.BackgroundColor3 = Theme.Card
BackBtn_Ambience.TextColor3 = Theme.Text
BackBtn_Ambience.Font = Enum.Font.GothamBold
BackBtn_Ambience.Text = "<"
BackBtn_Ambience.TextSize = 14
BackBtn_Ambience.Parent = SettingsHeader_Ambience

local BackCorner_Ambience = Instance.new("UICorner")
BackCorner_Ambience.CornerRadius = UDim.new(0, 6)
BackCorner_Ambience.Parent = BackBtn_Ambience

local HeaderTitle_Ambience = Instance.new("TextLabel")
HeaderTitle_Ambience.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_Ambience.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_Ambience.BackgroundTransparency = 1
HeaderTitle_Ambience.Font = Enum.Font.GothamBold
HeaderTitle_Ambience.Text = "Ambience Settings"
HeaderTitle_Ambience.TextColor3 = Theme.Text
HeaderTitle_Ambience.TextSize = 14
HeaderTitle_Ambience.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_Ambience.Parent = SettingsHeader_Ambience

local DescLabel_Ambience = Instance.new("TextLabel")
DescLabel_Ambience.Size = UDim2.new(1, -24, 0, 36)
DescLabel_Ambience.Position = UDim2.new(0, 12, 0, 44)
DescLabel_Ambience.BackgroundTransparency = 1
DescLabel_Ambience.Font = Enum.Font.Gotham
DescLabel_Ambience.Text = 'Atmosphere lighting modifications, time of day controls, and fog elimination.'
DescLabel_Ambience.TextColor3 = Theme.SubText
DescLabel_Ambience.TextSize = 11
DescLabel_Ambience.TextWrapped = true
DescLabel_Ambience.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_Ambience.Parent = SettingsPage_Ambience

local OptionsContainer_Ambience = Instance.new("ScrollingFrame")
OptionsContainer_Ambience.Name = "Options"
OptionsContainer_Ambience.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_Ambience.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_Ambience.BackgroundTransparency = 1
OptionsContainer_Ambience.ScrollBarThickness = 3
OptionsContainer_Ambience.Parent = SettingsPage_Ambience

local OptionsList_Ambience = Instance.new("UIListLayout")
OptionsList_Ambience.Padding = UDim.new(0, 8)
OptionsList_Ambience.Parent = OptionsContainer_Ambience


-- Option: Ambience.Time
local OptRow_Ambience_Time = Instance.new("Frame")
OptRow_Ambience_Time.Name = "Row_Time"
OptRow_Ambience_Time.Size = UDim2.new(1, -8, 0, 38)
OptRow_Ambience_Time.BackgroundColor3 = Theme.Card
OptRow_Ambience_Time.Parent = OptionsContainer_Ambience

local OptCorner_Ambience_Time = Instance.new("UICorner")
OptCorner_Ambience_Time.CornerRadius = UDim.new(0, 6)
OptCorner_Ambience_Time.Parent = OptRow_Ambience_Time

local OptTitle_Ambience_Time = Instance.new("TextLabel")
OptTitle_Ambience_Time.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Ambience_Time.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Ambience_Time.BackgroundTransparency = 1
OptTitle_Ambience_Time.Font = Enum.Font.Gotham
OptTitle_Ambience_Time.Text = "Time"
OptTitle_Ambience_Time.TextColor3 = Theme.Text
OptTitle_Ambience_Time.TextSize = 12
OptTitle_Ambience_Time.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Ambience_Time.Parent = OptRow_Ambience_Time


local OptInput_Ambience_Time = Instance.new("TextBox")
OptInput_Ambience_Time.Size = UDim2.new(0, 60, 0, 22)
OptInput_Ambience_Time.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Ambience_Time.BackgroundColor3 = Theme.CardHover
OptInput_Ambience_Time.TextColor3 = Theme.Accent
OptInput_Ambience_Time.Font = Enum.Font.GothamBold
OptInput_Ambience_Time.Text = tostring(ModuleState["Ambience"].Settings.Time)
OptInput_Ambience_Time.TextSize = 11
OptInput_Ambience_Time.Parent = OptRow_Ambience_Time

local OptInputCorner_Ambience_Time = Instance.new("UICorner")
OptInputCorner_Ambience_Time.CornerRadius = UDim.new(0, 4)
OptInputCorner_Ambience_Time.Parent = OptInput_Ambience_Time

OptInput_Ambience_Time.FocusLost:Connect(function()
    local n = tonumber(OptInput_Ambience_Time.Text)
    if n then
        ModuleState["Ambience"].Settings.Time = n
        ShowToast("Ambience Time set to " .. tostring(n))
    else
        OptInput_Ambience_Time.Text = tostring(ModuleState["Ambience"].Settings.Time)
    end
end)


-- Option: Ambience.NoFog
local OptRow_Ambience_NoFog = Instance.new("Frame")
OptRow_Ambience_NoFog.Name = "Row_NoFog"
OptRow_Ambience_NoFog.Size = UDim2.new(1, -8, 0, 38)
OptRow_Ambience_NoFog.BackgroundColor3 = Theme.Card
OptRow_Ambience_NoFog.Parent = OptionsContainer_Ambience

local OptCorner_Ambience_NoFog = Instance.new("UICorner")
OptCorner_Ambience_NoFog.CornerRadius = UDim.new(0, 6)
OptCorner_Ambience_NoFog.Parent = OptRow_Ambience_NoFog

local OptTitle_Ambience_NoFog = Instance.new("TextLabel")
OptTitle_Ambience_NoFog.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Ambience_NoFog.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Ambience_NoFog.BackgroundTransparency = 1
OptTitle_Ambience_NoFog.Font = Enum.Font.Gotham
OptTitle_Ambience_NoFog.Text = "NoFog"
OptTitle_Ambience_NoFog.TextColor3 = Theme.Text
OptTitle_Ambience_NoFog.TextSize = 12
OptTitle_Ambience_NoFog.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Ambience_NoFog.Parent = OptRow_Ambience_NoFog


local OptBtn_Ambience_NoFog = Instance.new("TextButton")
OptBtn_Ambience_NoFog.Size = UDim2.new(0, 40, 0, 22)
OptBtn_Ambience_NoFog.Position = UDim2.new(1, -50, 0.5, -11)
OptBtn_Ambience_NoFog.BackgroundColor3 = ModuleState["Ambience"].Settings.NoFog and Theme.Accent or Theme.CardHover
OptBtn_Ambience_NoFog.TextColor3 = Theme.Text
OptBtn_Ambience_NoFog.Font = Enum.Font.GothamBold
OptBtn_Ambience_NoFog.Text = ModuleState["Ambience"].Settings.NoFog and "ON" or "OFF"
OptBtn_Ambience_NoFog.TextSize = 10
OptBtn_Ambience_NoFog.Parent = OptRow_Ambience_NoFog

local OptBtnCorner_Ambience_NoFog = Instance.new("UICorner")
OptBtnCorner_Ambience_NoFog.CornerRadius = UDim.new(0, 4)
OptBtnCorner_Ambience_NoFog.Parent = OptBtn_Ambience_NoFog

OptBtn_Ambience_NoFog.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Ambience"].Settings.NoFog = not ModuleState["Ambience"].Settings.NoFog
    OptBtn_Ambience_NoFog.BackgroundColor3 = ModuleState["Ambience"].Settings.NoFog and Theme.Accent or Theme.CardHover
    OptBtn_Ambience_NoFog.Text = ModuleState["Ambience"].Settings.NoFog and "ON" or "OFF"
end)


-- Module Event Connections for Ambience
ToggleBtn_Ambience.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Ambience"].Enabled = not ModuleState["Ambience"].Enabled
    ToggleBtn_Ambience.BackgroundColor3 = ModuleState["Ambience"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_Ambience.Text = ModuleState["Ambience"].Enabled and "ON" or "OFF"
    ShowToast("Ambience: " .. (ModuleState["Ambience"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_Ambience.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_visuals.Visible = false
    SettingsPage_Ambience.Visible = true
end)

BackBtn_Ambience.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_Ambience.Visible = false
    CategoryScroll_visuals.Visible = true
end)

ModuleCards["Ambience"] = Card_Ambience
ModuleSettingsPages["Ambience"] = SettingsPage_Ambience


-- --------------------------------------------------------------------------------
-- MODULE: FakeHeadless (VISUALS)
-- --------------------------------------------------------------------------------
local Card_FakeHeadless = Instance.new("Frame")
Card_FakeHeadless.Name = "FakeHeadlessCard"
Card_FakeHeadless.Size = UDim2.new(1, -8, 0, 44)
Card_FakeHeadless.BackgroundColor3 = Theme.Card
Card_FakeHeadless.BorderSizePixel = 0
Card_FakeHeadless.Parent = CategoryScroll_visuals

local Corner_FakeHeadless = Instance.new("UICorner")
Corner_FakeHeadless.CornerRadius = UDim.new(0, 8)
Corner_FakeHeadless.Parent = Card_FakeHeadless

local Stroke_FakeHeadless = Instance.new("UIStroke")
Stroke_FakeHeadless.Color = Theme.Border
Stroke_FakeHeadless.Thickness = 1
Stroke_FakeHeadless.Parent = Card_FakeHeadless

local Label_FakeHeadless = Instance.new("TextLabel")
Label_FakeHeadless.Name = "FakeHeadlessLabel"
Label_FakeHeadless.Size = UDim2.new(0.6, 0, 1, 0)
Label_FakeHeadless.Position = UDim2.new(0, 14, 0, 0)
Label_FakeHeadless.BackgroundTransparency = 1
Label_FakeHeadless.Font = Enum.Font.GothamMedium
Label_FakeHeadless.Text = "FakeHeadless"
Label_FakeHeadless.TextColor3 = Theme.Text
Label_FakeHeadless.TextSize = 13
Label_FakeHeadless.TextXAlignment = Enum.TextXAlignment.Left
Label_FakeHeadless.Parent = Card_FakeHeadless

local ToggleBtn_FakeHeadless = Instance.new("TextButton")
ToggleBtn_FakeHeadless.Name = "FakeHeadlessToggle"
ToggleBtn_FakeHeadless.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_FakeHeadless.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_FakeHeadless.BackgroundColor3 = Theme.CardHover
ToggleBtn_FakeHeadless.TextColor3 = Theme.Text
ToggleBtn_FakeHeadless.Font = Enum.Font.GothamBold
ToggleBtn_FakeHeadless.Text = "OFF"
ToggleBtn_FakeHeadless.TextSize = 11
ToggleBtn_FakeHeadless.Parent = Card_FakeHeadless

local ToggleCorner_FakeHeadless = Instance.new("UICorner")
ToggleCorner_FakeHeadless.CornerRadius = UDim.new(0, 6)
ToggleCorner_FakeHeadless.Parent = ToggleBtn_FakeHeadless

local GearBtn_FakeHeadless = Instance.new("TextButton")
GearBtn_FakeHeadless.Name = "FakeHeadlessGear"
GearBtn_FakeHeadless.Size = UDim2.new(0, 28, 0, 24)
GearBtn_FakeHeadless.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_FakeHeadless.BackgroundColor3 = Theme.CardHover
GearBtn_FakeHeadless.TextColor3 = Theme.SubText
GearBtn_FakeHeadless.Font = Enum.Font.Gotham
GearBtn_FakeHeadless.Text = "⚙"
GearBtn_FakeHeadless.TextSize = 14
GearBtn_FakeHeadless.Parent = Card_FakeHeadless

local GearCorner_FakeHeadless = Instance.new("UICorner")
GearCorner_FakeHeadless.CornerRadius = UDim.new(0, 6)
GearCorner_FakeHeadless.Parent = GearBtn_FakeHeadless

-- Dedicated Settings Page for FakeHeadless
local SettingsPage_FakeHeadless = Instance.new("Frame")
SettingsPage_FakeHeadless.Name = "FakeHeadlessSettingsPage"
SettingsPage_FakeHeadless.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_FakeHeadless.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_FakeHeadless.BackgroundColor3 = Theme.Sidebar
SettingsPage_FakeHeadless.BorderSizePixel = 0
SettingsPage_FakeHeadless.Visible = false
SettingsPage_FakeHeadless.Parent = Content

local SettingsCorner_FakeHeadless = Instance.new("UICorner")
SettingsCorner_FakeHeadless.CornerRadius = UDim.new(0, 10)
SettingsCorner_FakeHeadless.Parent = SettingsPage_FakeHeadless

local SettingsHeader_FakeHeadless = Instance.new("Frame")
SettingsHeader_FakeHeadless.Name = "Header"
SettingsHeader_FakeHeadless.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_FakeHeadless.BackgroundTransparency = 1
SettingsHeader_FakeHeadless.Parent = SettingsPage_FakeHeadless

local BackBtn_FakeHeadless = Instance.new("TextButton")
BackBtn_FakeHeadless.Name = "BackButton"
BackBtn_FakeHeadless.Size = UDim2.new(0, 32, 0, 28)
BackBtn_FakeHeadless.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_FakeHeadless.BackgroundColor3 = Theme.Card
BackBtn_FakeHeadless.TextColor3 = Theme.Text
BackBtn_FakeHeadless.Font = Enum.Font.GothamBold
BackBtn_FakeHeadless.Text = "<"
BackBtn_FakeHeadless.TextSize = 14
BackBtn_FakeHeadless.Parent = SettingsHeader_FakeHeadless

local BackCorner_FakeHeadless = Instance.new("UICorner")
BackCorner_FakeHeadless.CornerRadius = UDim.new(0, 6)
BackCorner_FakeHeadless.Parent = BackBtn_FakeHeadless

local HeaderTitle_FakeHeadless = Instance.new("TextLabel")
HeaderTitle_FakeHeadless.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_FakeHeadless.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_FakeHeadless.BackgroundTransparency = 1
HeaderTitle_FakeHeadless.Font = Enum.Font.GothamBold
HeaderTitle_FakeHeadless.Text = "FakeHeadless Settings"
HeaderTitle_FakeHeadless.TextColor3 = Theme.Text
HeaderTitle_FakeHeadless.TextSize = 14
HeaderTitle_FakeHeadless.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_FakeHeadless.Parent = SettingsHeader_FakeHeadless

local DescLabel_FakeHeadless = Instance.new("TextLabel")
DescLabel_FakeHeadless.Size = UDim2.new(1, -24, 0, 36)
DescLabel_FakeHeadless.Position = UDim2.new(0, 12, 0, 44)
DescLabel_FakeHeadless.BackgroundTransparency = 1
DescLabel_FakeHeadless.Font = Enum.Font.Gotham
DescLabel_FakeHeadless.Text = 'Client-side Headless Horseman visual effect (transparent head and removed face).'
DescLabel_FakeHeadless.TextColor3 = Theme.SubText
DescLabel_FakeHeadless.TextSize = 11
DescLabel_FakeHeadless.TextWrapped = true
DescLabel_FakeHeadless.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_FakeHeadless.Parent = SettingsPage_FakeHeadless

local OptionsContainer_FakeHeadless = Instance.new("ScrollingFrame")
OptionsContainer_FakeHeadless.Name = "Options"
OptionsContainer_FakeHeadless.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_FakeHeadless.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_FakeHeadless.BackgroundTransparency = 1
OptionsContainer_FakeHeadless.ScrollBarThickness = 3
OptionsContainer_FakeHeadless.Parent = SettingsPage_FakeHeadless

local OptionsList_FakeHeadless = Instance.new("UIListLayout")
OptionsList_FakeHeadless.Padding = UDim.new(0, 8)
OptionsList_FakeHeadless.Parent = OptionsContainer_FakeHeadless


-- Option: FakeHeadless.HideHatAccessories
local OptRow_FakeHeadless_HideHatAccessories = Instance.new("Frame")
OptRow_FakeHeadless_HideHatAccessories.Name = "Row_HideHatAccessories"
OptRow_FakeHeadless_HideHatAccessories.Size = UDim2.new(1, -8, 0, 38)
OptRow_FakeHeadless_HideHatAccessories.BackgroundColor3 = Theme.Card
OptRow_FakeHeadless_HideHatAccessories.Parent = OptionsContainer_FakeHeadless

local OptCorner_FakeHeadless_HideHatAccessories = Instance.new("UICorner")
OptCorner_FakeHeadless_HideHatAccessories.CornerRadius = UDim.new(0, 6)
OptCorner_FakeHeadless_HideHatAccessories.Parent = OptRow_FakeHeadless_HideHatAccessories

local OptTitle_FakeHeadless_HideHatAccessories = Instance.new("TextLabel")
OptTitle_FakeHeadless_HideHatAccessories.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_FakeHeadless_HideHatAccessories.Position = UDim2.new(0, 10, 0, 0)
OptTitle_FakeHeadless_HideHatAccessories.BackgroundTransparency = 1
OptTitle_FakeHeadless_HideHatAccessories.Font = Enum.Font.Gotham
OptTitle_FakeHeadless_HideHatAccessories.Text = "HideHatAccessories"
OptTitle_FakeHeadless_HideHatAccessories.TextColor3 = Theme.Text
OptTitle_FakeHeadless_HideHatAccessories.TextSize = 12
OptTitle_FakeHeadless_HideHatAccessories.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_FakeHeadless_HideHatAccessories.Parent = OptRow_FakeHeadless_HideHatAccessories


local OptBtn_FakeHeadless_HideHatAccessories = Instance.new("TextButton")
OptBtn_FakeHeadless_HideHatAccessories.Size = UDim2.new(0, 40, 0, 22)
OptBtn_FakeHeadless_HideHatAccessories.Position = UDim2.new(1, -50, 0.5, -11)
OptBtn_FakeHeadless_HideHatAccessories.BackgroundColor3 = ModuleState["FakeHeadless"].Settings.HideHatAccessories and Theme.Accent or Theme.CardHover
OptBtn_FakeHeadless_HideHatAccessories.TextColor3 = Theme.Text
OptBtn_FakeHeadless_HideHatAccessories.Font = Enum.Font.GothamBold
OptBtn_FakeHeadless_HideHatAccessories.Text = ModuleState["FakeHeadless"].Settings.HideHatAccessories and "ON" or "OFF"
OptBtn_FakeHeadless_HideHatAccessories.TextSize = 10
OptBtn_FakeHeadless_HideHatAccessories.Parent = OptRow_FakeHeadless_HideHatAccessories

local OptBtnCorner_FakeHeadless_HideHatAccessories = Instance.new("UICorner")
OptBtnCorner_FakeHeadless_HideHatAccessories.CornerRadius = UDim.new(0, 4)
OptBtnCorner_FakeHeadless_HideHatAccessories.Parent = OptBtn_FakeHeadless_HideHatAccessories

OptBtn_FakeHeadless_HideHatAccessories.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["FakeHeadless"].Settings.HideHatAccessories = not ModuleState["FakeHeadless"].Settings.HideHatAccessories
    OptBtn_FakeHeadless_HideHatAccessories.BackgroundColor3 = ModuleState["FakeHeadless"].Settings.HideHatAccessories and Theme.Accent or Theme.CardHover
    OptBtn_FakeHeadless_HideHatAccessories.Text = ModuleState["FakeHeadless"].Settings.HideHatAccessories and "ON" or "OFF"
end)


-- Module Event Connections for FakeHeadless
ToggleBtn_FakeHeadless.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["FakeHeadless"].Enabled = not ModuleState["FakeHeadless"].Enabled
    ToggleBtn_FakeHeadless.BackgroundColor3 = ModuleState["FakeHeadless"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_FakeHeadless.Text = ModuleState["FakeHeadless"].Enabled and "ON" or "OFF"
    ShowToast("FakeHeadless: " .. (ModuleState["FakeHeadless"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_FakeHeadless.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_visuals.Visible = false
    SettingsPage_FakeHeadless.Visible = true
end)

BackBtn_FakeHeadless.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_FakeHeadless.Visible = false
    CategoryScroll_visuals.Visible = true
end)

ModuleCards["FakeHeadless"] = Card_FakeHeadless
ModuleSettingsPages["FakeHeadless"] = SettingsPage_FakeHeadless


-- --------------------------------------------------------------------------------
-- MODULE: Stats (MISC)
-- --------------------------------------------------------------------------------
local Card_Stats = Instance.new("Frame")
Card_Stats.Name = "StatsCard"
Card_Stats.Size = UDim2.new(1, -8, 0, 44)
Card_Stats.BackgroundColor3 = Theme.Card
Card_Stats.BorderSizePixel = 0
Card_Stats.Parent = CategoryScroll_misc

local Corner_Stats = Instance.new("UICorner")
Corner_Stats.CornerRadius = UDim.new(0, 8)
Corner_Stats.Parent = Card_Stats

local Stroke_Stats = Instance.new("UIStroke")
Stroke_Stats.Color = Theme.Border
Stroke_Stats.Thickness = 1
Stroke_Stats.Parent = Card_Stats

local Label_Stats = Instance.new("TextLabel")
Label_Stats.Name = "StatsLabel"
Label_Stats.Size = UDim2.new(0.6, 0, 1, 0)
Label_Stats.Position = UDim2.new(0, 14, 0, 0)
Label_Stats.BackgroundTransparency = 1
Label_Stats.Font = Enum.Font.GothamMedium
Label_Stats.Text = "Stats"
Label_Stats.TextColor3 = Theme.Text
Label_Stats.TextSize = 13
Label_Stats.TextXAlignment = Enum.TextXAlignment.Left
Label_Stats.Parent = Card_Stats

local ToggleBtn_Stats = Instance.new("TextButton")
ToggleBtn_Stats.Name = "StatsToggle"
ToggleBtn_Stats.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_Stats.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_Stats.BackgroundColor3 = Theme.CardHover
ToggleBtn_Stats.TextColor3 = Theme.Text
ToggleBtn_Stats.Font = Enum.Font.GothamBold
ToggleBtn_Stats.Text = "OFF"
ToggleBtn_Stats.TextSize = 11
ToggleBtn_Stats.Parent = Card_Stats

local ToggleCorner_Stats = Instance.new("UICorner")
ToggleCorner_Stats.CornerRadius = UDim.new(0, 6)
ToggleCorner_Stats.Parent = ToggleBtn_Stats

local GearBtn_Stats = Instance.new("TextButton")
GearBtn_Stats.Name = "StatsGear"
GearBtn_Stats.Size = UDim2.new(0, 28, 0, 24)
GearBtn_Stats.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_Stats.BackgroundColor3 = Theme.CardHover
GearBtn_Stats.TextColor3 = Theme.SubText
GearBtn_Stats.Font = Enum.Font.Gotham
GearBtn_Stats.Text = "⚙"
GearBtn_Stats.TextSize = 14
GearBtn_Stats.Parent = Card_Stats

local GearCorner_Stats = Instance.new("UICorner")
GearCorner_Stats.CornerRadius = UDim.new(0, 6)
GearCorner_Stats.Parent = GearBtn_Stats

-- Dedicated Settings Page for Stats
local SettingsPage_Stats = Instance.new("Frame")
SettingsPage_Stats.Name = "StatsSettingsPage"
SettingsPage_Stats.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_Stats.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_Stats.BackgroundColor3 = Theme.Sidebar
SettingsPage_Stats.BorderSizePixel = 0
SettingsPage_Stats.Visible = false
SettingsPage_Stats.Parent = Content

local SettingsCorner_Stats = Instance.new("UICorner")
SettingsCorner_Stats.CornerRadius = UDim.new(0, 10)
SettingsCorner_Stats.Parent = SettingsPage_Stats

local SettingsHeader_Stats = Instance.new("Frame")
SettingsHeader_Stats.Name = "Header"
SettingsHeader_Stats.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_Stats.BackgroundTransparency = 1
SettingsHeader_Stats.Parent = SettingsPage_Stats

local BackBtn_Stats = Instance.new("TextButton")
BackBtn_Stats.Name = "BackButton"
BackBtn_Stats.Size = UDim2.new(0, 32, 0, 28)
BackBtn_Stats.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_Stats.BackgroundColor3 = Theme.Card
BackBtn_Stats.TextColor3 = Theme.Text
BackBtn_Stats.Font = Enum.Font.GothamBold
BackBtn_Stats.Text = "<"
BackBtn_Stats.TextSize = 14
BackBtn_Stats.Parent = SettingsHeader_Stats

local BackCorner_Stats = Instance.new("UICorner")
BackCorner_Stats.CornerRadius = UDim.new(0, 6)
BackCorner_Stats.Parent = BackBtn_Stats

local HeaderTitle_Stats = Instance.new("TextLabel")
HeaderTitle_Stats.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_Stats.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_Stats.BackgroundTransparency = 1
HeaderTitle_Stats.Font = Enum.Font.GothamBold
HeaderTitle_Stats.Text = "Stats Settings"
HeaderTitle_Stats.TextColor3 = Theme.Text
HeaderTitle_Stats.TextSize = 14
HeaderTitle_Stats.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_Stats.Parent = SettingsHeader_Stats

local DescLabel_Stats = Instance.new("TextLabel")
DescLabel_Stats.Size = UDim2.new(1, -24, 0, 36)
DescLabel_Stats.Position = UDim2.new(0, 12, 0, 44)
DescLabel_Stats.BackgroundTransparency = 1
DescLabel_Stats.Font = Enum.Font.Gotham
DescLabel_Stats.Text = 'Real-time on-screen HUD showing FPS, ping, jump, airjump, head, chance, fling, target.'
DescLabel_Stats.TextColor3 = Theme.SubText
DescLabel_Stats.TextSize = 11
DescLabel_Stats.TextWrapped = true
DescLabel_Stats.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_Stats.Parent = SettingsPage_Stats

local OptionsContainer_Stats = Instance.new("ScrollingFrame")
OptionsContainer_Stats.Name = "Options"
OptionsContainer_Stats.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_Stats.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_Stats.BackgroundTransparency = 1
OptionsContainer_Stats.ScrollBarThickness = 3
OptionsContainer_Stats.Parent = SettingsPage_Stats

local OptionsList_Stats = Instance.new("UIListLayout")
OptionsList_Stats.Padding = UDim.new(0, 8)
OptionsList_Stats.Parent = OptionsContainer_Stats


-- Option: Stats.PositionX
local OptRow_Stats_PositionX = Instance.new("Frame")
OptRow_Stats_PositionX.Name = "Row_PositionX"
OptRow_Stats_PositionX.Size = UDim2.new(1, -8, 0, 38)
OptRow_Stats_PositionX.BackgroundColor3 = Theme.Card
OptRow_Stats_PositionX.Parent = OptionsContainer_Stats

local OptCorner_Stats_PositionX = Instance.new("UICorner")
OptCorner_Stats_PositionX.CornerRadius = UDim.new(0, 6)
OptCorner_Stats_PositionX.Parent = OptRow_Stats_PositionX

local OptTitle_Stats_PositionX = Instance.new("TextLabel")
OptTitle_Stats_PositionX.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Stats_PositionX.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Stats_PositionX.BackgroundTransparency = 1
OptTitle_Stats_PositionX.Font = Enum.Font.Gotham
OptTitle_Stats_PositionX.Text = "PositionX"
OptTitle_Stats_PositionX.TextColor3 = Theme.Text
OptTitle_Stats_PositionX.TextSize = 12
OptTitle_Stats_PositionX.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Stats_PositionX.Parent = OptRow_Stats_PositionX


local OptInput_Stats_PositionX = Instance.new("TextBox")
OptInput_Stats_PositionX.Size = UDim2.new(0, 60, 0, 22)
OptInput_Stats_PositionX.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Stats_PositionX.BackgroundColor3 = Theme.CardHover
OptInput_Stats_PositionX.TextColor3 = Theme.Accent
OptInput_Stats_PositionX.Font = Enum.Font.GothamBold
OptInput_Stats_PositionX.Text = tostring(ModuleState["Stats"].Settings.PositionX)
OptInput_Stats_PositionX.TextSize = 11
OptInput_Stats_PositionX.Parent = OptRow_Stats_PositionX

local OptInputCorner_Stats_PositionX = Instance.new("UICorner")
OptInputCorner_Stats_PositionX.CornerRadius = UDim.new(0, 4)
OptInputCorner_Stats_PositionX.Parent = OptInput_Stats_PositionX

OptInput_Stats_PositionX.FocusLost:Connect(function()
    local n = tonumber(OptInput_Stats_PositionX.Text)
    if n then
        ModuleState["Stats"].Settings.PositionX = n
        ShowToast("Stats PositionX set to " .. tostring(n))
    else
        OptInput_Stats_PositionX.Text = tostring(ModuleState["Stats"].Settings.PositionX)
    end
end)


-- Option: Stats.PositionY
local OptRow_Stats_PositionY = Instance.new("Frame")
OptRow_Stats_PositionY.Name = "Row_PositionY"
OptRow_Stats_PositionY.Size = UDim2.new(1, -8, 0, 38)
OptRow_Stats_PositionY.BackgroundColor3 = Theme.Card
OptRow_Stats_PositionY.Parent = OptionsContainer_Stats

local OptCorner_Stats_PositionY = Instance.new("UICorner")
OptCorner_Stats_PositionY.CornerRadius = UDim.new(0, 6)
OptCorner_Stats_PositionY.Parent = OptRow_Stats_PositionY

local OptTitle_Stats_PositionY = Instance.new("TextLabel")
OptTitle_Stats_PositionY.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Stats_PositionY.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Stats_PositionY.BackgroundTransparency = 1
OptTitle_Stats_PositionY.Font = Enum.Font.Gotham
OptTitle_Stats_PositionY.Text = "PositionY"
OptTitle_Stats_PositionY.TextColor3 = Theme.Text
OptTitle_Stats_PositionY.TextSize = 12
OptTitle_Stats_PositionY.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Stats_PositionY.Parent = OptRow_Stats_PositionY


local OptInput_Stats_PositionY = Instance.new("TextBox")
OptInput_Stats_PositionY.Size = UDim2.new(0, 60, 0, 22)
OptInput_Stats_PositionY.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Stats_PositionY.BackgroundColor3 = Theme.CardHover
OptInput_Stats_PositionY.TextColor3 = Theme.Accent
OptInput_Stats_PositionY.Font = Enum.Font.GothamBold
OptInput_Stats_PositionY.Text = tostring(ModuleState["Stats"].Settings.PositionY)
OptInput_Stats_PositionY.TextSize = 11
OptInput_Stats_PositionY.Parent = OptRow_Stats_PositionY

local OptInputCorner_Stats_PositionY = Instance.new("UICorner")
OptInputCorner_Stats_PositionY.CornerRadius = UDim.new(0, 4)
OptInputCorner_Stats_PositionY.Parent = OptInput_Stats_PositionY

OptInput_Stats_PositionY.FocusLost:Connect(function()
    local n = tonumber(OptInput_Stats_PositionY.Text)
    if n then
        ModuleState["Stats"].Settings.PositionY = n
        ShowToast("Stats PositionY set to " .. tostring(n))
    else
        OptInput_Stats_PositionY.Text = tostring(ModuleState["Stats"].Settings.PositionY)
    end
end)


-- Module Event Connections for Stats
ToggleBtn_Stats.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Stats"].Enabled = not ModuleState["Stats"].Enabled
    ToggleBtn_Stats.BackgroundColor3 = ModuleState["Stats"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_Stats.Text = ModuleState["Stats"].Enabled and "ON" or "OFF"
    ShowToast("Stats: " .. (ModuleState["Stats"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_Stats.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_misc.Visible = false
    SettingsPage_Stats.Visible = true
end)

BackBtn_Stats.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_Stats.Visible = false
    CategoryScroll_misc.Visible = true
end)

ModuleCards["Stats"] = Card_Stats
ModuleSettingsPages["Stats"] = SettingsPage_Stats


-- --------------------------------------------------------------------------------
-- MODULE: FPSUnlocker (MISC)
-- --------------------------------------------------------------------------------
local Card_FPSUnlocker = Instance.new("Frame")
Card_FPSUnlocker.Name = "FPSUnlockerCard"
Card_FPSUnlocker.Size = UDim2.new(1, -8, 0, 44)
Card_FPSUnlocker.BackgroundColor3 = Theme.Card
Card_FPSUnlocker.BorderSizePixel = 0
Card_FPSUnlocker.Parent = CategoryScroll_misc

local Corner_FPSUnlocker = Instance.new("UICorner")
Corner_FPSUnlocker.CornerRadius = UDim.new(0, 8)
Corner_FPSUnlocker.Parent = Card_FPSUnlocker

local Stroke_FPSUnlocker = Instance.new("UIStroke")
Stroke_FPSUnlocker.Color = Theme.Border
Stroke_FPSUnlocker.Thickness = 1
Stroke_FPSUnlocker.Parent = Card_FPSUnlocker

local Label_FPSUnlocker = Instance.new("TextLabel")
Label_FPSUnlocker.Name = "FPSUnlockerLabel"
Label_FPSUnlocker.Size = UDim2.new(0.6, 0, 1, 0)
Label_FPSUnlocker.Position = UDim2.new(0, 14, 0, 0)
Label_FPSUnlocker.BackgroundTransparency = 1
Label_FPSUnlocker.Font = Enum.Font.GothamMedium
Label_FPSUnlocker.Text = "FPSUnlocker"
Label_FPSUnlocker.TextColor3 = Theme.Text
Label_FPSUnlocker.TextSize = 13
Label_FPSUnlocker.TextXAlignment = Enum.TextXAlignment.Left
Label_FPSUnlocker.Parent = Card_FPSUnlocker

local ToggleBtn_FPSUnlocker = Instance.new("TextButton")
ToggleBtn_FPSUnlocker.Name = "FPSUnlockerToggle"
ToggleBtn_FPSUnlocker.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_FPSUnlocker.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_FPSUnlocker.BackgroundColor3 = Theme.CardHover
ToggleBtn_FPSUnlocker.TextColor3 = Theme.Text
ToggleBtn_FPSUnlocker.Font = Enum.Font.GothamBold
ToggleBtn_FPSUnlocker.Text = "OFF"
ToggleBtn_FPSUnlocker.TextSize = 11
ToggleBtn_FPSUnlocker.Parent = Card_FPSUnlocker

local ToggleCorner_FPSUnlocker = Instance.new("UICorner")
ToggleCorner_FPSUnlocker.CornerRadius = UDim.new(0, 6)
ToggleCorner_FPSUnlocker.Parent = ToggleBtn_FPSUnlocker

local GearBtn_FPSUnlocker = Instance.new("TextButton")
GearBtn_FPSUnlocker.Name = "FPSUnlockerGear"
GearBtn_FPSUnlocker.Size = UDim2.new(0, 28, 0, 24)
GearBtn_FPSUnlocker.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_FPSUnlocker.BackgroundColor3 = Theme.CardHover
GearBtn_FPSUnlocker.TextColor3 = Theme.SubText
GearBtn_FPSUnlocker.Font = Enum.Font.Gotham
GearBtn_FPSUnlocker.Text = "⚙"
GearBtn_FPSUnlocker.TextSize = 14
GearBtn_FPSUnlocker.Parent = Card_FPSUnlocker

local GearCorner_FPSUnlocker = Instance.new("UICorner")
GearCorner_FPSUnlocker.CornerRadius = UDim.new(0, 6)
GearCorner_FPSUnlocker.Parent = GearBtn_FPSUnlocker

-- Dedicated Settings Page for FPSUnlocker
local SettingsPage_FPSUnlocker = Instance.new("Frame")
SettingsPage_FPSUnlocker.Name = "FPSUnlockerSettingsPage"
SettingsPage_FPSUnlocker.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_FPSUnlocker.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_FPSUnlocker.BackgroundColor3 = Theme.Sidebar
SettingsPage_FPSUnlocker.BorderSizePixel = 0
SettingsPage_FPSUnlocker.Visible = false
SettingsPage_FPSUnlocker.Parent = Content

local SettingsCorner_FPSUnlocker = Instance.new("UICorner")
SettingsCorner_FPSUnlocker.CornerRadius = UDim.new(0, 10)
SettingsCorner_FPSUnlocker.Parent = SettingsPage_FPSUnlocker

local SettingsHeader_FPSUnlocker = Instance.new("Frame")
SettingsHeader_FPSUnlocker.Name = "Header"
SettingsHeader_FPSUnlocker.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_FPSUnlocker.BackgroundTransparency = 1
SettingsHeader_FPSUnlocker.Parent = SettingsPage_FPSUnlocker

local BackBtn_FPSUnlocker = Instance.new("TextButton")
BackBtn_FPSUnlocker.Name = "BackButton"
BackBtn_FPSUnlocker.Size = UDim2.new(0, 32, 0, 28)
BackBtn_FPSUnlocker.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_FPSUnlocker.BackgroundColor3 = Theme.Card
BackBtn_FPSUnlocker.TextColor3 = Theme.Text
BackBtn_FPSUnlocker.Font = Enum.Font.GothamBold
BackBtn_FPSUnlocker.Text = "<"
BackBtn_FPSUnlocker.TextSize = 14
BackBtn_FPSUnlocker.Parent = SettingsHeader_FPSUnlocker

local BackCorner_FPSUnlocker = Instance.new("UICorner")
BackCorner_FPSUnlocker.CornerRadius = UDim.new(0, 6)
BackCorner_FPSUnlocker.Parent = BackBtn_FPSUnlocker

local HeaderTitle_FPSUnlocker = Instance.new("TextLabel")
HeaderTitle_FPSUnlocker.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_FPSUnlocker.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_FPSUnlocker.BackgroundTransparency = 1
HeaderTitle_FPSUnlocker.Font = Enum.Font.GothamBold
HeaderTitle_FPSUnlocker.Text = "FPSUnlocker Settings"
HeaderTitle_FPSUnlocker.TextColor3 = Theme.Text
HeaderTitle_FPSUnlocker.TextSize = 14
HeaderTitle_FPSUnlocker.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_FPSUnlocker.Parent = SettingsHeader_FPSUnlocker

local DescLabel_FPSUnlocker = Instance.new("TextLabel")
DescLabel_FPSUnlocker.Size = UDim2.new(1, -24, 0, 36)
DescLabel_FPSUnlocker.Position = UDim2.new(0, 12, 0, 44)
DescLabel_FPSUnlocker.BackgroundTransparency = 1
DescLabel_FPSUnlocker.Font = Enum.Font.Gotham
DescLabel_FPSUnlocker.Text = 'Removes default Roblox 60 FPS cap using executor setfpscap.'
DescLabel_FPSUnlocker.TextColor3 = Theme.SubText
DescLabel_FPSUnlocker.TextSize = 11
DescLabel_FPSUnlocker.TextWrapped = true
DescLabel_FPSUnlocker.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_FPSUnlocker.Parent = SettingsPage_FPSUnlocker

local OptionsContainer_FPSUnlocker = Instance.new("ScrollingFrame")
OptionsContainer_FPSUnlocker.Name = "Options"
OptionsContainer_FPSUnlocker.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_FPSUnlocker.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_FPSUnlocker.BackgroundTransparency = 1
OptionsContainer_FPSUnlocker.ScrollBarThickness = 3
OptionsContainer_FPSUnlocker.Parent = SettingsPage_FPSUnlocker

local OptionsList_FPSUnlocker = Instance.new("UIListLayout")
OptionsList_FPSUnlocker.Padding = UDim.new(0, 8)
OptionsList_FPSUnlocker.Parent = OptionsContainer_FPSUnlocker


-- Option: FPSUnlocker.TargetFPS
local OptRow_FPSUnlocker_TargetFPS = Instance.new("Frame")
OptRow_FPSUnlocker_TargetFPS.Name = "Row_TargetFPS"
OptRow_FPSUnlocker_TargetFPS.Size = UDim2.new(1, -8, 0, 38)
OptRow_FPSUnlocker_TargetFPS.BackgroundColor3 = Theme.Card
OptRow_FPSUnlocker_TargetFPS.Parent = OptionsContainer_FPSUnlocker

local OptCorner_FPSUnlocker_TargetFPS = Instance.new("UICorner")
OptCorner_FPSUnlocker_TargetFPS.CornerRadius = UDim.new(0, 6)
OptCorner_FPSUnlocker_TargetFPS.Parent = OptRow_FPSUnlocker_TargetFPS

local OptTitle_FPSUnlocker_TargetFPS = Instance.new("TextLabel")
OptTitle_FPSUnlocker_TargetFPS.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_FPSUnlocker_TargetFPS.Position = UDim2.new(0, 10, 0, 0)
OptTitle_FPSUnlocker_TargetFPS.BackgroundTransparency = 1
OptTitle_FPSUnlocker_TargetFPS.Font = Enum.Font.Gotham
OptTitle_FPSUnlocker_TargetFPS.Text = "TargetFPS"
OptTitle_FPSUnlocker_TargetFPS.TextColor3 = Theme.Text
OptTitle_FPSUnlocker_TargetFPS.TextSize = 12
OptTitle_FPSUnlocker_TargetFPS.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_FPSUnlocker_TargetFPS.Parent = OptRow_FPSUnlocker_TargetFPS


local OptInput_FPSUnlocker_TargetFPS = Instance.new("TextBox")
OptInput_FPSUnlocker_TargetFPS.Size = UDim2.new(0, 60, 0, 22)
OptInput_FPSUnlocker_TargetFPS.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_FPSUnlocker_TargetFPS.BackgroundColor3 = Theme.CardHover
OptInput_FPSUnlocker_TargetFPS.TextColor3 = Theme.Accent
OptInput_FPSUnlocker_TargetFPS.Font = Enum.Font.GothamBold
OptInput_FPSUnlocker_TargetFPS.Text = tostring(ModuleState["FPSUnlocker"].Settings.TargetFPS)
OptInput_FPSUnlocker_TargetFPS.TextSize = 11
OptInput_FPSUnlocker_TargetFPS.Parent = OptRow_FPSUnlocker_TargetFPS

local OptInputCorner_FPSUnlocker_TargetFPS = Instance.new("UICorner")
OptInputCorner_FPSUnlocker_TargetFPS.CornerRadius = UDim.new(0, 4)
OptInputCorner_FPSUnlocker_TargetFPS.Parent = OptInput_FPSUnlocker_TargetFPS

OptInput_FPSUnlocker_TargetFPS.FocusLost:Connect(function()
    local n = tonumber(OptInput_FPSUnlocker_TargetFPS.Text)
    if n then
        ModuleState["FPSUnlocker"].Settings.TargetFPS = n
        ShowToast("FPSUnlocker TargetFPS set to " .. tostring(n))
    else
        OptInput_FPSUnlocker_TargetFPS.Text = tostring(ModuleState["FPSUnlocker"].Settings.TargetFPS)
    end
end)


-- Module Event Connections for FPSUnlocker
ToggleBtn_FPSUnlocker.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["FPSUnlocker"].Enabled = not ModuleState["FPSUnlocker"].Enabled
    ToggleBtn_FPSUnlocker.BackgroundColor3 = ModuleState["FPSUnlocker"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_FPSUnlocker.Text = ModuleState["FPSUnlocker"].Enabled and "ON" or "OFF"
    ShowToast("FPSUnlocker: " .. (ModuleState["FPSUnlocker"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_FPSUnlocker.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_misc.Visible = false
    SettingsPage_FPSUnlocker.Visible = true
end)

BackBtn_FPSUnlocker.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_FPSUnlocker.Visible = false
    CategoryScroll_misc.Visible = true
end)

ModuleCards["FPSUnlocker"] = Card_FPSUnlocker
ModuleSettingsPages["FPSUnlocker"] = SettingsPage_FPSUnlocker


-- --------------------------------------------------------------------------------
-- MODULE: HUD (MISC)
-- --------------------------------------------------------------------------------
local Card_HUD = Instance.new("Frame")
Card_HUD.Name = "HUDCard"
Card_HUD.Size = UDim2.new(1, -8, 0, 44)
Card_HUD.BackgroundColor3 = Theme.Card
Card_HUD.BorderSizePixel = 0
Card_HUD.Parent = CategoryScroll_misc

local Corner_HUD = Instance.new("UICorner")
Corner_HUD.CornerRadius = UDim.new(0, 8)
Corner_HUD.Parent = Card_HUD

local Stroke_HUD = Instance.new("UIStroke")
Stroke_HUD.Color = Theme.Border
Stroke_HUD.Thickness = 1
Stroke_HUD.Parent = Card_HUD

local Label_HUD = Instance.new("TextLabel")
Label_HUD.Name = "HUDLabel"
Label_HUD.Size = UDim2.new(0.6, 0, 1, 0)
Label_HUD.Position = UDim2.new(0, 14, 0, 0)
Label_HUD.BackgroundTransparency = 1
Label_HUD.Font = Enum.Font.GothamMedium
Label_HUD.Text = "HUD"
Label_HUD.TextColor3 = Theme.Text
Label_HUD.TextSize = 13
Label_HUD.TextXAlignment = Enum.TextXAlignment.Left
Label_HUD.Parent = Card_HUD

local ToggleBtn_HUD = Instance.new("TextButton")
ToggleBtn_HUD.Name = "HUDToggle"
ToggleBtn_HUD.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_HUD.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_HUD.BackgroundColor3 = Theme.CardHover
ToggleBtn_HUD.TextColor3 = Theme.Text
ToggleBtn_HUD.Font = Enum.Font.GothamBold
ToggleBtn_HUD.Text = "OFF"
ToggleBtn_HUD.TextSize = 11
ToggleBtn_HUD.Parent = Card_HUD

local ToggleCorner_HUD = Instance.new("UICorner")
ToggleCorner_HUD.CornerRadius = UDim.new(0, 6)
ToggleCorner_HUD.Parent = ToggleBtn_HUD

local GearBtn_HUD = Instance.new("TextButton")
GearBtn_HUD.Name = "HUDGear"
GearBtn_HUD.Size = UDim2.new(0, 28, 0, 24)
GearBtn_HUD.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_HUD.BackgroundColor3 = Theme.CardHover
GearBtn_HUD.TextColor3 = Theme.SubText
GearBtn_HUD.Font = Enum.Font.Gotham
GearBtn_HUD.Text = "⚙"
GearBtn_HUD.TextSize = 14
GearBtn_HUD.Parent = Card_HUD

local GearCorner_HUD = Instance.new("UICorner")
GearCorner_HUD.CornerRadius = UDim.new(0, 6)
GearCorner_HUD.Parent = GearBtn_HUD

-- Dedicated Settings Page for HUD
local SettingsPage_HUD = Instance.new("Frame")
SettingsPage_HUD.Name = "HUDSettingsPage"
SettingsPage_HUD.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_HUD.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_HUD.BackgroundColor3 = Theme.Sidebar
SettingsPage_HUD.BorderSizePixel = 0
SettingsPage_HUD.Visible = false
SettingsPage_HUD.Parent = Content

local SettingsCorner_HUD = Instance.new("UICorner")
SettingsCorner_HUD.CornerRadius = UDim.new(0, 10)
SettingsCorner_HUD.Parent = SettingsPage_HUD

local SettingsHeader_HUD = Instance.new("Frame")
SettingsHeader_HUD.Name = "Header"
SettingsHeader_HUD.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_HUD.BackgroundTransparency = 1
SettingsHeader_HUD.Parent = SettingsPage_HUD

local BackBtn_HUD = Instance.new("TextButton")
BackBtn_HUD.Name = "BackButton"
BackBtn_HUD.Size = UDim2.new(0, 32, 0, 28)
BackBtn_HUD.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_HUD.BackgroundColor3 = Theme.Card
BackBtn_HUD.TextColor3 = Theme.Text
BackBtn_HUD.Font = Enum.Font.GothamBold
BackBtn_HUD.Text = "<"
BackBtn_HUD.TextSize = 14
BackBtn_HUD.Parent = SettingsHeader_HUD

local BackCorner_HUD = Instance.new("UICorner")
BackCorner_HUD.CornerRadius = UDim.new(0, 6)
BackCorner_HUD.Parent = BackBtn_HUD

local HeaderTitle_HUD = Instance.new("TextLabel")
HeaderTitle_HUD.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_HUD.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_HUD.BackgroundTransparency = 1
HeaderTitle_HUD.Font = Enum.Font.GothamBold
HeaderTitle_HUD.Text = "HUD Settings"
HeaderTitle_HUD.TextColor3 = Theme.Text
HeaderTitle_HUD.TextSize = 14
HeaderTitle_HUD.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_HUD.Parent = SettingsHeader_HUD

local DescLabel_HUD = Instance.new("TextLabel")
DescLabel_HUD.Size = UDim2.new(1, -24, 0, 36)
DescLabel_HUD.Position = UDim2.new(0, 12, 0, 44)
DescLabel_HUD.BackgroundTransparency = 1
DescLabel_HUD.Font = Enum.Font.Gotham
DescLabel_HUD.Text = 'Active features watermark and on-screen status display.'
DescLabel_HUD.TextColor3 = Theme.SubText
DescLabel_HUD.TextSize = 11
DescLabel_HUD.TextWrapped = true
DescLabel_HUD.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_HUD.Parent = SettingsPage_HUD

local OptionsContainer_HUD = Instance.new("ScrollingFrame")
OptionsContainer_HUD.Name = "Options"
OptionsContainer_HUD.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_HUD.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_HUD.BackgroundTransparency = 1
OptionsContainer_HUD.ScrollBarThickness = 3
OptionsContainer_HUD.Parent = SettingsPage_HUD

local OptionsList_HUD = Instance.new("UIListLayout")
OptionsList_HUD.Padding = UDim.new(0, 8)
OptionsList_HUD.Parent = OptionsContainer_HUD


-- Option: HUD.ShowWatermark
local OptRow_HUD_ShowWatermark = Instance.new("Frame")
OptRow_HUD_ShowWatermark.Name = "Row_ShowWatermark"
OptRow_HUD_ShowWatermark.Size = UDim2.new(1, -8, 0, 38)
OptRow_HUD_ShowWatermark.BackgroundColor3 = Theme.Card
OptRow_HUD_ShowWatermark.Parent = OptionsContainer_HUD

local OptCorner_HUD_ShowWatermark = Instance.new("UICorner")
OptCorner_HUD_ShowWatermark.CornerRadius = UDim.new(0, 6)
OptCorner_HUD_ShowWatermark.Parent = OptRow_HUD_ShowWatermark

local OptTitle_HUD_ShowWatermark = Instance.new("TextLabel")
OptTitle_HUD_ShowWatermark.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_HUD_ShowWatermark.Position = UDim2.new(0, 10, 0, 0)
OptTitle_HUD_ShowWatermark.BackgroundTransparency = 1
OptTitle_HUD_ShowWatermark.Font = Enum.Font.Gotham
OptTitle_HUD_ShowWatermark.Text = "ShowWatermark"
OptTitle_HUD_ShowWatermark.TextColor3 = Theme.Text
OptTitle_HUD_ShowWatermark.TextSize = 12
OptTitle_HUD_ShowWatermark.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_HUD_ShowWatermark.Parent = OptRow_HUD_ShowWatermark


local OptBtn_HUD_ShowWatermark = Instance.new("TextButton")
OptBtn_HUD_ShowWatermark.Size = UDim2.new(0, 40, 0, 22)
OptBtn_HUD_ShowWatermark.Position = UDim2.new(1, -50, 0.5, -11)
OptBtn_HUD_ShowWatermark.BackgroundColor3 = ModuleState["HUD"].Settings.ShowWatermark and Theme.Accent or Theme.CardHover
OptBtn_HUD_ShowWatermark.TextColor3 = Theme.Text
OptBtn_HUD_ShowWatermark.Font = Enum.Font.GothamBold
OptBtn_HUD_ShowWatermark.Text = ModuleState["HUD"].Settings.ShowWatermark and "ON" or "OFF"
OptBtn_HUD_ShowWatermark.TextSize = 10
OptBtn_HUD_ShowWatermark.Parent = OptRow_HUD_ShowWatermark

local OptBtnCorner_HUD_ShowWatermark = Instance.new("UICorner")
OptBtnCorner_HUD_ShowWatermark.CornerRadius = UDim.new(0, 4)
OptBtnCorner_HUD_ShowWatermark.Parent = OptBtn_HUD_ShowWatermark

OptBtn_HUD_ShowWatermark.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["HUD"].Settings.ShowWatermark = not ModuleState["HUD"].Settings.ShowWatermark
    OptBtn_HUD_ShowWatermark.BackgroundColor3 = ModuleState["HUD"].Settings.ShowWatermark and Theme.Accent or Theme.CardHover
    OptBtn_HUD_ShowWatermark.Text = ModuleState["HUD"].Settings.ShowWatermark and "ON" or "OFF"
end)


-- Option: HUD.ShowActiveCount
local OptRow_HUD_ShowActiveCount = Instance.new("Frame")
OptRow_HUD_ShowActiveCount.Name = "Row_ShowActiveCount"
OptRow_HUD_ShowActiveCount.Size = UDim2.new(1, -8, 0, 38)
OptRow_HUD_ShowActiveCount.BackgroundColor3 = Theme.Card
OptRow_HUD_ShowActiveCount.Parent = OptionsContainer_HUD

local OptCorner_HUD_ShowActiveCount = Instance.new("UICorner")
OptCorner_HUD_ShowActiveCount.CornerRadius = UDim.new(0, 6)
OptCorner_HUD_ShowActiveCount.Parent = OptRow_HUD_ShowActiveCount

local OptTitle_HUD_ShowActiveCount = Instance.new("TextLabel")
OptTitle_HUD_ShowActiveCount.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_HUD_ShowActiveCount.Position = UDim2.new(0, 10, 0, 0)
OptTitle_HUD_ShowActiveCount.BackgroundTransparency = 1
OptTitle_HUD_ShowActiveCount.Font = Enum.Font.Gotham
OptTitle_HUD_ShowActiveCount.Text = "ShowActiveCount"
OptTitle_HUD_ShowActiveCount.TextColor3 = Theme.Text
OptTitle_HUD_ShowActiveCount.TextSize = 12
OptTitle_HUD_ShowActiveCount.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_HUD_ShowActiveCount.Parent = OptRow_HUD_ShowActiveCount


local OptBtn_HUD_ShowActiveCount = Instance.new("TextButton")
OptBtn_HUD_ShowActiveCount.Size = UDim2.new(0, 40, 0, 22)
OptBtn_HUD_ShowActiveCount.Position = UDim2.new(1, -50, 0.5, -11)
OptBtn_HUD_ShowActiveCount.BackgroundColor3 = ModuleState["HUD"].Settings.ShowActiveCount and Theme.Accent or Theme.CardHover
OptBtn_HUD_ShowActiveCount.TextColor3 = Theme.Text
OptBtn_HUD_ShowActiveCount.Font = Enum.Font.GothamBold
OptBtn_HUD_ShowActiveCount.Text = ModuleState["HUD"].Settings.ShowActiveCount and "ON" or "OFF"
OptBtn_HUD_ShowActiveCount.TextSize = 10
OptBtn_HUD_ShowActiveCount.Parent = OptRow_HUD_ShowActiveCount

local OptBtnCorner_HUD_ShowActiveCount = Instance.new("UICorner")
OptBtnCorner_HUD_ShowActiveCount.CornerRadius = UDim.new(0, 4)
OptBtnCorner_HUD_ShowActiveCount.Parent = OptBtn_HUD_ShowActiveCount

OptBtn_HUD_ShowActiveCount.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["HUD"].Settings.ShowActiveCount = not ModuleState["HUD"].Settings.ShowActiveCount
    OptBtn_HUD_ShowActiveCount.BackgroundColor3 = ModuleState["HUD"].Settings.ShowActiveCount and Theme.Accent or Theme.CardHover
    OptBtn_HUD_ShowActiveCount.Text = ModuleState["HUD"].Settings.ShowActiveCount and "ON" or "OFF"
end)


-- Module Event Connections for HUD
ToggleBtn_HUD.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["HUD"].Enabled = not ModuleState["HUD"].Enabled
    ToggleBtn_HUD.BackgroundColor3 = ModuleState["HUD"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_HUD.Text = ModuleState["HUD"].Enabled and "ON" or "OFF"
    ShowToast("HUD: " .. (ModuleState["HUD"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_HUD.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_misc.Visible = false
    SettingsPage_HUD.Visible = true
end)

BackBtn_HUD.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_HUD.Visible = false
    CategoryScroll_misc.Visible = true
end)

ModuleCards["HUD"] = Card_HUD
ModuleSettingsPages["HUD"] = SettingsPage_HUD


-- --------------------------------------------------------------------------------
-- MODULE: Interface (MISC)
-- --------------------------------------------------------------------------------
local Card_Interface = Instance.new("Frame")
Card_Interface.Name = "InterfaceCard"
Card_Interface.Size = UDim2.new(1, -8, 0, 44)
Card_Interface.BackgroundColor3 = Theme.Card
Card_Interface.BorderSizePixel = 0
Card_Interface.Parent = CategoryScroll_misc

local Corner_Interface = Instance.new("UICorner")
Corner_Interface.CornerRadius = UDim.new(0, 8)
Corner_Interface.Parent = Card_Interface

local Stroke_Interface = Instance.new("UIStroke")
Stroke_Interface.Color = Theme.Border
Stroke_Interface.Thickness = 1
Stroke_Interface.Parent = Card_Interface

local Label_Interface = Instance.new("TextLabel")
Label_Interface.Name = "InterfaceLabel"
Label_Interface.Size = UDim2.new(0.6, 0, 1, 0)
Label_Interface.Position = UDim2.new(0, 14, 0, 0)
Label_Interface.BackgroundTransparency = 1
Label_Interface.Font = Enum.Font.GothamMedium
Label_Interface.Text = "Interface"
Label_Interface.TextColor3 = Theme.Text
Label_Interface.TextSize = 13
Label_Interface.TextXAlignment = Enum.TextXAlignment.Left
Label_Interface.Parent = Card_Interface

local ToggleBtn_Interface = Instance.new("TextButton")
ToggleBtn_Interface.Name = "InterfaceToggle"
ToggleBtn_Interface.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_Interface.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_Interface.BackgroundColor3 = Theme.CardHover
ToggleBtn_Interface.TextColor3 = Theme.Text
ToggleBtn_Interface.Font = Enum.Font.GothamBold
ToggleBtn_Interface.Text = "OFF"
ToggleBtn_Interface.TextSize = 11
ToggleBtn_Interface.Parent = Card_Interface

local ToggleCorner_Interface = Instance.new("UICorner")
ToggleCorner_Interface.CornerRadius = UDim.new(0, 6)
ToggleCorner_Interface.Parent = ToggleBtn_Interface

local GearBtn_Interface = Instance.new("TextButton")
GearBtn_Interface.Name = "InterfaceGear"
GearBtn_Interface.Size = UDim2.new(0, 28, 0, 24)
GearBtn_Interface.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_Interface.BackgroundColor3 = Theme.CardHover
GearBtn_Interface.TextColor3 = Theme.SubText
GearBtn_Interface.Font = Enum.Font.Gotham
GearBtn_Interface.Text = "⚙"
GearBtn_Interface.TextSize = 14
GearBtn_Interface.Parent = Card_Interface

local GearCorner_Interface = Instance.new("UICorner")
GearCorner_Interface.CornerRadius = UDim.new(0, 6)
GearCorner_Interface.Parent = GearBtn_Interface

-- Dedicated Settings Page for Interface
local SettingsPage_Interface = Instance.new("Frame")
SettingsPage_Interface.Name = "InterfaceSettingsPage"
SettingsPage_Interface.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_Interface.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_Interface.BackgroundColor3 = Theme.Sidebar
SettingsPage_Interface.BorderSizePixel = 0
SettingsPage_Interface.Visible = false
SettingsPage_Interface.Parent = Content

local SettingsCorner_Interface = Instance.new("UICorner")
SettingsCorner_Interface.CornerRadius = UDim.new(0, 10)
SettingsCorner_Interface.Parent = SettingsPage_Interface

local SettingsHeader_Interface = Instance.new("Frame")
SettingsHeader_Interface.Name = "Header"
SettingsHeader_Interface.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_Interface.BackgroundTransparency = 1
SettingsHeader_Interface.Parent = SettingsPage_Interface

local BackBtn_Interface = Instance.new("TextButton")
BackBtn_Interface.Name = "BackButton"
BackBtn_Interface.Size = UDim2.new(0, 32, 0, 28)
BackBtn_Interface.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_Interface.BackgroundColor3 = Theme.Card
BackBtn_Interface.TextColor3 = Theme.Text
BackBtn_Interface.Font = Enum.Font.GothamBold
BackBtn_Interface.Text = "<"
BackBtn_Interface.TextSize = 14
BackBtn_Interface.Parent = SettingsHeader_Interface

local BackCorner_Interface = Instance.new("UICorner")
BackCorner_Interface.CornerRadius = UDim.new(0, 6)
BackCorner_Interface.Parent = BackBtn_Interface

local HeaderTitle_Interface = Instance.new("TextLabel")
HeaderTitle_Interface.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_Interface.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_Interface.BackgroundTransparency = 1
HeaderTitle_Interface.Font = Enum.Font.GothamBold
HeaderTitle_Interface.Text = "Interface Settings"
HeaderTitle_Interface.TextColor3 = Theme.Text
HeaderTitle_Interface.TextSize = 14
HeaderTitle_Interface.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_Interface.Parent = SettingsHeader_Interface

local DescLabel_Interface = Instance.new("TextLabel")
DescLabel_Interface.Size = UDim2.new(1, -24, 0, 36)
DescLabel_Interface.Position = UDim2.new(0, 12, 0, 44)
DescLabel_Interface.BackgroundTransparency = 1
DescLabel_Interface.Font = Enum.Font.Gotham
DescLabel_Interface.Text = 'Menu UI scale, mobile layout toggle, and toggle keybind.'
DescLabel_Interface.TextColor3 = Theme.SubText
DescLabel_Interface.TextSize = 11
DescLabel_Interface.TextWrapped = true
DescLabel_Interface.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_Interface.Parent = SettingsPage_Interface

local OptionsContainer_Interface = Instance.new("ScrollingFrame")
OptionsContainer_Interface.Name = "Options"
OptionsContainer_Interface.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_Interface.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_Interface.BackgroundTransparency = 1
OptionsContainer_Interface.ScrollBarThickness = 3
OptionsContainer_Interface.Parent = SettingsPage_Interface

local OptionsList_Interface = Instance.new("UIListLayout")
OptionsList_Interface.Padding = UDim.new(0, 8)
OptionsList_Interface.Parent = OptionsContainer_Interface


-- Option: Interface.Scale
local OptRow_Interface_Scale = Instance.new("Frame")
OptRow_Interface_Scale.Name = "Row_Scale"
OptRow_Interface_Scale.Size = UDim2.new(1, -8, 0, 38)
OptRow_Interface_Scale.BackgroundColor3 = Theme.Card
OptRow_Interface_Scale.Parent = OptionsContainer_Interface

local OptCorner_Interface_Scale = Instance.new("UICorner")
OptCorner_Interface_Scale.CornerRadius = UDim.new(0, 6)
OptCorner_Interface_Scale.Parent = OptRow_Interface_Scale

local OptTitle_Interface_Scale = Instance.new("TextLabel")
OptTitle_Interface_Scale.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Interface_Scale.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Interface_Scale.BackgroundTransparency = 1
OptTitle_Interface_Scale.Font = Enum.Font.Gotham
OptTitle_Interface_Scale.Text = "Scale"
OptTitle_Interface_Scale.TextColor3 = Theme.Text
OptTitle_Interface_Scale.TextSize = 12
OptTitle_Interface_Scale.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Interface_Scale.Parent = OptRow_Interface_Scale


local OptInput_Interface_Scale = Instance.new("TextBox")
OptInput_Interface_Scale.Size = UDim2.new(0, 60, 0, 22)
OptInput_Interface_Scale.Position = UDim2.new(1, -70, 0.5, -11)
OptInput_Interface_Scale.BackgroundColor3 = Theme.CardHover
OptInput_Interface_Scale.TextColor3 = Theme.Accent
OptInput_Interface_Scale.Font = Enum.Font.GothamBold
OptInput_Interface_Scale.Text = tostring(ModuleState["Interface"].Settings.Scale)
OptInput_Interface_Scale.TextSize = 11
OptInput_Interface_Scale.Parent = OptRow_Interface_Scale

local OptInputCorner_Interface_Scale = Instance.new("UICorner")
OptInputCorner_Interface_Scale.CornerRadius = UDim.new(0, 4)
OptInputCorner_Interface_Scale.Parent = OptInput_Interface_Scale

OptInput_Interface_Scale.FocusLost:Connect(function()
    local n = tonumber(OptInput_Interface_Scale.Text)
    if n then
        ModuleState["Interface"].Settings.Scale = n
        ShowToast("Interface Scale set to " .. tostring(n))
    else
        OptInput_Interface_Scale.Text = tostring(ModuleState["Interface"].Settings.Scale)
    end
end)


-- Option: Interface.ToggleKey
local OptRow_Interface_ToggleKey = Instance.new("Frame")
OptRow_Interface_ToggleKey.Name = "Row_ToggleKey"
OptRow_Interface_ToggleKey.Size = UDim2.new(1, -8, 0, 38)
OptRow_Interface_ToggleKey.BackgroundColor3 = Theme.Card
OptRow_Interface_ToggleKey.Parent = OptionsContainer_Interface

local OptCorner_Interface_ToggleKey = Instance.new("UICorner")
OptCorner_Interface_ToggleKey.CornerRadius = UDim.new(0, 6)
OptCorner_Interface_ToggleKey.Parent = OptRow_Interface_ToggleKey

local OptTitle_Interface_ToggleKey = Instance.new("TextLabel")
OptTitle_Interface_ToggleKey.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Interface_ToggleKey.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Interface_ToggleKey.BackgroundTransparency = 1
OptTitle_Interface_ToggleKey.Font = Enum.Font.Gotham
OptTitle_Interface_ToggleKey.Text = "ToggleKey"
OptTitle_Interface_ToggleKey.TextColor3 = Theme.Text
OptTitle_Interface_ToggleKey.TextSize = 12
OptTitle_Interface_ToggleKey.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Interface_ToggleKey.Parent = OptRow_Interface_ToggleKey


local OptInput_Interface_ToggleKey = Instance.new("TextBox")
OptInput_Interface_ToggleKey.Size = UDim2.new(0, 80, 0, 22)
OptInput_Interface_ToggleKey.Position = UDim2.new(1, -90, 0.5, -11)
OptInput_Interface_ToggleKey.BackgroundColor3 = Theme.CardHover
OptInput_Interface_ToggleKey.TextColor3 = Theme.Accent
OptInput_Interface_ToggleKey.Font = Enum.Font.Gotham
OptInput_Interface_ToggleKey.Text = tostring(ModuleState["Interface"].Settings.ToggleKey)
OptInput_Interface_ToggleKey.TextSize = 11
OptInput_Interface_ToggleKey.Parent = OptRow_Interface_ToggleKey

local OptInputCorner_Interface_ToggleKey = Instance.new("UICorner")
OptInputCorner_Interface_ToggleKey.CornerRadius = UDim.new(0, 4)
OptInputCorner_Interface_ToggleKey.Parent = OptInput_Interface_ToggleKey

OptInput_Interface_ToggleKey.FocusLost:Connect(function()
    ModuleState["Interface"].Settings.ToggleKey = OptInput_Interface_ToggleKey.Text
    ShowToast("Interface ToggleKey updated")
end)


-- Module Event Connections for Interface
ToggleBtn_Interface.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Interface"].Enabled = not ModuleState["Interface"].Enabled
    ToggleBtn_Interface.BackgroundColor3 = ModuleState["Interface"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_Interface.Text = ModuleState["Interface"].Enabled and "ON" or "OFF"
    ShowToast("Interface: " .. (ModuleState["Interface"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_Interface.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_misc.Visible = false
    SettingsPage_Interface.Visible = true
end)

BackBtn_Interface.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_Interface.Visible = false
    CategoryScroll_misc.Visible = true
end)

ModuleCards["Interface"] = Card_Interface
ModuleSettingsPages["Interface"] = SettingsPage_Interface


-- --------------------------------------------------------------------------------
-- MODULE: Themes (MISC)
-- --------------------------------------------------------------------------------
local Card_Themes = Instance.new("Frame")
Card_Themes.Name = "ThemesCard"
Card_Themes.Size = UDim2.new(1, -8, 0, 44)
Card_Themes.BackgroundColor3 = Theme.Card
Card_Themes.BorderSizePixel = 0
Card_Themes.Parent = CategoryScroll_misc

local Corner_Themes = Instance.new("UICorner")
Corner_Themes.CornerRadius = UDim.new(0, 8)
Corner_Themes.Parent = Card_Themes

local Stroke_Themes = Instance.new("UIStroke")
Stroke_Themes.Color = Theme.Border
Stroke_Themes.Thickness = 1
Stroke_Themes.Parent = Card_Themes

local Label_Themes = Instance.new("TextLabel")
Label_Themes.Name = "ThemesLabel"
Label_Themes.Size = UDim2.new(0.6, 0, 1, 0)
Label_Themes.Position = UDim2.new(0, 14, 0, 0)
Label_Themes.BackgroundTransparency = 1
Label_Themes.Font = Enum.Font.GothamMedium
Label_Themes.Text = "Themes"
Label_Themes.TextColor3 = Theme.Text
Label_Themes.TextSize = 13
Label_Themes.TextXAlignment = Enum.TextXAlignment.Left
Label_Themes.Parent = Card_Themes

local ToggleBtn_Themes = Instance.new("TextButton")
ToggleBtn_Themes.Name = "ThemesToggle"
ToggleBtn_Themes.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_Themes.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_Themes.BackgroundColor3 = Theme.CardHover
ToggleBtn_Themes.TextColor3 = Theme.Text
ToggleBtn_Themes.Font = Enum.Font.GothamBold
ToggleBtn_Themes.Text = "OFF"
ToggleBtn_Themes.TextSize = 11
ToggleBtn_Themes.Parent = Card_Themes

local ToggleCorner_Themes = Instance.new("UICorner")
ToggleCorner_Themes.CornerRadius = UDim.new(0, 6)
ToggleCorner_Themes.Parent = ToggleBtn_Themes

local GearBtn_Themes = Instance.new("TextButton")
GearBtn_Themes.Name = "ThemesGear"
GearBtn_Themes.Size = UDim2.new(0, 28, 0, 24)
GearBtn_Themes.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_Themes.BackgroundColor3 = Theme.CardHover
GearBtn_Themes.TextColor3 = Theme.SubText
GearBtn_Themes.Font = Enum.Font.Gotham
GearBtn_Themes.Text = "⚙"
GearBtn_Themes.TextSize = 14
GearBtn_Themes.Parent = Card_Themes

local GearCorner_Themes = Instance.new("UICorner")
GearCorner_Themes.CornerRadius = UDim.new(0, 6)
GearCorner_Themes.Parent = GearBtn_Themes

-- Dedicated Settings Page for Themes
local SettingsPage_Themes = Instance.new("Frame")
SettingsPage_Themes.Name = "ThemesSettingsPage"
SettingsPage_Themes.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_Themes.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_Themes.BackgroundColor3 = Theme.Sidebar
SettingsPage_Themes.BorderSizePixel = 0
SettingsPage_Themes.Visible = false
SettingsPage_Themes.Parent = Content

local SettingsCorner_Themes = Instance.new("UICorner")
SettingsCorner_Themes.CornerRadius = UDim.new(0, 10)
SettingsCorner_Themes.Parent = SettingsPage_Themes

local SettingsHeader_Themes = Instance.new("Frame")
SettingsHeader_Themes.Name = "Header"
SettingsHeader_Themes.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_Themes.BackgroundTransparency = 1
SettingsHeader_Themes.Parent = SettingsPage_Themes

local BackBtn_Themes = Instance.new("TextButton")
BackBtn_Themes.Name = "BackButton"
BackBtn_Themes.Size = UDim2.new(0, 32, 0, 28)
BackBtn_Themes.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_Themes.BackgroundColor3 = Theme.Card
BackBtn_Themes.TextColor3 = Theme.Text
BackBtn_Themes.Font = Enum.Font.GothamBold
BackBtn_Themes.Text = "<"
BackBtn_Themes.TextSize = 14
BackBtn_Themes.Parent = SettingsHeader_Themes

local BackCorner_Themes = Instance.new("UICorner")
BackCorner_Themes.CornerRadius = UDim.new(0, 6)
BackCorner_Themes.Parent = BackBtn_Themes

local HeaderTitle_Themes = Instance.new("TextLabel")
HeaderTitle_Themes.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_Themes.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_Themes.BackgroundTransparency = 1
HeaderTitle_Themes.Font = Enum.Font.GothamBold
HeaderTitle_Themes.Text = "Themes Settings"
HeaderTitle_Themes.TextColor3 = Theme.Text
HeaderTitle_Themes.TextSize = 14
HeaderTitle_Themes.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_Themes.Parent = SettingsHeader_Themes

local DescLabel_Themes = Instance.new("TextLabel")
DescLabel_Themes.Size = UDim2.new(1, -24, 0, 36)
DescLabel_Themes.Position = UDim2.new(0, 12, 0, 44)
DescLabel_Themes.BackgroundTransparency = 1
DescLabel_Themes.Font = Enum.Font.Gotham
DescLabel_Themes.Text = 'Theme palette selector (Dark, Midnight, Amethyst, Emerald, Crimson).'
DescLabel_Themes.TextColor3 = Theme.SubText
DescLabel_Themes.TextSize = 11
DescLabel_Themes.TextWrapped = true
DescLabel_Themes.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_Themes.Parent = SettingsPage_Themes

local OptionsContainer_Themes = Instance.new("ScrollingFrame")
OptionsContainer_Themes.Name = "Options"
OptionsContainer_Themes.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_Themes.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_Themes.BackgroundTransparency = 1
OptionsContainer_Themes.ScrollBarThickness = 3
OptionsContainer_Themes.Parent = SettingsPage_Themes

local OptionsList_Themes = Instance.new("UIListLayout")
OptionsList_Themes.Padding = UDim.new(0, 8)
OptionsList_Themes.Parent = OptionsContainer_Themes


-- Option: Themes.SelectedTheme
local OptRow_Themes_SelectedTheme = Instance.new("Frame")
OptRow_Themes_SelectedTheme.Name = "Row_SelectedTheme"
OptRow_Themes_SelectedTheme.Size = UDim2.new(1, -8, 0, 38)
OptRow_Themes_SelectedTheme.BackgroundColor3 = Theme.Card
OptRow_Themes_SelectedTheme.Parent = OptionsContainer_Themes

local OptCorner_Themes_SelectedTheme = Instance.new("UICorner")
OptCorner_Themes_SelectedTheme.CornerRadius = UDim.new(0, 6)
OptCorner_Themes_SelectedTheme.Parent = OptRow_Themes_SelectedTheme

local OptTitle_Themes_SelectedTheme = Instance.new("TextLabel")
OptTitle_Themes_SelectedTheme.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Themes_SelectedTheme.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Themes_SelectedTheme.BackgroundTransparency = 1
OptTitle_Themes_SelectedTheme.Font = Enum.Font.Gotham
OptTitle_Themes_SelectedTheme.Text = "SelectedTheme"
OptTitle_Themes_SelectedTheme.TextColor3 = Theme.Text
OptTitle_Themes_SelectedTheme.TextSize = 12
OptTitle_Themes_SelectedTheme.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Themes_SelectedTheme.Parent = OptRow_Themes_SelectedTheme


local OptInput_Themes_SelectedTheme = Instance.new("TextBox")
OptInput_Themes_SelectedTheme.Size = UDim2.new(0, 80, 0, 22)
OptInput_Themes_SelectedTheme.Position = UDim2.new(1, -90, 0.5, -11)
OptInput_Themes_SelectedTheme.BackgroundColor3 = Theme.CardHover
OptInput_Themes_SelectedTheme.TextColor3 = Theme.Accent
OptInput_Themes_SelectedTheme.Font = Enum.Font.Gotham
OptInput_Themes_SelectedTheme.Text = tostring(ModuleState["Themes"].Settings.SelectedTheme)
OptInput_Themes_SelectedTheme.TextSize = 11
OptInput_Themes_SelectedTheme.Parent = OptRow_Themes_SelectedTheme

local OptInputCorner_Themes_SelectedTheme = Instance.new("UICorner")
OptInputCorner_Themes_SelectedTheme.CornerRadius = UDim.new(0, 4)
OptInputCorner_Themes_SelectedTheme.Parent = OptInput_Themes_SelectedTheme

OptInput_Themes_SelectedTheme.FocusLost:Connect(function()
    ModuleState["Themes"].Settings.SelectedTheme = OptInput_Themes_SelectedTheme.Text
    ShowToast("Themes SelectedTheme updated")
end)


-- Module Event Connections for Themes
ToggleBtn_Themes.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Themes"].Enabled = not ModuleState["Themes"].Enabled
    ToggleBtn_Themes.BackgroundColor3 = ModuleState["Themes"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_Themes.Text = ModuleState["Themes"].Enabled and "ON" or "OFF"
    ShowToast("Themes: " .. (ModuleState["Themes"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_Themes.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_misc.Visible = false
    SettingsPage_Themes.Visible = true
end)

BackBtn_Themes.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_Themes.Visible = false
    CategoryScroll_misc.Visible = true
end)

ModuleCards["Themes"] = Card_Themes
ModuleSettingsPages["Themes"] = SettingsPage_Themes


-- --------------------------------------------------------------------------------
-- MODULE: Server (MISC)
-- --------------------------------------------------------------------------------
local Card_Server = Instance.new("Frame")
Card_Server.Name = "ServerCard"
Card_Server.Size = UDim2.new(1, -8, 0, 44)
Card_Server.BackgroundColor3 = Theme.Card
Card_Server.BorderSizePixel = 0
Card_Server.Parent = CategoryScroll_misc

local Corner_Server = Instance.new("UICorner")
Corner_Server.CornerRadius = UDim.new(0, 8)
Corner_Server.Parent = Card_Server

local Stroke_Server = Instance.new("UIStroke")
Stroke_Server.Color = Theme.Border
Stroke_Server.Thickness = 1
Stroke_Server.Parent = Card_Server

local Label_Server = Instance.new("TextLabel")
Label_Server.Name = "ServerLabel"
Label_Server.Size = UDim2.new(0.6, 0, 1, 0)
Label_Server.Position = UDim2.new(0, 14, 0, 0)
Label_Server.BackgroundTransparency = 1
Label_Server.Font = Enum.Font.GothamMedium
Label_Server.Text = "Server"
Label_Server.TextColor3 = Theme.Text
Label_Server.TextSize = 13
Label_Server.TextXAlignment = Enum.TextXAlignment.Left
Label_Server.Parent = Card_Server

local ToggleBtn_Server = Instance.new("TextButton")
ToggleBtn_Server.Name = "ServerToggle"
ToggleBtn_Server.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_Server.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_Server.BackgroundColor3 = Theme.CardHover
ToggleBtn_Server.TextColor3 = Theme.Text
ToggleBtn_Server.Font = Enum.Font.GothamBold
ToggleBtn_Server.Text = "OFF"
ToggleBtn_Server.TextSize = 11
ToggleBtn_Server.Parent = Card_Server

local ToggleCorner_Server = Instance.new("UICorner")
ToggleCorner_Server.CornerRadius = UDim.new(0, 6)
ToggleCorner_Server.Parent = ToggleBtn_Server

local GearBtn_Server = Instance.new("TextButton")
GearBtn_Server.Name = "ServerGear"
GearBtn_Server.Size = UDim2.new(0, 28, 0, 24)
GearBtn_Server.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_Server.BackgroundColor3 = Theme.CardHover
GearBtn_Server.TextColor3 = Theme.SubText
GearBtn_Server.Font = Enum.Font.Gotham
GearBtn_Server.Text = "⚙"
GearBtn_Server.TextSize = 14
GearBtn_Server.Parent = Card_Server

local GearCorner_Server = Instance.new("UICorner")
GearCorner_Server.CornerRadius = UDim.new(0, 6)
GearCorner_Server.Parent = GearBtn_Server

-- Dedicated Settings Page for Server
local SettingsPage_Server = Instance.new("Frame")
SettingsPage_Server.Name = "ServerSettingsPage"
SettingsPage_Server.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_Server.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_Server.BackgroundColor3 = Theme.Sidebar
SettingsPage_Server.BorderSizePixel = 0
SettingsPage_Server.Visible = false
SettingsPage_Server.Parent = Content

local SettingsCorner_Server = Instance.new("UICorner")
SettingsCorner_Server.CornerRadius = UDim.new(0, 10)
SettingsCorner_Server.Parent = SettingsPage_Server

local SettingsHeader_Server = Instance.new("Frame")
SettingsHeader_Server.Name = "Header"
SettingsHeader_Server.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_Server.BackgroundTransparency = 1
SettingsHeader_Server.Parent = SettingsPage_Server

local BackBtn_Server = Instance.new("TextButton")
BackBtn_Server.Name = "BackButton"
BackBtn_Server.Size = UDim2.new(0, 32, 0, 28)
BackBtn_Server.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_Server.BackgroundColor3 = Theme.Card
BackBtn_Server.TextColor3 = Theme.Text
BackBtn_Server.Font = Enum.Font.GothamBold
BackBtn_Server.Text = "<"
BackBtn_Server.TextSize = 14
BackBtn_Server.Parent = SettingsHeader_Server

local BackCorner_Server = Instance.new("UICorner")
BackCorner_Server.CornerRadius = UDim.new(0, 6)
BackCorner_Server.Parent = BackBtn_Server

local HeaderTitle_Server = Instance.new("TextLabel")
HeaderTitle_Server.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_Server.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_Server.BackgroundTransparency = 1
HeaderTitle_Server.Font = Enum.Font.GothamBold
HeaderTitle_Server.Text = "Server Settings"
HeaderTitle_Server.TextColor3 = Theme.Text
HeaderTitle_Server.TextSize = 14
HeaderTitle_Server.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_Server.Parent = SettingsHeader_Server

local DescLabel_Server = Instance.new("TextLabel")
DescLabel_Server.Size = UDim2.new(1, -24, 0, 36)
DescLabel_Server.Position = UDim2.new(0, 12, 0, 44)
DescLabel_Server.BackgroundTransparency = 1
DescLabel_Server.Font = Enum.Font.Gotham
DescLabel_Server.Text = 'Server utilities including Instant Rejoin, Server Hop, and Copy JobId.'
DescLabel_Server.TextColor3 = Theme.SubText
DescLabel_Server.TextSize = 11
DescLabel_Server.TextWrapped = true
DescLabel_Server.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_Server.Parent = SettingsPage_Server

local OptionsContainer_Server = Instance.new("ScrollingFrame")
OptionsContainer_Server.Name = "Options"
OptionsContainer_Server.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_Server.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_Server.BackgroundTransparency = 1
OptionsContainer_Server.ScrollBarThickness = 3
OptionsContainer_Server.Parent = SettingsPage_Server

local OptionsList_Server = Instance.new("UIListLayout")
OptionsList_Server.Padding = UDim.new(0, 8)
OptionsList_Server.Parent = OptionsContainer_Server


-- Option: Server.AutoRejoinOnKick
local OptRow_Server_AutoRejoinOnKick = Instance.new("Frame")
OptRow_Server_AutoRejoinOnKick.Name = "Row_AutoRejoinOnKick"
OptRow_Server_AutoRejoinOnKick.Size = UDim2.new(1, -8, 0, 38)
OptRow_Server_AutoRejoinOnKick.BackgroundColor3 = Theme.Card
OptRow_Server_AutoRejoinOnKick.Parent = OptionsContainer_Server

local OptCorner_Server_AutoRejoinOnKick = Instance.new("UICorner")
OptCorner_Server_AutoRejoinOnKick.CornerRadius = UDim.new(0, 6)
OptCorner_Server_AutoRejoinOnKick.Parent = OptRow_Server_AutoRejoinOnKick

local OptTitle_Server_AutoRejoinOnKick = Instance.new("TextLabel")
OptTitle_Server_AutoRejoinOnKick.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Server_AutoRejoinOnKick.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Server_AutoRejoinOnKick.BackgroundTransparency = 1
OptTitle_Server_AutoRejoinOnKick.Font = Enum.Font.Gotham
OptTitle_Server_AutoRejoinOnKick.Text = "AutoRejoinOnKick"
OptTitle_Server_AutoRejoinOnKick.TextColor3 = Theme.Text
OptTitle_Server_AutoRejoinOnKick.TextSize = 12
OptTitle_Server_AutoRejoinOnKick.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Server_AutoRejoinOnKick.Parent = OptRow_Server_AutoRejoinOnKick


local OptBtn_Server_AutoRejoinOnKick = Instance.new("TextButton")
OptBtn_Server_AutoRejoinOnKick.Size = UDim2.new(0, 40, 0, 22)
OptBtn_Server_AutoRejoinOnKick.Position = UDim2.new(1, -50, 0.5, -11)
OptBtn_Server_AutoRejoinOnKick.BackgroundColor3 = ModuleState["Server"].Settings.AutoRejoinOnKick and Theme.Accent or Theme.CardHover
OptBtn_Server_AutoRejoinOnKick.TextColor3 = Theme.Text
OptBtn_Server_AutoRejoinOnKick.Font = Enum.Font.GothamBold
OptBtn_Server_AutoRejoinOnKick.Text = ModuleState["Server"].Settings.AutoRejoinOnKick and "ON" or "OFF"
OptBtn_Server_AutoRejoinOnKick.TextSize = 10
OptBtn_Server_AutoRejoinOnKick.Parent = OptRow_Server_AutoRejoinOnKick

local OptBtnCorner_Server_AutoRejoinOnKick = Instance.new("UICorner")
OptBtnCorner_Server_AutoRejoinOnKick.CornerRadius = UDim.new(0, 4)
OptBtnCorner_Server_AutoRejoinOnKick.Parent = OptBtn_Server_AutoRejoinOnKick

OptBtn_Server_AutoRejoinOnKick.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Server"].Settings.AutoRejoinOnKick = not ModuleState["Server"].Settings.AutoRejoinOnKick
    OptBtn_Server_AutoRejoinOnKick.BackgroundColor3 = ModuleState["Server"].Settings.AutoRejoinOnKick and Theme.Accent or Theme.CardHover
    OptBtn_Server_AutoRejoinOnKick.Text = ModuleState["Server"].Settings.AutoRejoinOnKick and "ON" or "OFF"
end)


-- Module Event Connections for Server
ToggleBtn_Server.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Server"].Enabled = not ModuleState["Server"].Enabled
    ToggleBtn_Server.BackgroundColor3 = ModuleState["Server"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_Server.Text = ModuleState["Server"].Enabled and "ON" or "OFF"
    ShowToast("Server: " .. (ModuleState["Server"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_Server.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_misc.Visible = false
    SettingsPage_Server.Visible = true
end)

BackBtn_Server.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_Server.Visible = false
    CategoryScroll_misc.Visible = true
end)

ModuleCards["Server"] = Card_Server
ModuleSettingsPages["Server"] = SettingsPage_Server


-- --------------------------------------------------------------------------------
-- MODULE: Configs (MISC)
-- --------------------------------------------------------------------------------
local Card_Configs = Instance.new("Frame")
Card_Configs.Name = "ConfigsCard"
Card_Configs.Size = UDim2.new(1, -8, 0, 44)
Card_Configs.BackgroundColor3 = Theme.Card
Card_Configs.BorderSizePixel = 0
Card_Configs.Parent = CategoryScroll_misc

local Corner_Configs = Instance.new("UICorner")
Corner_Configs.CornerRadius = UDim.new(0, 8)
Corner_Configs.Parent = Card_Configs

local Stroke_Configs = Instance.new("UIStroke")
Stroke_Configs.Color = Theme.Border
Stroke_Configs.Thickness = 1
Stroke_Configs.Parent = Card_Configs

local Label_Configs = Instance.new("TextLabel")
Label_Configs.Name = "ConfigsLabel"
Label_Configs.Size = UDim2.new(0.6, 0, 1, 0)
Label_Configs.Position = UDim2.new(0, 14, 0, 0)
Label_Configs.BackgroundTransparency = 1
Label_Configs.Font = Enum.Font.GothamMedium
Label_Configs.Text = "Configs"
Label_Configs.TextColor3 = Theme.Text
Label_Configs.TextSize = 13
Label_Configs.TextXAlignment = Enum.TextXAlignment.Left
Label_Configs.Parent = Card_Configs

local ToggleBtn_Configs = Instance.new("TextButton")
ToggleBtn_Configs.Name = "ConfigsToggle"
ToggleBtn_Configs.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_Configs.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_Configs.BackgroundColor3 = Theme.CardHover
ToggleBtn_Configs.TextColor3 = Theme.Text
ToggleBtn_Configs.Font = Enum.Font.GothamBold
ToggleBtn_Configs.Text = "OFF"
ToggleBtn_Configs.TextSize = 11
ToggleBtn_Configs.Parent = Card_Configs

local ToggleCorner_Configs = Instance.new("UICorner")
ToggleCorner_Configs.CornerRadius = UDim.new(0, 6)
ToggleCorner_Configs.Parent = ToggleBtn_Configs

local GearBtn_Configs = Instance.new("TextButton")
GearBtn_Configs.Name = "ConfigsGear"
GearBtn_Configs.Size = UDim2.new(0, 28, 0, 24)
GearBtn_Configs.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_Configs.BackgroundColor3 = Theme.CardHover
GearBtn_Configs.TextColor3 = Theme.SubText
GearBtn_Configs.Font = Enum.Font.Gotham
GearBtn_Configs.Text = "⚙"
GearBtn_Configs.TextSize = 14
GearBtn_Configs.Parent = Card_Configs

local GearCorner_Configs = Instance.new("UICorner")
GearCorner_Configs.CornerRadius = UDim.new(0, 6)
GearCorner_Configs.Parent = GearBtn_Configs

-- Dedicated Settings Page for Configs
local SettingsPage_Configs = Instance.new("Frame")
SettingsPage_Configs.Name = "ConfigsSettingsPage"
SettingsPage_Configs.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_Configs.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_Configs.BackgroundColor3 = Theme.Sidebar
SettingsPage_Configs.BorderSizePixel = 0
SettingsPage_Configs.Visible = false
SettingsPage_Configs.Parent = Content

local SettingsCorner_Configs = Instance.new("UICorner")
SettingsCorner_Configs.CornerRadius = UDim.new(0, 10)
SettingsCorner_Configs.Parent = SettingsPage_Configs

local SettingsHeader_Configs = Instance.new("Frame")
SettingsHeader_Configs.Name = "Header"
SettingsHeader_Configs.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_Configs.BackgroundTransparency = 1
SettingsHeader_Configs.Parent = SettingsPage_Configs

local BackBtn_Configs = Instance.new("TextButton")
BackBtn_Configs.Name = "BackButton"
BackBtn_Configs.Size = UDim2.new(0, 32, 0, 28)
BackBtn_Configs.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_Configs.BackgroundColor3 = Theme.Card
BackBtn_Configs.TextColor3 = Theme.Text
BackBtn_Configs.Font = Enum.Font.GothamBold
BackBtn_Configs.Text = "<"
BackBtn_Configs.TextSize = 14
BackBtn_Configs.Parent = SettingsHeader_Configs

local BackCorner_Configs = Instance.new("UICorner")
BackCorner_Configs.CornerRadius = UDim.new(0, 6)
BackCorner_Configs.Parent = BackBtn_Configs

local HeaderTitle_Configs = Instance.new("TextLabel")
HeaderTitle_Configs.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_Configs.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_Configs.BackgroundTransparency = 1
HeaderTitle_Configs.Font = Enum.Font.GothamBold
HeaderTitle_Configs.Text = "Configs Settings"
HeaderTitle_Configs.TextColor3 = Theme.Text
HeaderTitle_Configs.TextSize = 14
HeaderTitle_Configs.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_Configs.Parent = SettingsHeader_Configs

local DescLabel_Configs = Instance.new("TextLabel")
DescLabel_Configs.Size = UDim2.new(1, -24, 0, 36)
DescLabel_Configs.Position = UDim2.new(0, 12, 0, 44)
DescLabel_Configs.BackgroundTransparency = 1
DescLabel_Configs.Font = Enum.Font.Gotham
DescLabel_Configs.Text = 'Persistent preset configuration manager saving settings to local executor storage.'
DescLabel_Configs.TextColor3 = Theme.SubText
DescLabel_Configs.TextSize = 11
DescLabel_Configs.TextWrapped = true
DescLabel_Configs.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_Configs.Parent = SettingsPage_Configs

local OptionsContainer_Configs = Instance.new("ScrollingFrame")
OptionsContainer_Configs.Name = "Options"
OptionsContainer_Configs.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_Configs.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_Configs.BackgroundTransparency = 1
OptionsContainer_Configs.ScrollBarThickness = 3
OptionsContainer_Configs.Parent = SettingsPage_Configs

local OptionsList_Configs = Instance.new("UIListLayout")
OptionsList_Configs.Padding = UDim.new(0, 8)
OptionsList_Configs.Parent = OptionsContainer_Configs


-- Option: Configs.AutoSave
local OptRow_Configs_AutoSave = Instance.new("Frame")
OptRow_Configs_AutoSave.Name = "Row_AutoSave"
OptRow_Configs_AutoSave.Size = UDim2.new(1, -8, 0, 38)
OptRow_Configs_AutoSave.BackgroundColor3 = Theme.Card
OptRow_Configs_AutoSave.Parent = OptionsContainer_Configs

local OptCorner_Configs_AutoSave = Instance.new("UICorner")
OptCorner_Configs_AutoSave.CornerRadius = UDim.new(0, 6)
OptCorner_Configs_AutoSave.Parent = OptRow_Configs_AutoSave

local OptTitle_Configs_AutoSave = Instance.new("TextLabel")
OptTitle_Configs_AutoSave.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Configs_AutoSave.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Configs_AutoSave.BackgroundTransparency = 1
OptTitle_Configs_AutoSave.Font = Enum.Font.Gotham
OptTitle_Configs_AutoSave.Text = "AutoSave"
OptTitle_Configs_AutoSave.TextColor3 = Theme.Text
OptTitle_Configs_AutoSave.TextSize = 12
OptTitle_Configs_AutoSave.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Configs_AutoSave.Parent = OptRow_Configs_AutoSave


local OptBtn_Configs_AutoSave = Instance.new("TextButton")
OptBtn_Configs_AutoSave.Size = UDim2.new(0, 40, 0, 22)
OptBtn_Configs_AutoSave.Position = UDim2.new(1, -50, 0.5, -11)
OptBtn_Configs_AutoSave.BackgroundColor3 = ModuleState["Configs"].Settings.AutoSave and Theme.Accent or Theme.CardHover
OptBtn_Configs_AutoSave.TextColor3 = Theme.Text
OptBtn_Configs_AutoSave.Font = Enum.Font.GothamBold
OptBtn_Configs_AutoSave.Text = ModuleState["Configs"].Settings.AutoSave and "ON" or "OFF"
OptBtn_Configs_AutoSave.TextSize = 10
OptBtn_Configs_AutoSave.Parent = OptRow_Configs_AutoSave

local OptBtnCorner_Configs_AutoSave = Instance.new("UICorner")
OptBtnCorner_Configs_AutoSave.CornerRadius = UDim.new(0, 4)
OptBtnCorner_Configs_AutoSave.Parent = OptBtn_Configs_AutoSave

OptBtn_Configs_AutoSave.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Configs"].Settings.AutoSave = not ModuleState["Configs"].Settings.AutoSave
    OptBtn_Configs_AutoSave.BackgroundColor3 = ModuleState["Configs"].Settings.AutoSave and Theme.Accent or Theme.CardHover
    OptBtn_Configs_AutoSave.Text = ModuleState["Configs"].Settings.AutoSave and "ON" or "OFF"
end)


-- Option: Configs.ConfigName
local OptRow_Configs_ConfigName = Instance.new("Frame")
OptRow_Configs_ConfigName.Name = "Row_ConfigName"
OptRow_Configs_ConfigName.Size = UDim2.new(1, -8, 0, 38)
OptRow_Configs_ConfigName.BackgroundColor3 = Theme.Card
OptRow_Configs_ConfigName.Parent = OptionsContainer_Configs

local OptCorner_Configs_ConfigName = Instance.new("UICorner")
OptCorner_Configs_ConfigName.CornerRadius = UDim.new(0, 6)
OptCorner_Configs_ConfigName.Parent = OptRow_Configs_ConfigName

local OptTitle_Configs_ConfigName = Instance.new("TextLabel")
OptTitle_Configs_ConfigName.Size = UDim2.new(0.6, 0, 1, 0)
OptTitle_Configs_ConfigName.Position = UDim2.new(0, 10, 0, 0)
OptTitle_Configs_ConfigName.BackgroundTransparency = 1
OptTitle_Configs_ConfigName.Font = Enum.Font.Gotham
OptTitle_Configs_ConfigName.Text = "ConfigName"
OptTitle_Configs_ConfigName.TextColor3 = Theme.Text
OptTitle_Configs_ConfigName.TextSize = 12
OptTitle_Configs_ConfigName.TextXAlignment = Enum.TextXAlignment.Left
OptTitle_Configs_ConfigName.Parent = OptRow_Configs_ConfigName


local OptInput_Configs_ConfigName = Instance.new("TextBox")
OptInput_Configs_ConfigName.Size = UDim2.new(0, 80, 0, 22)
OptInput_Configs_ConfigName.Position = UDim2.new(1, -90, 0.5, -11)
OptInput_Configs_ConfigName.BackgroundColor3 = Theme.CardHover
OptInput_Configs_ConfigName.TextColor3 = Theme.Accent
OptInput_Configs_ConfigName.Font = Enum.Font.Gotham
OptInput_Configs_ConfigName.Text = tostring(ModuleState["Configs"].Settings.ConfigName)
OptInput_Configs_ConfigName.TextSize = 11
OptInput_Configs_ConfigName.Parent = OptRow_Configs_ConfigName

local OptInputCorner_Configs_ConfigName = Instance.new("UICorner")
OptInputCorner_Configs_ConfigName.CornerRadius = UDim.new(0, 4)
OptInputCorner_Configs_ConfigName.Parent = OptInput_Configs_ConfigName

OptInput_Configs_ConfigName.FocusLost:Connect(function()
    ModuleState["Configs"].Settings.ConfigName = OptInput_Configs_ConfigName.Text
    ShowToast("Configs ConfigName updated")
end)


-- Module Event Connections for Configs
ToggleBtn_Configs.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Configs"].Enabled = not ModuleState["Configs"].Enabled
    ToggleBtn_Configs.BackgroundColor3 = ModuleState["Configs"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_Configs.Text = ModuleState["Configs"].Enabled and "ON" or "OFF"
    ShowToast("Configs: " .. (ModuleState["Configs"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_Configs.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_misc.Visible = false
    SettingsPage_Configs.Visible = true
end)

BackBtn_Configs.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_Configs.Visible = false
    CategoryScroll_misc.Visible = true
end)

ModuleCards["Configs"] = Card_Configs
ModuleSettingsPages["Configs"] = SettingsPage_Configs


-- --------------------------------------------------------------------------------
-- MODULE: Panic (MISC)
-- --------------------------------------------------------------------------------
local Card_Panic = Instance.new("Frame")
Card_Panic.Name = "PanicCard"
Card_Panic.Size = UDim2.new(1, -8, 0, 44)
Card_Panic.BackgroundColor3 = Theme.Card
Card_Panic.BorderSizePixel = 0
Card_Panic.Parent = CategoryScroll_misc

local Corner_Panic = Instance.new("UICorner")
Corner_Panic.CornerRadius = UDim.new(0, 8)
Corner_Panic.Parent = Card_Panic

local Stroke_Panic = Instance.new("UIStroke")
Stroke_Panic.Color = Theme.Border
Stroke_Panic.Thickness = 1
Stroke_Panic.Parent = Card_Panic

local Label_Panic = Instance.new("TextLabel")
Label_Panic.Name = "PanicLabel"
Label_Panic.Size = UDim2.new(0.6, 0, 1, 0)
Label_Panic.Position = UDim2.new(0, 14, 0, 0)
Label_Panic.BackgroundTransparency = 1
Label_Panic.Font = Enum.Font.GothamMedium
Label_Panic.Text = "Panic"
Label_Panic.TextColor3 = Theme.Text
Label_Panic.TextSize = 13
Label_Panic.TextXAlignment = Enum.TextXAlignment.Left
Label_Panic.Parent = Card_Panic

local ToggleBtn_Panic = Instance.new("TextButton")
ToggleBtn_Panic.Name = "PanicToggle"
ToggleBtn_Panic.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_Panic.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_Panic.BackgroundColor3 = Theme.CardHover
ToggleBtn_Panic.TextColor3 = Theme.Text
ToggleBtn_Panic.Font = Enum.Font.GothamBold
ToggleBtn_Panic.Text = "OFF"
ToggleBtn_Panic.TextSize = 11
ToggleBtn_Panic.Parent = Card_Panic

local ToggleCorner_Panic = Instance.new("UICorner")
ToggleCorner_Panic.CornerRadius = UDim.new(0, 6)
ToggleCorner_Panic.Parent = ToggleBtn_Panic

local GearBtn_Panic = Instance.new("TextButton")
GearBtn_Panic.Name = "PanicGear"
GearBtn_Panic.Size = UDim2.new(0, 28, 0, 24)
GearBtn_Panic.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_Panic.BackgroundColor3 = Theme.CardHover
GearBtn_Panic.TextColor3 = Theme.SubText
GearBtn_Panic.Font = Enum.Font.Gotham
GearBtn_Panic.Text = "⚙"
GearBtn_Panic.TextSize = 14
GearBtn_Panic.Parent = Card_Panic

local GearCorner_Panic = Instance.new("UICorner")
GearCorner_Panic.CornerRadius = UDim.new(0, 6)
GearCorner_Panic.Parent = GearBtn_Panic

-- Dedicated Settings Page for Panic
local SettingsPage_Panic = Instance.new("Frame")
SettingsPage_Panic.Name = "PanicSettingsPage"
SettingsPage_Panic.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_Panic.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_Panic.BackgroundColor3 = Theme.Sidebar
SettingsPage_Panic.BorderSizePixel = 0
SettingsPage_Panic.Visible = false
SettingsPage_Panic.Parent = Content

local SettingsCorner_Panic = Instance.new("UICorner")
SettingsCorner_Panic.CornerRadius = UDim.new(0, 10)
SettingsCorner_Panic.Parent = SettingsPage_Panic

local SettingsHeader_Panic = Instance.new("Frame")
SettingsHeader_Panic.Name = "Header"
SettingsHeader_Panic.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_Panic.BackgroundTransparency = 1
SettingsHeader_Panic.Parent = SettingsPage_Panic

local BackBtn_Panic = Instance.new("TextButton")
BackBtn_Panic.Name = "BackButton"
BackBtn_Panic.Size = UDim2.new(0, 32, 0, 28)
BackBtn_Panic.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_Panic.BackgroundColor3 = Theme.Card
BackBtn_Panic.TextColor3 = Theme.Text
BackBtn_Panic.Font = Enum.Font.GothamBold
BackBtn_Panic.Text = "<"
BackBtn_Panic.TextSize = 14
BackBtn_Panic.Parent = SettingsHeader_Panic

local BackCorner_Panic = Instance.new("UICorner")
BackCorner_Panic.CornerRadius = UDim.new(0, 6)
BackCorner_Panic.Parent = BackBtn_Panic

local HeaderTitle_Panic = Instance.new("TextLabel")
HeaderTitle_Panic.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_Panic.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_Panic.BackgroundTransparency = 1
HeaderTitle_Panic.Font = Enum.Font.GothamBold
HeaderTitle_Panic.Text = "Panic Settings"
HeaderTitle_Panic.TextColor3 = Theme.Text
HeaderTitle_Panic.TextSize = 14
HeaderTitle_Panic.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_Panic.Parent = SettingsHeader_Panic

local DescLabel_Panic = Instance.new("TextLabel")
DescLabel_Panic.Size = UDim2.new(1, -24, 0, 36)
DescLabel_Panic.Position = UDim2.new(0, 12, 0, 44)
DescLabel_Panic.BackgroundTransparency = 1
DescLabel_Panic.Font = Enum.Font.Gotham
DescLabel_Panic.Text = 'Emergency master switch that immediately turns off all 33 active modules.'
DescLabel_Panic.TextColor3 = Theme.SubText
DescLabel_Panic.TextSize = 11
DescLabel_Panic.TextWrapped = true
DescLabel_Panic.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_Panic.Parent = SettingsPage_Panic

local OptionsContainer_Panic = Instance.new("ScrollingFrame")
OptionsContainer_Panic.Name = "Options"
OptionsContainer_Panic.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_Panic.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_Panic.BackgroundTransparency = 1
OptionsContainer_Panic.ScrollBarThickness = 3
OptionsContainer_Panic.Parent = SettingsPage_Panic

local OptionsList_Panic = Instance.new("UIListLayout")
OptionsList_Panic.Padding = UDim.new(0, 8)
OptionsList_Panic.Parent = OptionsContainer_Panic


-- Module Event Connections for Panic
ToggleBtn_Panic.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Panic"].Enabled = not ModuleState["Panic"].Enabled
    ToggleBtn_Panic.BackgroundColor3 = ModuleState["Panic"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_Panic.Text = ModuleState["Panic"].Enabled and "ON" or "OFF"
    ShowToast("Panic: " .. (ModuleState["Panic"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_Panic.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_misc.Visible = false
    SettingsPage_Panic.Visible = true
end)

BackBtn_Panic.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_Panic.Visible = false
    CategoryScroll_misc.Visible = true
end)

ModuleCards["Panic"] = Card_Panic
ModuleSettingsPages["Panic"] = SettingsPage_Panic


-- --------------------------------------------------------------------------------
-- MODULE: Unload (MISC)
-- --------------------------------------------------------------------------------
local Card_Unload = Instance.new("Frame")
Card_Unload.Name = "UnloadCard"
Card_Unload.Size = UDim2.new(1, -8, 0, 44)
Card_Unload.BackgroundColor3 = Theme.Card
Card_Unload.BorderSizePixel = 0
Card_Unload.Parent = CategoryScroll_misc

local Corner_Unload = Instance.new("UICorner")
Corner_Unload.CornerRadius = UDim.new(0, 8)
Corner_Unload.Parent = Card_Unload

local Stroke_Unload = Instance.new("UIStroke")
Stroke_Unload.Color = Theme.Border
Stroke_Unload.Thickness = 1
Stroke_Unload.Parent = Card_Unload

local Label_Unload = Instance.new("TextLabel")
Label_Unload.Name = "UnloadLabel"
Label_Unload.Size = UDim2.new(0.6, 0, 1, 0)
Label_Unload.Position = UDim2.new(0, 14, 0, 0)
Label_Unload.BackgroundTransparency = 1
Label_Unload.Font = Enum.Font.GothamMedium
Label_Unload.Text = "Unload"
Label_Unload.TextColor3 = Theme.Text
Label_Unload.TextSize = 13
Label_Unload.TextXAlignment = Enum.TextXAlignment.Left
Label_Unload.Parent = Card_Unload

local ToggleBtn_Unload = Instance.new("TextButton")
ToggleBtn_Unload.Name = "UnloadToggle"
ToggleBtn_Unload.Size = UDim2.new(0, 44, 0, 24)
ToggleBtn_Unload.Position = UDim2.new(1, -86, 0.5, -12)
ToggleBtn_Unload.BackgroundColor3 = Theme.CardHover
ToggleBtn_Unload.TextColor3 = Theme.Text
ToggleBtn_Unload.Font = Enum.Font.GothamBold
ToggleBtn_Unload.Text = "OFF"
ToggleBtn_Unload.TextSize = 11
ToggleBtn_Unload.Parent = Card_Unload

local ToggleCorner_Unload = Instance.new("UICorner")
ToggleCorner_Unload.CornerRadius = UDim.new(0, 6)
ToggleCorner_Unload.Parent = ToggleBtn_Unload

local GearBtn_Unload = Instance.new("TextButton")
GearBtn_Unload.Name = "UnloadGear"
GearBtn_Unload.Size = UDim2.new(0, 28, 0, 24)
GearBtn_Unload.Position = UDim2.new(1, -36, 0.5, -12)
GearBtn_Unload.BackgroundColor3 = Theme.CardHover
GearBtn_Unload.TextColor3 = Theme.SubText
GearBtn_Unload.Font = Enum.Font.Gotham
GearBtn_Unload.Text = "⚙"
GearBtn_Unload.TextSize = 14
GearBtn_Unload.Parent = Card_Unload

local GearCorner_Unload = Instance.new("UICorner")
GearCorner_Unload.CornerRadius = UDim.new(0, 6)
GearCorner_Unload.Parent = GearBtn_Unload

-- Dedicated Settings Page for Unload
local SettingsPage_Unload = Instance.new("Frame")
SettingsPage_Unload.Name = "UnloadSettingsPage"
SettingsPage_Unload.Size = UDim2.new(1, -16, 1, -16)
SettingsPage_Unload.Position = UDim2.new(0, 8, 0, 8)
SettingsPage_Unload.BackgroundColor3 = Theme.Sidebar
SettingsPage_Unload.BorderSizePixel = 0
SettingsPage_Unload.Visible = false
SettingsPage_Unload.Parent = Content

local SettingsCorner_Unload = Instance.new("UICorner")
SettingsCorner_Unload.CornerRadius = UDim.new(0, 10)
SettingsCorner_Unload.Parent = SettingsPage_Unload

local SettingsHeader_Unload = Instance.new("Frame")
SettingsHeader_Unload.Name = "Header"
SettingsHeader_Unload.Size = UDim2.new(1, 0, 0, 40)
SettingsHeader_Unload.BackgroundTransparency = 1
SettingsHeader_Unload.Parent = SettingsPage_Unload

local BackBtn_Unload = Instance.new("TextButton")
BackBtn_Unload.Name = "BackButton"
BackBtn_Unload.Size = UDim2.new(0, 32, 0, 28)
BackBtn_Unload.Position = UDim2.new(0, 8, 0.5, -14)
BackBtn_Unload.BackgroundColor3 = Theme.Card
BackBtn_Unload.TextColor3 = Theme.Text
BackBtn_Unload.Font = Enum.Font.GothamBold
BackBtn_Unload.Text = "<"
BackBtn_Unload.TextSize = 14
BackBtn_Unload.Parent = SettingsHeader_Unload

local BackCorner_Unload = Instance.new("UICorner")
BackCorner_Unload.CornerRadius = UDim.new(0, 6)
BackCorner_Unload.Parent = BackBtn_Unload

local HeaderTitle_Unload = Instance.new("TextLabel")
HeaderTitle_Unload.Size = UDim2.new(0.7, 0, 1, 0)
HeaderTitle_Unload.Position = UDim2.new(0, 48, 0, 0)
HeaderTitle_Unload.BackgroundTransparency = 1
HeaderTitle_Unload.Font = Enum.Font.GothamBold
HeaderTitle_Unload.Text = "Unload Settings"
HeaderTitle_Unload.TextColor3 = Theme.Text
HeaderTitle_Unload.TextSize = 14
HeaderTitle_Unload.TextXAlignment = Enum.TextXAlignment.Left
HeaderTitle_Unload.Parent = SettingsHeader_Unload

local DescLabel_Unload = Instance.new("TextLabel")
DescLabel_Unload.Size = UDim2.new(1, -24, 0, 36)
DescLabel_Unload.Position = UDim2.new(0, 12, 0, 44)
DescLabel_Unload.BackgroundTransparency = 1
DescLabel_Unload.Font = Enum.Font.Gotham
DescLabel_Unload.Text = 'Graceful script cleanup, unbinding from RenderStep, and destroying GUI.'
DescLabel_Unload.TextColor3 = Theme.SubText
DescLabel_Unload.TextSize = 11
DescLabel_Unload.TextWrapped = true
DescLabel_Unload.TextXAlignment = Enum.TextXAlignment.Left
DescLabel_Unload.Parent = SettingsPage_Unload

local OptionsContainer_Unload = Instance.new("ScrollingFrame")
OptionsContainer_Unload.Name = "Options"
OptionsContainer_Unload.Size = UDim2.new(1, -16, 1, -90)
OptionsContainer_Unload.Position = UDim2.new(0, 8, 0, 84)
OptionsContainer_Unload.BackgroundTransparency = 1
OptionsContainer_Unload.ScrollBarThickness = 3
OptionsContainer_Unload.Parent = SettingsPage_Unload

local OptionsList_Unload = Instance.new("UIListLayout")
OptionsList_Unload.Padding = UDim.new(0, 8)
OptionsList_Unload.Parent = OptionsContainer_Unload


-- Module Event Connections for Unload
ToggleBtn_Unload.MouseButton1Click:Connect(function()
    PlayClickSound()
    ModuleState["Unload"].Enabled = not ModuleState["Unload"].Enabled
    ToggleBtn_Unload.BackgroundColor3 = ModuleState["Unload"].Enabled and Theme.Accent or Theme.CardHover
    ToggleBtn_Unload.Text = ModuleState["Unload"].Enabled and "ON" or "OFF"
    ShowToast("Unload: " .. (ModuleState["Unload"].Enabled and "ENABLED" or "DISABLED"))
end)

GearBtn_Unload.MouseButton1Click:Connect(function()
    PlayClickSound()
    CategoryScroll_misc.Visible = false
    SettingsPage_Unload.Visible = true
end)

BackBtn_Unload.MouseButton1Click:Connect(function()
    PlayClickSound()
    SettingsPage_Unload.Visible = false
    CategoryScroll_misc.Visible = true
end)

ModuleCards["Unload"] = Card_Unload
ModuleSettingsPages["Unload"] = SettingsPage_Unload


-- ================================================================================
-- REAL-TIME STATS HUD OVERLAY
-- ================================================================================
local StatsHud = Instance.new("Frame")
StatsHud.Name = "StatsHUD"
StatsHud.Size = UDim2.new(0, 200, 0, 160)
StatsHud.Position = UDim2.new(1, -210, 0, 20)
StatsHud.BackgroundColor3 = Theme.Background
StatsHud.BackgroundTransparency = 0.2
StatsHud.BorderSizePixel = 0
StatsHud.Visible = true
StatsHud.Parent = ScreenGui

local HudCorner = Instance.new("UICorner")
HudCorner.CornerRadius = UDim.new(0, 8)
HudCorner.Parent = StatsHud

local HudTitle = Instance.new("TextLabel")
HudTitle.Size = UDim2.new(1, 0, 0, 24)
HudTitle.BackgroundTransparency = 1
HudTitle.Font = Enum.Font.GothamBold
HudTitle.Text = "   STATS"
HudTitle.TextColor3 = Theme.Accent
HudTitle.TextSize = 12
HudTitle.TextXAlignment = Enum.TextXAlignment.Left
HudTitle.Parent = StatsHud

local StatLabels = {}
local statKeys = { "fps", "ping", "jump", "airjump", "head", "chance", "fling", "target" }
for idx, key in ipairs(statKeys) do
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -16, 0, 15)
    row.Position = UDim2.new(0, 8, 0, 24 + (idx - 1) * 16)
    row.BackgroundTransparency = 1
    row.Parent = StatsHud

    local nameLbl = Instance.new("TextLabel")
    nameLbl.Size = UDim2.new(0.5, 0, 1, 0)
    nameLbl.BackgroundTransparency = 1
    nameLbl.Font = Enum.Font.Gotham
    nameLbl.Text = key
    nameLbl.TextColor3 = Theme.SubText
    nameLbl.TextSize = 11
    nameLbl.TextXAlignment = Enum.TextXAlignment.Left
    nameLbl.Parent = row

    local valLbl = Instance.new("TextLabel")
    valLbl.Size = UDim2.new(0.5, 0, 1, 0)
    valLbl.Position = UDim2.new(0.5, 0, 0, 0)
    valLbl.BackgroundTransparency = 1
    valLbl.Font = Enum.Font.GothamBold
    valLbl.Text = "-"
    valLbl.TextColor3 = Theme.Text
    valLbl.TextSize = 11
    valLbl.TextXAlignment = Enum.TextXAlignment.Right
    valLbl.Parent = row

    StatLabels[key] = valLbl
end

-- ================================================================================
-- CORE RENDERSTEP ENGINE TICK ("ssz_hb")
-- ================================================================================
local TargetPlayerRef = nil
local function OnRenderStep(dt)
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end

    -- Update FPS and Ping
    local fps = math.floor(1 / math.max(dt, 0.001))
    if StatLabels["fps"] then StatLabels["fps"].Text = tostring(fps) end
    if StatLabels["ping"] then
        pcall(function()
            local p = math.floor(StatsService.Network.ServerStatsItem["Data Ping"]:GetValueString():match("%d+") or 50)
            StatLabels["ping"].Text = tostring(p) .. "ms"
        end)
    end
    if StatLabels["jump"] then StatLabels["jump"].Text = tostring(math.floor(hum.JumpPower or 50)) end
    if StatLabels["airjump"] then StatLabels["airjump"].Text = (hum:GetState() == Enum.HumanoidStateType.Freefall) and "true" or "false" end
    if StatLabels["fling"] then StatLabels["fling"].Text = ModuleState["Fling"].Enabled and "active" or "idle" end

    -- 1. Follow Logic
    if ModuleState["Follow"].Enabled then
        local target = TargetPlayerRef
        if not target or not target.Character or not target.Character:FindFirstChild("HumanoidRootPart") then
            local minDist = math.huge
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    if not (ModuleState["TeamCheck"].Enabled and p.Team and p.Team == LocalPlayer.Team) then
                        local d = (hrp.Position - p.Character.HumanoidRootPart.Position).Magnitude
                        if d < minDist then
                            minDist = d
                            target = p
                        end
                    end
                end
            end
            TargetPlayerRef = target
        end

        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
            local tHrp = target.Character.HumanoidRootPart
            local dist = (hrp.Position - tHrp.Position).Magnitude
            if dist > ModuleState["Follow"].Settings.Distance then
                hum:MoveTo(tHrp.Position)
                if ModuleState["Follow"].Settings.JumpOver and (tHrp.Position.Y - hrp.Position.Y) > 2.5 then
                    hum.Jump = true
                end
            end
            if StatLabels["target"] then StatLabels["target"].Text = target.DisplayName end
        else
            if StatLabels["target"] then StatLabels["target"].Text = "none" end
        end
    end

    -- 2. Speed Logic
    if ModuleState["Speed"].Enabled then
        hum.WalkSpeed = ModuleState["Speed"].Settings.Value
    end

    -- 3. Step Logic
    if ModuleState["Step"].Enabled then
        hum.MaxSlopeAngle = ModuleState["Step"].Settings.SlopeAngle
    end

    -- 4. WallHop Logic
    if ModuleState["WallHop"].Enabled and hum:GetState() == Enum.HumanoidStateType.Freefall then
        local ray = Ray.new(hrp.Position, hrp.CFrame.LookVector * ModuleState["WallHop"].Settings.DetectionRange)
        local hit = workspace:FindPartOnRayWithIgnoreList(ray, { char })
        if hit then
            hrp.Velocity = Vector3.new(hrp.Velocity.X, ModuleState["WallHop"].Settings.Boost, hrp.Velocity.Z)
        end
    end

    -- 5. LedgeBounce Logic
    if ModuleState["LedgeBounce"].Enabled then
        local downRay = Ray.new(hrp.Position + hrp.CFrame.LookVector * 1.5, Vector3.new(0, -3.5, 0))
        local hitEdge = workspace:FindPartOnRayWithIgnoreList(downRay, { char })
        if not hitEdge and hum:GetState() == Enum.HumanoidStateType.Freefall then
            hrp.Velocity = Vector3.new(hrp.Velocity.X, ModuleState["LedgeBounce"].Settings.Force, hrp.Velocity.Z)
        end
    end

    -- 6. TrussJump Logic
    if ModuleState["TrussJump"].Enabled and hum:GetState() == Enum.HumanoidStateType.Climbing then
        hum.JumpPower = 50 * ModuleState["TrussJump"].Settings.Multiplier
    end

    -- 7. HeadTapper Logic
    if ModuleState["HeadTapper"].Enabled then
        local ray = Ray.new(hrp.Position, Vector3.new(0, -3.5, 0))
        local hitPart = workspace:FindPartOnRayWithIgnoreList(ray, { char })
        if hitPart and hitPart.Name == "Head" then
            hrp.Velocity = Vector3.new(hrp.Velocity.X, ModuleState["HeadTapper"].Settings.BouncePower, hrp.Velocity.Z)
        end
    end

    -- 8. HitboxExpander Logic
    if ModuleState["HitboxExpander"].Enabled then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local head = p.Character:FindFirstChild("Head")
                if head then
                    head.Size = Vector3.new(ModuleState["HitboxExpander"].Settings.Size, ModuleState["HitboxExpander"].Settings.Size, ModuleState["HitboxExpander"].Settings.Size)
                    head.Transparency = ModuleState["HitboxExpander"].Settings.Transparency
                    head.CanCollide = false
                end
            end
        end
    end

    -- 9. SpotESP (Highlight) Logic
    if ModuleState["SpotESP"].Enabled then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local hl = p.Character:FindFirstChild("SSalguzESP")
                if not hl then
                    hl = Instance.new("Highlight")
                    hl.Name = "SSalguzESP"
                    hl.FillColor = Color3.fromRGB(120, 0, 255)
                    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                    hl.FillTransparency = ModuleState["SpotESP"].Settings.FillTransparency
                    hl.OutlineTransparency = ModuleState["SpotESP"].Settings.OutlineTransparency
                    hl.Parent = p.Character
                end
            end
        end
    else
        for _, p in ipairs(Players:GetPlayers()) do
            if p.Character and p.Character:FindFirstChild("SSalguzESP") then
                p.Character.SSalguzESP:Destroy()
            end
        end
    end

    -- 10. Fling Logic
    if ModuleState["Fling"].Enabled then
        hrp.RotVelocity = Vector3.new(0, ModuleState["Fling"].Settings.Power, 0)
    end

    -- 11. FakeHeadless Logic
    if ModuleState["FakeHeadless"].Enabled then
        local head = char:FindFirstChild("Head")
        if head then
            head.Transparency = 1
            for _, d in ipairs(head:GetChildren()) do
                if d:IsA("Decal") then d.Transparency = 1 end
            end
        end
    end

    -- 12. Headfire Logic
    if ModuleState["Headfire"].Enabled then
        local head = char:FindFirstChild("Head")
        if head and not head:FindFirstChild("SSalguzHeadFire") then
            local f = Instance.new("Fire")
            f.Name = "SSalguzHeadFire"
            f.Size = 4
            f.Heat = 5
            f.Parent = head
        end
    else
        local head = char:FindFirstChild("Head")
        if head and head:FindFirstChild("SSalguzHeadFire") then
            head.SSalguzHeadFire:Destroy()
        end
    end

    -- 13. Camera Logic
    if ModuleState["Camera"].Enabled then
        Camera.FieldOfView = ModuleState["Camera"].Settings.FOV
        LocalPlayer.CameraMaxZoomDistance = ModuleState["Camera"].Settings.MaxZoom
    end
end

RunService:BindToRenderStep("ssz_hb", Enum.RenderPriority.Camera.Value, OnRenderStep)

-- ================================================================================
-- GLOBAL API EXPORT (_G.SSALGUZ)
-- ================================================================================
local SSalguzAPI = {
    version = "1.9.1",
    created = os.clock(),
    hb = os.clock(),

    toggle = function(modName)
        local mod = ModuleState[modName]
        if mod then
            mod.Enabled = not mod.Enabled
            ShowToast(modName .. ": " .. (mod.Enabled and "ENABLED" or "DISABLED"))
            return mod.Enabled
        end
        return false
    end,

    toast = function(msg, dur)
        ShowToast(msg, dur)
    end,

    unload = function()
        pcall(function() RunService:UnbindFromRenderStep("ssz_hb") end)
        pcall(function() ScreenGui:Destroy() end)
        pcall(function() Blur:Destroy() end)
        _G.SSALGUZ = nil
        print("[sSalguz] Unloaded successfully.")
    end
}

_G.SSALGUZ = SSalguzAPI

print("[ssalguz] ready")
print("[sSalguz] v1.9.1 | 33 mods | 33 rows | mobile=" .. tostring(UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled))

return SSalguzAPI
