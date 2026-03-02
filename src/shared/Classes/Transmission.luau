local Class = require("../Packages/Class")

local Transmission = {}
Transmission.extends = Class

export type Transmission = {
	Gear: number,
	FinalDrive: number,
	Ratios: { number },
} & Class.Class

type Self = Transmission

function Transmission.new(): Transmission
	local self: Self = Class(Transmission)

	return self
end

return table.freeze(Transmission) :: {
	new: typeof(Transmission.new),
}
