local Array = require("../../Packages/Array")
local Component = require("../../Packages/Component")
local Replicated = require("../../Packages/Replicated")
local Trove = require("../../Packages/Trove")
local VehicleTypes = require("../../Types/VehicleTypes")
local Wheel = require("../Wheel")

local VehicleBase = {}
VehicleBase.extends = Component
VehicleBase.implements = { Replicated }

export type Vehicle = VehicleTypes.Vehicle

export type Self = { trove: Trove.Trove } & Replicated.Replicated & Vehicle

function VehicleBase.new(instance: Instance, owner: Player): Vehicle
	local self: Self = Component(instance, VehicleBase)

	self:CreateRemotes(self.Instance)
	self.trove = Trove.new()

	self.Owner = owner
	self.Passengers = {}
	self.IgnitionState = "Off"

	Initialize(self)

	self.trove:AttachToInstance(self.Instance)
	return self
end

function Initialize(self: Self)
	self.RootPart = self.Instance.RootPart

	-- Assign wheels
	self.Wheels = Array()
	for _, v in self.Instance.Wheels:QueryDescendants("> BasePart") do
		local wheel = Wheel.new(v)
		assert(table.find({ "FL", "FR", "RL", "RR" }, v.Name))
		wheel.Type = v.Name:sub(1, 1)
		wheel.Side = v.Name:sub(2, 2)
		self.Wheels:Add(wheel)
	end
end

function VehicleBase.GetWheel(self: Self, name: string)
	return self.Wheels:Filtered(
		function(v) return (name:find(v.Type)) and (name:find(v.Side)) end
	).First
end

return table.freeze(VehicleBase) :: {
	new: typeof(VehicleBase.new),
}
