local assets =
	{
		Asset("ANIM", "anim/hound_plushies.zip"),
 
		Asset("ATLAS", "images/inventoryimages/hound_plushies.xml"),
		Asset("IMAGE", "images/inventoryimages/hound_plushies.tex"),
	}

local prefabs=
{
--	"collapse_big",
--	"bee_poof_big",
--	"spider_mutate_fx",
--	"spider_heal_fx",
}

local WILDCHILD_CONFIG = TUNING.WILDCHILD_CONFIG or {}
local WILDCHILD_HOUNDS = WILDCHILD_CONFIG.hounds or {}
local SUMMONED_HOUNDS = WILDCHILD_HOUNDS.summoned or {}
local HOUNDPLUSH_DEBUG = WILDCHILD_HOUNDS.debug_logging == true

local function WildchildHoundPlushLog(message)
	if HOUNDPLUSH_DEBUG then
		print("[WildchildHoundPlush] " .. tostring(message))
	end
end

local function WildchildNumber(value, fallback)
	local number = tonumber(value)
	return number ~= nil and number or fallback
end

local summoned_hound_regular_ratio = WildchildNumber(SUMMONED_HOUNDS.regular_ratio, 70)
local summoned_hound_ice_ratio = WildchildNumber(SUMMONED_HOUNDS.ice_ratio, 30)
local summoned_hound_fire_ratio = WildchildNumber(SUMMONED_HOUNDS.fire_ratio, 0)
local summoned_hound_cave_summons = SUMMONED_HOUNDS.allow_cave_summons == true
local summoned_hound_limit = WildchildNumber(SUMMONED_HOUNDS.summon_limit, 3)
local summoned_hound_stack_size_key = SUMMONED_HOUNDS.stack_size_key or "1"

-- Private edits can add/remove rows here. Weights are relative; zero disables that prefab.
local function MakeHoundPlush(suffix)
    local HOUNDPLUSH_SUMMON_WEIGHTS = {
        {prefab = suffix.."hound", weight = 1},
    }

    local function NoHoles(pt)
        return not TheWorld.Map:IsPointNearHole(pt)
    end

    local function GetSpawnPoint(pt)
        local SPAWN_DIST = 30  --How close the hound will spawn to the player.
        if TheWorld.has_ocean then
            local function OceanSpawnPoint(offset)
                local x = pt.x + offset.x
                local y = pt.y + offset.y
                local z = pt.z + offset.z
                return TheWorld.Map:IsAboveGroundAtPoint(x, y, z, true) and NoHoles(Vector3(x, y, z))
            end

            local offset = FindValidPositionByFan(math.random() * 2 * PI, SPAWN_DIST, 12, OceanSpawnPoint)
            if offset ~= nil then
                offset.x = offset.x + pt.x
                offset.z = offset.z + pt.z
                return offset
            end
        else
            if not TheWorld.Map:IsAboveGroundAtPoint(pt:Get()) then
                pt = FindNearbyLand(pt, 1) or pt
            end
            local offset = FindWalkableOffset(pt, math.random() * 2 * PI, SPAWN_DIST, 12, true, true, NoHoles)
            if offset ~= nil then
                offset.x = offset.x + pt.x
                offset.z = offset.z + pt.z
                return offset
            end
        end
    end

    local function SpawnHoundFx(inst, fx_prefab, scale)
        local x, y, z = inst.Transform:GetWorldPosition()
        local fx = SpawnPrefab(fx_prefab)
        fx.Transform:SetNoFaced()
        fx.Transform:SetPosition(x, 0, z)

        scale = scale or 1
        fx.Transform:SetScale(scale, scale, scale)
    end

    local function SelectHoundPrefab()
        local total_weight = 0
        for _, entry in ipairs(HOUNDPLUSH_SUMMON_WEIGHTS) do
            local weight = WildchildNumber(entry.weight, 0)
            if entry.prefab ~= nil and weight > 0 then
                total_weight = total_weight + weight
            end
        end

        if total_weight <= 0 then
            WildchildHoundPlushLog("No hound prefab has a positive summon weight.")
            return nil
        end

        local roll = math.random() * total_weight
        local cumulative = 0
        for _, entry in ipairs(HOUNDPLUSH_SUMMON_WEIGHTS) do
            local weight = WildchildNumber(entry.weight, 0)
            if entry.prefab ~= nil and weight > 0 then
                cumulative = cumulative + weight
                if roll <= cumulative then
                    return entry.prefab
                end
            end
        end
    end

    local function Spawn_Hound(inst, owner)
        WildchildHoundPlushLog("Spawning ForeverFriend")
        owner = owner or FindEntity(inst, 20, function(guy) return guy ~= nil end, {"player"})  --Saves the player to become 'leader'.
        local leader = owner ~= nil and owner.components ~= nil and owner.components.leader or nil

        if owner == nil or leader == nil then
            WildchildHoundPlushLog("Error: Failed to find owner entity.")
            return false
        end

        WildchildHoundPlushLog(owner.name .. "'s new number of Forever Friends: " .. leader:CountFollowers("ForeverFriend"))

        local hound_prefab = SelectHoundPrefab()
        local hound = hound_prefab ~= nil and SpawnPrefab(hound_prefab) or nil

        if hound == nil then
            WildchildHoundPlushLog("Error: Failed to spawn hound.")
            return false
        end

        --Spawn the hound offscreen, like a varg.
        local pt = Vector3(owner.Transform:GetWorldPosition())
        local spawn_pt = GetSpawnPoint(pt)  --Checks location of possible spawn.

        if spawn_pt == nil then
            WildchildHoundPlushLog("Error: Failed to find valid spawn point.")
            hound:Remove()
            return false
        end

        local follower = hound.components ~= nil and hound.components.follower or nil
        if follower == nil then
            WildchildHoundPlushLog("Error: Spawned hound has no follower component.")
            hound:Remove()
            return false
        end

        hound.Physics:Teleport(spawn_pt:Get())  --Spawns the hound at position given.
        hound:FacePoint(pt)

        if hound.components.spawnfader ~= nil then
            hound.components.spawnfader:FadeIn()  --Adds a fade effect when spawning.  --Note: Makes poof of smoke unneeded.
        end

    --	local x, y, z = inst.Transform:GetWorldPosition()
    --	SpawnPrefab("collapse_big").Transform:SetPosition(x, 0, z)  --Spawns a cloud of smoke.
    --	local scale = 0.25
    --	SpawnHoundFx(inst, "collapse_big", scale)
    --	SpawnHoundFx(inst, "bee_poof_big", 0.5)
    --	SpawnHoundFx(inst, "spider_mutate_fx", scale)
    --	SpawnHoundFx(inst, "spider_heal_fx", scale)

        if follower.leader == nil then
            hound:AddTag("ForeverFriend")  -- Non-expiring loyalty is configured by hound_ai.lua when following begins.
            leader:AddFollower(hound)
        end

        follower:AddLoyaltyTime(100)  --Set spawned hound's loyalty.
        if hound.SoundEmitter ~= nil then
            hound.SoundEmitter:PlaySound("dontstarve/common/makeFriend")
        end

        if hound.components.combat ~= nil and hound.components.combat:TargetIs(owner) then  --Note: This may be redundant.
            hound.components.combat:SetTarget(nil)
        end

        inst:Remove()
        return true
    end


    local function toground(inst)
        if inst._wildchild_skip_auto_summon_once then
            inst._wildchild_skip_auto_summon_once = nil
            return
        end

        if not TheWorld:HasTag("cave") or summoned_hound_cave_summons then  --Don't summon hounds underground (unless config allows it).  This is to prevent visual oddity where hounds swim in the void.
            inst:DoTaskInTime(0.25,function()
                local owner = inst.components.inventoryitem.owner or FindEntity(inst,20,function(guy) return guy ~= nil end ,{"player"})
                local leader = owner ~= nil and owner.components ~= nil and owner.components.leader or nil
                if owner ~= nil and leader ~= nil then
                    --Updated by Monti
                    local max_hounds_to_spawn = (summoned_hound_limit == 100 or owner.name == "Furry Eskimo") and 10000 or summoned_hound_limit - leader:CountFollowers("ForeverFriend")  --Determine the number of hounds that can be summoned based on limit (with a true max of 10,000).  --Note: Plushies will activate if the plush is knocked from an inventory.
                    max_hounds_to_spawn = math.max(0, max_hounds_to_spawn)
                    if not inst.components.stackable then
                        max_hounds_to_spawn = math.min(max_hounds_to_spawn,1)  --Sets the max hounds to spawn to at max 1, if it was 0 to begin with it stays 0.
                    end
                    local ret
                    for i = 1,max_hounds_to_spawn do
                        local plush = inst.components.stackable and inst.components.stackable:Get() or inst
                        if plush == inst then
                            ret = Spawn_Hound(plush,owner)
                            break
                        elseif plush then
                            ret = Spawn_Hound(plush,owner)
                        else
                            break
                        end
                    end
                    if max_hounds_to_spawn > 0 and ret then
                        SpawnHoundFx(inst, "collapse_big", 0.25)
                    end
                end
            end)
        end
    end


    local function fn(Sim)
        local inst = CreateEntity()
        local trans = inst.entity:AddTransform()
        local anim = inst.entity:AddAnimState()
        inst.entity:AddNetwork()
        MakeInventoryPhysics(inst)

        MakeInventoryFloatable(inst)

        if suffix ~= "fire" or suffix ~= "magma" or suffix ~= "mutated_magma" or suffix ~= "lightning" then
            MakeSmallBurnable(inst, TUNING.LARGE_BURNTIME)
            MakeSmallPropagator(inst)
        end
        


        anim:SetBank("hound_plushies")
        anim:SetBuild("hound_plushies")
        anim:PlayAnimation("hound_plush_"..suffix)

        inst.entity:SetPristine()

        if not TheWorld.ismastersim then
            return inst
        end

        inst:AddComponent("inspectable")

        inst:AddComponent("inventoryitem")
        inst.components.inventoryitem.imagename = "hound_plush_"..suffix
        inst.components.inventoryitem.atlasname = "images/inventoryimages/hound_plushies.xml"

        local stack_size = TUNING[summoned_hound_stack_size_key]  --Note: Done this way to improve mod compatibility.
        if stack_size ~= nil then
            WildchildHoundPlushLog("Valid stackable config: " .. tostring(summoned_hound_stack_size_key))
            WildchildHoundPlushLog("Stack size: " .. tostring(stack_size))
            inst:AddComponent("stackable")  --These can be stacked in your inventory.
            inst.components.stackable.maxsize = stack_size
            inst.components.stackable.forcedropsingle = true  --Can only be dropped on at a time.
        else
            WildchildHoundPlushLog("Invalid stackable config: " .. tostring(summoned_hound_stack_size_key))
        end
        inst:ListenForEvent("ondropped", toground)

        return inst
    end
    return Prefab("common/inventory/houndplush"..suffix, fn, assets)
end



return MakeHoundPlush("ice"),
       MakeHoundPlush("fire"),
       MakeHoundPlush("glacial"),
       MakeHoundPlush("lightning"),
       MakeHoundPlush("magma"),
       MakeHoundPlush("spore"),
       MakeHoundPlush("hedge"),
       MakeHoundPlush("mutated"),
       MakeHoundPlush("mutated_hedge"),
       MakeHoundPlush("mutated_magma")

