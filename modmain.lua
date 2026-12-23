--[[local _G = GLOBAL
_G.setmetatable(env,{__index=function(t,k) return _G.rawget(_G,k) end})--]]


-- Warglet Plush
-- Sharksuits and other body suits slow down wetness gain and give speed
-- make sure vanilla works
-- make hounds not eat food if loyalty is above 10 minutes
-- hounds shard swapping
-- Change the whisle perks and combine them and adding more like hound whistle  working on yourself

local STRINGS = GLOBAL.STRINGS

TUNING.UM_ENABLED = GLOBAL.rawget(GLOBAL.TUNING, "DSTU") ~= nil

modimport("scripts/postinit/wildchild.lua")
modimport("wirra_addon_strings.lua")
modimport("addon_hound_ai.lua")
modimport("scripts/stategraph/whistle_addon.lua")
modimport("scripts/stategraph/attack_speed.lua")
modimport("scripts/stategraph/drink.lua")

--RegisterInventoryItemAtlas(GLOBAL.resolvefilepath("images/inventoryimages/bone_thread.xml"), "bone_thread.tex")


local Recipe = GLOBAL.Recipe  --(Test code)
local Recipe2 = GLOBAL.Recipe2
local RECIPETABS = GLOBAL.RECIPETABS
local TECH = GLOBAL.TECH
local FRAMES = GLOBAL.FRAMES
local EQUIPSLOTS = GLOBAL.EQUIPSLOTS

local require = GLOBAL.require
local ACTIONS = GLOBAL.ACTIONS



TUNING.WIRRA_STATEGRAPH_ATTACKS_WHITELIST = {
    "attack",
    "slingshot_shoot",
    "wx_spin",
    "wx_spin_start",
    "blowdart",
    "throw",
    "attack_pillow_pre",
    "attack_prop_pre",
    "multithrust_pre",
    "helmsplitter_pre",
}


TUNING.magma_hounds_explodtion_damage = 10
TUNING.flame_wirra_hound_planar_damage = 10
TUNING.flame_wirra_hound_planar_defence = 20
TUNING.lightning_hound_aura_damage = 5
TUNING.lightning_hound_stun_chance = 5
TUNING.max_health_mult = 1.1
TUNING.elemental_hound_health = 200 * 1.5
TUNING.hound_Health = 150 * 1.5
TUNING.hound_absorbtion = 0.25
TUNING.warglet_health = 750

--------WHIPS--------
TUNING.wirra_bone_whip_chance = 0.20

TUNING.wirra_basic_bone_whip_damage = 42.5
TUNING.wirra_rime_bone_whip_damage = 42.5
TUNING.wirra_rime_bone_whip_uses = 200
TUNING.wirra_basic_bone_whip_uses = 200
TUNING.wirra_shadow_bone_whip_damage = 25.5
TUNING.wirra_shadow_bone_whip_planar_damage = 17


TUNING.wirra_saity_drain = 5
TUNING.wurt_sanity_drain = 15
TUNING.wurt_health_drain = 5
TUNING.webber_sanity_drain = 2.5
TUNING.waxwell_health_drain = 1
TUNING.wendy_sanity_drain = 15
TUNING.generic_sanity_drain = 5

TUNING.soul_siphone = 30
TUNING.shared_pain = 20
TUNING.normal_bonewhip_healing = 5
TUNING.stats_drain = 1

--------hound whistles--------
TUNING.HOUND_BRIAR_THORN_DAMAGE = 5
TUNING.HOUND_BRIAR_BUFF_THORN_DAMAGE = 5
TUNING.HOUND_BRIAR_BUFF_THORN_DAMAGE_BUFF = 10

TUNING.HOUND_FIBERGLASS_DAMAGE = 10

TUNING.HOUND_WHISTLE_TIME_TINY = 30
TUNING.HOUND_WHISTLE_TIME_SMALL = 120
TUNING.HOUND_WHISTLE_TIME_MEDIUM = 150
TUNING.HOUND_WHISTLE_TIME_LARGE = 180
TUNING.HOUND_WHISTLE_TIME_HUGE = 210
TUNING.HOUND_WHISTLE_TIME_MASSIVE = 1200 * 4

TUNING.HOUND_WHISTLE_LOVE_FOLLOWER_TIME = 240

TUNING.HOUND_WHISTLE_USES_LARGE = 30
TUNING.HOUND_WHISTLE_USES_MEDIUM = 25
TUNING.HOUND_WHISTLE_USES_SMALL = 15
TUNING.HOUND_WHISTLE_USES_TINY = 1
TUNING.HOUND_WHISTLE_USES = 1
TUNING.HOUND_WHISTLE_USES_PLUS = 0.5

TUNING.HOUNDS_RESPITE_HEALTH_DRAIN = 4

TUNING.HOUNDMOUND_WALL_HEALTH = 800
TUNING.HOUNDMOUND_WALL_PLAYERDAMAGEMOD = 0.25
TUNING.HOUNDMOUND_WALL_WORK = 2



TUNING.WILDCHILD_HEALTH_GLUT = 75
TUNING.WILDCHILD_HUNGER_GLUT = 300
TUNING.WILDCHILD_SANITY_GLUT = 150




Assets = {
	Asset( "SOUNDPACKAGE", "sound/bone_thread.fev"),  --Custom sound files.
	Asset( "SOUND", "sound/bone_thread.fsb"),

	Asset( "ATLAS", "images/inventoryimages/houndmound.xml"),  --Used for crafting hound mounds.
	Asset( "IMAGE", "images/inventoryimages/houndmound.tex"),

	Asset( "ANIM", "anim/hound_plush.zip"),  --Code related to custom hound.
	Asset( "IMAGE", "images/inventoryimages/hound_plush.tex"),
	Asset( "ATLAS", "images/inventoryimages/hound_plush.xml"),

	Asset( "IMAGE", "images/inventoryimages/wirra_whistles.tex"),
	Asset( "ATLAS", "images/inventoryimages/wirra_whistles.xml"),

	Asset( "IMAGE", "images/inventoryimages/wildchild_tools.tex"),
	Asset( "ATLAS", "images/inventoryimages/wildchild_tools.xml"),

	Asset("ANIM", "anim/wargs_bellow.zip"),

	Asset("ANIM", "anim/hound_spike_fx.zip"),

	Asset("ANIM", "anim/hound_fiberglass_ocean.zip"),

	Asset("ANIM", "anim/bone_thread.zip"),

	Asset( "IMAGE", "images/wildchild_skilltree.tex" ),
    Asset( "ATLAS", "images/wildchild_skilltree.xml" ),

	Asset( "IMAGE", "images/skilltree_icons2.tex" ),
    Asset( "ATLAS", "images/skilltree_icons2.xml" ),


}

PrefabFiles = {  --Adds custom character and items.

	"hound_plushies",
	"wargplush",
	"houndplush",

	"hound_whistles",
	"wirra_bone_whip",
	"bone_thread",
	"bone_thread_classified",
	"bone_thread_impact",
	"whistle_whip",
	"mutated_hounds",
	"warg",
	"sporecloud_toad",

	"wildchild_hound_mound",
	--"bonemound_wall",
	--"bone_fence",

	"wirra_staffs",

	"glacialhound_icespike",

	"hound_fx",

	"hound_buffs"
}



local hound_plushies =
{
	"hound_plush",
	"hound_plush_ice",
	"hound_plush_fire",
	"hound_plush_glacial",
	"hound_plush_lightning",
	"hound_plush_magma",
	"hound_plush_spore",
	"hound_plush_hedge",
	"hound_plush_mutated_hedge",
}

for k, v in ipairs(hound_plushies) do
    RegisterInventoryItemAtlas(GLOBAL.resolvefilepath("images/inventoryimages/hound_plushies.xml"), v .. ".tex")
end

local wirra_tools =
{
	"bone_whip",
	"bone_rime_whip",
	"bone_thread",
	"whistle_whip",
	"whistle_whip_hot",
	"wirra_bluestaff",
	"wirra_redstaff",
}

for k, v in ipairs(wirra_tools) do
    RegisterInventoryItemAtlas(GLOBAL.resolvefilepath("images/inventoryimages/wildchild_tools.xml"), v .. ".tex")
end

local hound_whistles =
{
	"hounds_fury",
	"hounds_love",
	"hounds_respite",
	"hounds_spite",
	"hounds_vengeance",
	"wargs_bellow",
	"wargs_disregard",
}

for k, v in ipairs(wirra_tools) do
    RegisterInventoryItemAtlas(GLOBAL.resolvefilepath("images/inventoryimages/wirra_whistles.xml"), v .. ".tex")
end


local SkillTreeDefs = require("prefabs/skilltree_defs")



local CreateSkillTree = function()
    --print("Creating a skilltree for wildchild")
    local BuildSkillsData = require("prefabs/skilltree_wildchild") -- Load in the skilltree

    if BuildSkillsData then
        local data = BuildSkillsData(SkillTreeDefs.FN)

        RegisterSkilltreeBGForCharacter(GLOBAL.resolvefilepath("images/wildchild_skilltree.xml"), "whildchild")

        for k, v in pairs(data.SKILLS) do
            if v.icon then
                RegisterSkilltreeIconsAtlas("images/skilltree_icons2.xml", v.icon .. ".tex")
            end
        end

        if data then
            SkillTreeDefs.CreateSkillTreeFor("wildchild", data.SKILLS)
            SkillTreeDefs.SKILLTREE_ORDERS["wildchild"] = data.ORDERS
            --print("Created wildchilds skilltree")
        end
    end
end

RegisterSkilltreeBGForCharacter("images/wildchild_skilltree.xml", "wildchild")

CreateSkillTree();


TUNING.STARTING_ITEM_IMAGE_OVERRIDE["houndplush"] = {atlas = "images/inventoryimages/hound_plush.xml", image = "hound_plush.tex"}


if TUNING.UM_ENABLED then

	AddRecipe2("houndstooth", { Ingredient(GLOBAL.CHARACTER_INGREDIENT.SANITY, 5), Ingredient(GLOBAL.CHARACTER_INGREDIENT.HEALTH, 10) }, TECH.NONE, {builder_skill = "body_2", atlas = nil, image = nil }, {"CHARACTER"})


	AddRecipe2("houndplush", { Ingredient("houndstooth", 2), Ingredient("lightbulb", 2), Ingredient("beardhair", 4), Ingredient("reviver", 1) }, TECH.NONE, {builder_tag = "wildchild", atlas = "images/inventoryimages/hound_plush.xml", image = "hound_plush.tex"}, {"CHARACTER", "WEAPONS"})

	AddRecipe2("houndplushice", {Ingredient("bluegem", 1), Ingredient("houndplush", 1, nil, nil, "hound_plush.tex"), Ingredient("um_rimeweed_itemvine", 3)}, TECH.NONE, {builder_tag = "wildchild", atlas = "images/inventoryimages/hound_plushies.xml", image = "hound_plush_ice.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("houndplushfire", {Ingredient("redgem", 1), Ingredient("houndplush", 1, nil, nil, "hound_plush.tex"), Ingredient("um_fyrite", 2)}, TECH.NONE, {builder_tag = "wildchild", atlas = "images/inventoryimages/hound_plushies.xml", image = "hound_plush_fire.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("houndplushhedge", {Ingredient("nightmarefuel", 1), Ingredient("petals", 3), Ingredient(GLOBAL.CHARACTER_INGREDIENT.HEALTH, 10)}, TECH.NONE, {builder_tag = "wildchild", atlas = "images/inventoryimages/hound_plushies.xml", image = "hound_plush_hedge.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("houndplushglacial", {Ingredient("um_gemologybluegem1", 4), Ingredient("um_rimeweed_itemflower", 2), Ingredient("houndplushice", 1, nil, nil, "hound_plush_ice.tex")}, TECH.MAGIC_THREE, {builder_tag = "wildchild", atlas = "images/inventoryimages/hound_plushies.xml", image = "hound_plush_glacial.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("houndplushmagma", {Ingredient("um_gemologyredgem2", 4), Ingredient("um_pepperdragon_bladder", 2), Ingredient("houndplushfire", 1, nil, nil, "hound_plush_fire.tex")}, TECH.MAGIC_THREE, {builder_tag = "wildchild", atlas = "images/inventoryimages/hound_plushies.xml", image = "hound_plush_magma.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("houndplushlightning", {Ingredient("um_gemologyyellowgem2", 2), Ingredient("goldnugget", 12), Ingredient("houndplush", 1, nil, nil, "hound_plush.tex")}, TECH.MAGIC_TWO, {builder_tag = "wildchild", atlas = "images/inventoryimages/hound_plushies.xml", image = "hound_plush_lightning.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("houndplushspore", {Ingredient("um_gemologygreengem2", 2), Ingredient("shroom_skin_fragment", 4), Ingredient("houndplush", 1, nil, nil, "hound_plush.tex")}, TECH.MAGIC_TWO, {builder_tag = "wildchild", atlas = "images/inventoryimages/hound_plushies.xml", image = "hound_plush_spore.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("wargplush", {Ingredient("slurper_pelt", 5), Ingredient("snappy_jaw", 10), Ingredient("houndplush", 3, nil, nil, "hound_plush.tex")}, TECH.MAGIC_TWO, {builder_tag = "wildchild", atlas = "images/inventoryimages/hound_plushies.xml", image = "varg_plush.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("houndplushmutated_hedge", {Ingredient("moonglass", 12), Ingredient("moon_tree_blossom", 10), Ingredient("houndplushhedge", 4, nil, nil, "hound_plush_hedge.tex")}, TECH.NONE, {builder_skill = "allegiance_lunar_wirra_1", atlas = "images/inventoryimages/hound_plushies.xml", image = "hound_plush_mutated_hedge.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("houndplushmutated_magma", {Ingredient("opalpreciousgem", 1), Ingredient("bluemooneye", 2), Ingredient("houndplushmagma", 1, nil, nil, "hound_plush_magma.tex")}, TECH.NONE, {builder_skill = "allegiance_lunar_wirra_2", atlas = "images/inventoryimages/hound_plushies.xml", image = "hound_plush_mutated_magma.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})



	AddRecipe2("wargs_disregard", {Ingredient("houndstooth", 4), Ingredient("mandrake", 1), Ingredient("spidergland",2)}, TECH.MAGIC_ONE, {builder_tag = "wildchild", atlas = "images/inventoryimages/wirra_whistles.xml", image = "wargs_disregard.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("hounds_respite", {Ingredient("livinglog", 1), Ingredient("mandrake", 1), Ingredient("spidergland",2)}, TECH.NONE, {builder_tag = "wildchild", atlas = "images/inventoryimages/wirra_whistles.xml", image = "hounds_respite.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("wargs_bellow", {Ingredient("firenettles_dried", 12), Ingredient("um_pepperdragon_bladder", 1), Ingredient("goldnugget",4)}, TECH.NONE, {builder_tag = "wildchild", atlas = "images/inventoryimages/wirra_whistles.xml", image = "wargs_bellow.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("hounds_fury", {Ingredient("um_gemologypalegem1", 1), Ingredient("goldnugget", 4), Ingredient("pickaxe",1)}, TECH.MAGIC_ONE, {builder_tag = "wildchild", atlas = "images/inventoryimages/wirra_whistles.xml", image = "hounds_fury.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("hounds_spite", {Ingredient("houndstooth", 5), Ingredient("moon_tree_blossom", 5), Ingredient("moonglass",3)}, TECH.MAGIC_ONE, {builder_tag = "wildchild", atlas = "images/inventoryimages/wirra_whistles.xml", image = "hounds_spite.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("glacial_howl", {Ingredient("um_gemologybluegem1", 1), Ingredient("um_rimeweed_itemflower", 1), Ingredient("goldnugget", 2)}, TECH.MAGIC_ONE, {builder_tag = "wildchild", atlas = "images/inventoryimages/wirra_whistles.xml", image = "glacial_howl.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("hounds_vengeance", {Ingredient("opalpreciousgem",1), Ingredient("moonglass", 4), Ingredient("moonrocknugget", 4) }, TECH.NONE, {builder_skill="allegiance_lunar_wirra_1", atlas = "images/inventoryimages/wirra_whistles.xml", image = "hounds_vengeance.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("hound_whistle_cleaning_kit", {Ingredient("greengem", 1), Ingredient("steelwool", 2), Ingredient("twigs", 6), Ingredient("spidergland", 6) }, TECH.MAGIC_TWO, {builder_tag = "wildchild", numtogive = 3, atlas = "images/inventoryimages/wirra_whistles.xml", image = "hounds_vengeance.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})



	AddRecipe2("wirra_bone_whip", {Ingredient("boneshard", 4), Ingredient("houndstooth", 4), Ingredient("rope", 3)}, TECH.SCIENCE_TWO, {builder_tag = "wildchild", atlas = "images/inventoryimages/wildchild_tools.xml", image = "bone_whip.tex"}, {"CHARACTER", "WEAPONS",})

	AddRecipe2("wirra_rimeweed_whip", {Ingredient("wirra_bone_whip", 1, nil, nil, "bone_whip.tex"), Ingredient("rimeweed_whip", 1), Ingredient("um_rimeweed_itemvine", 4)}, TECH.SCIENCE_TWO, {builder_tag = "wildchild", atlas = "images/inventoryimages/wildchild_tools.xml", image = "bone_rime_whip.tex"}, {"CHARACTER", "WEAPONS",})

	AddRecipe2("wirra_whistle_whip", {Ingredient("trap_fumarole", 4), Ingredient("fossil_piece", 2), Ingredient("goldnugget", 4), Ingredient("redgem", 1)}, TECH.SCIENCE_TWO, {builder_tag = "wildchild", atlas = "images/inventoryimages/wildchild_tools.xml", image = "whistle_whip.tex"}, {"CHARACTER", "WEAPONS",})

	AddRecipe2("wirra_icestaff", {Ingredient("boneshard", 4), Ingredient("houndstooth", 4), Ingredient("bluegem",1)}, TECH.SCIENCE_TWO, {builder_skill = "body_of_ice", atlas = "images/inventoryimages/wildchild_tools.xml", image = "wirra_bluestaff.tex"}, {"CHARACTER", "WEAPONS",})

	AddRecipe2("wirra_firestaff", {Ingredient("boneshard", 4), Ingredient("houndstooth", 4), Ingredient("redgem",1)}, TECH.SCIENCE_TWO, {builder_skill = "body_of_fire", atlas = "images/inventoryimages/wildchild_tools.xml", image = "wirra_redstaff.tex"}, {"CHARACTER", "WEAPONS",})

else

	AddRecipe2("houndstooth", { Ingredient(GLOBAL.CHARACTER_INGREDIENT.SANITY, 5), Ingredient(GLOBAL.CHARACTER_INGREDIENT.HEALTH, 10) }, TECH.NONE, {builder_skill = "body_2", atlas = nil, image = nil }, {"CHARACTER"})


	AddRecipe2("houndplush", { Ingredient("houndstooth", 2), Ingredient("lightbulb", 2), Ingredient("beardhair", 4), Ingredient("reviver", 1) }, TECH.NONE, {builder_tag = "wildchild", atlas = "images/inventoryimages/hound_plush.xml", image = "hound_plush.tex"}, {"CHARACTER", "WEAPONS"})

	AddRecipe2("houndplushice", {Ingredient("bluegem", 1), Ingredient("houndplush", 1, nil, nil, "hound_plush.tex"), Ingredient("um_rimeweed_itemvine", 3)}, TECH.NONE, {builder_tag = "wildchild", atlas = "images/inventoryimages/hound_plushies.xml", image = "hound_plush_ice.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("houndplushfire", {Ingredient("redgem", 1), Ingredient("houndplush", 1, nil, nil, "hound_plush.tex"), Ingredient("um_fyrite", 2)}, TECH.NONE, {builder_tag = "wildchild", atlas = "images/inventoryimages/hound_plushies.xml", image = "hound_plush_fire.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("houndplushhedge", {Ingredient("nightmarefuel", 1), Ingredient("petals", 3), Ingredient(GLOBAL.CHARACTER_INGREDIENT.HEALTH, 10)}, TECH.NONE, {builder_tag = "wildchild", atlas = "images/inventoryimages/hound_plushies.xml", image = "hound_plush_hedge.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})


	AddRecipe2("wargplush", {Ingredient("slurper_pelt", 5),  Ingredient("houndplush", 5, nil, nil, "hound_plush.tex")}, TECH.MAGIC_TWO, {builder_tag = "wildchild", atlas = "images/inventoryimages/hound_plushies.xml", image = "varg_plush.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("houndplushmutated_hedge", {Ingredient("moonglass", 12), Ingredient("moon_tree_blossom", 10), Ingredient("houndplushhedge", 4, nil, nil, "hound_plush_hedge.tex")}, TECH.NONE, {builder_skill = "allegiance_lunar_wirra_1", atlas = "images/inventoryimages/hound_plushies.xml", image = "hound_plush_mutated_hedge.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})


	AddRecipe2("wargs_disregard", {Ingredient("houndstooth", 4), Ingredient("mandrake", 1), Ingredient("spidergland",2)}, TECH.MAGIC_ONE, {builder_tag = "wildchild", atlas = "images/inventoryimages/wirra_whistles.xml", image = "wargs_disregard.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("hounds_respite", {Ingredient("livinglog", 1), Ingredient("mandrake", 1), Ingredient("spidergland",2)}, TECH.NONE, {builder_tag = "wildchild", atlas = "images/inventoryimages/wirra_whistles.xml", image = "hounds_respite.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("hounds_fury", {Ingredient("nitre", 5), Ingredient("goldnugget", 4), Ingredient("pickaxe",1)}, TECH.MAGIC_ONE, {builder_tag = "wildchild", atlas = "images/inventoryimages/wirra_whistles.xml", image = "hounds_fury.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("hounds_spite", {Ingredient("houndstooth", 5), Ingredient("moon_tree_blossom", 5), Ingredient("moonglass",3)}, TECH.MAGIC_ONE, {builder_tag = "wildchild", atlas = "images/inventoryimages/wirra_whistles.xml", image = "hounds_spite.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})

	AddRecipe2("hounds_vengeance", {Ingredient("opalpreciousgem",1), Ingredient("moonglass", 4), Ingredient("moonrocknugget", 4) }, TECH.NONE, {builder_skill="allegiance_lunar_wirra_1", atlas = "images/inventoryimages/wirra_whistles.xml", image = "hounds_vengeance.tex"}, {"CHARACTER", "WEAPONS", "MAGIC"})


	AddRecipe2("wirra_bone_whip", {Ingredient("boneshard", 4), Ingredient("houndstooth", 4), Ingredient("rope", 3)}, TECH.SCIENCE_TWO, {builder_tag = "wildchild", atlas = "images/inventoryimages/wildchild_tools.xml", image = "bone_whip.tex"}, {"CHARACTER", "WEAPONS",})

	AddRecipe2("wirra_rimeweed_whip", {Ingredient("wirra_bone_whip", 1, nil, nil, "bone_whip.tex"), Ingredient("bluegem", 1), Ingredient("livinglog", 2)}, TECH.SCIENCE_TWO, {builder_tag = "wildchild", atlas = "images/inventoryimages/wildchild_tools.xml", image = "bone_rime_whip.tex"}, {"CHARACTER", "WEAPONS",})

	AddRecipe2("wirra_whistle_whip", {Ingredient("trap_fumarole", 4), Ingredient("fossil_piece", 2), Ingredient("goldnugget", 4), Ingredient("redgem", 1)}, TECH.SCIENCE_TWO, {builder_tag = "wildchild", atlas = "images/inventoryimages/wildchild_tools.xml", image = "whistle_whip.tex"}, {"CHARACTER", "WEAPONS",})

	AddRecipe2("wirra_icestaff", {Ingredient("boneshard", 4), Ingredient("houndstooth", 4), Ingredient("bluegem",1)}, TECH.SCIENCE_TWO, {builder_skill = "body_of_ice", atlas = "images/inventoryimages/wildchild_tools.xml", image = "wirra_bluestaff.tex"}, {"CHARACTER", "WEAPONS",})

	AddRecipe2("wirra_firestaff", {Ingredient("boneshard", 4), Ingredient("houndstooth", 4), Ingredient("redgem",1)}, TECH.SCIENCE_TWO, {builder_skill = "body_of_fire", atlas = "images/inventoryimages/wildchild_tools.xml", image = "wirra_redstaff.tex"}, {"CHARACTER", "WEAPONS",})
end


--FurryEsk I just added it because it's needed for hounds love, and it's thematicaly cool, also panflute is dupable because you need it for  2 of her whistles
AddRecipe2("houndwhistle", { Ingredient("goldnugget", 2), Ingredient("nightmarefuel", 1), Ingredient(GLOBAL.CHARACTER_INGREDIENT.SANITY, 10) }, TECH.MAGIC_ONE, {builder_tag = "wildchild", atlas = nil, image = nil}, {"CHARACTER", "TOOLS", "MAGIC"})
AddRecipe2("hounds_love", { Ingredient("redgem", 1), Ingredient("houndwhistle", 1), Ingredient("reviver", 1)}, TECH.MAGIC_ONE, {builder_tag = "wildchild",  atlas = "images/inventoryimages/wirra_whistles.xml", image = "hounds_love.tex"}, {"CHARACTER", "TOOLS", "MAGIC"})
Recipe2("panflute",							{Ingredient("cutreeds", 5), Ingredient("mandrake", 2), Ingredient("rope", 1)},					TECH.MAGIC_TWO)


--[[AddRecipe2(
	"wildchild_houndmound",  --prefab name, also the default product
	{ Ingredient("boneshard", 6), Ingredient("houndplush", 1,"images/inventoryimages/hound_plush.xml",nil,"hound_plush.tex"), Ingredient("houndstooth", 8) },  --Ingredients
	TECH.SCIENCE_TWO,  --Research level
	{builder_tag = "wildchild", atlas = "images/inventoryimages/houndmound.xml", image = "houndmound.tex", placer = "hound_mound_placer"},  --Special config settings most important one will be placer for structures.
	{"CHARACTER", "STRUCTURES"}  --Filters
)--]]





-- I have made hound whistles that make custom sounds, and the code in the origial mod overides them, so I need to overide the overide to have my custom sounds come through
