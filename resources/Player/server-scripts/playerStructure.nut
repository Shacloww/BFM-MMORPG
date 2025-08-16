/*
	Developed by Retrok 
	Date: 14.11.2022
	
*/

class playerStructure {

	function getFoodBonus(index){
		if(index in Player.foodBonuses)
			return Player.foodBonuses[index]
			
		return 0;
	}
	
	function clearFoodBonus(pid){
		Player[pid].foodBonuses = {};
	}	
	
	function clearPlayer(pid){
		clearPlayerBaseData(pid);
		clearPlayerItemData(pid);
		clearPlayerDamageData(pid);
		clearOtherData(pid);
	}
	
	function clearPlayerBaseData(pid){
		Player[pid].Id = -1;
		Player[pid].Uid = null;
		Player[pid].Uid_character = null;
		Player[pid].LogedIn = false;
		Player[pid].LobbyIn = false;
		Player[pid].Languague = "PL";
		Player[pid].PvPMode = false;
		Player[pid].Reputation = 0;
		Player[pid].DebugMode = true;
		Player[pid].Rank = null;
		Player[pid].RankColor = [255,255,255];
		Player[pid].TAG = "";
		Player[pid].Herb = null;		
		Player[pid].Faction = -1;		
		Player[pid].FactionAcceptInterval = 0;
		Player[pid].FactionAcceptData = null;		
		Player[pid].AllianceAcceptInterval = 0;
		Player[pid].AllianceAcceptData = null;			
		Player[pid].Group = -1;		
		Player[pid].GroupAcceptInterval = 0;
		Player[pid].GroupAcceptData = null;	
		Player[pid].Duel = -1;		
		Player[pid].DuelAcceptInterval = 0;
		Player[pid].DuelAcceptData = null;
		Player[pid].Trade = -1;
		Player[pid].TradeDeal = false;
		Player[pid].TradeAcceptInterval = 0;
		Player[pid].TradeAcceptData = null;		
		Player[pid].cooldown_GlobalPanel = {};
		Player[pid].HitLastOre = -1
		Player[pid].TimeInServer = 0;
		Player[pid].SummonMount = null;
		Player[pid].Skill = {};
		Player[pid].SkillDelay = {};
		
			
		foreach(id, data in Player[pid].Statistics)
			Player[pid].Statistics[id] = 0;
		
	}
	
	function clearOtherData(pid){
		//Player[pid].FocusCreaturesList = {};
		
		foreach(npcid in Player[pid].UnsynchronizedNpcList)
			AI.Npc.Destroy(npcid)		
		
		
		Player[pid].UnsynchronizedNpcList = {};
		
		Player[pid].WeaponUseNow = -1;		
	}
	
	function clearPlayerItemData(pid){
		Player[pid].Meele = -1;
		Player[pid].Ranged = -1;
		Player[pid].Shield = -1;
		Player[pid].Armor_Helmet = -1;
		Player[pid].Armor_Gloves = -1;
		Player[pid].Armor_Body = -1;
		Player[pid].Armor_Shoes = -1;
		Player[pid].Armor_Costume = -1;
		Player[pid].Speel = -1;
			
		Player[pid].Amulet = -1;
		Player[pid].Ring[1] = -1;
		Player[pid].Ring[2] = -1;
		Player[pid].Strip = -1;		
	}
	
	function clearPlayerDamageData(pid){
		//Damage
		Player[pid].Damage.sum = 0;
		Player[pid].Damage.edge = 0;
		Player[pid].Damage.blunt = 0;
		Player[pid].Damage.point = 0;
		Player[pid].Damage.fire = 0;
		Player[pid].Damage.magic = 0;
		//Ochrona
		Player[pid].Protection.sum = 0;
		Player[pid].Protection.edge = 0;
		Player[pid].Protection.blunt = 0;
		Player[pid].Protection.point = 0;
		Player[pid].Protection.fire = 0;
		Player[pid].Protection.magic = 0;
		//Bonusy
		Player[pid].Bonuses.health = 0;
		Player[pid].Bonuses.mana = 0;
		Player[pid].Bonuses.vitality = 0;
		Player[pid].Bonuses.strength = 0;
		Player[pid].Bonuses.dexterity = 0;
		Player[pid].Bonuses.inteligence = 0;
		Player[pid].Bonuses.wisdom = 0;
		Player[pid].Bonuses.perception = 0;
		Player[pid].Bonuses.invSlot = 0;
		Player[pid].Bonuses.endurance = 0;
		Player[pid].Bonuses.bonusMeele.value = 0;
		Player[pid].Bonuses.bonusMeele.time = 0;
		Player[pid].Bonuses.bonusRanged.value = 0;
		Player[pid].Bonuses.bonusRanged.time = 0;
		Player[pid].Bonuses.regenerationHealth.value = 0;
		Player[pid].Bonuses.regenerationHealth.time = 0;
		Player[pid].Bonuses.regenerationHealth.repeattime = 0;
		Player[pid].Bonuses.regenerationMana.value = 0;
		Player[pid].Bonuses.regenerationMana.time = 0;
		Player[pid].Bonuses.regenerationMana.repeattime = 0;
		Player[pid].Bonuses.effect.type = null;
		Player[pid].Bonuses.effect.value = 0;
		Player[pid].Bonuses.effect.time = 0;
		Player[pid].Bonuses.reductionFallingDamage.value = 0;
		Player[pid].Bonuses.reductionFallingDamage.time = 0;
		
		
		Player[pid].Bonuses.protectionMonsterBonus = {};
		Player[pid].Bonuses.damageMonsterBonus = {};
	}
}
