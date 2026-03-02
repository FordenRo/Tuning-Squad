local Players = game:GetService("Players")

local Array = require("../../Packages/Array")
local Base = require("./Base")
local Class = require("../../Packages/Class")
local Component = require("../../Packages/Component")
local VehicleSeat = require("../VehicleSeat")

local VehicleClient = { get = {} }
VehicleClient.extends = Base

export type VehicleClient = Base.Vehicle

type Self = Base.Self & VehicleClient

function VehicleClient.new(instance: Instance, owner: Player): VehicleClient
	local self: Self = Class(VehicleClient, Base.new(instance, owner))

	self.IsOwned = owner == Players.LocalPlayer
	self.IsDriven = false

	Initialize(self)

	return self
end

function Initialize(self: Self)
	-- Init seats
	self.Seats = Array()
	for _, v in self.Instance.Seats:QueryDescendants("> VehicleSeat") do
		local seat: VehicleSeat.CVehicleSeat = Component.getComponent(v)
		seat.Seated:Connect(
			function(humanoid)
				self.Driver = Players:GetPlayerFromCharacter(humanoid.Parent)
			end
		)
	end
end

function VehicleClient.get.IsDriven(self: Self)
	return self.Driver == Players.LocalPlayer
end

return table.freeze(VehicleClient) :: {
	new: typeof(VehicleClient.new),
}
