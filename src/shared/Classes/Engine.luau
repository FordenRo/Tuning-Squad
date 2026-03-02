local Class = require("../Packages/Class")

local Engine = {}
Engine.extends = Class

export type Config = {
	Title: string,
	Description: string,
	PeakRPM: number,
	PeakTorque: number,
	IdleRPM: number,
	IdleTorque: number,
	IdleTorqueCurve: number,
	RedlineRPM: number,
	RedlineTorque: number,
	RedlineTorqueCurve: number,
}

export type Engine = {
	Running: boolean,
	Health: number,
} & Config & Class.Class

type Self = {} & Engine

function Engine.new(): Engine
	local self: Self = Class(Engine)

	self.Running = false
	self.Health = 1

	return self
end

return table.freeze(Engine) :: {
	new: typeof(Engine.new),
}
