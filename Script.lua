local player = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local flying = false
local noclip = false
local speed = 16

-- SPEED
UIS.InputBegan:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.Z then
		speed = 50
	elseif input.KeyCode == Enum.KeyCode.X then
		speed = 16
	end
end)

-- FLY
local bv, bg
UIS.InputBegan:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.F then
		flying = not flying
		
		local hrp = player.Character.HumanoidRootPart
		
		if flying then
			bv = Instance.new("BodyVelocity", hrp)
			bg = Instance.new("BodyGyro", hrp)
			bv.MaxForce = Vector3.new(9e9,9e9,9e9)
			bg.MaxTorque = Vector3.new(9e9,9e9,9e9)
			
			RunService.RenderStepped:Connect(function()
				if flying then
					bv.Velocity = workspace.CurrentCamera.CFrame.LookVector * 60
					bg.CFrame = workspace.CurrentCamera.CFrame
				end
			end)
		else
			if bv then bv:Destroy() end
			if bg then bg:Destroy() end
		end
	end
end)

-- NOCLIP
RunService.Stepped:Connect(function()
	if noclip and player.Character then
		for _, v in pairs(player.Character:GetDescendants()) do
			if v:IsA("BasePart") then
				v.CanCollide = false
			end
		end
	end
end)

UIS.InputBegan:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.N then
		noclip = not noclip
	end
end)

-- APLICAR SPEED
RunService.RenderStepped:Connect(function()
	if player.Character and player.Character:FindFirstChild("Humanoid") then
		player.Character.Humanoid.WalkSpeed = speedlocal Players = game:GetService("Players")
local ServerStorage = game:GetService("ServerStorage")

-- CONFIG
local ADMINS = { } -- agrega tu UserId aquí
-- ejemplo: local ADMINS = {123456789}

local function isAdmin(player)
	for _, id in pairs(ADMINS) do
		if player.UserId == id then
			return true
		end
	end
	return false
end

Players.PlayerAdded:Connect(function(player)
	player.Chatted:Connect(function(msg)
		if not isAdmin(player) then return end
		
		local args = string.split(msg, " ")
		local cmd = args[1]

		-- SPAWNEAR BRAINROT
		if cmd == "!spawn" and args[2] then
			local brainrotName = args[2]
			local model = ServerStorage:FindFirstChild(brainrotName)
			
			if model and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
				local clone = model:Clone()
				clone.Parent = workspace
				clone:SetPrimaryPartCFrame(
					player.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -10)
				)
			end
		end
	end)
end)
	end
end)
