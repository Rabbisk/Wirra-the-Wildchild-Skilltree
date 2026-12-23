-- This item is SCUFFED and needs work

local assets =
{
    Asset("ANIM", "anim/whistle_whip.zip"),
    Asset( "IMAGE", "images/inventoryimages/wildchild_tools.tex"),
	Asset( "ATLAS", "images/inventoryimages/wildchild_tools.xml"),
}

local prefabs = 
{
	"whistle_whip_fx",
}

--[[local function TryStartFx(inst, owner)
	owner = owner
			or inst.components.equippable:IsEquipped() and inst.components.inventoryitem.owner
			or nil

	if owner == nil then
		return
	end

	if not inst.components.fueled:IsEmpty() then
		if inst._vfx_fx_inst ~= nil and inst._vfx_fx_inst.entity:GetParent() ~= owner then
			inst._vfx_fx_inst:Remove()
			inst._vfx_fx_inst = nil
		end

		if inst._vfx_fx_inst == nil then
			inst._vfx_fx_inst = SpawnPrefab("whistle_whip_fx")
			inst._vfx_fx_inst.entity:AddFollower()
			inst._vfx_fx_inst.entity:SetParent(owner.entity)
			inst._vfx_fx_inst.Follower:FollowSymbol(owner.GUID, "swap_object", 15, 70, 0)
		end
	end
end

local function StopFx(inst)
    if inst._vfx_fx_inst ~= nil then
        inst._vfx_fx_inst:Remove()
        inst._vfx_fx_inst = nil
    end
end]]

-------------------------------------------------------------------------------
local function onequip(inst, owner)
    owner.AnimState:OverrideSymbol("swap_object", "whistle_whip", "swap_object")
    owner.AnimState:Show("ARM_carry")
    owner.AnimState:Hide("ARM_normal")


	--TryStartFx(inst, owner)
end

local function onunequip(inst, owner)
    owner.AnimState:Hide("ARM_carry")
    owner.AnimState:Show("ARM_normal")
    owner.AnimState:SetSymbolLightOverride("swap_object", 0)
	owner.AnimState:SetSymbolBrightness("swap_object", 1)

	--StopFx(inst)
end

local function onequiptomodel(inst, owner, from_ground)
    --StopFx(inst)
end


local  function  extendBuff(v, num, SanityDrain, attacker)
    
    --print("Got to extent buff")
    if v:HasDebuff("hounds_fury_buff") then
        local buff = v.components.debuffable:GetDebuff("hounds_fury_buff")
        attacker.components.sanity:DoDelta(-SanityDrain/4)
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + num)
        end
    elseif v:HasDebuff("hounds_fury_plus_buff") then
        local buff = v.components.debuffable:GetDebuff("hounds_fury_plus_buff")
        attacker.components.sanity:DoDelta(-SanityDrain/4)
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + num)
        end
    elseif v:HasDebuff("hounds_fury_d_buff") then
        local buff = v.components.debuffable:GetDebuff("hounds_fury_d_buff")
        attacker.components.sanity:DoDelta(-SanityDrain/4)
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + num)
        end
    elseif v:HasDebuff("hounds_fury_dplus_buff") then
        local buff = v.components.debuffable:GetDebuff("hounds_fury_dplus_buff")
        attacker.components.sanity:DoDelta(-SanityDrain/4)
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + num)
        end
    end

    if v:HasDebuff("briar_hound_thorns_plus_buff") then
        local buff = v.components.debuffable:GetDebuff("briar_hound_thorns_plus_buff")
        attacker.components.sanity:DoDelta(-SanityDrain/4)
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + num)
        end
    elseif v:HasDebuff("briar_hound_thorns_plus_buff") then
        local buff = v.components.debuffable:GetDebuff("briar_hound_thorns_plus_buff")
        attacker.components.sanity:DoDelta(-SanityDrain/4)
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + num)
        end
    end

    if v:HasDebuff("wargs_bellow_buff") then
        local buff = v.components.debuffable:GetDebuff("wargs_bellow_buff")
        attacker.components.sanity:DoDelta(-SanityDrain/4)
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + num)
        end
    elseif v:HasDebuff("wargs_bellow_buff_plus") then
        local buff = v.components.debuffable:GetDebuff("wargs_bellow_buff_plus")
        attacker.components.sanity:DoDelta(-SanityDrain/4)
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + num)
        end
    end

    if v:HasDebuff("shadow_vengeance_wirra") then
        local buff = v.components.debuffable:GetDebuff("shadow_vengeance_wirra")
        attacker.components.sanity:DoDelta(-SanityDrain/4)
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + num)
        end
    elseif v:HasDebuff("shadow_vengeance_plus_wirra") then
        local buff = v.components.debuffable:GetDebuff("shadow_vengeance_plus_wirra")
        attacker.components.sanity:DoDelta(-SanityDrain/4)
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + num)
        end
    elseif v:HasDebuff("shadow_vengeance_d_wirra") then
        local buff = v.components.debuffable:GetDebuff("shadow_vengeance_d_wirra")
        attacker.components.sanity:DoDelta(-SanityDrain/4)
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + num)
        end
    elseif v:HasDebuff("shadow_vengeance_dplus_wirra") then
        local buff = v.components.debuffable:GetDebuff("shadow_vengeance_dplus_wirra")
        attacker.components.sanity:DoDelta(-SanityDrain/4)
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + num)
        end
    end
end

local function SkilltreeAddSanityPlayers(leader, amount)
    local x, y, z = leader.Transform:GetWorldPosition()
	local allies = TheSim:FindEntities(x,y,z, TUNING.HOUNDWHISTLE_RANGE)
    for i,v in ipairs(allies) do
        if leader.components.skilltreeupdater:IsActivated("whistle_1") then 
            if v:HasTag("player") and leader ~= v then
                --print("Giving sanity!")
                v.components.sanity:DoDelta(amount)
            end
        end
    end
end

local function supercrack(inst, target, attacker)
    --print("I got to the super crack function")
    --local owner = inst.components.inventoryitem and inst.components.inventoryitem:GetGrandOwner() or nil
    if attacker then
        if attacker.components.skilltreeupdater and attacker.prefab == "wildchild" then
            local SanityDrain = 0.75
            local SanityGain = 0
            if attacker.components.skilltreeupdater:IsActivated("whistle_3") then
                SanityDrain = 0.375
            end
            if attacker.components.skilltreeupdater:IsActivated("whistle_1") then
                SanityGain = 0.375
                SkilltreeAddSanityPlayers(attacker, SanityGain)
            end

            local heal = TUNING.normal_bonewhip_healing
            if attacker.components.skilltreeupdater:IsActivated("whip_1") then
                heal = heal + TUNING.soul_siphone
            end
            if attacker.components.skilltreeupdater:IsActivated("whip_2") then
                heal = heal + TUNING.shared_pain
            end
            --[[if attacker.components.skilltreeupdater:IsActivated("whip_4") then
                extendBuff(v)
            end--]]
            for v, _ in pairs(attacker.components.leader.followers) do

                
                if attacker.components.skilltreeupdater:IsActivated("whistle_6") then
                    extendBuff(v, 3, SanityDrain, attacker)
                else
                    extendBuff(v, 1.5 , SanityDrain, attacker)
                end

                if v ~= attacker and v.components.combat:HasTarget() then
                    if v.components.health ~= nil and not v.components.health:IsDead() then
                        local currenthealth = v.components.health.currenthealth
                        local maxhealth = v.components.health.maxhealth
                        local num = currenthealth + heal - 10
                        if v.components.sleeper ~= nil then
                            v.components.sleeper:WakeUp()
                        end
                        if num < maxhealth then
                            v.components.health:DoDelta(heal)
                            if attacker.components.skilltreeupdater:IsActivated("whip_1") then attacker.components.health:DoDelta(-TUNING.stats_drain) end
                            if attacker.components.skilltreeupdater:IsActivated("whip_2") then attacker.components.sanity:DoDelta(-TUNING.stats_drain) end
                        end
                    end
                end
            end


            if not target.components.debuffable then
                target:AddComponent("debuffable")
            end

            if attacker.components.skilltreeupdater:IsActivated("whip_3") then
                target.components.debuffable:AddDebuff("bone_whip_weaken", "bone_whip_weaken")
            end

            if attacker.components.skilltreeupdater:IsActivated("whip_4") then
                target.components.debuffable:AddDebuff("bone_whip_shred", "bone_whip_shred")
            end
        end
    end
end

local function whipsupersnapchanceadditive(inst, chance, luck)
    return luck > 0 and chance + (luck * .5)
end



local function onattack(inst, attacker, target)
    inst.SoundEmitter:PlaySound("wanda2/characters/wanda/watch/weapon/attack")
    if inst:HasTag("flamed") then
        inst.SoundEmitter:PlaySound("bone_thread/set_sfx/flame")
    end
    
	if not inst.components.fueled:IsEmpty() then
        if attacker.prefab == "wildchild" then
            if attacker.components.skilltreeupdater:IsActivated("whistle_4") then
                inst.components.fueled:DoDelta(-TUNING.TINY_FUEL/2)
            else
                inst.components.fueled:DoDelta(-TUNING.TINY_FUEL)
            end
        end

        
	end

    --target:PlaySound("dontstarve/bone_thread/set_sfx/bone_whip_attack")
    --inst.components.fueled:DoDelta(-TUNING.TINY_FUEL)
    local owner = inst.components.inventoryitem and inst.components.inventoryitem:GetGrandOwner() or nil
    if target ~= nil and target:IsValid() then
        local chance = 0.20
        if attacker.components.skilltreeupdater then
			if attacker.components.skilltreeupdater:IsActivated("whip_5") then
                inst._chance = inst._chance + 0.15
                chance = 0.25 + inst._chance 
            end
        end

        local snap = SpawnPrefab("fire_fail_fx")

        local x, y, z = inst.Transform:GetWorldPosition()
        local x1, y1, z1 = target.Transform:GetWorldPosition()
        local angle = -math.atan2(z1 - z, x1 - x)
        snap.Transform:SetPosition(x1, y1, z1)
        snap.Transform:SetRotation(angle * RADIANS)

        --impact sounds normally play through comabt component on the target
        --whip has additional impact sounds logic, which we'll just add here

        if TryLuckRoll(attacker, chance, whipsupersnapchanceadditive) then
            snap.Transform:SetScale(3, 2, 3)
            if target.SoundEmitter ~= nil then
                --target.SoundEmitter:PlaySound(inst.skin_sound_small or "dontstarve/common/whip_large", nil, 1)
            end
            supercrack(inst, target, attacker)
            inst._chance = 0
        elseif target.SoundEmitter ~= nil then
            --target.SoundEmitter:PlaySound(inst.skin_sound_small or "dontstarve/common/whip_small", nil, 1)
        end
    end
    
end

local function GetStatus(inst, viewer)
	return (viewer:HasTag("pocketwatchcaster") and inst.components.fueled:IsEmpty()) and "DEPLETED"
			or nil
end

local function OnFuelChanged(inst, data)
    if data and data.percent then
        if data.percent > 0 then
            if not inst:HasTag("isfueled") then
                inst:AddTag("isfueled")
			    inst.components.weapon:SetDamage(TUNING.wirra_rime_bone_whip_damage)
				--TryStartFx(inst)
            end
        else
            inst:RemoveTag("isfueled")
		    inst.components.weapon:SetDamage(7.5)
			--StopFx(inst)
        end
    end
end

local function CLIENT_PlayFuelSound(inst)
	local parent = inst.entity:GetParent()
	local container = parent ~= nil and (parent.replica.inventory or parent.replica.container) or nil
	if container ~= nil and container:IsOpenedBy(ThePlayer) then
		TheFocalPoint.SoundEmitter:PlaySound("dontstarve/HUD/get_gold")
	end
end

local function SERVER_PlayFuelSound(inst)
	local owner = inst.components.inventoryitem.owner
	if owner == nil then
		inst.SoundEmitter:PlaySound("dontstarve/HUD/get_gold")
	elseif inst.components.equippable:IsEquipped() and owner.SoundEmitter ~= nil then
		owner.SoundEmitter:PlaySound("dontstarve/HUD/get_gold")
	else
		inst.playfuelsound:push()
		--Dedicated server does not need to trigger sfx
		if not TheNet:IsDedicated() then
			CLIENT_PlayFuelSound(inst)
		end
	end
end

local function CheckHeat(inst)
    local owner = inst.components.inventoryitem and inst.components.inventoryitem:GetGrandOwner() or nil
    if owner == nil then
        return
    elseif owner ~= nil and owner.components.temperature then
        if owner.components.temperature.current >= 70 and inst:HasTag("isfueled") then
            --inst.components.weapon:SetDamage(TUNING.wirra_rime_bone_whip_damage+17)
            if owner.prefab == "wildchild" then
                if owner.components.skilltreeupdater:IsActivated("body_of_fire") and not inst.components.planardamage then
                    inst.components.weapon:SetDamage(TUNING.wirra_rime_bone_whip_damage+17)
                    inst:AddComponent("planardamage")
                    inst.components.planardamage:SetBaseDamage(25.5)
                end
            end
            if inst.components.equippable:IsEquipped() and inst.components.inventoryitem.owner then
                owner.AnimState:AddOverrideBuild("whistle_whip")
                owner.AnimState:OverrideSymbol("swap_object", "whistle_whip", "swap_object_hot")
                owner.AnimState:OverrideSymbol("fx_art", "whistle_whip", "fx_art")
                inst.components.inventoryitem.imagename = "whistle_whip_hot"
	            inst.components.inventoryitem.atlasname = "images/inventoryimages/wildchild_tools.xml"
                inst:AddTag("flamed")
                inst.components.inventoryitem:ChangeImageName("whistle_whip_hot")
                owner.AnimState:SetSymbolBloom("fx_art")
			    owner.AnimState:SetSymbolLightOverride("fx_art", 1)
				owner.AnimState:SetSymbolBrightness("fx_art", 1.5)
                --owner.AnimState:SetSymbolBloom("swap_object")
			    owner.AnimState:SetSymbolLightOverride("swap_object", 1)
            end
            
        elseif owner.components.temperature.current >= 60 and inst:HasTag("isfueled")  then
            inst.components.weapon:SetDamage(TUNING.wirra_rime_bone_whip_damage+17)
            if inst.components.planardamage then
                inst:RemoveComponent("planardamage")
            end
            inst:RemoveTag("flamed")
        elseif owner.components.temperature.current < 60 and inst:HasTag("isfueled")  then
            inst.components.weapon:SetDamage(TUNING.wirra_rime_bone_whip_damage)
            inst:RemoveTag("flamed")
            if inst.components.equippable:IsEquipped() and inst.components.inventoryitem.owner then
                owner.AnimState:OverrideSymbol("swap_object", "whistle_whip", "swap_object")
            end
            inst.components.inventoryitem.imagename = "whistle_whip"
	        inst.components.inventoryitem.atlasname = "images/inventoryimages/wildchild_tools.xml"
            inst.components.inventoryitem:ChangeImageName("whistle_whip")
            owner.AnimState:ClearOverrideSymbol("fx_art")
            owner.AnimState:SetSymbolBrightness("fx_art", 0)
            --owner.AnimState:ClearOverrideSymbol("fx_art")
            if inst.components.planardamage then
                inst:RemoveComponent("planardamage")
            end
            owner.AnimState:SetSymbolLightOverride("swap_object", 0)
			owner.AnimState:SetSymbolBrightness("swap_object", 1)
        end
    end
end


local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)


	inst:AddTag("bone_thread")
    inst:AddTag("whistle_whip")

    inst.AnimState:SetBank("whistle_whip")
    inst.AnimState:SetBuild("whistle_whip")
    inst.AnimState:PlayAnimation("idle", true)

    MakeInventoryFloatable(inst, "small", 0.05, {1.2, 0.75, 1.2})

	inst.playfuelsound = net_event(inst.GUID, "whistle_whip.playfuelsound")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
		--delayed because we don't want any old events
		inst:DoTaskInTime(0, inst.ListenForEvent, "whistle_whip.playfuelsound", CLIENT_PlayFuelSound)

        return inst
    end

    inst.scrapbook_fueled_rate = TUNING.TINY_FUEL
    inst.scrapbook_fueled_uses = true

    inst:AddComponent("inventoryitem")
    inst:AddComponent("lootdropper")
	
    inst.components.inventoryitem.imagename = "whistle_whip"
	inst.components.inventoryitem.atlasname = "images/inventoryimages/wildchild_tools.xml"

    inst:AddComponent("inspectable")
	--inst.components.inspectable.getstatus = GetStatus
	
    inst:AddComponent("equippable")
    inst.components.equippable:SetOnEquip(onequip)
    inst.components.equippable:SetOnUnequip(onunequip)
    inst.components.equippable:SetOnEquipToModel(onequiptomodel)
	--inst.components.equippable.restrictedtag = "pocketwatchcaster"

    inst:AddComponent("weapon")
    inst.components.weapon:SetDamage(TUNING.wirra_rime_bone_whip_damage)
    inst.components.weapon:SetRange(1.5)
    inst.components.weapon:SetOnAttack(onattack)

    inst:AddComponent("fueled")
    inst.components.fueled.fueltype = FUELTYPE.WIRRA_COAL
    inst.components.fueled:InitializeFuelLevel(4 * TUNING.LARGE_FUEL)
    inst.components.fueled.accepting = true
	inst.components.fueled:SetTakeFuelFn(SERVER_PlayFuelSound)

    inst:ListenForEvent("percentusedchange", OnFuelChanged)
	
    inst:DoTaskInTime(0, function() 
        OnFuelChanged(inst, { percent = inst.components.fueled:GetPercent() })
    end)
    inst._chance = 0
    inst.task = inst:DoPeriodicTask(1, CheckHeat) --inst.AnimState:SetBloomEffectHandle("shaders/anim.ksh")

    MakeHauntableLaunch(inst)

    return inst
end

--------------------------------------------------------------------------------

return Prefab("wirra_whistle_whip", fn, assets, prefabs)
