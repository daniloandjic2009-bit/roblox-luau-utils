--!strict
-- MapLoader.luau
-- Utility module for loading and toggling map sections in Roblox

local ServerStorage = game:GetService("ServerStorage")
local Workspace = game:GetService("Workspace")

local MapLoader = {}

function MapLoader.loadMap(mapName: string): Model?
	local mapsFolder = ServerStorage:FindFirstChild("Maps")
	if not mapsFolder then
		warn("Maps folder not found in ServerStorage")
		return nil
	end

	local template = mapsFolder:FindFirstChild(mapName)
	if not template or not template:IsA("Model") then
		warn("Map model not found: " .. mapName)
		return nil
	end

	local activeMap = Workspace:FindFirstChild("ActiveMap")
	if activeMap then
		activeMap:Destroy()
	end

	local clone = template:Clone()
	clone.Name = "ActiveMap"
	clone.Parent = Workspace
	return clone
end

function MapLoader.clearActiveMap(): ()
	local activeMap = Workspace:FindFirstChild("ActiveMap")
	if activeMap then
		activeMap:Destroy()
	end
end

return MapLoader
