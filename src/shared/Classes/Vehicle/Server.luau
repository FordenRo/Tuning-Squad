local Players = game:GetService("Players")

local Array = require("../../Packages/Array")
local Base = require("./Base")
local Class = require("../../Packages/Class")
local MakeUtil = require("../../Utils/MakeUtil")
local Units = require("../../Utils/Units")
local VehicleSeat = require("../VehicleSeat")

local VehicleServer = { change = {} }
VehicleServer.extends = Base

export type VehicleServer = Base.Vehicle

type Self = Base.Self & VehicleServer

function VehicleServer.new(instance: Instance, owner: Player): VehicleServer
	local self: Self = Class(VehicleServer, Base.new(instance, owner))

	Initialize(self)

	return self
end

function Initialize(self: Self)
	-- Remove mass and forces
	for _, v in self.Instance:QueryDescendants("BasePart") do
		v.Massless = true
		v.EnableFluidForces = false
	end

	-- Create wheels no collisions
	for _, v in self.Wheels do
		local constraint = Instance.new("NoCollisionConstraint")
		constraint.Part0 = self.Instance.Body.Collider
		constraint.Part1 = v.Instance
		constraint.Parent = v.Instance
	end

	-- Apply weight
	local mass = 0
	for _, v in self.Instance:QueryDescendants("BasePart[Massless = false]") do
		mass += v.Mass
	end
	if mass * Units.Mass < self.Weight then
		local density = (self.Weight / Units.Mass - mass)
			/ (
				self.RootPart.Size.X
				* self.RootPart.Size.Y
				* self.RootPart.Size.Z
			)
		self.RootPart.CustomPhysicalProperties =
			PhysicalProperties.new(density, 0, 0, 0, 0) -- may be remove 0,0,0,0?
	else
		error("GGG")
	end

	-- Make gravity (may be remove)
	-- for _, v in self.Instance:QueryDescendants("BasePart[Massless = false]") do
	-- 	local attach = Instance.new("Attachment")
	-- 	attach.Name = "GRAVCOMP"
	-- 	attach.Parent = v

	-- 	local force = Instance.new("VectorForce")
	-- 	force.Name = "GRAVCOMP"
	-- 	force.Attachment0 = attach
	-- 	force.RelativeTo = Enum.ActuatorRelativeTo.World
	-- 	force.Force = Vector3.yAxis
	-- 		* (GRAVCOMP > 0 and v.Mass * (workspace.Gravity - GRAVCOMP) or 0)
	-- 	force.Parent = attach
	-- end

	MakeUtil.Weld(self.RootPart, self.Instance.DriveSeat)
	MakeUtil.DeepWeld(self.RootPart, self.Instance.Body)
	MakeUtil.DeepWeld(self.RootPart, self.Instance.Seats)

	-- Un-anchor
	for _, v in self.Instance:QueryDescendants("BasePart") do
		v.Anchored = false
	end

	-- Init seats
	self.Seats = Array()
	for _, v in self.Instance.Seats:QueryDescendants("> VehicleSeat") do
		local seat = VehicleSeat.new(v)
		seat.Seated:Connect(
			function(humanoid: Humanoid)
				self.Driver = Players:GetPlayerFromCharacter(humanoid.Parent)
			end
		)
		self.Seats:Add(seat)
	end
end

function VehicleServer.change.Weight(self: Self)
	local mass = 0
	for _, v in self.Instance:QueryDescendants("BasePart[Massless = false]") do
		mass += v.Mass
	end
	assert(mass * Units.Mass < self.Weight)

	local density = (self.Weight / Units.Mass - mass)
		/ (self.RootPart.Size.X * self.RootPart.Size.Y * self.RootPart.Size.Z)
	self.RootPart.CustomPhysicalProperties =
		PhysicalProperties.new(density, 0, 0, 0, 0) -- may be remove 0,0,0,0?
end

return table.freeze(VehicleServer) :: {
	new: typeof(VehicleServer.new),
}
