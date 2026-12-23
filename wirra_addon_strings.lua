local STRINGS = GLOBAL.STRINGS

if TUNING.UM_ENABLED then
	local variables = GLOBAL.rawget(GLOBAL.TUNING, "DSTU") ~= nil
	STRINGS.UI.HUD.UM_VETSKULL.WILDCHILD = "- The lower health you are, food gives less or even a negative value."
	STRINGS.CHARACTER_NAMES.wildchild = "WildChild"
end

--STRINGS.SKILLTREE.WOLFGANG
STRINGS.SKILLTREE.PANELS.BODY = "BODY"
STRINGS.SKILLTREE.PANELS.WHIP = "WHIP"
STRINGS.SKILLTREE.PANELS.WHISTLE = "TOOLS"
STRINGS.SKILLTREE.PANELS.LEADER = "TRAINING"
STRINGS.SKILLTREE.PANELS.ALTER = "ALTER"

--Heya FurryEsk! I hope you find these ideas cool or enjoyable, because I very much do, I have a world that over 400 days with her with this skilltree
STRINGS.SKILLTREE.WILDCHILD = {
	--FurryEsk My Idea with the Body perks 1-3 was to give the impression she's become more of a *hound*
	-- Hungrier, able to eat more things, and offering downsides to compensate for the strong upsides!
	BODY_1_TITLE = "Rapacious Hound",
	BODY_1_DESC = "Gain the ability eat monster and spoiled foods with no penalty, but you become a monster. If your hunger falls below 50%, Wirra will periodically eat an item random edible thing in her inventory.",

	BODY_2_TITLE = "Bottomless Glut",
	BODY_2_DESC = "Set your max hunger to 300, when you eat food, gain sanity equal to 10% of the hunger it gives, but if hunger falls below 50% you slow down.",

	BODY_3_TITLE = "Your attacks take 75% of the time to execute, increase your hunger drain by 25%",
	BODY_3_DESC = "Hounds Haste",


	BODY_LOCK_ICE = "Kindred of Flame or Leader of the Pack is not unlocked. Have two body skills selected",
	BODY_LOCK_FIRE = "One of Ice or Leader of the Pack is not unlocked. Have two body skills selected",
	BODY_LOCK_VARG = "One of Ice or Kindred of Flame is not unlocked. Have two body skills selected",

	--FurryEsk These ones are kinda like a "chose your flavor of wirra" and pick a play style which I think I achieved.
	BODY_ICE_TITLE = "One of Ice",
	BODY_ICE_DESC = "Your body has become like an ice hound, You are now immune to being frozen in place, your inventory now slows the spoilage of things within it.",

	BODY_FIRE_TITLE = "Kindred of Flame",
	BODY_FIRE_DESC = "Your body is akin to a fire hound, you are now immune to fire, fire like hounds deal bonus planar damage, ALL benefits and downside you get from being cold are now flipped.",

	BODY_VARG_TITLE = "Leader of the Pack",
	BODY_VARG_DESC = "Your body has become more akin to a Varg, Hound Plush summon limit is 1 greater buffs applied to hounds are stronger, gain 25 max hp.",

	BASIC_LOCK = "Unlock one of the Hound Aspects.",

	--FurryEsk These ones are to give the player more control over the unruly hounds/buff them. Hounds Potential is my favorite of them
	LEADER_1_TITLE = "Rallying Bark",
	LEADER_1_DESC = "Hounds' will do stacking damage for as long as you are attacking.",

	LEADER_2_TITLE = "Focused Hunt",-- FurryEsk Maybe this should be base kit? idk I think it being apart of the skilltree is neat
	LEADER_2_DESC = "Hounds' will always attack the same target you are. hounds loyalty time is doubled, hounds won't eat food if they've been feed enough",

	LEADER_3_TITLE = "Hounds Potential",
	LEADER_3_DESC = "You shows hounds' their true potential, giving them new abilities.",

	LEADER_4_TITLE = "Hounds Fortitude",
	LEADER_4_DESC = "Hounds' will block even more damage the stronger the hit is.",

	--FurryEsk Haha Terraria Summoner go burr, I like whips they're fun, and Wirra is a hound, and hounds like bones. BONE WHIPS!!!
	WHIP_1_TITLE = "Siphon Soul",
	WHIP_1_DESC = "When you uses a bone whip and it cracks, drain your health to heal all nearby hounds.",

	WHIP_2_TITLE = "Take Their Pain",
	WHIP_2_DESC = "When you uses a bone whip and it cracks, drain your sanity to heal all nearby hounds.",

	WHIP_3_TITLE = "Bones Break Bones",
	WHIP_3_DESC = "When you uses a bone whip and it cracks, the target deal less damage.",

	WHIP_4_TITLE = "Bone's crack",
	WHIP_4_DESC = "When you uses a bone whip and it cracks, the target takes more damage",

	WHIP_5_TITLE = "Finesse",
	WHIP_5_DESC = "Increase the chance of Bone Whips snapping every time bone whips doesn't snap.",

	WHISTLE_0_TITLE = "Professional Doggy Paddler",
	WHISTLE_0_DESC = "Gain the ability to pick up and equip items, and the ability to work and fight while swimming.",

	WHISTLE_1_TITLE = "Whistles Moral",-- COMBINE THIS WITH
	WHISTLE_1_DESC = "Hound whistles played by you give nearby survivors sanity.",

	WHISTLE_2_TITLE = "Whistles Haste",-- COMBINE WITH WHISTLES EASE
	WHISTLE_2_DESC = "Hound whistles played by you have half the cooldown.",

	WHISTLE_3_TITLE = "Whistles Ease",
	WHISTLE_3_DESC = "Hound whistles played by you drain less stats.",

	WHISTLE_4_TITLE = "Whistles Durability",
	WHISTLE_4_DESC = "Hound whistles played by you drain less durability.",

	WHISTLE_5_TITLE = "Whistles Ring",
	WHISTLE_5_DESC = "Hound whistles played by you affect hounds longer.",

	WHISTLE_6_TITLE = "Whistles Strength",
	WHISTLE_6_DESC = "Hounds whistles buffs are more potent.",

	LUNAR_LOCK = "Have 3 skill tree perks selected",
	LUNAR_LOCK_2 = "Have killed celestial champion.",

	-- FurryEsk Hello! These were a pain to make, but I think they're cool! hounds dying then having a chance to become mutated hounds are fun and fiberglass hounds are a pun
	LUNAR_1_TITLE = "Vengeance",
	LUNAR_1_DESC = "Alter has seen your pain; the shadows will feel your pack's fury. Gain the ability to craft Vengeance, Gain the ability to mutate Briar Hounds.",

	LUNAR_2_TITLE = "Alters Gift",
	LUNAR_2_DESC = "Alter has seen your pain; They can never leave you. if a hound dies around you, they will mutate and become part of your family...",

}

local RAHH = "\n󰀕Can craft more complex hound plushies \n󰀕Enjoys bones  \n󰀕Atrophied \n󰀕Finds it hard to enjoy things without family"
if TUNING.UM_ENABLED ~= nil then -- Things will act differently in UM
	STRINGS.SKILLTREE.WILDCHILD.LUNAR_2_DESC = "Alter has seen your pain; They can never leave you. if a hound dies around you, they will mutate and become part of your family... forever. 󰀕 Gain the ability to mutate Magma Varglets."
	STRINGS.SKILLTREE.WILDCHILD.BODY_ICE_DESC = "Your body has become like an ice hound, You are now immune to being frozen in place, your inventory now slows the spoilage of things within it. 󰀕 Freezing doesn't cause max health loss, gain immunity to snowstorms, and you can dig up snow piles with no penalty."
	STRINGS.SKILLTREE.WILDCHILD.BODY_FIRE_DESC = "Your body is akin to a fire hound, you are now immune to fire, fire like hounds deal bonus planar damage, ALL benefits and downside you get from being cold are now flipped. 󰀕 Over heating doesn't cause max health loss and gain immunity to smog."
	STRINGS.CHARACTER_DESCRIPTIONS.wildchild = STRINGS.CHARACTER_DESCRIPTIONS.wildchild..RAHH
end



STRINGS.RECIPE_DESC.HOUNDSTOOTH = "When you despretly need something sharp."

GLOBAL.STRINGS.NAMES.HOUNDPLUSHICE = "Ice Hound Plush"
STRINGS.RECIPE_DESC.HOUNDPLUSHICE = "When you need them to be chill."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HOUNDPLUSHICE = "You know the Deal by now."

GLOBAL.STRINGS.NAMES.HOUNDPLUSHFIRE = "Fire Hound Plush"
STRINGS.RECIPE_DESC.HOUNDPLUSHFIRE = "When there is fire, it's probably Willow still."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HOUNDPLUSHFIRE = "Willow really likes them."

GLOBAL.STRINGS.NAMES.HOUNDPLUSHHEDGE = "Briar Hound Plush"
STRINGS.RECIPE_DESC.HOUNDPLUSHHEDGE = "When you quickly need a friend."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HOUNDPLUSHHEDGE = "I'm sure wormwood would like them"

GLOBAL.STRINGS.NAMES.HOUNDPLUSHMUTATED_HEDGE = "Fiberglass Hound Plush"
STRINGS.RECIPE_DESC.HOUNDPLUSHMUTATED_HEDGE = "Remove her tainted touch"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HOUNDPLUSHMUTATED_HEDGE = "Wirra may have gone off the deep end with this one..."

GLOBAL.STRINGS.NAMES.MUTATED_MAGMAHOUND = "Fiberglass Hound"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUTATED_MAGMAHOUND = "I-itchy.."

GLOBAL.STRINGS.NAMES.HOUNDPLUSHGLACIAL = "Glacial Varglet Plush"
STRINGS.RECIPE_DESC.HOUNDPLUSHGLACIAL = "Bring fourth their artic fury!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HOUNDPLUSHGLACIAL = "You know the deal by now."

GLOBAL.STRINGS.NAMES.HOUNDPLUSHMAGMA = "Magma Varglet Plush"
STRINGS.RECIPE_DESC.HOUNDPLUSHMAGMA = "Everything will burn, including you."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HOUNDPLUSHMAGMA = "Do I want to do this?"

GLOBAL.STRINGS.NAMES.HOUNDPLUSHMUTATED_MAGMA = "Frost Fire Hound Plush"
STRINGS.RECIPE_DESC.HOUNDPLUSHMUTATED_MAGMA = "Is it really a gift."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HOUNDPLUSHMUTATED_MAGMA = "Wirra... Are you okay?"

GLOBAL.STRINGS.NAMES.MUTATED_MAGMAHOUND = "Frost Fire Hound"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MUTATED_MAGMAHOUND = "It's worse then the last one!"

GLOBAL.STRINGS.NAMES.HOUNDPLUSHLIGHTNING = "Lightning Hound Plush"
STRINGS.RECIPE_DESC.HOUNDPLUSHLIGHTNING = "Why do I smell static?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HOUNDPLUSHLIGHTNING = "T-they're f-funny.."

GLOBAL.STRINGS.NAMES.HOUNDPLUSHSPORE = "Spore Hound Plush"
STRINGS.RECIPE_DESC.HOUNDPLUSHSPORE = "Rotting away..."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HOUNDPLUSHSPORE = "T-they a-are plural.."

GLOBAL.STRINGS.NAMES.HOUNDPLUSHMUTATED = "Mutated Hound Plush"
STRINGS.RECIPE_DESC.HOUNDPLUSHMUTATED = "Family..."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HOUNDPLUSHMUTATED = "Family.."

-- Varg plush dialogue.
GLOBAL.STRINGS.NAMES.WARGPLUSH = "Varg Plush"
STRINGS.RECIPE_DESC.WARGPLUSH = "Call fourth the grandest of all hounds!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WARGPLUSH= "P-pawpa..."

-- ==================================================================================HOUND WHISTLE=============================================

GLOBAL.STRINGS.NAMES.HOUNDS_LOVE = "Hounds Love"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HOUNDS_LOVE = "I-I show them, I love them..."
STRINGS.RECIPE_DESC.HOUNDS_LOVE = "Let them know you love them!"

GLOBAL.STRINGS.NAMES.WARGS_DISREGARD = "Warg's Disregard"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WARGS_DISREGARD = "S-some times I need me time..,"
STRINGS.RECIPE_DESC.WARGS_DISREGARD = "When you need some me time."


GLOBAL.STRINGS.NAMES.HOUNDS_SPITE = "Hounds' Spite"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HOUNDS_SPITE = "They will feel our p-pain!"
STRINGS.RECIPE_DESC.HOUNDS_SPITE = "Reflect back their pain!"


GLOBAL.STRINGS.NAMES.HOUNDS_FURY = "Hounds' Fury"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HOUNDS_FURY = "We w-will show them!"
STRINGS.RECIPE_DESC.HOUNDS_FURY = "When the time is right, show them your fury."

GLOBAL.STRINGS.NAMES.GLACIAL_HOWL = "Glacial Howl"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GLACIAL_HOWL = "I-it'd be fun.. i-if it didn't hurt.."
STRINGS.RECIPE_DESC.GLACIAL_HOWL = "Protect them with the glacial wind."

GLOBAL.STRINGS.NAMES.HOUNDS_RESPITE = "Hounds' Respite"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HOUNDS_RESPITE = "I-it s-sooths them.."
STRINGS.RECIPE_DESC.HOUNDS_RESPITE = "May your pain bring them life."

GLOBAL.STRINGS.NAMES.HOUNDS_VENGEANCE = "Vengeance"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HOUNDS_VENGEANCE = "T-they can h-help me now.."
STRINGS.RECIPE_DESC.HOUNDS_VENGEANCE = "Make her pay."

GLOBAL.STRINGS.NAMES.WARGS_BELLOW = "Wargs Bellow"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WARGS_BELLOW = "Smells awfull..."
STRINGS.RECIPE_DESC.WARGS_BELLOW = "Protect your friends and friend friends!"

GLOBAL.STRINGS.NAMES.WIRRA_RIMEWEED_WHIP = "Frozen Bone Whip"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WIRRA_RIMEWEED_WHIP = "Cold is nice..."
STRINGS.RECIPE_DESC.WIRRA_RIMEWEED_WHIP = "Wirra's spirit is feeling a bit cold!"

GLOBAL.STRINGS.NAMES.WIRRA_BONE_WHIP = "Bone Whip"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WIRRA_BONE_WHIP = "Family L-likes!"
STRINGS.RECIPE_DESC.WIRRA_BONE_WHIP = "How Wirra shows her hound spirit!"

GLOBAL.STRINGS.NAMES.WIRRA_WHISTLE_WHIP = "Whistling Bone Whip"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WIRRA_WHISTLE_WHIP = "Whistles in air, gets hot t-to."
STRINGS.RECIPE_DESC.WIRRA_WHISTLE_WHIP = "Reminds them of their strength, and is quite conductive!" --If you hear a shrill whistle, you know it's Wirra

GLOBAL.STRINGS.NAMES.WIRRA_ICESTAFF = "Frozen Bone Staff"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WIRRA_ICESTAFF = "I-ignore the bite marks..."
STRINGS.RECIPE_DESC.WIRRA_ICESTAFF = "The other one wasn't chewable enough."

GLOBAL.STRINGS.NAMES.WIRRA_FIRESTAFF = "Chared Bone Staff"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WIRRA_FIRESTAFF = "I-ignore the bite marks..."
STRINGS.RECIPE_DESC.WIRRA_FIRESTAFF = "Nice, krisp, and chewable!"


--================================================================================================

STRINGS.BONE_THREAD_TALK =
{
	overtime =
	{
		"There's always a price, {mortal}.",
		"Eating away at your mind fuels me, gives me \"life\", {mortal}.",
		"Before, I used tend to many a beast, and I will continue.",
		"Maybe it could have turned out differently if you listened.",
		"We will share a fate, {mortal}.",
		"I don't think they regret anything.",
		"Cursed...",
		"You have payed greatly, only for it to matter not.",
		"Is it truly a price worth paying?",
		"We Watched you, {mortal}.",
		"The Curse, it eats at you, {mortal}.",
		"I don't recognize this darkness... it's new... cursed...",
		"Protection is not garenteed, {mortal}.",
	},

	overtimewirra =
	{
		"The shadows have done unspeakable thing to you, yet you use me.",
		"You care so much for them, that you would deal with me.",
		"The shackles are more then physical...",
		"I'm sorry...",
		"How ironic..."
	},

	onsheild =
	{
		"I'll help for a cost.",
		"Is it worth it, {mortal}?",
		"To save a life is to risk your own.",
		"mortals, fragile as ever.",
		"They wish to take them.",
	},

	onsheildlowsanity =
	{
		"Your mind shatters, yet you continue.",
		"I will not stop you, if this is what you chose.",
		"There's not much time left.",
		"How long will the threads hold, {mortal}?",
	},

	onsheildlowsanitytolow =
	{
		"I can't take whats not there, {mortal}.",
		"What little remains is a desprate husk.",
		"I'm sorry... {mortal}...",
		"I can't do anything anymore.",
	},

	onsheildlowsanitytolowmaxwell =
	{
		"You are used to this, {mortal}.",
		"It's what you deserve, {mortal}.",
		"You disgust me, {mortal}.",
		"You never learn your lessen.",
	},

	attackingshadow =
	{
		"STOP.",
		"I DON'T WANT TO.",
		"They are no longer themselves, but I still care!",--NOTE TO SELF, FINISH THE CHARACTERS HAVING UNIQUE LINES
		"I still care for them!",
	},

	onsheildnofollowers =
	{
		"Reduced to a weapon to cause pain.",
		"And endless cycle of pain.",
		"There is no one to protect, why do you use me?",
		"I don't want this.",
	},

	lucy =
	{
		"I don't like this...",
		"I don't consent.",
		"Don't you have a loved one?",
		"I'm good.",
	},

	wirra =
	{
		"I see... you need me cursed {mortal}.",
		"Your kind are new, unrefined.",
		"The world gave you nothing.",
		"Your family are the ones you make.",
		"Anxiety, Fear, and Trauma. I wish I could alliviate that.",
	},

	webber =
	{
		"A mind already so frigile...",
		"A mind with little to care.",
		"A body, born from a tragedy.",
		"Seems only the child cares for them...",
		"Two minds? How interesting...",
		"In another life, we would have been friends, {mortal}.",
		"Friend...",
	},

	wendy =
	{
		"So hollow, yet your love is overflowing, {mortal}.",
		"Even through death you still protect her.",
		"Love that trancends death.",
		"May it not happen again.",
	},

	wurt =
	{
		"Your people are strong, you don't need me",
		"I need more from you to protect them.",
		"Creatures cursed to serve.",
	},

	waxwell =
	{
		"I'm just another tool to you, {mortal}.",
		"You mutilated them beyond recognition.",
		"I hid from you, only to end up in your hands."
	},

	winky =
	{
		"A- a rat?",
		"I suppose we all need help.",
		"I'll protect them small one."
	},

	wormwood =
	{
		"Child of alter, I will protect your friends.",
		"Friend...",
		"You care so much, I pity you {mortal}."
	},

	wx78 =
	{
		"Theres more to you then you let on, {mortal}.",
		"Heartless, in a literal sence.",
		"A broken soul hurt beyond repair."
	},

}

GLOBAL.STRINGS.NAMES.WIRRA_BONE_THREAD = "Bone Thread"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WIRRA_BONE_THREAD = "To protect friends and loved ones, but at what cost?"
STRINGS.RECIPE_DESC.WIRRA_BONE_THREAD = "To protect friends and loved ones, but at what cost?"

GLOBAL.STRINGS.NAMES.HOUND_MOUND_WALL = "Hound Mound Wall"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HOUND_MOUND_WALL = "H-hounds won't attack..."

GLOBAL.STRINGS.NAMES.HOUND_MOUND_WALL_ITEM = "Hound Mound Wall"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HOUND_MOUND_WALL_ITEM = "To protect friends and loved ones, but at what cost?"
STRINGS.RECIPE_DESC.HOUND_MOUND_WALL_ITEM = "Tiered of hound attacking walls? used this instead!"

--STRINGS.CHARACTERS.WILDCHILD.DESCRIBE.WIRRA_BONE_THREAD = "I-I'll protect them, even if I won't be the same."

STRINGS.CHARACTERS.WILLOW.DESCRIBE.WIRRA_BONE_THREAD = "You're not lame, only because of your pretty flames."
STRINGS.CHARACTERS.WOLFGANG.DESCRIBE.WIRRA_BONE_THREAD = "Why scary whip warn me?"
STRINGS.CHARACTERS.WENDY.DESCRIBE.WIRRA_BONE_THREAD = "May we lament this hollow world together."
STRINGS.CHARACTERS.WX78.DESCRIBE.WIRRA_BONE_THREAD = "TO PROTECT THE PUNY FLESHBAGS."
STRINGS.CHARACTERS.WICKERBOTTOM.DESCRIBE.WIRRA_BONE_THREAD = "She seems to drain the users sanity or health to protect the users allies."
STRINGS.CHARACTERS.WOODIE.DESCRIBE.WIRRA_BONE_THREAD = "Good thing we're on the same page!"
STRINGS.CHARACTERS.WAXWELL.DESCRIBE.WIRRA_BONE_THREAD = "Great, even this one hates me."
STRINGS.CHARACTERS.WATHGRITHR.DESCRIBE.WIRRA_BONE_THREAD = "The whip shall protect thou allies and harm thou foes!"
STRINGS.CHARACTERS.WEBBER.DESCRIBE.WIRRA_BONE_THREAD = "Don't worry Miss! we can still be friends!"
STRINGS.CHARACTERS.WINONA.DESCRIBE.WIRRA_BONE_THREAD = "Think ya can protect my equipment?"
STRINGS.CHARACTERS.WARLY.DESCRIBE.WIRRA_BONE_THREAD = "Oh dear..."
STRINGS.CHARACTERS.WORTOX.DESCRIBE.WIRRA_BONE_THREAD = "Hyuyu! To think shadows could be sad!"
STRINGS.CHARACTERS.WORMWOOD.DESCRIBE.WIRRA_BONE_THREAD = "Friend sad..."
STRINGS.CHARACTERS.WURT.DESCRIBE.WIRRA_BONE_THREAD = "Make mermfolk strong! florp."
STRINGS.CHARACTERS.WALTER.DESCRIBE.WIRRA_BONE_THREAD = "Look Wobby! Now we can protect our friends!"
STRINGS.CHARACTERS.WANDA.DESCRIBE.WIRRA_BONE_THREAD = "I feel this may have been a waste of time."
--STRINGS.CHARACTERS.WINKY.DESCRIBE.WIRRA_BONE_THREAD = "This better be worth it."
--STRINGS.CHARACTERS.WATHOM.DESCRIBE.WIRRA_BONE_THREAD = "Memory, fragmented, possible warning?"
--STRINGS.CHARACTERS.WIXIE.DESCRIBE.WIRRA_BONE_THREAD = "Great, I thought wendy was bad!"


--==========================================================================================================WHIPS
-- Hound mound dialogue.
STRINGS.RECIPE_DESC.WIRRA_HOUNDMOUND = "All familys need a home!"

GLOBAL.STRINGS.NAMES.WIRRA_HOUNDMOUND = "Wirras Hound Mound"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WIRRA_HOUNDMOUND = "At least they're nice."
--STRINGS.CHARACTERS.WILDCHILD.DESCRIBE.WIRRA_HOUNDMOUND = "H-home..."