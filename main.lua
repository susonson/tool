local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local backpack = player:WaitForChild("Backpack")

local tool = Instance.new("Tool")
tool.Name = "Touch Fling Tool"
tool.RequiresHandle = false
tool.Parent = backpack

local screenGui = Instance.new("ScreenGui")
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame", screenGui)
frame.BackgroundColor3 = Color3.fromRGB(0,0,0)
frame.BorderColor3 = Color3.fromRGB(255,255,255)
frame.BorderSizePixel = 2
frame.Position = UDim2.new(0.34,0,0.36,0)
frame.Size = UDim2.new(0,148,0,106)
frame.Visible = false

local textLabel = Instance.new("TextLabel", frame)
textLabel.BackgroundTransparency = 1
textLabel.Position = UDim2.new(0.065,0,0.073,0)
textLabel.Size = UDim2.new(0,128,0,39)
textLabel.Font = Enum.Font.SourceSans
textLabel.Text = "Touch Fling"
textLabel.TextColor3 = Color3.fromRGB(255,255,255)
textLabel.TextSize = 34

local toggleButton = Instance.new("TextButton", frame)
toggleButton.BackgroundColor3 = Color3.fromRGB(0,0,0)
toggleButton.BorderColor3 = Color3.fromRGB(255,255,255)
toggleButton.BorderSizePixel = 2
toggleButton.Position = UDim2.new(0.0835,0,0.5525,0)
toggleButton.Size = UDim2.new(0,124,0,37)
toggleButton.Font = Enum.Font.SourceSans
toggleButton.Text = "OFF"
toggleButton.TextColor3 = Color3.fromRGB(255,255,255)
toggleButton.TextSize = 41

local hiddenfling = false
local equipped = false

local function startFlingLoop()
	coroutine.wrap(function()
		local lp = player
		local hrp, char, vel, movel = nil, nil, nil, 0.1
		while true do
			RunService.Heartbeat:Wait()
			if equipped and hiddenfling then
				while hiddenfling and not (char and char.Parent and hrp and hrp.Parent) do
					RunService.Heartbeat:Wait()
					char = lp.Character
					hrp = char and char:FindFirstChild("HumanoidRootPart")
				end
				if hiddenfling and hrp then
					vel = hrp.Velocity
					hrp.Velocity = vel * 10000 + Vector3.new(0,10000,0)
					RunService.RenderStepped:Wait()
					if char and char.Parent and hrp and hrp.Parent then
						hrp.Velocity = vel
					end
					RunService.Stepped:Wait()
					if char and char.Parent and hrp and hrp.Parent then
						hrp.Velocity = vel + Vector3.new(0,movel,0)
						movel = movel * -1
					end
				end
			end
		end
	end)()
end

toggleButton.MouseButton1Click:Connect(function()
	if equipped then
		hiddenfling = not hiddenfling
		toggleButton.Text = hiddenfling and "ON" or "OFF"
	end
end)

tool.Equipped:Connect(function()
	equipped = true
	frame.Visible = true
end)

tool.Unequipped:Connect(function()
	equipped = false
	hiddenfling = false
	toggleButton.Text = "OFF"
	frame.Visible = false
end)

startFlingLoop()
