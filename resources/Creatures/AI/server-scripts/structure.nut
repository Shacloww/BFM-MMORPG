/*

	Developed by: Retrok

*/

AI.Structure = function(){
	local data = {
		SensitiveType = null,	
		TypeAI = null,
		Move = false,
		Attack = false,
		Focus = -1,
		DurationWarn = -1,
		WeaponMode = 0,
		CooldownAttack = getTickCount(),
		CooldownParade = getTickCount(),
		Parade = false,
		Id = -1,
		Uid = null,
		Index = null,
		Guild = null,
		Group = "ANIMAL",
		Eat = 0,
		Level = 1,
		ParadeAction = 30,
		TreatmentConstantly = false,
		
		Instance = "PC_HERO",
		Health = 10,
		MaxHealth = 10,
		Mana = 0,
		MaxMana = 0,	
		
		Damage = {meele_edge = "null", meeleweapon_edge = "null", rangedweapon_edge = "null", magic_edge = "null", meele = 0, meeleweapon = 0, rangedweapon = 0, magic = 0},
		Protection = {edge = 0, blunt = 0, point = 0, fire = 0, magic = 0},	
		WeaponSkill = {onehand = 10, twohand = 10, cbow = 10, bow = 10},
		
		Strength = 200,
		Dexterity = 200,	
		MagicLevel = 0,
		Experience = 0,
		
		RespawnTime = 100,
		Spawned = false,
		Rider = -1,
		Native = -1,		
		
		Scale = null,
		Fatness = 0.0,
		
		World = "NEWWORLD//NEWWORLD.ZEN",
		SpawnPoint = {x = 0,y = 0,z = 0,angle = 0},
		Distance = {min = 250, max = 1000, bonus = 0, exceeding = 4000},
		
		Visual = {bodyModel = null, bodyTxt = null, headModel = null, headTxt = null},
		Equipment = {MeleeWeapon = null, Armor = null, RangedWeapon = null, Helmet = null, Shield = null, MagicWeapon = null},
		
		DamageList = null,
		RecoveryHealth = 0,
		MdsRide = "HUMANS_HORSE2.MDS",
	}
	return data;
}