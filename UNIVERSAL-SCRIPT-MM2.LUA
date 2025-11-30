--// Murder Mystery Loading Screen with Accelerating Mini-Game and Reminder
--// Created by robloxhacks67

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- ===== Main Screen =====
local screen = Instance.new("ScreenGui")
screen.IgnoreGuiInset = true
screen.ResetOnSpawn = false
screen.Parent = player:WaitForChild("PlayerGui")

local mainContainer = Instance.new("Frame")
mainContainer.AnchorPoint = Vector2.new(0.5,0.5)
mainContainer.Position = UDim2.new(0.5,0,0.5,0)
mainContainer.Size = UDim2.new(1,0,1,0)
mainContainer.BackgroundColor3 = Color3.fromRGB(10,10,15)
mainContainer.Parent = screen

local gradient = Instance.new("UIGradient")
gradient.Color = ColorSequence.new{
	ColorSequenceKeypoint.new(0, Color3.fromRGB(20,20,30)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(10,10,15))
}
gradient.Rotation = 90
gradient.Parent = mainContainer

-- ===== Title =====
local title = Instance.new("TextLabel")
title.AnchorPoint = Vector2.new(0.5,0)
title.Position = UDim2.new(0.5,0,0.08,0)
title.Size = UDim2.new(0.6,0,0.12,0)
title.BackgroundTransparency = 1
title.Text = "MURDER MYSTERY"
title.Font = Enum.Font.GothamBlack
title.TextScaled = true
title.TextColor3 = Color3.fromRGB(255,255,255)
title.Parent = mainContainer

local titleStroke = Instance.new("UIStroke")
titleStroke.Thickness = 2
titleStroke.Color = Color3.fromRGB(0,150,255)
titleStroke.Parent = title

-- ===== Creator =====
local creator = Instance.new("TextLabel")
creator.AnchorPoint = Vector2.new(0.5,0)
creator.Position = UDim2.new(0.5,0,0.20,0)
creator.Size = UDim2.new(0.6,0,0.05,0)
creator.BackgroundTransparency = 1
creator.Text = "Created by: robloxhacks67"
creator.Font = Enum.Font.GothamMedium
creator.TextScaled = true
creator.TextColor3 = Color3.fromRGB(180,180,180)
creator.Parent = mainContainer

-- ===== Estimate Time =====
local estimate = Instance.new("TextLabel")
estimate.AnchorPoint = Vector2.new(0.5,0)
estimate.Position = UDim2.new(0.5,0,0.27,0)
estimate.Size = UDim2.new(0.6,0,0.05,0)
estimate.BackgroundTransparency = 1
estimate.Text = "Estimated Loading Time: 6–7 minutes"
estimate.Font = Enum.Font.Gotham
estimate.TextScaled = true
estimate.TextColor3 = Color3.fromRGB(150,220,150)
estimate.Parent = mainContainer

-- ===== Loading Bar =====
local barBG = Instance.new("Frame")
barBG.AnchorPoint = Vector2.new(0.5,0)
barBG.Position = UDim2.new(0.5,0,0.60,0)
barBG.Size = UDim2.new(0.7,0,0.06,0)
barBG.BackgroundColor3 = Color3.fromRGB(40,40,50)
barBG.BorderSizePixel = 0
barBG.Parent = mainContainer

local bgCorner = Instance.new("UICorner")
bgCorner.CornerRadius = UDim.new(0, 15)
bgCorner.Parent = barBG

local barFill = Instance.new("Frame")
barFill.Size = UDim2.new(0,0,1,0)
barFill.BackgroundColor3 = Color3.fromRGB(0,170,255)
barFill.BorderSizePixel = 0
barFill.Parent = barBG

local fillCorner = Instance.new("UICorner")
fillCorner.CornerRadius = UDim.new(0, 15)
fillCorner.Parent = barFill

local barGlow = Instance.new("UIStroke")
barGlow.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
barGlow.Thickness = 2
barGlow.Color = Color3.fromRGB(0,190,255)
barGlow.Transparency = 0.2
barGlow.Parent = barFill

-- ===== Final Result =====
local final = Instance.new("TextLabel")
final.AnchorPoint = Vector2.new(0.5,0)
final.Position = UDim2.new(0.5,0,0.72,0)
final.Size = UDim2.new(0.6,0,0.08,0)
final.BackgroundTransparency = 1
final.Text = ""
final.Font = Enum.Font.GothamBold
final.TextScaled = true
final.TextColor3 = Color3.fromRGB(0,255,130)
final.Parent = mainContainer

-- ===== Mini-Game Score =====
local scoreLabel = Instance.new("TextLabel")
scoreLabel.AnchorPoint = Vector2.new(0.5,0)
scoreLabel.Position = UDim2.new(0.5,0,0.52,0)
scoreLabel.Size = UDim2.new(0.6,0,0.05,0)
scoreLabel.BackgroundTransparency = 1
scoreLabel.Text = "Score: 0"
scoreLabel.Font = Enum.Font.GothamBold
scoreLabel.TextScaled = true
scoreLabel.TextColor3 = Color3.fromRGB(255,255,100)
scoreLabel.Parent = mainContainer

-- ===== Reminder Text =====
local reminder = Instance.new("TextLabel")
reminder.AnchorPoint = Vector2.new(0.5,0)
reminder.Position = UDim2.new(0.5,0,0.57,0)
reminder.Size = UDim2.new(0.6,0,0.05,0)
reminder.BackgroundTransparency = 1
reminder.Text = "Every point you earn speeds up the loading!"
reminder.Font = Enum.Font.Gotham
reminder.TextScaled = true
reminder.TextColor3 = Color3.fromRGB(180,255,180)
reminder.Parent = mainContainer

local score = 0

-- ===== Mini-Game: Tap Circles =====
local function spawnCircle()
	local circle = Instance.new("TextButton")
	circle.Text = ""
	circle.Size = UDim2.new(0.10,0,0.06,0)
	circle.Position = UDim2.new(math.random(10,90)/100,0,math.random(45,80)/100,0)
	circle.AnchorPoint = Vector2.new(0.5,0.5)
	circle.BackgroundColor3 = Color3.fromRGB(math.random(50,255), math.random(50,255), math.random(50,255))
	circle.AutoButtonColor = false
	circle.Parent = mainContainer

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(1,0)
	corner.Parent = circle

	circle.MouseButton1Click:Connect(function()
		score = score + 1
		scoreLabel.Text = "Score: " .. score
		circle:Destroy()
	end)

	task.delay(1.4,function()
		if circle and circle.Parent then
			circle:Destroy()
		end
	end)
end

-- ===== Loading Loop with Acceleration =====
local TOTAL_TIME = 390
local startTime = tick()
local elapsedBonus = 0

while tick() - startTime + elapsedBonus < TOTAL_TIME do
	local pct = (tick() - startTime + elapsedBonus) / TOTAL_TIME
	barFill.Size = UDim2.new(math.clamp(pct,0,1),0,1,0)

	if math.random(1,5) == 1 then
		spawnCircle()
	end

	-- accelerate loading by score
	elapsedBonus = score * 0.5

	task.wait(0.04)
end

-- ===== Final Result Animation =====
final.Text = "Final Result: 0"
task.wait(0.5)

for i = 1,67 do
	final.Text = "Final Result: " .. i
	task.wait(0.02)
end

final.Text = "Final Result: 67"
task.wait(1)

-- ===== Fade Out =====
for i = 1,30 do
	mainContainer.BackgroundTransparency = i/30
	title.TextTransparency = i/30
	creator.TextTransparency = i/30
	estimate.TextTransparency = i/30
	barBG.BackgroundTransparency = i/30
	barFill.BackgroundTransparency = i/30
	scoreLabel.TextTransparency = i/30
	reminder.TextTransparency = i/30
	final.TextTransparency = i/30
	task.wait(0.03)
end

screen:Destroy()
