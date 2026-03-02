local Base = require("./Base")
local Class = require("../../Packages/Class")
local Units = require("../../Utils/Units")

local WheelServer = { change = {} }
WheelServer.extends = Base

local AXLE_SIZE = 1
local AXLE_DENSITY = nil

export type WheelServer = {} & Base.Wheel

type Self = { initialCFrame: CFrame } & WheelServer

function WheelServer.new(instance: Instance): WheelServer
	local self: Self = Class(WheelServer, Base.new(instance))

	Initialize(self)

	-- FOR TEST
	self.Weight = 10
	self:RawSet("Caster", 0)
	self:RawSet("Toe", 0)
	self.Camber = 0

	return self
end

function Initialize(self: Self)
	self.Instance.Massless = false
	self.initialCFrame = self.Instance.CFrame

	local arm
	do -- Create Steering Axle
		arm = Instance.new("Part")
		arm.Name = "Arm"
		arm.Anchored = true
		arm.CanCollide = false
		arm.Size = Vector3.one * AXLE_SIZE
		arm.CFrame = self.Instance.CFrame
		arm.CustomPhysicalProperties =
			PhysicalProperties.new(AXLE_DENSITY, 0, 0, 100, 100)
		arm.Transparency = 1
		arm.TopSurface = Enum.SurfaceType.Smooth
		arm.BottomSurface = Enum.SurfaceType.Smooth
		arm.Parent = self.Instance
	end

	local base
	do -- Create wheel spindle
		base = arm:Clone()
		base.Name = "Base"
		base.CFrame = self.Instance.CFrame * CFrame.new(0, AXLE_SIZE, 0)
		base.Parent = self.Instance
	end

	local axle
	do -- Create steering anchor
		axle = arm:Clone()
		axle.Name = "Axle"
		axle.CFrame = self.Instance.CFrame
			* CFrame.new(self.Instance.Size.X / 2 + AXLE_SIZE)
		axle.Parent = self.Instance
	end

	do -- Create powered axle
		local axlep = arm:Clone()
		axlep.Name = "AxleP"
		axlep.CFrame = self.Instance.CFrame
		axlep.Parent = self.Instance
		-- Weld to axle
	end

	do -- Create suspension
		-- weld "Weld" to DriveSeat
		-- weld Hub to base
		-- weld SpringTop to DriveSeat
		for _, v in self.Instance.SuspensionGeometry:QueryDescendants("Part") do
			v.CustomPhysicalProperties =
				PhysicalProperties.new(CUSTOM_SUSP_DENSITY, 0, 0, 0, 0)
			v.Massless = CUSTOM_SUSP_DENSITY == 0
			v.Transparency = 1
		end

		-- spring appearance?
	end

	do -- Init sway bar
		local swayBar: SpringConstraint? =
			self.Instance.SuspensionGeometry:FindFirstChild("SwayBar")
		if swayBar then
			for _, v in { swayBar.Attachment0, swayBar.Attachment1 } do
				v.Position = Vector3.new(
					(v.Parent :: BasePart).CFrame:ToObjectSpace(
						self.Vehicle.RootPart.CFrame
					).Position.X - 0.05
				)
			end
			swayBar.Damping = 20
			swayBar.FreeLength = 0.1
		end
	end
end

function WheelServer.change.Weight(self: Self)
	local density = (self.Weight / Units.Mass)
		/ (math.pi * (self.Instance.Size.Y / 2) ^ 2 * self.Instance.Size.X)

	local current = self.Instance.CurrentPhysicalProperties
	self.Instance.CustomPhysicalProperties = PhysicalProperties.new(
		density,
		current.Friction,
		current.Elasticity,
		current.FrictionWeight,
		current.ElasticityWeight
	)
end

local function reAlignWheel(self: Self)
	self.Instance.CFrame = self.initialCFrame
		* CFrame.Angles(
			math.rad(self.Caster),
			math.rad(self.Toe),
			math.rad(self.Camber)
		)

	for _, v in -- Re-position parts
		self.Instance:QueryDescendants(
			"> #Parts >> BasePart, > #WheelFixed >> BasePart"
		)
	do
		v.CFrame = self.Instance.CFrame
			* self.initialCFrame:ToObjectSpace(v.CFrame)
	end
end

function WheelServer.change.Toe(self: Self) reAlignWheel(self) end
function WheelServer.change.Caster(self: Self) reAlignWheel(self) end
function WheelServer.change.Camber(self: Self) reAlignWheel(self) end

return table.freeze(WheelServer) :: {
	new: typeof(WheelServer.new),
}
