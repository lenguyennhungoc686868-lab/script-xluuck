-- X8 LUCK GUI (VISUAL ONLY)
-- This GUI does NOT change real luck in Blox Fruits
-- Only for visual / learning / decoration purposes

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "LuckGui"
gui.Parent = player:WaitForChild("PlayerGui")

-- Button
local btn = Instance.new("TextButton")
btn.Parent = gui
btn.Size = UDim2.new(0,200,0,60)
btn.Position = UDim2.new(0.4,0,0.8,0)
btn.Text = "🍀 X8 LUCK"
btn.Font = Enum.Font.GothamBold
btn.TextSize = 22
btn.TextColor3 = Color3.new(1,1,1)
btn.BackgroundColor3 = Color3.fromRGB(255,0,0)
btn.BorderSizePixel = 0
btn.AutoButtonColor = false

-- Rounded corner
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0,15)
corner.Parent = btn

-- Active text
local activeText = Instance.new("TextLabel")
activeText.Parent = gui
activeText.Size = UDim2.new(1,0,0,80)
activeText.Position = UDim2.new(0,0,0.1,0)
activeText.BackgroundTransparency = 1
activeText.Text = ""
activeText.Font = Enum.Font.GothamBlack
activeText.TextSize = 36
activeText.TextColor3 = Color3.new(1,1,1)
activeText.TextStrokeTransparency = 0.3
activeText.Visible = false

-- Rainbow effect
local hue = 0
RunService.RenderStepped:Connect(function()
	hue = (hue + 0.01) % 1
	local color = Color3.fromHSV(hue,1,1)
	btn.BackgroundColor3 = color
	activeText.TextColor3 = color
end)

-- Click event
btn.MouseButton1Click:Connect(function()
	activeText.Text = "🍀 LUCK ACTIVE 🍀"
	activeText.Visible = true

	task.delay(3,function()
		activeText.Visible = false
	end)
end)
