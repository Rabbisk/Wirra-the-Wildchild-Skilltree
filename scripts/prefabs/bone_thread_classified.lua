local STRING_LISTS = {}
for _, string_list in pairs(STRINGS.BONE_THREAD_TALK) do
    table.insert(STRING_LISTS, string_list)
end
local STRING_LIST_IDS = table.invert(STRING_LISTS)

local TALK_SOUNDS =
{
    "rifts2/thrall_generic/vocalization_small",
    "rifts2/thrall_generic/vocalization_big",
}

local TALK_SOUND_IDS = table.invert(TALK_SOUNDS)

local function IsStringDirty(inst)
    return inst.sound_override:value() > 0
end

local function OnSayDirty(inst)
    if inst._parent ~= nil and IsStringDirty(inst) then
        local string_list = STRING_LISTS[inst.string_list:value()]
        local string = string_list ~= nil and string_list[inst.string_id:value()] or nil

        if string ~= nil then
            string = subfmt(string, { mortal = GetMortalityStringFor(ThePlayer) })
            inst._parent.components.talker:Say(string, nil, nil, nil, true)
        end
    end
end

local function GetTalkSound(inst)
    return TALK_SOUNDS[inst.sound_override:value()] or GetRandomItem(TALK_SOUNDS)
end

local function ClearString(inst)
    inst.sound_override:set_local(0)
end

local function OnSayTimeout(inst)
    inst.timeouttask = nil
    ClearString(inst)
end

local function Say(inst, string_list, string_id, sound_override)
    ClearString(inst)
    inst.string_list:set(STRING_LIST_IDS[string_list])
    inst.string_id:set(string_id)
    inst.sound_override:set(TALK_SOUND_IDS[sound_override] or #TALK_SOUNDS + 1)

    if inst.timeouttask ~= nil then
        inst.timeouttask:Cancel()
    end
    inst.timeouttask = inst:DoTaskInTime(1, OnSayTimeout)
end

local function SetTarget(inst, target)
    inst.Network:SetClassifiedTarget(target)
    local is_target = target == nil or target == ThePlayer
    if is_target ~= inst.is_target then
        inst.is_target = is_target
        if is_target then
            inst:ListenForEvent("saydirty", OnSayDirty)
        else
            inst:RemoveEventCallback("saydirty", OnSayDirty)
        end
    end
end

local function OnEntityReplicated(inst)
    inst._parent = inst.entity:GetParent()
    if inst._parent == nil then
        --print("Unable to initialize classified data for bone thread")
    else
        inst._parent:AttachClassified(inst)
    end
end

local function RegisterNetListeners(inst)
    inst:ListenForEvent("saydirty", OnSayDirty)
    OnSayDirty(inst)
end

local function fn()
    local inst = CreateEntity()

    if TheWorld.ismastersim then
        inst.entity:AddTransform()
    end
    inst.entity:AddSoundEmitter()
    inst.entity:AddNetwork()
    inst.entity:Hide()
    inst:AddTag("CLASSIFIED")

    inst.string_list = net_smallbyte(inst.GUID, "bone_thread_classified.string_list")
    inst.string_id = net_smallbyte(inst.GUID, "bone_thread_classified.string_id")
    inst.sound_override = net_tinybyte(inst.GUID, "bone_thread_classified.sound_override", "saydirty")
    inst.enabled = false

    inst.entity:SetPristine()
    inst.GetTalkSound = GetTalkSound

    if not TheWorld.ismastersim then
        inst.OnEntityReplicated = OnEntityReplicated
        inst:DoStaticTaskInTime(0, RegisterNetListeners)
        return inst
    end

    inst.Say = Say
    inst.SetTarget = SetTarget
    inst.timeouttask = nil
    inst.is_target = nil
    inst.persists = false

    return inst
end

return Prefab("bone_thread_classified", fn)
