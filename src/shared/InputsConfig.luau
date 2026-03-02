local Input = require("./Services/InputService/InputTypes")

return {
	Player = Input.Context(1, "Player", {
		Sprint = Input.BoolAction(1, "Sprint", {
			{ KeyCode = "LeftShift" },
		}),
		Interact = Input.BoolAction(2, "Interact", { { KeyCode = "E" } }),
	}, 1000),
	Vehicle = Input.Context(2, "Vehicle", {
		Throttle = Input.Action1D(1, "Throttle", { { Up = "W" } }),
		Brake = Input.Action1D(2, "Brake", { { Up = "S" } }),
		Steer = Input.Action1D(3, "Steering", { { Up = "A", Down = "D" } }),
		Ignition = Input.Action1D(9, "Ignition", { { KeyCode = "I" } }),
		Clutch = Input.Action1D(10, "Clutch", { { Up = "LeftShift" } }),
		ShiftUp = Input.BoolAction(11, "Shift up", { { KeyCode = "E" } }),
		ShiftDown = Input.BoolAction(12, "Shift down", { { KeyCode = "Q" } }),
		Handbrake = Input.BoolAction(
			13,
			"Handbrake",
			{ { KeyCode = "Space" } }
		),
		Leave = Input.BoolAction(14, "Leave", { { KeyCode = "Return" } }),
		CameraMode = Input.BoolAction(
			15,
			"Switch view mode",
			{ { KeyCode = "V" } }
		),
		Lights = Input.BoolAction(4, "Toggle lights", { { KeyCode = "L" } }),
		Hazards = Input.BoolAction(5, "Toggle hazards", { { KeyCode = "X" } }),
		LTurn = Input.BoolAction(6, "Left turn signal", { { KeyCode = "Z" } }),
		RTurn = Input.BoolAction(7, "Right turn signal", { { KeyCode = "C" } }),
		Horn = Input.BoolAction(8, "Horn", { { KeyCode = "H" } }),
	}, 1500),
}
