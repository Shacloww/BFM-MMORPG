Player <- {
	Id = -1,
	LogedIn = false,
	Lang = "PL",
	Speel = -1,
	VirtualWorld = 0,
	PvPMode = false,
	
	WeaponUseNow = -1,
	
	Wounded = false,
	
	Statistics = {
		[1] = -1, //level
		[2]	= -1, //health
		[3] = -1, //mana
		[4] = -1, //strength
		[5] = -1, //dexterity
		[6] = -1, //intellect
		[7] = -1, //vitality
		[8] = -1, //wisdom
		[9] = -1, //onehand
		[10] = -1, //twohand
		[11] = -1, //ranged
		[12] = -1, //regHealth
		[13] = -1, //regMana
		[14] = -1, //perception
		[15] = -1, //maxhealth
		[16] = -1, //maxmana
		[17] = -1, //learnpoints
		[18] = -1, //endurance
		[19] = -1, //reputation
	},
	
	Damage = {
		sum = 0,
        edge = 0,
        blunt = 0,
        point = 0,
        fire = 0,
        magic = 0,	
	},
	
    Protection = {
		sum = 0,
        edge = 0,
        blunt = 0,
        point = 0,
        fire = 0,
        magic = 0,
    },
	
	Bonuses = {
		health = 0,
		mana = 0,
		vitality = 0,
		strength = 0,
		dexterity = 0,
		inteligence = 0,
		wisdom = 0,
		perception = 0,
		invSlot = 0,
		endurance = 0,

		bonusMeele = {
			value = 0,
			time = 0,      
		},
    
		bonusRanged = {
			value = 0,
			time = 0,     
		},
		
		regenerationHealth = {
			value = 0,
			time = 0,
			repeattime = 0,
		},
		
		regenerationMana = {
			value = 0,
			time = 0,
			repeattime = 0,		
		},
		
		reductionFallingDamage = {
			value = 0,
			time = 0,
		},
		
		effect = {
			type = null,
			value = 0,
			time = 0,	
		},
		
		protectionMonsterBonus = {},
		damageMonsterBonus = {},
	},
	
	foodBonuses = {},
}

class playerStructure {
	function clear(){
		Player.Id = -1;
		Player.LogedIn = false;
		Player.VirtualWorld = 0;
		Player.PvPMode = false;
		
		Player.Speel = -1
	
		Player.WeaponUseNow = -1
	
		Player.Wounded = false	
	}
	
	function clearLogedIn(){
		Player.LogedIn = false;
		Player.VirtualWorld = 0;
		Player.Speel = -1
		Player.WeaponUseNow = -1
		Player.Wounded = false	
	}
	
	function clearFoodBonus(){
		Player.foodBonuses = {};
	}

	function clearPlayerDamageData(){
		//Damage
		Player.Damage.sum = 0;
		Player.Damage.edge = 0;
		Player.Damage.blunt = 0;
		Player.Damage.point = 0;
		Player.Damage.fire = 0;
		Player.Damage.magic = 0;
		//Ochrona
		Player.Protection.sum = 0;
		Player.Protection.edge = 0;
		Player.Protection.blunt = 0;
		Player.Protection.point = 0;
		Player.Protection.fire = 0;
		Player.Protection.magic = 0;
		//Bonusy
		Player.Bonuses.health = 0;
		Player.Bonuses.mana = 0;
		Player.Bonuses.vitality = 0;
		Player.Bonuses.strength = 0;
		Player.Bonuses.dexterity = 0;
		Player.Bonuses.inteligence = 0;
		Player.Bonuses.wisdom = 0;
		Player.Bonuses.perception = 0;
		Player.Bonuses.invSlot = 0;
		Player.Bonuses.endurance = 0;
		Player.Bonuses.bonusMeele.value = 0;
		Player.Bonuses.bonusMeele.time = 0;
		Player.Bonuses.bonusRanged.value = 0;
		Player.Bonuses.bonusRanged.time = 0;
		Player.Bonuses.regenerationHealth.value = 0;
		Player.Bonuses.regenerationHealth.time = 0;
		Player.Bonuses.regenerationHealth.repeattime = 0;
		Player.Bonuses.regenerationMana.value = 0;
		Player.Bonuses.regenerationMana.time = 0;
		Player.Bonuses.regenerationMana.repeattime = 0;
		Player.Bonuses.effect.type = null;
		Player.Bonuses.effect.value = 0;
		Player.Bonuses.effect.time = 0;
		Player.Bonuses.reductionFallingDamage.value = 0;
		Player.Bonuses.reductionFallingDamage.time = 0;
		
		
		Player.Bonuses.protectionMonsterBonus = {};
		Player.Bonuses.damageMonsterBonus = {};	
	}
}
