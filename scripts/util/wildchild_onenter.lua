local Actions = require "util/wildchild_actions"
local ClearFloaters = require "prefabs/wildchild_clear_floaters"

local WILDCHILD_CONFIG = TUNING.WILDCHILD_CONFIG or {}
local SWIM_SETTINGS = WILDCHILD_CONFIG.swim or {}
local swim_collect_config = SWIM_SETTINGS.collect_mode

local function checkraincoat(inst)
	--local tiletype = inst:GetCurrentTileType()
	local item = inst.components.inventory and inst.components.inventory:GetEquippedItem(EQUIPSLOTS.BODY)
	if item and item.prefab == "raincoat" then -- or TheWorld:HasTag("cave")  or tiletype == "288" or tiletype == "1" or tiletype == "14595" or TheWorld:HasTag("cave")  t
		return 1
	elseif item and item.prefab == "feather_frock" then
		return 0.9
	elseif item and item.prefab == "armor_sharksuit_um" then
		return 0.8
	elseif item and item.prefab == "armor_reed_um" then
		return 0.35
	elseif item and item.prefab == "trunkvest_summer" then
		return 0.30
	elseif item and item.prefab == "reflectivevest" then
		return 0.20
	elseif item and item.prefab == "um_armor_pyre_nettles" then
		return 0.20
	else
		return 0
	end
end

local function hasfamily(inst)
	if inst.components.leader then
		for v, _ in pairs(inst.components.leader.followers) do
			if v:HasTag("hound") then
				return true
			end
		end
		return false
	else
		return false
	end
end

local function AddMoisture(inst)
	if not TheWorld.ismastersim then return end
	local family = hasfamily(inst)
	if family == false then
		inst.components.sanity:DoDelta(-10)
	end
	if inst.components.moisture ~= nil then
		
			if inst.components.moisture:GetMoisturePercent() < 0.9 then  --Become wet when entering the water.
				local cur = inst.components.moisture:GetMoisturePercent()
				local added = (0.15 * (1 - cur)) + 0.05
				local result = ( cur + added - checkraincoat(inst) * 0.2)
				if result < 0 then
					result = 0
				elseif result < cur then
					result = cur
				end
				inst.components.moisture:SetPercent(result)  --15% of the remaining 'dryness' plus 5%.

			else
				inst.components.moisture:SetPercent(1)
			end
			inst.components.moisture.wet = true
			inst.components.moisture.maxDryingRate = 0.0  --Prevents drying while swimming.
			inst.components.moisture.maxPlayerTempDrying = 0.0
	end
end


local function OnEnter(inst)
	if inst.DynamicShadow ~= nil then
		inst.DynamicShadow:Enable(false)
	end
	if inst:HasTag("playerghost") then
		inst.AnimState:SetBuild("ghost_wildchild_build")
		inst.AnimState:SetBank("ghost")
		ClearFloaters(inst)
	else
		if inst.components.skinner then
			inst.components.skinner:SetSkinMode("swimming_skin")
		end
	end

	inst:AddTag("scarytooceanprey")

	if not inst.components.skilltreeupdater:IsActivated("whistle_0") then  --Determines if you're able/unable to pick up items while swimming.
		Actions.DisablePlayerActions(inst)
	else
		Actions.EnablePlayerActions(inst)
	end

	if TheWorld == nil or not TheWorld.ismastersim then
		if inst.HUD ~= nil then  --Test code.
			if inst.HUD.controls ~= nil and inst.HUD.controls.crafttabs ~= nil then
				inst.HUD.controls.crafttabs:Hide()
			end
		end
		return
	end

	--Unequip item from hand, puts it in inventory. (In rare situations the item will be dropped on the ground due to the inventory and mouse bing full.)

	if not inst.components.skilltreeupdater:IsActivated("whistle_0") then
		if inst.components.inventory then
			local item = inst.components.inventory:Unequip(EQUIPSLOTS.HANDS)
			if item then
				inst.components.inventory:GiveItem(item)
			end
		end
	end


	AddMoisture(inst)

	--Add tag at the end so that items will be unequipped correctly.
	inst:AddTag("In_Water")
end


return OnEnter

