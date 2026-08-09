local Players = game:GetService("Players")

local DEFAULT_CUSTOM_SPEED = 24 -- Default Roblox speed is 16

local function onCharacterAdded(character)
	local humanoid = character:WaitForChild("Humanoid")
	humanoid.WalkSpeed = DEFAULT_CUSTOM_SPEED
end

local function onPlayerAdded(player)
	player.CharacterAdded:Connect(onCharacterAdded)
	
	-- Handles cases where character spawns before the script runs
	if player.Character then
		onCharacterAdded(player.Character)
	end
end

Players.PlayerAdded:Connect(onPlayerAdded)
