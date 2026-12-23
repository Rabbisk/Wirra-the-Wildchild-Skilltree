local function OnlyInspecting(inst,target)
	local picker = inst ~= nil and inst.components ~= nil and inst.components.playeractionpicker or nil
	return target ~= nil
	and target ~= inst
	and target:HasTag("inspectable")
	and picker ~= nil
	and picker:SortActionList({ACTIONS.LOOKAT}, target, nil)
	or nil
end

local function WildChildActionFilter(inst, action)
	return action == ACTIONS.LOOKAT
end

local function EmptyActionOverride()
end

local function DisablePlayerActions(inst)
	if inst == nil or inst._wildchild_actions_disabled then
		return
	end

	inst._wildchild_actions_disabled = true
	inst._wildchild_action_overrides = inst._wildchild_action_overrides or {}

	if inst.components.playercontroller ~= nil then
		inst._wildchild_action_overrides.actionbuttonoverride = inst.components.playercontroller.actionbuttonoverride
		inst.components.playercontroller.actionbuttonoverride = EmptyActionOverride
	end

	if inst.components.playeractionpicker ~= nil then
		inst._wildchild_action_overrides.leftclickoverride = inst.components.playeractionpicker.leftclickoverride
		inst._wildchild_action_overrides.rightclickoverride = inst.components.playeractionpicker.rightclickoverride
		inst._wildchild_action_overrides.pointspecialactionsfn = inst.components.playeractionpicker.pointspecialactionsfn
		inst.components.playeractionpicker.leftclickoverride = OnlyInspecting
		inst.components.playeractionpicker.rightclickoverride = EmptyActionOverride
		inst.components.playeractionpicker.pointspecialactionsfn = nil  --Note: Redundant?
		inst.components.playeractionpicker:PushActionFilter(WildChildActionFilter, 99)  --Test code.
	end
end

local function EnablePlayerActions(inst)
	if inst == nil or not inst._wildchild_actions_disabled then
		return
	end

	inst._wildchild_actions_disabled = nil
	local old_values = inst._wildchild_action_overrides or {}

	if inst.components.playercontroller ~= nil then
		inst.components.playercontroller.actionbuttonoverride = old_values.actionbuttonoverride
	end

	if inst.components.playeractionpicker ~= nil then
		inst.components.playeractionpicker.leftclickoverride = old_values.leftclickoverride
		inst.components.playeractionpicker.rightclickoverride = old_values.rightclickoverride
		inst.components.playeractionpicker.pointspecialactionsfn = old_values.pointspecialactionsfn
		inst.components.playeractionpicker:PopActionFilter(WildChildActionFilter)  --Test code.
	end

	inst._wildchild_action_overrides = nil
end


return {EnablePlayerActions = EnablePlayerActions,
		DisablePlayerActions = DisablePlayerActions,}

