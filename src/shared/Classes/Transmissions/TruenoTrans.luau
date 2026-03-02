local Class = require("../../Packages/Class")
local Transmission = require("../Transmission")

local TruenoTrans = {}
TruenoTrans.extends = Transmission

export type TruenoTrans = {} & Transmission.Transmission

type Self = {} & TruenoTrans

function TruenoTrans.new(): TruenoTrans
	local self: Self = Class(TruenoTrans, Transmission.new())

	self.FinalDrive = 4.3
	self.Ratios = { 3.8, 0, 3.58, 2.02, 1.38, 1, 0.86 }

	return self
end

return table.freeze(TruenoTrans) :: {
	new: typeof(TruenoTrans.new),
}
