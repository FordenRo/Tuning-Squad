local RunService = game:GetService("RunService")

local Component = require("../Packages/Component")
local Signal = require("../Packages/Signal")
local Trove = require("../Packages/Trove")

local VehicleSeat = { change = {} }
VehicleSeat.extends = Component

export type CVehicleSeat = {
	Occupant: Humanoid?,
	Seated: Signal.Signal<Humanoid>,
	Leaved: Signal.Signal<>,

	Sit: (self: CVehicleSeat, humanoid: Humanoid) -> (),
	Leave: (self: CVehicleSeat, humanoid: Humanoid) -> (),
} & Component.Component<{
	PromptAttachment: Attachment,
	LeaveAttachment: Attachment,
} & VehicleSeat>

type Self = {
	trove: Trove.Trove,
	prompt: ProximityPrompt,
} & CVehicleSeat

function VehicleSeat.new(instance: Instance): CVehicleSeat
	local self: Self = Component(instance, VehicleSeat)

	self.trove = Trove.new()

	self:RawSet("Occupant", self.Instance.Occupant)
	self.trove:Add(
		self.Instance
			:GetPropertyChangedSignal("Occupant")
			:Connect(function() self.Occupant = self.Instance.Occupant end)
	)

	if RunService:IsServer() then initServer(self) end

	self.trove:AttachToInstance(self.Instance)
	return self
end

function initServer(self: Self) CreatePrompt(self) end

function CreatePrompt(self: Self)
	self.prompt = Instance.new("ProximityPrompt")
	self.prompt.ObjectText = "Vehicle"
	self.prompt.ActionText = "Drive"
	self.prompt.KeyboardKeyCode = Enum.KeyCode.F
	self.prompt.MaxActivationDistance = 6
	self.prompt.RequiresLineOfSight = false
	self.prompt.Parent = self.Instance.PromptAttachment

	self.trove:Add(
		self.prompt.Triggered:Connect(
			function(player: Player)
				self:Sit(player:FindFirstChildOfClass("Humanoid"))
			end
		)
	)
end

function VehicleSeat.Sit(self: Self, humanoid: Humanoid)
	self.Instance:Sit(humanoid)
end

function VehicleSeat.Leave(self: Self)
	if not self.Occupant then return end

	local seatWeld: Weld = self.Instance:FindFirstChild("SeatWeld")
	seatWeld:Destroy()

	local character: Model = self.Occupant.Parent
	character:PivotTo(self.Instance.LeaveAttachment.WorldCFrame)
end

function VehicleSeat.change.Occupant(self: Self)
	self.Instance.Occupant = self.Occupant
	if self.Occupant then
		self.Seated:Fire(self.Occupant)
	else
		self.Leaved:Fire()
	end
	if RunService:IsServer() then self.prompt.Enabled = self.Occupant == nil end
end

return table.freeze(VehicleSeat) :: {
	new: typeof(VehicleSeat.new),
}
