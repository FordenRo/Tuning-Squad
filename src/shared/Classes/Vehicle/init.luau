local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local Base = require("@self/Base")
local Client = require("@self/Client")
local Server = require("@self/Server")

local Vehicle = {}

export type Vehicle = Base.Vehicle

function Vehicle.new(instance: Instance)
	if not instance:IsDescendantOf(workspace) then return end

	local owner = Players:GetPlayers()[1]
	local self: Vehicle = RunService:IsServer() and Server.new(instance, owner)
		or Client.new(instance, owner)

	return self
end

return Vehicle :: typeof(Base)
