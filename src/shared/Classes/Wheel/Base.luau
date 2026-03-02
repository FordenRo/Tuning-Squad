local Component = require("../../Packages/Component")
local Replicated = require("../../Packages/Replicated")
local VehicleTypes = require("../../Types/VehicleTypes")

local WheelBase = {}
WheelBase.extends = Component

export type Wheel = VehicleTypes.Wheel

export type Self = { Replicated.Replicated } & Wheel

function WheelBase.new(instance: Instance): Wheel
	local self: Self = Component(instance, WheelBase)

	return self
end

return table.freeze(WheelBase) :: {
	new: typeof(WheelBase.new),
}
