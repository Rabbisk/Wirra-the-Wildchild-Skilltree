
local function DoEatSound(inst, overrideexisting)

    inst.SoundEmitter:PlaySound("dontstarve/wilson/sip")

end

local FRAMES = GLOBAL.FRAMES

local function OwnsPocketRummageContainer(inst, item)
	local owner = item.components.inventoryitem and item.components.inventoryitem:GetGrandOwner() or nil
	if owner == inst then
		return true
	end
	local mount = inst.components.rider and inst.components.rider:GetMount() or nil
	if owner == mount or item == mount then
		return true
	end
end

local function TryResumePocketRummage(inst)
	local item = inst.sg.mem.pocket_rummage_item
	if item then
		if item.components.container and
			item.components.container:IsOpenedBy(inst) and
			OwnsPocketRummageContainer(inst, item)
		then
			inst.sg.statemem.keep_pocket_rummage_mem_onexit = true
			inst.sg:GoToState("start_pocket_rummage", item)
			return true
		end
		inst.sg.mem.pocket_rummage_item = nil
	end
	return false
end

local function drink()
    return GLOBAL.State{
        name = "addon_drink",
		tags = { "busy", "keep_pocket_rummage" },

        onenter = function(inst, foodinfo)
            inst.components.locomotor:Stop()

            --[[local feed = foodinfo and foodinfo.feed
            if feed ~= nil then
                inst.components.locomotor:Clear()
                inst:ClearBufferedAction()
                inst.sg.statemem.feed = foodinfo.feed
                inst.sg.statemem.feeder = foodinfo.feeder
				inst.sg.statemem.feedwasactiveitem = foodinfo.active
                inst.sg:AddStateTag("pausepredict")
                if inst.components.playercontroller ~= nil then
                    inst.components.playercontroller:RemotePausePrediction()
                end
            elseif inst:GetBufferedAction() then
                feed = inst:GetBufferedAction().invobject
            end--]]

            local isdrink = true
            inst.sg.statemem.isdrink = isdrink

			
                inst.AnimState:PlayAnimation(isdrink and "quick_drink_pre" or "quick_eat_pre")
                inst.AnimState:PushAnimation(isdrink and "quick_drink" or "quick_eat", false)
            

            inst.components.hunger:Pause()
        end,

        timeline =
        {
			GLOBAL.FrameEvent(10, DoEatSound),
            GLOBAL.TimeEvent(12 * FRAMES, function(inst)
                if inst.sg.statemem.feed ~= nil then
                    inst.components.eater:Eat(inst.sg.statemem.feed, inst.sg.statemem.feeder)
                else
                    inst:PerformBufferedAction()
                end
				--NOTE: "queue_post_eat_state" can be triggered immediately from the eat action
				if inst.sg.statemem.queued_post_eat_state == nil then
					inst.sg:RemoveStateTag("busy")
					inst.sg:RemoveStateTag("pausepredict")
				end
            end),
			GLOBAL.FrameEvent(21, function(inst)
				if inst.sg.statemem.queued_post_eat_state ~= nil then
					inst.sg:GoToState(inst.sg.statemem.queued_post_eat_state)
				else
					TryResumePocketRummage(inst)
				end
			end),
        },

        events =
        {
			GLOBAL.EventHandler("queue_post_eat_state", function(inst, data)
				--NOTE: this event can trigger instantly instead of buffered
				if data ~= nil then
					inst.sg.statemem.queued_post_eat_state = data.post_eat_state
					if data.nointerrupt then
						inst.sg:AddStateTag("nointerrupt")
					end
				end
			end),
            GLOBAL.EventHandler("animqueueover", function(inst)
                if inst.AnimState:AnimDone() then
					inst.sg:GoToState(inst.sg.statemem.queued_post_eat_state or "idle")
                end
            end),
        },

        onexit = function(inst)
			if inst.sg.statemem.doeatingsfx then
				inst.SoundEmitter:KillSound("eating")
			end
            if not GLOBAL.GetGameModeProperty("no_hunger") then
                inst.components.hunger:Resume()
            end
			--TryReturnItemToFeeder(inst)
			--CheckPocketRummageMem(inst)
        end,
    }
end

AddStategraphState("wilson", drink())