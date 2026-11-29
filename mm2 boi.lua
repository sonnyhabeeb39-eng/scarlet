
-- yh bro we don't vibecode u fucking skid

local function getExecutorName()
    if identifyexecutor then
        local name = identifyexecutor():lower()
        if name:find("xeno")   then return "Xeno"   end
        if name:find("solara") then return "Solara" end
    end
    local ok = pcall(function() return xenoVersion or xeno_version end)
    if ok and (xenoVersion or xeno_version) then return "Xeno" end
    local ok2 = pcall(function() return solaraVersion or SOLARA_LOADED end)
    if ok2 and (solaraVersion or SOLARA_LOADED) then return "Solara" end
    return "Safe"
end

local execName = getExecutorName()
if execName == "Xeno" or execName == "Solara" then
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title    = "Scarlet Softworks — Unsupported Executor";
            Text     = "We detected Xeno or Solara. Do not use Xeno and Solara they both are rats. It's confirmed by Microsoft.";
            Duration = 10;
        })
    end)
    task.wait(3)
    game:GetService("Players").LocalPlayer:Kick("We detected Xeno or Solara. Do not use Xeno and Solara they both are rats. It's confirmed by Microsoft.")
    return
end


local MM2_PLACE_ID = 142823291
if game.PlaceId ~= MM2_PLACE_ID then
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title    = "Scarlet Softworks";
        Text     = "Wrong game! Join Murder Mystery 2 first.";
        Duration = 5;
    })
    return
end

local repo = "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/"

local function safeLoad(url)
    local httpOk, raw = pcall(function() return game:HttpGet(url) end)
    if not httpOk or not raw or raw == "" then
        warn("[Scarlet] HttpGet failed: " .. tostring(url))
        return nil
    end
    local fn, err = loadstring(raw)
    if not fn then
        warn("[Scarlet] loadstring failed: " .. tostring(err))
        return nil
    end
    local runOk, result = pcall(fn)
    if not runOk then
        warn("[Scarlet] Chunk error: " .. tostring(result))
        return nil
    end
    return result
end

local ObsidianLib  = safeLoad(repo .. "Library.lua")
local ThemeManager = safeLoad(repo .. "addons/ThemeManager.lua")
local SaveManager  = safeLoad(repo .. "addons/SaveManager.lua")

if not ObsidianLib then
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title    = "Scarlet Softworks";
            Text     = "Obsidian failed to load. Enable HTTP in executor settings.";
            Duration = 8;
        })
    end)
    return
end

local Options  = ObsidianLib.Options
local Toggles  = ObsidianLib.Toggles
getgenv().Options = Options
getgenv().Toggles = Toggles

local Players           = game:GetService("Players")
local RunService        = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService        = game:GetService("HttpService")
local UserInputService   = game:GetService("UserInputService")
local TeleportService    = game:GetService("TeleportService")
local VirtualUser        = game:GetService("VirtualUser")
local TweenService       = game:GetService("TweenService")
local TextChatService    = game:GetService("TextChatService")
local Workspace          = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local Character   = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local RootPart    = Character:WaitForChild("HumanoidRootPart")
local Humanoid    = Character:WaitForChild("Humanoid")
local Camera      = Workspace.CurrentCamera

local Config = {
    Discord = {
        Invite = "https://discord.gg/V59nny6FGe",
        Code = "V59nny6FGe",
    },
    Window = {
        ToggleKey = Enum.KeyCode.RightShift,
    },
    ESP = {
        Colors = {
            Murderer    = Color3.fromRGB(255, 0, 0),
            Sheriff     = Color3.fromRGB(0, 100, 255),
            Innocent    = Color3.fromRGB(0, 220, 80),
            CoinFill    = Color3.fromRGB(255, 200, 0),
            CoinOutline = Color3.fromRGB(255, 215, 0),
            Trap        = Color3.fromRGB(255, 80, 0),
            DroppedGun  = Color3.fromRGB(255, 255, 0),
        },
        Defaults = {
            Murderer  = false,
            Sheriff   = false,
            Innocent  = false,
            Self      = false,
            Coin      = false,
            Nametags  = false,
            TrapESP   = false,
            GunDropESP = false,
        },
    },
    Combat = {
        AimbotDefault      = false,
        KillAura           = false,
        KillAuraRange      = 15,
        SilentAim          = false,
        FOVRadius          = 120,
        ShowFOV            = false,
        ShootOffset        = 2.8,
        OffsetPingMult     = 1.0,
        AutoShoot          = false,
        AutoKnifeThrow     = false,
    },
    Movement = {
        WalkSpeed     = { Default = 16, Min = 16,  Max = 250 },
        JumpPower     = { Default = 50, Min = 50,  Max = 400 },
        FlySpeed      = { Default = 50, Min = 10,  Max = 300 },
        NoclipDefault = false,
        FlyDefault    = false,
    },
    Farm = {
        MaxDist    = 1000,
        Speed      = 23,
        ResetDelay = 5.0,
        RoundDelay = 1.5,
        Default    = false,
    },
    Misc = {
        InfiniteStamina            = false,
        AntiAFK                    = true,
        AntiLag                    = false,
        AntiFling                  = false,
        AntiFlingVelocityThreshold = 350,
        AntiFlingAngularClamp      = 8,
        CoinMagnetDefault          = false,
        ShowFPS                    = false,
        RoundTimer                 = false,
        AutoGetDroppedGun          = false,
    },
    WeaponSpoof = {
        Min     = 1,
        Max     = 5,
        Default = false,
    },
}

local State = {
    ESP             = false,
    CoinESP         = false,
    Noclip          = false,
    Fly             = false,
    Connections     = {},
    CoinHL          = {},
    TrapHL          = {},
    GunDropHL       = {},
    WalkSpeed       = Config.Movement.WalkSpeed.Default,
    FlySpeed        = Config.Movement.FlySpeed.Default,
    ShootOffset     = Config.Combat.ShootOffset,
    OffsetPingMult  = Config.Combat.OffsetPingMult,
}

local DiscordInvite = Config.Discord.Invite
local PlayerData    = {}

pcall(function()
    local Event = ReplicatedStorage.Remotes.Gameplay.PlayerDataChanged
    Event.OnClientEvent:Connect(function(data)
        PlayerData = data
    end)
end)

local function pollRoles()
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local extras  = remotes and remotes:FindFirstChild("Extras")
    local remote  = extras  and extras:FindFirstChild("GetPlayerData")
    if not remote then return end
    local ok, data = pcall(function() return remote:InvokeServer() end)
    if ok and type(data) == "table" then
        for name, entry in pairs(data) do
            if not PlayerData[name] then PlayerData[name] = entry end
        end
    end
end

task.delay(3, pollRoles)

pcall(function()
    local roundStarted = ReplicatedStorage.Remotes.Gameplay:FindFirstChild("RoundStarted")
    if roundStarted then
        roundStarted.OnClientEvent:Connect(function()
            task.delay(1.5, pollRoles)
        end)
    end
end)

local function getPlayerRole(player)
    local data = PlayerData[player.Name]
    if data and data.Role then return data.Role end

    local function scanTools(container)
        if not container then return nil end
        for _, tool in ipairs(container:GetChildren()) do
            if tool:IsA("Tool") then
                local n = tool.Name:lower()
                if n:find("knife") or n:find("murderer") then return "Murderer" end
                if n:find("gun") or n:find("revolver") or n:find("sheriff") then return "Sheriff" end
            end
        end
        return nil
    end

    local fromBP = scanTools(player:FindFirstChild("Backpack"))
    if fromBP then return fromBP end

    if player.Character then
        local equipped = player.Character:FindFirstChildOfClass("Tool")
        if equipped then
            local n = equipped.Name:lower()
            if n:find("knife") or n:find("murderer") then return "Murderer" end
            if n:find("gun") or n:find("revolver") or n:find("sheriff") then return "Sheriff" end
        end
    end

    return "Innocent"
end

local function findMurderer()
    for name, data in pairs(PlayerData) do
        if data.Role == "Murderer" then
            local p = Players:FindFirstChild(name)
            if p then return p end
        end
    end
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Backpack and p.Backpack:FindFirstChild("Knife") then return p end
        if p.Character and p.Character:FindFirstChild("Knife") then return p end
    end
    return nil
end

local function findSheriff()
    for name, data in pairs(PlayerData) do
        if data.Role == "Sheriff" then
            local p = Players:FindFirstChild(name)
            if p then return p end
        end
    end
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Backpack and p.Backpack:FindFirstChild("Gun") then return p end
        if p.Character and p.Character:FindFirstChild("Gun") then return p end
    end
    return nil
end

local function findNearestPlayer()
    local nearest, shortest = nil, math.huge
    for _, p in ipairs(Players:GetPlayers()) do
        if p == LocalPlayer or not p.Character then continue end
        local their = p.Character:FindFirstChild("HumanoidRootPart")
        if not their then continue end
        local dist = (RootPart.Position - their.Position).Magnitude
        if dist < shortest then
            shortest = dist
            nearest  = p
        end
    end
    return nearest
end

local function getMap()
    return Workspace:FindFirstChild("Map") or Workspace:FindFirstChild("Lobby")
end

local function getPredictedPosition(targetPlayer)
    local char = targetPlayer.Character
    if not char then return Vector3.zero end
    local hrp = char:FindFirstChild("UpperTorso") or char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return Vector3.zero end

    local vel       = hrp.AssemblyLinearVelocity
    local moveDir   = hum.MoveDirection
    local offset    = State.ShootOffset
    local pingMult  = State.OffsetPingMult
    local predicted = hrp.Position
        + (vel * Vector3.new(0.75, 0.5, 0.75)) * (offset / 15)
        + moveDir * offset
    predicted = predicted * (((LocalPlayer:GetNetworkPing() * 1000) * ((pingMult - 1) * 0.01)) + 1)
    return predicted
end

local playerHighlights = {}
local playerColors     = {}

local function createESP(player, color)
    if not player.Character then return end
    if playerColors[player] == color then return end
    if playerHighlights[player] then
        playerHighlights[player]:Destroy()
        playerHighlights[player] = nil
    end
    local h = Instance.new("Highlight")
    h.Name                = "SSESP"
    h.FillTransparency    = 1
    h.OutlineColor        = color
    h.OutlineTransparency = 0
    h.Adornee             = player.Character
    h.Parent              = player.Character
    h.Enabled             = true
    playerHighlights[player] = h
    playerColors[player]     = color
end

local function removeESP(player)
    if playerHighlights[player] then
        playerHighlights[player]:Destroy()
        playerHighlights[player] = nil
        playerColors[player]     = nil
    end
end

local function cleanupESP()
    for player in pairs(playerHighlights) do removeESP(player) end
end

Players.PlayerRemoving:Connect(removeESP)

Players.PlayerAdded:Connect(function(player)
    player.CharacterRemoving:Connect(function() removeESP(player) end)
end)

local ASMR = {}
do
    local SoundService = game:GetService("SoundService")
    local asmrFolder   = Instance.new("Folder")
    asmrFolder.Name    = "ScarletASMR"
    asmrFolder.Parent  = SoundService

    local IDs = {
        toggle_on  = "rbxassetid://72826565018765",
        toggle_off = "rbxassetid://72826565018765",
        slider     = "rbxassetid://72826565018765",
        tab        = "rbxassetid://123901231782675",
        button     = "rbxassetid://72826565018765",
    }

    local pitchOverrides = {
        toggle_off = 0.85,
    }

    local pool = {}
    for name, id in pairs(IDs) do
        local s = Instance.new("Sound")
        s.Name          = name
        s.SoundId       = id
        s.Volume        = 0.35
        s.PlaybackSpeed = pitchOverrides[name] or 1.0
        s.RollOffMode   = Enum.RollOffMode.InverseTapered
        s.Parent        = asmrFolder
        pool[name]      = s
    end

    pcall(function()
        local assetList = {}
        for _, s in pairs(pool) do table.insert(assetList, s) end
        game:GetService("ContentProvider"):PreloadAsync(assetList)
    end)

    local lastSlider   = 0
    local masterVolume = 0.35

    function ASMR.setVolume(v)
        masterVolume = math.clamp(v, 0, 1)
        for _, s in pairs(pool) do
            s.Volume = masterVolume
        end
    end

    function ASMR.mute(state)
        for _, s in pairs(pool) do
            s.Volume = state and 0 or masterVolume
        end
    end

    function ASMR.play(name)
        local s = pool[name]
        if not s then return end
        if name == "slider" then
            local now = os.clock()
            if now - lastSlider < 0.08 then return end
            lastSlider = now
        end
        if s.IsPlaying then s:Stop() end
        s:Play()
    end
end

local _origAddToggle = ObsidianLib.AddToggle
local _origAddSlider = ObsidianLib.AddSlider
local _origAddTab    = ObsidianLib.AddTab

local function hookTab(tabObj)
    if not tabObj or not tabObj.Button then return end
    local btn = tabObj.Button
    local orig = btn.MouseButton1Click
    pcall(function()
        btn.MouseButton1Click:Connect(function()
            ASMR.play("tab")
        end)
    end)
end

local Window = ObsidianLib:CreateWindow({
    Title       = "Scarlet Softworks",
    SubTitle = "Murder Mystery 2  |  by Marcus",
    TabWidth    = 160,
    Size        = UDim2.fromOffset(600, 480),
    Acrylic     = true,
    MinimizeKey = Config.Window.ToggleKey,
})

local Tabs = {
    ESP      = Window:AddTab("ESP"),
    Combat   = Window:AddTab("Combat"),
    Movement = Window:AddTab("Movement"),
    Coins    = Window:AddTab("Coins"),
    Tools    = Window:AddTab("Tools"),
    Misc     = Window:AddTab("Misc"),
    Settings = Window:AddTab("Settings"),
    Credits  = Window:AddTab("Credits"),
}

do
    local loadSound = Instance.new("Sound")
    loadSound.SoundId  = "rbxassetid://17511192247"
    loadSound.Volume   = 0.5
    loadSound.Parent   = game:GetService("SoundService")
    pcall(function()
        game:GetService("ContentProvider"):PreloadAsync({ loadSound })
    end)
    loadSound:Play()
    game:GetService("Debris"):AddItem(loadSound, 15)
end

local MusicPlayer = {}
do
    local ss = game:GetService("SoundService")
    local musicFolder = Instance.new("Folder")
    musicFolder.Name   = "ScarletMusic"
    musicFolder.Parent = ss

    local track = Instance.new("Sound")
    track.Name       = "BGMusic"
    track.SoundId    = "rbxassetid://89741776329628"
    track.Volume     = 0.4
    track.Looped     = true
    track.Parent     = musicFolder

    pcall(function()
        game:GetService("ContentProvider"):PreloadAsync({ track })
    end)

    local musicMuted = false
    local musicVol   = 0.4

    function MusicPlayer.play()
        if not musicMuted then track:Play() end
    end

    function MusicPlayer.stop()
        track:Stop()
    end

    function MusicPlayer.setMute(state)
        musicMuted = state
        if state then
            track:Stop()
        else
            if not track.IsPlaying then track:Play() end
        end
    end

    function MusicPlayer.setVolume(v)
        musicVol    = math.clamp(v, 0, 1)
        track.Volume = musicVol
    end

    MusicPlayer.play()
end

local WeaponSFX = {}
do
    local ss          = game:GetService("SoundService")
    local sfxFolder   = Instance.new("Folder")
    sfxFolder.Name    = "ScarletWeaponSFX"
    sfxFolder.Parent  = ss

    local sheriffSounds = {
        ["Fortnite Pump"]   = "rbxassetid://118636608578167",
        ["Minecraft Bow"]   = "rbxassetid://83643644596779",
        ["Warzone"]         = "rbxassetid://118075813585143",
        ["Oof"]             = "rbxassetid://139019913635357",
    }
    local knifeSounds = {
        slash   = "rbxassetid://137628815514180",
        stab    = "rbxassetid://137418191870543",
        hit     = "rbxassetid://127083126906441",
        punch   = "rbxassetid://109439514780359",
    }

    local sheriffPool  = {}
    local knifePool    = {}
    local activeSheriff = "Fortnite Pump"
    local sfxEnabled    = true
    local sfxVolume     = 0.6

    for name, id in pairs(sheriffSounds) do
        local s = Instance.new("Sound")
        s.Name    = "Sheriff_" .. name
        s.SoundId = id
        s.Volume  = sfxVolume
        s.Parent  = sfxFolder
        sheriffPool[name] = s
    end

    for name, id in pairs(knifeSounds) do
        local s = Instance.new("Sound")
        s.Name    = "Knife_" .. name
        s.SoundId = id
        s.Volume  = sfxVolume
        s.Parent  = sfxFolder
        knifePool[name] = s
    end

    pcall(function()
        local all = {}
        for _, s in pairs(sheriffPool) do table.insert(all, s) end
        for _, s in pairs(knifePool)   do table.insert(all, s) end
        game:GetService("ContentProvider"):PreloadAsync(all)
    end)

    local function playSound(s)
        if not sfxEnabled or not s then return end
        if s.IsPlaying then s:Stop() end
        s.Volume = sfxVolume
        s:Play()
    end

    function WeaponSFX.gunFire()
        playSound(sheriffPool[activeSheriff])
    end

    function WeaponSFX.knifeThrow()
        playSound(knifePool.slash)
        task.delay(0.08, function() playSound(knifePool.punch) end)
    end

    function WeaponSFX.knifeStab()
        playSound(knifePool.stab)
        task.delay(0.06, function() playSound(knifePool.hit) end)
    end

    local activeKnifeThrow = "slash"
    local activeKnifeStab  = "stab"
    local knifeEnabled     = true
    local knifeVolume      = sfxVolume

    function WeaponSFX.setGunSound(name)
        if sheriffPool[name] then activeSheriff = name end
    end

    function WeaponSFX.setKnifeThrowSound(label)
        if label == "Sword Slash" then activeKnifeThrow = "slash"
        elseif label == "Punch"   then activeKnifeThrow = "punch" end
    end

    function WeaponSFX.setKnifeStabSound(label)
        if label == "Sword Stab" then activeKnifeStab = "stab"
        elseif label == "M1 Hit" then activeKnifeStab = "hit" end
    end

    function WeaponSFX.setKnifeVolume(v)
        knifeVolume = math.clamp(v, 0, 1)
        for _, s in pairs(knifePool) do s.Volume = knifeVolume end
    end

    function WeaponSFX.setKnifeEnabled(state)
        knifeEnabled = state
    end

    function WeaponSFX.knifeThrow()
        if not knifeEnabled then return end
        playSound(knifePool[activeKnifeThrow])
        task.delay(0.08, function() playSound(knifePool.punch) end)
    end

    function WeaponSFX.knifeStab()
        if not knifeEnabled then return end
        playSound(knifePool[activeKnifeStab])
        task.delay(0.06, function() playSound(knifePool.hit) end)
    end

    function WeaponSFX.setVolume(v)
        sfxVolume = math.clamp(v, 0, 1)
        for _, s in pairs(sheriffPool) do s.Volume = sfxVolume end
    end

    function WeaponSFX.setEnabled(state)
        sfxEnabled = state
    end

    local function hookGunTool(tool)
        if not tool or not tool:IsA("Tool") then return end
        local n = tool.Name:lower()
        if not (n:find("gun") or n:find("revolver") or n:find("sheriff")) then return end
        tool.Activated:Connect(function()
            WeaponSFX.gunFire()
        end)
    end

    local function watchCharForGun(char)
        if not char then return end
        char.ChildAdded:Connect(function(child)
            hookGunTool(child)
        end)
        for _, child in ipairs(char:GetChildren()) do
            hookGunTool(child)
        end
    end

    watchCharForGun(LocalPlayer.Character)
    LocalPlayer.CharacterAdded:Connect(watchCharForGun)
end

for _, tabObj in pairs(Tabs) do
    pcall(function()
        if tabObj and tabObj.Button then
            tabObj.Button.MouseButton1Click:Connect(function()
                ASMR.play("tab")
            end)
        end
    end)
end

local _rawToggleMeta = getmetatable(Toggles) or {}
local _rawOptMeta    = getmetatable(Options)  or {}

local ESPLeft  = Tabs.ESP:AddLeftGroupbox("Player ESP")
local ESPRight = Tabs.ESP:AddRightGroupbox("Overlays")

local ESPFlags = {
    Murderer = Config.ESP.Defaults.Murderer,
    Sheriff  = Config.ESP.Defaults.Sheriff,
    Innocent = Config.ESP.Defaults.Innocent,
    Self     = Config.ESP.Defaults.Self,
}

local function updateESP()
    for _, player in ipairs(Players:GetPlayers()) do
        local isSelf = player == LocalPlayer
        if isSelf and not ESPFlags.Self then removeESP(player) continue end
        if not player.Character then continue end
        local role = getPlayerRole(player)
        if ESPFlags.Murderer and role == "Murderer" then
            createESP(player, Config.ESP.Colors.Murderer)
        elseif ESPFlags.Sheriff and role == "Sheriff" then
            createESP(player, Config.ESP.Colors.Sheriff)
        elseif ESPFlags.Innocent and role == "Innocent" then
            createESP(player, Config.ESP.Colors.Innocent)
        else
            removeESP(player)
        end
    end
end

State.Connections["ESPLoop"] = RunService.RenderStepped:Connect(updateESP)

ESPLeft:AddToggle("ESPMurderer", { Text = "Murderer ESP", Default = Config.ESP.Defaults.Murderer })
Toggles.ESPMurderer:OnChanged(function(val) ESPFlags.Murderer = val end)

ESPLeft:AddToggle("ESPSheriff", { Text = "Sheriff ESP", Default = Config.ESP.Defaults.Sheriff })
Toggles.ESPSheriff:OnChanged(function(val) ESPFlags.Sheriff = val end)

ESPLeft:AddToggle("ESPInnocent", { Text = "Innocent ESP", Default = Config.ESP.Defaults.Innocent })
Toggles.ESPInnocent:OnChanged(function(val) ESPFlags.Innocent = val end)

ESPLeft:AddToggle("ESPSelf", { Text = "Self ESP", Default = Config.ESP.Defaults.Self })
Toggles.ESPSelf:OnChanged(function(val) ESPFlags.Self = val end)

ESPLeft:AddButton({ Text = "Clear All ESP", Func = function()
    ASMR.play("button")
    cleanupESP()
    ESPFlags.Murderer = false
    ESPFlags.Sheriff  = false
    ESPFlags.Innocent = false
    ESPFlags.Self     = false
end })

ESPRight:AddToggle("CoinESP", { Text = "Coin ESP", Default = Config.ESP.Defaults.Coin })
Toggles.CoinESP:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    State.CoinESP = val
    for _, h in pairs(State.CoinHL) do
        if h and h.Parent then h:Destroy() end
    end
    table.clear(State.CoinHL)
    if State.Connections["CoinESPAdded"] then
        State.Connections["CoinESPAdded"]:Disconnect()
        State.Connections["CoinESPAdded"] = nil
    end
    if not val then return end
    local function TagCoin(obj)
        if (obj.Name == "Coin" or obj.Name == "GoldCoin") and obj:IsA("BasePart") then
            local h = Instance.new("Highlight")
            h.FillTransparency    = 0.6
            h.FillColor           = Config.ESP.Colors.CoinFill
            h.OutlineColor        = Config.ESP.Colors.CoinOutline
            h.OutlineTransparency = 0
            h.Adornee             = obj
            h.Parent              = obj
            table.insert(State.CoinHL, h)
        end
    end
    for _, obj in ipairs(Workspace:GetDescendants()) do TagCoin(obj) end
    State.Connections["CoinESPAdded"] = Workspace.DescendantAdded:Connect(TagCoin)
end)

ESPRight:AddToggle("TrapESP", { Text = "Trap ESP", Default = Config.ESP.Defaults.TrapESP })
Toggles.TrapESP:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    for _, h in pairs(State.TrapHL) do
        if h and h.Parent then h:Destroy() end
    end
    table.clear(State.TrapHL)
    if State.Connections["TrapESPAdded"] then
        State.Connections["TrapESPAdded"]:Disconnect()
        State.Connections["TrapESPAdded"] = nil
    end
    if not val then return end
    local function TagTrap(obj)
        if obj.Name == "Trap" and (obj.Parent:IsA("Folder") or obj.Parent:IsA("Model") or obj.Parent:IsA("BasePart")) then
            if obj:IsA("BasePart") then
                obj.Transparency = 0
            end
            local h = Instance.new("Highlight")
            h.FillTransparency    = 0.5
            h.FillColor           = Config.ESP.Colors.Trap
            h.OutlineColor        = Config.ESP.Colors.Trap
            h.OutlineTransparency = 0
            h.Adornee             = obj
            h.Parent              = obj
            table.insert(State.TrapHL, h)
        end
    end
    for _, obj in ipairs(Workspace:GetDescendants()) do TagTrap(obj) end
    State.Connections["TrapESPAdded"] = Workspace.DescendantAdded:Connect(TagTrap)
end)

ESPRight:AddToggle("GunDropESP", { Text = "Dropped Gun ESP", Default = Config.ESP.Defaults.GunDropESP })
Toggles.GunDropESP:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    for _, h in pairs(State.GunDropHL) do
        if h and h.Parent then h:Destroy() end
    end
    table.clear(State.GunDropHL)
    if State.Connections["GunDropESPAdded"] then
        State.Connections["GunDropESPAdded"]:Disconnect()
        State.Connections["GunDropESPAdded"] = nil
    end
    if not val then return end
    local function TagGunDrop(obj)
        if obj.Name == "GunDrop" then
            local h = Instance.new("Highlight")
            h.FillTransparency    = 0.4
            h.FillColor           = Config.ESP.Colors.DroppedGun
            h.OutlineColor        = Config.ESP.Colors.DroppedGun
            h.OutlineTransparency = 0
            h.Adornee             = obj
            h.Parent              = obj
            table.insert(State.GunDropHL, h)
        end
    end
    for _, obj in ipairs(Workspace:GetDescendants()) do TagGunDrop(obj) end
    State.Connections["GunDropESPAdded"] = Workspace.DescendantAdded:Connect(TagGunDrop)
end)

local nametagPlayerConn = nil
ESPRight:AddToggle("Nametags", { Text = "Nametags", Default = Config.ESP.Defaults.Nametags })
Toggles.Nametags:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    local TAG = "SSNameTag"
    if nametagPlayerConn then
        nametagPlayerConn:Disconnect()
        nametagPlayerConn = nil
    end
    local function MakeTag(player)
        if player == LocalPlayer then return end
        local function OnChar(char)
            local root = char:WaitForChild("HumanoidRootPart", 5)
            if not root then return end
            local old = root:FindFirstChild(TAG)
            if old then old:Destroy() end
            if not val then return end
            local bb = Instance.new("BillboardGui", root)
            bb.Name        = TAG
            bb.AlwaysOnTop = true
            bb.Size        = UDim2.new(0, 120, 0, 28)
            bb.StudsOffset = Vector3.new(0, 3.2, 0)
            bb.Adornee     = root
            local lbl = Instance.new("TextLabel", bb)
            lbl.Size                   = UDim2.new(1,0,1,0)
            lbl.BackgroundTransparency = 1
            lbl.Text                   = player.Name
            lbl.TextColor3             = Color3.fromRGB(255, 255, 255)
            lbl.TextScaled             = true
            lbl.Font                   = Enum.Font.GothamBold
            lbl.TextStrokeTransparency = 0.3
            RunService.RenderStepped:Connect(function()
                local role = getPlayerRole(player)
                lbl.TextColor3 = role == "Murderer" and Config.ESP.Colors.Murderer
                              or role == "Sheriff"  and Config.ESP.Colors.Sheriff
                              or Color3.fromRGB(220, 220, 220)
            end)
        end
        player.CharacterAdded:Connect(OnChar)
        if player.Character then OnChar(player.Character) end
    end
    for _, p in ipairs(Players:GetPlayers()) do MakeTag(p) end
    if val then
        nametagPlayerConn = Players.PlayerAdded:Connect(MakeTag)
    end
end)

local CombatLeft  = Tabs.Combat:AddLeftGroupbox("Sheriff")
local CombatRight = Tabs.Combat:AddRightGroupbox("Murderer")

local function getMurder()
    local storage = game:GetService("ReplicatedStorage")
    local remotes = storage:FindFirstChild("Remotes")
    local extras  = remotes and remotes:FindFirstChild("Extras")
    local remote  = extras  and extras:FindFirstChild("GetPlayerData")
    if not remote then return end
    local ok, data = pcall(function() return remote:InvokeServer() end)
    if not ok or type(data) ~= "table" then return end
    for i, plr in pairs(data) do
        if plr.Role == "Murderer" then
            local murd = Players:FindFirstChild(i)
            if not murd then return end
            local char = murd.Character
            if not char then return end
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if hrp then return hrp end
        end
    end
end

local function getShootRemote()
    local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
    if not remotes then return nil end
    local names = { "Shoot", "Fire", "Fired", "ShootGun", "GunFire", "BulletFired" }
    for _, n in ipairs(names) do
        local r = remotes:FindFirstChild(n, true)
        if r and r:IsA("RemoteEvent") then return r end
    end
    for _, v in ipairs(remotes:GetDescendants()) do
        if v:IsA("RemoteEvent") then
            local ln = v.Name:lower()
            if ln:find("shoot") or ln:find("fire") or ln:find("bullet") or ln:find("gun") then
                return v
            end
        end
    end
    return nil
end

local function getMurdererRoot()
    for name, data in pairs(PlayerData) do
        if data.Role == "Murderer" then
            local p = Players:FindFirstChild(name)
            if p and p.Character then
                local root = p.Character:FindFirstChild("HumanoidRootPart")
                local hum  = p.Character:FindFirstChildOfClass("Humanoid")
                if root and hum and hum.Health > 0 then return root end
            end
        end
    end
    for _, p in ipairs(Players:GetPlayers()) do
        if p == LocalPlayer then continue end
        local hasKnife = (p.Backpack and p.Backpack:FindFirstChild("Knife"))
                      or (p.Character and p.Character:FindFirstChild("Knife"))
        if hasKnife and p.Character then
            local root = p.Character:FindFirstChild("HumanoidRootPart")
            local hum  = p.Character:FindFirstChildOfClass("Humanoid")
            if root and hum and hum.Health > 0 then return root end
        end
    end
    return nil
end

local fovRadius     = Config.Combat.FOVRadius
local showFOV       = Config.Combat.ShowFOV
local FOVCircle     = Drawing.new("Circle")
FOVCircle.Visible      = false
FOVCircle.Thickness    = 1.5
FOVCircle.Color        = Color3.fromRGB(255, 255, 255)
FOVCircle.Filled       = false
FOVCircle.Transparency = 1
FOVCircle.NumSides     = 64

local function updateFOVCircle()
    if not showFOV then FOVCircle.Visible = false return end
    local vp = Camera.ViewportSize
    FOVCircle.Position = Vector2.new(vp.X / 2, vp.Y / 2)
    FOVCircle.Radius   = fovRadius
    FOVCircle.Visible  = true
end

RunService.RenderStepped:Connect(updateFOVCircle)

local function fovToAngle()
    local vp   = Camera.ViewportSize
    local half = math.min(vp.X, vp.Y) / 2
    return math.atan(fovRadius / half)
end

local function getClosestToCrosshair()
    local maxAngle = fovToAngle()
    local minAngle = math.huge
    local closest  = nil
    for _, player in ipairs(Players:GetPlayers()) do
        if player == LocalPlayer then continue end
        local char = player.Character
        if not char then continue end
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum  = char:FindFirstChildOfClass("Humanoid")
        if not root or not hum or hum.Health <= 0 then continue end
        local _, onScreen = Camera:WorldToViewportPoint(root.Position)
        if not onScreen then continue end
        local dir   = (root.Position - Camera.CFrame.Position).Unit
        local angle = math.acos(math.clamp(Camera.CFrame.LookVector:Dot(dir), -1, 1))
        if angle < maxAngle and angle < minAngle then
            minAngle = angle
            closest  = root
        end
    end
    return closest
end

local shootRemote   = nil
local murderTarget  = nil
local aimbotEnabled = Config.Combat.AimbotDefault
local silentAim     = Config.Combat.SilentAim

RunService.RenderStepped:Connect(function()
    shootRemote = getShootRemote()
end)

task.spawn(function()
    while true do
        task.wait(1)
        murderTarget = getMurdererRoot()
    end
end)

local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
    local method = getnamecallmethod()
    if shootRemote and self == shootRemote and method == "FireServer" then
        WeaponSFX.gunFire()
        if silentAim then
            local target = getMurdererRoot() or getClosestToCrosshair()
            if target then
                local args = { ... }
                args[1] = CFrame.new(target.Position + Vector3.new(0, 2.5, 0))
                args[2] = CFrame.new(target.Position)
                return oldNamecall(self, unpack(args))
            end
            return oldNamecall(self, ...)
        elseif aimbotEnabled and murderTarget then
            local args = { ... }
            args[1] = CFrame.new(murderTarget.Position + Vector3.new(0, 3, 0))
            args[2] = CFrame.new(murderTarget.Position)
            return oldNamecall(self, unpack(args))
        end
    end
    return oldNamecall(self, ...)
end)

CombatLeft:AddToggle("SheriffAimbot", { Text = "Sheriff Aimbot", Default = Config.Combat.AimbotDefault })
Toggles.SheriffAimbot:OnChanged(function(val) aimbotEnabled = val end)

CombatLeft:AddToggle("SilentAim", { Text = "Silent Aim", Default = Config.Combat.SilentAim })
Toggles.SilentAim:OnChanged(function(val) silentAim = val end)

CombatLeft:AddToggle("ShowFOV", { Text = "Show FOV Circle", Default = Config.Combat.ShowFOV })
Toggles.ShowFOV:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    showFOV = val
    if not val then FOVCircle.Visible = false end
end)

CombatLeft:AddSlider("FOVRadius", {
    Title    = "FOV Size",
    Default  = Config.Combat.FOVRadius,
    Min      = 20,
    Max      = 500,
    Rounding = 1,
})
Options.FOVRadius:OnChanged(function(val)
    ASMR.play("slider")
    fovRadius = val
    FOVCircle.Radius = val
end)

CombatLeft:AddSlider("ShootOffsetSlider", {
    Title    = "Shoot Offset",
    Default  = Config.Combat.ShootOffset * 10,
    Min      = 0,
    Max      = 50,
    Rounding = 1,
})
Options.ShootOffsetSlider:OnChanged(function(val)
    ASMR.play("slider")
    State.ShootOffset = val / 10
end)

CombatLeft:AddSlider("PingMultSlider", {
    Title    = "Ping Multiplier",
    Default  = 10,
    Min      = 1,
    Max      = 50,
    Rounding = 1,
})
Options.PingMultSlider:OnChanged(function(val)
    ASMR.play("slider")
    State.OffsetPingMult = val / 10
end)

local autoShootEnabled = false
CombatLeft:AddLabel("── Gun Sound ──")
CombatLeft:AddDropdown("GunSoundPick", {
    Title  = "Shoot Sound",
    Values = { "Fortnite Pump", "Minecraft Bow", "Warzone", "Oof" },
    Default = 1,
    Multi  = false,
})
Options.GunSoundPick:OnChanged(function(val)
    ASMR.play("slider")
    WeaponSFX.setGunSound(val)
end)

CombatLeft:AddSlider("WeaponSFXVol", {
    Title    = "Weapon SFX Volume",
    Default  = 60,
    Min      = 0,
    Max      = 100,
    Rounding = 1,
})
Options.WeaponSFXVol:OnChanged(function(val)
    ASMR.play("slider")
    WeaponSFX.setVolume(val / 100)
end)

CombatLeft:AddToggle("MuteWeaponSFX", { Text = "Mute Weapon SFX", Default = false })
Toggles.MuteWeaponSFX:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    WeaponSFX.setEnabled(not val)
end)

CombatLeft:AddToggle("AutoShoot", { Text = "Auto Shoot (Sheriff)", Default = false })
Toggles.AutoShoot:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    autoShootEnabled = val
end)

task.spawn(function()
    while task.wait(0.12) do
        if not autoShootEnabled then continue end
        if findSheriff() ~= LocalPlayer then continue end
        local murderer = findMurderer()
        if not murderer or not murderer.Character then continue end
        local murdHRP = murderer.Character:FindFirstChild("HumanoidRootPart")
        if not murdHRP then continue end

        local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not myHRP then continue end

        local rayParams = RaycastParams.new()
        rayParams.FilterType = Enum.RaycastFilterType.Exclude
        rayParams.FilterDescendantsInstances = { LocalPlayer.Character }
        local dir = murdHRP.Position - myHRP.Position
        local hit = Workspace:Raycast(myHRP.Position, dir, rayParams)
        if hit and hit.Instance and not hit.Instance:IsDescendantOf(murderer.Character) then continue end

        local gun = LocalPlayer.Character:FindFirstChild("Gun")
        if not gun then
            local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if LocalPlayer.Backpack:FindFirstChild("Gun") and hum then
                hum:EquipTool(LocalPlayer.Backpack:FindFirstChild("Gun"))
                task.wait(0.05)
                gun = LocalPlayer.Character:FindFirstChild("Gun")
            end
        end
        if not gun then continue end

        local shootRem = gun:FindFirstChild("Shoot", true)
        if not shootRem then continue end

        local predicted = getPredictedPosition(murderer)
        local myRH = LocalPlayer.Character:FindFirstChild("RightHand")
        local origin = myRH and myRH.Position or myHRP.Position

        pcall(function()
            WeaponSFX.gunFire()
            shootRem:FireServer(CFrame.new(origin), CFrame.new(predicted))
        end)
    end
end)

local delayedShootConn = nil
CombatLeft:AddButton({ Text = "Delayed Shoot (LOS)", Func = function()
    ASMR.play("button")
    if findSheriff() ~= LocalPlayer then return end
    if delayedShootConn then delayedShootConn:Disconnect() delayedShootConn = nil end
    local murderer = findMurderer()
    if not murderer or not murderer.Character then return end
    local murdHRP = murderer.Character:FindFirstChild("HumanoidRootPart")
    if not murdHRP then return end

    delayedShootConn = RunService.Stepped:Connect(function()
        if not murderer.Character then
            delayedShootConn:Disconnect() delayedShootConn = nil return
        end
        local myHRP = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if not myHRP then return end
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances = { LocalPlayer.Character }
        local dir = (Vector3.new(murdHRP.Position.X, myHRP.Position.Y, murdHRP.Position.Z) - myHRP.Position).Unit * 1000
        local result = Workspace:Raycast(myHRP.Position, dir, params)
        if result and result.Instance and result.Instance:IsDescendantOf(murderer.Character) then
            local gun = LocalPlayer.Character:FindFirstChild("Gun")
            if not gun then
                local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if LocalPlayer.Backpack:FindFirstChild("Gun") and hum then
                    hum:EquipTool(LocalPlayer.Backpack:FindFirstChild("Gun"))
                    task.wait(0.05)
                    gun = LocalPlayer.Character:FindFirstChild("Gun")
                end
            end
            if not gun then return end
            local shootRem = gun:FindFirstChild("Shoot", true)
            if not shootRem then return end
            local predicted = getPredictedPosition(murderer)
            local myRH = LocalPlayer.Character:FindFirstChild("RightHand")
            local origin = myRH and myRH.Position or myHRP.Position
            pcall(function()
                WeaponSFX.gunFire()
                shootRem:FireServer(CFrame.new(origin), CFrame.new(predicted))
            end)
            delayedShootConn:Disconnect()
            delayedShootConn = nil
        end
    end)
end })

local AimGui = Instance.new("ScreenGui")
AimGui.Name         = "SSMobileAim"
AimGui.ResetOnSpawn = false
AimGui.DisplayOrder = 998
AimGui.Parent       = LocalPlayer:WaitForChild("PlayerGui")

local AimBtn = Instance.new("TextButton", AimGui)
AimBtn.Name             = "AimbotToggle"
AimBtn.Size             = UDim2.new(0, 72, 0, 72)
AimBtn.Position         = UDim2.new(1, -86, 1, -244)
AimBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 160)
AimBtn.BorderSizePixel  = 0
AimBtn.Text = "AIM"
AimBtn.TextColor3       = Color3.fromRGB(255, 255, 255)
AimBtn.TextSize         = 13
AimBtn.Font             = Enum.Font.GothamBold
AimBtn.Active           = true
AimBtn.Selectable       = true
Instance.new("UICorner", AimBtn).CornerRadius = UDim.new(0, 10)
local AimStroke = Instance.new("UIStroke", AimBtn)
AimStroke.Color     = Color3.fromRGB(80, 80, 255)
AimStroke.Thickness = 1.5

local aimOn = false
AimBtn.MouseButton1Click:Connect(function()
    aimOn         = not aimOn
    aimbotEnabled = aimOn
    AimBtn.BackgroundColor3 = aimOn and Color3.fromRGB(0, 180, 60) or Color3.fromRGB(30, 30, 160)
    AimBtn.Text = aimOn and "🎯\nON" or "🎯\nAIM"
    AimBtn.Text = aimOn and "ON" or "AIM"
end)

local aimDrag, aimDragStart, aimStartPos
AimBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        aimDrag = true; aimDragStart = input.Position; aimStartPos = AimBtn.Position
    end
end)
AimBtn.InputChanged:Connect(function(input)
    if aimDrag and input.UserInputType == Enum.UserInputType.Touch then
        local d = input.Position - aimDragStart
        AimBtn.Position = UDim2.new(aimStartPos.X.Scale, aimStartPos.X.Offset + d.X, aimStartPos.Y.Scale, aimStartPos.Y.Offset + d.Y)
    end
end)
AimBtn.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then aimDrag = false end
end)

local function knifeThrow(targetPlayer)
    local char = LocalPlayer.Character
    if not char then return false end
    local knife = char:FindFirstChild("Knife")
    if not knife then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if LocalPlayer.Backpack:FindFirstChild("Knife") and hum then
            hum:EquipTool(LocalPlayer.Backpack:FindFirstChild("Knife"))
            task.wait(0.05)
            knife = char:FindFirstChild("Knife")
        end
    end
    if not knife then return false end
    local target = targetPlayer or findNearestPlayer()
    if not target or not target.Character then return false end
    local thrownEvt = knife:FindFirstChild("Events") and knife.Events:FindFirstChild("KnifeThrown")
    if not thrownEvt then return false end
    local myRH      = char:FindFirstChild("RightHand")
    local origin    = myRH and myRH.Position or RootPart.Position
    local predicted = getPredictedPosition(target)
    pcall(function()
        WeaponSFX.knifeThrow()
        thrownEvt:FireServer(CFrame.new(origin), CFrame.new(predicted))
    end)
    return true
end

local function killAll()
    local char = LocalPlayer.Character
    if not char then return end
    local knife = char:FindFirstChild("Knife")
    if not knife then return end
    local events = knife:FindFirstChild("Events")
    if not events then return end
    local HandleTouched = events:FindFirstChild("HandleTouched")
    if not HandleTouched then return end
    for _, v in pairs(Players:GetPlayers()) do
        if v and v.Character then
            local primary = v.Character:FindFirstChild("HumanoidRootPart")
            if not primary then continue end
            WeaponSFX.knifeStab()
            HandleTouched:FireServer(primary)
            task.wait(0.05)
        end
    end
end

UserInputService.InputBegan:Connect(function(key, gpe)
    if key.KeyCode == Enum.KeyCode.L and not gpe then killAll() end
end)

CombatRight:AddButton({ Text = "Kill All", Func = killAll })

CombatRight:AddToggle("KillAura", { Text = "Kill Aura", Default = Config.Combat.KillAura })
Toggles.KillAura:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    Config.Combat.KillAura = val
    if State.Connections["KillAura"] then
        State.Connections["KillAura"]:Disconnect()
        State.Connections["KillAura"] = nil
    end
    if not val then return end
    State.Connections["KillAura"] = RunService.Stepped:Connect(function()
        local char = LocalPlayer.Character
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum  = char:FindFirstChildOfClass("Humanoid")
        if not root or not hum then return end
        local knife = char:FindFirstChild("Knife") or char:FindFirstChild("Combat")
        if not knife then
            local bp = LocalPlayer.Backpack
            if bp and bp:FindFirstChild("Knife") then
                pcall(function() hum:EquipTool(bp.Knife) end)
            end
            knife = char:FindFirstChild("Knife")
        end
        if not knife then return end
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local proot = p.Character:FindFirstChild("HumanoidRootPart")
                if proot and (root.Position - proot.Position).Magnitude <= Config.Combat.KillAuraRange then
                    pcall(function()
                        firetouchinterest(proot, knife.Handle, 0)
                        firetouchinterest(proot, knife.Handle, 1)
                    end)
                end
            end
        end
    end)
end)

CombatRight:AddSlider("KillAuraRange", {
    Title    = "Aura Range",
    Default  = Config.Combat.KillAuraRange,
    Min      = 5,
    Max      = 60,
    Rounding = 1,
})
Options.KillAuraRange:OnChanged(function(val) Config.Combat.KillAuraRange = val end)

CombatRight:AddButton({ Text = "Knife Throw (Nearest)", Func = function()
    ASMR.play("button")
    if findMurderer() ~= LocalPlayer then return end
    knifeThrow()
end })

local autoKnifeThrow = false
CombatRight:AddToggle("AutoKnifeThrow", { Text = "Auto Knife Throw", Default = false })
Toggles.AutoKnifeThrow:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    autoKnifeThrow = val
    if State.Connections["AutoKnifeThrow"] then
        State.Connections["AutoKnifeThrow"]:Disconnect()
        State.Connections["AutoKnifeThrow"] = nil
    end
    if not val then return end
    State.Connections["AutoKnifeThrow"] = RunService.Heartbeat:Connect(function()
        if not autoKnifeThrow then return end
        if findMurderer() ~= LocalPlayer then return end
    end)
    task.spawn(function()
        while autoKnifeThrow do
            if findMurderer() == LocalPlayer then
                knifeThrow()
            end
            task.wait(1.5)
        end
    end)
end)

CombatRight:AddLabel("── Knife Sounds ──")
CombatRight:AddDropdown("KnifeThrowSound", {
    Title  = "Throw Sound",
    Values = { "Sword Slash", "Punch" },
    Default = 1,
    Multi  = false,
})
Options.KnifeThrowSound:OnChanged(function(val)
    ASMR.play("slider")
    WeaponSFX.setKnifeThrowSound(val)
end)

CombatRight:AddDropdown("KnifeStabSound", {
    Title  = "Stab Sound",
    Values = { "Sword Stab", "M1 Hit" },
    Default = 1,
    Multi  = false,
})
Options.KnifeStabSound:OnChanged(function(val)
    ASMR.play("slider")
    WeaponSFX.setKnifeStabSound(val)
end)

CombatRight:AddSlider("KnifeSFXVol", {
    Title    = "Knife SFX Volume",
    Default  = 60,
    Min      = 0,
    Max      = 100,
    Rounding = 1,
})
Options.KnifeSFXVol:OnChanged(function(val)
    ASMR.play("slider")
    WeaponSFX.setKnifeVolume(val / 100)
end)

CombatRight:AddToggle("MuteKnifeSFX", { Text = "Mute Knife SFX", Default = false })
Toggles.MuteKnifeSFX:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    WeaponSFX.setKnifeEnabled(not val)
end)

local MobileGui = Instance.new("ScreenGui")
MobileGui.Name         = "SSMobileKill"
MobileGui.ResetOnSpawn = false
MobileGui.DisplayOrder = 999
MobileGui.Parent       = LocalPlayer:WaitForChild("PlayerGui")

local KillBtn = Instance.new("TextButton", MobileGui)
KillBtn.Name              = "KillAll"
KillBtn.Size              = UDim2.new(0, 72, 0, 72)
KillBtn.Position          = UDim2.new(1, -86, 1, -160)
KillBtn.BackgroundColor3  = Color3.fromRGB(180, 0, 0)
KillBtn.BorderSizePixel   = 0
KillBtn.Text = "KILL"
KillBtn.TextColor3        = Color3.fromRGB(255, 255, 255)
KillBtn.TextSize          = 13
KillBtn.Font              = Enum.Font.GothamBold
KillBtn.Active            = true
KillBtn.Selectable        = true
Instance.new("UICorner", KillBtn).CornerRadius = UDim.new(0, 10)
local BtnStroke = Instance.new("UIStroke", KillBtn)
BtnStroke.Color     = Color3.fromRGB(255, 60, 60)
BtnStroke.Thickness = 1.5

KillBtn.MouseButton1Click:Connect(function()
    killAll()
    local orig = KillBtn.BackgroundColor3
    KillBtn.BackgroundColor3 = Color3.fromRGB(255, 30, 30)
    task.wait(0.12)
    KillBtn.BackgroundColor3 = orig
end)

local dragging, dragStart, startPos
KillBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        dragging = true; dragStart = input.Position; startPos = KillBtn.Position
    end
end)
KillBtn.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.Touch then
        local d = input.Position - dragStart
        KillBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)
KillBtn.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then dragging = false end
end)

local MovLeft  = Tabs.Movement:AddLeftGroupbox("Speed")
local MovRight = Tabs.Movement:AddRightGroupbox("Noclip / Fly")

MovLeft:AddSlider("WalkSpeed", {
    Title    = "Walk Speed",
    Default  = Config.Movement.WalkSpeed.Default,
    Min      = Config.Movement.WalkSpeed.Min,
    Max      = Config.Movement.WalkSpeed.Max,
    Rounding = 1,
})
Options.WalkSpeed:OnChanged(function(val)
    ASMR.play("slider")
    State.WalkSpeed = val
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = val end
end)

MovLeft:AddSlider("JumpPower", {
    Title    = "Jump Power",
    Default  = Config.Movement.JumpPower.Default,
    Min      = Config.Movement.JumpPower.Min,
    Max      = Config.Movement.JumpPower.Max,
    Rounding = 1,
})
Options.JumpPower:OnChanged(function(val)
    ASMR.play("slider")
    State.JumpPower = val
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.JumpPower = val end
end)

State.JumpPower = Config.Movement.JumpPower.Default
State.Connections["SpeedLock"] = RunService.Heartbeat:Connect(function()
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if not hum or not hum.Parent then return end
    hum.WalkSpeed = State.WalkSpeed
    hum.JumpPower = State.JumpPower
end)

MovRight:AddToggle("NoclipToggle", { Text = "Noclip", Default = Config.Movement.NoclipDefault })
Toggles.NoclipToggle:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    State.Noclip = val
    if State.Connections["Noclip"] then
        State.Connections["Noclip"]:Disconnect()
        State.Connections["Noclip"] = nil
    end
    if not val then return end
    State.Connections["Noclip"] = RunService.Stepped:Connect(function()
        local char = LocalPlayer.Character
        if not char then return end
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = false end
        end
    end)
end)

local FlyBody   = {}
local flyUpHeld = false
local flyDnHeld = false

local flyMobileGui = nil

local function buildMobileFlyButtons()
    if flyMobileGui then flyMobileGui:Destroy() end
    local sg = Instance.new("ScreenGui")
    sg.Name            = "SSFlyMobile"
    sg.ResetOnSpawn    = false
    sg.IgnoreGuiInset  = true
    sg.Parent          = LocalPlayer:WaitForChild("PlayerGui")
    flyMobileGui       = sg

    local function makeBtn(text, xPos, onDown, onUp)
        local btn = Instance.new("TextButton")
        btn.Size            = UDim2.new(0, 70, 0, 70)
        btn.Position        = UDim2.new(xPos, 0, 1, -140)
        btn.AnchorPoint     = Vector2.new(0.5, 0)
        btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        btn.BackgroundTransparency = 0.4
        btn.TextColor3      = Color3.fromRGB(255, 255, 255)
        btn.Text            = text
        btn.TextSize        = 22
        btn.Font            = Enum.Font.GothamBold
        btn.Parent          = sg
        Instance.new("UICorner", btn).CornerRadius = UDim.new(1, 0)
        btn.MouseButton1Down:Connect(onDown)
        btn.MouseButton1Up:Connect(onUp)
        return btn
    end

    makeBtn("▲", 0.38, function() flyUpHeld = true  end, function() flyUpHeld = false end)
    makeBtn("▼", 0.62, function() flyDnHeld = true  end, function() flyDnHeld = false end)
end

local function destroyMobileFlyButtons()
    flyUpHeld = false
    flyDnHeld = false
    if flyMobileGui then flyMobileGui:Destroy() flyMobileGui = nil end
end

MovRight:AddToggle("FlyToggle", { Text = "Fly", Default = Config.Movement.FlyDefault })
Toggles.FlyToggle:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    State.Fly = val
    local char = LocalPlayer.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    if val then
        local bg = Instance.new("BodyGyro", root)
        bg.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
        bg.P         = 1e4
        bg.Name      = "SSFlyGyro"
        local bv = Instance.new("BodyVelocity", root)
        bv.Velocity  = Vector3.zero
        bv.MaxForce  = Vector3.new(1e9, 1e9, 1e9)
        bv.Name      = "SSFlyVelocity"
        FlyBody      = { bg, bv }

        local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
        if isMobile then buildMobileFlyButtons() end

        State.Connections["Fly"] = RunService.Heartbeat:Connect(function()
            if not State.Fly then return end
            local dir   = Vector3.zero
            local hum   = char:FindFirstChildOfClass("Humanoid")
            local uis   = UserInputService

            if isMobile then
                if hum then
                    local md = hum.MoveDirection
                    if md.Magnitude > 0.1 then
                        local camFlat = Vector3.new(Camera.CFrame.LookVector.X, 0, Camera.CFrame.LookVector.Z).Unit
                        local right   = Camera.CFrame.RightVector
                        local forward = Vector3.new(md.X, 0, md.Z)
                        dir += camFlat * forward.Z * -1 + right * forward.X
                    end
                end
                if flyUpHeld then dir += Vector3.new(0, 1, 0) end
                if flyDnHeld then dir -= Vector3.new(0, 1, 0) end
            else
                if uis:IsKeyDown(Enum.KeyCode.W)           then dir += Camera.CFrame.LookVector  end
                if uis:IsKeyDown(Enum.KeyCode.S)           then dir -= Camera.CFrame.LookVector  end
                if uis:IsKeyDown(Enum.KeyCode.A)           then dir -= Camera.CFrame.RightVector end
                if uis:IsKeyDown(Enum.KeyCode.D)           then dir += Camera.CFrame.RightVector end
                if uis:IsKeyDown(Enum.KeyCode.Space)       then dir += Vector3.new(0, 1, 0)      end
                if uis:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.new(0, 1, 0)      end
            end

            bv.Velocity = dir.Magnitude > 0 and dir.Unit * State.FlySpeed or Vector3.zero
            bg.CFrame   = Camera.CFrame
        end)
    else
        destroyMobileFlyButtons()
        for _, obj in ipairs(FlyBody) do
            if obj and obj.Parent then obj:Destroy() end
        end
        FlyBody = {}
        if State.Connections["Fly"] then
            State.Connections["Fly"]:Disconnect()
            State.Connections["Fly"] = nil
        end
    end
end)

MovRight:AddSlider("FlySpeed", {
    Title    = "Fly Speed",
    Default  = Config.Movement.FlySpeed.Default,
    Min      = Config.Movement.FlySpeed.Min,
    Max      = Config.Movement.FlySpeed.Max,
    Rounding = 1,
})
Options.FlySpeed:OnChanged(function(val) State.FlySpeed = val end)

local Farm = {
    enabled              = false,
    isLoaded             = false,
    bagIsFull            = false,
    isWaitingForCoins    = false,
    hasCollectedThisLife = false,
    activeCoins          = {},
    blacklistedCoins     = {},
    currentTarget        = nil,
    noCoinsStartTime     = nil,
    linearVelocity       = nil,
    velocityAttachment   = nil,
    connections          = {},
    targetThread         = nil,
    charConn             = nil,
}

local farmChar, farmRoot, farmHuman

local function farmIsCoin(part)
    if not part:IsA("BasePart") or Farm.blacklistedCoins[part] then return false end
    local n = part.Name:lower()
    return n:find("coin") or n:find("cash") or n:find("money") or n:find("collect")
end

local function farmStopMovement()
    if Farm.linearVelocity then
        Farm.linearVelocity.VectorVelocity = Vector3.zero
        Farm.linearVelocity.Enabled = false
    end
    if farmRoot then
        farmRoot.AssemblyLinearVelocity  = Vector3.zero
        farmRoot.AssemblyAngularVelocity = Vector3.zero
    end
end

local function farmSetupVelocity()
    if not farmRoot then return end
    Farm.velocityAttachment = farmRoot:FindFirstChild("FarmAttachment")
    if not Farm.velocityAttachment then
        Farm.velocityAttachment = Instance.new("Attachment")
        Farm.velocityAttachment.Name   = "FarmAttachment"
        Farm.velocityAttachment.Parent = farmRoot
    end
    Farm.linearVelocity = farmRoot:FindFirstChild("FarmLinearVelocity")
    if not Farm.linearVelocity then
        local lv = Instance.new("LinearVelocity")
        lv.Name                   = "FarmLinearVelocity"
        lv.Attachment0            = Farm.velocityAttachment
        lv.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
        lv.RelativeTo             = Enum.ActuatorRelativeTo.World
        lv.VectorVelocity         = Vector3.zero
        lv.Enabled                = false
        lv.ForceLimitMode         = Enum.ForceLimitMode.PerAxis
        lv.MaxAxesForce           = Vector3.new(1e5, 1e5, 1e5)
        lv.Parent                 = farmRoot
        Farm.linearVelocity       = lv
    end
end

local function farmRemoveVelocity()
    if Farm.linearVelocity    then Farm.linearVelocity:Destroy()    Farm.linearVelocity    = nil end
    if Farm.velocityAttachment then Farm.velocityAttachment:Destroy() Farm.velocityAttachment = nil end
end

local function farmNoclipStart()
    if Farm.connections["noclip"] then Farm.connections["noclip"]:Disconnect() end
    Farm.connections["noclip"] = RunService.Stepped:Connect(function()
        if not Farm.enabled or Farm.bagIsFull or Farm.isWaitingForCoins then return end
        if farmChar then
            for _, p in ipairs(farmChar:GetChildren()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end
    end)
    if farmHuman then
        farmHuman:SetStateEnabled(Enum.HumanoidStateType.Climbing,   false)
        farmHuman:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        farmHuman:SetStateEnabled(Enum.HumanoidStateType.Ragdoll,     false)
    end
end

local function farmNoclipStop()
    if Farm.connections["noclip"] then
        Farm.connections["noclip"]:Disconnect()
        Farm.connections["noclip"] = nil
    end
    if farmChar then
        for _, p in ipairs(farmChar:GetChildren()) do
            if p:IsA("BasePart") then p.CanCollide = true end
        end
    end
end

local function farmCleanup()
    for k, c in pairs(Farm.connections) do
        if c then c:Disconnect() end
        Farm.connections[k] = nil
    end
end

local function farmBagFull()
    if Farm.bagIsFull then return end
    Farm.bagIsFull = true
    farmStopMovement()
    farmNoclipStop()
    task.wait(0.2)
    if farmHuman and farmHuman.Health > 0 then farmHuman.Health = 0 end
end

local function farmInitCoins()
    Farm.activeCoins = {}
    for _, v in ipairs(Workspace:GetDescendants()) do
        if farmIsCoin(v) then Farm.activeCoins[v] = true end
    end
    Farm.connections["coinAdded"] = Workspace.DescendantAdded:Connect(function(obj)
        if farmIsCoin(obj) then Farm.activeCoins[obj] = true end
    end)
    Farm.connections["coinRemoved"] = Workspace.DescendantRemoving:Connect(function(obj)
        Farm.activeCoins[obj] = nil
        if Farm.currentTarget == obj then Farm.currentTarget = nil end
    end)
    local remotes   = ReplicatedStorage:FindFirstChild("Remotes")
    local gpRemotes = remotes and remotes:FindFirstChild("Gameplay")
    if gpRemotes then
        local coinsStarted  = gpRemotes:FindFirstChild("CoinsStarted")
        local coinCollected = gpRemotes:FindFirstChild("CoinCollected")
        if coinsStarted then
            Farm.connections["coinsStarted"] = coinsStarted.OnClientEvent:Connect(function()
                Farm.isWaitingForCoins = true
                farmStopMovement()
                Farm.currentTarget    = nil
                Farm.activeCoins      = {}
                Farm.blacklistedCoins = {}
                Farm.noCoinsStartTime = nil
                Farm.bagIsFull        = false
                task.wait(Config.Farm.RoundDelay)
                for _, v in ipairs(Workspace:GetDescendants()) do
                    if farmIsCoin(v) then Farm.activeCoins[v] = true end
                end
                Farm.isWaitingForCoins = false
            end)
        end
        if coinCollected then
            Farm.connections["coinCollected"] = coinCollected.OnClientEvent:Connect(function(_, cur, max)
                local c, m = tonumber(cur), tonumber(max)
                if c and m and c >= m then farmBagFull() end
            end)
        end
    end
end

local function farmStartTargetFinder()
    if Farm.targetThread then task.cancel(Farm.targetThread) end
    Farm.targetThread = task.spawn(function()
        while Farm.isLoaded do
            task.wait(0.1)
            if not Farm.enabled or Farm.bagIsFull or Farm.isWaitingForCoins or not farmRoot then continue end
            local rootPos = farmRoot.Position
            local nearest, nearestDist = nil, Config.Farm.MaxDist + 1
            for coin in pairs(Farm.activeCoins) do
                if coin and coin.Parent and not Farm.blacklistedCoins[coin] then
                    local d = (coin.Position - rootPos).Magnitude
                    if d < nearestDist then nearest, nearestDist = coin, d end
                else
                    Farm.activeCoins[coin] = nil
                end
            end
            if nearest and not nearest:FindFirstChild("CoinVisual") then
                Farm.activeCoins[nearest] = nil
                nearest = nil
            end
            Farm.currentTarget = nearest
        end
    end)
end

local function farmStartEngine()
    farmCleanup()
    farmSetupVelocity()
    farmInitCoins()
    Farm.noCoinsStartTime = nil
    if Farm.enabled and not Farm.bagIsFull then farmNoclipStart() end
    Farm.connections["heartbeat"] = RunService.Heartbeat:Connect(function()
        if not Farm.enabled or Farm.bagIsFull or Farm.isWaitingForCoins
        or not farmRoot or not farmRoot.Parent
        or not farmHuman or farmHuman.Health <= 0 then
            farmStopMovement()
            return
        end
        local target = Farm.currentTarget
        if target and target.Parent and not Farm.blacklistedCoins[target] then
            Farm.noCoinsStartTime = nil
            local tPos = target.Position
            local rPos = farmRoot.Position
            local dist = (tPos - rPos).Magnitude
            if dist <= 1.2 then
                farmRoot.CFrame = CFrame.new(tPos)
                farmStopMovement()
                Farm.hasCollectedThisLife     = true
                Farm.blacklistedCoins[target] = true
                Farm.activeCoins[target]      = nil
                Farm.currentTarget            = nil
            else
                if Farm.linearVelocity then
                    Farm.linearVelocity.Enabled        = true
                    Farm.linearVelocity.VectorVelocity = (tPos - rPos).Unit * Config.Farm.Speed
                end
            end
        else
            farmStopMovement()
            if Farm.hasCollectedThisLife then
                if not Farm.noCoinsStartTime then
                    Farm.noCoinsStartTime = os.clock()
                elseif os.clock() - Farm.noCoinsStartTime >= Config.Farm.ResetDelay then
                    Farm.noCoinsStartTime = nil
                    farmCleanup()
                    if farmHuman then farmHuman.Health = 0 end
                end
            else
                Farm.noCoinsStartTime = nil
            end
        end
    end)
end

local function farmLoad()
    if Farm.isLoaded then
        farmCleanup()
        farmRemoveVelocity()
        if Farm.targetThread then task.cancel(Farm.targetThread) Farm.targetThread = nil end
    end
    Farm.isLoaded             = true
    Farm.bagIsFull            = false
    Farm.isWaitingForCoins    = false
    Farm.blacklistedCoins     = {}
    Farm.noCoinsStartTime     = nil
    Farm.hasCollectedThisLife = false
    farmChar  = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    farmRoot  = farmChar:WaitForChild("HumanoidRootPart")
    farmHuman = farmChar:WaitForChild("Humanoid")
    farmStartTargetFinder()
    farmStartEngine()
    if Farm.charConn then Farm.charConn:Disconnect() end
    Farm.charConn = LocalPlayer.CharacterAdded:Connect(function(newChar)
        farmCleanup()
        farmRemoveVelocity()
        farmChar  = newChar
        farmRoot  = farmChar:WaitForChild("HumanoidRootPart")
        farmHuman = farmChar:WaitForChild("Humanoid")
        Farm.blacklistedCoins     = {}
        Farm.noCoinsStartTime     = nil
        Farm.hasCollectedThisLife = false
        Farm.bagIsFull            = false
        Farm.isWaitingForCoins    = false
        task.wait(1.5)
        if Farm.isLoaded and Farm.enabled then farmStartEngine() end
    end)
end

local CoinsLeft  = Tabs.Coins:AddLeftGroupbox("Auto Farm")
local CoinsRight = Tabs.Coins:AddRightGroupbox("Quick Collect")

CoinsLeft:AddToggle("CoinFarm", { Text = "Coin Auto Farm", Default = Config.Farm.Default })
Toggles.CoinFarm:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    Farm.enabled = val
    if val then
        farmLoad()
    else
        farmStopMovement()
        farmNoclipStop()
        Farm.noCoinsStartTime = nil
    end
end)

CoinsRight:AddToggle("CoinMagnet", { Text = "Coin Magnet", Default = Config.Misc.CoinMagnetDefault })
Toggles.CoinMagnet:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    if State.Connections["CoinMagnet"] then
        State.Connections["CoinMagnet"]:Disconnect()
        State.Connections["CoinMagnet"] = nil
    end
    if not val then return end
    State.Connections["CoinMagnet"] = RunService.Heartbeat:Connect(function(dt)
        local target = RootPart.CFrame.Position
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if (obj.Name == "Coin" or obj.Name == "GoldCoin") and obj:IsA("BasePart") then
                obj.CFrame = obj.CFrame:Lerp(CFrame.new(target), math.min(dt * 18, 1))
            end
        end
    end)
end)

local ToolsLeft  = Tabs.Tools:AddLeftGroupbox("Role Tools")
local ToolsRight = Tabs.Tools:AddRightGroupbox("Utility")

ToolsLeft:AddButton({ Text = "Teleport to Dropped Gun", Func = function()
    ASMR.play("button")
    local map = getMap()
    if not map then return end
    local gunDrop = map:FindFirstChild("GunDrop")
    if not gunDrop then return end
    local prevCF = LocalPlayer.Character and LocalPlayer.Character:GetPivot()
    if not prevCF then return end
    LocalPlayer.Character:PivotTo(gunDrop:GetPivot())
    LocalPlayer.Backpack.ChildAdded:Wait()
    task.wait(0.05)
    LocalPlayer.Character:PivotTo(prevCF)
end })

ToolsLeft:AddToggle("AutoGetGun", { Text = "Auto Grab Dropped Gun", Default = false })
Toggles.AutoGetGun:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    Config.Misc.AutoGetDroppedGun = val
    if State.Connections["AutoGetGun"] then
        State.Connections["AutoGetGun"]:Disconnect()
        State.Connections["AutoGetGun"] = nil
    end
    if not val then return end
    State.Connections["AutoGetGun"] = Workspace.DescendantAdded:Connect(function(obj)
        if obj.Name ~= "GunDrop" then return end
        if not Config.Misc.AutoGetDroppedGun then return end
        task.spawn(function()
            task.wait(0.1)
            local char = LocalPlayer.Character
            if not char then return end
            local prevCF = char:GetPivot()
            char:PivotTo(obj:GetPivot())
            LocalPlayer.Backpack.ChildAdded:Wait()
            task.wait(0.05)
            char:PivotTo(prevCF)
        end)
    end)
end)

ToolsLeft:AddButton({ Text = "Teleport to Lobby", Func = function()
    ASMR.play("button")
    if LocalPlayer.Character then
        LocalPlayer.Character:MoveTo(Vector3.new(1.6, -65.7, 2.4))
    end
end })

local clickTPEnabled = false
local clickTPConn    = nil
local tapTPConn      = nil

local function doClickTP(position)
    local char = LocalPlayer.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local rayResult = Workspace:Raycast(
        position + Vector3.new(0, 5, 0),
        Vector3.new(0, -50, 0),
        RaycastParams.new()
    )
    local landPos = rayResult and rayResult.Position or position
    root.CFrame = CFrame.new(landPos + Vector3.new(0, 3, 0))
end

ToolsLeft:AddToggle("ClickTP", { Text = "Click / Tap Teleport", Default = false })
Toggles.ClickTP:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    clickTPEnabled = val

    if clickTPConn then clickTPConn:Disconnect() clickTPConn = nil end
    if tapTPConn   then tapTPConn:Disconnect()   tapTPConn  = nil end
    if not val then return end

    clickTPConn = UserInputService.InputBegan:Connect(function(input, gpe)
        if gpe then return end
        if input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
        if not clickTPEnabled then return end
        local unitRay = Camera:ScreenPointToRay(input.Position.X, input.Position.Y)
        local rayResult = Workspace:Raycast(unitRay.Origin, unitRay.Direction * 1000, RaycastParams.new())
        if rayResult then doClickTP(rayResult.Position) end
    end)

    tapTPConn = UserInputService.TouchTap:Connect(function(positions)
        if not clickTPEnabled then return end
        local pos = positions[1]
        if not pos then return end
        local unitRay = Camera:ScreenPointToRay(pos.X, pos.Y)
        local rayResult = Workspace:Raycast(unitRay.Origin, unitRay.Direction * 1000, RaycastParams.new())
        if rayResult then doClickTP(rayResult.Position) end
    end)
end)

ToolsLeft:AddButton({ Text = "Teleport to Map", Func = function()
    ASMR.play("button")
    local map = getMap()
    if not map then return end
    local spawns = map:FindFirstChild("Spawns")
    if not spawns then return end
    local spawnList = spawns:GetChildren()
    if #spawnList == 0 then return end
    local pick = spawnList[math.random(1, #spawnList)]
    if LocalPlayer.Character then
        LocalPlayer.Character:MoveTo(pick.Position)
    end
end })

ToolsLeft:AddButton({ Text = "Fling Sheriff", Func = function()
    ASMR.play("button")
    local sheriff = findSheriff()
    if not sheriff or sheriff == LocalPlayer then return end
    local char = sheriff.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local myChar = LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not myRoot then return end
    local orig = myRoot.CFrame
    myRoot.CFrame = root.CFrame
    myRoot.AssemblyLinearVelocity  = Vector3.new(
        math.random(-1,1) * 500, math.random(300,600), math.random(-1,1) * 500
    )
    myRoot.AssemblyAngularVelocity = Vector3.new(
        math.random(50,120), math.random(50,120), math.random(50,120)
    )
    task.delay(0.1, function()
        pcall(function() myRoot.CFrame = orig end)
    end)
end })

ToolsLeft:AddButton({ Text = "Fling Murderer", Func = function()
    ASMR.play("button")
    local murd = findMurderer()
    if not murd or murd == LocalPlayer then return end
    local char = murd.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local myChar = LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not myRoot then return end
    local orig = myRoot.CFrame
    myRoot.CFrame = root.CFrame
    myRoot.AssemblyLinearVelocity  = Vector3.new(
        math.random(-1,1) * 500, math.random(300,600), math.random(-1,1) * 500
    )
    myRoot.AssemblyAngularVelocity = Vector3.new(
        math.random(50,120), math.random(50,120), math.random(50,120)
    )
    task.delay(0.1, function()
        pcall(function() myRoot.CFrame = orig end)
    end)
end })

ToolsRight:AddButton({ Text = "Chat Reveal Roles", Func = function()
    ASMR.play("button")
    local murd = findMurderer()
    local sher = findSheriff()
    local murdName = murd and murd.Name or "unknown"
    local sherName = sher and sher.Name or "unknown"
    local msg = "Murderer: " .. murdName .. " | Sheriff: " .. sherName .. " | Scarlet"
    pcall(function()
        local channels = TextChatService:WaitForChild("TextChannels"):GetChildren()
        for _, ch in ipairs(channels) do
            if ch.Name ~= "RBXSystem" then
                ch:SendAsync(msg)
                break
            end
        end
    end)
end })

ToolsRight:AddButton({ Text = "Copy Murderer Name", Func = function()
    ASMR.play("button")
    local murd = findMurderer()
    if murd and setclipboard then setclipboard(murd.Name) end
end })

ToolsRight:AddButton({ Text = "Copy Sheriff Name", Func = function()
    ASMR.play("button")
    local sher = findSheriff()
    if sher and setclipboard then setclipboard(sher.Name) end
end })

local roundTimerGui  = nil
local roundTimerTask = nil
ToolsRight:AddToggle("RoundTimer", { Text = "Round Timer Overlay", Default = false })
Toggles.RoundTimer:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    if roundTimerGui then roundTimerGui:Destroy() roundTimerGui = nil end
    if roundTimerTask then task.cancel(roundTimerTask) roundTimerTask = nil end
    if not val then return end
    roundTimerGui = Instance.new("ScreenGui")
    roundTimerGui.Name         = "SSRoundTimer"
    roundTimerGui.ResetOnSpawn = false
    pcall(function()
        if gethui then roundTimerGui.Parent = gethui()
        else roundTimerGui.Parent = LocalPlayer.PlayerGui end
    end)
    if not roundTimerGui.Parent then roundTimerGui.Parent = LocalPlayer.PlayerGui end
    local lbl = Instance.new("TextLabel", roundTimerGui)
    lbl.BackgroundTransparency = 1
    lbl.AnchorPoint            = Vector2.new(0.5, 0)
    lbl.Position               = UDim2.fromScale(0.5, 0.04)
    lbl.Size                   = UDim2.fromOffset(220, 38)
    lbl.Font                   = Enum.Font.GothamBold
    lbl.TextSize               = 20
    lbl.TextColor3             = Color3.fromRGB(255, 255, 255)
    lbl.TextStrokeTransparency = 0.3
    lbl.Text                   = "00:00"
    roundTimerTask = task.spawn(function()
        while val do
            task.wait(0.5)
            pcall(function()
                local timerPart = Workspace:FindFirstChild("RoundTimerPart")
                if not timerPart then lbl.Text = "--:--" return end
                local secs = timerPart:GetAttribute("Time") or 0
                if secs == -1 then lbl.Text = "--:--" return end
                lbl.Text = string.format("%d:%02d", math.floor(secs / 60), secs % 60)
            end)
        end
    end)
end)

local MiscLeft  = Tabs.Misc:AddLeftGroupbox("Utility")
local MiscRight = Tabs.Misc:AddRightGroupbox("Protection")

MiscLeft:AddToggle("ShowFPS", { Text = "FPS Counter", Default = Config.Misc.ShowFPS })
Toggles.ShowFPS:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    Config.Misc.ShowFPS = val
    local existing = LocalPlayer.PlayerGui:FindFirstChild("SSFPSCounter")
    if not val then
        if existing then existing:Destroy() end
        return
    end
    if existing then return end
    local fpsGui = Instance.new("ScreenGui")
    fpsGui.Name         = "SSFPSCounter"
    fpsGui.ResetOnSpawn = false
    pcall(function()
        if gethui then fpsGui.Parent = gethui()
        else fpsGui.Parent = LocalPlayer.PlayerGui end
    end)
    if not fpsGui.Parent then fpsGui.Parent = LocalPlayer.PlayerGui end
    local lbl = Instance.new("TextLabel", fpsGui)
    lbl.BackgroundTransparency = 1
    lbl.Position               = UDim2.new(1, -90, 0, 6)
    lbl.Size                   = UDim2.new(0, 80, 0, 24)
    lbl.Font                   = Enum.Font.GothamBold
    lbl.TextSize               = 14
    lbl.TextColor3             = Color3.fromRGB(30, 200, 80)
    lbl.TextStrokeTransparency = 0.4
    lbl.TextXAlignment         = Enum.TextXAlignment.Right
    local frames, sec = 0, os.clock()
    RunService.RenderStepped:Connect(function()
        if not Config.Misc.ShowFPS then lbl.Visible = false return end
        lbl.Visible = true
        frames += 1
        if os.clock() - sec >= 1 then
            lbl.Text = tostring(frames) .. " FPS"
            frames, sec = 0, os.clock()
        end
    end)
end)

MiscLeft:AddToggle("ShowPing", { Text = "Ping Counter", Default = false })
Toggles.ShowPing:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    local existing = LocalPlayer.PlayerGui:FindFirstChild("SSPingCounter")
    if not val then
        if existing then existing:Destroy() end
        return
    end
    if existing then return end
    local pingGui = Instance.new("ScreenGui")
    pingGui.Name         = "SSPingCounter"
    pingGui.ResetOnSpawn = false
    pcall(function()
        if gethui then pingGui.Parent = gethui()
        else pingGui.Parent = LocalPlayer.PlayerGui end
    end)
    if not pingGui.Parent then pingGui.Parent = LocalPlayer.PlayerGui end
    local lbl = Instance.new("TextLabel", pingGui)
    lbl.BackgroundTransparency = 1
    lbl.Position               = UDim2.new(1, -90, 0, 30)
    lbl.Size                   = UDim2.new(0, 80, 0, 24)
    lbl.Font                   = Enum.Font.GothamBold
    lbl.TextSize               = 14
    lbl.TextColor3             = Color3.fromRGB(255, 180, 40)
    lbl.TextStrokeTransparency = 0.4
    lbl.TextXAlignment         = Enum.TextXAlignment.Right
    lbl.Text                   = "-- ms"
    task.spawn(function()
        while pingGui and pingGui.Parent do
            local ping = math.round(LocalPlayer:GetNetworkPing() * 1000)
            if not lbl or not lbl.Parent then break end
            lbl.Text = tostring(ping) .. " ms"
            if ping < 80 then
                lbl.TextColor3 = Color3.fromRGB(30, 200, 80)
            elseif ping < 150 then
                lbl.TextColor3 = Color3.fromRGB(255, 180, 40)
            else
                lbl.TextColor3 = Color3.fromRGB(220, 60, 60)
            end
            task.wait(0.5)
        end
    end)
end)

MiscLeft:AddButton({ Text = "Server Hop", Func = function()
    ASMR.play("button")
    local placeId, jobId = game.PlaceId, game.JobId
    pcall(function()
        local data = HttpService:JSONDecode(
            game:HttpGet("https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Asc&limit=100")
        )
        if data and data.data then
            for _, srv in ipairs(data.data) do
                if srv.id ~= jobId and srv.playing < srv.maxPlayers then
                    TeleportService:TeleportToPlaceInstance(placeId, srv.id, LocalPlayer)
                    break
                end
            end
        end
    end)
end })

MiscLeft:AddButton({ Text = "Unlock All Emotes", Func = function()
    ASMR.play("button")
    local ok, db = pcall(function()
        return require(ReplicatedStorage:WaitForChild("Database"):WaitForChild("Sync"))
    end)
    if not ok or not db or not db.Emotes then return end
    local changeItem = ReplicatedStorage.Remotes.Inventory.ChangeInventoryItem
    for emoteName in pairs(db.Emotes) do
        pcall(function() firesignal(changeItem.OnClientEvent, "Emotes", emoteName, 1) end)
    end
end })

MiscLeft:AddButton({ Text = "Rejoin", Func = function()
    ASMR.play("button")
    TeleportService:Teleport(game.PlaceId, LocalPlayer)
end })

MiscLeft:AddButton({ Text = "Copy Server ID", Func = function()
    ASMR.play("button")
    setclipboard(game.JobId)
end })

MiscLeft:AddToggle("InfiniteStamina", { Text = "Infinite Stamina", Default = Config.Misc.InfiniteStamina })
Toggles.InfiniteStamina:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    if State.Connections["Stamina"] then
        State.Connections["Stamina"]:Disconnect()
        State.Connections["Stamina"] = nil
    end
    if not val then return end
    State.Connections["Stamina"] = RunService.Heartbeat:Connect(function()
        local stamina = LocalPlayer.PlayerGui:FindFirstChild("Stamina", true)
                     or LocalPlayer.PlayerGui:FindFirstChild("StaminaBar", true)
        if stamina and stamina:IsA("Frame") then
            stamina.Size = UDim2.new(1, 0, 1, 0)
        end
    end)
end)

MiscLeft:AddToggle("InfiniteJump", { Text = "Infinite Jump", Default = false })
Toggles.InfiniteJump:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    if State.Connections["InfiniteJump"] then
        State.Connections["InfiniteJump"]:Disconnect()
        State.Connections["InfiniteJump"] = nil
    end
    if not val then return end
    State.Connections["InfiniteJump"] = UserInputService.JumpRequest:Connect(function()
        if Humanoid and Humanoid.Parent then
            Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end)
end)

MiscLeft:AddToggle("AntiAFK", { Text = "Anti-AFK", Default = Config.Misc.AntiAFK })
Toggles.AntiAFK:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    if State.Connections["AntiAFK"] then
        State.Connections["AntiAFK"]:Disconnect()
        State.Connections["AntiAFK"] = nil
    end
    if not val then return end
    State.Connections["AntiAFK"] = LocalPlayer.Idled:Connect(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
    end)
end)

MiscRight:AddToggle("AntiLag", { Text = "Anti-Lag", Default = Config.Misc.AntiLag })
Toggles.AntiLag:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    if State.Connections["AntiLag"] then
        State.Connections["AntiLag"]:Disconnect()
        State.Connections["AntiLag"] = nil
    end
    if not val then
        pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic end)
        return
    end
    pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
    State.Connections["AntiLag"] = RunService.Heartbeat:Connect(function()
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Trail")
            or obj:IsA("Smoke") or obj:IsA("Sparkles") or obj:IsA("Fire") then
                pcall(function() obj.Enabled = false end)
            end
        end
    end)
end)

MiscRight:AddToggle("AntiFling", { Text = "Anti-Fling", Default = Config.Misc.AntiFling })
Toggles.AntiFling:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    if State.Connections["AntiFling"] then
        State.Connections["AntiFling"]:Disconnect()
        State.Connections["AntiFling"] = nil
    end
    if not val then return end
    State.Connections["AntiFling"] = RunService.Heartbeat:Connect(function()
        if not RootPart or not RootPart.Parent then return end
        local vel = RootPart.AssemblyLinearVelocity
        if vel.Magnitude > Config.Misc.AntiFlingVelocityThreshold then
            RootPart.AssemblyLinearVelocity  = Vector3.zero
            RootPart.AssemblyAngularVelocity = Vector3.zero
        end
        local ang = RootPart.AssemblyAngularVelocity
        if ang.Magnitude > Config.Misc.AntiFlingAngularClamp then
            RootPart.AssemblyAngularVelocity = ang.Unit * Config.Misc.AntiFlingAngularClamp
        end
    end)
end)

MiscRight:AddButton({ Text = "Fling All", Func = function()
    ASMR.play("button")
    local myChar = LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not myRoot then return end
    local orig = myRoot.CFrame
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local root = p.Character:FindFirstChild("HumanoidRootPart")
            if root then
                myRoot.CFrame = root.CFrame
                myRoot.AssemblyLinearVelocity = Vector3.new(
                    math.random(-1,1) * 500, math.random(300,600), math.random(-1,1) * 500
                )
                myRoot.AssemblyAngularVelocity = Vector3.new(
                    math.random(50,120), math.random(50,120), math.random(50,120)
                )
                task.wait(0.05)
            end
        end
    end
    task.delay(0.1, function()
        pcall(function() myRoot.CFrame = orig end)
    end)
end })

MiscRight:AddDropdown("TeleportPlayer", {
    Title  = "Teleport to Player",
    Values = (function()
        local names = {}
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer then table.insert(names, p.Name) end
        end
        return names
    end)(),
    Default = 1,
    Multi   = false,
})
Options.TeleportPlayer:OnChanged(function(name)
    local target = Players:FindFirstChild(name)
    if target and target.Character then
        local root = target.Character:FindFirstChild("HumanoidRootPart")
        if root then RootPart.CFrame = root.CFrame + Vector3.new(3, 0, 0) end
    end
end)

local MiscInvLeft = Tabs.Misc:AddLeftGroupbox("Inventory")

local weaponSpoofOwned = {}

local function buildWeaponSpoof()
    local ok, DataBase = pcall(function() return getrenv()._G.Database end)
    if not ok or not DataBase or not DataBase.Item then return false end
    weaponSpoofOwned = {}
    for i in next, DataBase.Item do
        weaponSpoofOwned[i] = math.random(Config.WeaponSpoof.Min, Config.WeaponSpoof.Max)
    end
    return true
end

MiscInvLeft:AddLabel("⚠ Weapon Spoof kills on apply to reload inventory")

MiscInvLeft:AddToggle("WeaponSpoof", { Text = "Weapon Spoof", Default = Config.WeaponSpoof.Default })
Toggles.WeaponSpoof:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    if State.Connections["WeaponSpoof"] then
        State.Connections["WeaponSpoof"]:Disconnect()
        State.Connections["WeaponSpoof"] = nil
    end
    if not val then return end
    local ok, PD = pcall(function() return getrenv()._G.PlayerData end)
    if not ok or not PD or not PD.Weapons then return end
    if not buildWeaponSpoof() then return end
    local PlayerWeapons = PD.Weapons
    game:GetService("RunService"):BindToRenderStep("InventoryUpdate", 0, function()
        PlayerWeapons.Owned = weaponSpoofOwned
    end)
    State.Connections["WeaponSpoof"] = {
        Disconnect = function()
            game:GetService("RunService"):UnbindFromRenderStep("InventoryUpdate")
        end,
    }
    task.wait(0.1)
    local char = LocalPlayer.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.Health = 0 end
    end
end)

MiscInvLeft:AddSlider("SpoofMin", {
    Title    = "Spoof Min Count",
    Default  = Config.WeaponSpoof.Min,
    Min      = 1,
    Max      = 10,
    Rounding = 1,
})
Options.SpoofMin:OnChanged(function(val)
    ASMR.play("slider")
    Config.WeaponSpoof.Min = val
    if State.Connections["WeaponSpoof"] then buildWeaponSpoof() end
end)

MiscInvLeft:AddSlider("SpoofMax", {
    Title    = "Spoof Max Count",
    Default  = Config.WeaponSpoof.Max,
    Min      = 1,
    Max      = 10,
    Rounding = 1,
})
Options.SpoofMax:OnChanged(function(val)
    ASMR.play("slider")
    Config.WeaponSpoof.Max = val
    if State.Connections["WeaponSpoof"] then buildWeaponSpoof() end
end)

local CredLeft  = Tabs.Credits:AddLeftGroupbox("Scarlet Softworks")
local CredRight = Tabs.Credits:AddRightGroupbox("Team")

CredLeft:AddLabel("Script:  Scarlet Softworks MM2")
CredLeft:AddLabel("Version: V1")
CredLeft:AddLabel("Discord: discord.gg/V59nny6FGe")
CredLeft:AddLabel("Toggle:  RightShift")
CredLeft:AddButton({ Text = "Copy Discord", Func = function() setclipboard(DiscordInvite) end })


CredRight:AddLabel("Dev:     Marcus")

ThemeManager:SetLibrary(ObsidianLib)
ThemeManager:SetFolder("ScarletSoftworks")
ThemeManager:ApplyToTab(Tabs.Settings)
ThemeManager:ApplyToTab(Tabs.Credits)

SaveManager:SetLibrary(ObsidianLib)
SaveManager:SetFolder("ScarletSoftworks/mm2")
SaveManager:BuildConfigSection(Tabs.Settings)

local SetLeft  = Tabs.Settings:AddLeftGroupbox("Config")
local SetRight = Tabs.Settings:AddRightGroupbox("Theme")

SetLeft:AddButton({ Text = "Save Config", Func = function() SaveManager:Save() end })
SetLeft:AddButton({ Text = "Load Config", Func = function() SaveManager:Load() end })
SetLeft:AddButton({ Text = "Reset Config", Func = function() SaveManager:Reset() end })

local AudioGroup = Tabs.Settings:AddLeftGroupbox("Audio")

AudioGroup:AddSlider("SFXVolume", {
    Title    = "SFX Volume",
    Default  = 35,
    Min      = 0,
    Max      = 100,
    Rounding = 1,
})
Options.SFXVolume:OnChanged(function(val)
    ASMR.setVolume(val / 100)
end)

AudioGroup:AddSlider("MusicVolume", {
    Title    = "Music Volume",
    Default  = 40,
    Min      = 0,
    Max      = 100,
    Rounding = 1,
})
Options.MusicVolume:OnChanged(function(val)
    ASMR.play("slider")
    MusicPlayer.setVolume(val / 100)
end)

AudioGroup:AddToggle("MuteSFX", { Text = "Mute Sounds", Default = false })
Toggles.MuteSFX:OnChanged(function(val)
    ASMR.mute(val)
end)

AudioGroup:AddToggle("MuteMusic", { Text = "Mute Music", Default = false })
Toggles.MuteMusic:OnChanged(function(val)
    MusicPlayer.setMute(val)
end)

local hitboxEnabled = false
local hitboxSize    = 8
local hitboxConns   = {}

local function applyHitboxes()
    for _, conn in ipairs(hitboxConns) do pcall(function() conn:Disconnect() end) end
    hitboxConns = {}
    if not hitboxEnabled then
        for _, p in ipairs(Players:GetPlayers()) do
            if p == LocalPlayer then continue end
            local char = p.Character
            if not char then continue end
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") and part:GetAttribute("SSOrigSize") then
                    part.Size = part:GetAttribute("SSOrigSize")
                    part:SetAttribute("SSOrigSize", nil)
                end
            end
        end
        return
    end

    local function expandChar(char)
        if not char then return end
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") and not part:GetAttribute("SSOrigSize") then
                part:SetAttribute("SSOrigSize", part.Size)
                part.Size = Vector3.new(hitboxSize, hitboxSize, hitboxSize)
            end
        end
    end

    for _, p in ipairs(Players:GetPlayers()) do
        if p == LocalPlayer then continue end
        expandChar(p.Character)
        local c = p.CharacterAdded:Connect(function(char)
            task.wait(0.5)
            expandChar(char)
        end)
        table.insert(hitboxConns, c)
    end

    local joined = Players.PlayerAdded:Connect(function(p)
        if p == LocalPlayer then return end
        local c = p.CharacterAdded:Connect(function(char)
            task.wait(0.5)
            expandChar(char)
        end)
        table.insert(hitboxConns, c)
    end)
    table.insert(hitboxConns, joined)
end

CombatRight:AddToggle("HitboxExpander", { Text = "Hitbox Expander", Default = false })
Toggles.HitboxExpander:OnChanged(function(val)
    ASMR.play(val and "toggle_on" or "toggle_off")
    hitboxEnabled = val
    applyHitboxes()
end)

CombatRight:AddSlider("HitboxSize", {
    Title    = "Hitbox Size",
    Default  = 8,
    Min      = 1,
    Max      = 50,
    Rounding = 1,
})
Options.HitboxSize:OnChanged(function(val)
    ASMR.play("slider")
    hitboxSize = val
    if hitboxEnabled then applyHitboxes() end
end)

LocalPlayer.CharacterAdded:Connect(function(char)
    Character = char
    RootPart  = char:WaitForChild("HumanoidRootPart")
    Humanoid  = char:WaitForChild("Humanoid")
    Humanoid.WalkSpeed = State.WalkSpeed
end)
