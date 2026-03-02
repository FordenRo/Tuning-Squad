local RunService = game:GetService("RunService")

local Base = require("@self/Base")
local Client = require("@self/Client")
local Server = require("@self/Server")

local Wheel = RunService:IsServer() and Server or Client

return Wheel :: typeof(Base)
