--!nonstrict
-- RSB 🔶 (extract fling) | v0.4
-- Fling / WalkFling / AntiFling extracted from Infinite Yield. Standalone: IY is NOT needed.
-- API: RSB_Fling.Start() / Stop() / WalkStart() / WalkStop() / AntiStart() / AntiStop() / StopAll()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local speaker = Players.LocalPlayer

local SHOW_GUI = true -- set to false if you only want the API (e.g. to call it from RSB Hub buttons)

local function getRoot(char)
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	return hum and hum.RootPart
end

------------------------------------------------------------------ noclip helper (used by fling + walkfling)
local noclipConn, noclipParts = nil, {}
local function noclipOn()
	if noclipConn then return end
	noclipConn = RunService.Stepped:Connect(function()
		local ch = speaker.Character
		if not ch then return end
		for _, p in ch:GetDescendants() do
			if p:IsA("BasePart") and p.CanCollide then
				p.CanCollide = false
				noclipParts[p] = true
			end
		end
	end)
end
local function noclipOff()
	if noclipConn then noclipConn:Disconnect() noclipConn = nil end
	for p in noclipParts do
		if p.Parent then p.CanCollide = true end
	end
	table.clear(noclipParts)
end

------------------------------------------------------------------ module
local Fling = {}
local state = {fling = false, walk = false, anti = nil, flingDied = nil, walkDied = nil}

-- FLING (spin): spin your character, anyone you touch gets flung
function Fling.Start()
	Fling.Stop()
	local ch = speaker.Character
	local root = getRoot(ch)
	local hum = ch and ch:FindFirstChildOfClass("Humanoid")
	if not root or not hum then return false end

	for _, c in ch:GetDescendants() do
		if c:IsA("BasePart") then
			c.CustomPhysicalProperties = PhysicalProperties.new(100, 0.3, 0.5)
		end
	end
	noclipOn()
	task.wait(0.1)

	local spin = Instance.new("BodyAngularVelocity")
	spin.Name = "RSB_FlingSpin"
	spin.Parent = root
	spin.AngularVelocity = Vector3.new(0, 99999, 0)
	spin.MaxTorque = Vector3.new(0, math.huge, 0)
	spin.P = math.huge

	for _, v in ch:GetChildren() do
		if v:IsA("BasePart") then
			v.Massless = true
			v.Velocity = Vector3.zero
		end
	end

	state.fling = true
	state.flingDied = hum.Died:Connect(function() Fling.Stop() end)

	task.spawn(function()
		while state.fling and spin.Parent do
			spin.AngularVelocity = Vector3.new(0, 99999, 0)
			task.wait(0.2)
			spin.AngularVelocity = Vector3.zero
			task.wait(0.1)
		end
	end)
	return true
end

function Fling.Stop()
	local wasOn = state.fling
	state.fling = false
	if state.flingDied then state.flingDied:Disconnect() state.flingDied = nil end
	if not state.walk then noclipOff() end

	local ch = speaker.Character
	if not ch then return end
	task.wait(0.1)
	for _, v in ch:GetDescendants() do
		if v:IsA("BasePart") then
			if wasOn then
				v.CustomPhysicalProperties = PhysicalProperties.new(0.7, 0.3, 0.5)
				v.Massless = false
				v.Velocity = Vector3.zero
			end
		elseif v:IsA("BodyAngularVelocity") and v.Name == "RSB_FlingSpin" then
			v:Destroy()
		end
	end
end

-- WALK FLING: no spinning, flings anyone you touch while you walk
function Fling.WalkStart()
	Fling.WalkStop()
	local ch = speaker.Character
	local hum = ch and ch:FindFirstChildOfClass("Humanoid")
	if not hum then return false end

	noclipOn()
	state.walk = true
	state.walkDied = hum.Died:Connect(function() Fling.WalkStop() end)

	task.spawn(function()
		local movel = 0.1
		while state.walk do
			RunService.Heartbeat:Wait()
			local character = speaker.Character
			local root = getRoot(character)
			if not (character and character.Parent and root and root.Parent) then continue end

			local vel = root.Velocity
			root.Velocity = vel * 10000 + Vector3.new(0, 10000, 0)

			RunService.RenderStepped:Wait()
			if character.Parent and root.Parent then
				root.Velocity = vel
			end

			RunService.Stepped:Wait()
			if character.Parent and root.Parent then
				root.Velocity = vel + Vector3.new(0, movel, 0)
				movel = -movel
			end
		end
	end)
	return true
end

function Fling.WalkStop()
	state.walk = false
	if state.walkDied then state.walkDied:Disconnect() state.walkDied = nil end
	if not state.fling then noclipOff() end
end

-- ANTI FLING: other players stop colliding with you, so they cannot fling you
function Fling.AntiStart()
	Fling.AntiStop()
	state.anti = RunService.Stepped:Connect(function()
		for _, pl in Players:GetPlayers() do
			if pl ~= speaker and pl.Character then
				for _, v in pl.Character:GetDescendants() do
					if v:IsA("BasePart") then v.CanCollide = false end
				end
			end
		end
	end)
end

function Fling.AntiStop()
	if state.anti then state.anti:Disconnect() state.anti = nil end
end

function Fling.StopAll()
	Fling.WalkStop()
	Fling.Stop()
	Fling.AntiStop()
end

function Fling.IsOn() return state.fling, state.walk, state.anti ~= nil end

speaker.CharacterAdded:Connect(function()
	state.fling, state.walk = false, false
	if state.flingDied then state.flingDied:Disconnect() state.flingDied = nil end
	if state.walkDied then state.walkDied:Disconnect() state.walkDied = nil end
	noclipOff()
end)

pcall(function() getgenv().RSB_Fling = Fling end)

------------------------------------------------------------------ small GUI (mobile + PC, draggable)
if SHOW_GUI then
	local parent
	pcall(function() parent = (gethui and gethui()) end)
	parent = parent or speaker:WaitForChild("PlayerGui")

	local old = parent:FindFirstChild("RSB_Fling_GUI")
	if old then old:Destroy() end

	local gui = Instance.new("ScreenGui")
	gui.Name = "RSB_Fling_GUI"
	gui.ResetOnSpawn = false
	gui.DisplayOrder = 999
	gui.Parent = parent

	local frame = Instance.new("Frame")
	frame.Size = UDim2.fromOffset(210, 178)
	frame.Position = UDim2.new(0.5, -105, 0.5, -89)
	frame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
	frame.BorderSizePixel = 0
	frame.Parent = gui
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)
	local stroke = Instance.new("UIStroke", frame)
	stroke.Color = Color3.fromRGB(218, 150, 55)
	stroke.Thickness = 1.5

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, -44, 0, 34)
	title.Position = UDim2.fromOffset(10, 0)
	title.BackgroundTransparency = 1
	title.Text = "RSB 🔶 FLING"
	title.TextColor3 = Color3.fromRGB(245, 190, 95)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 14
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Parent = frame

	local close = Instance.new("TextButton")
	close.Size = UDim2.fromOffset(28, 24)
	close.Position = UDim2.new(1, -34, 0, 5)
	close.Text = "X"
	close.Font = Enum.Font.GothamBold
	close.TextSize = 13
	close.TextColor3 = Color3.new(1, 1, 1)
	close.BackgroundColor3 = Color3.fromRGB(150, 45, 45)
	close.Parent = frame
	Instance.new("UICorner", close).CornerRadius = UDim.new(0, 7)

	local function makeToggle(text, y, onFn, offFn)
		local b = Instance.new("TextButton")
		b.Size = UDim2.new(1, -20, 0, 36)
		b.Position = UDim2.fromOffset(10, y)
		b.Font = Enum.Font.GothamBold
		b.TextSize = 13
		b.TextColor3 = Color3.new(1, 1, 1)
		b.BorderSizePixel = 0
		b.Parent = frame
		Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
		local on = false
		local function paint()
			b.Text = text .. (on and "  ON" or "  OFF")
			b.BackgroundColor3 = on and Color3.fromRGB(42, 112, 77) or Color3.fromRGB(48, 53, 70)
		end
		paint()
		b.Activated:Connect(function()
			on = not on
			paint()
			task.spawn(on and onFn or offFn)
		end)
	end

	makeToggle("FLING", 40, Fling.Start, Fling.Stop)
	makeToggle("WALK FLING", 82, Fling.WalkStart, Fling.WalkStop)
	makeToggle("ANTI FLING", 124, Fling.AntiStart, Fling.AntiStop)

	close.Activated:Connect(function()
		Fling.StopAll()
		gui:Destroy()
	end)

	local dragging, dragStart, startPos
	title.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging, dragStart, startPos = true, input.Position, frame.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
			local d = input.Position - dragStart
			frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
end

return Fling
