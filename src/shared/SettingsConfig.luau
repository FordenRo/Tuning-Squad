local Setting = require("./Services/SettingsService/SettingTypes")

local Gameplay = Setting.Tab("Gameplay", 1)
local Controls = Setting.Tab("Controls", 2)

local MSteer = Setting.Group("Mouse steering", Controls)

return {
	ShowFPS = Setting.Flag(1, "Show framerate", false, Gameplay),

	MSteerSensivity = Setting.Slider(
		2,
		"Sensivity",
		1,
		0.05,
		4,
		0.05,
		MSteer,
		1
	),
	MSteerDZone = Setting.Slider(3, "Deadzone", 0, 0, 0.9, 0.05, MSteer, 2),
	MSteerWidth = Setting.Slider(
		4,
		"Steering width",
		0.7,
		0.1,
		1,
		0.05,
		MSteer,
		3
	),
	MSteerExp = Setting.Slider(5, "Exponential", 1, 0.8, 1.5, 0.1, MSteer, 4),
	MSteerCursorY = Setting.Slider(6, "Cursor Y", 0.2, 0, 1, 0.1, MSteer, 5),
}
