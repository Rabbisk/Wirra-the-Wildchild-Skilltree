local assetsfx =
{
    Asset("ANIM", "anim/hound_spike_fx.zip"),
    Asset("ANIM", "anim/bramblefx.zip"),
    Asset("ANIM", "anim/explode.zip"),
    Asset("ANIM", "anim/bomb_lunarplant.zip"),
}

local MAXRANGE = 3
local NO_TAGS_NO_PLAYERS =  { "hound", "warg", "INLIMBO", "notarget", "noattack", "flight", "invisible", "wall", "player", "companion" }
local NO_TAGS            =  { "hound", "warg", "INLIMBO", "notarget", "noattack", "flight", "invisible", "wall", "playerghost" }
local COMBAT_TARGET_TAGS =  { "_combat" }
local CANT_TAGS = { "INLIMBO", "notarget" }



local function OnUpdateThorns(inst)
    inst.range = inst.range + .75



    local cant_tags = (inst.canhitplayers and NO_TAGS) or NO_TAGS_NO_PLAYERS
    local entities_range = inst.range + 3

    local x, y, z = inst.Transform:GetWorldPosition()
    local ents = TheSim:FindEntities(x, y, z, inst.range*2, nil, CANT_TAGS)
    if inst.Prefab == "magmahound_explod_fx" then
        for _, potential_target in ipairs(TheSim:FindEntities(x, y, z, inst.range, ents)) do
            if potential_target.components.fueled == nil and potential_target.components.burnable ~= nil and not potential_target.components.burnable:IsBurning() and not potential_target:HasTag("burnt") then
                potential_target.components.burnable:Ignite()
            end
        end
    end

    if inst.Prefab == "mutatedmagmahound_explod_fx" then
        for _, potential_target in ipairs(TheSim:FindEntities(x, y, z, inst.range, ents)) do
            local x1, y1, z1 = potential_target.Transform:GetWorldPosition()
            local fx_ice_crackle = SpawnPrefab("um_fire_projectile")
            fx_ice_crackle.Transform:SetPosition(x1, y1, z1)
            fx_ice_crackle.damager = inst.owner
            fx_ice_crackle.chilly = true
            fx_ice_crackle.damage = 0.125
            fx_ice_crackle.speed = 0
        end
    end

    for _, potential_target in ipairs(TheSim:FindEntities(x, y, z, entities_range, COMBAT_TARGET_TAGS, cant_tags)) do
        if not inst.ignore[potential_target] and potential_target:IsValid() and potential_target.entity:IsVisible() then
            local range = inst.range + potential_target:GetPhysicsRadius(0)

            if potential_target:GetDistanceSqToPoint(x, y, z) < range * range then
                if inst.owner ~= nil and not inst.owner:IsValid() then
                    inst.owner = nil
                end
                local number = 0
                local skilltreenumber = 0
                local houndowner = nil
                if inst.owner.components.follower then
                    houndowner = inst.owner.components.follower.leader
                end
                if houndowner and houndowner.prefab == "wildchild" and houndowner.components.skilltreeupdater:IsActivated("body_of_warg") then
                    skilltreenumber = 10
                end
                if inst.owner.prefab == "mutated_hedgehound" then
                    if inst.owner:HasDebuff("briar_hound_thorns_buff") then
                        number = number + 5
                    elseif inst.owner:HasDebuff("briar_hound_thorns_plus_buff") then
                        number = number + 5
                    elseif inst.owner:HasDebuff("briar_hound_thorns_d_buff") then
                        number = number + 10
                    elseif inst.owner:HasDebuff("briar_hound_thorns_dplus_buff") then
                        number = number + 10
                    end
                end

                local damage = PlayerDamageMod(potential_target, inst.damage + skilltreenumber, TUNING.MERM_LUNAR_THORN_PLAYERDAMAGEPERCENT)
                if inst.owner ~= nil then
                    local leader = inst.owner.components.follower and inst.owner.components.follower:GetLeader()
                    if inst.owner.components.combat ~= nil and
                        inst.owner.components.combat:CanTarget(potential_target) and
                        not inst.owner.components.combat:IsAlly(potential_target) and
                        (not leader or not leader.components.combat:IsAlly(potential_target))
                    then
                        inst.ignore[potential_target] = true
                        local attacker = (potential_target.components.follower ~= nil
                            and potential_target.components.follower:GetLeader() == inst.owner
                            and inst) or inst.owner
                        potential_target.components.combat:GetAttacked(attacker, damage, nil, nil, inst.spdmg)
                    end
                elseif potential_target.components.combat:CanBeAttacked() then
                    -- NOTES(JBK): inst.owner is nil here so this is for non worn things like the bramble trap.
                    local isally = false
                    if not inst.canhitplayers then
                        --non-pvp, so don't hit any player followers (unless they are targeting a player!)
                        local leader = (potential_target.components.follower ~= nil and potential_target.components.follower:GetLeader()) or nil
                        isally = leader ~= nil and leader.isplayer and
                            not (potential_target.components.combat ~= nil and
                                potential_target.components.combat.target ~= nil and
                                potential_target.components.combat.target.isplayer)
                    end
                    if not isally then
                        inst.ignore[potential_target] = true
                        potential_target.components.combat:GetAttacked(inst, damage + number, nil, nil, inst.spdmg)
                    end
                end
            end
        end
    end

    if inst.range >= MAXRANGE then
        inst.components.updatelooper:RemoveOnUpdateFn(OnUpdateThorns)
    end
end

local function SetFXOwner(inst, owner)
    inst.Transform:SetPosition(owner.Transform:GetWorldPosition())
    inst.owner = owner
    inst.canhitplayers = not owner:HasTag("player") or TheNet:GetPVPEnabled()
    inst.ignore[owner] = true

    if owner:HasDebuff("wurt_merm_planar") then
        inst.AnimState:SetBloomEffectHandle("shaders/anim.ksh")
    end
end

local function MakeBriarHoundThornsFx(name, anim, build, damage)-- bramblefx hound_spike_fx
    local function fxfn()
        local inst = CreateEntity()

        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        inst.entity:AddNetwork()

        inst:AddTag("FX")
        inst:AddTag("thorny")

        inst.Transform:SetFourFaced()

        inst.AnimState:SetBank(build)
        inst.AnimState:SetBuild(build)
        inst.AnimState:PlayAnimation(anim)

        inst.AnimState:SetFinalOffset(-1)

        inst:SetPrefabNameOverride("bramblefx") -- Nice string for death announcement.

        inst.entity:SetPristine()
        if not TheWorld.ismastersim then
            return inst
        end

        inst:AddComponent("updatelooper")
        inst.components.updatelooper:AddOnUpdateFn(OnUpdateThorns)

        inst:ListenForEvent("animover", inst.Remove)
        inst.persists = false
        inst.damage = damage
        inst.range = .75
        inst.ignore = {}
        inst.canhitplayers = true
        --inst.owner = nil

        inst.SetFXOwner = SetFXOwner

        return inst
    end

    return Prefab(name, fxfn, assetsfx)
end

--
local function soilmarkerfn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddNetwork()

    inst:AddTag("NOBLOCK")
    inst:AddTag("merm_soil_blocker")

    inst.entity:SetPristine()
    if not TheWorld.ismastersim then
        return inst
    end

    inst.persists = false

    inst:DoTaskInTime(5, inst.Remove)

    return inst
end
--Prefab("merm_soil_marker", soilmarkerfn)
--
return  MakeBriarHoundThornsFx("briarhound_buff_thorns_fx", "idle", "hound_spike_fx", TUNING.HOUND_BRIAR_BUFF_THORN_DAMAGE),
        MakeBriarHoundThornsFx("briarhound_buff_thorns_d_fx", "idle", "hound_spike_fx", TUNING.HOUND_BRIAR_BUFF_THORN_DAMAGE_BUFF),
        MakeBriarHoundThornsFx("fiberglass_thorns_fx", "idel2", "hound_spike_fx", TUNING.HOUND_FIBERGLASS_DAMAGE),
        MakeBriarHoundThornsFx("magmahound_explod_fx", "small", "explode", TUNING.magma_hounds_explodtion_damage),
        MakeBriarHoundThornsFx("mutatedmagmahound_explod_fx", "used", "bomb_lunarplant", TUNING.magma_hounds_explodtion_damage)
