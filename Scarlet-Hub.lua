--[[
	Scarlet Hub
	No key system
	Discord: https://discord.gg/xcPbb5Z5P
]]

repeat task.wait() until game:IsLoaded()

local Players     = game:GetService("Players")
local TweenService= game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService  = game:GetService("RunService")
local Lighting    = game:GetService("Lighting")
local CoreGui     = game:GetService("CoreGui")
local Stats       = game:GetService("Stats")
local Workspace   = game:GetService("Workspace")

local player    = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
player.CharacterAdded:Connect(function(c) character = c end)

local DISCORD_INVITE = "https://discord.gg/xcPbb5Z5P"

local LOGO_ID = "rbxassetid://140466936910510"
pcall(function()
	if getcustomasset then
		local path = "ScarletLogo.png"
		if not isfile(path) then
			writefile(path, game:HttpGet("https://raw.githubusercontent.com/sonnyhabeeb39-eng/scarlet/main/scarlet-logo.png"))
		end
		LOGO_ID = getcustomasset(path)
	end
end)

-- =========================================================
-- WIND UI LOADER
-- =========================================================
local WindUI = loadstring(game:HttpGet(
	"https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"
))()

WindUI:SetTheme({
	Background       = Color3.fromRGB(8, 4, 4),
	Secondary        = Color3.fromRGB(18, 7, 7),
	Stroke           = Color3.fromRGB(90, 15, 15),
	Main             = Color3.fromRGB(220, 30, 30),
	MainDark         = Color3.fromRGB(140, 15, 15),
	Text             = Color3.fromRGB(255, 220, 220),
	SubText          = Color3.fromRGB(180, 110, 110),
})

-- Snapshot all existing GUIs before WindUI creates its window
local _guisBefore = {}
for _, g in ipairs(game:GetService("CoreGui"):GetChildren()) do _guisBefore[g] = true end
for _, g in ipairs(player:WaitForChild("PlayerGui"):GetChildren()) do _guisBefore[g] = true end

local Window = WindUI:CreateWindow({
	Title  = "Scarlet Hub",
	Icon   = LOGO_ID,
	Theme  = "Dark",
	Folder = "ScarletHub",
})

-- Find WindUI's ScreenGui — wait up to 3s for it to appear
local WindGui = nil
task.spawn(function()
	for _ = 1, 30 do
		task.wait(0.1)
		for _, g in ipairs(game:GetService("CoreGui"):GetChildren()) do
			if g:IsA("ScreenGui") and not _guisBefore[g] and g.Name ~= "ScarletToggleBtn" and g.Name ~= "ScarletBg" then
				WindGui = g
				-- also set DisplayOrder so our bg sits behind it
				g.DisplayOrder = 10
				break
			end
		end
		if not WindGui then
			for _, g in ipairs(player:WaitForChild("PlayerGui"):GetChildren()) do
				if g:IsA("ScreenGui") and not _guisBefore[g] and g.Name ~= "ScarletToggleBtn" and g.Name ~= "ScarletBg" then
					WindGui = g
					g.DisplayOrder = 10
					break
				end
			end
		end
		if WindGui then break end
	end
end)

-- =========================================================
-- VIDEO BACKGROUND
-- =========================================================
task.spawn(function()
	pcall(function()
		local BgGui = Instance.new("ScreenGui")
		BgGui.Name           = "ScarletBg"
		BgGui.ResetOnSpawn   = false
		BgGui.DisplayOrder   = -1000 -- keep the background behind Roblox and library UI
		BgGui.IgnoreGuiInset = true
		pcall(function() BgGui.Parent = game:GetService("CoreGui") end)
		if not BgGui.Parent then BgGui.Parent = player:WaitForChild("PlayerGui") end

		-- Black base so there's always something
		local base = Instance.new("Frame", BgGui)
		base.Size            = UDim2.new(1, 0, 1, 0)
		base.BackgroundColor3= Color3.fromRGB(0, 0, 0)
		base.BackgroundTransparency = 1 -- never paint an opaque full-screen black layer
		base.BorderSizePixel = 0
		base.ZIndex          = 1

		if getcustomasset then
			local videoPath = "ScarletBg.mp4"
			if not isfile(videoPath) then
				writefile(videoPath, game:HttpGet(
					"https://raw.githubusercontent.com/sonnyhabeeb39-eng/scarlet/main/scarlet-bg.mp4"
				))
			end
			local vid = Instance.new("VideoFrame", BgGui)
			vid.Size                   = UDim2.new(1, 0, 1, 0)
			vid.BackgroundTransparency = 1
			vid.Video                  = getcustomasset(videoPath)
			vid.Looped                 = true
			vid.ZIndex                 = 2
			task.wait(0.5)
			vid.Playing = true
		end
	end)
end)

-- =========================================================
-- DRAGGABLE CIRCLE TOGGLE BUTTON
-- =========================================================
local ToggleGui = Instance.new("ScreenGui")
ToggleGui.Name         = "ScarletToggleBtn"
ToggleGui.ResetOnSpawn = false
ToggleGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() ToggleGui.Parent = game:GetService("CoreGui") end)
if not ToggleGui.Parent then ToggleGui.Parent = player:WaitForChild("PlayerGui") end

local CircleBtn = Instance.new("ImageButton", ToggleGui)
CircleBtn.Size               = UDim2.new(0, 56, 0, 56)
CircleBtn.Position           = UDim2.new(0, 24, 0.5, -28)
CircleBtn.BackgroundColor3   = Color3.fromRGB(14, 5, 5)
CircleBtn.BorderSizePixel    = 0
CircleBtn.Image              = LOGO_ID
CircleBtn.ScaleType          = Enum.ScaleType.Fit
CircleBtn.AutoButtonColor    = false
Instance.new("UICorner", CircleBtn).CornerRadius = UDim.new(1, 0)
local circleStroke = Instance.new("UIStroke", CircleBtn)
circleStroke.Color     = Color3.fromRGB(220, 30, 30)
circleStroke.Thickness = 2.5

-- Red glow pulse
task.spawn(function()
	while CircleBtn and CircleBtn.Parent do
		TweenService:Create(circleStroke, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Transparency = 0.6}):Play()
		task.wait(1)
		TweenService:Create(circleStroke, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Transparency = 0}):Play()
		task.wait(1)
	end
end)

-- Draggable
local _cdrag, _cstart, _cpos
CircleBtn.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		_cdrag = true; _cstart = input.Position; _cpos = CircleBtn.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then _cdrag = false end
		end)
	end
end)
local _moved = false
UserInputService.InputChanged:Connect(function(input)
	if _cdrag and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local d = input.Position - _cstart
		if d.Magnitude > 4 then _moved = true end
		CircleBtn.Position = UDim2.new(_cpos.X.Scale, _cpos.X.Offset + d.X, _cpos.Y.Scale, _cpos.Y.Offset + d.Y)
	end
end)

local uiVisible = true

CircleBtn.MouseButton1Click:Connect(function()
	if _moved then _moved = false return end
	uiVisible = not uiVisible
	-- Toggle every ScreenGui that isn't ours
	local targets = {}
	for _, g in ipairs(game:GetService("CoreGui"):GetChildren()) do
		if g:IsA("ScreenGui")
		and g.Name ~= "ScarletToggleBtn"
		and g.Name ~= "ScarletBg"
		and g.Name ~= "RobloxGui"
		and not _guisBefore[g] then
			table.insert(targets, g)
		end
	end
	for _, g in ipairs(player:WaitForChild("PlayerGui"):GetChildren()) do
		if g:IsA("ScreenGui")
		and g.Name ~= "ScarletToggleBtn"
		and g.Name ~= "ScarletBg"
		and not _guisBefore[g] then
			table.insert(targets, g)
		end
	end
	for _, g in ipairs(targets) do
		g.Enabled = uiVisible
	end
	circleStroke.Color = uiVisible
		and Color3.fromRGB(220, 30, 30)
		or  Color3.fromRGB(60, 10, 10)
	CircleBtn.BackgroundTransparency = uiVisible and 0 or 0.5
end)

-- =========================================================
-- SHARED STATE
-- =========================================================
local hitboxEnabled      = false
local hitboxSize         = 7
local transparentPlayers = true
local espEnabled         = true
local hitboxData         = {}
local espData            = {}

local AutoFlickEnabled   = false
local AutoFollowEnabled  = false
local isAimbotEnabled    = false
local isAutoWallhopEnabled = false
local isInfJumpEnabled   = false
local isAntiDetectionEnabled = false
local TPWalkEnabled      = false
local TPWalkSpeed        = 0.001
local speedValue         = 16
local autoWalk           = false
local fpsBoostOn         = false
local spoofMode          = "none"

local antiAfkEnabled     = false
local charSizeValue      = 1
local isFlicking         = false
local lastTouchTimes     = {}
local isWallhopCD        = false
local isInfJumpCD        = false

-- =========================================================
-- PILL GUIs (overlay status pills — independent of WindUI)
-- =========================================================
local ParentTarget = gethui and gethui() or player:WaitForChild("PlayerGui")

local function MakeDraggablePill(frame)
	local dragging, dragInput, dragStart, startPos
	frame.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
			dragging  = true
			dragStart = input.Position
			startPos  = frame.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	frame.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement
		or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and input == dragInput then
			local d = input.Position - dragStart
			frame.Position = UDim2.new(
				startPos.X.Scale, startPos.X.Offset + d.X,
				startPos.Y.Scale, startPos.Y.Offset + d.Y
			)
		end
	end)
end

-- Auto Flick pill
local AutoFlickGui = nil
local function DestroyFlickGui()
	if AutoFlickGui then AutoFlickGui:Destroy(); AutoFlickGui = nil end
end
local function CreateFlickGui()
	if AutoFlickGui then return end
	AutoFlickGui = Instance.new("ScreenGui")
	AutoFlickGui.Name        = "AutoFlickStatusGui"
	AutoFlickGui.ResetOnSpawn = false
	AutoFlickGui.Parent      = ParentTarget
	local f = Instance.new("Frame", AutoFlickGui)
	f.Size = UDim2.new(0, 220, 0, 34)
	f.Position = UDim2.new(0.5, -110, 0.24, 0)
	f.BackgroundColor3 = Color3.fromRGB(14, 5, 5)
	f.BackgroundTransparency = 0.1
	f.BorderSizePixel = 0
	Instance.new("UICorner", f).CornerRadius = UDim.new(1, 0)
	MakeDraggablePill(f)
	local lbl = Instance.new("TextLabel", f)
	lbl.Name = "StatusLabel"
	lbl.Size = UDim2.new(1, -55, 1, 0)
	lbl.Position = UDim2.new(0, 12, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = "Auto Flick [on]"
	lbl.TextColor3 = Color3.fromRGB(255, 220, 220)
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = 13
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	local btn = Instance.new("TextButton", f)
	btn.Size = UDim2.new(0, 42, 0, 22)
	btn.Position = UDim2.new(1, -48, 0.5, -11)
	btn.BackgroundColor3 = Color3.fromRGB(220, 30, 30)
	btn.Text = "ON"
	btn.TextColor3 = Color3.new(1,1,1)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 11
	Instance.new("UICorner", btn).CornerRadius = UDim.new(1, 0)
	btn.MouseButton1Click:Connect(function()
		AutoFlickEnabled = not AutoFlickEnabled
		btn.Text = AutoFlickEnabled and "ON" or "OFF"
		btn.BackgroundColor3 = AutoFlickEnabled
			and Color3.fromRGB(220,30,30)
			or  Color3.fromRGB(60,15,15)
		lbl.Text = AutoFlickEnabled and "Auto Flick [on]" or "Auto Flick [off]"
	end)
end

-- Auto Follow pill
local FollowGui = nil
local function DestroyFollowGui()
	if FollowGui then FollowGui:Destroy(); FollowGui = nil end
end
local function CreateFollowGui()
	if FollowGui then return end
	FollowGui = Instance.new("ScreenGui")
	FollowGui.Name = "FollowStatusGui"
	FollowGui.ResetOnSpawn = false
	FollowGui.Parent = ParentTarget
	local f = Instance.new("Frame", FollowGui)
	f.Size = UDim2.new(0, 250, 0, 34)
	f.Position = UDim2.new(0.5, -125, 0.12, 0)
	f.BackgroundColor3 = Color3.fromRGB(14, 5, 5)
	f.BackgroundTransparency = 0.1
	f.BorderSizePixel = 0
	Instance.new("UICorner", f).CornerRadius = UDim.new(1, 0)
	MakeDraggablePill(f)
	local lbl = Instance.new("TextLabel", f)
	lbl.Name = "StatusLabel"
	lbl.Size = UDim2.new(1, -60, 1, 0)
	lbl.Position = UDim2.new(0, 12, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text = "Auto Follow [on]"
	lbl.TextColor3 = Color3.fromRGB(255,220,220)
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = 13
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	local btn = Instance.new("TextButton", f)
	btn.Size = UDim2.new(0, 42, 0, 22)
	btn.Position = UDim2.new(1, -48, 0.5, -11)
	btn.BackgroundColor3 = Color3.fromRGB(220, 30, 30)
	btn.Text = "ON"
	btn.TextColor3 = Color3.new(1,1,1)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 11
	Instance.new("UICorner", btn).CornerRadius = UDim.new(1, 0)
	btn.MouseButton1Click:Connect(function()
		AutoFollowEnabled = not AutoFollowEnabled
		btn.Text = AutoFollowEnabled and "ON" or "OFF"
		btn.BackgroundColor3 = AutoFollowEnabled
			and Color3.fromRGB(220,30,30)
			or  Color3.fromRGB(60,15,15)
		lbl.Text = AutoFollowEnabled and "Auto Follow [on]" or "Auto Follow [off]"
	end)
end

-- FPS/Ping pill
local FpsPingGui = Instance.new("ScreenGui")
FpsPingGui.Name        = "FpsPingGui"
FpsPingGui.ResetOnSpawn = false
FpsPingGui.Enabled     = false
FpsPingGui.Parent      = ParentTarget
local PillFrame = Instance.new("Frame", FpsPingGui)
PillFrame.Size = UDim2.new(0, 180, 0, 32)
PillFrame.Position = UDim2.new(0, 20, 0, 20)
PillFrame.BackgroundColor3 = Color3.fromRGB(14, 5, 5)
PillFrame.BackgroundTransparency = 0.1
PillFrame.BorderSizePixel = 0
Instance.new("UICorner", PillFrame).CornerRadius = UDim.new(1, 0)
MakeDraggablePill(PillFrame)
local PillLabel = Instance.new("TextLabel", PillFrame)
PillLabel.Size = UDim2.new(1, 0, 1, 0)
PillLabel.BackgroundTransparency = 1
PillLabel.Text = "FPS: -- | Ping: -- ms"
PillLabel.TextColor3 = Color3.fromRGB(255, 220, 220)
PillLabel.Font = Enum.Font.GothamBold
PillLabel.TextSize = 12

local frameCount, lastUpdate = 0, os.clock()
RunService.RenderStepped:Connect(function()
	frameCount += 1
	local now = os.clock()
	if now - lastUpdate >= 1 then
		local fps = math.floor(frameCount / (now - lastUpdate))
		frameCount, lastUpdate = 0, now
		if FpsPingGui.Enabled then
			local ping = 0
			pcall(function()
				ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
			end)
			PillLabel.Text = string.format("FPS: %d | Ping: %d ms", fps, ping)
		end
	end
end)

-- =========================================================
-- HITBOX HELPERS
-- =========================================================
local function IsAlly(char)
	if not char then return false end
	for _, v in ipairs(char:GetChildren()) do
		if v:IsA("Highlight") then
			local oc = v.OutlineColor
			if oc.G > 0.4 and oc.G > oc.R and oc.G > oc.B then return true end
		end
		if v:IsA("SelectionBox") then
			local c = v.Color3
			if c.G > 0.4 and c.G > c.R and c.G > c.B then return true end
		end
	end
	return false
end

local function clearChar(char)
	if Players:GetPlayerFromCharacter(char) == player then return end
	if hitboxData[char] then
		pcall(function()
			if hitboxData[char].box then hitboxData[char].box:Destroy() end
		end)
		if hitboxData[char].orig then
			for part, size in pairs(hitboxData[char].orig) do
				pcall(function()
					if part and part.Parent then part.Size = size end
				end)
			end
		end
		hitboxData[char] = nil
	end
	if espData[char] then
		pcall(function() espData[char].bb:Destroy() end)
		espData[char] = nil
	end
end

local function applyHitbox(char, plr)
	if plr == player then return end
	if not char or not char.Parent then return end
	if IsAlly(char) then clearChar(char) return end
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	clearChar(char)
	local orig = {}
	if not hrp:GetAttribute("SC_OrigSize") then hrp:SetAttribute("SC_OrigSize", hrp.Size) end
	orig[hrp] = hrp:GetAttribute("SC_OrigSize")
	hrp.Size = Vector3.new(hitboxSize, hitboxSize * 1.15, hitboxSize)
	local bodyParts = {
		"UpperTorso","LowerTorso","Torso",
		"Left Arm","Right Arm","Left Leg","Right Leg",
		"LeftUpperArm","RightUpperArm","LeftLowerArm","RightLowerArm",
		"LeftUpperLeg","RightUpperLeg","LeftLowerLeg","RightLowerLeg",
	}
	for _, name in ipairs(bodyParts) do
		local p = char:FindFirstChild(name)
		if p and p:IsA("BasePart") then
			if not p:GetAttribute("SC_OrigSize") then p:SetAttribute("SC_OrigSize", p.Size) end
			orig[p] = p:GetAttribute("SC_OrigSize")
			local o = p:GetAttribute("SC_OrigSize")
			p.Size = Vector3.new(
				math.max(o.X, hitboxSize * 0.55),
				math.max(o.Y, hitboxSize * 0.55),
				math.max(o.Z, hitboxSize * 0.55)
			)
		end
	end
	if transparentPlayers then
		for _, p in ipairs(char:GetDescendants()) do
			if p:IsA("BasePart") then
				p.Transparency = p.Name == "Head" and 0.08 or 0.96
			end
			if (p:IsA("Decal") or p:IsA("Texture")) and p.Parent
			and p.Parent.Name ~= "Head" then
				p.Transparency = 0.95
			end
		end
	end
	local box = Instance.new("SelectionBox")
	box.Adornee      = hrp
	box.Color3       = Color3.fromRGB(220, 30, 30)
	box.LineThickness = 0.03
	box.Transparency = 0.65
	box.Parent       = hrp
	hitboxData[char] = {box = box, orig = orig}
	if espEnabled then
		local bb = Instance.new("BillboardGui")
		bb.Name        = "SCARLET_ESP"
		bb.Adornee     = hrp
		bb.Size        = UDim2.new(0, 110, 0, 46)
		bb.StudsOffset = Vector3.new(0, 3.5, 0)
		bb.AlwaysOnTop = true
		bb.Parent      = hrp
		local hs = Instance.new("ImageLabel", bb)
		hs.Size = UDim2.new(0, 24, 0, 24)
		hs.Position = UDim2.new(0.5, -12, 0, 0)
		hs.BackgroundColor3 = Color3.fromRGB(40, 10, 10)
		hs.Image = "https://www.roblox.com/headshot-thumbnail/image?userId="
			.. plr.UserId .. "&width=100&height=100&format=png"
		Instance.new("UICorner", hs).CornerRadius = UDim.new(1, 0)
		local nl = Instance.new("TextLabel", bb)
		nl.Size = UDim2.new(1, 0, 0, 16)
		nl.Position = UDim2.new(0, 0, 0, 26)
		nl.BackgroundTransparency = 1
		nl.Text = plr.DisplayName
		nl.Font = Enum.Font.GothamBold
		nl.TextSize = 11
		nl.TextColor3 = Color3.new(1,1,1)
		nl.TextStrokeTransparency = 0.3
		espData[char] = {bb = bb}
	end
end

local function updateAll()
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr == player or not plr.Character then continue end
		local char = plr.Character
		if hitboxEnabled then
			if IsAlly(char) then clearChar(char) else applyHitbox(char, plr) end
		else
			for _, p in ipairs(char:GetDescendants()) do
				if p:IsA("BasePart") then
					if p:GetAttribute("SC_OrigSize") then p.Size = p:GetAttribute("SC_OrigSize") end
					p.Transparency = 0
				end
				if p:IsA("Decal") or p:IsA("Texture") then p.Transparency = 0 end
			end
			clearChar(char)
		end
	end
end

local function setupPlayer(plr)
	if plr == player then return end
	plr.CharacterAdded:Connect(function(char)
		task.wait(0.6)
		if hitboxEnabled then applyHitbox(char, plr) end
	end)
	if plr.Character and hitboxEnabled then
		task.spawn(function()
			task.wait(0.3)
			applyHitbox(plr.Character, plr)
		end)
	end
end

for _, p in ipairs(Players:GetPlayers()) do setupPlayer(p) end
Players.PlayerAdded:Connect(setupPlayer)
Players.PlayerRemoving:Connect(function(plr)
	if plr.Character then clearChar(plr.Character) end
end)

task.spawn(function()
	while true do task.wait(2) if hitboxEnabled then updateAll() end end
end)

-- =========================================================
-- WIND UI TABS
-- =========================================================

-- ── WELCOME ──────────────────────────────────────────────
local TabWelcome = Window:Tab({ Title = "Welcome", Icon = "home" })

TabWelcome:Button({
	Title    = "Copy Discord",
	Icon     = "message-circle",
	Callback = function()
		pcall(function() setclipboard(DISCORD_INVITE) end)
	end,
})

TabWelcome:Space()

TabWelcome:Button({
	Title    = "discord.gg/xcPbb5Z5P",
	Icon     = "hash",
	Callback = function() end,
})

-- ── HITBOX ───────────────────────────────────────────────
local TabHitbox = Window:Tab({ Title = "Hitbox", Icon = "crosshair" })

TabHitbox:Toggle({
	Title    = "Enable Hitbox (Enemies Only)",
	Value    = false,
	Callback = function(v)
		hitboxEnabled = v
		updateAll()
	end,
})

TabHitbox:Toggle({
	Title    = "Transparent Body",
	Value    = true,
	Callback = function(v)
		transparentPlayers = v
		if hitboxEnabled then updateAll() end
	end,
})

TabHitbox:Toggle({
	Title    = "ESP (Avatar + Name)",
	Value    = true,
	Callback = function(v)
		espEnabled = v
		if hitboxEnabled then updateAll() end
	end,
})

TabHitbox:Slider({
	Title = "Hitbox Size",
	Value = { Min = 3, Max = 18, Default = 7 },
	Step  = 0.5,
	Callback = function(v)
		hitboxSize = v
		if hitboxEnabled then updateAll() end
	end,
})

-- ── FEATURES ─────────────────────────────────────────────
local TabFeatures = Window:Tab({ Title = "Features", Icon = "zap" })

TabFeatures:Toggle({
	Title    = "Auto Face Nearby",
	Value    = false,
	Callback = function(v) isAimbotEnabled = v end,
})

TabFeatures:Toggle({
	Title    = "Auto Wallhop",
	Value    = false,
	Callback = function(v) isAutoWallhopEnabled = v end,
})

TabFeatures:Toggle({
	Title    = "Infinite Jump",
	Value    = false,
	Callback = function(v) isInfJumpEnabled = v end,
})

TabFeatures:Toggle({
	Title    = "Anti Detection",
	Value    = false,
	Callback = function(v) isAntiDetectionEnabled = v end,
})

TabFeatures:Space()

TabFeatures:Toggle({
	Title    = "Auto Flick",
	Value    = false,
	Callback = function(v)
		AutoFlickEnabled = v
		if v then CreateFlickGui() else DestroyFlickGui() end
	end,
})

TabFeatures:Toggle({
	Title    = "Auto Follow & Touch",
	Value    = false,
	Callback = function(v)
		AutoFollowEnabled = v
		if v then CreateFollowGui() else DestroyFollowGui() end
	end,
})

TabFeatures:Space()

TabFeatures:Toggle({
	Title    = "Anti AFK",
	Value    = false,
	Callback = function(v)
		antiAfkEnabled = v
	end,
})

TabFeatures:Slider({
	Title = "Character Size",
	Value = { Min = 50, Max = 300, Default = 100 },
	Step  = 5,
	Callback = function(v)
		charSizeValue = v / 100
		local char = player.Character
		local hum  = char and char:FindFirstChildOfClass("Humanoid")
		if hum then
			hum.BodyDepthScale.Value  = charSizeValue
			hum.BodyHeightScale.Value = charSizeValue
			hum.BodyWidthScale.Value  = charSizeValue
			hum.HeadScale.Value       = charSizeValue
		end
	end,
})

-- ── MOVEMENT ─────────────────────────────────────────────
local TabMovement = Window:Tab({ Title = "Movement", Icon = "activity" })

TabMovement:Toggle({
	Title    = "TPWalk",
	Value    = false,
	Callback = function(v) TPWalkEnabled = v end,
})

TabMovement:Slider({
	Title = "TPWalk Speed",
	Value = { Min = 1, Max = 100, Default = 10 },
	Step  = 1,
	Callback = function(v)
		TPWalkSpeed = v / 10000
	end,
})

TabMovement:Space()

TabMovement:Toggle({
	Title    = "Auto Walk",
	Value    = false,
	Callback = function(v) autoWalk = v end,
})

TabMovement:Slider({
	Title = "Walk Speed",
	Value = { Min = 16, Max = 200, Default = 16 },
	Step  = 1,
	Callback = function(v)
		speedValue = v
		local char = player.Character
		local hum  = char and char:FindFirstChildOfClass("Humanoid")
		if hum then hum.WalkSpeed = v end
	end,
})

player.CharacterAdded:Connect(function(char)
	task.wait(0.5)
	local hum = char:FindFirstChildOfClass("Humanoid")
	if hum and speedValue ~= 16 then hum.WalkSpeed = speedValue end
end)

TabMovement:Space()

TabMovement:Toggle({
	Title    = "Show FPS & Ping",
	Value    = false,
	Callback = function(v) FpsPingGui.Enabled = v end,
})

local originalLighting = {
	GlobalShadows = Lighting.GlobalShadows,
	FogEnd        = Lighting.FogEnd,
	Brightness    = Lighting.Brightness,
	EnvDiff       = Lighting.EnvironmentDiffuseScale,
	EnvSpec       = Lighting.EnvironmentSpecularScale,
	Ambient       = Lighting.Ambient,
	OutdoorAmbient= Lighting.OutdoorAmbient,
}
pcall(function()
	local atm = Lighting:FindFirstChildOfClass("Atmosphere")
	if atm then
		originalLighting.AtmDensity = atm.Density
		originalLighting.AtmHaze    = atm.Haze
		originalLighting.AtmGlare   = atm.Glare
	end
end)

TabMovement:Toggle({
	Title    = "FPS Boost",
	Value    = false,
	Callback = function(state)
		fpsBoostOn = state
		if state then
			pcall(function()
				settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			end)
			Lighting.GlobalShadows = false
			Lighting.FogEnd        = 9e9
			Lighting.Brightness    = 1
			Lighting.EnvironmentDiffuseScale  = 0
			Lighting.EnvironmentSpecularScale = 0
			for _, v in ipairs(Lighting:GetChildren()) do
				if v:IsA("BlurEffect") or v:IsA("SunRaysEffect")
				or v:IsA("BloomEffect") or v:IsA("ColorCorrectionEffect")
				or v:IsA("DepthOfFieldEffect") then
					v.Enabled = false
				end
			end
			for _, obj in ipairs(workspace:GetDescendants()) do
				if obj:IsA("ParticleEmitter") or obj:IsA("Trail")
				or obj:IsA("Smoke") or obj:IsA("Fire") then
					obj.Enabled = false
				end
			end
			pcall(function()
				local atm = Lighting:FindFirstChildOfClass("Atmosphere")
				if atm then atm.Density = 0 atm.Haze = 0 atm.Glare = 0 end
				Lighting.Ambient        = Color3.fromRGB(180,180,180)
				Lighting.OutdoorAmbient = Color3.fromRGB(180,180,180)
			end)
		else
			pcall(function()
				settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic
			end)
			Lighting.GlobalShadows = originalLighting.GlobalShadows
			Lighting.FogEnd        = originalLighting.FogEnd
			Lighting.Brightness    = originalLighting.Brightness
			Lighting.EnvironmentDiffuseScale  = originalLighting.EnvDiff
			Lighting.EnvironmentSpecularScale = originalLighting.EnvSpec
			for _, v in ipairs(Lighting:GetChildren()) do
				if v:IsA("BlurEffect") or v:IsA("SunRaysEffect")
				or v:IsA("BloomEffect") or v:IsA("ColorCorrectionEffect")
				or v:IsA("DepthOfFieldEffect") then
					v.Enabled = true
				end
			end
			pcall(function()
				local atm = Lighting:FindFirstChildOfClass("Atmosphere")
				if atm then
					atm.Density = originalLighting.AtmDensity or 0.3
					atm.Haze    = originalLighting.AtmHaze    or 0
					atm.Glare   = originalLighting.AtmGlare   or 0
				end
				Lighting.Ambient        = originalLighting.Ambient
				Lighting.OutdoorAmbient = originalLighting.OutdoorAmbient
			end)
		end
	end,
})

-- ── SPOOF ────────────────────────────────────────────────
local TabSpoof = Window:Tab({ Title = "Spoof", Icon = "shield" })

TabSpoof:Toggle({
	Title    = "Fake PC (Korea 🇰🇷)",
	Value    = false,
	Callback = function(state)
		if state then spoofMode = "pc"
		elseif spoofMode == "pc" then spoofMode = "none" end
	end,
})

TabSpoof:Toggle({
	Title    = "Fake Xbox (Canada 🇨🇦)",
	Value    = false,
	Callback = function(state)
		if state then spoofMode = "xbox"
		elseif spoofMode == "xbox" then spoofMode = "none" end
	end,
})

TabSpoof:Space()

TabSpoof:Button({
	Title    = "Apply Spoof",
	Icon     = "check",
	Callback = function()
		local mode = spoofMode == "none" and "pc" or spoofMode
		pcall(function()
			local UIS = game:GetService("UserInputService")
			local smt = getrawmetatable(UIS)
			setreadonly(smt, false)
			local oldIdx = rawget(smt, "__index")
			smt.__index = newcclosure(function(self, key)
				if mode == "pc" then
					if key == "TouchEnabled"   then return false end
					if key == "GamepadEnabled" then return false end
					if key == "KeyboardEnabled"then return true  end
					if key == "MouseEnabled"   then return true  end
				elseif mode == "xbox" then
					if key == "TouchEnabled"   then return false end
					if key == "GamepadEnabled" then return true  end
					if key == "KeyboardEnabled"then return false end
					if key == "MouseEnabled"   then return false end
				end
				return type(oldIdx) == "function" and oldIdx(self, key) or oldIdx[key]
			end)
			setreadonly(smt, true)
		end)
		pcall(function()
			local GuiService = game:GetService("GuiService")
			local gmt = getrawmetatable(GuiService)
			setreadonly(gmt, false)
			local oldG = rawget(gmt, "__index")
			gmt.__index = newcclosure(function(self, key)
				if key == "IsTenFootInterface" then return mode == "xbox" end
				return type(oldG) == "function" and oldG(self, key) or oldG[key]
			end)
			setreadonly(gmt, true)
		end)
		pcall(function()
			if setfflag then
				setfflag("CountryCode", mode == "pc" and "KR" or "CA")
				if mode == "pc" then
					setfflag("DFIntTaskSchedulerTargetFps", "60")
					setfflag("FFlagDebugGraphicsPreferD3D11", "True")
				end
			end
		end)
	end,
})

-- =========================================================
-- RUNTIME LOOPS
-- =========================================================
local wallRayParams = RaycastParams.new()
wallRayParams.FilterType = Enum.RaycastFilterType.Exclude

local function checkWallTouch()
	local char = player.Character
	local hrp  = char and char:FindFirstChild("HumanoidRootPart")
	if not hrp then return false end
	wallRayParams.FilterDescendantsInstances = {char}
	for _, dir in ipairs({
		hrp.CFrame.LookVector, -hrp.CFrame.LookVector,
		hrp.CFrame.RightVector,-hrp.CFrame.RightVector,
	}) do
		local r = workspace:Raycast(hrp.Position, dir * 3.2, wallRayParams)
		if r and r.Instance and r.Instance.CanCollide then return true end
	end
	return false
end

local isCurrentlyTouchingWall = false

RunService.RenderStepped:Connect(function()
	isCurrentlyTouchingWall = checkWallTouch()

	-- Auto Face
	if isAimbotEnabled and not isCurrentlyTouchingWall then
		local myChar = player.Character
		local hrp    = myChar and myChar:FindFirstChild("HumanoidRootPart")
		if hrp then
			local closest, dist = nil, math.huge
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= player and p.Character then
					local tHRP = p.Character:FindFirstChild("HumanoidRootPart")
					if tHRP then
						local d = (hrp.Position - tHRP.Position).Magnitude
						if d < dist then dist = d closest = tHRP end
					end
				end
			end
			if closest then
				hrp.CFrame = CFrame.new(hrp.Position,
					Vector3.new(closest.Position.X, hrp.Position.Y, closest.Position.Z))
			end
		end
	end

	-- Auto Follow
	if AutoFollowEnabled and FollowGui then
		local sframe = FollowGui:FindFirstChild("StatusFrame")
		local lbl    = sframe and sframe:FindFirstChild("StatusLabel")
		local char   = player.Character
		if char then
			local hum = char:FindFirstChildOfClass("Humanoid")
			local hrp = char:FindFirstChild("HumanoidRootPart")
			if hum and hrp then
				if hum.MoveDirection.Magnitude > 0.05 then
					if lbl then lbl.Text = "Follow: Paused (Input)" end
				else
					local targetPlr, shortest = nil, math.huge
					for _, p in ipairs(Players:GetPlayers()) do
						if p ~= player and p.Character then
							local tHRP = p.Character:FindFirstChild("HumanoidRootPart")
							if tHRP then
								local d = (hrp.Position - tHRP.Position).Magnitude
								if d < shortest then shortest = d targetPlr = p end
							end
						end
					end
					if targetPlr and targetPlr.Character then
						local tHRP = targetPlr.Character:FindFirstChild("HumanoidRootPart")
						if tHRP then
							if lbl then lbl.Text = "Touching: " .. targetPlr.Name end
							hum:MoveTo(tHRP.Position)
						end
					end
				end
			end
		end
	end

	-- TPWalk
	if TPWalkEnabled then
		local char = player.Character
		local hum  = char and char:FindFirstChildOfClass("Humanoid")
		local hrp  = char and char:FindFirstChild("HumanoidRootPart")
		if hum and hrp and hum.MoveDirection.Magnitude > 0 then
			hrp.CFrame = hrp.CFrame + (hum.MoveDirection * (TPWalkSpeed * 1000) * 60 * (1/60))
		end
	end
end)

-- Auto Flick
RunService.Stepped:Connect(function()
	if not AutoFlickEnabled or isFlicking then return end
	local char = player.Character
	local hrp  = char and char:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= player and p.Character then
			local pRoot = p.Character:FindFirstChild("HumanoidRootPart")
			if pRoot and (hrp.Position - pRoot.Position).Magnitude <= 5 then
				local now = os.clock()
				if not lastTouchTimes[p] or (now - lastTouchTimes[p] > 1) then
					lastTouchTimes[p] = now
					isFlicking = true
					task.spawn(function()
						local speed, acc = 120, 0
						while acc < 90 and AutoFlickEnabled do
							local dt   = RunService.RenderStepped:Wait()
							local step = math.min(speed * dt * 60, 90 - acc)
							hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(step), 0)
							acc += step
						end
						acc = 0
						while acc < 90 and AutoFlickEnabled do
							local dt   = RunService.RenderStepped:Wait()
							local step = math.min(speed * dt * 60, 90 - acc)
							hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(-step), 0)
							acc += step
						end
						isFlicking = false
					end)
				end
			end
		end
	end
end)

-- Jump handling
UserInputService.JumpRequest:Connect(function()
	if isAutoWallhopEnabled and isCurrentlyTouchingWall and not isWallhopCD then
		isWallhopCD = true
		local char = player.Character
		local hrp  = char and char:FindFirstChild("HumanoidRootPart")
		local hum  = char and char:FindFirstChildOfClass("Humanoid")
		if hrp and hum then
			task.spawn(function()
				hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(-90), 0)
				hum:ChangeState(Enum.HumanoidStateType.Jumping)
				task.wait(0.03)
				hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(90), 0)
			end)
		end
		task.wait(0.12)
		isWallhopCD = false
	end
	if isInfJumpEnabled and not isInfJumpCD then
		isInfJumpCD = true
		local char = player.Character
		local hum  = char and char:FindFirstChildOfClass("Humanoid")
		if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
		task.wait(0.25)
		isInfJumpCD = false
	end
end)

-- Auto Walk heartbeat
local walkRayParams = RaycastParams.new()
walkRayParams.FilterType = Enum.RaycastFilterType.Exclude
local lastJump, jumpCount = 0, 0

RunService.Heartbeat:Connect(function()
	local char = player.Character
	if not char then return end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hum or not hrp then return end
	if autoWalk then hum:Move(Vector3.new(0, 0, -1), true) end
end)

-- Anti detection
local mt = getrawmetatable and getrawmetatable(game)
if mt then
	pcall(function()
		setreadonly(mt, false)
		local oldNC = mt.__namecall
		mt.__namecall = newcclosure(function(self, ...)
			local method = getnamecallmethod()
			if isAntiDetectionEnabled and self == player
			and (method == "Kick" or method == "kick") then
				warn("[SCARLET HUB] Blocked kick attempt!")
				return
			end
			return oldNC(self, ...)
		end)
		setreadonly(mt, true)
	end)
end

-- Anti AFK loop
task.spawn(function()
	while true do
		task.wait(60)
		if antiAfkEnabled then
			local VirtualUser = game:GetService("VirtualUser")
			pcall(function()
				player.Idled:Connect(function()
					if antiAfkEnabled then
						VirtualUser:CaptureController()
						VirtualUser:ClickButton2(Vector2.new())
					end
				end)
			end)
			-- fallback: simulate movement
			pcall(function()
				local char = player.Character
				local hum  = char and char:FindFirstChildOfClass("Humanoid")
				if hum then
					hum:Move(Vector3.new(0, 0, -1), true)
					task.wait(0.1)
					hum:Move(Vector3.new(0, 0, 0), true)
				end
			end)
		end
	end
end)

-- Reapply character size on respawn
player.CharacterAdded:Connect(function(char)
	task.wait(0.5)
	if charSizeValue ~= 1 then
		local hum = char:FindFirstChildOfClass("Humanoid")
		if hum then
			hum.BodyDepthScale.Value  = charSizeValue
			hum.BodyHeightScale.Value = charSizeValue
			hum.BodyWidthScale.Value  = charSizeValue
			hum.HeadScale.Value       = charSizeValue
		end
	end
end)

print("[SCARLET HUB] Loaded — discord.gg/xcPbb5Z5P")
