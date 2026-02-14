local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local UserInputService = game:GetService("UserInputService")


-- GUI STUFF
local gui = Instance.new("ScreenGui")
gui.Name = "SupremeHub"
gui.Parent = playerGui


local frame1 = Instance.new("Frame")
frame1.Parent = gui
frame1.BackgroundTransparency = 0.3
frame1.BackgroundColor3 = Color3.fromRGB(99, 99, 99)
frame1.Size = UDim2.new(0, 554, 0, 402)
frame1.Position = UDim2.new(0.291, 0, 0.136, 0)


-- Draggable functionality for frame1 only
local dragging = false
local dragInput = nil
local dragStart = nil
local startPos = nil


local function update(input)
	local delta = input.Position - dragStart
	frame1.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end


frame1.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = frame1.Position

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)


frame1.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)


UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		update(input)
	end
end)


local hubname = Instance.new("TextLabel")
hubname.BackgroundTransparency = 1
hubname.Parent = frame1
hubname.Position = UDim2.new(0.024, 0, 0.02, 0)
hubname.Size = UDim2.new(0, 200, 0, 50)
hubname.RichText = true
hubname.Text = "🛡️ SUPREME HUB v1"
hubname.TextColor3 = Color3.fromRGB(0, 0, 0)
hubname.TextScaled = true
hubname.TextSize = 14
hubname.Font = Enum.Font.GothamBold


local close = Instance.new("TextButton")
close.Parent = frame1
close.BackgroundColor3 = Color3.fromRGB(79, 79, 79)
close.BackgroundTransparency = 0.5
close.Position = UDim2.new(0.928, 0, 0.042, 0)
close.Size = UDim2.new(0, 31, 0, 31)
close.Text = "X"
close.TextScaled = true
close.TextSize = 10
close.TextColor3 = Color3.fromRGB(0, 0, 0)
local uiCorner2 = Instance.new("UICorner")
uiCorner2.Parent = close
uiCorner2.CornerRadius = UDim.new(0, 5)


local frame2 = Instance.new("Frame")
frame2.Parent = frame1
frame2.BackgroundTransparency = 0.8
frame2.BackgroundColor3 = Color3.fromRGB(134, 134, 134)
frame2.Size = UDim2.new(0, 372, 0, 328)
frame2.Position = UDim2.new(0.312, 0, 0.159, 0)
local uiCorner3 = Instance.new("UICorner")
uiCorner3.Parent = frame2
uiCorner3.CornerRadius = UDim.new(0, 15)


local closeFrame = Instance.new("Frame")
closeFrame.Parent = frame1
closeFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
closeFrame.BackgroundTransparency = 0.3
closeFrame.Position = UDim2.new(0, 0, 0, 0)
closeFrame.Size = UDim2.new(0, 554, 0, 402)
closeFrame.Visible = false
local uiCorner4 = Instance.new("UICorner")
uiCorner4.Parent = closeFrame
uiCorner4.CornerRadius = UDim.new(0, 15)


local closeyes = Instance.new("TextButton")
closeyes.Parent = closeFrame
closeyes.Position = UDim2.new(0.085, 0, 0.448, 0)
closeyes.Size = UDim2.new(0, 166, 0, 41)
closeyes.Text = "Yes"
closeyes.TextScaled = true
closeyes.TextSize = 14
closeyes.BackgroundColor3 = Color3.fromRGB(79, 79, 79)
closeyes.TextColor3 = Color3.fromRGB(255, 255, 255)


local textlabel3 = Instance.new("TextLabel")
textlabel3.Parent = closeFrame
textlabel3.BackgroundTransparency = 1
textlabel3.Position = UDim2.new(0.269, 0, 0.251, 0)
textlabel3.Size = UDim2.new(0, 256, 0, 64)
textlabel3.Text = "Are you sure you want to close this forever"
textlabel3.TextWrapped = true
textlabel3.TextScaled = true
textlabel3.TextSize = 34
textlabel3.TextColor3 = Color3.fromRGB(255, 255, 255)


local closeno = Instance.new("TextButton")
closeno.Parent = closeFrame
closeno.Position = UDim2.new(0.628, 0, 0.448, 0)
closeno.Size = UDim2.new(0, 166, 0, 41)
closeno.Text = "No"
closeno.TextScaled = true
closeno.TextSize = 14
closeno.BackgroundColor3 = Color3.fromRGB(79, 79, 79)
closeno.TextColor3 = Color3.fromRGB(255, 255, 255)


-- Player menu elements
local playerMenu = Instance.new("Frame")
playerMenu.Parent = frame2
playerMenu.BackgroundTransparency = 1
playerMenu.Size = UDim2.new(1, 0, 1, 0)
playerMenu.Position = UDim2.new(0, 0, 0, 0)
playerMenu.Visible = false

local playerTab = Instance.new("TextButton")
playerTab.Parent = frame1
playerTab.Position = UDim2.new(0.022, 0, 0.157, 0)
playerTab.Size = UDim2.new(0, 147, 0, 42)
playerTab.Text = "👥 Player"
playerTab.TextScaled = true
playerTab.TextSize = 14
playerTab.BackgroundTransparency = 0.9
playerTab.BackgroundColor3 = Color3.fromRGB(79, 79, 79)
playerTab.TextColor3 = Color3.fromRGB(255, 255, 255)
local tabCorner = Instance.new("UICorner")
tabCorner.Parent = playerTab
tabCorner.CornerRadius = UDim.new(0, 8)


local teleport = Instance.new("TextLabel")
teleport.Parent = playerMenu
teleport.BackgroundTransparency = 1
teleport.Text = "Teleport 5 studs Infront of you"
teleport.Position = UDim2.new(0.038, 0, 0.024, 0)
teleport.Size = UDim2.new(0, 257, 0, 50)
teleport.TextScaled = true
teleport.TextSize = 14
teleport.TextColor3 = Color3.fromRGB(255, 255, 255)
teleport.TextWrapped = true
local teleportstroke = Instance.new("UIStroke")
teleportstroke.Parent = teleport
teleportstroke.Thickness = 3.1
teleportstroke.Color = Color3.fromRGB(0, 0, 0)

local teleportb = Instance.new("TextButton")
teleportb.Parent = teleport
teleportb.BackgroundColor3 = Color3.fromRGB(99, 99, 99)
teleportb.BackgroundTransparency = 0.3
teleportb.Position = UDim2.new(1.057, 0, 0.126, 0)
teleportb.Size = UDim2.new(0, 65, 0, 36)
teleportb.Text = "TP"
teleportb.TextScaled = true
teleportb.TextSize = 14
teleportb.TextColor3 = Color3.fromRGB(255, 255, 255)
local teleportCorner = Instance.new("UICorner")
teleportCorner.Parent = teleportb
teleportCorner.CornerRadius = UDim.new(0, 6)
local teleportstroke1 = Instance.new("UIStroke")
teleportstroke1.Parent = teleportb
teleportstroke1.Thickness = 2.5
teleportstroke1.Color = Color3.fromRGB(0, 0, 0)


-- Teleport functionality (5 studs forward)
teleportb.MouseButton1Click:Connect(function()
	local character = player.Character
	if character and character:FindFirstChild("HumanoidRootPart") then
		local rootPart = character.HumanoidRootPart
		local lookDirection = rootPart.CFrame.LookVector
		local teleportDistance = 5

		-- Teleport 5 studs forward in facing direction
		rootPart.CFrame = rootPart.CFrame + (lookDirection * teleportDistance)
	end
end)


-- Event connections
close.MouseButton1Click:Connect(function()
	closeFrame.Visible = true
end)

playerTab.MouseButton1Click:Connect(function()
	playerMenu.Visible = not playerMenu.Visible
end)

closeyes.MouseButton1Click:Connect(function()
	gui:Destroy()
end)


closeno.MouseButton1Click:Connect(function()
	closeFrame.Visible = false
end)
