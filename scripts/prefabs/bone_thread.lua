-- FurryEsk I wanted Wirra to have a useable late game bone Whip, and wanted it to be fun and unique, I think I did a good job in doing that!

local assets =
{
    Asset("ANIM", "anim/pocketwatch_weapon.zip"),
    Asset("ANIM", "anim/bone_thread.zip"),
    Asset("ANIM", "anim/wanda_attack.zip"),
    Asset( "IMAGE", "images/inventoryimages/wildchild_tools.tex"),
	Asset( "ATLAS", "images/inventoryimages/wildchild_tools.xml"),
    Asset( "SOUNDPACKAGE", "sound/bone_thread.fev"),  --Custom sound files.
	Asset( "SOUND", "sound/bone_thread.fsb"),
}

local prefabs =
{
    "bone_thread_fx",
    "hitsparks_fx",
	"pocketwatch_weapon_fx",
    "bone_thread_classified",
    "bone_thread_impact_small",
    "bone_thread_impact_large",
}

local function AttachClassified(inst, classified)
    inst._classified = classified
    inst.ondetachclassified = function() inst:DetachClassified() end
    inst:ListenForEvent("onremove", inst.ondetachclassified, classified)
end

local function DetachClassified(inst)
    inst._classified = nil
    inst.ondetachclassified = nil
end

local function OnRemoveEntity(inst)
    if inst._classified ~= nil then
        if TheWorld.ismastersim then
            inst._classified:Remove()
            inst._classified = nil
        else
            inst._classified._parent = nil
            inst:RemoveEventCallback("onremove", inst.ondetachclassified, inst._classified)
            inst:DetachClassified()
        end
    end
end

local TALK_SHAKE_INTERVAL = .05
local TALK_SHAKE_MAX_OFFSET = 20
local TALK_OFFSET = Vector3(0, 0, 0)

local function ShakeTextLine(inst)
    if inst.components.talker.widget ~= nil then
        local x, y, z = TALK_OFFSET.z + math.random(TALK_SHAKE_MAX_OFFSET), TALK_OFFSET.y + math.random(TALK_SHAKE_MAX_OFFSET), TALK_OFFSET.z

        inst.components.talker.widget:SetOffset(Vector3(x, y, z))
    end
end


local function ondonetalking(inst)
    --print("ondonetalking")
    inst.localsounds.SoundEmitter:KillSound("talk")
    if inst._shakelinetask ~= nil then
        inst._shakelinetask:Cancel()
        inst._shakelinetask = nil
    end
end

local function ontalk(inst)
    --print("ontalk")
    local sound = inst._classified ~= nil and inst._classified:GetTalkSound() or nil

    --inst.SoundEmitter:PlaySound(sound, "talk")
    inst.SoundEmitter:KillSound("talk_1")
    inst.SoundEmitter:PlaySound("bone_thread/set_sfx/bone_thread_talk", "talk_1", 2)

    --[[if sound ~= nil then
        inst.localsounds.SoundEmitter:KillSound("talk")
        inst.localsounds.SoundEmitter:KillSound("talk_1")
        
    end]]--

    if inst._shakelinetask ~= nil then
        inst._shakelinetask:Cancel()
        inst._shakelinetask = nil
    end

    if inst:HasTag("pained") then
        inst._shakelinetask = inst:DoPeriodicTask(TALK_SHAKE_INTERVAL, ShakeTextLine)
    end
end

local function TryStartFx(inst, owner)
	owner = owner
			or inst.components.equippable:IsEquipped() and inst.components.inventoryitem.owner
			or nil

	if owner == nil then
		return
	end


    if inst._vfx_fx_inst ~= nil and inst._vfx_fx_inst.entity:GetParent() ~= owner then
        inst._vfx_fx_inst:Remove()
        inst._vfx_fx_inst = nil
    end

    if inst._vfx_fx_inst == nil then
        inst._vfx_fx_inst = SpawnPrefab("pocketwatch_weapon_fx")
        inst._vfx_fx_inst.entity:AddFollower()
        inst._vfx_fx_inst.entity:SetParent(owner.entity)
        inst._vfx_fx_inst.Follower:FollowSymbol(owner.GUID, "swap_object", 15, 70, 0)
    end

end

local function StopFx(inst)
    if inst._vfx_fx_inst ~= nil then
        inst._vfx_fx_inst:Remove()
        inst._vfx_fx_inst = nil
    end
end

-------------------------------------------------------------------------------

local function SayRandomLine(inst, str_list, owner)
    if owner ~= nil and inst._classified ~= nil then
        inst._classified:Say(str_list, math.random(#str_list))

        if inst.talktask ~= nil then
            inst.talktask:Cancel()
            inst.talktask = nil
        end

        local iswoodie = owner ~= nil and owner:HasTag("woodcutter")
        local str_list = iswoodie and math.random() > 0.7 and STRINGS.BONE_THREAD_TALK.lucy or STRINGS.BONE_THREAD_TALK.overtime

        inst.talktask = inst:DoTaskInTime(TUNING.VOIDCLOTH_SCYTHE_TALK_INTERVAL, inst.SayRandomLine, str_list, owner)
    end
end

local function ToggleTalking(inst, turnon, owner)
    if inst.talktask ~= nil then
        inst.talktask:Cancel()
        inst.talktask = nil
    end

    if turnon and owner ~= nil  then
        inst._classified:SetTarget(owner)
        inst.talktask = inst:DoTaskInTime(TUNING.VOIDCLOTH_SCYTHE_TALK_INITIAL_INTERVAL, inst.SayRandomLine, STRINGS.BONE_THREAD_TALK.overtime, owner)
    end
end

local function SetFxOwner(inst, owner)
	if inst._fxowner ~= nil and inst._fxowner.components.colouradder ~= nil then
		inst._fxowner.components.colouradder:DetachChild(inst.fx)
	end
	inst._fxowner = owner
    if owner ~= nil then
        inst.fx.entity:SetParent(owner.entity)
        inst.fx.Follower:FollowSymbol(owner.GUID, "swap_object", nil, nil, nil, true, nil, 2)
        inst.fx.components.highlightchild:SetOwner(owner)
        inst.fx:ToggleEquipped(true)
        inst.AnimState:SetBloomEffectHandle("shaders/anim.ksh")
		if owner.components.colouradder ~= nil then
			owner.components.colouradder:AttachChild(inst.fx)
		end
    else
        inst.fx.entity:SetParent(inst.entity)
        --For floating
        inst.fx.Follower:FollowSymbol(inst.GUID, "swap_spear", nil, nil, nil, true, nil, 2)
        inst.fx.components.highlightchild:SetOwner(inst)
        inst.fx:ToggleEquipped(false)
    end
end



local function onequip(inst, owner)
    UMCommonFns.VetcurseUnequip(inst, owner, EQUIPSLOTS.HANDS) 
    

    owner.AnimState:OverrideSymbol("swap_object", "bone_thread", "swap_object")
    owner.AnimState:Show("ARM_carry")
    owner.AnimState:Hide("ARM_normal")

    SetFxOwner(inst, owner)
    TryStartFx(inst, owner)
    inst:ToggleTalking(true, owner)

    owner.AnimState:AddOverrideBuild("bone_thread")
    owner.AnimState:OverrideSymbol("fx_art", "bone_thread", "fx_art")

end

local function onunequip(inst, owner)
    owner.AnimState:Hide("ARM_carry")
    owner.AnimState:Show("ARM_normal")

    SetFxOwner(inst, nil)
    StopFx(inst)
    inst:ToggleTalking(false, owner)

    -- Correctly clear the symbol overrides and build stack
    owner.AnimState:ClearOverrideSymbol("swap_object")
    owner.AnimState:ClearOverrideSymbol("fx_art")
    owner.AnimState:ClearOverrideBuild("bone_thread")
end

local function onequiptomodel(inst, owner, from_ground)
    StopFx(inst)
end

local  function  extendBuff(v)
    --print("Got to extent buff")
    if v:HasDebuff("hounds_fury_buff") then
        local buff = v.components.debuffable:GetDebuff("hounds_fury_buff")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 4)
        end
    elseif v:HasDebuff("hounds_fury_plus_buff") then
        local buff = v.components.debuffable:GetDebuff("hounds_fury_plus_buff")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 4)
        end
    elseif v:HasDebuff("hounds_fury_d_buff") then
        local buff = v.components.debuffable:GetDebuff("hounds_fury_d_buff")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 4)
        end
    elseif v:HasDebuff("hounds_fury_dplus_buff") then
        local buff = v.components.debuffable:GetDebuff("hounds_fury_dplus_buff")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 4)
        end
    end

    if v:HasDebuff("briar_hound_thorns_plus_buff") then
        local buff = v.components.debuffable:GetDebuff("briar_hound_thorns_plus_buff")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 4)
        end
    elseif v:HasDebuff("briar_hound_thorns_plus_buff") then
        local buff = v.components.debuffable:GetDebuff("briar_hound_thorns_plus_buff")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 4)
        end
    end

    if v:HasDebuff("wargs_bellow_buff") then
        local buff = v.components.debuffable:GetDebuff("wargs_bellow_buff")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 4)
        end
    elseif v:HasDebuff("wargs_bellow_buff_plus") then
        local buff = v.components.debuffable:GetDebuff("wargs_bellow_buff_plus")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 4)
        end
    end

    if v:HasDebuff("shadow_vengeance_wirra") then
        local buff = v.components.debuffable:GetDebuff("shadow_vengeance_wirra")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 4)
        end
    elseif v:HasDebuff("shadow_vengeance_plus_wirra") then
        local buff = v.components.debuffable:GetDebuff("shadow_vengeance_plus_wirra")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 4)
        end
    elseif v:HasDebuff("shadow_vengeance_d_wirra") then
        local buff = v.components.debuffable:GetDebuff("shadow_vengeance_d_wirra")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 4)
        end
    elseif v:HasDebuff("shadow_vengeance_dplus_wirra") then
        local buff = v.components.debuffable:GetDebuff("shadow_vengeance_dplus_wirra")
        if buff ~= nil and buff.components.timer ~= nil then
            local timeleft = buff.components.timer:GetTimeLeft("buffover")
            buff.components.timer:StopTimer("buffover")
            buff.components.timer:StartTimer("buffover", timeleft + 4)
        end
    end
end

local function supercrack(inst, target, attacker)
    --local owner = inst.components.inventoryitem and inst.components.inventoryitem:GetGrandOwner() or nil
    if attacker ~= nil then
        local currentsanitypercent = attacker.components.sanity.current / attacker.components.sanity.max
        --print(currentsanitypercent)
        if (math.random() > 0.5) then
            if (currentsanitypercent > 0.5) then
                if (math.random() > 0.5)  then
                    if attacker.prefab == "wildchild" then
                        inst:SayRandomLine(STRINGS.BONE_THREAD_TALK.wirra, attacker)
                    elseif attacker.prefab == "webber" then
                        inst:SayRandomLine(STRINGS.BONE_THREAD_TALK.webber, attacker)
                    elseif attacker.prefab == "wendy" then
                        inst:SayRandomLine(STRINGS.BONE_THREAD_TALK.wendy, attacker)
                    elseif attacker.prefab == "wurt" then
                        inst:SayRandomLine(STRINGS.BONE_THREAD_TALK.wurt, attacker)
                    elseif attacker.prefab == "waxwell" then
                        inst:SayRandomLine(STRINGS.BONE_THREAD_TALK.waxwell, attacker)
                    elseif attacker.prefab == "winky" then
                        inst:SayRandomLine(STRINGS.BONE_THREAD_TALK.winky, attacker)
                    elseif attacker.prefab == "wx78" then
                        inst:SayRandomLine(STRINGS.BONE_THREAD_TALK.wx78, attacker)
                    elseif attacker.prefab == "wormwood" then
                        inst:SayRandomLine(STRINGS.BONE_THREAD_TALK.wormwood, attacker)
                    end
                else
                    inst:SayRandomLine(STRINGS.BONE_THREAD_TALK.onsheild, attacker)
                end
            elseif (currentsanitypercent <= 0.5) and (currentsanitypercent > 0.2) and attacker.prefab ~= "waxwell" then
                inst:SayRandomLine(STRINGS.BONE_THREAD_TALK.onsheildlowsanity, attacker)
            elseif (currentsanitypercent <= 0.2) and attacker.prefab ~= "waxwell" then
                inst:SayRandomLine(STRINGS.BONE_THREAD_TALK.onsheildlowsanitytolow, attacker)
            elseif attacker.prefab == "waxwell" then
                inst:SayRandomLine(STRINGS.BONE_THREAD_TALK.onsheildlowsanitytolowmaxwell, attacker)
            else 
                inst:SayRandomLine(STRINGS.BONE_THREAD_TALK.onsheildlowsanitytolow, attacker)
            end
        end

        local currentsanitypercent = attacker.components.sanity.current / attacker.components.sanity.max
        
        for v, _ in pairs(attacker.components.leader.followers) do
            if v ~= attacker and v.components.combat:HasTarget() then
                if v.components.health ~= nil and not v.components.health:IsDead() then
                    if not v.components.debuffable then
                        v:AddComponent("debuffable")
                    end
                    if not v:HasDebuff("shadow_thread_buff") and currentsanitypercent > 0.2 and attacker.prefab ~= "waxwell" then
                        if v.components.follower.leader == attacker then
                            v.components.debuffable:AddDebuff("shadow_thread_buff", "shadow_thread_buff")
                            if v.prefab == "abigail" then
                                attacker.components.sanity:DoDelta(-TUNING.wendy_sanity_drain)
                            elseif v:HasTag("merm") then
                                attacker.components.sanity:DoDelta(-TUNING.wurt_sanity_drain)
                                attacker.components.health:DoDelta(-TUNING.wurt_health_drain)
                            elseif v.prefab == "shadowprotector" then
                                attacker.components.health:DoDelta(-TUNING.waxwell_health_drain)
                            elseif v.prefab == "uncompromising_rat" then
                                attacker.components.sanity:DoDelta(-TUNING.webber_sanity_drain)
                            elseif v.prefab == "wx78_possessed" then
                                attacker.components.sanity:DoDelta(-TUNING.generic_sanity_drain*2)
                            elseif v:HasTag("spider") then
                                attacker.components.sanity:DoDelta(-TUNING.webber_sanity_drain)
                            elseif v:HasTag("hound")  then
                                attacker.components.sanity:DoDelta(-TUNING.wirra_saity_drain)
                                if v:HasTag("GlacialHound") or v:HasTag("MagmaHound") or v:HasTag("Mutated_MagmaHound") or v:HasTag("Warglet") or v:HasTag("Mutated_HedgeHound") then
                                    attacker.components.sanity:DoDelta(-TUNING.wirra_saity_drain)
                                end
                            else
                                attacker.components.sanity:DoDelta(-TUNING.generic_sanity_drain)
                            end
                        end
                    elseif v:HasDebuff("shadow_thread_buff") then
                        --print("this working?")
                        inst:RemoveDebuff("shadow_thread_buff")
                        v.components.debuffable:AddDebuff("shadow_thread_buff", "shadow_thread_buff")
                    end
                end
            end
        end

        if attacker:HasTag("wildchild") or attacker.prefab == "wildchild" then
            if attacker.prefab == "wildchild" then
                    local heal = TUNING.normal_bonewhip_healing
                    if attacker.components.skilltreeupdater:IsActivated("whip_1") then
                        heal = heal + TUNING.soul_siphone
                    end
                    if attacker.components.skilltreeupdater:IsActivated("whip_2") then
                        heal = heal + TUNING.shared_pain
                    end

                for v, _ in pairs(attacker.components.leader.followers) do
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
end



local function whipsupersnapchanceadditive(inst, chance, luck)
    return luck > 0 and chance + (luck * .5)
end
local addingnumber = 0

local function onattack(inst, attacker, target)
    if target.prefab == "crawlinghorror" or target.prefab == "terrorbeak" or target.prefab == "dreadeye" or target.prefab == "creepingfear" then
        inst:AddTag("pained")
        inst:SayRandomLine(STRINGS.BONE_THREAD_TALK.attackingshadow, attacker)
        
        attacker.components.health:DoDelta(-10)
    else
        
        if inst:HasTag("pained") then
            inst:RemoveTag("pained")
        end
        --- WIRRA BONE WHIP ---
        if target ~= nil and target:IsValid() then
            if attacker.components.skilltreeupdater:IsActivated("whip_5") then
                if math.random(2) == 2 then
                    addingnumber = addingnumber + 1
                end
            end
            addingnumber = addingnumber + 1
            local snap = SpawnPrefab("impact")
            if addingnumber >= 5 then
                snap = SpawnPrefab("bone_thread_impact_large")
            else
                snap = SpawnPrefab("bone_thread_impact_small")
            end

            local x, y, z = target.Transform:GetWorldPosition()
            local radius = target:GetPhysicsRadius(.5)
            local angle = (inst.Transform:GetRotation() - 90) * DEGREES
            snap.Transform:SetPosition(x + math.sin(angle) * radius, 0, z + math.cos(angle) * radius)
        
            

            --impact sounds normally play through comabt component on the target
            --whip has additional impact sounds logic, which we'll just add here

            if addingnumber >= 5 then
                addingnumber = 0
                if target.SoundEmitter ~= nil then
                    inst.SoundEmitter:PlaySound("bone_thread/set_sfx/bone_thread_attack", nil, 2)
                end
                supercrack(inst, target, attacker)
            elseif target.SoundEmitter ~= nil then
                inst.SoundEmitter:PlaySound("bone_thread/set_sfx/bone_thread_small_attack", nil, 2)
            end
        end
    end
end


local function PushIdleLoop(inst)
    inst.AnimState:PushAnimation("idle")
end

local function OnStopFloating(inst)
    inst.fx.AnimState:SetFrame(0)
    inst:DoTaskInTime(0, PushIdleLoop) --#V2C: #HACK restore the looping anim, timing issues
end


local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

	inst:AddTag("bone_thread")
    

    inst.AnimState:SetBank("bone_thread")
    inst.AnimState:SetBuild("bone_thread")
    inst.AnimState:PlayAnimation("idle", true)

    inst.AttachClassified = AttachClassified
    inst.DetachClassified = DetachClassified
    inst.OnRemoveEntity   = OnRemoveEntity

    MakeInventoryFloatable(inst, "small", 0.05, {1.2, 0.75, 1.2})

	inst.playfuelsound = net_event(inst.GUID, "pocketwatch_weapon.playfuelsound")

    inst.entity:SetPristine()

    inst:AddTag("shadowlevel")
    inst:AddTag("shadow_item")

    local talker = inst:AddComponent("talker")
    talker.fontsize = 28
    talker.font = TALKINGFONT
    talker.colour = Vector3(81/255, 13/255, 119/255)
    talker.offset = TALK_OFFSET
    talker.symbol = "swap_object"

    --Dedicated server does not need to spawn the local sound fx
    if not TheNet:IsDedicated() then
        inst.localsounds = CreateEntity()
        inst.localsounds:AddTag("FX")

        --[[Non-networked entity]]
        inst.localsounds.entity:AddTransform()
        inst.localsounds.entity:AddSoundEmitter()
        inst.localsounds.entity:SetParent(inst.entity)
        inst.localsounds:Hide()
        inst.localsounds.persists = false
        inst:ListenForEvent("ontalk", ontalk)
        inst:ListenForEvent("donetalking", ondonetalking)
    end
    
    if not TheWorld.ismastersim then
        return inst
    end

    inst._classified = SpawnPrefab("bone_thread_classified")
    inst._classified.entity:SetParent(inst.entity)
    inst._classified._parent = inst
    inst._classified:SetTarget(nil)

    inst.fx = SpawnPrefab("bone_thread_fx")


    SetFxOwner(inst, nil)
    inst:ListenForEvent("floater_stopfloating", OnStopFloating)


    inst:AddComponent("inventoryitem")
    inst:AddComponent("lootdropper")

    inst.components.inventoryitem.imagename = "bone_thread"
	inst.components.inventoryitem.atlasname = "images/inventoryimages/wildchild_tools.xml"

    inst:AddComponent("inspectable")
	--inst.components.inspectable.getstatus = GetStatus

    inst:AddComponent("equippable")
    inst.components.equippable:SetOnEquip(onequip)
    inst.components.equippable:SetOnUnequip(onunequip)
    inst.components.equippable:SetOnEquipToModel(onequiptomodel)
	--inst.components.equippable.restrictedtag = "pocketwatchcaster"

    inst:AddComponent("weapon")
    inst.components.weapon:SetDamage(TUNING.wirra_shadow_bone_whip_damage)
    inst.components.weapon:SetRange(1.75)
    inst:AddComponent("planardamage")
    inst.components.planardamage:SetBaseDamage(TUNING.wirra_shadow_bone_whip_planar_damage)
    inst.components.weapon:SetOnAttack(onattack)



    MakeHauntableLaunch(inst)

    inst:AddComponent("shadowlevel")
    inst.components.shadowlevel:SetDefaultLevel(3)

    inst.SayRandomLine = SayRandomLine
    inst.ToggleTalking = ToggleTalking

    return inst
end


local FX_DEFS =
{
    { anim = "swap_loop_1", frame_begin = 0, frame_end = 2 },
    --{ anim = "swap_loop_3", frame_begin = 2 },
    { anim = "swap_loop_6", frame_begin = 5 },
    { anim = "swap_loop_7", frame_begin = 6 },
    { anim = "swap_loop_8", frame_begin = 7 },
}

local function CreateFxFollowFrame()
    local inst = CreateEntity()

    --[[Non-networked entity]]
    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddFollower()

    inst:AddTag("FX")

    inst.AnimState:SetBank("bone_thread")
    inst.AnimState:SetBuild("bone_thread")

    inst:AddComponent("highlightchild")

    inst.persists = false

    return inst
end

local function FxRemoveAll(inst)
    for i = 1, #inst.fx do
        inst.fx[i]:Remove()
        inst.fx[i] = nil
    end
end

local function FxColourChanged(inst, r, g, b, a)
	for i = 1, #inst.fx do
		inst.fx[i].AnimState:SetAddColour(r, g, b, a)
	end
end

local function FxOnEquipToggle(inst)
    local owner = inst.equiptoggle:value() and inst.entity:GetParent() or nil
    if owner ~= nil then
        -- We might have switched owners (e.g. wx backup <-> possessed chassis transition)
        if inst.fx ~= nil then
            FxRemoveAll(inst)
        else
            inst.fx = {}
        end

        local frame = inst.AnimState:GetCurrentAnimationFrame()
        for i, v in ipairs(FX_DEFS) do
            local fx = inst.fx[i]
            if fx == nil then
                fx = CreateFxFollowFrame()
                fx.AnimState:PlayAnimation(v.anim, true)
                inst.fx[i] = fx
            end
            fx.entity:SetParent(owner.entity)
            fx.Follower:FollowSymbol(owner.GUID, "swap_object", nil, nil, nil, true, nil, v.frame_begin, v.frame_end)
            --fx.AnimState:SetFrame(frame)
            fx.components.highlightchild:SetOwner(owner)
        end
        inst.components.colouraddersync:SetColourChangedFn(FxColourChanged)
        inst.OnRemoveEntity = FxRemoveAll
    elseif inst.OnRemoveEntity ~= nil then
        inst.OnRemoveEntity = nil
		inst.components.colouraddersync:SetColourChangedFn(nil)
        FxRemoveAll(inst)
    end
end



local function FxToggleEquipped(inst, equipped)
    if equipped ~= inst.equiptoggle:value() then
        inst.equiptoggle:set(equipped)
        --Dedicated server does not need to spawn the local fx
        if not TheNet:IsDedicated() then
            FxOnEquipToggle(inst)
        end
    end
end

local function FollowSymbolFxFn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddFollower()
    inst.entity:AddNetwork()

    inst:AddTag("FX")

    inst.AnimState:SetBank("bone_thread")
    inst.AnimState:SetBuild("bone_thread")
    inst.AnimState:PlayAnimation("swap_loop_3", true) --frame 3 is used for floating

    inst:AddComponent("highlightchild")
	inst:AddComponent("colouraddersync")

    inst.equiptoggle = net_bool(inst.GUID, "bone_thread_fx.equiptoggle", "equiptoggledirty")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        inst:ListenForEvent("equiptoggledirty", FxOnEquipToggle)
        return inst
    end

    inst.ToggleEquipped = FxToggleEquipped
    inst.persists = false



    return inst
end




--------------------------------------------------------------------------------




return Prefab("wirra_bone_thread", fn, assets, prefabs), 
       Prefab("bone_thread_fx", FollowSymbolFxFn, assets)

