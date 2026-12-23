
local assets =
{
    Asset("ANIM", "anim/bone_thread_weapon_fx.zip"),
}

local function PlayImpactAnimsmall(proxy)
	local inst = CreateEntity()

    inst:AddTag("FX")
    --[[Non-networked entity]]
    inst.entity:SetCanSleep(false)
    inst.persists = false

	inst.entity:AddTransform()
	inst.entity:AddAnimState()

    inst.Transform:SetFromProxy(proxy.GUID)

    inst.AnimState:SetBank("bone_thread_weapon_fx")
    inst.AnimState:SetBuild("bone_thread_weapon_fx")
    inst.AnimState:PlayAnimation("idle_med_"..math.random(3))
    inst.AnimState:SetFinalOffset(3)
    inst.AnimState:Hide("white")
    

    inst:ListenForEvent("animover", inst.Remove)
end

local function PlayImpactAnimMed(proxy)
	local inst = CreateEntity()

    inst:AddTag("FX")
    --[[Non-networked entity]]
    inst.entity:SetCanSleep(false)
    inst.persists = false

	inst.entity:AddTransform()
	inst.entity:AddAnimState()

    inst.Transform:SetFromProxy(proxy.GUID)

    inst.AnimState:SetBank("bone_thread_weapon_fx")
    inst.AnimState:SetBuild("bone_thread_weapon_fx")
    inst.AnimState:PlayAnimation("idle_big_"..math.random(3))
    inst.AnimState:SetFinalOffset(3)
    inst.AnimState:Hide("white")
    

    inst:ListenForEvent("animover", inst.Remove)
end

local function bone_thread_impact_small_fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddNetwork()

    --Dedicated server does not need to spawn the local fx
    if not TheNet:IsDedicated() then
        --Delay one frame so that we are positioned properly before starting the effect
        --or in case we are about to be removed
        inst:DoTaskInTime(0, PlayImpactAnimsmall)
    end

    inst.Transform:SetFourFaced()

    inst:AddTag("FX")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst.persists = false
    inst:DoTaskInTime(0.5, inst.Remove)

    return inst
end

local function bone_thread_impact_med_fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddNetwork()

    --Dedicated server does not need to spawn the local fx
    if not TheNet:IsDedicated() then
        --Delay one frame so that we are positioned properly before starting the effect
        --or in case we are about to be removed
        inst:DoTaskInTime(0, PlayImpactAnimMed)
    end

    inst.Transform:SetFourFaced()

    inst:AddTag("FX")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst.persists = false
    inst:DoTaskInTime(0.5, inst.Remove)

    return inst
end

return Prefab("bone_thread_impact_small", bone_thread_impact_small_fn, assets),
       Prefab("bone_thread_impact_large", bone_thread_impact_med_fn, assets)