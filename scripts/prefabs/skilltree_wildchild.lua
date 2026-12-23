local width = 38
local height = 35
local ORDERS =
{
    {"body",           { 0           , 10}},
    {"whistle",          {0+(width*5)-20,10}},
    {"whip",           {0-(width*5)+(width/2),10+(height*7)-(height/2)}},
    {"leader",         { 0-(width*4),0}},
    {"alter",          {0+width*5,5+(height*7)-(height/2)}},
    {"allegiance",           {500,500}},

}



--[[
if TheWorld.state.issummer then
    if CheckForOasis(inst) > 0 and inst.components.moisture then
        inst.components.moisture:DoDelta(.75)
        --inst:AddTag("efficientmaker")
    else
        --inst:RemoveTag("efficientmaker")
    end
end
--]]


local WILDCHILD = STRINGS.SKILLTREE.WILDCHILD


local function heat_freezeimmune_redirect()
    return true -- return true to be immune to freezing
end

local function BuildSkillsData(SkillTreeFns)
    local skills = {
        body_1 = {
            title = WILDCHILD.BODY_1_TITLE,
            desc = WILDCHILD.BODY_1_DESC,
            icon = "rapacious_hound",
            pos = {02,15+(height*3)},
            group = "body",
            tags = {"body"},
            onactivate = function(inst, fromload)
                inst.components.eater:SetStrongStomach(true)
                inst.components.eater:SetIgnoresSpoilage(true)
                inst.components.eater:SetCanEatRawMeat(true)
                inst.components.eater:SetCanEatHorrible(true)
                inst.components.eater:SetIgnoresSpoilage(true)
                inst:AddTag("playermonster")
                inst:AddTag("monster")
            end,
            ondeactivate = function(inst, fromload)
                inst.components.eater:SetStrongStomach(false)
                inst.components.eater:SetIgnoresSpoilage(false)
                inst.components.eater:SetCanEatRawMeat(false)
                inst.components.eater:SetCanEatHorrible(false)
                inst.components.eater:SetIgnoresSpoilage(false)
                inst:RemoveTag("playermonster")
                inst:RemoveTag("monster")
            end,
            defaultfocus = true,
            root = true,
        },

        body_2 = {
            title = WILDCHILD.BODY_2_TITLE,
            desc = WILDCHILD.BODY_2_DESC,
            icon = "bottomless_glut",
            pos = {02,5+(height)},
            group = "body",
            tags = {"body"},
            onactivate = function(inst, fromload)

            end,
            ondeactivate = function(inst, fromload)

            end,
            root = true,
        },

        body_3 = {
            title = WILDCHILD.BODY_3_TITLE,
            desc = WILDCHILD.BODY_3_DESC,
            icon = "endurement",
            pos = {02,10+(height*2)},
            group = "body",
            tags = {"body"},
            onactivate = function(inst, fromload)
                inst.components.hunger.hungerrate = inst.components.hunger.hungerrate + 0.25
                inst._wildchild_attack_speed = 0.75
            end,
            ondeactivate = function(inst, fromload)
                inst.components.hunger.hungerrate = inst.components.hunger.hungerrate - 0.25
                inst._wildchild_attack_speed = 1
            end,
            root = true,
        },

        body_lock_ice = {
            desc = WILDCHILD.BODY_LOCK_ICE,
            pos = {02+width,10+(height*1)+height/2},
            group = "body",
            tags = {"body","lock"},
            lock_open = function(prefabname, activatedskills, readonly)
                if (SkillTreeFns.CountTags(prefabname, "body_fire", activatedskills) < 1 and SkillTreeFns.CountTags(prefabname, "body_varg", activatedskills) < 1) and SkillTreeFns.CountTags(prefabname, "body", activatedskills) >= 2 then
                    return true
                end
            end,
            root = true,
            connects = {
                "body_of_ice",
            },
        },

        body_lock_varg = {
            desc = WILDCHILD.BODY_LOCK_VARG,
            pos = {02,15+(height*4)},
            group = "body",
            tags = {"body","lock"},
            lock_open = function(prefabname, activatedskills, readonly)
                if (SkillTreeFns.CountTags(prefabname, "body_ice", activatedskills) < 1  and SkillTreeFns.CountTags(prefabname, "body_fire", activatedskills) < 1) and SkillTreeFns.CountTags(prefabname, "body", activatedskills) >= 2 then
                    return true
                end
            end,
            root = true,
            connects = {
                "body_of_fire",
            },
        },

        body_lock_fire = {
            desc = WILDCHILD.BODY_LOCK_FIRE,
            pos = {02-width,10+(height*1)+height/2},
            group = "body",
            tags = {"body","lock"},
            lock_open = function(prefabname, activatedskills, readonly)
                if (SkillTreeFns.CountTags(prefabname, "body_ice", activatedskills) < 1  and SkillTreeFns.CountTags(prefabname, "body_varg", activatedskills) < 1) and SkillTreeFns.CountTags(prefabname, "body", activatedskills) >= 2 then
                    return true
                end
            end,
            root = true,
            connects = {
                "body_of_fire",
            },
        },


        body_of_ice = {
            title = WILDCHILD.BODY_ICE_TITLE,
            desc = WILDCHILD.BODY_ICE_DESC,
            icon = "one_of_ice",

            pos = {02+(width*1)+18.5,10+(height*0)+height/2-16.3},
            group = "body",
            tags = {"body", "body_ice", "body_end"},
            locks = {"body_lock_ice"},
            onactivate = function(inst, fromload)
                if inst.components.freezable  then
                    inst.components.freezable:SetResistance(10000000)
                    inst.components.freezable:SetRedirectFn(heat_freezeimmune_redirect)
                end
                inst:AddComponent("preserver")
                inst.components.preserver:SetPerishRateMultiplier(TUNING.PERISH_FRIDGE_MULT)
                inst:AddTag("fridge")
                inst:AddTag("weerclops")
                inst:AddTag("coldresistant")
            end,
            ondeactivate = function(inst, fromload)
                if inst.components.freezable  then
                    inst.components.freezable:SetResistance(4)
                    inst.components.freezable:SetRedirectFn(nil)
                end
                inst:RemoveComponent("preserver")
                inst:RemoveTag("fridge")
                inst:RemoveTag("weerclops")
                inst:RemoveTag("coldresistant")
            end,
            connects = {
                "lock_leader",
                "lock_whistle",
                "whip_lock",
                "allegiance_lock_wirra_1",
                "allegiance_lock_wirra_2",
            },
        },

        body_of_fire = {
            title = WILDCHILD.BODY_FIRE_TITLE,
            desc = WILDCHILD.BODY_FIRE_DESC,
            icon = "kindred_of_flame",

            pos = {02-(width*1)-18.5,10+(height*0)+height/2-16.3},
            group = "body",
            tags = {"body", "body_fire", "body_end"},
            locks = {"body_lock_fire"},
            onactivate = function(inst, fromload)
                inst.components.health.fire_damage_scale = -1
                inst:AddTag("smogimmune")
                inst:AddTag("heatresistant")
                inst.components.temperature.inherentinsulation = -60
            end,
            ondeactivate = function(inst, fromload)
                inst.components.health.fire_damage_scale = 1
                inst.components.temperature.inherentsummerinsulation = -60
                inst:RemoveTag("smogimmune")
                inst:RemoveTag("heatresistant")
            end,
            connects = {
                "lock_leader",
                "lock_whistle",
                "whip_lock",
                "allegiance_lock_wirra_1",
                "allegiance_lock_wirra_2",
            },
        },

        body_of_warg = {
            title = WILDCHILD.BODY_VARG_TITLE,--  12.5-50%
            desc = WILDCHILD.BODY_VARG_DESC,
            icon = "leader_of_the_pack",

            pos = {02,15+(height*5)},
            group = "body",
            tags = {"body", "body_varg", "body_end"},
            locks = {"body_lock_varg"},
            onactivate = function(inst, fromload)
                inst._hound_summon_limit_addon = inst._hound_summon_limit_addon + 1
            end,
            ondeactivate = function(inst, fromload)
                inst._hound_summon_limit_addon = inst._hound_summon_limit_addon - 1
            end,
            connects = {
                "lock_leader",
                "lock_whistle",
                "whip_lock",
                "allegiance_lock_wirra_1",
                "allegiance_lock_wirra_2",
            },
        },



        lock_leader = {
            desc = WILDCHILD.BASIC_LOCK,
            pos = {0-(width*4),10+(height/2)},
            group = "leader",
            tags = {"leader","lock"},
            lock_open = function(prefabname, activatedskills, readonly)
                if SkillTreeFns.CountTags(prefabname, "body_end", activatedskills) == 1 then
                    return true
                end
            end,
            connects = {
                "leader_1", "leader_2", "leader_3","leader_4",
            },
        },


        leader_1 = {
            title = WILDCHILD.LEADER_1_TITLE,
            desc = WILDCHILD.LEADER_1_DESC,
            icon = "rallying_bark",

            pos = {0-(width*3)-width/2 , 10+(height*2)-height/2},
            group = "leader",
            tags = {"leader"},
            locks = {"lock_leader"},

        },

        leader_2 = {
            title = WILDCHILD.LEADER_2_TITLE,
            desc = WILDCHILD.LEADER_2_DESC,
            icon = "focused_hunt",
            pos = {0-(width*4)-width/2 , (height*2)},
            group = "leader",
            tags = {"leader"},
            locks = {"lock_leader"},
        },

        leader_3 = {
            title = WILDCHILD.LEADER_3_TITLE,
            desc = WILDCHILD.LEADER_3_DESC,
            icon = "hounds_potential",

            pos = {0-(width*5)-width/2,(height*2)-height/2},
            group = "leader",
            tags = {"leader", "leader_3"},
            locks = {"lock_leader"},

        },

        leader_4 = {
            title = WILDCHILD.LEADER_4_TITLE,
            desc = WILDCHILD.LEADER_4_DESC,
            icon = "hounds_fortitude",

            pos = {0-(width*5.5)-width/2,(height*1)-height/2},
            group = "leader",
            tags = {"leader", "leader_4"},
            locks = {"lock_leader"},

        },

        whip_lock = {
            desc = WILDCHILD.BASIC_LOCK,
            pos = {0-(width*5)+(width/2),15+(height*5)-(height/2)},
            group = "whip",
            tags = {"whip","lock"},
            lock_open = function(prefabname, activatedskills, readonly)
                if SkillTreeFns.CountTags(prefabname, "body_end", activatedskills) == 1 then
                    return true
                end
            end,
            connects = {
                "whip_1", "whip_2", "whip_3","whip_4",
            },
        },


        whip_1 = {
            title = WILDCHILD.WHIP_1_TITLE,
            desc = WILDCHILD.WHIP_1_DESC,
            icon = "siphon_soul",
            pos = {0-(width*5)+(width/2),10+(height*4)-(height/2)}, --132.5
            group = "whip",
            tags = {"whip"},
            locks = {"whip_lock"},

        },

        whip_2 = {
            title = WILDCHILD.WHIP_2_TITLE,
            desc = WILDCHILD.WHIP_2_DESC,
            icon = "take_their_pain",
            pos = {0-(width*5)+(width/2),15+(height*6)-(height/2)}, -- 207.5
            group = "whip",
            tags = {"whip"},
            locks = {"whip_lock"},
        },

        whip_3 = {
            title = WILDCHILD.WHIP_3_TITLE,
            desc = WILDCHILD.WHIP_3_DESC,
            icon = "bones_break_bones",
            pos = {0-(width*6),10+(height*3)},
            group = "whip",
            tags = {"whip"},
            locks = {"whip_lock"},
        },

        whip_4 = {
            title = WILDCHILD.WHIP_4_TITLE ,
            desc = WILDCHILD.WHIP_4_DESC, -- When the bone whip cracks in your hand, extend whistle affects ever so slightly
            icon = "bones_crack",
            pos = {0-(width*6),15+(height*5)-(height/2)},
            group = "whip",
            tags = {"whip"},
            locks = {"whip_lock"},
        },

        whip_5 = {
            title = WILDCHILD.WHIP_5_TITLE,
            desc = WILDCHILD.WHIP_5_DESC,
            icon = "finesse",
            pos = {0-width*3,15+(height*5)-(height/2)},
            group = "whip",
            tags = {"whip"},
            locks = {"whip_lock"},
        },

        lock_whistle = {
            desc = WILDCHILD.BASIC_LOCK,
            pos = {0+(width*5)-20,10+height*4},
            group = "whistle",
            tags = {"whistle","lock"},
            lock_open = function(prefabname, activatedskills, readonly)
                if SkillTreeFns.CountTags(prefabname, "body_end", activatedskills) == 1 then
                    return true
                end
            end,
            connects = {
                "whistle_1", "whistle_2", "whistle_3", "whistle_4", "whistle_5", "whistle_6", "whistle_0",
            },
        },

        whistle_0 = {
            title = WILDCHILD.WHISTLE_0_TITLE,
            desc = WILDCHILD.WHISTLE_0_DESC,
            icon = "doggy_paddler",
            pos = {0+(width*5)-20,10+height*3},
            group = "whistle",
            tags = {"whistle", "whistle_6"},
            locks = {"lock_whistle"},

        },

        whistle_1 = {
            title = WILDCHILD.WHISTLE_1_TITLE,
            desc = WILDCHILD.WHISTLE_1_DESC,
            icon = "whistles_moral",

            pos = {0+(width*4)-10,10+height*2},
            group = "whistle",
            tags = {"whistle"},
            locks = {"lock_whistle"},


        },

        whistle_2 = {
            title = WILDCHILD.WHISTLE_2_TITLE,
            desc = WILDCHILD.WHISTLE_2_DESC,
            icon = "whistles_haste",

            pos = {0+(width*5)+10,10+height*2},
            group = "whistle",
            tags = {"whistle"},
            locks = {"lock_whistle"},


        },

        whistle_3 = {
            title = WILDCHILD.WHISTLE_3_TITLE,
            desc = WILDCHILD.WHISTLE_3_DESC,
            icon = "whistles_ease",

            pos = {0+(width*5)+20,10+height*3},
            group = "whistle",
            tags = {"whistle"},
            locks = {"lock_whistle"},

        },

        whistle_4 = {
            title = WILDCHILD.WHISTLE_4_TITLE,
            desc = WILDCHILD.WHISTLE_4_DESC,
            icon = "whistles_durability",

            pos = {0+(width*4)-20,10+height*3},
            group = "whistle",
            tags = {"whistle"},
            locks = {"lock_whistle"},

        },

        whistle_5 = {
            title = WILDCHILD.WHISTLE_5_TITLE,
            desc = WILDCHILD.WHISTLE_5_DESC,
            icon = "whistles_ring",
            pos = {0+(width*5),10+height},
            group = "whistle",
            tags = {"whistle"},
            locks = {"lock_whistle"},

        },

        whistle_6 = {
            title = WILDCHILD.WHISTLE_6_TITLE,
            desc = WILDCHILD.WHISTLE_6_DESC,
            icon = "whistles_strength",
            pos = {0+(width*4),10+height},
            group = "whistle",
            tags = {"whistle"},
            locks = {"lock_whistle"},

        },

        allegiance_lock_wirra_1 = {
            desc = WILDCHILD.LUNAR_LOCK,
            pos = {0+width*5-width/2,15+(height*5+height/2)},
            group = "allegiance",
            tags = {"allegiance","lock"},
            lock_open = function(prefabname, activatedskills, readonly)
                return SkillTreeFns.CountSkills(prefabname, activatedskills) >= 3
            end,
            connects = {
                "allegiance_lunar_wirra_1", "allegiance_lunar_wirra_2",
            },
        },

        allegiance_lock_wirra_2 = {
            desc = WILDCHILD.LUNAR_LOCK_2,
            pos = {0+width*4-width/2,5+(height*5+height/2)},
            group = "alter",
            tags = {"allegiance","lock"},
            lock_open = function(prefabname, activatedskills, readonly)
                if readonly then
                    return "question"
                end

                return TheGenericKV:GetKV("celestialchampion_killed") == "1"
            end,
            connects = {
                "allegiance_lunar_wirra_1", "allegiance_lunar_wirra_2",
            },
        },

        allegiance_lunar_wirra_1 = {
            title = WILDCHILD.LUNAR_1_TITLE,
            desc = WILDCHILD.LUNAR_1_DESC,
            icon = "lunar_allegiance",

            pos = {5+width*3-width/2,10+(height*4+height/2)},
            group = "allegiance",
            tags = {"allegiance","lunar","lunar_favor"},
            locks = {"allegiance_lock_wirra_1", "allegiance_lock_wirra_2"},

            onactivate = function(inst, fromload)
                inst:AddTag("player_lunar_aligned")
            end,
            ondeactivate = function(inst, fromload)
                inst:RemoveTag("player_lunar_aligned")
            end,
        },

        allegiance_lunar_wirra_2 = {
            title = WILDCHILD.LUNAR_2_TITLE,
            desc = WILDCHILD.LUNAR_2_DESC,
            icon = "lunar_allegiance",
            pos = {0+width*6-width/2,15+(height*5+height/2)},
            group = "allegiance",
            tags = {"allegiance","lunar","lunar_favor"},
            locks = {"allegiance_lock_wirra_1", "allegiance_lock_wirra_2"},

            onactivate = function(inst, fromload)
                inst:AddTag("player_lunar_aligned")
            end,
            ondeactivate = function(inst, fromload)
                inst:RemoveTag("player_lunar_aligned")
            end,
        },
    }

    for name, data in pairs(skills) do
        -- If it's not a lock.
        if not data.lock_open then
            data.icon = data.icon or name

            if not table.contains(data.tags, data.group) then
                table.insert(data.tags, data.group)
            end
        end
    end

    return {
        SKILLS = skills,
        ORDERS = ORDERS,
    }
end

return BuildSkillsData