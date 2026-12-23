--FurryEsk This was me roughly stealing what the UM dev team did for their special hounds
local assets =
{
    Asset("ANIM", "anim/hound_basic.zip"),
    Asset("ANIM", "anim/hound_basic_water.zip"),
    Asset("ANIM", "anim/hound.zip"),
    Asset("ANIM", "anim/hound_ocean.zip"),
    Asset("ANIM", "anim/hound_red.zip"),
    Asset("ANIM", "anim/hound_red_ocean.zip"),
    Asset("ANIM", "anim/hound_ice.zip"),
    Asset("ANIM", "anim/hound_ice_ocean.zip"),
    Asset("ANIM", "anim/hound_mutated.zip"),
    --Asset("ANIM", "anim/rnehound.zip"),
    Asset("ANIM", "anim/hound_hedge_ocean.zip"),
    Asset("ANIM", "anim/hound_hedge_action.zip"),
    Asset("ANIM", "anim/hound_hedge_action_water.zip"),
    Asset("ANIM", "anim/hound_fiberglass_ocean.zip"),
    Asset("SOUND", "sound/hound.fsb"),
    Asset("ANIM", "anim/hound_spike_fx.zip"),
}

local assets_clay =
{
    Asset("ANIM", "anim/clayhound.zip"),
}

local prefabs =
{
    "houndstooth",
    "monstermeat",
    "redgem",
    "bluegem",
    "splash_green",
    "houndcorpse",
}

local prefabs_clay =
{
    "houndstooth",
    "redpouch",
    "eyeflame",
}

local gargoyles =
{
    "gargoyle_houndatk",
    "gargoyle_hounddeath",
}

local prefabs_moon = {}
for i, v in ipairs(gargoyles) do
    table.insert(prefabs_moon, v)
end
for i, v in ipairs(prefabs) do
    table.insert(prefabs_moon, v)
end

local brain = require("brains/houndbrain")
if TUNING.UM_ENABLED then
    local rnebrain = require("brains/rnehoundbrain")
    local moonbrain = require("brains/moonbeastbrain")
    local sporebrain = require ("brains/sporehoundbrain")
end

local sounds =
{
    pant = "dontstarve/creatures/hound/pant",
    attack = "dontstarve/creatures/hound/attack",
    bite = "dontstarve/creatures/hound/bite",
    bark = "dontstarve/creatures/hound/bark",
    death = "dontstarve/creatures/hound/death",
    sleep = "dontstarve/creatures/hound/sleep",
    growl = "dontstarve/creatures/hound/growl",
    howl = "dontstarve/creatures/together/clayhound/howl",
    hurt = "dontstarve/creatures/hound/hurt",
}

local sounds_hedge =
{
    pant = "dontstarve/creatures/hound/pant",
    attack = "dontstarve/creatures/hound/attack",
    bite = "dontstarve/creatures/hound/bite",
    bark = "dontstarve/creatures/hound/bark",
    death = "stageplay_set/briar_wolf/destroyed",
    sleep = "dontstarve/creatures/hound/sleep",
    growl = "dontstarve/creatures/hound/growl",
    howl = "dontstarve/creatures/together/clayhound/howl",
    hurt = "dontstarve/creatures/hound/hurt",
}


SetSharedLootTable('mutated_hound_magma',
    {
        { 'spoiled_food', 1.00 },
        { 'spoiled_food', 1.00 },
        { 'spoiled_food', 1.00 },
        { 'spoiled_food', 0.50 },
        { 'houndstooth', 1.00 },
        { 'houndstooth', 1.00 },
        { 'houndstooth', 1.00 },
        { 'houndstooth', 0.33 },
        { 'moonrocknugget', 1.0 },
        { 'moonrocknugget', 1.0 },
        { 'moonrocknugget', 0.5 },
        { 'houndplushmagma', 0.1 },
        { 'opalpreciousgem', 1.0 },
    })

SetSharedLootTable('mutated_hedge_hound',
    {
        { 'moonglass', 1.00 },
        { 'moonglass', 1.00 },
        { 'moonglass', 1.00 },
        { 'moonglass', 0.50 },
        { 'moon_tree_blossom', 1.00 },
        { 'moon_tree_blossom', 1.00 },
        { 'moon_tree_blossom', 1.00 },
        { 'moon_tree_blossom', 1.00 },
        { 'moon_tree_blossom', 1.00 },
        { 'moon_tree_blossom', 0.33 },
        { 'houndplushhedge', 1.0 },
        { 'houndplushhedge', 0.1 },
    })

local WAKE_TO_FOLLOW_DISTANCE = 8
local SLEEP_NEAR_HOME_DISTANCE = 10
local SHARE_TARGET_DIST = 30
local HOME_TELEPORT_DIST = 30

local NO_TAGS = { "FX", "NOCLICK", "DECOR", "INLIMBO" }
local FREEZABLE_TAGS = { "freezable" }

local SINKHOLD_BLOCKER_TAGS = { "hound_lightning" }
local function Zap(inst, posx, posz)
    --local projectile = SpawnPrefab("hound_lightning")
    --projectile.Transform:SetPosition(posx, 0, posz)

    local x = GetRandomWithVariance(posx, TUNING.ANTLION_SINKHOLE.RADIUS)
    local z = GetRandomWithVariance(posz, TUNING.ANTLION_SINKHOLE.RADIUS)

    local function IsValidSinkholePosition(offset)
        local x1, z1 = x + offset.x, z + offset.z
        if #TheSim:FindEntities(x1, 0, z1, TUNING.ANTLION_SINKHOLE.RADIUS * 1.9, SINKHOLD_BLOCKER_TAGS) > 0 then
            return false
        end
        return true
    end

    local offset = Vector3(0, 0, 0)
    offset = IsValidSinkholePosition(offset) and offset
        or FindValidPositionByFan(math.random() * 2 * PI, TUNING.ANTLION_SINKHOLE.RADIUS * 1.8 + math.random(), 9, IsValidSinkholePosition)
        or FindValidPositionByFan(math.random() * 2 * PI, TUNING.ANTLION_SINKHOLE.RADIUS * 2.9 + math.random(), 17, IsValidSinkholePosition)
        or FindValidPositionByFan(math.random() * 2 * PI, TUNING.ANTLION_SINKHOLE.RADIUS * 3.9 + math.random(), 17, IsValidSinkholePosition)
        or nil

    if offset then
        local lightning = SpawnPrefab("hound_lightning")
        lightning.owner = inst
        lightning.NoTags = JoinArrays(lightning.NoTags, {"hound", "houndfriend"})
        lightning.Transform:SetPosition(x + offset.x, 0, z + offset.z)
    end
end

local function LaunchProjectile(inst, targetpos)
    local x, y, z = targetpos.Transform:GetWorldPosition()
    for i = 0, 2 do
        inst:DoTaskInTime(i * .4, function(inst) Zap(inst, x, z) end)
    end
end

local function Charging(inst)
    local x, y, z = inst.Transform:GetWorldPosition()

    local x1 = x + math.random(-0.5, 0.5)
    local z1 = z + math.random(-0.5, 0.5)

    if math.random() >= 0.8 then
        SpawnPrefab("electricchargedfx").Transform:SetPosition(x1, 0, z1)
    end

    SpawnPrefab("sparks").Transform:SetPosition(x1, 0 + 0.25 * math.random(), z1)
end

local function CancelCharge(inst)
    if inst.task ~= nil then
        inst.task:Cancel()
        inst.task = nil
    end
end

local function Charge(inst)
    inst.task = inst:DoPeriodicTask(0.15, function(inst) Charging(inst) end)
end

local function ShouldWakeUp(inst)
    if DefaultWakeTest(inst) then
        return true
    end
    local leader = inst.components.follower and inst.components.follower:GetLeader()
    return leader and not inst.components.follower:IsNearLeader(WAKE_TO_FOLLOW_DISTANCE)
end

local function ShouldSleep(inst)
    return inst:HasTag("pet_hound")
        and not TheWorld.state.isday
        and not (inst.components.combat and inst.components.combat.target)
        and not (inst.components.burnable and inst.components.burnable:IsBurning())
        and (not inst.components.homeseeker or inst:IsNear(inst.components.homeseeker.home, SLEEP_NEAR_HOME_DISTANCE))
end

local function OnNewTarget(inst, data)
    if inst.components.sleeper:IsAsleep() then
        inst.components.sleeper:WakeUp()
    end
end

local RETARGET_CANT_TAGS = { "wall", "houndmound", "hound", "houndfriend" }
local function IsValidTarget(guy, inst)
    -- Horror hounds won't attack our reviver! (Crystal-Crested Buzzards)
    if inst:HasTag("lunar_aligned") and guy:HasTag("mutantdominant") then
        return false
    end
    --
    local leader = inst.components.follower and inst.components.follower:GetLeader()
    return guy ~= leader and inst.components.combat:CanTarget(guy)
end

local function retargetfn(inst)
    if inst.sg:HasStateTag("statue") then
        return
    end
    local leader = inst.components.follower and inst.components.follower:GetLeader()
    if leader ~= nil and leader.sg ~= nil and leader.sg:HasStateTag("statue") then
        return
    end
    local playerleader = leader ~= nil and leader:HasTag("player")
    local ispet = inst:HasTag("pet_hound")
    return (leader == nil or
            (ispet and not playerleader) or
            inst:IsNear(leader, TUNING.HOUND_FOLLOWER_AGGRO_DIST))
        and FindEntity(inst, (ispet or leader ~= nil) and TUNING.HOUND_FOLLOWER_TARGET_DIST or TUNING.HOUND_TARGET_DIST, IsValidTarget, nil, RETARGET_CANT_TAGS)
        or nil
end

local function KeepTarget(inst, target)
    if inst.sg:HasStateTag("statue") then
        return false
    end
    local leader = inst.components.follower and inst.components.follower:GetLeader()
    local playerleader = leader ~= nil and leader:HasTag("player")
    local ispet = inst:HasTag("pet_hound")
    return (leader == nil or
            (ispet and not playerleader) or
            inst:IsNear(leader, TUNING.HOUND_FOLLOWER_RETURN_DIST))
        and inst.components.combat:CanTarget(target)
        and (not (ispet or leader ~= nil) or
            inst:IsNear(target, TUNING.HOUND_FOLLOWER_TARGET_KEEP))
end

local function IsNearMoonBase(inst, dist)
    local moonbase = inst.components.entitytracker:GetEntity("moonbase")
    return moonbase == nil or inst:IsNear(moonbase, dist)
end

local MOON_RETARGET_CANT_TAGS = { "wall", "houndmound", "hound", "houndfriend", "moonbeast" }
local function moon_retargetfn(inst)
    return IsNearMoonBase(inst, TUNING.MOONHOUND_AGGRO_DIST)
        and FindEntity(
            inst,
            TUNING.HOUND_FOLLOWER_TARGET_DIST,
            function(guy)
                return inst.components.combat:CanTarget(guy)
            end,
            nil,
            MOON_RETARGET_CANT_TAGS
        )
        or nil
end

local function moon_keeptargetfn(inst, target)
    return IsNearMoonBase(inst, TUNING.MOONHOUND_RETURN_DIST)
        and inst.components.combat:CanTarget(target)
        and inst:IsNear(target, TUNING.HOUND_FOLLOWER_TARGET_KEEP)
end

local function OnAttacked(inst, data)
    inst.components.combat:SetTarget(data.attacker)
    inst.components.combat:ShareTarget(data.attacker, SHARE_TARGET_DIST,
        function(dude)
            return not (dude.components.health ~= nil and dude.components.health:IsDead())
                and (dude:HasTag("hound") or dude:HasTag("houndfriend"))
                and data.attacker ~= (dude.components.follower ~= nil and dude.components.follower:GetLeader() or nil)
        end, 5)
end

local function OnAttackOther(inst, data)
    inst.components.combat:ShareTarget(data.target, SHARE_TARGET_DIST,
        function(dude)
            return not (dude.components.health ~= nil and dude.components.health:IsDead())
                and (dude:HasTag("hound") or dude:HasTag("houndfriend"))
                and data.target ~= (dude.components.follower ~= nil and dude.components.follower:GetLeader() or nil)
        end, 5)
end

local function GetReturnPos(inst)
    local x, y, z = inst.Transform:GetWorldPosition()
    local rad = 2
    local angle = math.random() * TWOPI
    return x + rad * math.cos(angle), y, z - rad * math.sin(angle)
end

local function DoReturn(inst)
    if inst.components.homeseeker ~= nil and inst.components.homeseeker:HasHome() then
        if inst:HasTag("pet_hound") then
            if inst.components.homeseeker.home:IsAsleep() and not inst:IsNear(inst.components.homeseeker.home, HOME_TELEPORT_DIST) then
                inst.Physics:Teleport(GetReturnPos(inst.components.homeseeker.home))
            end
        elseif inst.components.homeseeker.home.components.childspawner ~= nil then
            inst.components.homeseeker.home.components.childspawner:GoHome(inst)
        end
    end
end

local function OnEntitySleep(inst)
    if not TheWorld.state.isday then
        DoReturn(inst)
    end
end

local function OnStopDay(inst)
    if inst:IsAsleep() then
        DoReturn(inst)
    end
end

local function OnSpawnedFromHaunt(inst)
    if inst.components.hauntable ~= nil then
        inst.components.hauntable:Panic()
    end
end

local function OnEnterWater(inst)
    inst.landspeed = inst.components.locomotor.runspeed
    inst.components.locomotor.runspeed = TUNING.HOUND_SWIM_SPEED
    inst.hop_distance = inst.components.locomotor.hop_distance
    inst.components.locomotor.hop_distance = 4
end

local function OnExitWater(inst)
    if inst.landspeed then
        inst.components.locomotor.runspeed = inst.landspeed
    end
    if inst.hop_distance then
        inst.components.locomotor.hop_distance = inst.hop_distance
    end
end

local function OnSave(inst, data)
    data.ispet = inst:HasTag("pet_hound") or nil
end

local function OnLoad(inst, data)
    if data ~= nil and data.ispet then
        inst:AddTag("pet_hound")
        if inst.sg ~= nil then
            inst.sg:GoToState("idle")
        end
    end
end

local function GetStatus(inst)
    return (inst.sg:HasStateTag("statue") and "STATUE")
        or nil
end

local function OnEyeFlamesDirty(inst)
    if TheWorld.ismastersim then
        if not inst._eyeflames:value() then
            inst.AnimState:SetLightOverride(0)
            inst.SoundEmitter:KillSound("eyeflames")
        else
            inst.AnimState:SetLightOverride(.07)
            if not inst.SoundEmitter:PlayingSound("eyeflames") then
                inst.SoundEmitter:PlaySound("dontstarve/wilson/torch_LP", "eyeflames")
                inst.SoundEmitter:SetParameter("eyeflames", "intensity", 1)
            end
        end
        if TheNet:IsDedicated() then
            return
        end
    end

    if inst._eyeflames:value() then
        if inst.eyefxl == nil then
            inst.eyefxl = SpawnPrefab("eyeflame")
            inst.eyefxl.entity:SetParent(inst.entity) --prevent 1st frame sleep on clients
            inst.eyefxl.entity:AddFollower()
            inst.eyefxl.Follower:FollowSymbol(inst.GUID, "hound_eye_left", 0, 0, 0)
        end
        if inst.eyefxr == nil then
            inst.eyefxr = SpawnPrefab("eyeflame")
            inst.eyefxr.entity:SetParent(inst.entity) --prevent 1st frame sleep on clients
            inst.eyefxr.entity:AddFollower()
            inst.eyefxr.Follower:FollowSymbol(inst.GUID, "hound_eye_right", 0, 0, 0)
        end
    else
        if inst.eyefxl ~= nil then
            inst.eyefxl:Remove()
            inst.eyefxl = nil
        end
        if inst.eyefxr ~= nil then
            inst.eyefxr:Remove()
            inst.eyefxr = nil
        end
    end
end

local function OnStartFollowing(inst, data)
    if inst.leadertask ~= nil then
        inst.leadertask:Cancel()
        inst.leadertask = nil
    end
    if data == nil or data.leader == nil then
        inst.components.follower.maxfollowtime = nil
    elseif data.leader:HasTag("player") then
        inst.components.follower.maxfollowtime = TUNING.HOUNDWHISTLE_EFFECTIVE_TIME * 1.5
    else
        inst.components.follower.maxfollowtime = nil
        if inst.components.entitytracker:GetEntity("leader") == nil then
            inst.components.entitytracker:TrackEntity("leader", data.leader)
        end
    end
end

local function RestoreLeader(inst)
    inst.leadertask = nil
    local leader = inst.components.entitytracker:GetEntity("leader")
    if leader ~= nil and not leader.components.health:IsDead() then
        inst.components.follower:SetLeader(leader)
        leader:PushEvent("restoredfollower", { follower = inst })
    end
end

local function OnStopFollowing(inst, data)
    inst.leader_offset = nil
    local leader = inst.components.entitytracker:GetEntity("leader")
    if not inst.components.health:IsDead() then
        if leader ~= nil and not leader.components.health:IsDead() then
            inst.leadertask = inst:DoTaskInTime(.2, RestoreLeader)
        end
    else
        --temp bridge until replaced by an actual hound_corpse.
        --otherwise, there's a tiny window during the death anim for too many
        --hounds to be summoned.
        if leader == nil and data ~= nil and data.leader ~= nil and data.leader:IsValid() then
            leader = data.leader
        end
        if leader.RememberFollowerCorpse ~= nil and inst:IsValid() then
            leader:RememberFollowerCorpse(inst)
        end
    end
end

local function OnChangedLeader(inst, new, old)
    --ignore if new is nil, (always nil upon death)
    if new ~= nil then
        if new.prefab == "mutatedwarg" then
            inst.forcemutate = true
            inst.wargleader = new
            inst.components.follower:KeepLeaderOnAttacked()
        elseif new.prefab == "wildchild" and new.components.skilltreeupdater and new.components.skilltreeupdater:IsActivated("allegiance_lunar_wirra_2") then
            inst.forcemutate = true
            inst.wargleader = new
            inst.components.follower:KeepLeaderOnAttacked()
        else
            inst.forcemutate = nil
            inst.wargleader = nil
            inst.components.follower:LoseLeaderOnAttacked()
        end
    end
end

local function SaveCorpseData(inst, corpse)
    if inst.wargleader ~= nil and inst.wargleader:IsValid() and not inst.wargleader.components.health:IsDead() then
        corpse.components.entitytracker:TrackEntity("warg", inst.wargleader)
        inst.wargleader:RememberFollowerCorpse(corpse)
    end

    local home = inst.components.homeseeker and inst.components.homeseeker:GetHome()
    if home ~= nil then
        corpse.components.entitytracker:TrackEntity("hound_home", home)
    end
end

local function fncommon(bank, build, morphlist, custombrain, stategraph, tags, data)
    data = data or {}

    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddDynamicShadow()
    inst.entity:AddNetwork()

    MakeCharacterPhysics(inst, 10, .5)

    inst.DynamicShadow:SetSize(2.5, 1.5)
    inst.Transform:SetFourFaced()

    inst:AddTag("scarytoprey")
    inst:AddTag("scarytooceanprey")
    inst:AddTag("monster")
    inst:AddTag("hostile")
    inst:AddTag("hound")
    inst:AddTag("canbestartled")

    if tags then
        for _, tag in pairs(tags) do
            inst:AddTag(tag)
            if tag == "clay" then
                inst:AddTag("electricdamageimmune")

                --inst._eyeflames = net_bool(inst.GUID, "magmahound._eyeflames", "eyeflamesdirty")   Eye flame no work :(
                --inst:ListenForEvent("eyeflamesdirty", OnEyeFlamesDirty)
            elseif tag == "lunar_aligned" then
                inst:AddTag("soulless") -- no wortox souls
            end
        end
    end

    inst.AnimState:SetBank(bank)
    inst.AnimState:SetBuild(build)
    inst.AnimState:PlayAnimation("idle")

    if data.amphibious and build ~= "hound_ocean" then
        inst.AnimState:OverrideSymbol("shadow_ripple", "hound_ocean", "shadow_ripple")
        inst.AnimState:OverrideSymbol("water_ripple", "hound_ocean", "water_ripple")
    end

    inst:AddComponent("spawnfader")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst.sounds = sounds

    inst:AddComponent("locomotor") -- locomotor must be constructed before the stategraph
    inst.components.locomotor.runspeed = tags and table.contains(tags, "clay") and TUNING.CLAYHOUND_SPEED or TUNING.HOUND_SPEED

    inst:SetStateGraph(stategraph or "SGhound")
    inst.sg.mem.nocorpse = true
    inst.sg.mem.nolunarmutate = not data.canlunarmutate

    if data.amphibious then
        inst:AddComponent("embarker")
        inst.components.embarker.embark_speed = inst.components.locomotor.runspeed
        inst.components.embarker.antic = true

        inst.components.locomotor:SetAllowPlatformHopping(true)

        inst:AddComponent("amphibiouscreature")
        inst.components.amphibiouscreature:SetBanks(bank, bank .. "_water")
        inst.components.amphibiouscreature:SetEnterWaterFn(OnEnterWater)
        inst.components.amphibiouscreature:SetExitWaterFn(OnExitWater)

        inst.components.locomotor.pathcaps = { allowocean = true }
    end

    inst:SetBrain(custombrain or brain)

    inst:AddComponent("follower")
    inst.components.follower.OnChangedLeader = OnChangedLeader

    inst:AddComponent("entitytracker")

    inst:AddComponent("health")
    inst.components.health:SetMaxHealth(TUNING.HOUND_HEALTH)

    inst:AddComponent("sanityaura")
    inst.components.sanityaura.aura = -TUNING.SANITYAURA_MED

    inst:AddComponent("combat")
    inst.components.combat:SetDefaultDamage(TUNING.HOUND_DAMAGE)
    inst.components.combat:SetAttackPeriod(TUNING.HOUND_ATTACK_PERIOD)
    inst.components.combat:SetRetargetFunction(3, retargetfn)
    inst.components.combat:SetKeepTargetFunction(KeepTarget)
    inst.components.combat:SetHurtSound(inst.sounds.hurt)
    inst.components.combat.lastwasattackedtime = -math.huge --for brain

    inst:AddComponent("lootdropper")
    inst.components.lootdropper:SetChanceLootTable('hound')

    inst:AddComponent("inspectable")
    inst.components.inspectable.getstatus = GetStatus

    if tags and (table.contains(tags, "clay") or table.contains(tags, "unfathomable")) then
        inst.sg.mem.noelectrocute = true
        --inst.sg:GoToState("statue")

        inst:AddComponent("hauntable")
        inst.components.hauntable:SetHauntValue(TUNING.HAUNT_TINY)
    else
        inst:AddComponent("eater")
        inst.components.eater:SetDiet({ FOODTYPE.MEAT }, { FOODTYPE.MEAT })
        inst.components.eater:SetCanEatHorrible()
        inst.components.eater:SetStrongStomach(true) -- can eat monster meat!

        inst:AddComponent("sleeper")
        inst.components.sleeper:SetResistance(3)
        inst.components.sleeper.testperiod = GetRandomWithVariance(6, 2)
        inst.components.sleeper:SetSleepTest(ShouldSleep)
        inst.components.sleeper:SetWakeTest(ShouldWakeUp)
        inst:ListenForEvent("newcombattarget", OnNewTarget)

        if morphlist ~= nil then
            MakeHauntableChangePrefab(inst, morphlist)
            inst.components.hauntable.panicable = true
            inst:ListenForEvent("spawnedfromhaunt", OnSpawnedFromHaunt)
        else
            MakeHauntablePanic(inst)
        end
    end

    inst:WatchWorldState("stopday", OnStopDay)
    inst.OnEntitySleep = OnEntitySleep

    inst.SaveCorpseData = SaveCorpseData

    inst.OnSave = OnSave
    inst.OnLoad = OnLoad

    inst:ListenForEvent("attacked", OnAttacked)
    inst:ListenForEvent("onattackother", OnAttackOther)
    inst:ListenForEvent("startfollowing", OnStartFollowing)
    inst:ListenForEvent("stopfollowing", OnStopFollowing)

    return inst
end

local function ontimerdone(inst, data)
    if data.name == "lightningshot_cooldown" then
        inst.um_specialattackready = true
        if inst.UMToggleCombatRange then inst:UMToggleCombatRange(true) end
    end
end

local function IsAlly(inst, guy)
    -- Prevents lightning from forking from a Lightning Hound's target to other Hounds and friends.
    return UMCommonFns.IsAlly(inst, guy, { "hound", "houndfriend", "houndmound" })
end


local function DoMutatedMagmaExplosion(inst)

    local maxnum = 12
    for i = 1, maxnum do
        local x, y, z = inst.Transform:GetWorldPosition()
        local projectile = SpawnPrefab("um_fire_projectile")
        local rot = (30*i)
        projectile.Transform:SetPosition(x, 1, z)
        projectile.Transform:SetRotation(rot)
        projectile.chilly = true
        projectile.speed = 8
        projectile.scale = 1 + math.random(0, 10) / 100 -- scale up sometimes.
        projectile.damage = 0.025
        projectile.dont_hit_tags = JoinArrays(projectile.dont_hit_tags, {"player", "companion", "abigail"})
    end
end

local easing = require("easing")

local function ShootProjectile(inst, target)
    local target = inst.components.combat.target
    if target ~= nil then
        local x, y, z = inst.Transform:GetWorldPosition()
        local projectile = SpawnPrefab("fireball_throwable")
        projectile.Transform:SetPosition(x, y, z)
        local a, b, c = target.Transform:GetWorldPosition()
        local targetpos = target:GetPosition()
        targetpos.x = targetpos.x + math.random(-1, 1)
        targetpos.z = targetpos.z + math.random(-1, 1)
        local dx = a - x
        local dz = c - z
        local rangesq = dx * dx + dz * dz
        local maxrange = 20
        local bigNum = 15
        local speed = easing.linear(rangesq, bigNum, 3, maxrange * maxrange * 2)
        projectile:AddTag("canthit")
        --projectile.components.wateryprotection.addwetness = TUNING.WATERBALLOON_ADD_WETNESS/2
        projectile.components.complexprojectile:SetHorizontalSpeed(speed + math.random(4, 9))
        --projectile.components.complexprojectile:SetGravity(-25)
        projectile.components.complexprojectile:Launch(targetpos, inst, inst)
    end
end

local function MagmaCharging(inst)
    local x, y, z = inst.Transform:GetWorldPosition()
    local x1 = x + math.random(-2, 2)
    local z1 = z + math.random(-2, 2)
    local y1 = 0 + .25 * math.random()
    local chance = math.random()
    SpawnPrefab(chance >= .66 and "fx_ice_crackle" or chance >= .33 and chance < .66 and "fx_ice_crackle" or "fx_ice_crackle").Transform:SetPosition(x1, y1, z1)
    local fx_ice_crackle = SpawnPrefab("um_fire_projectile")
    fx_ice_crackle.Transform:SetPosition(x1, 0, z1)
    fx_ice_crackle.damager = inst
    fx_ice_crackle.chilly = true
    fx_ice_crackle.damage = 0.125
    fx_ice_crackle.speed = 0
    fx_ice_crackle.dont_hit_tags = JoinArrays(fx_ice_crackle.dont_hit_tags, {"player", "companion", "abigail"})
end

local function CancelMagmaCharge(inst)
    if inst.task then
        inst.task:Cancel()
        inst.task = nil
    end
end

local function MagmaCharge(inst)
    inst.task = inst:DoPeriodicTask(.25, function(inst) MagmaCharging(inst) end)
end

local function OnMutatedMagmaAttacked(inst, data)
    if not data then return end
    local attacker, weapon = data.attacker, data.weapon

    if attacker and attacker.components.health and not attacker.components.health:IsDead() and data.stimuli ~= "soul"
        and (not weapon or ((not weapon.components.weapon or not weapon.components.weapon.projectile) and not weapon.components.projectile)) and not attacker:HasTag("catapult") then
        local x, y, z = attacker.Transform:GetWorldPosition()
        local fx_ice_crackle = SpawnPrefab("um_fire_projectile")
        fx_ice_crackle.Transform:SetPosition(x, y, z)
        fx_ice_crackle.damager = inst
        fx_ice_crackle.chilly = true
        fx_ice_crackle.damage = 0.125
        fx_ice_crackle.speed = 0
        fx_ice_crackle.dont_hit_tags = JoinArrays(fx_ice_crackle.dont_hit_tags, {"player", "companion", "abigail"})
    end
end

local ARC = 90 * DEGREES --degrees to each side
local AOE_TARGET_CANT_TAGS = { "INLIMBO", "invisible", "notarget", "noattack" }
local function PoofNearby(inst)
    local x, y, z = inst.Transform:GetWorldPosition()
    local rot = inst.Transform:GetRotation() * DEGREES
    local x0, z0
    local radius = 4
    for i, v in ipairs(TheSim:FindEntities(x, y, z, radius, nil, AOE_TARGET_CANT_TAGS)) do
        if v ~= inst and v:IsValid() and not v:IsInLimbo()
            and not (v.components.health ~= nil and v.components.health:IsDead()) then
            local attackable = UMCommonFns.IsNotFriendly(inst, v)
            if not attackable then return end
            local range = radius + v:GetPhysicsRadius(0)
            local x1, y1, z1 = v.Transform:GetWorldPosition()
            local dx = x1 - x
            local dz = z1 - z
            local distsq = dx * dx + dz * dz


        end
    end
end

local function SetUpFrostFire(inst, degrand, speed, scale, damage)
    local x, y, z = inst.Transform:GetWorldPosition()
    local projectile = SpawnPrefab("um_fire_projectile")
    projectile.damager = inst
    projectile.chilly = true

    local rot = inst.Transform:GetRotation()
    local dx = 1 * math.sin((rot + 90 + degrand) * DEGREES)
    local dz = 1 * math.cos((rot + 90 + degrand) * DEGREES)
    rot = rot + math.random(-20, 20)
    projectile.Transform:SetPosition(x + dx, 1, z + dz)
    projectile.Transform:SetRotation(rot)
    projectile.speed = speed
    projectile.scale = scale -- scale up sometimes.
    projectile.damage = damage
    projectile.dont_hit_tags = JoinArrays(projectile.dont_hit_tags, {"player", "companion", "abigail"})
end

local function ShootChillFireMagmaHound(inst, total_flame) --AXE obviously called by magmahound to perform its continuous fire breath attack
    for i = 1, total_flame do
        inst:DoTaskInTime(0 + math.random(1, 15) * FRAMES, function(inst)
            SetUpFrostFire(inst, 5, 20, 0.8 + math.random(0, 10) / 100, 1)
            PoofNearby(inst)
        end)
    end
end

local function OnHitOtherfreeze(inst, data)
    local other = data.target

    local burntarget = other.components.rideable and other.components.rideable:GetRider() or other
    local x, y, z = burntarget.Transform:GetWorldPosition()
    local fx_ice_crackle = SpawnPrefab("um_fire_projectile")
    fx_ice_crackle.Transform:SetPosition(x, y, z)
    fx_ice_crackle.damager = inst
    fx_ice_crackle.chilly = true
    fx_ice_crackle.damage = 0.125
    fx_ice_crackle.speed = 0
    fx_ice_crackle.dont_hit_tags = JoinArrays(fx_ice_crackle.dont_hit_tags, {"player", "companion", "abigail"})

end


--DSV uses 4 but ignores physics radius
local MAXRANGE = 3
local NO_TAGS_NO_PLAYERS = { "hound", "warg", "INLIMBO", "notarget", "noattack", "flight", "invisible", "wall", "player", "companion" }
local NO_TAGS = { "hound", "warg", "INLIMBO", "notarget", "noattack", "flight", "invisible", "wall", "playerghost" }
local COMBAT_TARGET_TAGS = {"_combat"}

local function OnUpdateThorns(inst)
    inst.range = inst.range + .75
    local x, y, z = inst.Transform:GetWorldPosition()
    for i, v in ipairs(TheSim:FindEntities(x, y, z, inst.range + 3, COMBAT_TARGET_TAGS, inst.canhitplayers and NO_TAGS or NO_TAGS_NO_PLAYERS)) do
        if not inst.ignore[v] and v:IsValid() and v.entity:IsVisible() and v.components.combat then
            local range = inst.range + v:GetPhysicsRadius(0)
            if v:GetDistanceSqToPoint(x, y, z) < range * range then
                if inst.owner and not inst.owner:IsValid() then
                    inst.owner = nil
                end
                if inst.owner then
                    if inst.owner.components.combat and inst.owner.components.combat:CanTarget(v) and not inst.owner.components.combat:IsAlly(v) then
                        inst.ignore[v] = true
                        v.components.combat:GetAttacked(v.components.follower and v.components.follower:GetLeader() == inst.owner and inst or inst.owner, inst.damage)
                    end
                elseif v.components.combat:CanBeAttacked() then
                    local isally = false
                    if not inst.canhitplayers then
                        --non-pvp, so don't hit any player followers (unless they are targeting a player!)
                        local leader = v.components.follower and v.components.follower:GetLeader() or nil
                        isally = leader and leader:HasTag("player") and not (v.components.combat and v.components.combat.target and v.components.combat.target:HasTag("player"))
                    end
                    if not isally then
                        inst.ignore[v] = true
                        v.components.combat:GetAttacked(inst, inst.damage)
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

local function fn_thorns()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddNetwork()

    inst:AddTag("FX")
    inst:AddTag("thorny")

    inst.Transform:SetFourFaced()
    inst.Transform:SetScale(1.2, 1.2, 1.2)

    inst.AnimState:SetBank("hound_spike_fx")
    inst.AnimState:SetBuild("hound_spike_fx")
    inst.AnimState:PlayAnimation("idel2")

    inst.entity:SetPristine()
    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("updatelooper")
    inst.components.updatelooper:AddOnUpdateFn(OnUpdateThorns)

    inst:ListenForEvent("animover", inst.Remove)
    inst.persists = false
    inst.damage = 0
    inst.range = .75
    inst.ignore = {}
    inst.canhitplayers = true
    --inst.owner = nil

    inst.SetFXOwner = SetFXOwner

    return inst
end

local function ToggleCombatRange(inst, toggle)
    inst.components.combat:SetRange(toggle and 10 or 3, 3)
end

local function fnmutatedmagma()
   local inst = fncommon("clayhound", "magmahound", nil, nil, nil, { "magmahound", "clay" })

    if not TheWorld.ismastersim then
        return inst
    end

    inst.UMIsAlly = IsAlly

    inst.ShootFire = ShootChillFireMagmaHound

    --[[if inst.sg ~= nil then
        inst.sg:GoToState("idle")
    end]]

    --MakeMediumFreezableCharacter(inst, "hound_body") No freeze bc haha FIRE
    inst.Transform:SetScale(1.2, 1.2, 1.2)
    inst:AddComponent("timer")
    inst:ListenForEvent("timerdone", ontimerdone)

    inst.task = nil

    inst.components.combat:SetDefaultDamage(TUNING.DSTU.MAGMA_HOUND_DAMAGE)
    inst.components.health:SetMaxHealth(TUNING.DSTU.MAGMA_HOUND_HEALTH)

    inst.UMToggleCombatRange = ToggleCombatRange
    inst:UMToggleCombatRange(true)

    --inst.components.freezable:SetResistance(4)

    inst.components.lootdropper:SetChanceLootTable('mutated_hound_magma')

    inst.LaunchProjectile = ShootProjectile
    inst.CancelCharge = CancelMagmaCharge
    inst.Charge = MagmaCharge

    inst.AnimState:SetAddColour(0, 0, 1, 0)

    inst:ListenForEvent("attacked", OnMutatedMagmaAttacked)
    inst:ListenForEvent("death", DoMutatedMagmaExplosion)
    inst:ListenForEvent("onhitother", OnHitOtherfreeze)

    inst.foogley = 0

    inst.um_specialattackready = true
    inst.components.health.fire_damage_scale = 0 --AXE Magma hounds should take zero damage from the fire damage stimuli

    return inst
end

local function OnCooldown(inst)
    inst._cdtask = nil
end

local function OnMutatedHedgeKilled(inst)
    if inst.hedgeitem then
        local loot = SpawnPrefab(inst.hedgeitem)
        inst.components.lootdropper:FlingItem(loot)
        inst.hedgeitem = nil
    end
end


local function firethorns(inst, data, ischilly)
	if not data then return end
    local attacker, weapon = data.attacker, data.weapon

    if attacker and attacker.components.health and not attacker.components.health:IsDead() and data.stimuli ~= "soul"
        and (not weapon or ((not weapon.components.weapon or not weapon.components.weapon.projectile) and not weapon.components.projectile)) and not attacker:HasTag("catapult") then
        local x, y, z = attacker.Transform:GetWorldPosition()
        local projectile = SpawnPrefab("um_fire_projectile")
        projectile.Transform:SetPosition(x, y, z)
        projectile.damager = inst
		if ischilly == true then
			projectile.chilly = true
		else

		end
        projectile.dont_hit_tags = JoinArrays(projectile.dont_hit_tags, {"player", "companion", "abigail"})
        projectile.speed = 0
		projectile.damage = 0.025
    end
end

local function OnAttackedNext(inst, data)
    inst._cdtask = inst:DoTaskInTime(.3, OnCooldown)
    --[[if not inst._cdtask and data and not data.redirected then
        inst._cdtask = inst:DoTaskInTime(.3, OnCooldown)

        SpawnPrefab("cookiespikes"):SetFXOwner(owner)

        if owner.SoundEmitter then
            owner.SoundEmitter:PlaySound("dontstarve/common/together/armor/cactus")
        end
    end--]]
    local number = 10
    --print("OnAttacked")

    if inst:HasDebuff("briar_hound_thorns_buff") then
        number = number + 5
    elseif inst:HasDebuff("briar_hound_thorns_plus_buff") then
        number = number + 5
    elseif inst:HasDebuff("briar_hound_thorns_d_buff") then
        number = number + 10
    elseif inst:HasDebuff("briar_hound_thorns_dplus_buff") then
        number = number + 10
    end

    local leader = nil
	if inst.components.follower then
		if inst.components.follower.leader then
			if inst.components.follower then
				leader = inst.components.follower.leader
			end
		end
	end

    SpawnPrefab("mutated_hedgehound_thorns_fx"):SetFXOwner(inst)

    if inst.SoundEmitter ~= nil then
        inst.SoundEmitter:PlaySound("turnoftides/common/together/moon_glass/mine")
        --inst.SoundEmitter:PlaySound("dontstarve/common/together/armor/cactus")
    end
    if (inst:HasDebuff("wargs_bellow_buff") or inst:HasDebuff("wargs_bellow_buff_plus")) then
        firethorns(inst, data, true)
    end

    if leader ~= nil and leader.components.skilltreeupdater and leader.components.skilltreeupdater:IsActivated("leader_3") then
        if data.original_damage and data.attacker and data.attacker.components.combat and not (data.attacker.components.health and data.attacker.components.health:IsDead())
            and (not data.weapon or ((not data.weapon.components.weapon or not data.weapon.components.weapon.projectile) and not data.weapon.components.projectile)) and
            not data.redirected and not data.attacker:HasAnyTag("thorny", "companion", "abigail") and data.attacker.components.combat:CanBeAttacked() then
            local damage = (data.original_damage * 0.10) + number
            --print("OG dmaage", data.original_damage)
            data.attacker.components.combat:GetAttacked(inst, damage)
        end
    else
        if data.attacker.components.combat then
            data.attacker.components.combat:GetAttacked(inst, number)
        end
    end
end

local function OnHitOtherThronNext(inst, data)
    inst._hitcount = 0
    inst._cdtask = inst:DoTaskInTime(.3, OnCooldown)
    local number = 10
    --print("OnHitOther")

    if inst:HasDebuff("briar_hound_thorns_buff") then
        number = number + 10
    elseif inst:HasDebuff("briar_hound_thorns_plus_buff") then
        number = number + 10
    elseif inst:HasDebuff("briar_hound_thorns_d_buff") then
        number = number + 20
    elseif inst:HasDebuff("briar_hound_thorns_dplus_buff") then
        number = number + 20
    end

    local leader = nil
	if inst.components.follower then
		if inst.components.follower.leader then
			if inst.components.follower then
				leader = inst.components.follower.leader
			end
		end
	end

    SpawnPrefab("fiberglass_thorns_fx"):SetFXOwner(inst)

    if inst.SoundEmitter ~= nil then
        inst.SoundEmitter:PlaySound("turnoftides/common/together/moon_glass/mine")
        --inst.SoundEmitter:PlaySound("dontstarve/common/together/armor/cactus")
    end
end

local function OnHitOtherThron(inst, data)
    inst._hitcount = inst._hitcount + 1
    if inst._cdtask == nil and data ~= nil and not data.redirected and inst._hitcount >= 4 then
        OnHitOtherThronNext(inst, data)
    end



end

local function OnAttacked(inst, data)
    if inst._cdtask == nil and data ~= nil and not data.redirected then
        OnAttackedNext(inst, data)
    end
end

local function fnlunarhedge()
    local inst = fncommon("hound", "hound_fiberglass_ocean", nil, nil, nil, {"hedge"}, {amphibious = true})

    inst.death_shatter = true

    if not TheWorld.ismastersim then
        return inst
    end

	--inst.scrapbook_deps = hedge_scrapbook_deps

	inst.sounds = sounds_hedge
    inst._hitcount = 0

    MakeMediumFreezableCharacter(inst, "hound_body")
    MakeMediumBurnableCharacter(inst, "hound_body")
    inst.components.burnable:SetBurnTime(8 * TUNING.PLANTMOB_BURNTIME_MULT)
    inst.components.health.fire_damage_scale = TUNING.PLANTMOB_FIRE_DAMAGE_SCALE

    inst.components.health:SetMaxHealth(250)

    inst.components.combat:SetDefaultDamage(20)
    inst.components.combat:SetAttackPeriod(2)

    inst.components.lootdropper:SetChanceLootTable("mutated_hedge_hound")

    inst:ListenForEvent("death", OnMutatedHedgeKilled)
    inst:ListenForEvent("attacked", OnAttacked)
    inst:ListenForEvent("onhitother", OnHitOtherThron)

	inst.sg.mem.burn_on_electrocute = true
    inst.sg.mem.nocorpse = true

    return inst
end

if TUNING.UM_ENABLED then
    return Prefab("mutated_magmahound", fnmutatedmagma, assets, prefabs),
           Prefab("mutated_hedgehound", fnlunarhedge, assets, prefabs),
           Prefab("mutated_hedgehound_thorns_fx", fn_thorns, assets)
else
    return Prefab("mutated_hedgehound", fnlunarhedge, assets, prefabs),
           Prefab("mutated_hedgehound_thorns_fx", fn_thorns, assets)
end