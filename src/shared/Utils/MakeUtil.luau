local MakeUtil = {}

function MakeUtil.Weld(part0: BasePart, part1: BasePart)
	local weld = Instance.new("WeldConstraint")
	weld.Part0 = part0
	weld.Part1 = part1
	weld.Parent = part0
	return weld
end

function MakeUtil.DeepWeld(part: BasePart, instance: Instance)
	if instance:IsA("BasePart") then
		MakeUtil.Weld(part, instance)
		return
	end

	for _, v in
		instance:QueryDescendants("Folder >> BasePart, Model >> BasePart")
	do
		MakeUtil.Weld(part, v)
	end
end

function MakeUtil.Wire(source: Instance, target: Instance)
	local wire = Instance.new("Wire")
	wire.SourceInstance = source
	wire.TargetInstance = target
	wire.Parent = source
	return wire
end

function MakeUtil.Motor(part0: BasePart, part1: BasePart)
	local motor = Instance.new("Motor6D")
	motor.Part0 = part0
	motor.Part1 = part1
	motor.C1 = part1.CFrame:Inverse() * part0.CFrame
	motor.Parent = part0
	return motor
end

return table.freeze(MakeUtil)
