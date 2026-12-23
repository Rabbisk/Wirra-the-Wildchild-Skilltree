local WILDCHILD_CONFIG = TUNING.WILDCHILD_CONFIG or {}
local STATS = WILDCHILD_CONFIG.stats or {}
local CHARACTER = WILDCHILD_CONFIG.character or {}
local SANITY_SETTINGS = WILDCHILD_CONFIG.sanity or {}
local WORK_SETTINGS = WILDCHILD_CONFIG.work or {}
local SKILL_SETTINGS = WILDCHILD_CONFIG.skills or {}
local SLEEP_SETTINGS = WILDCHILD_CONFIG.sleep or {}
local SWIM_SETTINGS = WILDCHILD_CONFIG.swim or {}
local DIET_SETTINGS = WILDCHILD_CONFIG.diet or {}
local RESEARCH_SETTINGS = WILDCHILD_CONFIG.research or {}
local HOUND_SETTINGS = WILDCHILD_CONFIG.hounds or {}
local SUMMONED_HOUNDS = HOUND_SETTINGS.summoned or {}

local assets = {
	Asset("ANIM", "anim/hound_plushies.zip"),

	Asset("ATLAS", "images/inventoryimages/hound_plushies.xml"),
	Asset("IMAGE", "images/inventoryimages/hound_plushies.tex"),
}

local function WildchildNumber(value, fallback)
	local number = GLOBAL.tonumber(value)
	return number ~= nil and number or fallback
end


local startinginventory = WildchildNumber(CHARACTER.starting_inventory, 4)
local speedoption = CHARACTER.speed_multiplier
local wildchild_packmember_config = CHARACTER.packmember_enabled
local wildchild_packleader_config = CHARACTER.packleader_enabled
local winter_insulation_config = CHARACTER.winter_insulation
local summer_insulation_config = CHARACTER.summer_insulation
local monster_config = CHARACTER.monster_mode
local damage_config = CHARACTER.damage_multiplier
local damage_resistance_config = CHARACTER.damage_resistance
local health_regen_amount_config = CHARACTER.health_regen_amount
local health_regen_rate_config = CHARACTER.health_regen_rate
local min_temp_config = CHARACTER.min_temperature
local freezing_damage_config = CHARACTER.freezing_damage
local freezing_resistance_config = CHARACTER.freezing_resistance
local max_temp_config = CHARACTER.max_temperature
local overheating_fire_damage_config = CHARACTER.overheating_fire_damage
local lightning_strike_chance_config = CHARACTER.lightning_strike_chance
local snow_health_regen_amount_config = CHARACTER.snow_health_regen_amount
local snow_health_regen_config = CHARACTER.snow_health_regen_rate
local naturallywarm = CHARACTER.naturally_warm

local night_sanity_drain_config = SANITY_SETTINGS.night_drain
local aura_drain_monsters_config = SANITY_SETTINGS.monster_aura_drain
local aura_drain_friendly_ghosts_config = SANITY_SETTINGS.friendly_ghost_aura_drain
local sanity_aura_config = SANITY_SETTINGS.aura
local sanity_aura_percent_required_config = SANITY_SETTINGS.aura_percent_required
local nightvision_config = SANITY_SETTINGS.nightvision_enabled

local workmultiplier_config = WORK_SETTINGS.multiplier
local efficientuser_config = WORK_SETTINGS.efficient_user

local grue_dodge_config = SKILL_SETTINGS.grue_dodge
local scarytoprey_config = SKILL_SETTINGS.scary_to_prey
local insomniac_mode = SKILL_SETTINGS.insomniac
local literacy_config = SKILL_SETTINGS.literacy
local bookmaker_config = SKILL_SETTINGS.bookmaker
local crafting_speed_config = SKILL_SETTINGS.crafting_speed

local sleep_hunger_config = SLEEP_SETTINGS.hunger_bonus
local sleep_health_config = SLEEP_SETTINGS.health_bonus
local sleep_sanity_config = SLEEP_SETTINGS.sanity_bonus

local swimming_enabled = SWIM_SETTINGS.enabled
local swim_speed_shoreline_config = SWIM_SETTINGS.shoreline_speed
local swim_speed_sea_config = SWIM_SETTINGS.sea_speed
local swim_wetness_config = SWIM_SETTINGS.wetness_multiplier
local swim_collect_config = SWIM_SETTINGS.collect_mode

local hunger_rate_config = DIET_SETTINGS.hunger_rate
local diet_config = DIET_SETTINGS.mode
local iron_stomach_config = DIET_SETTINGS.iron_stomach
local eat_rotten_config = DIET_SETTINGS.eat_rotten
local starvation_damage_config = DIET_SETTINGS.starvation_damage
local food_health_multiplier_config = DIET_SETTINGS.health_multiplier
local food_hunger_multiplier_config = DIET_SETTINGS.hunger_multiplier
local food_sanity_multiplier_config = DIET_SETTINGS.sanity_multiplier

local science_bonus_config = RESEARCH_SETTINGS.science_bonus
local magic_bonus_config = RESEARCH_SETTINGS.magic_bonus
local ancient_bonus_config = RESEARCH_SETTINGS.ancient_bonus
local celestial_bonus_config = RESEARCH_SETTINGS.celestial_bonus

local summoned_hound_limit = SUMMONED_HOUNDS.summon_limit
local summoned_hound_regular_ratio = SUMMONED_HOUNDS.regular_ratio
local summoned_hound_ice_ratio = SUMMONED_HOUNDS.ice_ratio
local summoned_hound_fire_ratio = SUMMONED_HOUNDS.fire_ratio
local summoned_hound_auto_summon_mode = WildchildNumber(SUMMONED_HOUNDS.auto_summon_mode, 0)
local summoned_hound_auto_summon_rate = WildchildNumber(SUMMONED_HOUNDS.auto_summon_rate, 0)


local assets =
{
    Asset( "IMAGE", "images/inventoryimages/wirra_whistles.tex"),
	Asset( "ATLAS", "images/inventoryimages/wirra_whistles.xml"),
}


local function OnSave(inst, data)
  --data._numbeequeenkilled = inst._numbeequeenkilled ~= nil and inst._numbeequeenkilled or nil

  data._wildchild_health = inst.components.health.currenthealth
  data._wildchild_hunger = inst.components.hunger.current
  data._wildchild_sanity = inst.components.sanity.current
end



local function OnLoadStats(inst, data)
  if data ~= nil then
    --inst._numbeequeenkilled = data._numbeequeenkilled or 0

    -- learnt from WX78, current stats have to be saved manually due to these components' save/load logic
    if data._wildchild_health ~= nil then
      inst.components.health.currenthealth = data._wildchild_health
    end

    if data._wildchild_hunger ~= nil then
      inst.components.hunger.current = data._wildchild_hunger
    end

    if data._wildchild_sanity ~= nil then
      inst.components.sanity.current = data._wildchild_sanity
    end
  end


end



local function setMaxHealth(inst, amount)
  inst.components.health.maxhealth = amount
  --inst.components.health:DoDelta(25)
  inst.components.health:ForceUpdateHUD(true)
end

local function setMaxHunger(inst, amount)
  inst.components.hunger.max = amount
  --inst.components.hunger:DoDelta(160)
end

local function setMaxSanity(inst, amount)
  inst.components.sanity.max = amount
  --inst.components.sanity:DoDelta(25)
end

local function glut(inst)--step 1
	setMaxHunger(inst, TUNING.WILDCHILD_HUNGER_GLUT)
end

local function leader(inst)--step 1
	setMaxHealth(inst, inst._OldHealth + 25)
	--setMaxSanity(inst, inst._OldSanity + 25)
end

local function setDefaultStats(inst)--step 1

  if inst.components.skilltreeupdater:IsActivated("body_2") then
	setMaxHunger(inst, TUNING.WILDCHILD_HUNGER_GLUT)
  else
	setMaxHunger(inst, inst._OldHunger)
  end

  if inst.components.skilltreeupdater:IsActivated("body_of_warg") then
	setMaxHealth(inst, inst._OldHealth + 25)
  	--setMaxSanity(inst, inst._OldSanity + 25)
  else
	setMaxHealth(inst, inst._OldHealth)
  	--setMaxSanity(inst, inst._OldSanity)
  end
end

local function caculatehungerdrain(inst)
	if inst ~= nil then
		local Hungerdrain = TUNING.WILSON_HUNGER_RATE
		local number = 1
		if inst.components.skilltreeupdater:IsActivated("body_1") then
			number = number + 0.15
		end

		if inst.components.skilltreeupdater:IsActivated("body_2") then
			number = number + 0.15
		end

		if inst.components.skilltreeupdater:IsActivated("body_3") then
			number = number + 0.15
		end
		return Hungerdrain * number
	else
		return 1
	end
end

local function OnActivateSkill(inst, data)--step 2
	-- --print("ON ACTIVATE", data.skill, GetTime())
	if data and data.skill then
		if data.skill == "body_2" then
			glut(inst)
    		inst.components.hunger:DoDelta(160)
			inst.components.hunger.hungerrate = caculatehungerdrain(inst)
		end
	end

	if data and data.skill then
		if data.skill == "body_of_warg" then
			leader(inst)
		end
	end
end

local function OnDeactivateSkill(inst, data)-- step 2
-- --print("ON DEACTIVATE", data.skill, GetTime())
	if data and data.skill then
		if data.skill == "body_2" then
			setDefaultStats(inst)
			inst.components.hunger.hungerrate = caculatehungerdrain(inst)
		end
	end

	if data and data.skill then
		if data.skill == "body_of_warg" then
			setDefaultStats(inst)
		end
	end
end

local function OnSkillTreeInitialized(inst)
	-- --print("ON SKILL TREE INIT", GetTime())

	local skilltreeupdater = inst.components.skilltreeupdater
	if not skilltreeupdater then
		return
	end


	if skilltreeupdater:IsActivated("body_2") then
		glut(inst)
		inst.components.hunger.hungerrate = caculatehungerdrain(inst)
	else
		setDefaultStats(inst)
	end

	if skilltreeupdater:IsActivated("body_of_warg") then
		leader(inst)
	else
		setDefaultStats(inst)
	end
end



local function OnCorpseRemoved(corpse)
	local inst = corpse._warg
	inst.followercorpses[corpse] = nil
	inst.numfollowercorpses = inst.numfollowercorpses - 1
end

local function RememberFollowerCorpse(inst, corpse)
	if inst.followercorpses[corpse] == nil then
		corpse._warg = inst
		inst.followercorpses[corpse] = true
		inst.numfollowercorpses = inst.numfollowercorpses + 1
		inst:ListenForEvent("onremove", OnCorpseRemoved, corpse)
	end
end

local function ForgetFollowerCorpse(inst, corpse)
	if inst.followercorpses[corpse] ~= nil then
		inst:RemoveEventCallback("onremove", OnCorpseRemoved, corpse)
		OnCorpseRemoved(corpse)
		corpse._warg = nil
	end
end

local function onnewspawn(inst)
	inst.components.health:DoDelta(160)
	inst.components.sanity:DoDelta(160)
	inst.components.hunger:DoDelta(160)
end

local function GetTileInfoAtCoords(map, tx, tz, width, height)
	if map == nil or tx == nil or tz == nil or width == nil or height == nil then
		return nil
	end
	if tx < 0 or tz < 0 or tx > width or tz > height then
		return nil
	end

	local tileid = map:GetTile(tx, tz)
	return tileid ~= nil and GLOBAL.GetTileInfo(tileid) or nil
end


local function updatehealthregen(inst)
	local rate = (health_regen_rate_config > 0 and health_regen_amount_config / health_regen_rate_config or 0) + (snow_health_regen and snow_health_regen_amount_config / snow_health_regen_config or 0)  --Combine the rates using a ternary operator.  --Note: "snow_health_regen" is false by default and becomes true if determined to be so in the temp change function, which is why we don't check if it equals zero here.

	if rate > 0 then  --If rate is greater than zero, begin regen.
		inst.components.health:StartRegen(1, 1 / rate)  --This gives us the reciprocal of the fraction.
	--	print("Health Regen Rate: ", rate, " seconds.")
	else  --If neither rate is active, stop regen.
		inst.components.health:StopRegen()
	end
end


local function GetTileDataAtPoint(map, x, z)
	if map == nil or x == nil or z == nil or x ~= x or z ~= z or map.IsInMapBounds == nil or not map:IsInMapBounds(x, 0, z) then
		return nil
	end

	local tcx, _, tcz = map:GetTileCenterPoint(x, 0, z)
	if tcx == nil or tcz == nil then
		return nil
	end

	local tx, tz = map:GetTileCoordsAtPoint(tcx, 0, tcz)
	if tx == nil or tz == nil then
		return nil
	end

	local tileid = map:GetTile(tx, tz)
	if tileid == nil then
		return nil
	end

	return tx, tz, tcx, tcz, GLOBAL.GetTileInfo(tileid)
end

local function ontemperaturechange_speed(inst)

	local speed_test = nil
	inst.components.locomotor.walkspeed = 0.75
	inst.components.locomotor.runspeed = 6
	local pack = 2 * (1 - (1 - 0.15)^inst.components.leader:CountFollowers("hound"))  --An easier to calculate equation, that limits the speed players can gain by training hounds. (Difference appears at ~12 hound followers.)

	if not inst:HasTag("playerghost") then

		-- Hello again FurryEsk I changed this to a lerp function to be easier to change
		local MaxSpeed = 7.25
		local MinSpeed = 5.25
		local percent = 0
		if inst.components.temperature.current <= 0 then
			percent = 0
		else
			percent = inst.components.temperature.current/70
		end

		if inst.components.skilltreeupdater and inst.components.skilltreeupdater:IsActivated("body_of_fire") then
			percent = 1 - percent
		end



		speed_test = GLOBAL.Lerp(MaxSpeed, MinSpeed, percent) + pack   -- (55/(0.0012*inst.components.temperature.current^2+10)+1.75) + pack  --Note: Have attempted multiple other formulas, but none have felt as natural as this one.
		--7.25 0 temp
		--5.2
		if inst.components.skilltreeupdater and inst.components.skilltreeupdater:IsActivated("body_2") then
			if inst.components.hunger then
				local hunger_percent = inst.components.hunger:GetPercent()
				if hunger_percent < 0.5 then
					speed_test = speed_test - GLOBAL.Lerp(1,0,hunger_percent)
				end
			end
		end

		--Hello FurryEsk! I made it not exclusive to the surface because I don't like things being exclusive to the surface!

		if GLOBAL.TheWorld.state.issummer then  --Small speed debuff in summer.
			if inst.components.skilltreeupdater and inst.components.skilltreeupdater:IsActivated("body_of_fire") then
				speed_test = speed_test + 0.5
			else
				speed_test = speed_test - 0.25
			end
			if not snow_health_regen then  --Healing via snow has not yet begun.
				snow_health_regen = snow_health_regen_config ~= 0
				if snow_health_regen then  --Regen via snow activates so long as the value isn't "0", which would cause a divide by zero error.
					updatehealthregen(inst)
				end
			end
		elseif GLOBAL.TheWorld.state.iswinter then
			if inst.components.skilltreeupdater and inst.components.skilltreeupdater:IsActivated("body_of_fire") then
				speed_test = speed_test - 0.25
			else
				speed_test = speed_test + 0.5
			end
			if snow_health_regen then  --Disable snow healing bonus.
				snow_health_regen = false
				updatehealthregen(inst)
			end
		else
			if snow_health_regen then  --Disable snow healing bonus.
				snow_health_regen = false
				updatehealthregen(inst)
			end
		end

		if not GLOBAL.TheWorld:HasTag("cave") then
			local x, y, z = inst.Transform:GetWorldPosition()


			local map = GLOBAL.TheWorld.Map
			local tx, tz, tcx, tcz, tileinfo = GetTileDataAtPoint(map, x, z)





			local a = 0
			local b = 0
			local byland = 0
			local shortestdistance = nil

			if inst:HasTag("In_Water") then
				local speed_test_unedited = speed_test

				if tileinfo ~= nil and tx ~= nil and tz ~= nil and tcx ~= nil and tcz ~= nil then
					local map_width, map_height = map:GetSize()


					repeat
						b = 0
						repeat

							local scan_tx = tx - 5 + b
							local scan_tz = tz + 5 - a
							local tileinfo = GetTileInfoAtCoords(map, scan_tx, scan_tz, map_width, map_height)  --Scans left to right, top to bottom.

							if tileinfo then

								local dist2d = math.sqrt( ((tcx - 20 + (4 * b)) - x)^2 + ((tcz + 20 - (4 * a)) - z)^2 )  --Scans left to right, top to bottom.

								if tileinfo.is_shoreline == true then

									byland = 1

									if shortestdistance == nil then
										shortestdistance = dist2d
									elseif dist2d < shortestdistance then
										shortestdistance = dist2d
									end
								elseif tileinfo.is_shoreline == nil then
								end
							end

							b =  b + 1
						until( b > 10 )
						a = a + 1
					until( a > 10 )


					if byland == 1 and shortestdistance ~= nil and shortestdistance < 25 then

						print((((swim_speed_shoreline_config - swim_speed_sea_config) * 0.5) * math.cos((math.pi * shortestdistance) * 0.04) + ((swim_speed_shoreline_config + swim_speed_sea_config) * 0.5)))
						speed_test =  speed_test_unedited * (((swim_speed_shoreline_config - swim_speed_sea_config) * 0.5) * math.cos((math.pi * shortestdistance) * 0.04) + ((swim_speed_shoreline_config + swim_speed_sea_config) * 0.5))  --Note: Pack speed bonus is already present, so do not add it again.

					else
						--print("Not by land.")
						speed_test = speed_test_unedited * swim_speed_sea_config
					end
				else
					--If the map can't resolve a valid tile at the current position, fall back to open-ocean behavior instead of crashing on tile lookups.
					speed_test = speed_test_unedited * swim_speed_sea_config
				end

				if inst.components.moisture ~= nil and inst.components.moisture:GetMoisturePercent() ~= nil then  --Become wet while swimming.
					if inst.components.moisture:GetMoisturePercent() < 0.996 then
						inst.components.moisture:SetPercent(inst.components.moisture:GetMoisturePercent() + (0.0025 * swim_wetness_config))
					else
						inst.components.moisture:SetPercent(1)
					end
				end

			end

			if inst.components.drownable and inst.components.drownable:IsOverWater() then  --Appempt to prevent dropping items when jumping from boat.  --Note: Not ideal, can this be done better?
				inst:AddTag("stronggrip")
			else
				if inst:HasTag("stronggrip") then
					inst:RemoveTag("stronggrip")
				end
			end
		else

		end
	else

		speed_test = 6 + pack
	end

--	print("Player Walk Speed: ", inst.components.locomotor.walkspeed)
	--print("Player Run Speed: ", speed_test)
--]]
	inst.components.locomotor.walkspeed =  (speed_test - 0.75) * speedoption
	inst.components.locomotor:SetExternalSpeedMultiplier(inst, "wildchild_speed_mod", speed_test * 0.1666 * speedoption)
end

local function ontemperaturechange_insulation(inst)
	if not inst:HasTag("playerghost") then
		if inst.components.temperature.current <= 0 then
			percent = 0
		else
			percent = inst.components.temperature.current/70
		end

		if inst.components.skilltreeupdater and inst.components.skilltreeupdater:IsActivated("body_of_fire") then
			percent = 1 - percent
			inst.components.temperature.inherentsummerinsulation = GLOBAL.Lerp(120, 0, percent)
		else
			inst.components.temperature.inherentinsulation = GLOBAL.Lerp(120, 0, percent)
		end

		  --Winter insulation increases as the player gets colder.
	end
end

local function missfamily(inst)
	local talkerstring = "This would be better with family."
	local mathrado = math.random(3)
	local number = 0

	for v, _ in pairs(inst.components.leader.followers) do
		if v:HasTag("hound") then
			number = number + 1
			talkerstring = "I wish they were all here."
		end
		if number >= 3 then
			talkerstring = "It's nice to eat with family."
			break
		end
	end
	if mathrado == 1  then
		inst.components.talker:Say(talkerstring)
	end
end

local function ToggleUniqueVetCurse(inst, toggle)
    --print("thisdoesnothing")
end


local function OnAttackOther(inst, data)
	if not data then
		return
	end
	local number = 0
	local hit = -1.5
	local target = data.target
	local talkerstring = "They would have enjoyed this."

	if not target or target == inst then
		return
	end


	for v, _ in pairs(inst.components.leader.followers) do
		if v:HasTag("hound") then
			number = number + 1
			hit = hit + 0.5
			talkerstring = "I wish they were all here."
		end

		if number >= 3 then
			break
		end
	end

	if hit < 0 and not (target:HasTag("nightmarecreature") or target:HasTag("shadowcreature") ) then
		local mathrado = math.random(10)
		if mathrado == 1 then
			inst.components.talker:Say(talkerstring)
		end
		inst.components.sanity:DoDelta(hit)
	end

	if inst.components.skilltreeupdater:IsActivated("leader_2") or inst.components.skilltreeupdater:IsActivated("leader_1") then
		if target:IsValid() then
			local x, y, z = inst.Transform:GetWorldPosition()
			local allies = TheSim:FindEntities(x, y, z, 15, { "_combat", "_health", "hound" }, { "INLIMBO", "player" })
			local AlliesWarg = TheSim:FindEntities(x, y, z, 15, { "_combat", "_health", "warg" }, { "INLIMBO", "player" })

			for i, e in pairs(AlliesWarg) do
				if e ~= target and not (e:IsInLimbo() or e.components.health:IsDead()) then
					if inst.components.skilltreeupdater:IsActivated("leader_2") then
						e.components.combat:SetTarget(target)
						--e._focusatktime = GLOBAL.GetTime() + 5
					end
				end
			end
			for i, e in pairs(allies) do
				if e ~= target and e.components.follower and e.components.follower.leader == inst and not (e:IsInLimbo() or e.components.health:IsDead()) then
					if inst.components.skilltreeupdater:IsActivated("leader_2") then
						e.components.combat:SetTarget(target)
						--e._focusatktime = GLOBAL.GetTime() + 5
					end

					if inst.components.skilltreeupdater:IsActivated("leader_1") then
						e.components.debuffable:AddDebuff("hound_rally_buff", "hound_rally_buff")
					end


				end
			end
		end
	end

end



local function eat(inst)
	local chance = 5
	if inst.components.skilltreeupdater:IsActivated("body_1") then
		if inst.components.hunger:GetPercent() < 0.5 then
			if inst.sg ~= nil and inst.sg.currentstate ~= nil and inst.sg.currentstate.name ~= "soakin" and inst.sg.currentstate.name ~= "knockout" then
				for k,v in pairs(inst.components.inventory.itemslots) do
					if math.random(chance) <= 1 then
						if v.components.edible then
							if v:HasTag("fooddrink") then
								inst.components.eater:Eat(v, inst)
								inst.sg:GoToState("addon_drink")
							elseif v:HasTag("quickeat") then
								inst.components.eater:Eat(v, inst)
								inst.sg:GoToState("quickeat")
							else
								inst.components.eater:Eat(v, inst)
								inst.sg:GoToState("eat")
							end
						end
						break
					else
						--chance = chance - 1
					end

				end
			end
		end
	end
end



AddPrefabPostInit("wildchild", function(inst)

	local MaxHp = inst.components.health.maxhealth
	inst.components.health:SetMaxHealth(MaxHp-100)
	inst._OldHealth = inst.components.health.maxhealth

	local MaxSanity = inst.components.sanity.max
    inst.components.sanity:SetMax(MaxSanity+30)
	inst._OldSanity = inst.components.sanity.max

	local MaxHunger = inst.components.hunger.max
	inst.components.hunger:SetMax(MaxHunger+55)
	inst._OldHunger = inst.components.hunger.max

	inst._hound_summon_limit_addon = 0
	inst._wildchild_attack_speed = 1

	--inst.wildchild_speed_task:Cancel()
	inst.wildchild_speed_task = nil

	inst.wildchild_speed_task = inst:DoPeriodicTask(0.3, ontemperaturechange_speed)
	inst._eat_on_random = inst:DoPeriodicTask(5, eat)

	inst.components.combat.damagemultiplier = inst.components.combat.damagemultiplier - 0.25

	if not GLOBAL.TheWorld.ismastersim then
		return inst
	end

	if winter_insulation_config == 1 then
		inst:ListenForEvent("temperaturedelta", ontemperaturechange_insulation)
	else

		inst.components.temperature.inherentinsulation = winter_insulation_config
	end

	local old_values = {}

	inst.components.inventory.GiveItem = nil
	old_values.oldgiveitem = inst.components.inventory.GiveItem or function() end
	inst.components.inventory.GiveItem = function(self, item, ...)
		if inst:HasTag("In_Water") then
			--if item.components.equippable.equipslot and item.components.equippable.equipslot and inst.components.inventory then  --Test code.  --Note: This caused an error once, but has not been repeatable.
			if item ~= nil and item.components ~= nil and item.components.equippable and item.components.equippable.equipslot and inst.components.inventory:IsItemEquipped(item) and not inst.components.skilltreeupdater:IsActivated("whistle_0") then
				--inst.components.talker:Say("2222222222")  --Item is prevented from being unequipt
				return
			end
		end
		return old_values.oldgiveitem(self, item, ...)
	end

	inst.components.inventory.Equip = nil
	old_values.oldequip = inst.components.inventory.Equip or function() end
	inst.components.inventory.Equip = function(self, item, ...)
		if inst:HasTag("In_Water") then
			if item == nil or item.components == nil or item.components.equippable == nil or not item:IsValid() or item.components.equippable:IsRestricted(self.inst) then
				return
			end
			if item.components.equippable.equipslot and not inst.components.skilltreeupdater:IsActivated("whistle_0") then  --Determine if tools can be picked up while swimming.  --Note: Also allows tools to be used while swimming, which isn't desireable.
				--inst.components.talker:Say("111111111")  --Item is prevented from being equipt.
				return
			end
		end
		return old_values.oldequip(self, item, ...)
	end

	inst.components.inventory.Unequip = nil
	old_values.oldunequip = inst.components.inventory.Unequip or function() end
	inst.components.inventory.Unequip = function(self, equipslot, ...)
		if inst:HasTag("In_Water") then
			if equipslot and not inst.components.skilltreeupdater:IsActivated("whistle_0") then
				--inst.components.talker:Say("3333333333")
				return
			end
		end
		return old_values.oldunequip(self, equipslot, ...)
	end

	inst.components.inventory.DropItem = nil
	old_values.olddropitem = inst.components.inventory.DropItem or function() end
	inst.components.inventory.DropItem = function(self, item, ...)
		if inst:HasTag("In_Water") then
			--if item.components.equippable.equipslot and item.components.equippable.equipslot then  --Test code.  --Note: This caused an error once, but has not been repeatable.
			if item ~= nil and item.components ~= nil and item.components.equippable and item.components.equippable.equipslot and inst.components.inventory:IsItemEquipped(item) and not inst.components.skilltreeupdater:IsActivated("whistle_0") then  --Note: Produced error.
				--inst.components.talker:Say("44444444444")  --Boomerang is prevented, as well as simply dropping most items.
				return
			end
		end
		return old_values.olddropitem(self, item, ...)
	end


	inst.UMToggleUniqueVetCurse = ToggleUniqueVetCurse

	inst:ListenForEvent("oneat", missfamily)
	inst.components.eater.custom_stats_mod_fn = function(inst, health_delta, hunger_delta, sanity_delta)
		local storesanitydelta = sanity_delta
		local currenthealthpercent = inst.components.health.currenthealth / inst.components.health.maxhealth
		--local percent = inst.components.temperature.current / 70
		local Firemin = 0
		local min = -0.25
		local max = 1
		local Firemax = 0.25
		local mult = GLOBAL.Lerp(min,max,currenthealthpercent)
		local hungeramount = 0
		--local nofamily = hasfamily(inst)
		local nofamilysanityloss = 0
		local number = 0

		local houndcount = inst.components.leader:CountFollowers("hound")
		local percent = houndcount / 3
		if houndcount >= 3 then
			percent = 1
			houndcount = 3
		end
		local sanitymult = GLOBAL.Lerp(0.5, 1, percent)
		local nofamilymult = 0.30 - (houndcount*0.1)
		storesanitydelta = sanity_delta * sanitymult




		if inst.components.skilltreeupdater:IsActivated("body_2") and inst:HasTag("vetcurse") then
			hungeramount = (hunger_delta * mult) * 0.1
		elseif inst.components.skilltreeupdater:IsActivated("body_2") then
			hungeramount = (hunger_delta) * 0.1
		end


		if inst:HasTag("vetcurse") then
			if health_delta < 0 then
				nofamilysanityloss =  (((hunger_delta * mult)) * nofamilymult)
			else
				nofamilysanityloss =  (((health_delta * mult) + (hunger_delta * mult)) * nofamilymult)
			end
		else
			if health_delta < 0 then
				nofamilysanityloss =  (hunger_delta) * nofamilymult
			else
				nofamilysanityloss =  ((health_delta) + hunger_delta) * nofamilymult
			end
		end
		--print("storesanitydelta: ",storesanitydelta," hungeramount: ",hungeramount ," nofamilysanityloss: ", nofamilysanityloss)

		if inst:HasTag("vetcurse") and inst.components.health then
			return health_delta * (mult), hunger_delta * mult, (storesanitydelta * mult) + hungeramount - nofamilysanityloss
		else
			return health_delta , hunger_delta, storesanitydelta + hungeramount - nofamilysanityloss
		end
	end

	inst:ListenForEvent("onattackother", OnAttackOther)
	inst:ListenForEvent("onactivateskill_server", OnActivateSkill)-- step 3
	inst:ListenForEvent("ondeactivateskill_server", OnDeactivateSkill)
	inst:ListenForEvent("ms_skilltreeinitialized", OnSkillTreeInitialized)

    inst._hounds_love = nil
	inst.numfollowercorpses = 0
	inst.followercorpses = {}
	inst.RememberFollowerCorpse = RememberFollowerCorpse
	inst.ForgetFollowerCorpse = ForgetFollowerCorpse

	inst._OnSave = OnSave
	inst._OnLoad = OnLoadStats
	inst._OnNewSpawn = onnewspawn
end)



AddPrefabPostInit("warg_plush", function (inst)
	local anim = inst.entity:AddAnimState()

	anim:SetBank("hound_plushies")
	anim:SetBuild("hound_plushies")
	anim:PlayAnimation("varg_plush")

	if not GLOBAL.TheWorld.ismastersim then
		return inst
	end

	if inst.components.inventoryitem then
		inst.components.inventoryitem.imagename = "warg_plush"
		inst.components.inventoryitem.atlasname = "images/inventoryimages/hound_plushies.xml"
	else
		inst:AddComponent("inventoryitem")
		inst.components.inventoryitem.imagename = "warg_plush"
		inst.components.inventoryitem.atlasname = "images/inventoryimages/hound_plushies.xml"
	end
end)