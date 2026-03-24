-- ===============================
-- PLACE LOCK
-- ===============================
if game.PlaceId ~= 11729688377 then
	return
end

-- ===============================
-- SERVICES
-- ===============================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local Consume = ReplicatedStorage:WaitForChild("Events"):WaitForChild("Consume")

-- ===============================
-- CONFIG
-- ===============================
local autoHealEnabled = false
local thresholdPercent = 50
local selectedFruit = "Bloodfruit"

local CPS = 53.6
local interval = 1 / CPS
local lastFire = 0

-- ===============================
-- RAYFIELD
-- ===============================
local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local Window = Rayfield:CreateWindow({
	Name = "Auto Heal Dev Panel",
	LoadingTitle = "Auto Heal",
	LoadingSubtitle = "Remote Based",
	ConfigurationSaving = { Enabled = false }
})

local Tab = Window:CreateTab("Main")

Tab:CreateToggle({
	Name = "Enable Auto Heal",
	CurrentValue = false,
	Callback = function(Value)
		autoHealEnabled = Value
	end,
})

Tab:CreateSlider({
	Name = "Health Threshold (%)",
	Range = {1,100},
	Increment = 1,
	CurrentValue = 50,
	Callback = function(Value)
		thresholdPercent = Value
	end,
})

Tab:CreateDropdown({
	Name = "Select Fruit",
	Options = {"Bloodfruit","Berry","Lemon"},
	CurrentOption = {"Bloodfruit"},
	MultipleOptions = false,
	Callback = function(Option)
		selectedFruit = Option[1]
	end,
})

Tab:CreateParagraph({
	Title = "System Info",
	Content = "CPS: 53.6\nDuty Cycle: 0%\nUsing Remote Consume"
})

-- ===============================
-- AUTO HEAL LOOP
-- ===============================
RunService.Heartbeat:Connect(function()
	if not autoHealEnabled then return end
	
	local char = player.Character
	if not char then return end
	
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hum then return end
	
	local percent = (hum.Health / hum.MaxHealth) * 100
	
	if percent <= thresholdPercent then
		if tick() - lastFire >= interval then
			
			Consume:FireServer(selectedFruit)
			
			lastFire = tick()
		end
	end
end)