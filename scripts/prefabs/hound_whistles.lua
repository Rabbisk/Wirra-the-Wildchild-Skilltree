
local assets =
{
    Asset( "SOUNDPACKAGE", "sound/bone_thread.fev"),  --Custom sound files.
	Asset( "SOUND", "sound/bone_thread.fsb"),

    Asset("ANIM", "anim/whistles.zip"),

    Asset("ANIM", "anim/nitre.zip"),


    Asset( "IMAGE", "images/inventoryimages/wirra_whistles.tex"),
	Asset( "ATLAS", "images/inventoryimages/wirra_whistles.xml"),
}

--------------------------------



local function RemoveSanity(leader, amount)
    if leader.components.skilltreeupdater:IsActivated("whistle_3") and amount < -5 then
        leader.components.sanity:DoDelta(amount + 20)
    elseif leader.components.skilltreeupdater:IsActivated("whistle_3") and amount == -5 then
        leader.components.sanity:DoDelta(-2.5)
    else
        leader.components.sanity:DoDelta(amount)
    end
end

local function SkilltreeAddSanityPlayers(leader, player, amount)
    if leader.components.skilltreeupdater:IsActivated("whistle_1") then
        if player:HasTag("player") and player ~= leader then
            player.components.sanity:DoDelta(amount)
        end
    end
end

local function RemoveHP(leader, amount, maxhploss, maxhpamount)
    --local LeaderCurrentHealthPersent = leader.components.health.currenthealth/75
    --leader.components.health:SetPercent(LeaderCurrentHealthPersent - 0.1)
    if maxhploss == true and leader.components.skilltreeupdater:IsActivated("whistle_3") then
        leader.components.health:DeltaPenalty(maxhpamount / 2)
    elseif maxhploss == true then
        leader.components.health:DeltaPenalty(maxhpamount)
    end

    if leader.components.skilltreeupdater:IsActivated("whistle_3") and (amount >= -5 and amount < 0)then
        leader.components.health:DoDelta(amount + 1)
    elseif amount < -5 and leader.components.skilltreeupdater:IsActivated("whistle_3") then
        leader.components.health:DoDelta(amount / 2)
    else
        leader.components.health:DoDelta(amount)
    end



end

local function RemoveHunger(leader, amount)
    if leader.components.skilltreeupdater:IsActivated("whistle_3") then
        leader.components.hunger:DoDelta(amount / 2)
    else
        leader.components.hunger:DoDelta(amount)
    end
end

--[[

local function UpdateHealing(follower, Healing, doer)
    local HealthGain = Healing * HealthMult(follower)
    local divider = HealthMult(follower)

    local currentHP = follower.components.health.currenthealth
    local maxHP = follower.components.health.maxhealth


    if (currentHP + HealthGain) > maxHP then
        if doer.components.skilltreeupdater:IsActivated("whistle_6") then
            --print(Healing, 50, currentHP, maxHP, divider)
            return Healing + 50 + ((currentHP) - maxHP) / divider
        else
            --print(Healing, 50, currentHP, maxHP, divider)
            return Healing + 25 + ((currentHP) - maxHP) / divider
        end
    else
        if doer.components.skilltreeupdater:IsActivated("whistle_6") then
            return 50
        else
            return 25
        end
    end
end--]]



local function AddHp(follower, Healing, leader)

    local currenthealth = follower.components.health.currenthealth
    local maxhealth = follower.components.health.maxhealth
    local outcome = currenthealth/maxhealth

    if outcome < 0.55 then
        RemoveHP(leader, -TUNING.HOUNDS_RESPITE_HEALTH_DRAIN, false, 0)


        SkilltreeAddSanityPlayers(leader, follower, TUNING.HOUNDS_RESPITE_HEALTH_DRAIN)
        RemoveSanity(leader, 6)
        local healthgain = follower.components.health.maxhealth*Healing
        --print("healthgain:", healthgain, " follower.components.health.maxhealth/Healing:", follower.components.health.maxhealth, Healing)
        follower.components.health:DoDelta(healthgain)
    end
end

local function AddIceShield(inst, tier)
    if inst:HasTag("player") then
        tier = tier / 4
    elseif inst:HasTag("Warg") then
        tier = tier * 6
    elseif inst:HasTag("foreverfriend") then
        tier = tier * 4
    elseif inst:HasTag("FireHound") or inst:HasTag("MagmaHound") then
        tier = 0
    else
        tier = tier * 4
    end

	if inst:HasDebuff("hound_glacial_buff_wirra") then
		local iceShield = SpawnPrefab("um_ice_shield")
		iceShield:Init(inst, "hound_body", tier)
	else
		--print("bozo didn't add ice iceShield")
	end
end




--------------------------------

local HOUNDS_FURY_FUEL_COST = TUNING.HOUND_WHISTLE_USES

local function ConsumeDurability(inst, musician)
    if inst.components.rechargeable then
        if not inst.components.rechargeable:IsCharged() then --and not inst.components.fueled:IsEmpty()
            return
        end
    end
    local cd = 0


    if inst.prefab == "hounds_fury" or inst.prefab == "hounds_spite" then
        cd = TUNING.HOUND_WHISTLE_TIME_SMALL
    elseif inst.prefab == "glacial_howl" then
        cd = TUNING.HOUND_WHISTLE_TIME_TINY
    elseif inst.prefab == "wargs_bellow" or inst.prefab == "hounds_vengeance" then
        cd = TUNING.HOUND_WHISTLE_TIME_MEDIUM
    end
    if musician.components.skilltreeupdater:IsActivated("whistle_5") and inst.prefab ~= "glacial_howl" and inst.prefab ~= "hounds_love" then
        cd = cd + 60
    end

    if inst.components.rechargeable then
        if musician.components.skilltreeupdater:IsActivated("whistle_2") then
            inst.components.rechargeable:Discharge(cd)
        else
            inst.components.rechargeable:Discharge(cd * 2)
        end
    end

    if inst.components.finiteuses and musician.components.skilltreeupdater:IsActivated("whistle_4") and inst.prefab ~= "hounds_love" then
        inst.components.finiteuses:Use(TUNING.HOUND_WHISTLE_USES_PLUS)
    elseif inst.components.finiteuses and inst.prefab ~= "hounds_love" then
        inst.components.finiteuses:Use(TUNING.HOUND_WHISTLE_USES)
    end
end

local function MutatedHounds(leader, follower)
    if leader.components.skilltreeupdater:IsActivated("allegiance_lunar_wirra_1") or leader.components.skilltreeupdater:IsActivated("allegiance_lunar_wirra_2") and follower:HasTag("moonbeast") then
        return true
    elseif follower:HasTag("moonbeast") then
        return false
    else
        return true
    end
end

local function HasLeader(leader, follower)
    local HoundLeader = follower.components.follower.leader
    if HoundLeader == nil then
        return true
    elseif (HoundLeader.prefab == "wildchild") and HoundLeader ~= leader then
        return false
    elseif HoundLeader.prefab == "wildchild" and HoundLeader == leader then
        return true
    elseif not HoundLeader:HasTag("player") then
        follower.components.follower:SetLeader(nil)
        return true
    end
end

local function AddForeverFriend(musician, amount, instrument, order, doit)
    local doitit = doit
    local doititit = true
    local list = {"glacialhound","magmahound","sporehound","lightninghound","icehound","firehound","hound","hedgehound"}
    local count = 0
    local percent = instrument.components.finiteuses:GetPercent()
    local fuellost = TUNING.HOUND_WHISTLE_USES
    if musician.components.skilltreeupdater:IsActivated("whistle_6") then
        fuellost = fuellost/2
    end
    if musician.components.skilltreeupdater:IsActivated("whistle_4") then
        fuellost = fuellost/2
    end


    for v, _ in pairs(musician.components.leader.followers) do
        --print("does list: ",list[order], " equal v.prefab: ", v.prefab)
        --print(percent)
        if v.prefab == list[order] and doitit == true and not v:HasTag("foreverfriend") and percent > 0 then
            count = count + 1
            if count >= amount then
                doitit = false
            end
            count = count + 1
            v:AddTag("foreverfriend")
            instrument.components.finiteuses:Use(fuellost)
            percent = instrument.components.finiteuses:GetPercent()
            doititit = false
            if v:HasTag("NormalHound") then
                RemoveHP(musician, -12.5, true, 0.125)
            else
                RemoveHP(musician, -25, true, 0.25)
            end

        end
    end
    if doititit == true and order <= 8 then
        AddForeverFriend(musician, amount, instrument, order+1, doit)
    elseif doititit == false then
        ConsumeDurability(instrument, musician)
    end
end

local function TryAddFollower(leader, follower, instrument)
    if follower:HasDebuff("add_follower") then
        return
    end
    --local ishound = follower:HasTag("hound")
    --local iswarg = not ishound and follower:HasTag("warg")
    local WhistleAddLoyaltyTime = TUNING.HOUND_WHISTLE_LOVE_FOLLOWER_TIME
    local amount = 1

    if leader.components.skilltreeupdater:IsActivated("whistle_5") then
        WhistleAddLoyaltyTime = WhistleAddLoyaltyTime * 2
    end

    if leader.components.skilltreeupdater:IsActivated("whistle_6") then
        amount = 2
    end


    local x, y, z = leader.Transform:GetWorldPosition()
	local allies = TheSim:FindEntities(x, y, z, TUNING.HOUNDWHISTLE_RANGE, { "_combat", "_health", "hound" }, { "INLIMBO", "player" })
    for i, e in pairs(allies) do
        local ishound = e:HasTag("hound")
        local iswarg = not ishound and e:HasTag("warg")
        if (ishound or iswarg) and e.sg ~= nil and not e.sg:HasStateTag("statue") then

            if leader.components.leader ~= nil and e.components.follower ~= nil and HasLeader(leader, e) and MutatedHounds(leader, e) then

                if e.components.follower:GetLeader() ~= leader then
                    RemoveHunger(leader, -15 )
                    SkilltreeAddSanityPlayers(leader, follower, 2.5)
                    leader.components.leader:AddFollower(e)
                else
                    if HasLeader(leader, e) then
                        RemoveHunger(leader, -10)
                        SkilltreeAddSanityPlayers(leader, follower, 2.5)
                    end

                end

                e.components.follower:AddLoyaltyTime(WhistleAddLoyaltyTime)

                if e.components.combat ~= nil and e.components.combat:TargetIs(leader) then
                    e.components.combat:SetTarget(nil)
                end
            end
            e.components.debuffable:AddDebuff("add_follower", "add_follower")
            e:DoTaskInTime((iswarg and .1 or .5) * math.random(), e.PushEvent, "heardwhistle", { musician = leader })
        end
    end

    --[[if instrument.components.rechargeable:IsCharged() then
        AddForeverFriend(leader, amount, instrument, 1, true)
    end]]

end

local function HearHoundWhistle(inst, musician, instrument)
    if musician.components.leader ~= nil and
        (inst:HasTag("hound") or inst:HasTag("warg")) and
        not (inst.sg ~= nil and inst.sg:HasStateTag("statue")) then
        if inst.components.combat ~= nil and inst.components.combat:HasTarget() then
            inst.components.combat:GiveUp()
        end
        TryAddFollower(musician, inst, instrument)
    end
end

local function TryAddFury(follower, leader)
    --inst.components.finiteuses:Use(1)
    --inst.components.rechargeable:Discharge(TUNING.HOUND_WHISTLE_TIME_SMALL*2)
    SkilltreeAddSanityPlayers(leader, follower, 15)
    local ishound = follower:HasTag("hound")
    local iswarg = not ishound and follower:HasTag("warg")
    if ishound or iswarg then
        if leader.components.skilltreeupdater then
            if follower:HasTag("wildchild") and follower == leader then
                RemoveSanity(leader, -30)
                RemoveHP(leader,-20, false, 0)
                leader.SoundEmitter:PlaySound("wildchild/sound/hurt")
            end
            if not follower:HasTag("player") and not leader.components.skilltreeupdater:IsActivated("whistle_5") and not leader.components.skilltreeupdater:IsActivated("whistle_6") then
                follower.components.debuffable:AddDebuff("hounds_fury_buff", "hounds_fury_buff")
                leader.components.debuffable:AddDebuff("hounds_fury_buff", "hounds_fury_buff")
                leader.components.talker:Say("Get them!")


            elseif not follower:HasTag("player") and leader.components.skilltreeupdater:IsActivated("whistle_5") and not leader.components.skilltreeupdater:IsActivated("whistle_6") then
                follower.components.debuffable:AddDebuff("hounds_fury_plus_buff", "hounds_fury_plus_buff")
                leader.components.debuffable:AddDebuff("hounds_fury_plus_buff", "hounds_fury_plus_buff")
                leader.components.talker:Say("Get them!")


            elseif not follower:HasTag("player") and not leader.components.skilltreeupdater:IsActivated("whistle_5") and leader.components.skilltreeupdater:IsActivated("whistle_6") then
                follower.components.debuffable:AddDebuff("hounds_fury_d_buff", "hounds_fury_d_buff")
                leader.components.debuffable:AddDebuff("hounds_fury_d_buff", "hounds_fury_d_buff")
                leader.components.talker:Say("Get them!")


            elseif not follower:HasTag("player") and leader.components.skilltreeupdater:IsActivated("whistle_5") and leader.components.skilltreeupdater:IsActivated("whistle_6") then
                follower.components.debuffable:AddDebuff("hounds_fury_dplus_buff", "hounds_fury_dplus_buff")
                leader.components.debuffable:AddDebuff("hounds_fury_dplus_buff", "hounds_fury_dplus_buff")
                leader.components.talker:Say("Get them!")


            else
                leader.components.talker:Say("I guess that won't work.")
            end
        end
    end
    leader.SoundEmitter:PlaySound("bone_thread/set_sfx/hounds_fury_buff")
    follower:DoTaskInTime((iswarg and .1 or .5) * math.random(), follower.PushEvent, "heardwhistle", { musician = leader })
end

local function ForceWildchildFollowerStopFollowing(follower)
	if follower == nil then
		return
	end

	-- Vanilla StopFollowing intentionally ignores never-expiring followers.
	follower.neverexpire = nil
	follower:StopFollowing()
end

local function Wargs_Disregard(follower, leader)
    local ishound = follower:HasTag("hound")
    local iswarg = not ishound and follower:HasTag("warg")
    local switch = math.random(0,1)
    if switch > 0.5 then
        switch = 0
    else
        switch = 1
    end

    SkilltreeAddSanityPlayers(leader, follower, 2.5)

    if follower:HasTag("wildchild") and follower == leader then
        RemoveSanity(leader, -5)
    end

    if leader.components.leader ~= nil and (follower:HasTag("hound") or follower:HasTag("warg")) and not (follower.sg ~= nil and follower.sg:HasStateTag("statue")) then
		local loller = follower ~= nil and follower.components ~= nil and follower.components.follower or nil
        ForceWildchildFollowerStopFollowing(loller)
        leader.components.talker:Say("Be safe family...")
        if follower:HasTag("ForeverFriend") and not follower:HasTag("ForeverFriend_Auto") then
            if follower.prefab == "glacialhound" then
                leader.components.inventory:GiveItem(SpawnPrefab("houndplushglacial"))

            elseif follower.prefab == "lightninghound" then
                leader.components.inventory:GiveItem(SpawnPrefab("houndplushlightning"))

            elseif follower.prefab == "magmahound" then
                leader.components.inventory:GiveItem(SpawnPrefab("houndplushmagma"))

            elseif follower.prefab == "mutated_magmahound" then
                leader.components.inventory:GiveItem(SpawnPrefab("houndplushmutated_magma"))

            elseif follower.prefab == "sporehound" then
                leader.components.inventory:GiveItem(SpawnPrefab("houndplushspore"))

            elseif follower.prefab == "firehound" then
                leader.components.inventory:GiveItem(SpawnPrefab("houndplushfire"))

            elseif follower.prefab == "icehound" then
                leader.components.inventory:GiveItem(SpawnPrefab("houndplushice"))

            elseif follower.prefab == "hedgehound" then
                leader.components.inventory:GiveItem(SpawnPrefab("houndplushhedge"))

            elseif follower.prefab == "mutated_hedgehound" then
                leader.components.inventory:GiveItem(SpawnPrefab("houndplushmutated_hedge"))

            elseif follower.prefab == "mutatedhound" then
                leader.components.inventory:GiveItem(SpawnPrefab("houndplushmutated"))

            else
                leader.components.inventory:GiveItem(SpawnPrefab("houndplush"))
            end
        end
        follower:DoTaskInTime((iswarg and .1 or .5) * math.random(), follower.PushEvent, "heardwhistle", { musician = leader })
    end
end

local function Wargs_Bellow(follower, leader)
    local ishound = follower:HasTag("hound")
    local iswarg = not ishound and follower:HasTag("warg")



    if ishound or iswarg then
        if leader.components.skilltreeupdater then
            if follower:HasTag("wildchild") and follower == leader then
                RemoveSanity(leader, -25)
                RemoveHP(leader, -20, false, 0)
                leader.SoundEmitter:PlaySound("wildchild/sound/hurt")
                leader.components.debuffable:AddDebuff("wargs_bellow_buff", "wargs_bellow_buff")
            end

            if not follower:HasTag("player") and not leader.components.skilltreeupdater:IsActivated("whistle_5") and not leader.components.skilltreeupdater:IsActivated("whistle_6") then
                follower.components.debuffable:AddDebuff("wargs_bellow_buff", "wargs_bellow_buff")
                leader.components.debuffable:AddDebuff("wargs_bellow_buff", "wargs_bellow_buff")
                leader.components.talker:Say("Euuuhhg... Burn them!")


            elseif not follower:HasTag("player") and leader.components.skilltreeupdater:IsActivated("whistle_5") and not leader.components.skilltreeupdater:IsActivated("whistle_6") then
                follower.components.debuffable:AddDebuff("wargs_bellow_buff_plus", "wargs_bellow_buff_plus")
                leader.components.debuffable:AddDebuff("wargs_bellow_buff_plus", "wargs_bellow_buff_plus")
                leader.components.talker:Say("Burn them!")

            elseif not follower:HasTag("player") and not leader.components.skilltreeupdater:IsActivated("whistle_5") and leader.components.skilltreeupdater:IsActivated("whistle_6") then
                follower.components.debuffable:AddDebuff("wargs_bellow_d_buff", "wargs_bellow_d_buff")
                leader.components.debuffable:AddDebuff("wargs_bellow_d_buff", "wargs_bellow_d_buff")
                leader.components.talker:Say("Euuuhhg... Burn them!")


            elseif not follower:HasTag("player") and leader.components.skilltreeupdater:IsActivated("whistle_5") and leader.components.skilltreeupdater:IsActivated("whistle_6") then
                follower.components.debuffable:AddDebuff("wargs_bellow_buff_dplus", "wargs_bellow_buff_dplus")
                leader.components.debuffable:AddDebuff("wargs_bellow_buff_dplus", "wargs_bellow_buff_dplus")
                leader.components.talker:Say("Burn them!")

            else
                leader.components.talker:Say("I guess that won't work.")
            end

        else
            leader.components.talker:Say("Euuuhhg... That won't work...")
        end
    end
    leader.SoundEmitter:PlaySound("bone_thread/set_sfx/hounds_fury_buff")

    follower:DoTaskInTime((iswarg and .1 or .5) * math.random(), follower.PushEvent, "heardwhistle", { musician = leader })
end

local function TryAddSpite(follower, leader)
    local ishound = follower:HasTag("hound")
    local iswarg = not ishound and follower:HasTag("warg")
    if follower:HasTag("wildchild") and follower == leader then
        RemoveHP(leader, -25, false, 0)
        leader.SoundEmitter:PlaySound("wildchild/sound/hurt")
    end
    SkilltreeAddSanityPlayers(leader, follower, 15)
    if ishound or iswarg then
        if leader.components.skilltreeupdater then

            if not follower:HasTag("player") and not leader.components.skilltreeupdater:IsActivated("whistle_5") and not leader.components.skilltreeupdater:IsActivated("whistle_6") then
                follower.components.debuffable:AddDebuff("briar_hound_thorns_buff", "briar_hound_thorns_buff")
                leader.components.debuffable:AddDebuff("briar_hound_thorns_buff", "briar_hound_thorns_buff")
                leader.components.talker:Say("Make them pay!")
                leader:RemoveDebuff("briar_hound_thorns_buff")

            elseif not follower:HasTag("player") and leader.components.skilltreeupdater:IsActivated("whistle_5") and not leader.components.skilltreeupdater:IsActivated("whistle_6") then
                follower.components.debuffable:AddDebuff("briar_hound_thorns_plus_buff", "briar_hound_thorns_plus_buff")
                leader.components.debuffable:AddDebuff("briar_hound_thorns_plus_buff", "briar_hound_thorns_plus_buff")
                leader.components.talker:Say("Make them pay!")
                leader:RemoveDebuff("briar_hound_thorns_plus_buff")

            elseif not follower:HasTag("player") and not leader.components.skilltreeupdater:IsActivated("whistle_5") and leader.components.skilltreeupdater:IsActivated("whistle_6") then
                follower.components.debuffable:AddDebuff("briar_hound_thorns_d_buff", "briar_hound_thorns_d_buff")
                leader.components.debuffable:AddDebuff("briar_hound_thorns_d_buff", "briar_hound_thorns_d_buff")
                leader.components.talker:Say("Make them pay!")
                leader:RemoveDebuff("briar_hound_thorns_d_buff")

            elseif not follower:HasTag("player") and leader.components.skilltreeupdater:IsActivated("whistle_5") and leader.components.skilltreeupdater:IsActivated("whistle_6") then
                follower.components.debuffable:AddDebuff("briar_hound_thorns_dplus_buff", "briar_hound_thorns_dplus_buff")
                leader.components.debuffable:AddDebuff("briar_hound_thorns_dplus_buff", "briar_hound_thorns_dplus_buff")
                leader.components.talker:Say("Make them pay!")
                leader:RemoveDebuff("briar_hound_thorns_dplus_buff")

            else
                leader.components.talker:Say("I guess that won't work.")
            end

        else
            leader.components.talker:Say("Euuuhhg... That won't work...")
        end
    end

    follower:DoTaskInTime((iswarg and .1 or .5) * math.random(), follower.PushEvent, "heardwhistle", { musician = leader })
end

local function TryAddGlacial(follower, leader)
    local ishound = follower:HasTag("hound")
    local iswarg = not ishound and follower:HasTag("warg")
    local tier = 0
    local icebuff = 0
    if leader.components.skilltreeupdater:IsActivated("body_of_ice") then
        icebuff = 0.1
    end
    SkilltreeAddSanityPlayers(leader, follower, 20)

    if ishound or iswarg then
        if follower:HasTag("wildchild") and follower == leader then
            RemoveHP(leader, -15, false, 0)
            RemoveSanity(leader, -30)
            leader.SoundEmitter:PlaySound("wildchild/sound/hurt")
        end
        if leader.components.skilltreeupdater then
            if not leader.components.skilltreeupdater:IsActivated("whistle_6") then
                follower.components.debuffable:AddDebuff("hound_glacial_buff_wirra", "hound_glacial_buff_wirra")
                leader.components.talker:Say("*Whimper* My lips hurt!")
                tier = 0.1 + icebuff


            elseif leader.components.skilltreeupdater:IsActivated("whistle_6") then
                follower.components.debuffable:AddDebuff("hound_glacial_buff_wirra", "hound_glacial_buff_wirra")
                leader.components.talker:Say("*Whimper* My lips hurt!")
                tier = 0.25 + icebuff

            else
                leader.components.talker:Say("*Whimper...* That was pointless")
            end
        end
    end

    if leader:HasDebuff("hound_glacial_buff_wirra") then
        leader:RemoveDebuff("hound_glacial_buff_wirra")
    end


    AddIceShield(follower, tier)

    follower:DoTaskInTime((iswarg and .1 or .5) * math.random(), follower.PushEvent, "heardwhistle", { musician = leader })
end

local function TryAddHealth(follower, leader)
    local ishound = follower:HasTag("hound")  and not follower:HasTag("player")
    local iswarg = not ishound and follower:HasTag("warg") and not follower:HasTag("player")
    local Healing = 0.25

    if leader.components.skilltreeupdater:IsActivated("whistle_6") then
        Healing = 0.5
    end

    if (follower:HasTag("hound") or follower:HasTag("warg")) and not follower:HasTag("player") and leader:HasTag("wildchild") then
        AddHp(follower, Healing, leader)

        --print("worked")

        if not follower:HasTag("companion") then
            follower:AddTag("companion")
            follower:AddTag("fakecompanion")
        end
    end
end

local function TryAddRevenge(follower, leader)
    local ishound = follower:HasTag("hound")
    local iswarg = not ishound and follower:HasTag("warg")
    if follower:HasTag("wildchild") and follower == leader then
        RemoveHP(leader, -15, false, 0)
        leader.SoundEmitter:PlaySound("wildchild/sound/hurt")
    end
    if ishound or iswarg then
        if leader.components.skilltreeupdater then
            if leader.components.skilltreeupdater:IsActivated("allegiance_lunar_wirra_1") and not leader.components.skilltreeupdater:IsActivated("whistle_5") and not leader.components.skilltreeupdater:IsActivated("whistle_6") then
                follower.components.debuffable:AddDebuff("shadow_vengeance_wirra", "shadow_vengeance_wirra")
                leader.components.talker:Say("The shadows will play!")

            elseif  leader.components.skilltreeupdater:IsActivated("allegiance_lunar_wirra_1") and leader.components.skilltreeupdater:IsActivated("whistle_5") and not leader.components.skilltreeupdater:IsActivated("whistle_6") then
                follower.components.debuffable:AddDebuff("shadow_vengeance_plus_wirra", "shadow_vengeance_plus_wirra")
                leader.components.talker:Say("The shadows will play!")

            elseif leader.components.skilltreeupdater:IsActivated("allegiance_lunar_wirra_1") and not leader.components.skilltreeupdater:IsActivated("whistle_5") and leader.components.skilltreeupdater:IsActivated("whistle_6") then
                follower.components.debuffable:AddDebuff("shadow_vengeance_d_wirra", "shadow_vengeance_d_wirra")
                leader.components.talker:Say("The shadows will play!")

            elseif leader.components.skilltreeupdater:IsActivated("allegiance_lunar_wirra_1") and leader.components.skilltreeupdater:IsActivated("whistle_5") and leader.components.skilltreeupdater:IsActivated("whistle_6") then
                follower.components.debuffable:AddDebuff("shadow_vengeance_dplus_wirra", "shadow_vengeance_dplus_wirra")
                leader.components.talker:Say("The shadows will play!")

            else
                leader.components.talker:Say("I guess that won't work.")
            end
        end
    end



    follower:DoTaskInTime((iswarg and .1 or .5) * math.random(), follower.PushEvent, "heardwhistle", { musician = leader })
end


----

local function Fixed(inst)
    if inst:HasTag("broken") then inst:RemoveTag("broken") end
end


--- DIVIDE

--FUELTYPE.WHISTLE = "WHISTLE"
local function fn_1()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst.AnimState:SetBank("nitre")
    inst.AnimState:SetBuild("nitre")
    inst.AnimState:PlayAnimation("idle")

    inst.pickupsound = "rock"

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    local edible = inst:AddComponent("edible")
    edible.foodtype = FOODTYPE.ELEMENTAL
    edible.hungervalue = 20

    inst:AddComponent("tradable")

    inst:AddComponent("stackable")
    inst.components.stackable.maxsize = TUNING.STACK_SIZE_LARGEITEM

    inst:AddComponent("fuel")
    inst.components.fuel.fuelvalue = TUNING.MED_LARGE_FUEL
    inst.components.fuel.fueltype = FUELTYPE.WHISTLE

    inst:AddComponent("inspectable")

    inst:AddComponent("inventoryitem")
    inst.components.inventoryitem:SetSinks(true)

    inst.components.inventoryitem.imagename = "hounds_vengeance"
	inst.components.inventoryitem.atlasname = "images/inventoryimages/wirra_whistles.xml"

    MakeHauntableLaunchAndSmash(inst)

    return inst
end

local function MakeWhistle(name, rechargeable, finiteuses, finiteusesAmount, OnPlayFunction, sound)
    local function fn()
        local inst = CreateEntity()

        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        inst.entity:AddNetwork()

        MakeInventoryPhysics(inst)

        if name == "hounds_respite" then
            inst:AddTag("flute")
        else
            inst:AddTag("whistle_addon")
        end

        --tool (from tool component) added to pristine state for optimization
        inst:AddTag("tool")

        inst.AnimState:SetBank("idle")
        inst.AnimState:SetBuild("whistles")
        inst.AnimState:PlayAnimation(name.."_idle")

        MakeInventoryFloatable(inst, "small", 0.025, {1.1, 0.7, 1.1})

        inst.entity:SetPristine()

        

        inst:AddComponent("inspectable")
        inst:AddComponent("instrument")
        inst.components.instrument:SetAssetOverrides("whistles", name, sound)
        inst.components.instrument:SetRange(TUNING.HOUNDWHISTLE_RANGE)
        inst.components.instrument:SetOnPlayedFn(ConsumeDurability)
        inst.components.instrument:SetOnHeardFn(OnPlayFunction)

        inst:AddComponent("tool")
        inst.components.tool:SetAction(ACTIONS.PLAY)

        if finiteuses == true then
            inst:AddComponent("finiteuses")
            inst.components.finiteuses:SetMaxUses(finiteusesAmount)--TUNING.HOUND_WHISTLE_USES_SMALL
            inst.components.finiteuses:SetUses(finiteusesAmount)--TUNING.HOUND_WHISTLE_USES_SMALL
            inst.components.finiteuses:SetOnFinished(inst.Remove)
        end

        inst:AddComponent("inventoryitem")
        if rechargeable == true then
            inst:AddComponent("rechargeable")
            inst:AddTag("rechargeable")
        end



        inst:AddTag("wardrobe_item")

        inst.components.inventoryitem.imagename = name
        inst.components.inventoryitem.atlasname = "images/inventoryimages/wirra_whistles.xml"


        MakeHauntableLaunch(inst)

        --inst:ListenForEvent("floater_startfloating", function(inst) inst.AnimState:PlayAnimation("float") end)
        --inst:ListenForEvent("floater_stopfloating", function(inst) inst.AnimState:PlayAnimation("idle") end)

        return inst
    end
    return Prefab("common/inventory/"..name, fn, assets)
end


-- FurryEsk Whistles are an interesting idea, the whole idea steamed from Wolfgangs whistle which buffed followers,
-- the goal was to add some interesting ways to buff hounds, while making the player have some upkeep
-- Hounds Love is just a direct upgrade to the hound whistles, it also looks cute and is a smileing hound!
-- Hounds Fury is based of a navy salios whistle called a boatswain
-- Hounds spite is supposed to look like a recorder 
-- Wargs bellow was my way of making it so hounds would leave me alone!
-- Glacial howl is supposed to be a ACME siren whistle
-- Hounds respite is an ocrina in the shape of a sleeping hound and wargs diregaurd and respite is supposed to give mandrakes a purpose
-- hounds vengeance is a late game item used to make hounds kill shadow creatures for you!
if TUNING.UM_ENABLED then
    return  MakeWhistle("hounds_love", false, false, 2, HearHoundWhistle, "bone_thread/set_sfx/whistle_addon"),
            MakeWhistle("hounds_fury", true, true, TUNING.HOUND_WHISTLE_USES_SMALL, TryAddFury, "bone_thread/set_sfx/whistle_addon"),
            MakeWhistle("hounds_spite", true, true, TUNING.HOUND_WHISTLE_USES_SMALL, TryAddSpite, "bone_thread/set_sfx/whistle_addon"),
            MakeWhistle("wargs_bellow", true, true, TUNING.HOUND_WHISTLE_USES_MEDIUM, Wargs_Bellow, "bone_thread/set_sfx/whistle_addon"),
            MakeWhistle("glacial_howl", true, true, TUNING.HOUND_WHISTLE_USES_MEDIUM, TryAddGlacial, "bone_thread/set_sfx/whistle_addon"),
            MakeWhistle("hounds_respite", false, false, nil, TryAddHealth, "bone_thread/set_sfx/hounds_respite"),
            MakeWhistle("hounds_vengeance", true, true, TUNING.HOUND_WHISTLE_USES_LARGE, TryAddRevenge, "bone_thread/set_sfx/whistle_addon"),
            MakeWhistle("wargs_disregard", false, false, nil, Wargs_Disregard, "bone_thread/set_sfx/whistle_addon")
else
    return  MakeWhistle("hounds_love", false, false, 2, HearHoundWhistle, "bone_thread/set_sfx/whistle_addon"),
            MakeWhistle("hounds_fury", true, true, TUNING.HOUND_WHISTLE_USES_SMALL, TryAddFury, "bone_thread/set_sfx/whistle_addon"),
            MakeWhistle("hounds_spite", true, true, TUNING.HOUND_WHISTLE_USES_SMALL, TryAddSpite, "bone_thread/set_sfx/whistle_addon"),
            MakeWhistle("hounds_respite", false, false, nil, TryAddHealth, "bone_thread/set_sfx/hounds_respite"),
            MakeWhistle("hounds_vengeance", true, true, TUNING.HOUND_WHISTLE_USES_LARGE, TryAddRevenge, "bone_thread/set_sfx/whistle_addon"),
            MakeWhistle("wargs_disregard", false, false, nil, Wargs_Disregard, "bone_thread/set_sfx/whistle_addon")
end
--MakeWhistle("wargs_disregard_old", false, false, nil, Wargs_Disregard, "bone_thread/set_sfx/whistle_addon")





