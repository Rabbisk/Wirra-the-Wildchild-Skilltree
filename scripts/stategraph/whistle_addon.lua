local FRAMES = GLOBAL.FRAMES
local ACTIONS = GLOBAL.ACTIONS

local function HandleInstrumentAssets(inst, build, symbol)
    local inv_obj = inst.bufferedaction ~= nil and inst.bufferedaction.invobject or nil
    local override_build, override_symbol, override_sound
    if inv_obj and inv_obj.components.instrument then
        override_build, override_symbol, override_sound = inv_obj.components.instrument:GetAssetOverrides()
        inst.sg.statemem.sound = override_sound
    end
    local skin_build = inv_obj and inv_obj:GetSkinBuild() or nil
    if skin_build ~= nil then
        inst.AnimState:OverrideItemSkinSymbol(symbol, skin_build, override_symbol or symbol, inv_obj.GUID, override_build or build)
    else
        inst.AnimState:OverrideSymbol(symbol, override_build or build, override_symbol or symbol)
    end
    return inv_obj
end

local function New_whistle()
	return GLOBAL.State{
        name = "play_whistle_addon",
		tags = { "doing", "busy", "playing" },

        onenter = function(inst)
            inst.components.locomotor:Stop()
            inst.AnimState:PlayAnimation("action_uniqueitem_pre")
            inst.AnimState:PushAnimation("whistle", false)
            local inv_obj = HandleInstrumentAssets(inst, "houndwhistle", "hound_whistle01")
			inst.components.inventory:ReturnActiveActionItem(inv_obj)
        end,

        timeline =
        {
            GLOBAL.TimeEvent(20 * FRAMES, function(inst)
                if inst:PerformBufferedAction() then
					inst.SoundEmitter:PlaySound(inst.sg.statemem.sound or "dontstarve/common/together/houndwhistle")
                else
					inst.sg.statemem.action_failed = true
					inst.AnimState:SetFrame(35)
                end
            end),
			GLOBAL.TimeEvent(27 * FRAMES, function(inst)
				if inst.sg.statemem.action_failed then
					inst.sg:RemoveStateTag("busy")
				end
			end),
			GLOBAL.TimeEvent(30 * FRAMES, function(inst)
				inst.sg:RemoveStateTag("busy")
			end),
        },

        events =
        {
            GLOBAL.EventHandler("animqueueover", function(inst)
                if inst.AnimState:AnimDone() then
                    inst.sg:GoToState("idle")
                end
            end),
        },

		onexit = function(inst)
			inst.AnimState:ClearOverrideSymbol("hound_whistle01")
		end,
    }
end

local function New_whistle_client()
	return GLOBAL.State{
		name = "play_whistle_addon",
		server_states = { "play_whistle_addon" },
		forward_server_states = true,
		onenter = function(inst) inst.sg:GoToState("action_uniqueitem_busy") end,
	}
end

AddStategraphActionHandler("wilson", GLOBAL.ActionHandler(ACTIONS.PLAY, function(inst, action)
	if action.invobject ~= nil then
		return (action.invobject:HasTag("flute") and "play_flute")
                or (action.invobject:HasTag("horn") and "play_horn")
                or (action.invobject:HasTag("bell") and "play_bell")
                or (action.invobject:HasTag("whistle") and "play_whistle")
                or (action.invobject:HasTag("whistle_addon") and "play_whistle_addon")
		        or nil
	end
end))

AddStategraphActionHandler("wilson_client", GLOBAL.ActionHandler(ACTIONS.PLAY, function(inst, action)
	if action.invobject ~= nil then
		return (action.invobject:HasTag("flute") and "play_flute")
                or (action.invobject:HasTag("horn") and "play_horn")
                or (action.invobject:HasTag("bell") and "play_bell")
                or (action.invobject:HasTag("whistle") and "play_whistle")
                or (action.invobject:HasTag("whistle_addon") and "play_whistle_addon")
		        or nil
	end
end))

AddStategraphState("wilson", New_whistle())

AddStategraphState("wilson_client",New_whistle_client())










local old_play_fn = ACTIONS.PLAY.fn

local function HoundsFuryIsCharged(inst)
	if inst then -- false == can play true == you cannot 
		if inst.components and inst.components.rechargeable and inst.components.rechargeable:IsCharged() then
			return false
        elseif inst.components and inst.components.rechargeable and not inst.components.rechargeable:IsCharged() then
            return true
        elseif inst.components and not inst.components.rechargeable then
            return false
		end
	end
end

local function HoundsFuryIsFuled(inst)
	if inst then
		if inst.components.fueled then
			return 
		end
	end
end

AddComponentAction("INVENTORY", "instrument", function(inst, doer, actions)
	if HoundsFuryIsCharged(inst) then
		for i = #actions, 1, -1 do
			if actions[i] == ACTIONS.PLAY then
				table.remove(actions, i)
			end
		end
	end
end)

ACTIONS.PLAY.fn = function(act)
	--[[if act.invobject ~= nil and not HoundsFuryIsCharged(act.invobject) and not HoundsFuryIsFuled(act.invobject) or act.invobject:HasTag("broken") then
		return false
	end--]]
	return old_play_fn(act)
end