

local table_wildchild_hound_quote = {
	--English
	["English"] = {"Return to Plush", "You're coming with me.", "This hound is someone else's.", "Command to Stay/Follow", "This hound won't sit still..", "Rest here..", "Time to wake up.", "It's not listening to me.."},
	--Simplified Chinese
	["Chinese S"] = {"返回毛绒", "你跟我来", "这只猎犬是别人的。", "命令留下/跟随", "这猎犬不会坐以待毙..", "在这里休息..", "起床时间到了。", "它不在听我说.."},
	--Traditional Chinese
	["Chinese T"] = {"變回玩偶", "你要跟我走。", "這隻獵犬是別人的。", "命令停留/跟隨", "這隻獵犬就是坐不住...", "在這裡休息...", "該醒來了。", "牠沒有在聽我說..."},
	--Russian
	["Russian"] = {"Вернуться к плюшу", "Ты пойдешь со мной.", "Это чужая собака.", "Командовать остаться/следовать", "Эта собака не сидит на месте..", "Отдыхай здесь..", "Время просыпаться.", "Не слушает меня.."},
	--Korean
	["Korean"] = {"인형으로 되돌리기", "나랑 같히 가자.", "이 사냥개는 내 사냥개가 아니야.", "머물게 하기/ 따라오게 하기", "그 얘가 가만히 있지 않아..", "편히 쉬럼..", "일어날 시간이야.", "내 말을 안 따라.."},
	--Japanese
	["Japanese"] = {"ぬいぐるみに戻る", "あなたは私と一緒に来ています。", "この猟犬は他人のものです。", "留まる/従う命令", "この猟犬はじっとしていられない..", "ここで休む..", "起きる時間。", "それは私の言うことを聞いていません.."},
	--German
	["German"] = {"Kehre zu Plüsch zurück", "Du kommst mit mir.", "Dieser Hund gehört jemand anderem.", "Befehl zum Bleiben/Folgen", "Dieser Hund wird nicht still sitzen..", "Ruhe dich hier aus..", "Zeit aufzuwachen.", "Es hört mir nicht zu.."},
	--French
	["French"] = {"Retour à Peluche", "Tu viens avec moi.", "Ce chien est à quelqu'un d'autre.", "Ordre de Rester/Suivre", "Ce chien ne restera pas assis..", "Repose ici..", "Heure de se réveiller.", "Il ne m'écoute pas.."},
	--Spanish
	["Spanish"] = {"Devolver a la Felpa", "Tú vendrás conmigo.", "Este sabueso es de alguien más.", "Comando para Permanecer/Seguir", "Este sabueso no se queda quieto..", "Descansa aquí..", "Hora de despertar.", "No me está escuchando"},
	--Latin American Spanish
	["Spanish LA"] = {"Volver a ser un peluche", "Vienes conmigo.", "Este sabueso es de alguien más.", "Ordenar quedarse/seguir", "Este sabueso no se queda quieto...", "Descansa aquí...", "Hora de despertar.", "No me está escuchando."},
	--Portuguese
	["Portuguese"] = {"Voltar para Pelúcia", "Você vem comigo.", "Este cão é de outra pessoa.", "Comando para Ficar/Seguir", "Este cão não vai ficar parado..", "Descanse aqui..", "Hora de acordar.", "Não está me ouvindo.."},
	--Italian
	["Italian"] = {"Ritorna a Peluche", "Tu vieni con me.", "Questo segugio è di qualcun altro.", "Comando di Restare/Seguire", "Questo segugio non starà fermo..", "Riposa qui..", "Ora di svegliarsi.", "Non mi sta ascoltando.."},
	--Irish
	["Irish"] = {"Fill ar ais go Plush", "Tá tú ag teacht liom.", "Is le duine eile an cú seo.", "Ordú Fan/Lean", "Ní shuíonn an cú seo go fóill..", "Slán anseo..", "Am chun múscail.", "Níl sé ag éisteacht liom saor in aisce.."},
	--Scottish Gaelic
	["Scottish Gaelic"] = {"Fill ar ais go Plush", "Tha thu a' tighinn còmhla rium.", "Is ann le cuideigin eile a tha an cù seo.", "Òrdugh fuireach/Lean", "Cha suidh an cù seo fhathast..", "Gabh fois an seo..", "Ùine airson dùsgadh.", "Chan eil e ag èisteachd rium an-asgaidh.."},
	--Finnish
	["Finnish"] = {"Palaa Plushiin", "Tulet kanssani.", "Tämä koira on jonkun muun.", "Komento Pysyä/Seurata", "Tämä koira ei istu paikallaan..", "Lepää täällä..", "Aika herätä.", "Se ei kuuntele mua.."},
	--Swedish
	["Swedish"] = {"Återgå till Plush", "Du följer med mig.", "Den här hunden är någon annans.", "Kommando för att Stanna/Följa", "Den här hunden kommer inte sitta still..", "Vila här..", "Dags att vakna.", "Den lyssnar inte på mig.."},
	--Polish
	["Polish"] = {"Powrót do Plusha", "Idziesz ze mną.", "Ten pies należy do kogoś innego.", "Polecenie Pozostania/Podążania", "Ten pies nie usiedzie w miejscu..", "Odpocznij tutaj..", "Czas wstawać.", "To mnie nie słucha.."},
	--Dutch
	["Dutch"] = {"Keer terug naar Pluche", "Jij gaat met mij mee.", "Deze hond is van iemand anders.", "Commando om te Blijven/Volgen", "Deze hond zit niet stil..", "Rust hier..", "Tijd om wakker te worden.", "Er wordt niet naar me geluisterd.."},
	--Romanian
	["Romanian"] = {"Reveniți la Plush", "Vii cu mine.", "Acest câine este al altcuiva.", "Comandă pentru a Rămâne/Urmări", "Acest câine nu va sta nemișcat...", "Odihneste-te aici..", "Timpul să te trezești.", "Nu ma asculta.."},
	--Hindi  --Note: The game is unable to represent this form of writing.
	["Hindi"] = {"आलीशान को लौटें", "तुम मेरे साथ आ रहे हो।", "यह कुत्ता किसी और का है।", "रहने/अनुसरण करने की आज्ञा", "ये कुत्ता अब भी नहीं बैठेगा..", "यहाँ आराम करो..", "उठने का समय हो गया।", "यह मेरी बात नहीं सुन रहा है.."},
	--Arabic  --Note: The game is unable to represent this form of writing.
--[[
	["Arabic"] = {"العودة إلى القطيفة", "أنت آت معي.", "هذا الكلب هو شخص آخر.", "الأمر بالبقاء / المتابعة", "هذا الكلب لن يجلس ساكنًا ..", "استرح هنا ..", "الوقت ليستيقظ.", "لا تستمع إلي .."},
--]]
	--Malay
	["Malay"] = {"Kembali ke Plush", "Awak ikut saya.", "Anjing ini milik orang lain.", "Perintah untuk Kekal/Ikuti", "Anjing ini tidak akan duduk diam..", "Rehat di sini..", "Masa untuk bangun.", "Ia tidak mendengar saya.."},
	--Bengali  --Note: The game is unable to represent this form of writing.
	["Bengali"] = {"প্লাস-এ ফেরত যান", "তুমি আমার সাথে আসছো।", "এই শিকারী শিকারী অন্য কারো.", "থাকার/অনুসরণ করার আদেশ", "এই হাউন্ড স্থির হয়ে বসবে না..", "এখানে বিশ্রাম..", "সময় ঘুম থেকে.", "আমার কথা শুনছে না.."},
	--Vietnamese
	["Vietnamese"] = {"Quay trở lại Sang Trọng", "Bạn sẽ đi với tôi.", "Con chó săn này là của người khác.", "Lệnh ở Lại/Theo dõi", "Con chó săn này sẽ không ngồi yên..", "Nghỉ ngơi tại đây..", "Thời gian để thức dậy.", "Nó không nghe tôi nói.."},
	--Filipino
	["Filipino"] = {"Bumalik sa Plush", "Sumama ka sa akin.", "Ang asong ito ay sa ibang tao.", "Utos na Manatili/Sumunod", "Ang asong ito ay hindi uupo..", "Pahinga ka dito..", "Oras na para gumising.", "Hindi ito nakikinig sa akin.."},
	--Turkish
	["Turkish"] = {"Peluş'a Dön", "Benimle geliyorsun.", "Bu tazı başkasının.", "Kalma/Takip Etme Komutu", "Bu tazı yerinde durmayacak..", "Burada dinlen..", "Uyanma zamanı.", "Beni dinlemiyor.."},
	--Ukrainian  --Note: The game is unable to represent this form of writing.
	["Ukrainian"] = {"Повернутися до Плюша", "Ти підеш зі мною.", "Ця чужа собака.", "Команда Залишатися/Cлідувати", "Ця собака не всидить на місці..", "Відпочивай тут..", "Час прокидатися.", "Не слухає мене.."},
	--Punjabi  --Note: The game is unable to represent this form of writing.
	["Punjabi"] = {"ਪਲੱਸ ’ਤੇ ਵਾਪਸ ਜਾਓ", "ਤੁਸੀਂ ਮੇਰੇ ਨਾਲ ਆ ਰਹੇ ਹੋ।", "ਇਹ ਸ਼ਿਕਾਰੀ ਕਿਸੇ ਹੋਰ ਦਾ ਹੈ।", "ਰਹਿਣ/ਪਾਲਣ ਲਈ ਹੁਕਮ", "ਇਹ ਸ਼ਿਕਾਰੀ ਚੁੱਪ ਨਹੀਂ ਬੈਠੇਗਾ..", "ਇੱਥੇ ਆਰਾਮ ਕਰੋ..", "ਜਾਗਣ ਦਾ ਸਮਾਂ.", "ਇਹ ਮੇਰੀ ਗੱਲ ਨਹੀਂ ਸੁਣ ਰਿਹਾ.."},
	--Dog(e)
	["Dog(e)"] = {"Make Smol", "Alley-oop!", "Not one of mine.", "Command to Stay/Follow", "This one has the zoomies..", "Nighty-night..", "There's no time to explain,\nfollow me-", "It's not listening to me.."},
}


local WILDCHILD_CONFIG = TUNING.WILDCHILD_CONFIG or {}
local WILDCHILD_CHARACTER = WILDCHILD_CONFIG.character or {}
local WILDCHILD_HOUNDS = WILDCHILD_CONFIG.hounds or {}
local TRAINED_HOUNDS = WILDCHILD_HOUNDS.trained or {}
local SUMMONED_HOUNDS = WILDCHILD_HOUNDS.summoned or {}

local function WildchildNumber(value, fallback)
	local number = GLOBAL.tonumber(value)
	return number ~= nil and number or fallback
end

local trained_hound_max_loyalty = WildchildNumber(TRAINED_HOUNDS.max_loyalty, 1)
local HOUND_LOYALTY_MAXTIME = TUNING.TOTAL_DAY_TIME * trained_hound_max_loyalty

local function GetWildchildLanguage()
	local config = TUNING.WILDCHILD_CONFIG
	return (config ~= nil and config.language) or WILDCHILD_CONFIG.language or "English"
end

local function GetHoundQuote(index)
	local language = GetWildchildLanguage()
	local quotes = table_wildchild_hound_quote[language] or table_wildchild_hound_quote.English
	return quotes[index]
end

local function ForceWildchildFollowerStopFollowing(follower)
	if follower == nil then
		return
	end

	-- Vanilla StopFollowing intentionally ignores never-expiring followers.
	follower.neverexpire = nil
	follower:StopFollowing()
end


local RETURN_TO_PLUSH = GLOBAL.Action({distance = 4, priority=4})  --Data is a table we can include parameters see previous excerpt from actions.lua
RETURN_TO_PLUSH.str = GetHoundQuote(1)  --Displayed text when this is the valid and highest priority action.
RETURN_TO_PLUSH.id = "RETURN_TO_PLUSH"  --String key for Actions Table.
RETURN_TO_PLUSH.fn = function(act)  --Code that runs.

	if act.target.components.follower and act.target.components.follower.leader == act.doer then  --Only able to command your own hounds.
		if act.target.prefab == "glacialhound" then
			act.doer.components.inventory:GiveItem(GLOBAL.SpawnPrefab("houndplushglacial"))

		elseif act.target.prefab == "lightninghound" then
			act.doer.components.inventory:GiveItem(GLOBAL.SpawnPrefab("houndplushlightning"))

		elseif act.target.prefab == "magmahound" then
			act.doer.components.inventory:GiveItem(GLOBAL.SpawnPrefab("houndplushmagma"))

		elseif act.target.prefab == "mutated_magmahound" then
			act.doer.components.inventory:GiveItem(GLOBAL.SpawnPrefab("houndplushmutated_magma"))

		elseif act.target.prefab == "sporehound" then
			act.doer.components.inventory:GiveItem(GLOBAL.SpawnPrefab("houndplushspore"))

		elseif act.target.prefab == "firehound" then
			act.doer.components.inventory:GiveItem(GLOBAL.SpawnPrefab("houndplushfire"))

		elseif act.target.prefab == "icehound" then
			act.doer.components.inventory:GiveItem(GLOBAL.SpawnPrefab("houndplushice"))

		elseif act.target.prefab == "hedgehound" then
			act.doer.components.inventory:GiveItem(GLOBAL.SpawnPrefab("houndplushhedge"))

		elseif act.target.prefab == "mutated_hedgehound" then
			act.doer.components.inventory:GiveItem(GLOBAL.SpawnPrefab("houndplushmutated_hedge"))

		elseif act.target.prefab == "mutatedhound" then
			act.doer.components.inventory:GiveItem(GLOBAL.SpawnPrefab("houndplushmutated"))

		else

			act.doer.components.inventory:GiveItem(GLOBAL.SpawnPrefab("houndplush"))
		end

		local target = act ~= nil and act.target or nil
		local doer = act ~= nil and act.doer or nil
		local follower = target ~= nil and target.components ~= nil and target.components.follower or nil
		local talker = doer ~= nil and doer.components ~= nil and doer.components.talker or nil
		local inventory = doer ~= nil and doer.components ~= nil and doer.components.inventory or nil

		if follower ~= nil and follower.leader == doer and inventory ~= nil then  --Only able to command your own hounds.
			ForceWildchildFollowerStopFollowing(follower)
			if talker ~= nil then
				talker:Say(GetHoundQuote(2))
			end
		else
			if talker ~= nil then
				talker:Say(GetHoundQuote(3))
			end
		end
	end

	return true

end


AddAction(RETURN_TO_PLUSH)

AddComponentAction("SCENE", "follower", function(inst, doer, actions, right)  --Right click a hound to edit its status.
	if right and inst ~= nil then
		if inst:HasTag("ForeverFriend") and not inst:HasTag("ForeverFriend_Auto") and inst.prefab ~= "hound" then
			table.insert(actions, RETURN_TO_PLUSH)
		end
	end
end)


local GIVE_LIFE = GLOBAL.Action({ rmb=true, priority=2 })  --Data is a table we can include parameters see previous excerpt from actions.lua
GIVE_LIFE.str = "Give Life (-30 health)"  --Displayed text when this is the valid and highest priority action.
GIVE_LIFE.id = "GIVE_LIFE"  --String key for Actions Table.
GIVE_LIFE.fn = function(act)
	local doer = act.doer
	local target = act.invobject
	local inventory = doer.components.inventory

	if doer.prefab ~= "wildchild" then
		return false
	end

	local removed_item = inventory:RemoveItem(target)
	if removed_item ~= nil and removed_item:IsValid() then
		removed_item:Remove()
	end
	doer.components.health:DoDelta(-50)
	inventory:GiveItem(GLOBAL.SpawnPrefab("houndplush"))
	return true
end
AddAction(GIVE_LIFE)

AddStategraphActionHandler("wilson", GLOBAL.ActionHandler(RETURN_TO_PLUSH, "doshortaction"))
AddStategraphActionHandler("wilson_client", GLOBAL.ActionHandler(RETURN_TO_PLUSH, "doshortaction"))

AddStategraphActionHandler("wilson", GLOBAL.ActionHandler(GIVE_LIFE, "doshortaction"))
AddStategraphActionHandler("wilson_client", GLOBAL.ActionHandler(GIVE_LIFE, "doshortaction"))



AddComponentAction("INVENTORY", "inventoryitem", function(inst, doer, actions, right)  --Right click a hound to edit its status.
	if inst.prefab == "houndplushmutated" then
		table.insert(actions, GIVE_LIFE)
	end

end)




local function AddDrop(inst, item, chance)
    if not GLOBAL.TheWorld.ismastersim then
        return
    end

    if inst.components.lootdropper then
        inst.components.lootdropper:AddChanceLoot(item, chance)
    end
end



---=======================================================================================================================---=======================================================================================================================
---=======================================================================================================================---=======================================================================================================================
---=======================================================================================================================---=======================================================================================================================

local function OnChangedLeader(inst, new, old)
	--ignore if new is nil, (always nil upon death)
	if new ~= nil then
		if new.prefab == "mutatedwarg" then
			inst.forcemutate = true
			inst.wargleader = new
			inst.components.follower:KeepLeaderOnAttacked()
		elseif new.prefab == "wildchild" and new.components.skilltreeupdater and new.components.skilltreeupdater:IsActivated("allegiance_lunar_wirra_2") then
			if inst.prefab == "hound" and inst:HasTag("ForeverFriend") then
				inst.forcemutate = true

			elseif inst.prefab == "hound" then
				if math.random(5) == 1 then
					inst.forcemutate = true
				else
					inst.forcemutate = nil
				end
			end
			inst.wargleader = new
			inst.components.follower:KeepLeaderOnAttacked()
			--inst:AddTag("ForeverFriend")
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

AddPrefabPostInit("hound", function(inst)--comeback-- adds debuffable to hounds
	if GLOBAL.TheWorld.ismastersim then
		if not inst.components.follower then
			inst:AddComponent("follower")
		end
		if inst.components.follower then
			inst.components.follower.OnChangedLeader = OnChangedLeader
			inst.SaveCorpseData = SaveCorpseData
		end
	end
end)



---=======================================================================================================================---=======================================================================================================================
---=======================================================================================================================---=======================================================================================================================
---=======================================================================================================================---=======================================================================================================================




local function OnTimerDoneLightning(inst, data)
    if data ~= nil and data.name == "electrify" then
        --inst:AddTag("preelectrified")
        inst.components.timer:StartTimer("unelectrify", TUNING.STALKER_FIRST_CHANNELERS_CD * 2)
        inst.count = 5 --The Count is supposed to give the players a warning before the aoe starts happenin
    end
    if data ~= nil and data.name == "unelectrify" then
        inst:RemoveTag("preelectrified")
        inst:RemoveTag("electrified")
        inst.components.timer:StartTimer("electrify", TUNING.STALKER_FIRST_CHANNELERS_CD * 2)
        inst.count = 0
    end
end

AddPrefabPostInit("lightninghound", function(inst)
	AddDrop(inst, "um_gemologyyellowgem2", 0.5)
	AddDrop(inst, "goldnugget", 1)
	AddDrop(inst, "goldnugget", 1)

	if not GLOBAL.TheWorld.ismastersim then return end

	inst.count = 5
	local old_projectile = inst.LaunchProjectile

	if inst.components.timer ~= nil then
		inst:ListenForEvent("timerdone", OnTimerDoneLightning)
	end

	inst.LaunchProjectile = function(inst, targetpos, ...)
		if inst.components.timer ~= nil then
			--print("addingt atg:", "preelectrified")
			inst:AddTag("preelectrified")
			inst.components.timer:StartTimer("unelectrify", TUNING.STALKER_FIRST_CHANNELERS_CD * 2)
		end

		return old_projectile(inst, targetpos, ...)
	end
end)



---=======================================================================================================================---=======================================================================================================================
---=======================================================================================================================---=======================================================================================================================
---=======================================================================================================================---=======================================================================================================================



local function AddHoundPostInit(fn)
	AddPrefabPostInitAny(function(inst)
		if inst and inst:HasTag("hound") or inst:HasTag("Warg") then  --Vargs cannot be trained.
			fn(inst)
		--	inst.OnSave = onsave  --Test code.  Note: Currently unused.
		--	inst.OnLoad = onload  --Hounds followers remember you when the server is reloaded, but don't run the 'startfollowing' code which gives them their buffs.
		end
	end)
end

-- Function to remove sanity aura
local removeSanityAura = function(inst)
	if inst.components.sanityaura then
		local aurafn_orig = inst.components.sanityaura.aurafn

		local aurafn_new = function(inst, observer)
			--Trained hounds will not cause players to go insane.
			--Wild hounds will not cause this player to go insane  --Note: This may be overpowered, but it is intended to make training hounds easier.
			if inst:HasTag("Warg") and observer:HasTag("hound") then
				return 0
			end

			if (inst:HasTag("trainedhound") or inst:HasTag("ex_trained") or observer:HasTag("hound")) then
				return 0
			end
			if aurafn_orig then
				return aurafn_orig(inst, observer)
			end
			return inst.components.sanityaura.aura
		end

		inst.components.sanityaura.aurafn = aurafn_new
	end
end

AddHoundPostInit(removeSanityAura)

local function determinlootchance(inst, data, hound)
	local chance = 0
	local follower = hound ~= nil and hound.components.follower or nil
	local leader = follower ~= nil and follower.leader or nil
	local leader_component = leader ~= nil and leader.components.leader or nil
	if leader == nil then
		return 0
	end
	if leader_component ~= nil and leader:HasTag("player") then
		for v, _ in pairs(leader_component.followers) do
			if v.prefab == "hound" then
				chance = chance + 0.05
			end
		end
	end
	return chance
end

local function OnLootDropped(inst, data, hound)
    if data ~= nil
        and data.loot ~= nil
        and data.loot.components.stackable ~= nil
        and inst.extralootsource ~= nil
        and inst.extralootsource:IsValid() then

        if (inst and data and hound) and math.random() <= determinlootchance(inst, data, hound) then
            data.loot.components.stackable:SetStackSize(data.loot.components.stackable:StackSize() + 1)
        end
    end
end

local function SpawnIce(inst)
    local x, y, z = inst.Transform:GetWorldPosition()
    local projectile = GLOBAL.SpawnPrefab("ice")
    local rot = (30*math.random(12))
    projectile.Transform:SetPosition(x, 0, z)
    --projectile.Transform:SetRotation(rot)
    --projectile.speed = 2
    --projectile.scale = 1 + math.random(0, 10) / 100 -- scale up sometimes.
end

local function Shockness(inst, x, y, z)
	x = x + math.random(-3, 3)
	z = z + math.random(-3, 3)

	GLOBAL.SpawnPrefab("electricchargedfx").Transform:SetPosition(x, 0, z)

	local targets = TheSim:FindEntities(x, y, z, 1, {"_health"}, { "hound", "warg", "INLIMBO", "notarget", "noattack", "flight", "invisible", "wall", "player", "companion", "playerghost" }) --Todo, make it shock other things?

	for k, v in pairs(targets) do
		if v.components.health ~= nil and not v.components.health:IsDead() then
			if not (v.components.inventory ~= nil and v.components.inventory:IsInsulated()) then
				if not v:HasTag("electricdamageimmune") then
					local insulated = (v:HasTag("electricdamageimmune") or
						(v.components.inventory ~= nil and v.components.inventory:IsInsulated()))

					local mult = not insulated
						and TUNING.ELECTRIC_DAMAGE_MULT + TUNING.ELECTRIC_WET_DAMAGE_MULT * (v.components.moisture ~= nil and v.components.moisture:GetMoisturePercent() or (v:GetIsWet() and 1 or 0))
						or 1

					local damage = -TUNING.lightning_hound_aura_damage * mult

					if v.sg ~= nil and not v.sg:HasStateTag("nointerrupt") and not insulated and ((math.random(TUNING.lightning_hound_stun_chance) <= 3 and not v:HasTag("epic")) or (math.random(TUNING.lightning_hound_stun_chance) == 1 and v:HasTag("epic") )) then
						v.sg:GoToState("electrocute")
					end

					v.components.health:DoDelta(damage, nil, inst.prefab, nil, inst) --From the onhit stuff...
				end
			end
		end
	end
end


local function Spark(inst)
    if inst:HasTag("preelectrified") and not inst.sg:HasStateTag("dying") then
        local x, y, z = inst.Transform:GetWorldPosition()

        local x1 = x + math.random(-0.5, 0.5)
        local z1 = z + math.random(-0.5, 0.5)
        GLOBAL.SpawnPrefab("electricchargedfx").Transform:SetPosition(x1, 0, z1)

        GLOBAL.SpawnPrefab("sparks").Transform:SetPosition(x1, 0 + 0.25 * math.random(), z1)
        if inst.count == 0 then
            if not inst:HasTag("electrified") then
                inst:AddTag("electrified")
            end
            for k = 1, 3 do
                Shockness(inst, x, y, z)
            end
        else
            inst.count = inst.count - 1
        end
    end
end

local function onextinguish(inst)
    if inst.components.fueled ~= nil then
        inst.components.fueled:InitializeFuelLevel(0)
    end
end

local function ontakefuel(inst)
    inst.SoundEmitter:PlaySound("dontstarve/common/fireAddFuel")
end


local function updatefuelrate(inst)
    if inst.prefab == "mutated_magmahound" then
        inst.components.fueled.rate = TheWorld.state.israining and inst.components.rainimmunity == nil and 1 + TUNING.COLDFIRE_RAIN_RATE * TheWorld.state.precipitationrate or 1
    else
        inst.components.fueled.rate = TheWorld.state.israining and inst.components.rainimmunity == nil and 1 + TUNING.CAMPFIRE_RAIN_RATE * TheWorld.state.precipitationrate or 1
    end
end

local function onupdatefueled(inst)
    if inst.components.burnable ~= nil and inst.components.fueled ~= nil then
        updatefuelrate(inst)
        inst.components.burnable:SetFXLevel(inst.components.fueled:GetCurrentSection(), inst.components.fueled:GetSectionPercent())
    end
end

local function onfuelchange(newsection, oldsection, inst)
    if newsection <= 0 then
        inst.components.burnable:Extinguish()
        inst.AnimState:PlayAnimation("shock_pst")
    else
        if not inst.components.burnable:IsBurning() then
            updatefuelrate(inst)
            inst.components.burnable:Ignite()
        end
        --inst.AnimState:PlayAnimation("idle_loop")
        inst.components.burnable:SetFXLevel(newsection, inst.components.fueled:GetSectionPercent())
    end
end


local function AddPlanarDamage(inst)
    local owner = inst.components.follower.leader
    if owner == nil then
        return
    end
    if owner.components.skilltreeupdater and owner.components.skilltreeupdater:IsActivated("body_of_fire") then
        if inst.prefab == "mutated_magmahound" or inst.prefab == "firehound" or inst.prefab == "magmahound" then
            inst:AddComponent("planardamage")
            inst.components.planardamage:SetBaseDamage(TUNING.flame_wirra_hound_planar_damage)
            inst:AddComponent("planardefense")
            inst.components.planardefense:SetBaseDefense(TUNING.flame_wirra_hound_planar_defence)
        end
    end
end

local function ForceMutation(inst, leader)
    if inst.prefab == "hound" and inst:HasTag("ForeverFriend") then
        inst.forcemutate = true
        inst.wargleader = leader
        inst.components.follower:KeepLeaderOnAttacked()
        --inst:AddTag("ForeverFriend")
    elseif inst.prefab == "hound" then
        if math.random(5) == 1 then
            inst.forcemutate = true
        else
            inst.forcemutate = nil
        end
        inst.wargleader = leader
        inst.components.follower:KeepLeaderOnAttacked()
        --inst:AddTag("ForeverFriend")
    end
end

local function AddForeverFriend(inst)
    if inst.prefab == "mutatedhound" then
        inst:AddTag("ForeverFriend")
    end
end

local function IsHostile(e)
	-- Webber's spiders
	if
		e.components.follower and e.components.follower.leader ~= nil and
		e.components.follower.leader:HasTag("player")
	then
		return false
	end

	return e:HasTag("hostile")
end


local function endTargetIsVailAndHound(e)
	if e.components.combat.target ~= nil and e.components.combat.target:IsValid() then
		if e.components.combat.target:HasTag("hound") then
			return true
		else
			return false
		end
	else
		return false
	end
end

local makeHoundFriend = function(inst)
	local leader

	if not inst.components.debuffable then
        inst:AddComponent("debuffable")
    end

	if inst.components.follower then
    	leader = inst.components.follower.leader
	else
		inst:AddComponent("follower")
	end

    local function AddSkillsHounds(inst, leader)
		if leader and leader.components.skilltreeupdater and leader.components.skilltreeupdater:IsActivated("leader_3") then
			if  inst.prefab == "hound" or inst.prefab == "mutatedhound" and leader ~= nil and leader.components.skilltreeupdater ~= nil then
				if inst._hound_onhitother == nil then
					inst._hound_onhitother = function(hound, data)
						local target = data ~= nil and data.target or nil
						if target ~= nil and target.components.lootdropper ~= nil and target.extralootsource ~= inst then
							if target._hound_loot_listener ~= nil then
								target:RemoveEventCallback("loot_prefab_spawned", target._hound_loot_listener)
							end
							target._hound_loot_listener = function(lootdropper, lootdata)
								OnLootDropped(lootdropper, lootdata, inst)
							end
							target.extralootsource = inst
							target:ListenForEvent("loot_prefab_spawned", target._hound_loot_listener)
						end
					end
				end

				if leader.components.skilltreeupdater:IsActivated("leader_3") then
					inst:ListenForEvent("onhitother", inst._hound_onhitother)
				else
					inst:RemoveEventCallback("onhitother", inst._hound_onhitother)
				end
			end

			if inst.prefab == "firehound"
				and leader ~= nil
				and leader.components.skilltreeupdater ~= nil
				and leader.components.skilltreeupdater:IsActivated("leader_3")
				and not inst:HasTag("cooker")
				and inst.components.cooker == nil then
				inst:AddTag("cooker")
				inst:AddComponent("cooker")
				inst.components.combat.externaldamagemultipliers:SetModifier(inst, 0.5)
				inst:ListenForEvent("onattackother", function(inst)
						GLOBAL.SpawnPrefab("magmahound_explod_fx"):SetFXOwner(inst)

						if inst.SoundEmitter ~= nil then
							inst.SoundEmitter:PlaySound("dontstarve/common/blackpowder_explo")
						end
				end)
			end

			if inst.prefab == "icehound" then
				inst.components.combat.externaldamagemultipliers:SetModifier(inst, 0.5)
				inst:ListenForEvent("onattackother", function(inst)
					GLOBAL.SpawnPrefab("mutatedmagmahound_explod_fx"):SetFXOwner(inst)

					if inst.SoundEmitter ~= nil then
						inst.SoundEmitter:PlaySound("dontstarve/common/blackpowder_explo")
					end
				end)
			end

			if inst.prefab == "lightninghound" then
				inst:DoPeriodicTask(0.25, Spark)
			end

			if inst.prefab == "magmahound" then
				if leader ~= nil
				and leader.components.skilltreeupdater ~= nil
				and leader.components.skilltreeupdater:IsActivated("leader_3")
				and inst.components.fueled == nil then
					inst:AddComponent("fueled")
					inst.components.fueled.maxfuel = TUNING.COLDFIRE_FUEL_MAX
					inst.components.fueled.secondaryfueltype = GLOBAL.FUELTYPE.CHEMICAL
					inst.components.fueled.accepting = true
					inst.components.fueled:SetSections(4)
					inst.components.fueled:SetTakeFuelFn(ontakefuel)
					inst.components.fueled:SetUpdateFn(onupdatefueled)
					inst.components.fueled:SetSectionCallback(onfuelchange)
					inst.components.fueled:InitializeFuelLevel(0)
					inst:AddComponent("burnable")
					--inst.components.burnable:SetFXLevel(2)
					inst.components.burnable:AddBurnFX("campfirefire", GLOBAL.Vector3(0, 0, 0), "firefx", true, nil, true)
					inst:ListenForEvent("onextinguish", onextinguish)
					--GLOBAL.Action({distance = 2})
				end
			end

			if inst.prefab == "mutated_magmahound" then
				if leader ~= nil
				and leader.components.skilltreeupdater ~= nil
				and leader.components.skilltreeupdater:IsActivated("leader_3")
				and inst.components.fueled == nil then
					inst:AddComponent("fueled")
					inst.components.fueled.maxfuel = TUNING.COLDFIRE_FUEL_MAX
					inst.components.fueled.secondaryfueltype = GLOBAL.FUELTYPE.CHEMICAL
					inst.components.fueled.accepting = true
					inst.components.fueled:SetSections(4)
					inst.components.fueled:SetTakeFuelFn(ontakefuel)
					inst.components.fueled:SetUpdateFn(onupdatefueled)
					inst.components.fueled:SetSectionCallback(onfuelchange)
					inst.components.fueled:InitializeFuelLevel(0)
					inst:AddComponent("burnable")
					--inst.components.burnable:SetFXLevel(2)
					inst.components.burnable:AddBurnFX("coldfirefire", GLOBAL.Vector3(0, 0, 0), "firefx", true, nil, true)
					inst:ListenForEvent("onextinguish", onextinguish)
				--GLOBAL.Action({distance = 2})
				end
			end
		end
	end

    local function OnLeaderActivateSkill(leader, data)
		if data ~= nil and data.skill == "leader_3" then
			AddSkillsHounds(inst, leader)
		end

		if data ~= nil and data.skill == "body_of_fire" then
			AddPlanarDamage(inst)
		end

		if data ~= nil and data.skill == "allegiance_lunar_wirra_2" then
			ForceMutation(inst, leader)
			AddForeverFriend(inst)
		end

	end


	-- Hello FurryEsk! As you can see I changed a few things, for one I basicaly just made configs useless, and most importently HP regen was removed.
	-- I removed it because I put the control into the players hands with hounds respite, making HP regen redunent.
	-- also with physiscs, I made it that way because when I played with friends, hounds would get in the way, in combats and day to day life!
    local function OnStartFollowing2(inst, data)
		inst:DoTaskInTime(0, function ()


			if data and inst.components.follower and data.leader then
				AddSkillsHounds(inst, data.leader)
				AddPlanarDamage(inst)
				data.leader:ListenForEvent("onactivateskill_server", OnLeaderActivateSkill)
				if data.leader.components.skilltreeupdater and data.leader.components.skilltreeupdater:IsActivated("leader_2") then
					if inst.components.follower then inst.components.follower.maxfollowtime = HOUND_LOYALTY_MAXTIME*2 end
				end
			end

			if inst.prefab == "mutatedhound" and data and data.leader and data.leader.components.skilltreeupdater:IsActivated("allegiance_lunar_wirra_2") then
				inst:AddTag("ForeverFriend")
			end


			if inst:HasTag("ForeverFriend") then
				local owner = inst.components.follower.leader
				local skilltreenumbhealth = 0.75

				if inst.prefab == "icehound" or inst.prefab == "firehound" or inst.prefab == "sporehound" or inst.prefab == "lightninghound" then
					inst.components.health:SetMaxHealth(TUNING.elemental_hound_health) --FurryEsk These hounds are more expensive, so I think they should just be better

				elseif inst.prefab == "hound" or inst.prefab == "mutatedhound" then
					inst.components.health:SetMaxHealth(TUNING.hound_Health)
				elseif inst.prefab == "glacialhound" or inst.prefab == "magmahound" or inst.prefab == "warglet" or inst.prefab == "mutated_magmahound" then
					inst.components.health:SetMaxHealth(TUNING.warglet_health)--FurryEsk, with default Config, GlacialHounds haave like, 2k HP
				end

				if (inst.prefab == "icehound" or inst.prefab == "firehound") and owner.components.skilltreeupdater:IsActivated("leader_3") then
					inst.components.combat.externaldamagemultipliers:SetModifier(inst, 0.75)
				else
					inst.components.combat.externaldamagemultipliers:SetModifier(inst, 1)
				end

				inst.components.combat.externaldamagemultipliers:SetModifier(inst, 1)

				inst:AddTag("NOBLOCK")
				inst.Physics:SetCollisionGroup(GLOBAL.COLLISION.FLYERS)
				inst.Physics:SetCollisionMask(GLOBAL.COLLISION.WORLD, GLOBAL.COLLISION.FLYERS)

				inst.components.health:StopRegen()

				--inst.components.health:SetAbsorptionAmount(0)

				inst.components.combat.damagemultiplier = 1
			else

			end
		end)
    end

	local function OnStopFollowing(inst)
		if leader ~= nil then
			leader:RemoveEventCallback("onactivateskill_server", OnLeaderActivateSkill)
		end
	end


    local function task(inst)  --This Can be used to keep a hound loyal 'forever', meaning until the game is exited.
		if inst:HasDebuff("wargs_disregard_buff") or inst:HasDebuff("wargs_disregard_d_buff") then
			--print("HAS BUFF WARG")
			inst.components.combat:SetTarget(nil)
		end

		local owner = inst.components.follower.leader
		if owner == nil then
			return
		end

		--print(inst.components.follower:GetLoyaltyPercent())
		if owner.components.skilltreeupdater and owner.components.skilltreeupdater:IsActivated("leader_2") then
			if inst.components.follower:GetLoyaltyPercent() <= 0.5 and not inst:HasTag("ForeverFriend") then
				if inst.components.eater then  --Reset diet, but only if the hound has one and it was changed.
					inst.components.eater:SetDiet({ GLOBAL.FOODTYPE.MEAT }, { GLOBAL.FOODTYPE.MEAT })
				end
			elseif inst.components.follower:GetLoyaltyPercent() > 0.5 and not inst:HasTag("ForeverFriend") then
				if inst.components.eater then  --Hounds that lack an eater component shouldn't be changed.  (e.g. Clay hounds.)
					inst.components.eater:SetDiet({ nil }, { nil })  --ForeverFriend hounds will not eat off the ground or accept extra food.
				end
			end
		end



		if owner.components.skilltreeupdater and owner.components.skilltreeupdater:IsActivated("leader_3") then
			for v ,_ in pairs(owner.components.leader.followers) do
				local count = 0

				if v.prefab == "glacialhound" and count < 1 then
					v:AddTag("_pull_aggro")
					count = count + 1
				end

			end
		end

		if inst.prefab == "glacialhound" then
			local x, y, z = inst.Transform:GetWorldPosition()
			local enemies = TheSim:FindEntities(x, y, z, 15, { "_combat", "_health" }, { "hound", "warg", "INLIMBO", "notarget", "noattack", "flight", "invisible", "wall", "player", "companion" })
			local allies = TheSim:FindEntities(x, y, z, 15, { "hound", "warg", "INLIMBO", "notarget", "noattack", "flight", "invisible", "wall", "player", "companion" })
			for i, e in pairs(enemies) do
				if owner.components.skilltreeupdater and owner.components.skilltreeupdater:IsActivated("leader_3") and not owner.components.skilltreeupdater:IsActivated("allegiance_lunar_wirra_1") then
					if (inst:HasTag("_pull_aggro") and IsHostile(e) ~= false and e ~= allies) or endTargetIsVailAndHound(e) then
						if e.prefav ~= "crawlinghorror" or e.prefav ~= "terrorbeak" or e.prefav ~= "dreadeye" or e.prefav ~= "creepingfear" then
							e.components.combat:SetTarget(inst)
							--e._focusatktime = GLOBAL.GetTime() + 5
						end
					end
				elseif owner.components.skilltreeupdater and owner.components.skilltreeupdater and owner.components.skilltreeupdater:IsActivated("leader_3") then
					if (inst:HasTag("_pull_aggro") and IsHostile(e) ~= false and e ~= allies) or endTargetIsVailAndHound(e) then
						e.components.combat:SetTarget(inst)
						--e._focusatktime = GLOBAL.GetTime() + 5
					end
				end
			end
		end
	end


    local function DrainLeaderSanity(inst)
		local owner = inst.components.follower.leader
		if owner ~= nil and owner.components.sanity ~= nil then
			if owner.components.skilltreeupdater then
				if not inst:HasTag("HedgeHound") then
					owner.components.sanity:DoDelta(-15)
				elseif owner.components.skilltreeupdater:IsActivated("leader_3") and inst:HasTag("HegdeHound") then
					local houndcount = owner.components.leader:CountFollowers("hound")
					for v ,_ in pairs(owner.components.leader.followers) do
						v.components.health:DoDelta(300/houndcount)
					end
					owner.components.sanity:DoDelta(-5)
				else
					owner.components.sanity:DoDelta(-5)
				end
			end
		end
	end

    local function OnKilledOther(inst, data)
        if data ~= nil and data.victim then
            local victim = data.victim
            local owner = inst.components.follower.leader
            if victim.prefab == "creepingfear"  then
                if owner and owner:HasTag("wildchild") and owner.components.skilltreeupdater:IsActivated("allegiance_lunar_wirra_1") then
                    owner.components.sanity:DoDelta(25)
                end
            elseif victim.prefab == "dreadeye"  then
                if owner and owner:HasTag("wildchild") and owner.components.skilltreeupdater:IsActivated("allegiance_lunar_wirra_1") then
                    owner.components.sanity:DoDelta(10)
                end
            elseif victim:HasTag("shadow") and victim.sanityreward ~= nil then
                if owner and owner:HasTag("wildchild") and owner.components.skilltreeupdater:IsActivated("allegiance_lunar_wirra_1") then
                    owner.components.sanity:DoDelta(victim.sanityreward * 0.5)
                end
            end
            if owner and owner:HasTag("wildchild") and owner.components.skilltreeupdater:IsActivated("leader_3") then
                for v ,_ in pairs(owner.components.leader.followers) do
                    if v.prefab == "sporehound" then-- this needs to be reworked
                        v.components.health:DoDelta(100)
                    else

                    end
                end
            end
        end
    end

    inst.addon_task = inst:DoPeriodicTask(0, task)

	local combat = inst.components ~= nil and inst.components.combat or nil
	inst:ListenForEvent("startfollowing", OnStartFollowing2)
	inst:ListenForEvent("stopfollowing", OnStopFollowing)
	inst:ListenForEvent("killed", OnKilledOther)
    inst:ListenForEvent("death", DrainLeaderSanity)

	local attacked_method = combat.GetAttacked_Internal ~= nil and "GetAttacked_Internal" or "GetAttacked"
	local oldGetAttacked = combat[attacked_method]
	if oldGetAttacked == nil then
		return
	end

	combat[attacked_method] = nil-- I couldn't change a global so I set it to nil, surely nothing will go wrong!

    local oldGetAttacked = inst.components.combat.GetAttacked_Internal  --Limit the damage a trained hound can take, to prevent inst-death to larger mobs.
	inst.components.combat.GetAttacked_Internal = function(self, attacker, damage, weapon, stimuli, spdamage, ...)
		if inst:HasTag("ForeverFriend") or inst:HasTag("trainedhound") then
			local owner = inst.components.follower.leader
			local skilltreenumb = 0
			local num = 0.6
			local add = 0
            local percent = 1
			local reduction = 0

			if attacker.components.debuffable then
				if attacker.components.debuffable:HasDebuff("bone_whip_weaken") then
					add = 0.1
				end
			end

			-- Hello FurryEsk! as you can see I chaged how hounds reduce damage. The reason for this is because, the damage cap didn't provide enough protection
			-- to hounds over all, and straight % damage reduction was either to strong or to weak depending on the situation, I felt there was little
			-- imbetween, so I opted for this. a dynamic DR that has the best of both worlds where a hound doesn't get mauled by spiders or bosses, or lives for WAY to long
			if owner.components.skilltreeupdater then
				if owner.components.skilltreeupdater:IsActivated("leader_4") then
					skilltreenumb = 0.15
				end
				if inst:HasTag("ForeverFriend") or inst:HasTag("trainedhound") then

					if damage > 200 then
						percent = 1
					else
						percent = damage/200
					end

					if inst:HasTag("ForeverFriend") and inst.components.health ~= nil then
						reduction = GLOBAL.Lerp(TUNING.hound_absorbtion + add, num + skilltreenumb, percent)
						--print("reduction: ",reduction, "percent:", percent)
					else
						reduction = GLOBAL.Lerp(TUNING.hound_absorbtion + add - 0.1, num + skilltreenumb- 0.1, percent)
					end
				end
			end
            return oldGetAttacked(self, attacker, damage * (1 - reduction), weapon, stimuli, spdamage, ...)
		else
			return oldGetAttacked(self, attacker, damage, weapon, stimuli, spdamage, ...)
		end
	end
end

AddHoundPostInit(makeHoundFriend)

