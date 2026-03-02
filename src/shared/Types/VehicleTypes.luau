local Array = require("../Packages/Array")
local Component = require("../Packages/Component")
local Engine = require("../Classes/Engine")
local Transmission = require("../Classes/Transmission")
local VehicleSeat = require("../Classes/VehicleSeat")

local Actions = {}

export type IgnitionState = "Off" | "On" | "Acc" | "Starting"

export type Vehicle = {
	Driver: Player?,
	IsDriven: boolean,
	Owner: Player,
	IsOwned: boolean,
	Passengers: { Player },
	Wheels: Array.Array<Wheel>,
	Seats: Array.Array<VehicleSeat.CVehicleSeat>,
	Weight: number,
	SteerRatio: number,
	LockToLock: number,
	Ackerman: number,
	Engine: Engine.Engine,
	Transmission: Transmission.Transmission,
	RootPart: Part,
	IgnitionState: IgnitionState,

	GetWheel: (self: Vehicle, name: string) -> Wheel,
} & Component.Component<VehicleInstance>

export type Wheel = {
	Vehicle: Vehicle,
	Type: "F" | "R",
	Side: "R" | "L",
	--- Weight [kg].
	Weight: number,
	Caster: number,
	Toe: number,
	Camber: number,
} & Component.Component<WheelInstance>

type VehicleInstance = {
	RootPart: Part,
	Wheels: Model,
	DriveSeat: {
		Flip: AlignOrientation,
		ProximityPrompt: ProximityPrompt,
	} & VehicleSeat,
	Seats: Model,
	Body: {
		Collider: MeshPart,
		Aerodynamics: {
			Drag: Part,
			FDownforce: Part,
			RDownforce: Part,
		} & Model,
		Deformation: {
			EngineBlow: Part,
			BlowSmokeParts: Model,
		} & Model,
		Sounds: Model,
		Lights: {
			Front: Model,
			Rear: Model,
			TurnRight: Model,
			TurnLeft: Model,
			Reverse: Model,
			Brake: Model?,
		} & Model,
	} & Model,
	Misc: Model,
} & Model

type WheelInstance = {
	SuspensionGeometry: Model,
} & Part

return {
	Actions = Actions,
}
