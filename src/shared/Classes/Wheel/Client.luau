local Base = require("./Base")
local Class = require("../../Packages/Class")

local WheelClient = {}
WheelClient.extends = Base

export type WheelClient = {} & Base.Wheel

type Self = WheelClient

function WheelClient.new(instance: Instance): WheelClient
	local self: Self = Class(WheelClient, Base.new(instance))

	return self
end

return table.freeze(WheelClient) :: {
	new: typeof(WheelClient.new),
}
