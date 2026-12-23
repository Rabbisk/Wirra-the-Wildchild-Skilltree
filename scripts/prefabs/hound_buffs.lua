-- FurryEsk, I still don't understand how buffs work tbh, and probably wont anytime soon lol
-- I felt this was the best way to edit hounds stats

local function OnExtended(inst, target)
if inst.decaytimer ~= nil then
  inst.decaytimer:Cancel()
end

if inst.extendedfn ~= nil then
  inst.extendedfn(inst, target)
end

inst.decaytimer =
    inst:DoTaskInTime(
    inst.duration,
    function()
      inst.components.debuff:Stop()
    end
  )
end

local function OnAttached(inst, target, followsymbol)
  if inst.attachfn ~= nil then
    inst.attachfn(inst, target, followsymbol)
  end

  OnExtended(inst, target)
end

local function OnDetached(inst, target)
  if inst.decaytimer ~= nil then
    inst.decaytimer:Cancel()
    inst.decaytimer = nil
  end

  if inst.detachfn ~= nil then
    inst.detachfn(inst, target)
  end

  inst:Remove()
end

local function OnTimerDone(inst, data)
    if data.name == "buffover" then
        inst.components.debuff:Stop()
    end
end

--[[
inst:AddComponent("debuff")
        inst.components.debuff:SetAttachedFn(OnAttached)
        inst.components.debuff:SetDetachedFn(OnDetached)
        inst.components.debuff:SetExtendedFn(OnExtended)
        inst.components.debuff.keepondespawn = true

        inst:AddComponent("timer")
        inst.components.timer:StartTimer("buffover", duration)
        

        inst:AddComponent("timer")
        inst.components.timer:StartTimer("buffover", duration)
        

        inst.components.timer:StopTimer("buffover")
        inst.components.timer:StartTimer("buffover", duration)

]]


local function hound_rally_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --[[Non-networked entity]]
  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  inst.duration = 8.5
  inst._stacks = 0

  inst.extendedfn = function(buff, target)
  inst._stacks = math.min(inst._stacks + 1, 5)

  -- print("FROSTBITE EXTENDED", inst._stacks)

    if target:IsValid() then
        if target.components.combat then
          local owner = target.components.follower.leader
          if owner and owner.prefab == "wildchild" and owner.components.skilltreeupdater:IsActivated("body_of_warg") then
            target.components.combat.externaldamagemultipliers:SetModifier(inst, 1.0 + (0.06 * inst._stacks))
          else
            target.components.combat.externaldamagemultipliers:SetModifier(inst, 1.0 + (0.05 * inst._stacks))
          end
        end
    end
  end

  inst.detachfn = function(buff, target)
  -- print("FROSTBITE DETACHED")

  if target:IsValid() then

      if target.components.combat then
      target.components.combat.externaldamagemultipliers:SetModifier(inst)
      end
  end
  end

  inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)--a
  inst.components.debuff:SetExtendedFn(OnExtended)

  return inst
end

local function bone_whip_weaken_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --[[Non-networked entity]]
  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  inst.duration = 6
  inst._stacks = 0

  inst.extendedfn = function(buff, target)
  inst._stacks = math.min(inst._stacks + 1, 5)

  -- print("FROSTBITE EXTENDED", inst._stacks)

  if target:IsValid() then
      if target.components.combat then
        target.components.combat.externaldamagemultipliers:SetModifier(inst, 1 - 0.02*inst._stacks)
      end

  end
  end

  inst.detachfn = function(buff, target)
  -- print("FROSTBITE DETACHED")

  if target:IsValid() then

      if target.components.combat then
      target.components.combat.externaldamagemultipliers:SetModifier(inst)
      end
  end
  end

  inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)--
  inst.components.debuff:SetExtendedFn(OnExtended)

  return inst
end

local function bone_whip_shread_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --[[Non-networked entity]]
  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  inst.duration = 6
  inst._stacks = 0

  inst.extendedfn = function(buff, target)
  inst._stacks = math.min(inst._stacks + 1, 5)

    -- print("FROSTBITE EXTENDED", inst._stacks)

    if target:IsValid() then
        if target.components.health then
          target.components.health.externalabsorbmodifiers:SetModifier(inst ,0-(0.03*inst._stacks))
          --print(target.components.health.externalabsorbmodifiers:Get())
        end
        if target.prefab == "klaus" then
          target.components.health.externalabsorbmodifiers:SetModifier(inst ,0.5-(0.2*inst._stacks))
        end

    end
  end

  inst.detachfn = function(buff, target)
    -- print("FROSTBITE DETACHED")

    if target:IsValid() then

        if target.components.health then
          target.components.health.externalabsorbmodifiers:SetModifier(inst)
        end
    end
  end

  inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)--
  inst.components.debuff:SetExtendedFn(OnExtended)

  return inst
end

local function hounds_fury_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  inst.duration = TUNING.HOUND_WHISTLE_TIME_SMALL * 10

  inst.extendedfn = function(buff, target)
    inst.components.timer:StopTimer("buffover")
    inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_SMALL)

    -- print("FROSTBITE EXTENDED", inst._stacks)

    if target:IsValid() then
        if target.components.combat and not target:HasTag("player") then
          local owner = target.components.follower.leader
          if owner and owner.prefab == "wildchild" and owner.components.skilltreeupdater:IsActivated("body_of_warg") then
            target.components.combat.externaldamagemultipliers:SetModifier(inst, 1.225)
          else
            target.components.combat.externaldamagemultipliers:SetModifier(inst, 1.125)
          end
        end
    end
  end

  inst.detachfn = function(buff, target)
  -- print("FROSTBITE DETACHED")

  if target:IsValid() then
      if target.components.combat and not target:HasTag("player") then --
        target.components.combat.externaldamagemultipliers:SetModifier(inst)
      end

      if target:HasTag("player") and target.prefab == "wildchild" then
        target.components.talker:Say("Their fury is gone.")
      end
    end
  end

    inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)
  inst.components.debuff:SetExtendedFn(OnExtended)

  inst:AddComponent("timer")
  inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_SMALL)
  inst:ListenForEvent("timerdone", OnTimerDone)
  

  return inst
end

local function hounds_fury_plus_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  inst.duration = TUNING.HOUND_WHISTLE_TIME_SMALL * 10

  inst.extendedfn = function(buff, target)
    inst.components.timer:StopTimer("buffover")
    inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_SMALL)

    -- print("FROSTBITE EXTENDED", inst._stacks)

    if target:IsValid() then
        if target.components.combat and not target:HasTag("player") then
          local owner = target.components.follower.leader
          if owner and owner.prefab == "wildchild" and owner.components.skilltreeupdater:IsActivated("body_of_warg") then
            target.components.combat.externaldamagemultipliers:SetModifier(inst, 1.225)
          else
            target.components.combat.externaldamagemultipliers:SetModifier(inst, 1.125)
          end
        end

    end
  end

  inst.detachfn = function(buff, target)
  -- print("FROSTBITE DETACHED")

  if target:IsValid() then
      if target.components.combat and not target:HasTag("player") then --
        target.components.combat.externaldamagemultipliers:SetModifier(inst)
      end

      if target:HasTag("player") and target.prefab == "wildchild" then
        target.components.talker:Say("Their fury is gone.")
      end
    end
  end

    inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)
  inst.components.debuff:SetExtendedFn(OnExtended)

  inst:AddComponent("timer")
  inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_SMALL)
  inst:ListenForEvent("timerdone", OnTimerDone)
  

  return inst
end

local function hounds_fury_D_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  inst.duration = TUNING.HOUND_WHISTLE_TIME_LARGE * 10

  inst.extendedfn = function(buff, target)
    inst.components.timer:StopTimer("buffover")
    inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_LARGE)

    -- print("FROSTBITE EXTENDED", inst._stacks)

    if target:IsValid() then
        if target.components.combat and not target:HasTag("player") then
          local owner = target.components.follower.leader
          if owner and owner.prefab == "wildchild" and owner.components.skilltreeupdater:IsActivated("body_of_warg") then
            target.components.combat.externaldamagemultipliers:SetModifier(inst, 1.35)
          else
            target.components.combat.externaldamagemultipliers:SetModifier(inst, 1.25)
          end
        end
    end
  end

  inst.detachfn = function(buff, target)
  -- print("FROSTBITE DETACHED")

  if target:IsValid() then
      if target.components.combat and not target:HasTag("player") then --
        target.components.combat.externaldamagemultipliers:SetModifier(inst)
      end

      if target:HasTag("player") and target.prefab == "wildchild" then
        target.components.talker:Say("Their fury is gone.")
      end
    end
  end

    inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)
  inst.components.debuff:SetExtendedFn(OnExtended)

  inst:AddComponent("timer")
  inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_LARGE)
  inst:ListenForEvent("timerdone", OnTimerDone)
  

  return inst
end

local function hounds_fury_Dplus_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  inst.duration = TUNING.HOUND_WHISTLE_TIME_LARGE * 10

  inst.extendedfn = function(buff, target)
    inst.components.timer:StopTimer("buffover")
    inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_LARGE)

    -- print("FROSTBITE EXTENDED", inst._stacks)

    if target:IsValid() then
        if target.components.combat and not target:HasTag("player") then
          local owner = target.components.follower.leader
          if owner and owner.prefab == "wildchild" and owner.components.skilltreeupdater:IsActivated("body_of_warg") then
            target.components.combat.externaldamagemultipliers:SetModifier(inst, 1.35)
          else
            target.components.combat.externaldamagemultipliers:SetModifier(inst, 1.25)
          end
        end
    end
  end

  inst.detachfn = function(buff, target)
  -- print("FROSTBITE DETACHED")

  if target:IsValid() then
      if target.components.combat and not target:HasTag("player") then --
        target.components.combat.externaldamagemultipliers:SetModifier(inst)
      end

      if target:HasTag("player") and target.prefab == "wildchild" then
        target.components.talker:Say("Their fury is gone.")
      end
    end
  end

    inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)
  inst.components.debuff:SetExtendedFn(OnExtended)

  inst:AddComponent("timer")
  inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_LARGE)
  inst:ListenForEvent("timerdone", OnTimerDone)
  

  return inst
end

local function wargs_disregard_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --[[Non-networked entity]]
  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  inst.duration = 1000



  inst.extendedfn = function(buff, target)
    if target:IsValid() then
        if target.components.combat and not target:HasTag("player") then
          target.components.combat.externaldamagemultipliers:SetModifier(inst, 0)
        end
    end
  end

  inst.detachfn = function(buff, target)
    if target:IsValid() then
        if target.components.combat and not target:HasTag("player") then
          target.components.combat.externaldamagemultipliers:SetModifier(inst)
        end
    end
  end

  inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)--
  inst.components.debuff:SetExtendedFn(OnExtended)

  return inst
end

local function wargs_disregard_D_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --Non-networked entity
  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  inst.duration = 1000

  inst.extendedfn = function(buff, target)

    if target:IsValid() and target.components.health then
      target.components.health.externalabsorbmodifiers:SetModifier(inst ,0.2)
      local owner = target.components.follower.leader
      if owner and owner.prefab == "wildchild" and owner.components.skilltreeupdater:IsActivated("body_of_warg") then
        target.components.health.externalabsorbmodifiers:SetModifier(inst ,0.3)
      else
        target.components.health.externalabsorbmodifiers:SetModifier(inst ,0.2)
      end
      target.components.combat.externaldamagemultipliers:SetModifier(inst, 0)
    end
  end

  inst.detachfn = function(buff, target)

    if target:IsValid() and target.components.health then
      target.components.health.externalabsorbmodifiers:RemoveModifier(inst)
      target.components.combat.externaldamagemultipliers:SetModifier(inst)
    end
  end

  inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)--
  inst.components.debuff:SetExtendedFn(OnExtended)

  return inst
end

--inst:RemoveEventCallback("onhitother", inst._hound_onhitother)
local function OnAttacked(inst)
  print("Are we getting attacked?")
  if inst.prefab ~= "mutated_hedgehound"then
    if inst:HasDebuff("briar_hound_thorns_buff") then
      SpawnPrefab("briarhound_buff_thorns_fx"):SetFXOwner(inst)
      if inst.SoundEmitter ~= nil then
        inst.SoundEmitter:PlaySound("dontstarve/creatures/slurtle/shatter")
      end
    elseif inst:HasDebuff("briar_hound_thorns_plus_buff") then
      SpawnPrefab("briarhound_buff_thorns_fx"):SetFXOwner(inst)
      if inst.SoundEmitter ~= nil then
        inst.SoundEmitter:PlaySound("dontstarve/creatures/slurtle/shatter")
      end
    elseif inst:HasDebuff("briar_hound_thorns_d_buff") then
      SpawnPrefab("briarhound_buff_thorns_d_fx"):SetFXOwner(inst)
      if inst.SoundEmitter ~= nil then
        inst.SoundEmitter:PlaySound("dontstarve/creatures/slurtle/shatter")
      end
    elseif inst:HasDebuff("briar_hound_thorns_dplus_buff") then
      SpawnPrefab("briarhound_buff_thorns_d_fx"):SetFXOwner(inst)
      if inst.SoundEmitter ~= nil then
        inst.SoundEmitter:PlaySound("dontstarve/creatures/slurtle/shatter")
      end
    end
  end
  if inst.prefab == "warg" then
    SpawnPrefab("briarhound_buff_thorns_fx"):SetFXOwner(inst)
    SpawnPrefab("briarhound_buff_thorns_fx"):SetFXOwner(inst)
    SpawnPrefab("briarhound_buff_thorns_fx"):SetFXOwner(inst)
  end

end


local function briar_hound_thorns_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --[[Non-networked entity]]
  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  
  inst.duration = TUNING.HOUND_WHISTLE_TIME_SMALL * 10



  inst.extendedfn = function(buff, target)
    inst.components.timer:StopTimer("buffover")
    inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_SMALL)
    target:ListenForEvent("attacked", OnAttacked)
  end

  inst.detachfn = function(buff, target)
    if target:HasTag("player") and target.prefab == "wildchild" then
        target.components.talker:Say("Their spite is gone.")
    end
    target:RemoveEventCallback("attacked", OnAttacked)
  end

    inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)
  inst.components.debuff:SetExtendedFn(OnExtended)

  inst:AddComponent("timer")
  inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_SMALL)
  inst:ListenForEvent("timerdone", OnTimerDone)
  

  return inst
end

local function briar_hound_thorns_plus_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --Non-networked entity
  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")


  inst.duration = TUNING.HOUND_WHISTLE_TIME_LARGE * 10



  inst.extendedfn = function(buff, target)
    inst.components.timer:StopTimer("buffover")
    inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_LARGE)
    target:ListenForEvent("attacked", OnAttacked)
  end

  inst.detachfn = function(buff, target)
    if target:HasTag("player") and target.prefab == "wildchild" then
        target.components.talker:Say("Their spite is gone.")
    end
    target:RemoveEventCallback("attacked", OnAttacked)
  end

    inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)
  inst.components.debuff:SetExtendedFn(OnExtended)

  inst:AddComponent("timer")
  inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_LARGE)
  inst:ListenForEvent("timerdone", OnTimerDone)
  

  return inst
end

local function briar_hound_thorns_D_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --[[Non-networked entity]]
  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  
  inst.duration = TUNING.HOUND_WHISTLE_TIME_SMALL * 10



  inst.extendedfn = function(buff, target)
    inst.components.timer:StopTimer("buffover")
    inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_SMALL)
    target:ListenForEvent("attacked", OnAttacked)
  end

  inst.detachfn = function(buff, target)
    if target:HasTag("player") and target.prefab == "wildchild" then
        target.components.talker:Say("Their spite is gone.")
    end
    target:RemoveEventCallback("attacked", OnAttacked)
  end

    inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)
  inst.components.debuff:SetExtendedFn(OnExtended)

  inst:AddComponent("timer")
  inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_SMALL)
  inst:ListenForEvent("timerdone", OnTimerDone)
  

  return inst
end

local function briar_hound_thorns_Dplus_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --Non-networked entity
  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")


  inst.duration = TUNING.HOUND_WHISTLE_TIME_LARGE * 10



  inst.extendedfn = function(buff, target)
    inst.components.timer:StopTimer("buffover")
    inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_LARGE)
    if target:IsValid() then
        target:ListenForEvent("attacked", OnAttacked)
    end
  end

  inst.detachfn = function(buff, target)
    if target:HasTag("player") and target.prefab == "wildchild" then
        target.components.talker:Say("Their spite is gone.")
    end
    target:RemoveEventCallback("attacked", OnAttacked)
  end

    inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)
  inst.components.debuff:SetExtendedFn(OnExtended)

  inst:AddComponent("timer")
  inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_LARGE)
  inst:ListenForEvent("timerdone", OnTimerDone)
  

  return inst
end

local function hound_glacial_buff_wirra_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --[[Non-networked entity]]
  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  
  inst.duration = 5



  inst.extendedfn = function(buff, target)
    if target:IsValid() then
        
    end
  end

  inst.detachfn = function(buff, target)
  end

  inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)--
  inst.components.debuff:SetExtendedFn(OnExtended)

  return inst
end

local function shadow_vengeance_wirra_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --[[Non-networked entity]]
  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  
  inst.duration = TUNING.HOUND_WHISTLE_TIME_MEDIUM * 10


  inst.extendedfn = function(buff, target)
    inst.components.timer:StopTimer("buffover")
    inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_MEDIUM)
    
    if target:IsValid() and not target:HasTag("player") then
        target:AddTag("crazy")
        if not target.components.planardamage then
          target:AddComponent("planardamage")
        end
        target.components.planardamage:AddBonus(target, 2.5, "hounds_vengeance")
    end
  end

  inst.detachfn = function(buff, target)
    if target:IsValid() and not target:HasTag("player") then
        target:RemoveTag("crazy")
        target.components.planardamage:RemoveBonus(buff, "hounds_vengeance")
    end

    if target:HasTag("player") and target.prefab == "wildchild" then
      target.components.talker:Say("The shadows are safe for now.")
    end


  end

    inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)
  inst.components.debuff:SetExtendedFn(OnExtended)

  inst:AddComponent("timer")
  inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_MEDIUM)
  inst:ListenForEvent("timerdone", OnTimerDone)
  

  return inst
end

local function shadow_vengeance_plus_wirra_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --[[Non-networked entity]]
  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  
  inst.duration = TUNING.HOUND_WHISTLE_TIME_HUGE * 10



  inst.extendedfn = function(buff, target)
    inst.components.timer:StopTimer("buffover")
    inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_HUGE)
    if target:IsValid() and not target:HasTag("player") then
        target:AddTag("crazy")
        if not target.components.planardamage then
          target:AddComponent("planardamage")
        end
        target.components.planardamage:AddBonus(target, 2.5, "hounds_vengeance")
    end
  end

  inst.detachfn = function(buff, target)
    if target:IsValid() and not target:HasTag("player") then
        target:RemoveTag("crazy")
        target.components.planardamage:RemoveBonus(buff, "hounds_vengeance")
    end

    if target:HasTag("player") and target.prefab == "wildchild" then
      target.components.talker:Say("The shadows are safe for now.")
    end
  end

    inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)
  inst.components.debuff:SetExtendedFn(OnExtended)

  inst:AddComponent("timer")
  inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_HUGE)
  inst:ListenForEvent("timerdone", OnTimerDone)
  

  return inst
end

local function shadow_vengeance_D_wirra_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --[[Non-networked entity]]
  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  
  inst.duration = TUNING.HOUND_WHISTLE_TIME_MEDIUM * 10



  inst.extendedfn = function(buff, target)
    inst.components.timer:StopTimer("buffover")
    inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_MEDIUM)
    if target:IsValid() and not target:HasTag("player") then
        target:AddTag("crazy")
        if not target.components.planardamage then
          target:AddComponent("planardamage")
        end
        target.components.planardamage:AddBonus(target, 5, "hounds_vengeance")
    end
  end

  inst.detachfn = function(buff, target)
    if target:IsValid() and not target:HasTag("player") then
        target:RemoveTag("crazy")
        target.components.planardamage:RemoveBonus(buff, "hounds_vengeance")
    end

    if target:HasTag("player") and target.prefab == "wildchild" then
      target.components.talker:Say("The shadows are safe for now.")
    end
  end

    inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)
  inst.components.debuff:SetExtendedFn(OnExtended)

  inst:AddComponent("timer")
  inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_MEDIUM)
  inst:ListenForEvent("timerdone", OnTimerDone)
  

  return inst
end

local function shadow_vengeance_dplus_wirra_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --[[Non-networked entity]]
  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  
  inst.duration = TUNING.HOUND_WHISTLE_TIME_HUGE * 10



  inst.extendedfn = function(buff, target)
    inst.components.timer:StopTimer("buffover")
    inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_HUGE)
    if target:IsValid() and not target:HasTag("player") then
        target:AddTag("crazy")
        if not target.components.planardamage then
          target:AddComponent("planardamage")
        end
        target.components.planardamage:AddBonus(target, 5, "hounds_vengeance")
    end
  end

  inst.detachfn = function(buff, target)
    if target:IsValid() and not target:HasTag("player") then
        target:RemoveTag("crazy")
        target.components.planardamage:RemoveBonus(buff, "hounds_vengeance")
    end

    if target:HasTag("player") and target.prefab == "wildchild" then
      target.components.talker:Say("The shadows are safe for now.")
    end
  end

    inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)
  inst.components.debuff:SetExtendedFn(OnExtended)

  inst:AddComponent("timer")
  inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_HUGE)
  inst:ListenForEvent("timerdone", OnTimerDone)
  

  return inst
end


local function DoHoundFlames(inst, data, damage, ischilly)
	local other = data.target
    
    local burntarget = other.components.rideable and other.components.rideable:GetRider() or other
    local x, y, z = burntarget.Transform:GetWorldPosition()
    local projectile = SpawnPrefab("um_fire_projectile")
    projectile.Transform:SetPosition(x, y, z)
    projectile.damager = inst
	if ischilly == true then
		projectile.chilly = true
	else

	end
    projectile.speed = 0
	  projectile.damage = damage
    projectile.dont_hit_tags = JoinArrays(projectile.dont_hit_tags, {"player", "companion", "abigail"})
end

local function DoHoundFlamesCheck(inst, data)
	local leader = nil
	if inst.components.follower then
		if inst.components.follower.leader then 
			if inst.components.follower then
				leader = inst.components.follower.leader
			end
		end
	end

  local fireDMGsmall = 0.025
  local fireDMGlarge = 0.050
  local ischilly = false

  if leader and leader.prefab == "wildchild" and leader.components.skilltreeupdater:IsActivated("body_of_warg") then
    fireDMGsmall = 0.025 + 0.25
    fireDMGlarge = 0.050 + 0.25
  end
  
  if (inst.prefab == "icehound" or inst.prefab == "glacialhound" or inst.prefab == "mutated_hedgehound" or inst.prefab == "mutated_magmahound" or inst.prefab == "wildchild" ) then
    ischilly = true
    if inst.prefab == "wildchild" and inst.components.skilltreeupdater:IsActivated("body_of_fire") then
      ischilly = false
    end
  end

	-- Check leader validity FIRST before accessing leader.prefab
	if leader and leader.components.skilltreeupdater then
    if leader.components.skilltreeupdater:IsActivated("body_of_fire") then
      if (inst.prefab == "firehound" or inst.prefab == "magmahound") then
        fireDMGsmall = 0.0125 * 2
        fireDMGlarge = 0.025 * 2
      end
    elseif leader.components.skilltreeupdater:IsActivated("body_of_ice") then
      if (inst.prefab == "icehound" or inst.prefab == "glacialhound" or inst.prefab == "mutated_magmahound" or inst.prefab == "wildchild") then
        fireDMGsmall = 0.0125 + 0.01
        fireDMGlarge = 0.025 + 0.02
      end
    end
	end

    if inst:HasDebuff("wargs_bellow_buff") then
      DoHoundFlames(inst, data, fireDMGsmall, ischilly)
    elseif inst:HasDebuff("wargs_bellow_buff_plus") then
      DoHoundFlames(inst, data, fireDMGsmall, ischilly)
    elseif inst:HasDebuff("wargs_bellow_d_buff") then
      DoHoundFlames(inst, data, fireDMGlarge, ischilly)
    elseif inst:HasDebuff("wargs_bellow_buff_dplus") then
      DoHoundFlames(inst, data, fireDMGlarge, ischilly)
    end
end


local function wargs_bellow_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --[[Non-networked entity]]
  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  
  inst.duration = TUNING.HOUND_WHISTLE_TIME_MEDIUM * 10



  inst.extendedfn = function(buff, target)
    inst.components.timer:StopTimer("buffover")
    inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_MEDIUM)
    if target:IsValid() then
      target:ListenForEvent("onattackother", DoHoundFlamesCheck)
    end
  end

  inst.detachfn = function(buff, target)
    if target:IsValid() then
      if target:HasTag("player") and target.prefab == "wildchild" then
        target.components.talker:Say("*cough* Their fire is gone.")
      end
      target:RemoveEventCallback("onattackother", DoHoundFlamesCheck)
    end
  end

    inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)
  inst.components.debuff:SetExtendedFn(OnExtended)

  inst:AddComponent("timer")
  inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_MEDIUM)
  inst:ListenForEvent("timerdone", OnTimerDone)
  

  return inst
end

local function wargs_bellow_plus_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --[[Non-networked entity]]
  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  
  inst.duration = TUNING.HOUND_WHISTLE_TIME_HUGE * 10



  inst.extendedfn = function(buff, target)
    inst.components.timer:StopTimer("buffover")
    inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_HUGE)
    if target:IsValid() then
      target:ListenForEvent("onattackother", DoHoundFlamesCheck)
    end
  end

  inst.detachfn = function(buff, target)
    if target:IsValid() then
      if target:HasTag("player") and target.prefab == "wildchild" then
        target.components.talker:Say("Their fire is gone.")
      end
      target:RemoveEventCallback("onattackother", DoHoundFlamesCheck)
    end
  end

    inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)
  inst.components.debuff:SetExtendedFn(OnExtended)

  inst:AddComponent("timer")
  inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_HUGE)
  inst:ListenForEvent("timerdone", OnTimerDone)
  

  return inst
end

local function wargs_bellow_D_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --[[Non-networked entity]]
  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  
  inst.duration = TUNING.HOUND_WHISTLE_TIME_MEDIUM * 10



  inst.extendedfn = function(buff, target)
    inst.components.timer:StopTimer("buffover")
    inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_MEDIUM)
    if target:IsValid() then
      target:ListenForEvent("onattackother", DoHoundFlamesCheck)
    end
  end

  inst.detachfn = function(buff, target)
    if target:IsValid() then
      if target:HasTag("player") and target.prefab == "wildchild" then
        target.components.talker:Say("*cough* Their fire is gone.")
      end
      target:RemoveEventCallback("onattackother", DoHoundFlamesCheck)
    end
  end

    inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)
  inst.components.debuff:SetExtendedFn(OnExtended)

  inst:AddComponent("timer")
  inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_MEDIUM)
  inst:ListenForEvent("timerdone", OnTimerDone)
  

  return inst
end

local function wargs_bellow_Dplus_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --[[Non-networked entity]]
  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  
  inst.duration = TUNING.HOUND_WHISTLE_TIME_HUGE * 10



  inst.extendedfn = function(buff, target)
    inst.components.timer:StopTimer("buffover")
    inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_HUGE)
    if target:IsValid() then
      target:ListenForEvent("onattackother", DoHoundFlamesCheck)
    end
  end

  inst.detachfn = function(buff, target)
    if target:IsValid() then
      if target:HasTag("player") and target.prefab == "wildchild" then
        target.components.talker:Say("Their fire is gone.")
      end
      target:RemoveEventCallback("onattackother", DoHoundFlamesCheck)
    end
  end

    inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)
  inst.components.debuff:SetExtendedFn(OnExtended)

  inst:AddComponent("timer")
  inst.components.timer:StartTimer("buffover", TUNING.HOUND_WHISTLE_TIME_HUGE)
  inst:ListenForEvent("timerdone", OnTimerDone)
  

  return inst
end

local function shadow_thread_buff_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --Non-networked entity
  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  inst.duration = 1000

  inst.extendedfn = function(buff, target)

    if target:IsValid() and target.components.health then
      if target.components.inventory or target.prefab == "wx78_possessed" then
        --OnEquip(target)
        --target:ListenForEvent("equip", OnEquip)
        --target:ListenForEvent("unequip", OnEquip)
        target.components.health.externalabsorbmodifiers:SetModifier(inst ,1)
      else
        target.components.health.externalabsorbmodifiers:SetModifier(inst ,1)
      end
    end
    local oldGetAttacked = target.components.combat.GetAttacked  --Limit the damage a trained hound can take, to prevent inst-death to larger mobs.
    target.components.combat.GetAttacked = function(self, attacker, damage, weapon, stimuli)
      if target:HasDebuff("shadow_thread_buff") then
        local fx = SpawnPrefab("shadow_shield1")
        fx.entity:SetParent(target.entity)
        fx = nil
        target:RemoveDebuff("shadow_thread_buff")
        --OnAttacked(target)
        --OnEquip(target)
        return oldGetAttacked(self, attacker, 0, weapon, stimuli)
      else
        --OnEquip(target)
        return oldGetAttacked(self, attacker, damage, weapon, stimuli)
      end
end


  end

  inst.detachfn = function(buff, target)

    if target:IsValid() and target.components.health then
      if target.components.inventory or target.prefab == "wx78_possessed" then
        --OnEquip(target)
        --target:ListenForEvent("equip", OnEquip)
        --target:ListenForEvent("unequip", OnEquip)
      end
      target.components.health.externalabsorbmodifiers:RemoveModifier(inst)
    end
  end

  inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)--
  inst.components.debuff:SetExtendedFn(OnExtended)

  return inst
end


local function add_follower_fn()
  local inst = CreateEntity()

  if not TheWorld.ismastersim then
  --Not meant for client!
  inst:DoTaskInTime(0, inst.Remove)

  return inst
  end

  inst.entity:AddTransform()

  --[[Non-networked entity]]
  --inst.entity:SetCanSleep(false)
  inst.entity:Hide()
  inst.persists = false

  inst:AddTag("CLASSIFIED")

  
  inst.duration = 5



  inst.extendedfn = function(buff, target)
    if target:IsValid() then
        
    end
  end

  inst.detachfn = function(buff, target)
  end

  inst:AddComponent("debuff")
  inst.components.debuff:SetAttachedFn(OnAttached)
  inst.components.debuff:SetDetachedFn(OnDetached)--
  inst.components.debuff:SetExtendedFn(OnExtended)

  return inst
end



return  Prefab("hound_rally_buff", hound_rally_fn),

        Prefab("hounds_fury_buff", hounds_fury_fn), Prefab("hounds_fury_d_buff", hounds_fury_D_fn), Prefab("hounds_fury_plus_buff", hounds_fury_plus_fn), Prefab("hounds_fury_dplus_buff", hounds_fury_Dplus_fn),

        Prefab("wargs_disregard_buff", wargs_disregard_fn), Prefab("wargs_disregard_d_buff", wargs_disregard_D_fn),

        Prefab("bone_whip_weaken", bone_whip_weaken_fn), Prefab("bone_whip_shred", bone_whip_shread_fn),

        Prefab("briar_hound_thorns_buff", briar_hound_thorns_fn), Prefab("briar_hound_thorns_plus_buff", briar_hound_thorns_plus_fn), Prefab("briar_hound_thorns_d_buff", briar_hound_thorns_D_fn), Prefab("briar_hound_thorns_dplus_buff", briar_hound_thorns_Dplus_fn),

        Prefab("wargs_bellow_buff", wargs_bellow_fn), Prefab("wargs_bellow_buff_plus", wargs_bellow_plus_fn), Prefab("wargs_bellow_d_buff", wargs_bellow_D_fn), Prefab("wargs_bellow_buff_dplus", wargs_bellow_Dplus_fn),

        Prefab("shadow_vengeance_wirra", shadow_vengeance_wirra_fn), Prefab("shadow_vengeance_plus_wirra", shadow_vengeance_plus_wirra_fn), Prefab("shadow_vengeance_d_wirra", shadow_vengeance_D_wirra_fn), Prefab("shadow_vengeance_dplus_wirra", shadow_vengeance_dplus_wirra_fn),

        Prefab("briar_hound_thorns_buff", briar_hound_thorns_fn), Prefab("briar_hound_thorns_plus_buff", briar_hound_thorns_plus_fn),  Prefab("briar_hound_thorns_plus_buff", briar_hound_thorns_plus_fn),

        Prefab("hound_glacial_buff_wirra", hound_glacial_buff_wirra_fn), Prefab("add_follower", add_follower_fn),

        Prefab("shadow_thread_buff", shadow_thread_buff_fn)