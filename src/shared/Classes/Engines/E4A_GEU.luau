local Class = require("../../Packages/Class")
local Engine = require("../Engine")

local GEUEngine = {}
GEUEngine.extends = Engine

export type GEUEngine = {} & Engine.Engine

type Self = {} & GEUEngine

function GEUEngine.new(): GEUEngine
	local self: Self = Class(GEUEngine, Engine.new())

	self.Title = "4A-GEU"
	self.Description = ""

	self.PeakRPM = 5200
	self.PeakTorque = 110

	self.IdleRPM = 1000
	self.IdleTorque = 80
	self.IdleTorqueCurve = 0.6

	self.RedlineRPM = 7800
	self.RedlineTorque = 90
	self.RedlineTorqueCurve = 0.6

	return self
end

return table.freeze(GEUEngine) :: {
	new: typeof(GEUEngine.new),
}
