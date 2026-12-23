

local assets =
{
    Asset("ANIM", "anim/bone_whip.zip"),
    Asset("ANIM", "anim/bone_whip_swap.zip"),
    Asset("ANIM", "anim/bone_whip_ice_swap.zip"),

    Asset( "IMAGE", "images/inventoryimages/wildchild_tools.tex"),
	Asset( "ATLAS", "images/inventoryimages/wildchild_tools.xml"),

    Asset( "SOUNDPACKAGE", "sound/bone_thread.fev"),  --Custom sound files.
	Asset( "SOUND", "sound/bone_thread.fsb"),
}

local function onequip(inst, owner)
    if inst.prefab == "wirra_rimeweed_whip" then
        owner.AnimState:AddOverrideBuild("bone_whip_ice_swap")
        owner.AnimState:OverrideSymbol("swap_object", "bone_whip_ice_swap", "swap_whip")
        owner.AnimState:OverrideSymbol("whipline", "bone_whip_ice_swap", "whipline")
    elseif inst.prefab == "wirra_bone_whip" then
        owner.AnimState:AddOverrideBuild("bone_whip_swap")
        owner.AnimState:OverrideSymbol("swap_object", "bone_whip_swap", "swap_whip")
        owner.AnimState:OverrideSymbol("whipline", "bone_whip_swap", "whipline")
    end
    
    owner.AnimState:Show("ARM_carry")
    owner.AnimState:Hide("ARM_normal")
end

local function onunequip(inst, owner)
    owner.AnimState:Hide("ARM_carry")
    owner.AnimState:Show("ARM_normal")
    local skin_build = inst:GetSkinBuild()
    if skin_build ~= nil then
        owner:PushEvent("unequipskinneditem", inst:GetSkinName())
    end
end

local  function  extendBuff(v)
    --print("Got to extent buff")
    if v:HasDebuff("hounds_fury_buff") then
        local buff = v.components.debuffable:GetDebuff("hounds_fury_buff")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 3)
        end
    elseif v:HasDebuff("hounds_fury_plus_buff") then
        local buff = v.components.debuffable:GetDebuff("hounds_fury_plus_buff")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 3)
        end
    elseif v:HasDebuff("hounds_fury_d_buff") then
        local buff = v.components.debuffable:GetDebuff("hounds_fury_d_buff")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 3)
        end
    elseif v:HasDebuff("hounds_fury_dplus_buff") then
        local buff = v.components.debuffable:GetDebuff("hounds_fury_dplus_buff")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 3)
        end
    end

    if v:HasDebuff("briar_hound_thorns_plus_buff") then
        local buff = v.components.debuffable:GetDebuff("briar_hound_thorns_plus_buff")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 3)
        end
    elseif v:HasDebuff("briar_hound_thorns_plus_buff") then
        local buff = v.components.debuffable:GetDebuff("briar_hound_thorns_plus_buff")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 3)
        end
    end

    if v:HasDebuff("wargs_bellow_buff") then
        local buff = v.components.debuffable:GetDebuff("wargs_bellow_buff")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 3)
        end
    elseif v:HasDebuff("wargs_bellow_buff_plus") then
        local buff = v.components.debuffable:GetDebuff("wargs_bellow_buff_plus")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 3)
        end
    end

    if v:HasDebuff("shadow_vengeance_wirra") then
        local buff = v.components.debuffable:GetDebuff("shadow_vengeance_wirra")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 3)
        end
    elseif v:HasDebuff("shadow_vengeance_plus_wirra") then
        local buff = v.components.debuffable:GetDebuff("shadow_vengeance_plus_wirra")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 3)
        end
    elseif v:HasDebuff("shadow_vengeance_d_wirra") then
        local buff = v.components.debuffable:GetDebuff("shadow_vengeance_d_wirra")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 3)
        end
    elseif v:HasDebuff("shadow_vengeance_dplus_wirra") then
        local buff = v.components.debuffable:GetDebuff("shadow_vengeance_dplus_wirra")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 3)
        end
    end
end

local function supercrack(inst, target, attacker)
    --print("I got to the super crack function")
    --local owner = inst.components.inventoryitem and inst.components.inventoryitem:GetGrandOwner() or nil
    if attacker then
        if attacker.prefab == "wildchild" then
            local heal = TUNING.normal_bonewhip_healing
            if attacker.components.skilltreeupdater:IsActivated("whip_1") then
                heal = heal + TUNING.soul_siphone
            end
            if attacker.components.skilltreeupdater:IsActivated("whip_2") then
                heal = heal + TUNING.shared_pain
            end
            
            for v, _ in pairs(attacker.components.leader.followers) do
                --print("Got to the for loop")
                if v ~= attacker then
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


local function onattackrimeweed(inst, attacker, target)
    inst.components.fueled:DoDelta(-TUNING.TINY_FUEL)
    local owner = inst.components.inventoryitem and inst.components.inventoryitem:GetGrandOwner() or nil
    if target ~= nil and target:IsValid() then
        local chance = 0.20
        if attacker.components.skilltreeupdater then
			if attacker.components.skilltreeupdater:IsActivated("whip_5") then
                inst._chance = inst._chance + 0.10
                chance = 0.25 + inst._chance
            end
        end

        local snap = SpawnPrefab("impact")

        local x, y, z = inst.Transform:GetWorldPosition()
        local x1, y1, z1 = target.Transform:GetWorldPosition()
        local angle = -math.atan2(z1 - z, x1 - x)
        snap.Transform:SetPosition(x1, y1, z1)
        snap.Transform:SetRotation(angle * RADIANS)

        --impact sounds normally play through comabt component on the target
        --whip has additional impact sounds logic, which we'll just add here

        if TryLuckRoll(attacker, chance, whipsupersnapchanceadditive) then
            snap.Transform:SetScale(3, 3, 3)
            if target.SoundEmitter ~= nil then
                target.SoundEmitter:PlaySound("bone_thread/set_sfx/bone_whip_attack", nil, 1)
                target.SoundEmitter:PlaySound(inst.skin_sound_large or "dontstarve/common/whip_large", nil, 1)
            end
            supercrack(inst, target, attacker)
            inst._chance = 0
        elseif target.SoundEmitter ~= nil then
            
            target.SoundEmitter:PlaySound("bone_thread/set_sfx/bone_whip_attack", nil, 1)
            target.SoundEmitter:PlaySound(inst.skin_sound_small or "dontstarve/common/whip_small", nil, 1)
        end
    end

    if target and target.components.combat and target.components.freezable then
        local resistance = target.components.freezable:ResolveResistance()
        local coldness = target.components.freezable.coldness

        local coldval = 1 / resistance
        if target:HasTag("um_magmatic_defense") then
            coldval = coldval * 8
        end

        local bonusdamage = 68
        bonusdamage = bonusdamage * coldness / resistance

        --if target.sg and target.sg:HasStateTag("frozen") then
        --SpawnPrefab("bramblefx_rime"):SetFXOwner(target)
        --end

        target.components.combat:GetAttacked(attacker, bonusdamage) -- Frost-type damage, which is based on how close to freezing the enemy is
        target.components.freezable:SpawnShatterFX()

        target.components.freezable:AddColdness(coldval / (resistance > coldness + 2 and 1 or resistance > coldness + 3 and 4 or 8))

        -- Lavae Vanilla bug fix
        --if target.components.freezable.coldness >= resistance then
        --target:DoTaskInTime(0, function(target) target.components.freezable:AddColdness(20) end)
        --end
    end
    
end

local function onattack(inst, attacker, target)
    --target:PlaySound("dontstarve/bone_thread/set_sfx/bone_whip_attack")
    inst.components.fueled:DoDelta(-TUNING.TINY_FUEL)
    local owner = inst.components.inventoryitem and inst.components.inventoryitem:GetGrandOwner() or nil
    if target ~= nil and target:IsValid() then
        local chance = 0.20
        if attacker.components.skilltreeupdater then
			if attacker.components.skilltreeupdater:IsActivated("whip_5") then
                inst._chance = inst._chance + 0.15
                chance = 0.25 + inst._chance
            end
        end

        local snap = SpawnPrefab("impact")

        local x, y, z = inst.Transform:GetWorldPosition()
        local x1, y1, z1 = target.Transform:GetWorldPosition()
        local angle = -math.atan2(z1 - z, x1 - x)
        snap.Transform:SetPosition(x1, y1, z1)
        snap.Transform:SetRotation(angle * RADIANS)

        --impact sounds normally play through comabt component on the target
        --whip has additional impact sounds logic, which we'll just add here

        if TryLuckRoll(attacker, chance, whipsupersnapchanceadditive) then
            snap.Transform:SetScale(3, 3, 3)
            if target.SoundEmitter ~= nil then
                target.SoundEmitter:PlaySound("bone_thread/set_sfx/bone_whip_attack", nil, 1)
                target.SoundEmitter:PlaySound(inst.skin_sound_small or "dontstarve/common/whip_large", nil, 1)
            end
            supercrack(inst, target, attacker)
            inst._chance = 0
        elseif target.SoundEmitter ~= nil then
            target.SoundEmitter:PlaySound("bone_thread/set_sfx/bone_whip_attack", nil, 1)
            target.SoundEmitter:PlaySound(inst.skin_sound_small or "dontstarve/common/whip_small", nil, 1)
        end
    end
    
end

local function PlayFuelSound(inst)
    inst.SoundEmitter:PlaySound("bone_thread/set_sfx/repair")
end


local function basic_fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()
    inst.entity:AddSoundEmitter()

    MakeInventoryPhysics(inst)

    inst.AnimState:SetBank("bone_whip")
    inst.AnimState:SetBuild("bone_whip")
    inst.AnimState:PlayAnimation("idle_bone")

    inst:AddTag("whip")

    --weapon (from weapon component) added to pristine state for optimization
    inst:AddTag("weapon")

    MakeInventoryFloatable(inst, "med", nil, 0.9)

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("weapon")
    inst.components.weapon:SetDamage(TUNING.wirra_rime_bone_whip_damage)
    inst.components.weapon:SetRange(TUNING.WHIP_RANGE)
    inst.components.weapon:SetOnAttack(onattack)

    inst:AddComponent("fueled")
    inst.components.fueled.fueltype = FUELTYPE.HOUNDMOUND_FUEL
    inst.components.fueled:InitializeFuelLevel(8 * TUNING.LARGE_FUEL)
    inst.components.fueled.accepting = true
	inst.components.fueled:SetTakeFuelFn(PlayFuelSound)
    inst.components.fueled:SetDepletedFn(inst.Remove)

    

    inst:AddComponent("inspectable")

    inst:AddComponent("inventoryitem")

    inst.components.inventoryitem.imagename = "bone_whip"
	inst.components.inventoryitem.atlasname = "images/inventoryimages/wildchild_tools.xml"

    inst:AddComponent("equippable")
    inst.components.equippable:SetOnEquip(onequip)
    inst.components.equippable:SetOnUnequip(onunequip)

    MakeHauntableLaunch(inst)
    inst._chance = 0
    return inst
end

local function rime_fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()
    inst.entity:AddSoundEmitter()

    MakeInventoryPhysics(inst)

    inst.AnimState:SetBank("bone_whip")
    inst.AnimState:SetBuild("bone_whip")
    inst.AnimState:PlayAnimation("idle_rime_bone")

    
    inst:AddTag("whip")

    --weapon (from weapon component) added to pristine state for optimization
    inst:AddTag("frozengearmasteritem_weapon")
    inst:AddTag("weapon")

    MakeInventoryFloatable(inst, "med", nil, 0.9)

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("weapon")
    inst.components.weapon:SetDamage(TUNING.wirra_rime_bone_whip_damage)
    inst.components.weapon:SetRange(TUNING.WHIP_RANGE)
    inst.components.weapon:SetOnAttack(onattackrimeweed)

    inst:AddComponent("fueled")
    inst.components.fueled.fueltype = FUELTYPE.HOUNDMOUND_FUEL
    inst.components.fueled:InitializeFuelLevel(8 * TUNING.LARGE_FUEL)
    inst.components.fueled.accepting = true
	inst.components.fueled:SetTakeFuelFn(PlayFuelSound)
    inst.components.fueled:SetDepletedFn(inst.Remove)

    

    inst:AddComponent("inspectable")

    inst:AddComponent("inventoryitem")

    inst.components.inventoryitem.imagename = "bone_rime_whip"
	inst.components.inventoryitem.atlasname = "images/inventoryimages/wildchild_tools.xml"

    inst:AddComponent("equippable")
    inst.components.equippable:SetOnEquip(onequip)
    inst.components.equippable:SetOnUnequip(onunequip)

    MakeHauntableLaunch(inst)
    inst._chance = 0
    return inst
end

local function OnFuelChanged(inst, data)
    if data and data.percent then
        if data.percent > 0 then
            if not inst:HasTag("shadow_item") then
                inst:AddTag("shadow_item")
			    inst.components.weapon:SetDamage(TUNING.wirra_shadow_bone_whip_damage)
                inst:AddComponent("planardamage")
                inst.components.planardamage:AddBonus(inst, TUNING.wirra_shadow_bone_whip_planar_damage, "charged_bonus")
				--TryStartFx(inst)
            end
        else
            inst:RemoveTag("shadow_item")
		    inst.components.weapon:SetDamage(TUNING.wirra_shadow_bone_whip_damage_depleted)
            --planardamage:SetBaseDamage(TUNING.wirra_shadow_bone_whip_planar_damage_depleted)
            inst:RemoveComponent("planardamage")
			--StopFx(inst)
        end
    end
end


return Prefab("wirra_bone_whip", basic_fn, assets), Prefab("wirra_rimeweed_whip", rime_fn, assets) --Prefab("wirra_shadow_bone_whip", shadow_fn, assets)
