local Class = require("../../Packages/Class")
local E4A_GEU = require("../Engines/E4A_GEU")
local Vehicle = require("../Vehicle")

local Trueno = {}
Trueno.extends = Vehicle

export type Trueno = {} & Vehicle.Vehicle

type Self = {} & Trueno

function Trueno.new(instance): Trueno
	local self: Self = Class(Trueno, Vehicle.new(instance))

	self.Title = "Zoyota Sprint AE-86 Trueno"
	self.Weight = 940
	self.WeightDist = 0.53
	self.Engine = E4A_GEU.new()
	self.SteerRatio = 15 / 1
	self.LockToLock = 900 / 360
	self.Ackerman = 1.1

	return self
end

return table.freeze(Trueno) :: {
	new: typeof(Trueno.new),
}
