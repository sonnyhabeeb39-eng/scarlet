-- deob by prince

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

local ProxyLib = 
local result3 = ProxyLib.new()

local Window = result3:CreateWindow({
	Title = "Lych X Putra Hub [ V1 ]",
	Acrylic = { Enabled = false, Opacity = 0 },
	AutoLoad = false,
	AutoSave = false,
	BackgroundImage = { Active = false, Id = "rbxassetid://136182100085563" },
	ConfigPanel = {
		Acrylic = true,
		BackgroundImage = true,
		Enabled = true,
		Fps = false,
		HideNotify = true,
		Language = true,
		Ping = false,
		Profile = true,
		Theme = true
	},
	DefaultFps = false,
	DefaultPing = false,
	DefaultProfile = true,
	FloatButton = { Color = "Translucent", Icon = "rbxassetid://102468802738090", Shape = "Circle", Size = 50 },
	Language = "English",
	MaxSize = Vector2.new(900, 620),
	MinSize = Vector2.new(420, 320),
	Search = true,
	Size = Vector2.new(460, 320),
	Subtitle = "Steal An Egg",
	Theme = Color3.fromRGB(0, 200, 255),
	TitleConfig = {
		Colors = { Color3.fromRGB(80, 180, 255), Color3.fromRGB(30, 90, 255) },
		Gradient = true,
		Words = { { Text = "Lych X Putra", Colors = { Color3.fromRGB(80, 200, 255), Color3.fromRGB(0, 120, 255) } }, { Text = "Hub", Colors = { Color3.fromRGB(120, 220, 255), Color3.fromRGB(30, 90, 255) } } }
	},
	TypeUI = "Modern"
})

local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ProximityPromptService = game:GetService("ProximityPromptService")
local TeleportService = game:GetService("TeleportService")

ProximityPromptService.PromptButtonHoldBegan:Connect(function(prompt, player)
	fireproximityprompt(prompt)
end)

local Client = ReplicatedStorage:WaitForChild("Client", 5)
local EggState = Client:WaitForChild("EggState", 5)
require(EggState)
local Shared = ReplicatedStorage:WaitForChild("Shared", 5)
local Util = Shared:WaitForChild("Util", 5)
local lastShared = Util:WaitForChild("lastShared", 5)
require(lastShared)
local Shared2 = ReplicatedStorage:WaitForChild("Shared", 5)
local Remotes = Shared2:WaitForChild("Remotes", 5)
require(Remotes)
ReplicatedStorage:FindFirstChild("Packages")
local Networking = ReplicatedStorage.Packages:FindFirstChild("Networking")
Networking:FindFirstChild("RF/EggWorld/AskPlaceEgg")
ReplicatedStorage:FindFirstChild("Packages")
local Networking2 = ReplicatedStorage.Packages:FindFirstChild("Networking")
local RFEggWorldAskLiveSnapshot = Networking2:FindFirstChild("RF/EggWorld/AskLiveSnapshot")
ReplicatedStorage:FindFirstChild("Packages")
local Networking3 = ReplicatedStorage.Packages:FindFirstChild("Networking")
local RFHomesteadAskState = Networking3:FindFirstChild("RF/Homestead/AskState")
ReplicatedStorage:FindFirstChild("Packages")
local Networking4 = ReplicatedStorage.Packages:FindFirstChild("Networking")
Networking4:FindFirstChild("RF/EggWorld/AskFieldEggCarry")
ReplicatedStorage:FindFirstChild("Packages")
local Networking5 = ReplicatedStorage.Packages:FindFirstChild("Networking")
local RFEggWorldAskFieldEggSnapshot = Networking5:FindFirstChild("RF/EggWorld/AskFieldEggSnapshot")

for _, childName in ipairs({
	"RF/EggWorld/AskHatch", "RF/EggWorld/AskFinishHatch", "RE/GuardPatrol/ForestStrike",
	"SpeedTollOffer",
}) do
	ReplicatedStorage:FindFirstChild("Packages")
	local Networking6 = ReplicatedStorage.Packages:FindFirstChild("Networking")
	Networking6:FindFirstChild(childName)
end

ReplicatedStorage:FindFirstChild("Packages")
local Networking10 = ReplicatedStorage.Packages:FindFirstChild("Networking")
local RFTreadmillAskDoff = Networking10:FindFirstChild("RF/Treadmill/AskDoff")

for _, childName in ipairs({
	"RF/Treadmill/AskDon", "RF/Treadmill/AskTierRaise", "RF/Trailwear/AskPurchase",
	"RF/Trailwear/AskChoose", "RF/Trailwear/AskDoff",
}) do
	ReplicatedStorage:FindFirstChild("Packages")
	local Networking11 = ReplicatedStorage.Packages:FindFirstChild("Networking")
	Networking11:FindFirstChild(childName)
end

task.spawn(function()
	task.wait(0.5)
	task.wait(0.5)
end)

local Humanoid = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
local Lighting = game:GetService("Lighting")
local changedSignal = Lighting:GetPropertyChangedSignal("ClockTime")

changedSignal:Connect(function()
end)

local descendants = ReplicatedStorage:GetDescendants()

for i, v in ipairs(descendants) do
	v.OnClientEvent:Connect(function()
	end)
end

ReplicatedStorage.DescendantAdded:Connect(function(descendant)
	descendant.OnClientEvent:Connect(function()
	end)
end)

task.spawn(function(...)
	task.wait(1.5)

	task.spawn(function()
		RFEggWorldAskFieldEggSnapshot:InvokeServer()
	end)

	task.wait(1.5)
end)

_G._DesyncAntiRagdollHooked = true

hookmetamethod(game, "__newindex", function()
end)

local Plots = workspace:FindFirstChild("Plots")
local children = Plots:GetChildren()

for i2, v2 in ipairs(children) do
	local TreadmillBottom = v2:FindFirstChild("TreadmillBottom")
	TreadmillBottom.CanTouch = false
	TreadmillBottom.CanCollide = false
	local TreadmillUpgrade = v2:FindFirstChild("TreadmillUpgrade")
	local descendants2 = TreadmillUpgrade:GetDescendants()

	for i3, v3 in ipairs(descendants2) do
		v3.CanTouch = false
		v3.CanCollide = false
	end
end

workspace.DescendantAdded:Connect(function(descendant2)
end)

task.spawn(function(...)
	local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")
	local descendants3 = PlayerGui:GetDescendants()

	for i4, v4 in ipairs(descendants3) do
		task.spawn(function()
			local changedSignal2 = v4:GetPropertyChangedSignal("Text")

			changedSignal2:Connect(function()
			end)

			local changedSignal3 = v4:GetPropertyChangedSignal("Visible")

			changedSignal3:Connect(function()
			end)
		end, v4)
	end

	PlayerGui.DescendantAdded:Connect(function(descendant3)
		local changedSignal4 = descendant3:GetPropertyChangedSignal("Text")

		changedSignal4:Connect(function()
		end)

		local changedSignal5 = descendant3:GetPropertyChangedSignal("Visible")

		changedSignal5:Connect(function()
		end)
	end)

	task.spawn(function()
		task.wait(0.25)
		task.wait(0.25)
	end)
end)

for _, value2 in ipairs({
	0.3, 0.3, 0.08, 0.08, 0.5, 5, 4, 0.02,
}) do
	task.spawn(function()
		task.wait(value2)
		task.wait(value2)
	end)
end

RunService.Heartbeat:Connect(function(deltaTime)
	Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	local Humanoid110 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	Humanoid110.PlatformStand = false
	Humanoid110:ChangeState(Enum.HumanoidStateType.Running)
	Humanoid110.Sit = false
	Humanoid110:ChangeState(Enum.HumanoidStateType.Running)
	Players.LocalPlayer.Character:GetChildren()
end)

local Tab = Window:CreateTab({ Title = "Information", Icon = "rbxassetid://6031075938", Subtitle = "Update/Dev Info" })
local Tab2 = Window:CreateTab({ Title = "Main", Icon = "rbxassetid://6035067836", Subtitle = "Farm" })
local Tab3 = Window:CreateTab({ Title = "Egg Select", Icon = "rbxassetid://6031079158", Subtitle = "Filter" })
local Tab4 = Window:CreateTab({ Title = "Event", Icon = "rbxassetid://6031071053", Subtitle = "Event Menu" })
local Tab5 = Window:CreateTab({ Title = "Extra", Icon = "rbxassetid://6031280882", Subtitle = "Tools" })
local Tab6 = Window:CreateTab({ Title = "Settings", Icon = "rbxassetid://6031280882", Subtitle = "Config" })

Tab:CreateDiscordInvite({
	Title = "Lych X Putra Server Official",
	Description = "Join the official Lych X Putra Server for updates, announcements, support, and community.",
	Banner = "rbxassetid://101774438494641",
	Button = "Join Server",
	Icon = "rbxassetid://102468802738090",
	Link = ""
})

Tab2:CreateSection({ Text = "Auto Steal Modes" })

Tab2:CreateButton({
	Title = "Load Anti Hit Guard",
	Description = "Lych X Putra Hub utama akan otomatis di-unload dulu biar tidak tabrakan",
	Callback = function(state)
		Lighting.GlobalShadows = true

		if state then
			local children2 = Lighting:GetChildren()

			for i5, v5 in ipairs(children2) do
				v5.Enabled = true
			end

			local Terrain = workspace:FindFirstChildOfClass("Terrain")
			Terrain.Decoration = true
			local HumanoidRootPart = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart.Anchored = false
			HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid2 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart2 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks = Humanoid2:GetPlayingAnimationTracks()

			for i6, v6 in ipairs(tracks) do
				v6:Stop(0)
			end

			Humanoid2.PlatformStand = false
			Humanoid2.Sit = false
			Humanoid2:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid2:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid2:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui2 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation = PlayerGui2:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation:Destroy()
			HumanoidRootPart2.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart2.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid3 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid3:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid3:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid3:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid3:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid3:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid3:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid3:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid3:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			local descendants4 = Players.LocalPlayer.Character:GetDescendants()

			for i7, v7 in ipairs(descendants4) do
				v7.Enabled = true
				local child = v7.Part1:FindFirstChild("RigidJointWeld_" .. v7.Name)
				child:Destroy()
			end

			local descendants5 = Players.LocalPlayer.Character:GetDescendants()

			for i8, v8 in ipairs(descendants5) do
				v8.Name:sub(1, 15)
			end

			local Humanoid4 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid4:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid4:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid4:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid4:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid4:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid4:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid4:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid4:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			local descendants6 = Players.LocalPlayer.Character:GetDescendants()

			for i9, v9 in ipairs(descendants6) do
				v9.Enabled = true
				local child2 = v9.Part1:FindFirstChild("RigidJointWeld_" .. v9.Name)
				child2:Destroy()
			end

			local descendants7 = Players.LocalPlayer.Character:GetDescendants()

			for i10, v10 in ipairs(descendants7) do
				v10.Name:sub(1, 15)
			end

			local Humanoid5 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart3 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks2 = Humanoid5:GetPlayingAnimationTracks()

			for i11, v11 in ipairs(tracks2) do
				v11:Stop(0)
			end

			Humanoid5.PlatformStand = false
			Humanoid5.Sit = false
			Humanoid5:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid5:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid5:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui3 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation2 = PlayerGui3:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation2:Destroy()
			HumanoidRootPart3.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart3.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid6 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid6:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid6:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid6:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid6:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid6:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid6:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid6:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid6:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			local descendants8 = Players.LocalPlayer.Character:GetDescendants()

			for i12, v12 in ipairs(descendants8) do
				v12.Enabled = true
				local child3 = v12.Part1:FindFirstChild("RigidJointWeld_" .. v12.Name)
				child3:Destroy()
			end

			local descendants9 = Players.LocalPlayer.Character:GetDescendants()

			for i13, v13 in ipairs(descendants9) do
				v13.Name:sub(1, 15)
			end

			local descendants10 = Players.LocalPlayer.Character:GetDescendants()

			for i14, v14 in ipairs(descendants10) do
				v14.Name:sub(1, 15)
			end

			local Humanoid7 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid7:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid7:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid7:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid7:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid7:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid7:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid7:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid7:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid7:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
			Humanoid7.AutoRotate = true
			Humanoid7.WalkSpeed = Humanoid.WalkSpeed
			Humanoid7.UseJumpPower = Humanoid.UseJumpPower
			Humanoid7.JumpPower = Humanoid.JumpPower
			local HumanoidRootPart4 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart4.Anchored = false
			RunService:Set3dRenderingEnabled(true)
			local children3 = workspace:GetChildren()

			for i15, v15 in ipairs(children3) do
			end

			Window:Destroy()
			task.wait(0.35)
			
		else
			local children4 = Lighting:GetChildren()

			for i16, v16 in ipairs(children4) do
				v16.Enabled = true
			end

			local Terrain2 = workspace:FindFirstChildOfClass("Terrain")
			Terrain2.Decoration = true
			local HumanoidRootPart5 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart5.Anchored = false
			HumanoidRootPart5.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart5.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid8 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart6 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks3 = Humanoid8:GetPlayingAnimationTracks()

			for i17, v17 in ipairs(tracks3) do
				v17:Stop(0)
			end

			Humanoid8.PlatformStand = false
			Humanoid8.Sit = false
			Humanoid8:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid8:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid8:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui4 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation3 = PlayerGui4:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation3:Destroy()
			HumanoidRootPart6.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart6.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid9 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid9:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid9:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid9:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid9:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid9:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid9:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid9:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid9:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			local descendants11 = Players.LocalPlayer.Character:GetDescendants()

			for i18, v18 in ipairs(descendants11) do
				v18.Enabled = true
				local child4 = v18.Part1:FindFirstChild("RigidJointWeld_" .. v18.Name)
				child4:Destroy()
			end

			local descendants12 = Players.LocalPlayer.Character:GetDescendants()

			for i19, v19 in ipairs(descendants12) do
				v19.Name:sub(1, 15)
			end

			local Humanoid10 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid10:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid10:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid10:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid10:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid10:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid10:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid10:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid10:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			local descendants13 = Players.LocalPlayer.Character:GetDescendants()

			for i20, v20 in ipairs(descendants13) do
				v20.Enabled = true
				local child5 = v20.Part1:FindFirstChild("RigidJointWeld_" .. v20.Name)
				child5:Destroy()
			end

			local descendants14 = Players.LocalPlayer.Character:GetDescendants()

			for i21, v21 in ipairs(descendants14) do
				v21.Name:sub(1, 15)
			end

			local Humanoid11 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart7 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks4 = Humanoid11:GetPlayingAnimationTracks()

			for i22, v22 in ipairs(tracks4) do
				v22:Stop(0)
			end

			Humanoid11.PlatformStand = false
			Humanoid11.Sit = false
			Humanoid11:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid11:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid11:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui5 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation4 = PlayerGui5:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation4:Destroy()
			HumanoidRootPart7.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart7.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid12 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid12:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid12:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid12:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid12:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid12:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid12:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid12:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid12:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			local descendants15 = Players.LocalPlayer.Character:GetDescendants()

			for i23, v23 in ipairs(descendants15) do
				v23.Enabled = true
				local child6 = v23.Part1:FindFirstChild("RigidJointWeld_" .. v23.Name)
				child6:Destroy()
			end

			local descendants16 = Players.LocalPlayer.Character:GetDescendants()

			for i24, v24 in ipairs(descendants16) do
				v24.Name:sub(1, 15)
			end

			local descendants17 = Players.LocalPlayer.Character:GetDescendants()

			for i25, v25 in ipairs(descendants17) do
				v25.Name:sub(1, 15)
			end

			local Humanoid13 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid13:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid13:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid13:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid13:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid13:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid13:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid13:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid13:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid13:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
			Humanoid13.AutoRotate = true
			Humanoid13.WalkSpeed = Humanoid.WalkSpeed
			Humanoid13.UseJumpPower = Humanoid.UseJumpPower
			Humanoid13.JumpPower = Humanoid.JumpPower
			local HumanoidRootPart8 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart8.Anchored = false
			RunService:Set3dRenderingEnabled(true)
			local children5 = workspace:GetChildren()

			for i26, v26 in ipairs(children5) do
			end

			Window:Destroy()
			task.wait(0.35)
			
		end
	end
})

Tab2:CreateSection({ Text = "Speed" })

Tab2:CreateSlider({
	Title = "Speed (studs/s)",
	Default = 600,
	Max = 1000,
	Min = 100,
	Callback = function(arg9)
		writefile("Lych X PutraHub_FlightSpeed.txt", tostring(math.clamp(math.floor(tonumber(math.clamp(math.floor(arg9), 100, 1000))), 100, 1000)))
	end
})

local Toggle = Tab2:CreateToggle({
	Title = "Auto Steal (Tween)",
	Description = "Fly smoothly to steal eggs (Lych X PutraHUB engine)",
	Default = false,
	Callback = function(state)
		if state then
			local PlayerGui6 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local children6 = PlayerGui6:GetChildren()

			for i27, v27 in ipairs(children6) do
				local descendants18 = v27:GetDescendants()

				for i28, v28 in ipairs(descendants18) do
					firesignal(v28.Activated)
					RFTreadmillAskDoff:InvokeServer()
					local Humanoid14 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
					local HumanoidRootPart9 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
					local tracks5 = Humanoid14:GetPlayingAnimationTracks()

					for i29, v29 in ipairs(tracks5) do
						v29:Stop(0)
					end

					Humanoid14.PlatformStand = false
					Humanoid14.Sit = false
					Humanoid14:SetStateEnabled(Enum.HumanoidStateType.Running, true)
					Humanoid14:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
					Humanoid14:ChangeState(Enum.HumanoidStateType.Running)
					local PlayerGui7 = Players.LocalPlayer:FindFirstChild("PlayerGui")
					local SpeedGainAnimation5 = PlayerGui7:FindFirstChild("SpeedGainAnimation")
					SpeedGainAnimation5:Destroy()
					HumanoidRootPart9.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
					HumanoidRootPart9.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
					local Humanoid15 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
					Humanoid15:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
					Humanoid15:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
					Humanoid15:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
					Humanoid15:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
					Humanoid15:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
					Humanoid15:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
					Humanoid15:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
					Humanoid15:SetStateEnabled(Enum.HumanoidStateType.Running, true)
					Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
					Players.LocalPlayer.Character:FindFirstChild("Torso")
					local descendants19 = Players.LocalPlayer.Character:GetDescendants()

					for i30, v30 in ipairs(descendants19) do
						v30.Enabled = true
						local child7 = v30.Part1:FindFirstChild("RigidJointWeld_" .. v30.Name)
						child7:Destroy()
					end

					local descendants20 = Players.LocalPlayer.Character:GetDescendants()

					for i31, v31 in ipairs(descendants20) do
						v31.Name:sub(1, 15)
					end

					task.wait(0.15)
					local Humanoid16 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
					local HumanoidRootPart10 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

					task.spawn(function()
						RFTreadmillAskDoff:InvokeServer()
					end)

					local tracks6 = Humanoid16:GetPlayingAnimationTracks()

					for i32, v32 in ipairs(tracks6) do
						v32:Stop(0)
					end

					Humanoid16.PlatformStand = false
					Humanoid16.Sit = false
					Humanoid16:SetStateEnabled(Enum.HumanoidStateType.Running, true)
					Humanoid16:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
					Humanoid16:ChangeState(Enum.HumanoidStateType.Running)
					local PlayerGui8 = Players.LocalPlayer:FindFirstChild("PlayerGui")
					local SpeedGainAnimation6 = PlayerGui8:FindFirstChild("SpeedGainAnimation")
					SpeedGainAnimation6:Destroy()
					HumanoidRootPart10.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
					HumanoidRootPart10.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
					local Humanoid17 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
					Humanoid17:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
					Humanoid17:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
					Humanoid17:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
					Humanoid17:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
					Humanoid17:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
					Humanoid17:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
					Humanoid17:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
					Humanoid17:SetStateEnabled(Enum.HumanoidStateType.Running, true)
					Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
					Players.LocalPlayer.Character:FindFirstChild("Torso")
					local descendants21 = Players.LocalPlayer.Character:GetDescendants()

					for i33, v33 in ipairs(descendants21) do
						v33.Enabled = true
						local child8 = v33.Part1:FindFirstChild("RigidJointWeld_" .. v33.Name)
						child8:Destroy()
					end

					local descendants22 = Players.LocalPlayer.Character:GetDescendants()

					for i34, v34 in ipairs(descendants22) do
						v34.Name:sub(1, 15)
					end

					local HumanoidRootPart11 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
					HumanoidRootPart11.Anchored = false
					HumanoidRootPart11.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
					HumanoidRootPart11.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
					local Humanoid18 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
					local HumanoidRootPart12 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

					task.spawn(function()
						RFTreadmillAskDoff:InvokeServer()
					end)

					local tracks7 = Humanoid18:GetPlayingAnimationTracks()

					for i35, v35 in ipairs(tracks7) do
						v35:Stop(0)
					end

					Humanoid18.PlatformStand = false
					Humanoid18.Sit = false
					Humanoid18:SetStateEnabled(Enum.HumanoidStateType.Running, true)
					Humanoid18:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
					Humanoid18:ChangeState(Enum.HumanoidStateType.Running)
					local PlayerGui9 = Players.LocalPlayer:FindFirstChild("PlayerGui")
					local SpeedGainAnimation7 = PlayerGui9:FindFirstChild("SpeedGainAnimation")
					SpeedGainAnimation7:Destroy()
					HumanoidRootPart12.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
					HumanoidRootPart12.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
					local Humanoid19 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
					Humanoid19:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
					Humanoid19:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
					Humanoid19:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
					Humanoid19:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
					Humanoid19:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
					Humanoid19:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
					Humanoid19:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
					Humanoid19:SetStateEnabled(Enum.HumanoidStateType.Running, true)
					Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
					Players.LocalPlayer.Character:FindFirstChild("Torso")
					local descendants23 = Players.LocalPlayer.Character:GetDescendants()

					for i36, v36 in ipairs(descendants23) do
						v36.Enabled = true
						local child9 = v36.Part1:FindFirstChild("RigidJointWeld_" .. v36.Name)
						child9:Destroy()
					end

					local descendants24 = Players.LocalPlayer.Character:GetDescendants()

					for i37, v37 in ipairs(descendants24) do
						v37.Name:sub(1, 15)
					end

					local Humanoid20 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
					Humanoid20:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
					Humanoid20:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
					Humanoid20:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
					Humanoid20:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
					Humanoid20:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
					Humanoid20:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
					Humanoid20:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
					Humanoid20:SetStateEnabled(Enum.HumanoidStateType.Running, true)
					Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
					Players.LocalPlayer.Character:FindFirstChild("Torso")
					local descendants25 = Players.LocalPlayer.Character:GetDescendants()

					for i38, v38 in ipairs(descendants25) do
						v38.Enabled = true
						local child10 = v38.Part1:FindFirstChild("RigidJointWeld_" .. v38.Name)
						child10:Destroy()
					end

					local descendants26 = Players.LocalPlayer.Character:GetDescendants()

					for i39, v39 in ipairs(descendants26) do
						v39.Name:sub(1, 15)
					end

					local HumanoidRootPart13 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
					HumanoidRootPart13.Anchored = false
					HumanoidRootPart13.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
					HumanoidRootPart13.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
					local Humanoid21 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
					local HumanoidRootPart14 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

					task.spawn(function()
						RFTreadmillAskDoff:InvokeServer()
					end)

					local tracks8 = Humanoid21:GetPlayingAnimationTracks()

					for i40, v40 in ipairs(tracks8) do
						v40:Stop(0)
					end

					Humanoid21.PlatformStand = false
					Humanoid21.Sit = false
					Humanoid21:SetStateEnabled(Enum.HumanoidStateType.Running, true)
					Humanoid21:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
					Humanoid21:ChangeState(Enum.HumanoidStateType.Running)
					local PlayerGui10 = Players.LocalPlayer:FindFirstChild("PlayerGui")
					local SpeedGainAnimation8 = PlayerGui10:FindFirstChild("SpeedGainAnimation")
					SpeedGainAnimation8:Destroy()
					HumanoidRootPart14.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
					HumanoidRootPart14.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
					local Humanoid22 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
					Humanoid22:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
					Humanoid22:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
					Humanoid22:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
					Humanoid22:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
					Humanoid22:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
					Humanoid22:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
					Humanoid22:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
					Humanoid22:SetStateEnabled(Enum.HumanoidStateType.Running, true)
					Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
					Players.LocalPlayer.Character:FindFirstChild("Torso")
					local descendants27 = Players.LocalPlayer.Character:GetDescendants()

					for i41, v41 in ipairs(descendants27) do
						v41.Enabled = true
						local child11 = v41.Part1:FindFirstChild("RigidJointWeld_" .. v41.Name)
						child11:Destroy()
					end

					local descendants28 = Players.LocalPlayer.Character:GetDescendants()

					for i42, v42 in ipairs(descendants28) do
						v42.Name:sub(1, 15)
					end

					local Humanoid23 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
					Humanoid23:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
					Humanoid23:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
					Humanoid23:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
					Humanoid23:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
					Humanoid23:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
					Humanoid23:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
					Humanoid23:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
					Humanoid23:SetStateEnabled(Enum.HumanoidStateType.Running, true)
					Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
					Players.LocalPlayer.Character:FindFirstChild("Torso")
					local descendants29 = Players.LocalPlayer.Character:GetDescendants()

					for i43, v43 in ipairs(descendants29) do
						v43.Enabled = true
						local child12 = v43.Part1:FindFirstChild("RigidJointWeld_" .. v43.Name)
						child12:Destroy()
					end

					local descendants30 = Players.LocalPlayer.Character:GetDescendants()

					for i44, v44 in ipairs(descendants30) do
						v44.Name:sub(1, 15)
					end

					task.delay(0.06, function()
					end)
				end
			end
		else
			local Humanoid24 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart15 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks9 = Humanoid24:GetPlayingAnimationTracks()

			for i45, v45 in ipairs(tracks9) do
				v45:Stop(0)
			end

			Humanoid24.PlatformStand = false
			Humanoid24.Sit = false
			Humanoid24:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid24:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid24:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui11 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation9 = PlayerGui11:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation9:Destroy()
			HumanoidRootPart15.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart15.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid25 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid25:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid25:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid25:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid25:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid25:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid25:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid25:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid25:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			local descendants31 = Players.LocalPlayer.Character:GetDescendants()

			for i46, v46 in ipairs(descendants31) do
				v46.Enabled = true
				local child13 = v46.Part1:FindFirstChild("RigidJointWeld_" .. v46.Name)
				child13:Destroy()
			end

			local descendants32 = Players.LocalPlayer.Character:GetDescendants()

			for i47, v47 in ipairs(descendants32) do
				v47.Name:sub(1, 15)
			end

			local HumanoidRootPart16 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart16.Anchored = false
			HumanoidRootPart16.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart16.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid26 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart17 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks10 = Humanoid26:GetPlayingAnimationTracks()

			for i48, v48 in ipairs(tracks10) do
				v48:Stop(0)
			end

			Humanoid26.PlatformStand = false
			Humanoid26.Sit = false
			Humanoid26:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid26:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid26:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui12 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation10 = PlayerGui12:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation10:Destroy()
			HumanoidRootPart17.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart17.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid27 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid27:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid27:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid27:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid27:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid27:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid27:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid27:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid27:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			local descendants33 = Players.LocalPlayer.Character:GetDescendants()

			for i49, v49 in ipairs(descendants33) do
				v49.Enabled = true
				local child14 = v49.Part1:FindFirstChild("RigidJointWeld_" .. v49.Name)
				child14:Destroy()
			end

			local descendants34 = Players.LocalPlayer.Character:GetDescendants()

			for i50, v50 in ipairs(descendants34) do
				v50.Name:sub(1, 15)
			end

			local Humanoid28 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid28:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid28:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid28:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid28:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid28:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid28:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid28:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid28:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			local descendants35 = Players.LocalPlayer.Character:GetDescendants()

			for i51, v51 in ipairs(descendants35) do
				v51.Enabled = true
				local child15 = v51.Part1:FindFirstChild("RigidJointWeld_" .. v51.Name)
				child15:Destroy()
			end

			local descendants36 = Players.LocalPlayer.Character:GetDescendants()

			for i52, v52 in ipairs(descendants36) do
				v52.Name:sub(1, 15)
			end
		end
	end
})

local Toggle2 = Tab2:CreateToggle({
	Title = "Auto Steal (Teleport)",
	Description = "Warp to steal eggs rapidly (Lych X PutraHUB engine)",
	Default = false,
	Callback = function(state)
		if state then
			local Humanoid29 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart18 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks11 = Humanoid29:GetPlayingAnimationTracks()

			for i53, v53 in ipairs(tracks11) do
				v53:Stop(0)
			end

			Humanoid29.PlatformStand = false
			Humanoid29.Sit = false
			Humanoid29:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid29:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid29:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui13 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation11 = PlayerGui13:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation11:Destroy()
			HumanoidRootPart18.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart18.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid30 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid30:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid30:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid30:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid30:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid30:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid30:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid30:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid30:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			local descendants37 = Players.LocalPlayer.Character:GetDescendants()

			for i54, v54 in ipairs(descendants37) do
				v54.Enabled = true
				local child16 = v54.Part1:FindFirstChild("RigidJointWeld_" .. v54.Name)
				child16:Destroy()
			end

			local descendants38 = Players.LocalPlayer.Character:GetDescendants()

			for i55, v55 in ipairs(descendants38) do
				v55.Name:sub(1, 15)
			end

			local HumanoidRootPart19 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart19.Anchored = false
			HumanoidRootPart19.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart19.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid31 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart20 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks12 = Humanoid31:GetPlayingAnimationTracks()

			for i56, v56 in ipairs(tracks12) do
				v56:Stop(0)
			end

			Humanoid31.PlatformStand = false
			Humanoid31.Sit = false
			Humanoid31:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid31:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid31:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui14 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation12 = PlayerGui14:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation12:Destroy()
			HumanoidRootPart20.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart20.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid32 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid32:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid32:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid32:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid32:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid32:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid32:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid32:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid32:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			local descendants39 = Players.LocalPlayer.Character:GetDescendants()

			for i57, v57 in ipairs(descendants39) do
				v57.Enabled = true
				local child17 = v57.Part1:FindFirstChild("RigidJointWeld_" .. v57.Name)
				child17:Destroy()
			end

			local descendants40 = Players.LocalPlayer.Character:GetDescendants()

			for i58, v58 in ipairs(descendants40) do
				v58.Name:sub(1, 15)
			end

			local Humanoid33 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid33:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid33:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid33:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid33:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid33:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid33:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid33:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid33:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			local descendants41 = Players.LocalPlayer.Character:GetDescendants()

			for i59, v59 in ipairs(descendants41) do
				v59.Enabled = true
				local child18 = v59.Part1:FindFirstChild("RigidJointWeld_" .. v59.Name)
				child18:Destroy()
			end

			local descendants42 = Players.LocalPlayer.Character:GetDescendants()

			for i60, v60 in ipairs(descendants42) do
				v60.Name:sub(1, 15)
			end

			Toggle:Set(false)
			local HumanoidRootPart21 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart21.Anchored = false
			HumanoidRootPart21.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart21.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid34 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart22 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks13 = Humanoid34:GetPlayingAnimationTracks()

			for i61, v61 in ipairs(tracks13) do
				v61:Stop(0)
			end

			Humanoid34.PlatformStand = false
			Humanoid34.Sit = false
			Humanoid34:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid34:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid34:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui15 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation13 = PlayerGui15:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation13:Destroy()
			HumanoidRootPart22.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart22.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid35 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid35:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid35:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid35:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid35:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid35:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid35:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid35:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid35:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			local descendants43 = Players.LocalPlayer.Character:GetDescendants()

			for i62, v62 in ipairs(descendants43) do
				v62.Enabled = true
				local child19 = v62.Part1:FindFirstChild("RigidJointWeld_" .. v62.Name)
				child19:Destroy()
			end

			local descendants44 = Players.LocalPlayer.Character:GetDescendants()

			for i63, v63 in ipairs(descendants44) do
				v63.Name:sub(1, 15)
			end

			local Humanoid36 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid36:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid36:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid36:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid36:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid36:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid36:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid36:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid36:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			local descendants45 = Players.LocalPlayer.Character:GetDescendants()

			for i64, v64 in ipairs(descendants45) do
				v64.Enabled = true
				local child20 = v64.Part1:FindFirstChild("RigidJointWeld_" .. v64.Name)
				child20:Destroy()
			end

			local descendants46 = Players.LocalPlayer.Character:GetDescendants()

			for i65, v65 in ipairs(descendants46) do
				v65.Name:sub(1, 15)
			end

			task.delay(0.06, function()
				local Humanoid109 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
				Players.LocalPlayer:FindFirstChild("Backpack")
				Humanoid109:UnequipTools()
				Players.LocalPlayer.Character:GetChildren()
			end)
		else
			local Humanoid37 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart23 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks14 = Humanoid37:GetPlayingAnimationTracks()

			for i66, v66 in ipairs(tracks14) do
				v66:Stop(0)
			end

			Humanoid37.PlatformStand = false
			Humanoid37.Sit = false
			Humanoid37:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid37:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid37:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui16 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation14 = PlayerGui16:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation14:Destroy()
			HumanoidRootPart23.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart23.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid38 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid38:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid38:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid38:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid38:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid38:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid38:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid38:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid38:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			local descendants47 = Players.LocalPlayer.Character:GetDescendants()

			for i67, v67 in ipairs(descendants47) do
				v67.Enabled = true
				local child21 = v67.Part1:FindFirstChild("RigidJointWeld_" .. v67.Name)
				child21:Destroy()
			end

			local descendants48 = Players.LocalPlayer.Character:GetDescendants()

			for i68, v68 in ipairs(descendants48) do
				v68.Name:sub(1, 15)
			end

			local HumanoidRootPart24 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart24.Anchored = false
			HumanoidRootPart24.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart24.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid39 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart25 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks15 = Humanoid39:GetPlayingAnimationTracks()

			for i69, v69 in ipairs(tracks15) do
				v69:Stop(0)
			end

			Humanoid39.PlatformStand = false
			Humanoid39.Sit = false
			Humanoid39:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid39:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid39:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui17 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation15 = PlayerGui17:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation15:Destroy()
			HumanoidRootPart25.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart25.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid40 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid40:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid40:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid40:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid40:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid40:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid40:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid40:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid40:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			local descendants49 = Players.LocalPlayer.Character:GetDescendants()

			for i70, v70 in ipairs(descendants49) do
				v70.Enabled = true
				local child22 = v70.Part1:FindFirstChild("RigidJointWeld_" .. v70.Name)
				child22:Destroy()
			end

			local descendants50 = Players.LocalPlayer.Character:GetDescendants()

			for i71, v71 in ipairs(descendants50) do
				v71.Name:sub(1, 15)
			end

			local Humanoid41 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid41:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid41:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid41:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid41:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid41:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid41:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid41:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid41:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			local descendants51 = Players.LocalPlayer.Character:GetDescendants()

			for i72, v72 in ipairs(descendants51) do
				v72.Enabled = true
				local child23 = v72.Part1:FindFirstChild("RigidJointWeld_" .. v72.Name)
				child23:Destroy()
			end

			local descendants52 = Players.LocalPlayer.Character:GetDescendants()

			for i73, v73 in ipairs(descendants52) do
				v73.Name:sub(1, 15)
			end
		end
	end
})

Tab2:CreateToggle({
	Title = "Auto Steal Egg Big Size",
	Description = "Ambil egg dengan size paling besar di semua area (Tween version)",
	Default = false,
	Callback = function()
		local Humanoid42 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
		local HumanoidRootPart26 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

		task.spawn(function()
			RFTreadmillAskDoff:InvokeServer()
		end)

		local tracks16 = Humanoid42:GetPlayingAnimationTracks()

		for i74, v74 in ipairs(tracks16) do
			v74:Stop(0)
		end

		Humanoid42.PlatformStand = false
		Humanoid42.Sit = false
		Humanoid42:SetStateEnabled(Enum.HumanoidStateType.Running, true)
		Humanoid42:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
		Humanoid42:ChangeState(Enum.HumanoidStateType.Running)
		local PlayerGui18 = Players.LocalPlayer:FindFirstChild("PlayerGui")
		local SpeedGainAnimation16 = PlayerGui18:FindFirstChild("SpeedGainAnimation")
		SpeedGainAnimation16:Destroy()
		HumanoidRootPart26.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
		HumanoidRootPart26.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
		local Humanoid43 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
		Humanoid43:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
		Humanoid43:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
		Humanoid43:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
		Humanoid43:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
		Humanoid43:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
		Humanoid43:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
		Humanoid43:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
		Humanoid43:SetStateEnabled(Enum.HumanoidStateType.Running, true)
		Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		Players.LocalPlayer.Character:FindFirstChild("Torso")
		local descendants53 = Players.LocalPlayer.Character:GetDescendants()

		for i75, v75 in ipairs(descendants53) do
			v75.Enabled = true
			local child24 = v75.Part1:FindFirstChild("RigidJointWeld_" .. v75.Name)
			child24:Destroy()
		end

		local descendants54 = Players.LocalPlayer.Character:GetDescendants()

		for i76, v76 in ipairs(descendants54) do
			v76.Name:sub(1, 15)
		end

		local HumanoidRootPart27 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		HumanoidRootPart27.Anchored = false
		HumanoidRootPart27.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
		HumanoidRootPart27.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
		local Humanoid44 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
		local HumanoidRootPart28 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

		task.spawn(function()
			RFTreadmillAskDoff:InvokeServer()
		end)

		local tracks17 = Humanoid44:GetPlayingAnimationTracks()

		for i77, v77 in ipairs(tracks17) do
			v77:Stop(0)
		end

		Humanoid44.PlatformStand = false
		Humanoid44.Sit = false
		Humanoid44:SetStateEnabled(Enum.HumanoidStateType.Running, true)
		Humanoid44:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
		Humanoid44:ChangeState(Enum.HumanoidStateType.Running)
		local PlayerGui19 = Players.LocalPlayer:FindFirstChild("PlayerGui")
		local SpeedGainAnimation17 = PlayerGui19:FindFirstChild("SpeedGainAnimation")
		SpeedGainAnimation17:Destroy()
		HumanoidRootPart28.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
		HumanoidRootPart28.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
		local Humanoid45 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
		Humanoid45:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
		Humanoid45:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
		Humanoid45:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
		Humanoid45:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
		Humanoid45:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
		Humanoid45:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
		Humanoid45:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
		Humanoid45:SetStateEnabled(Enum.HumanoidStateType.Running, true)
		Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		Players.LocalPlayer.Character:FindFirstChild("Torso")
		local descendants55 = Players.LocalPlayer.Character:GetDescendants()

		for i78, v78 in ipairs(descendants55) do
			v78.Enabled = true
			local child25 = v78.Part1:FindFirstChild("RigidJointWeld_" .. v78.Name)
			child25:Destroy()
		end

		local descendants56 = Players.LocalPlayer.Character:GetDescendants()

		for i79, v79 in ipairs(descendants56) do
			v79.Name:sub(1, 15)
		end

		local Humanoid46 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
		Humanoid46:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
		Humanoid46:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
		Humanoid46:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
		Humanoid46:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
		Humanoid46:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
		Humanoid46:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
		Humanoid46:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
		Humanoid46:SetStateEnabled(Enum.HumanoidStateType.Running, true)
		Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		Players.LocalPlayer.Character:FindFirstChild("Torso")
		local descendants57 = Players.LocalPlayer.Character:GetDescendants()

		for i80, v80 in ipairs(descendants57) do
			v80.Enabled = true
			local child26 = v80.Part1:FindFirstChild("RigidJointWeld_" .. v80.Name)
			child26:Destroy()
		end

		local descendants58 = Players.LocalPlayer.Character:GetDescendants()

		for i81, v81 in ipairs(descendants58) do
			v81.Name:sub(1, 15)
		end

		Toggle:Set(false)
		Toggle2:Set(false)
		local Humanoid47 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
		Humanoid47.BreakJointsOnDeath = false
		local clone = Humanoid47:Clone()
		clone.Parent = Players.LocalPlayer.Character
		Humanoid47:Destroy()
		clone:FindFirstChildOfClass("Animator")
		workspace.CurrentCamera.CameraSubject = clone
		local Animate = Players.LocalPlayer.Character:FindFirstChild("Animate")
		Animate.Disabled = true

		task.defer(function()
			task.wait(0.05)
			Animate.Disabled = false
		end)

		clone:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
		clone:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
		clone:SetStateEnabled(Enum.HumanoidStateType.Running, true)
		clone:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
		clone.UseJumpPower = true
		clone.JumpPower = Humanoid.JumpPower
		clone:ChangeState(Enum.HumanoidStateType.Running)
		local Humanoid48 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
		Humanoid48:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
	end
})

Tab2:CreateButton({
	Title = "Get Out Treadmill",
	Callback = function(state)
		if state then
			local Humanoid49 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart29 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks18 = Humanoid49:GetPlayingAnimationTracks()

			for i82, v82 in ipairs(tracks18) do
				v82:Stop(0)
			end

			Humanoid49.PlatformStand = false
			Humanoid49.Sit = false
			Humanoid49:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid49:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid49:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui20 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation18 = PlayerGui20:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation18:Destroy()
			HumanoidRootPart29.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart29.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid50 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid50:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid50:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid50:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid50:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid50:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid50:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid50:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid50:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			Players.LocalPlayer.Character:GetDescendants()
			clone:Destroy()
			Players.LocalPlayer.Character:GetDescendants()
			local HumanoidRootPart30 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart30.Anchored = false
			HumanoidRootPart30.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart30.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid51 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart31 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks19 = Humanoid51:GetPlayingAnimationTracks()

			for i83, v83 in ipairs(tracks19) do
				v83:Stop(0)
			end

			Humanoid51.PlatformStand = false
			Humanoid51.Sit = false
			Humanoid51:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid51:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid51:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui21 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation19 = PlayerGui21:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation19:Destroy()
			HumanoidRootPart31.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart31.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid52 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid52:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid52:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid52:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid52:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid52:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid52:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid52:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid52:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			Players.LocalPlayer.Character:GetDescendants()
			Players.LocalPlayer.Character:GetDescendants()
			local Humanoid53 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid53:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid53:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid53:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid53:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid53:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid53:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid53:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid53:SetStateEnabled(Enum.HumanoidStateType.Running, true)
		else
			local Humanoid54 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart32 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks20 = Humanoid54:GetPlayingAnimationTracks()

			for i84, v84 in ipairs(tracks20) do
				v84:Stop(0)
			end

			Humanoid54.PlatformStand = false
			Humanoid54.Sit = false
			Humanoid54:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid54:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid54:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui22 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation20 = PlayerGui22:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation20:Destroy()
			HumanoidRootPart32.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart32.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid55 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid55:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid55:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid55:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid55:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid55:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid55:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid55:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid55:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			Players.LocalPlayer.Character:GetDescendants()
			Players.LocalPlayer.Character:GetDescendants()
			local HumanoidRootPart33 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart33.Anchored = false
			HumanoidRootPart33.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart33.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid56 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart34 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks21 = Humanoid56:GetPlayingAnimationTracks()

			for i85, v85 in ipairs(tracks21) do
				v85:Stop(0)
			end

			Humanoid56.PlatformStand = false
			Humanoid56.Sit = false
			Humanoid56:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid56:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid56:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui23 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation21 = PlayerGui23:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation21:Destroy()
			HumanoidRootPart34.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart34.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid57 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid57:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid57:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid57:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid57:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid57:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid57:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid57:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid57:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			Players.LocalPlayer.Character:GetDescendants()
			Players.LocalPlayer.Character:GetDescendants()
			local Humanoid58 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid58:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid58:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid58:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid58:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid58:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid58:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid58:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid58:SetStateEnabled(Enum.HumanoidStateType.Running, true)
		end

		Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		Players.LocalPlayer.Character:FindFirstChild("Torso")
		Players.LocalPlayer.Character:GetDescendants()
		Players.LocalPlayer.Character:GetDescendants()
	end
})

Tab2:CreateButton({
	Title = "Single Steal (Teleport)",
	Description = "Steal 1 egg and return to base",
	Callback = function(state)
		if state then
			task.spawn(function(...)
				task.spawn(function()
					RFEggWorldAskFieldEggSnapshot:InvokeServer()
				end)

				local AreaEggSlotsClient = workspace:FindFirstChild("AreaEggSlotsClient")
				local children7 = AreaEggSlotsClient:GetChildren()

				for i86, v86 in ipairs(children7) do
					v86:GetPivot()
				end
			end)
		else
			task.spawn(function(...)
				task.spawn(function()
					RFEggWorldAskFieldEggSnapshot:InvokeServer()
				end)

				local AreaEggSlotsClient2 = workspace:FindFirstChild("AreaEggSlotsClient")
				local children8 = AreaEggSlotsClient2:GetChildren()

				for i87, v87 in ipairs(children8) do
					v87:GetPivot()
				end
			end)
		end
	end
})

Tab2:CreateSection({ Text = "Place & Hatch" })

Tab2:CreateButton({
	Title = "Place Egg",
	Description = "Tween home, place eggs, request hatch",
	Callback = function(state)
		if state then
			task.spawn(function(...)
				local HumanoidRootPart35 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				local Humanoid59 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
				Humanoid59.AutoRotate = false
				local Plots2 = workspace:FindFirstChild("Plots")
				RFHomesteadAskState:InvokeServer()
				RFEggWorldAskLiveSnapshot:InvokeServer()
				local children9 = Plots2:GetChildren()

				for i88, v88 in ipairs(children9) do
					v88:GetAttribute("Owner")
					v88:FindFirstChild("Owner")
					v88:FindFirstChild("OwnerUserId")
					v88:FindFirstChild("OwnerId")
					v88:FindFirstChild("UserId")
					v88:FindFirstChild("Player")
					v88:FindFirstChild("PlayerName")
				end

				local children10 = Plots2:GetChildren()

				for i89, v89 in ipairs(children10) do
					local descendants59 = v89:GetDescendants()

					for i90, v90 in ipairs(descendants59) do
						v89:FindFirstChild("CenterPoint")
						local ToUpdate = v89:FindFirstChild("ToUpdate")
						local PetArea = ToUpdate:FindFirstChild("PetArea")
						v89:FindFirstChild("TreadmillBottom")
						local SafetyFloorPad_AntiVoid = Instance.new("Part")
						SafetyFloorPad_AntiVoid.Name = "SafetyFloorPad_AntiVoid"
						SafetyFloorPad_AntiVoid.Size = Vector3.new(28, 1.5, 28)
						SafetyFloorPad_AntiVoid.Position = ((PetArea.Position + Vector3.new(0, 3.5, 0)) - Vector3.new(0, 3.2000000476837158, 0))
						SafetyFloorPad_AntiVoid.Anchored = true
						SafetyFloorPad_AntiVoid.Transparency = 1
						SafetyFloorPad_AntiVoid.CanCollide = true
						SafetyFloorPad_AntiVoid.Parent = workspace

						task.delay(20, function()
							SafetyFloorPad_AntiVoid:Destroy()
						end)

						HumanoidRootPart35.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
						HumanoidRootPart35.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
						Players.LocalPlayer.Character:GetChildren()
						local Backpack = Players.LocalPlayer:FindFirstChild("Backpack")
						local children11 = Backpack:GetChildren()

						for i91, v91 in ipairs(children11) do
						end

						HumanoidRootPart35.CFrame = CFrame.new(PetArea.Position + Vector3.new(0, 3.5, 0))
						HumanoidRootPart35.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
						HumanoidRootPart35.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
						Humanoid59.AutoRotate = true
						local Humanoid60 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
						Players.LocalPlayer:FindFirstChild("Backpack")
						Humanoid60:UnequipTools()
						Players.LocalPlayer.Character:GetChildren()
						Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
						Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
					end
				end
			end)
		else
			task.spawn(function(...)
				local HumanoidRootPart36 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				local Humanoid61 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
				Humanoid61.AutoRotate = false
				local SafetyFloorPad_AntiVoid2 = Instance.new("Part")
				SafetyFloorPad_AntiVoid2.Name = "SafetyFloorPad_AntiVoid"
				SafetyFloorPad_AntiVoid2.Size = Vector3.new(28, 1.5, 28)
				SafetyFloorPad_AntiVoid2.Position = ((PetArea.Position + Vector3.new(0, 3.5, 0)) - Vector3.new(0, 3.2000000476837158, 0))
				SafetyFloorPad_AntiVoid2.Anchored = true
				SafetyFloorPad_AntiVoid2.Transparency = 1
				SafetyFloorPad_AntiVoid2.CanCollide = true
				SafetyFloorPad_AntiVoid2.Parent = workspace

				task.delay(20, function()
					SafetyFloorPad_AntiVoid2:Destroy()
				end)

				HumanoidRootPart36.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
				HumanoidRootPart36.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
				Players.LocalPlayer.Character:GetChildren()
				local Backpack2 = Players.LocalPlayer:FindFirstChild("Backpack")
				local children12 = Backpack2:GetChildren()

				for i92, v92 in ipairs(children12) do
				end

				HumanoidRootPart36.CFrame = CFrame.new(PetArea.Position + Vector3.new(0, 3.5, 0))
				HumanoidRootPart36.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
				HumanoidRootPart36.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
				Humanoid61.AutoRotate = true
				local Humanoid62 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
				Players.LocalPlayer:FindFirstChild("Backpack")
				Humanoid62:UnequipTools()
				Players.LocalPlayer.Character:GetChildren()
				Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			end)
		end
	end
})

for _, item in ipairs({
	{ title2 = "Auto Place (Every 5)", description2 = "Return home every 5 steals to deposit", default = false },
	{ title2 = "Auto Hatch", description2 = "Continuously hatch ready eggs", default = false },
	{ title2 = "Auto Return", description2 = "Return to safe area after stealing", default = true },
}) do
	Tab2:CreateToggle({
		Title = item.title2,
		Description = item.description2,
		Default = item.default,
		Callback = function()
		end
	})
end

Tab2:CreateToggle({
	Title = "Auto Treadmill",
	Description = "Run treadmill when no eggs available",
	Default = false,
	Callback = function()
		local Plots3 = workspace:FindFirstChild("Plots")
		local children13 = Plots3:GetChildren()

		for i93, v93 in ipairs(children13) do
			local TreadmillBottom2 = v93:FindFirstChild("TreadmillBottom")
			TreadmillBottom2.CanTouch = false
			TreadmillBottom2.CanCollide = false
			local TreadmillUpgrade2 = v93:FindFirstChild("TreadmillUpgrade")
			local descendants60 = TreadmillUpgrade2:GetDescendants()

			for i94, v94 in ipairs(descendants60) do
				v94.CanTouch = false
				v94.CanCollide = false
			end
		end
	end
})

for _, item in ipairs({
	{ title2 = "Auto Upgrade Treadmill", description2 = "Auto upgrade treadmill tier" },
	{ title2 = "Auto Buy & Equip Trails", description2 = "Auto purchase best speed trail" },
	{ title2 = "Hide 'Not Enough Money'", description2 = "Suppress red warning" },
}) do
	Tab2:CreateToggle({
		Title = item.title2,
		Description = item.description2,
		Default = false,
		Callback = function()
		end
	})
end

Tab3:CreateSection({ Text = "Filter Zones & Rarities" })

Tab3:CreateDropdown({
	Title = "Target Zones",
	Description = "Pilih 'All' untuk semua area. Atau pilih kombinasi.",
	Multiple = true,
	Options = {
		"All",
		"Light Dark",
		"Titan Temple",
		"Cherry Blossom",
		"Cosmic",
		"Prehistoric",
		"Abyss Ocean",
		"Volcano",
		"Snow",
		"Jungle",
		"Desert",
		"Lake",
		"Forest"
	},
	Callback = function(state)
		if state then
			local json3 = HttpService:JSONEncode({
		alwaysCollectSecretPlus = false,
		antiAFK = true,
		autoBuyTrails = false,
		autoTreadmill = false,
		autoUpgradeTreadmill = false,
		disable3D = false,
		hideNotEnoughMoney = false,
		language = "EN",
		minRarityTier = 2,
		performanceMode = false,
		selectedRarities = {
			Common = true,
			Cosmic = true,
			Divine = true,
			Epic = true,
			Eternal = true,
			Legendary = true,
			Mythic = true,
			Rare = true,
			Secret = true,
			Uncommon = true
		},
		selectedZones = {
			["Abyss Ocean"] = true,
			["Angels & Demons"] = true,
			["Cherry Blossom"] = true,
			Cosmic = true,
			Desert = true,
			Forest = true,
			Jungle = true,
			Lake = true,
			["Light Dark"] = true,
			LightDark = true,
			Prehistoric = true,
			Snow = true,
			["Titan Temple"] = true,
			Volcano = true
		}
	})

			writefile("Lych X PutraHub_EggSelectConfig.json", json3)
		else
			local json4 = HttpService:JSONEncode({
		alwaysCollectSecretPlus = false,
		antiAFK = true,
		autoBuyTrails = false,
		autoTreadmill = false,
		autoUpgradeTreadmill = false,
		disable3D = false,
		hideNotEnoughMoney = false,
		language = "EN",
		minRarityTier = 2,
		performanceMode = false,
		selectedRarities = {
			Common = true,
			Cosmic = true,
			Divine = true,
			Epic = true,
			Eternal = true,
			Legendary = true,
			Mythic = true,
			Rare = true,
			Secret = true,
			Uncommon = true
		},
		selectedZones = {
			["Abyss Ocean"] = true,
			["Angels & Demons"] = true,
			["Cherry Blossom"] = true,
			Cosmic = true,
			Desert = true,
			Forest = true,
			Jungle = true,
			Lake = true,
			["Light Dark"] = true,
			LightDark = true,
			Prehistoric = true,
			Snow = true,
			["Titan Temple"] = true,
			Volcano = true
		}
	})

			writefile("Lych X PutraHub_EggSelectConfig.json", json4)
		end
	end
})

Tab3:CreateDropdown({
	Title = "Target Rarities",
	Description = "Pilih 'All' untuk semua rarity. Atau pilih kombinasi.",
	Multiple = true,
	Options = {
		"All",
		"Divine",
		"Eternal",
		"Secret",
		"Cosmic",
		"Mythic",
		"Legendary",
		"Epic",
		"Rare",
		"Uncommon",
		"Common"
	},
	Callback = function(state)
		if state then
			local json5 = HttpService:JSONEncode({
		alwaysCollectSecretPlus = false,
		antiAFK = true,
		autoBuyTrails = false,
		autoTreadmill = false,
		autoUpgradeTreadmill = false,
		disable3D = false,
		hideNotEnoughMoney = false,
		language = "EN",
		minRarityTier = 2,
		performanceMode = false,
		selectedRarities = {
			Common = true,
			Cosmic = true,
			Divine = true,
			Epic = true,
			Eternal = true,
			Legendary = true,
			Mythic = true,
			Rare = true,
			Secret = true,
			Uncommon = true
		},
		selectedZones = {
			["Abyss Ocean"] = true,
			["Angels & Demons"] = true,
			["Cherry Blossom"] = true,
			Cosmic = true,
			Desert = true,
			Forest = true,
			Jungle = true,
			Lake = true,
			["Light Dark"] = true,
			LightDark = true,
			Prehistoric = true,
			Snow = true,
			["Titan Temple"] = true,
			Volcano = true
		}
	})

			writefile("Lych X PutraHub_EggSelectConfig.json", json5)
		else
			local json6 = HttpService:JSONEncode({
		alwaysCollectSecretPlus = false,
		antiAFK = true,
		autoBuyTrails = false,
		autoTreadmill = false,
		autoUpgradeTreadmill = false,
		disable3D = false,
		hideNotEnoughMoney = false,
		language = "EN",
		minRarityTier = 2,
		performanceMode = false,
		selectedRarities = {
			Common = true,
			Cosmic = true,
			Divine = true,
			Epic = true,
			Eternal = true,
			Legendary = true,
			Mythic = true,
			Rare = true,
			Secret = true,
			Uncommon = true
		},
		selectedZones = {
			["Abyss Ocean"] = true,
			["Angels & Demons"] = true,
			["Cherry Blossom"] = true,
			Cosmic = true,
			Desert = true,
			Forest = true,
			Jungle = true,
			Lake = true,
			["Light Dark"] = true,
			LightDark = true,
			Prehistoric = true,
			Snow = true,
			["Titan Temple"] = true,
			Volcano = true
		}
	})

			writefile("Lych X PutraHub_EggSelectConfig.json", json6)
		end
	end
})

Tab3:CreateToggle({
	Title = "Always Steal Secret+",
	Description = "Bypass area filter untuk Secret/Eternal/Divine",
	Default = false,
	Callback = function(state)
		if state then
			local json7 = HttpService:JSONEncode({
		alwaysCollectSecretPlus = true,
		antiAFK = true,
		autoBuyTrails = false,
		autoTreadmill = false,
		autoUpgradeTreadmill = false,
		disable3D = false,
		hideNotEnoughMoney = false,
		language = "EN",
		minRarityTier = 2,
		performanceMode = false,
		selectedRarities = {
			Common = true,
			Cosmic = true,
			Divine = true,
			Epic = true,
			Eternal = true,
			Legendary = true,
			Mythic = true,
			Rare = true,
			Secret = true,
			Uncommon = true
		},
		selectedZones = {
			["Abyss Ocean"] = true,
			["Angels & Demons"] = true,
			["Cherry Blossom"] = true,
			Cosmic = true,
			Desert = true,
			Forest = true,
			Jungle = true,
			Lake = true,
			["Light Dark"] = true,
			LightDark = true,
			Prehistoric = true,
			Snow = true,
			["Titan Temple"] = true,
			Volcano = true
		}
	})

			writefile("Lych X PutraHub_EggSelectConfig.json", json7)
		else
			local json8 = HttpService:JSONEncode({
		alwaysCollectSecretPlus = false,
		antiAFK = true,
		autoBuyTrails = false,
		autoTreadmill = false,
		autoUpgradeTreadmill = false,
		disable3D = false,
		hideNotEnoughMoney = false,
		language = "EN",
		minRarityTier = 2,
		performanceMode = false,
		selectedRarities = {
			Common = true,
			Cosmic = true,
			Divine = true,
			Epic = true,
			Eternal = true,
			Legendary = true,
			Mythic = true,
			Rare = true,
			Secret = true,
			Uncommon = true
		},
		selectedZones = {
			["Abyss Ocean"] = true,
			["Angels & Demons"] = true,
			["Cherry Blossom"] = true,
			Cosmic = true,
			Desert = true,
			Forest = true,
			Jungle = true,
			Lake = true,
			["Light Dark"] = true,
			LightDark = true,
			Prehistoric = true,
			Snow = true,
			["Titan Temple"] = true,
			Volcano = true
		}
	})

			writefile("Lych X PutraHub_EggSelectConfig.json", json8)
		end
	end
})

Tab4:CreateSection({ Text = "Event Scramble" })

Tab4:CreateDropdown({
	Title = "Target Scramble HP",
	Description = "Pilih HP Scramble yang mau di-kill. (Urutan kill: HP terbesar dulu)",
	Default = { "3 / 3 HP", "5 / 5 HP", "10 / 10 HP" },
	Multiple = true,
	Options = { "3 / 3 HP", "5 / 5 HP", "10 / 10 HP", "All" },
	Callback = function(arg43)
		for i97, v97 in ipairs(arg43) do
		end
	end
})

Tab4:CreateToggle({
	Title = "Auto Kill Scramble (Fast)",
	Description = "Fly + gebuk + INSTANT SWITCH saat HP=0 (tidak tunggu visual hilang)",
	Default = false,
	Callback = function(state)
		if state then
			local Humanoid63 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart37 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks22 = Humanoid63:GetPlayingAnimationTracks()

			for i98, v98 in ipairs(tracks22) do
				v98:Stop(0)
			end

			Humanoid63.PlatformStand = false
			Humanoid63.Sit = false
			Humanoid63:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid63:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid63:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui24 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation22 = PlayerGui24:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation22:Destroy()
			HumanoidRootPart37.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart37.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid64 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid64:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid64:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid64:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid64:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid64:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid64:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid64:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid64:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			Players.LocalPlayer.Character:GetDescendants()
			Players.LocalPlayer.Character:GetDescendants()
			local HumanoidRootPart38 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart38.Anchored = false
			HumanoidRootPart38.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart38.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid65 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart39 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks23 = Humanoid65:GetPlayingAnimationTracks()

			for i99, v99 in ipairs(tracks23) do
				v99:Stop(0)
			end

			Humanoid65.PlatformStand = false
			Humanoid65.Sit = false
			Humanoid65:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid65:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid65:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui25 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation23 = PlayerGui25:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation23:Destroy()
			HumanoidRootPart39.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart39.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid66 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid66:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid66:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid66:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid66:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid66:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid66:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid66:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid66:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			Players.LocalPlayer.Character:GetDescendants()
			Players.LocalPlayer.Character:GetDescendants()
			local Humanoid67 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid67:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid67:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid67:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid67:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid67:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid67:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid67:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid67:SetStateEnabled(Enum.HumanoidStateType.Running, true)
		else
			local Humanoid68 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart40 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks24 = Humanoid68:GetPlayingAnimationTracks()

			for i100, v100 in ipairs(tracks24) do
				v100:Stop(0)
			end

			Humanoid68.PlatformStand = false
			Humanoid68.Sit = false
			Humanoid68:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid68:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid68:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui26 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation24 = PlayerGui26:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation24:Destroy()
			HumanoidRootPart40.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart40.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid69 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid69:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid69:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid69:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid69:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid69:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid69:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid69:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid69:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			Players.LocalPlayer.Character:GetDescendants()
			Players.LocalPlayer.Character:GetDescendants()
			local HumanoidRootPart41 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart41.Anchored = false
			HumanoidRootPart41.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart41.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid70 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart42 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks25 = Humanoid70:GetPlayingAnimationTracks()

			for i101, v101 in ipairs(tracks25) do
				v101:Stop(0)
			end

			Humanoid70.PlatformStand = false
			Humanoid70.Sit = false
			Humanoid70:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid70:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid70:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui27 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation25 = PlayerGui27:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation25:Destroy()
			HumanoidRootPart42.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart42.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid71 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid71:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid71:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid71:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid71:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid71:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid71:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid71:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid71:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			Players.LocalPlayer.Character:GetDescendants()
			Players.LocalPlayer.Character:GetDescendants()
			local Humanoid72 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid72:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid72:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid72:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid72:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid72:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid72:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid72:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid72:SetStateEnabled(Enum.HumanoidStateType.Running, true)
		end

		Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		Players.LocalPlayer.Character:FindFirstChild("Torso")
		Players.LocalPlayer.Character:GetDescendants()
		Players.LocalPlayer.Character:GetDescendants()
	end
})

Tab5:CreateSection({ Text = "Safety" })

Tab5:CreateToggle({
	Title = "Godmode",
	Description = "Invincible vs guards (desync)",
	Default = false,
	Callback = function(state)
		if state then
			local Humanoid73 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid73:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
		else
			local Humanoid74 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid74:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
			Players.LocalPlayer.Character:GetDescendants()
			Players.LocalPlayer.Character:GetDescendants()
			local Humanoid75 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid75:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid75:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid75:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid75:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid75:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid75:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid75:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid75:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid75:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
			Humanoid75.AutoRotate = true
			Humanoid75.WalkSpeed = Humanoid.WalkSpeed
			Humanoid75.UseJumpPower = Humanoid.UseJumpPower
			Humanoid75.JumpPower = Humanoid.JumpPower
			local HumanoidRootPart43 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart43.Anchored = false
		end
	end
})

Tab5:CreateButton({
	Title = "Get Out of Treadmill",
	Callback = function(state)
		if state then
			local Humanoid76 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart44 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks26 = Humanoid76:GetPlayingAnimationTracks()

			for i102, v102 in ipairs(tracks26) do
				v102:Stop(0)
			end

			Humanoid76.PlatformStand = false
			Humanoid76.Sit = false
			Humanoid76:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid76:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid76:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui28 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation26 = PlayerGui28:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation26:Destroy()
			HumanoidRootPart44.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart44.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid77 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid77:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid77:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid77:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid77:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid77:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid77:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid77:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid77:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			Players.LocalPlayer.Character:GetDescendants()
			Players.LocalPlayer.Character:GetDescendants()
			local HumanoidRootPart45 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart45.Anchored = false
			HumanoidRootPart45.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart45.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid78 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart46 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks27 = Humanoid78:GetPlayingAnimationTracks()

			for i103, v103 in ipairs(tracks27) do
				v103:Stop(0)
			end

			Humanoid78.PlatformStand = false
			Humanoid78.Sit = false
			Humanoid78:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid78:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid78:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui29 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation27 = PlayerGui29:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation27:Destroy()
			HumanoidRootPart46.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart46.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid79 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid79:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid79:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid79:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid79:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid79:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid79:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid79:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid79:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			Players.LocalPlayer.Character:GetDescendants()
			Players.LocalPlayer.Character:GetDescendants()
			local Humanoid80 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid80:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid80:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid80:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid80:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid80:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid80:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid80:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid80:SetStateEnabled(Enum.HumanoidStateType.Running, true)
		else
			local Humanoid81 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart47 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks28 = Humanoid81:GetPlayingAnimationTracks()

			for i104, v104 in ipairs(tracks28) do
				v104:Stop(0)
			end

			Humanoid81.PlatformStand = false
			Humanoid81.Sit = false
			Humanoid81:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid81:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid81:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui30 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation28 = PlayerGui30:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation28:Destroy()
			HumanoidRootPart47.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart47.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid82 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid82:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid82:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid82:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid82:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid82:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid82:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid82:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid82:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			Players.LocalPlayer.Character:GetDescendants()
			Players.LocalPlayer.Character:GetDescendants()
			local HumanoidRootPart48 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart48.Anchored = false
			HumanoidRootPart48.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart48.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid83 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart49 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks29 = Humanoid83:GetPlayingAnimationTracks()

			for i105, v105 in ipairs(tracks29) do
				v105:Stop(0)
			end

			Humanoid83.PlatformStand = false
			Humanoid83.Sit = false
			Humanoid83:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid83:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid83:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui31 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation29 = PlayerGui31:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation29:Destroy()
			HumanoidRootPart49.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart49.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid84 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid84:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid84:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid84:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid84:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid84:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid84:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid84:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid84:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			Players.LocalPlayer.Character:GetDescendants()
			Players.LocalPlayer.Character:GetDescendants()
			local Humanoid85 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid85:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid85:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid85:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid85:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid85:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid85:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid85:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid85:SetStateEnabled(Enum.HumanoidStateType.Running, true)
		end

		Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		Players.LocalPlayer.Character:FindFirstChild("Torso")
		Players.LocalPlayer.Character:GetDescendants()
		Players.LocalPlayer.Character:GetDescendants()
	end
})

Tab5:CreateButton({
	Title = "Reset Character State",
	Callback = function(state)
		if state then
			local HumanoidRootPart50 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart50.Anchored = false
			HumanoidRootPart50.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart50.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid86 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart51 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks30 = Humanoid86:GetPlayingAnimationTracks()

			for i106, v106 in ipairs(tracks30) do
				v106:Stop(0)
			end

			Humanoid86.PlatformStand = false
			Humanoid86.Sit = false
			Humanoid86:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid86:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid86:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui32 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation30 = PlayerGui32:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation30:Destroy()
			HumanoidRootPart51.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart51.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid87 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid87:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid87:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid87:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid87:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid87:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid87:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid87:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid87:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			Players.LocalPlayer.Character:GetDescendants()
			Players.LocalPlayer.Character:GetDescendants()
			local Humanoid88 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid88:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid88:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid88:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid88:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid88:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid88:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid88:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid88:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			Players.LocalPlayer.Character:GetDescendants()
			Players.LocalPlayer.Character:GetDescendants()
			local Humanoid89 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Players.LocalPlayer:FindFirstChild("Backpack")
			Humanoid89:UnequipTools()
			Players.LocalPlayer.Character:GetChildren()
			Players.LocalPlayer.Character:GetDescendants()
			local Humanoid90 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid90:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid90:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid90:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid90:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid90:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid90:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid90:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid90:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid90:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
			Humanoid90.AutoRotate = true
			Humanoid90.WalkSpeed = Humanoid.WalkSpeed
			Humanoid90.UseJumpPower = Humanoid.UseJumpPower
			Humanoid90.JumpPower = Humanoid.JumpPower
			local HumanoidRootPart52 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart52.Anchored = false
		else
			local HumanoidRootPart53 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart53.Anchored = false
			HumanoidRootPart53.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart53.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid91 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart54 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks31 = Humanoid91:GetPlayingAnimationTracks()

			for i107, v107 in ipairs(tracks31) do
				v107:Stop(0)
			end

			Humanoid91.PlatformStand = false
			Humanoid91.Sit = false
			Humanoid91:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid91:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid91:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui33 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation31 = PlayerGui33:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation31:Destroy()
			HumanoidRootPart54.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart54.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid92 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid92:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid92:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid92:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid92:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid92:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid92:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid92:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid92:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			Players.LocalPlayer.Character:GetDescendants()
			Players.LocalPlayer.Character:GetDescendants()
			local Humanoid93 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid93:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid93:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid93:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid93:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid93:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid93:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid93:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid93:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			Players.LocalPlayer.Character:GetDescendants()
			Players.LocalPlayer.Character:GetDescendants()
			local Humanoid94 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Players.LocalPlayer:FindFirstChild("Backpack")
			Humanoid94:UnequipTools()
			Players.LocalPlayer.Character:GetChildren()
			Players.LocalPlayer.Character:GetDescendants()
			local Humanoid95 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid95:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid95:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid95:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid95:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid95:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid95:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid95:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid95:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid95:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
			Humanoid95.AutoRotate = true
			Humanoid95.WalkSpeed = Humanoid.WalkSpeed
			Humanoid95.UseJumpPower = Humanoid.UseJumpPower
			Humanoid95.JumpPower = Humanoid.JumpPower
			local HumanoidRootPart55 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart55.Anchored = false
		end
	end
})

Tab6:CreateSection({ Text = "System" })

Tab6:CreateToggle({
	Title = "Anti AFK (Safe Mode)",
	Description = "Human-like: mouse wiggle + WASD + camera rotate, interval 90-180s (no detect)",
	Default = false,
	Callback = function(state)
		if state then
			local json9 = HttpService:JSONEncode({
		alwaysCollectSecretPlus = false,
		antiAFK = false,
		autoBuyTrails = false,
		autoTreadmill = false,
		autoUpgradeTreadmill = false,
		disable3D = false,
		hideNotEnoughMoney = false,
		language = "EN",
		minRarityTier = 2,
		performanceMode = false,
		selectedRarities = {
			Common = true,
			Cosmic = true,
			Divine = true,
			Epic = true,
			Eternal = true,
			Legendary = true,
			Mythic = true,
			Rare = true,
			Secret = true,
			Uncommon = true
		},
		selectedZones = {
			["Abyss Ocean"] = true,
			["Angels & Demons"] = true,
			["Cherry Blossom"] = true,
			Cosmic = true,
			Desert = true,
			Forest = true,
			Jungle = true,
			Lake = true,
			["Light Dark"] = true,
			LightDark = true,
			Prehistoric = true,
			Snow = true,
			["Titan Temple"] = true,
			Volcano = true
		}
	})

			writefile("Lych X PutraHub_EggSelectConfig.json", json9)

			task.spawn(function()
			end)
		else
			local json10 = HttpService:JSONEncode({
		alwaysCollectSecretPlus = false,
		antiAFK = true,
		autoBuyTrails = false,
		autoTreadmill = false,
		autoUpgradeTreadmill = false,
		disable3D = false,
		hideNotEnoughMoney = false,
		language = "EN",
		minRarityTier = 2,
		performanceMode = false,
		selectedRarities = {
			Common = true,
			Cosmic = true,
			Divine = true,
			Epic = true,
			Eternal = true,
			Legendary = true,
			Mythic = true,
			Rare = true,
			Secret = true,
			Uncommon = true
		},
		selectedZones = {
			["Abyss Ocean"] = true,
			["Angels & Demons"] = true,
			["Cherry Blossom"] = true,
			Cosmic = true,
			Desert = true,
			Forest = true,
			Jungle = true,
			Lake = true,
			["Light Dark"] = true,
			LightDark = true,
			Prehistoric = true,
			Snow = true,
			["Titan Temple"] = true,
			Volcano = true
		}
	})

			writefile("Lych X PutraHub_EggSelectConfig.json", json10)
		end
	end
})

Tab6:CreateToggle({
	Title = "Performance Mode (Ultra Potato)",
	Description = "Remove textures, shadows, particles for max FPS",
	Default = true,
	Callback = function(state)
		if state then
			local json11 = HttpService:JSONEncode({
		alwaysCollectSecretPlus = false,
		antiAFK = true,
		autoBuyTrails = false,
		autoTreadmill = false,
		autoUpgradeTreadmill = false,
		disable3D = false,
		hideNotEnoughMoney = false,
		language = "EN",
		minRarityTier = 2,
		performanceMode = false,
		selectedRarities = {
			Common = true,
			Cosmic = true,
			Divine = true,
			Epic = true,
			Eternal = true,
			Legendary = true,
			Mythic = true,
			Rare = true,
			Secret = true,
			Uncommon = true
		},
		selectedZones = {
			["Abyss Ocean"] = true,
			["Angels & Demons"] = true,
			["Cherry Blossom"] = true,
			Cosmic = true,
			Desert = true,
			Forest = true,
			Jungle = true,
			Lake = true,
			["Light Dark"] = true,
			LightDark = true,
			Prehistoric = true,
			Snow = true,
			["Titan Temple"] = true,
			Volcano = true
		}
	})

			writefile("Lych X PutraHub_EggSelectConfig.json", json11)

			task.spawn(function()
				local LychXPutraHub_EggESP = workspace:FindFirstChild("Lych X PutraHub_EggESP")
				LychXPutraHub_EggESP:Destroy()
				Lighting.GlobalShadows = false
				Lighting.FogEnd = 9000000000
				Lighting.Brightness = 1
				Lighting.ClockTime = 14
				Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
				local children14 = Lighting:GetChildren()

				for i108, v108 in ipairs(children14) do
					v108.Enabled = false
				end

				local Terrain3 = workspace:FindFirstChildOfClass("Terrain")
				Terrain3.Decoration = false
				Terrain3.WaterWaveSize = 0
				Terrain3.WaterWaveSpeed = 0
				Terrain3.WaterReflectance = 0
				Terrain3.WaterTransparency = 0
				workspace:GetDescendants()
				SafetyFloorPad_AntiVoid.Material = Enum.Material.SmoothPlastic
				SafetyFloorPad_AntiVoid.Reflectance = 0
				SafetyFloorPad_AntiVoid.CastShadow = false
				SafetyFloorPad_AntiVoid2.Material = Enum.Material.SmoothPlastic
				SafetyFloorPad_AntiVoid2.Reflectance = 0
				SafetyFloorPad_AntiVoid2.CastShadow = false

				local connection = workspace.DescendantAdded:Connect(function(descendant4)
				end)

				settings()
				local result4 = settings()
				result4.Rendering.QualityLevel = 1
			end)
		else
			local json12 = HttpService:JSONEncode({
		alwaysCollectSecretPlus = false,
		antiAFK = true,
		autoBuyTrails = false,
		autoTreadmill = false,
		autoUpgradeTreadmill = false,
		disable3D = false,
		hideNotEnoughMoney = false,
		language = "EN",
		minRarityTier = 2,
		performanceMode = false,
		selectedRarities = {
			Common = true,
			Cosmic = true,
			Divine = true,
			Epic = true,
			Eternal = true,
			Legendary = true,
			Mythic = true,
			Rare = true,
			Secret = true,
			Uncommon = true
		},
		selectedZones = {
			["Abyss Ocean"] = true,
			["Angels & Demons"] = true,
			["Cherry Blossom"] = true,
			Cosmic = true,
			Desert = true,
			Forest = true,
			Jungle = true,
			Lake = true,
			["Light Dark"] = true,
			LightDark = true,
			Prehistoric = true,
			Snow = true,
			["Titan Temple"] = true,
			Volcano = true
		}
	})

			writefile("Lych X PutraHub_EggSelectConfig.json", json12)
			connection:Disconnect()
			Lighting.GlobalShadows = true
			local children15 = Lighting:GetChildren()

			for i109, v109 in ipairs(children15) do
				v109.Enabled = true
			end

			local Terrain4 = workspace:FindFirstChildOfClass("Terrain")
			Terrain4.Decoration = true
		end
	end
})

Tab6:CreateToggle({
	Title = "Disable 3D Rendering",
	Description = "Freeze 3D viewport (GPU saver 95%)",
	Default = true,
	Callback = function(state)
		if state then
			local json13 = HttpService:JSONEncode({
		alwaysCollectSecretPlus = false,
		antiAFK = true,
		autoBuyTrails = false,
		autoTreadmill = false,
		autoUpgradeTreadmill = false,
		disable3D = false,
		hideNotEnoughMoney = false,
		language = "EN",
		minRarityTier = 2,
		performanceMode = false,
		selectedRarities = {
			Common = true,
			Cosmic = true,
			Divine = true,
			Epic = true,
			Eternal = true,
			Legendary = true,
			Mythic = true,
			Rare = true,
			Secret = true,
			Uncommon = true
		},
		selectedZones = {
			["Abyss Ocean"] = true,
			["Angels & Demons"] = true,
			["Cherry Blossom"] = true,
			Cosmic = true,
			Desert = true,
			Forest = true,
			Jungle = true,
			Lake = true,
			["Light Dark"] = true,
			LightDark = true,
			Prehistoric = true,
			Snow = true,
			["Titan Temple"] = true,
			Volcano = true
		}
	})

			writefile("Lych X PutraHub_EggSelectConfig.json", json13)
			RunService:Set3dRenderingEnabled(false)
		else
			local json14 = HttpService:JSONEncode({
		alwaysCollectSecretPlus = false,
		antiAFK = true,
		autoBuyTrails = false,
		autoTreadmill = false,
		autoUpgradeTreadmill = false,
		disable3D = false,
		hideNotEnoughMoney = false,
		language = "EN",
		minRarityTier = 2,
		performanceMode = false,
		selectedRarities = {
			Common = true,
			Cosmic = true,
			Divine = true,
			Epic = true,
			Eternal = true,
			Legendary = true,
			Mythic = true,
			Rare = true,
			Secret = true,
			Uncommon = true
		},
		selectedZones = {
			["Abyss Ocean"] = true,
			["Angels & Demons"] = true,
			["Cherry Blossom"] = true,
			Cosmic = true,
			Desert = true,
			Forest = true,
			Jungle = true,
			Lake = true,
			["Light Dark"] = true,
			LightDark = true,
			Prehistoric = true,
			Snow = true,
			["Titan Temple"] = true,
			Volcano = true
		}
	})

			writefile("Lych X PutraHub_EggSelectConfig.json", json14)
			RunService:Set3dRenderingEnabled(true)
		end
	end
})

Tab6:CreateButton({
	Title = "Unload Script",
	Description = "Stop all loops and close UI",
	Callback = function(state)
		Lighting.GlobalShadows = true

		if state then
			local children16 = Lighting:GetChildren()

			for i110, v110 in ipairs(children16) do
				v110.Enabled = true
			end

			local Terrain5 = workspace:FindFirstChildOfClass("Terrain")
			Terrain5.Decoration = true
			RunService:Set3dRenderingEnabled(true)
			local HumanoidRootPart56 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart56.Anchored = false
			HumanoidRootPart56.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart56.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid96 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart57 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks32 = Humanoid96:GetPlayingAnimationTracks()

			for i111, v111 in ipairs(tracks32) do
				v111:Stop(0)
			end

			Humanoid96.PlatformStand = false
			Humanoid96.Sit = false
			Humanoid96:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid96:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid96:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui34 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation32 = PlayerGui34:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation32:Destroy()
			HumanoidRootPart57.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart57.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid97 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid97:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid97:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid97:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid97:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid97:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid97:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid97:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid97:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			Players.LocalPlayer.Character:GetDescendants()
			Players.LocalPlayer.Character:GetDescendants()
			local Humanoid98 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid98:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid98:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid98:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid98:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid98:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid98:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid98:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid98:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			Players.LocalPlayer.Character:GetDescendants()
			Players.LocalPlayer.Character:GetDescendants()
			local Humanoid99 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Players.LocalPlayer:FindFirstChild("Backpack")
			Humanoid99:UnequipTools()
			Players.LocalPlayer.Character:GetChildren()
			Players.LocalPlayer.Character:GetDescendants()
			local Humanoid100 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid100:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid100:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid100:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid100:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid100:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid100:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid100:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid100:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid100:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
			Humanoid100.AutoRotate = true
			Humanoid100.WalkSpeed = Humanoid.WalkSpeed
			Humanoid100.UseJumpPower = Humanoid.UseJumpPower
			Humanoid100.JumpPower = Humanoid.JumpPower
			local HumanoidRootPart58 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart58.Anchored = false
		else
			local children17 = Lighting:GetChildren()

			for i112, v112 in ipairs(children17) do
				v112.Enabled = true
			end

			local Terrain6 = workspace:FindFirstChildOfClass("Terrain")
			Terrain6.Decoration = true
			RunService:Set3dRenderingEnabled(true)
			local HumanoidRootPart59 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart59.Anchored = false
			HumanoidRootPart59.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart59.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid101 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			local HumanoidRootPart60 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

			task.spawn(function()
				RFTreadmillAskDoff:InvokeServer()
			end)

			local tracks33 = Humanoid101:GetPlayingAnimationTracks()

			for i113, v113 in ipairs(tracks33) do
				v113:Stop(0)
			end

			Humanoid101.PlatformStand = false
			Humanoid101.Sit = false
			Humanoid101:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid101:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid101:ChangeState(Enum.HumanoidStateType.Running)
			local PlayerGui35 = Players.LocalPlayer:FindFirstChild("PlayerGui")
			local SpeedGainAnimation33 = PlayerGui35:FindFirstChild("SpeedGainAnimation")
			SpeedGainAnimation33:Destroy()
			HumanoidRootPart60.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			HumanoidRootPart60.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
			local Humanoid102 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid102:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid102:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid102:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid102:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid102:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid102:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid102:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid102:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			Players.LocalPlayer.Character:GetDescendants()
			Players.LocalPlayer.Character:GetDescendants()
			local Humanoid103 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid103:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid103:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid103:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid103:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid103:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid103:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid103:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid103:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			Players.LocalPlayer.Character:FindFirstChild("Torso")
			Players.LocalPlayer.Character:GetDescendants()
			Players.LocalPlayer.Character:GetDescendants()
			local Humanoid104 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Players.LocalPlayer:FindFirstChild("Backpack")
			Humanoid104:UnequipTools()
			Players.LocalPlayer.Character:GetChildren()
			Players.LocalPlayer.Character:GetDescendants()
			local Humanoid105 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			Humanoid105:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
			Humanoid105:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
			Humanoid105:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
			Humanoid105:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
			Humanoid105:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
			Humanoid105:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
			Humanoid105:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
			Humanoid105:SetStateEnabled(Enum.HumanoidStateType.Running, true)
			Humanoid105:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
			Humanoid105.AutoRotate = true
			Humanoid105.WalkSpeed = Humanoid.WalkSpeed
			Humanoid105.UseJumpPower = Humanoid.UseJumpPower
			Humanoid105.JumpPower = Humanoid.JumpPower
			local HumanoidRootPart61 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			HumanoidRootPart61.Anchored = false
		end

		Window:Destroy()
	end
})

print("[Lych X PutraHUB] Loaded - Karakter normal saat idle")

task.spawn(function(...)
	task.wait(0.5)
	local Humanoid106 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	local HumanoidRootPart62 = Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

	task.spawn(function()
		RFTreadmillAskDoff:InvokeServer()
	end)

	local tracks34 = Humanoid106:GetPlayingAnimationTracks()

	for i114, v114 in ipairs(tracks34) do
		v114:Stop(0)
	end

	Humanoid106.PlatformStand = false
	Humanoid106.Sit = false
	Humanoid106:SetStateEnabled(Enum.HumanoidStateType.Running, true)
	Humanoid106:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
	Humanoid106:ChangeState(Enum.HumanoidStateType.Running)
	local PlayerGui36 = Players.LocalPlayer:FindFirstChild("PlayerGui")
	local SpeedGainAnimation34 = PlayerGui36:FindFirstChild("SpeedGainAnimation")
	SpeedGainAnimation34:Destroy()
	HumanoidRootPart62.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
	HumanoidRootPart62.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
	local Humanoid107 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	Humanoid107:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
	Humanoid107:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
	Humanoid107:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
	Humanoid107:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
	Humanoid107:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
	Humanoid107:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
	Humanoid107:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
	Humanoid107:SetStateEnabled(Enum.HumanoidStateType.Running, true)
	Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	Players.LocalPlayer.Character:FindFirstChild("Torso")
	Players.LocalPlayer.Character:GetDescendants()
	Players.LocalPlayer.Character:GetDescendants()
	local Humanoid108 = Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	Players.LocalPlayer:FindFirstChild("Backpack")
	Humanoid108:UnequipTools()
	Players.LocalPlayer.Character:GetChildren()
end)

Players.LocalPlayer.CharacterAdded:Connect(function(character)
	task.wait(0.4)
	character:FindFirstChildOfClass("Humanoid")
	task.wait(0.2)
end)
