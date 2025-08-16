/*

	Developed by Retrok
	
*/
class Statistics {
	constructor(){
		Loop.Add({
			delay = 10, // sekunda
			function_name = "statistics.regenerationCheck",
			args = "", //	"\"Siema eniu\""
		});	
	}
	
	function getFromIdBonus(id){
		switch(id){
			case 2: case "bonusHealth": 
				local bonVal = ("bonusHealth" in Player.foodBonuses) ? Player.foodBonuses["bonusHealth"].value : 0;
				local bonTime = ("bonusHealth" in Player.foodBonuses) ? Player.foodBonuses["bonusHealth"].time : 0;
				return {time = bonTime, value = Player.Bonuses.health + bonVal};
			break;
			case 3: case "bonusMana": 
				local bonVal = ("bonusMana" in Player.foodBonuses) ? Player.foodBonuses["bonusMana"].value : 0;
				local bonTime = ("bonusMana" in Player.foodBonuses) ? Player.foodBonuses["bonusMana"].time : 0;
				return {time = bonTime, value = Player.Bonuses.mana + bonVal};
			break;
			case 4: case "bonusStrength": 
				local bonVal = ("bonusStrength" in Player.foodBonuses) ? Player.foodBonuses["bonusStrength"].value : 0;
				local bonTime = ("bonusStrength" in Player.foodBonuses) ? Player.foodBonuses["bonusStrength"].time : 0;
				return {time = bonTime, value = Player.Bonuses.strength + bonVal};
			break;
			case 5: case "bonusDexterity": 
				local bonVal = ("bonusDexterity" in Player.foodBonuses) ? Player.foodBonuses["bonusDexterity"].value : 0;
				local bonTime = ("bonusDexterity" in Player.foodBonuses) ? Player.foodBonuses["bonusDexterity"].time : 0;
				return {time = bonTime, value = Player.Bonuses.dexterity + bonVal};
			break;
			case 6: case "bonusInteligence": 
				local bonVal = ("bonusInteligence" in Player.foodBonuses) ? Player.foodBonuses["bonusInteligence"].value : 0;
				local bonTime = ("bonusInteligence" in Player.foodBonuses) ? Player.foodBonuses["bonusInteligence"].time : 0;
				return {time = bonTime, value = Player.Bonuses.inteligence + bonVal};
			break;
			case 7: case "bonusVitality": 
				local bonVal = ("bonusVitality" in Player.foodBonuses) ? Player.foodBonuses["bonusVitality"].value : 0;
				local bonTime = ("bonusVitality" in Player.foodBonuses) ? Player.foodBonuses["bonusVitality"].time : 0;
				return {time = bonTime, value = Player.Bonuses.vitality + bonVal};			
			break;
			case 8: case "bonusWisdom": 
				local bonVal = ("bonusWisdom" in Player.foodBonuses) ? Player.foodBonuses["bonusWisdom"].value : 0;
				local bonTime = ("bonusWisdom" in Player.foodBonuses) ? Player.foodBonuses["bonusWisdom"].time : 0;
				return {time = bonTime, value = Player.Bonuses.wisdom + bonVal};		
			break;
			case 9: case "bonusMeele": 
				local bonVal = ("bonusMeele" in Player.foodBonuses) ? Player.foodBonuses["bonusMeele"].value : 0;
				local bonTime = ("bonusMeele" in Player.foodBonuses) ? Player.foodBonuses["bonusMeele"].time : 0;
				return {time = Player.Bonuses.bonusMeele.time + bonTime, value = Player.Bonuses.bonusMeele.value + bonVal};
			break;
			case 10: case "bonusMeele": 
				local bonVal = ("bonusMeele" in Player.foodBonuses) ? Player.foodBonuses["bonusMeele"].value : 0;
				local bonTime = ("bonusMeele" in Player.foodBonuses) ? Player.foodBonuses["bonusMeele"].time : 0;
				return {time = Player.Bonuses.bonusMeele.time + bonTime, value = Player.Bonuses.bonusMeele.value + bonVal};	
			break;
			case 11: case "bonusRanged": 
				local bonVal = ("bonusRanged" in Player.foodBonuses) ? Player.foodBonuses["bonusRanged"].value : 0;
				local bonTime = ("bonusRanged" in Player.foodBonuses) ? Player.foodBonuses["bonusRanged"].time : 0;
				return {time = Player.Bonuses.bonusRanged.time + bonTime, value = Player.Bonuses.bonusRanged.value + bonVal};
			break;
			case 12: case "regenerationHealth": 
				local bonVal = ("regenerationHealth" in Player.foodBonuses) ? Player.foodBonuses["regenerationHealth"].value : 0;
				local bonTime = ("regenerationHealth" in Player.foodBonuses) ? Player.foodBonuses["regenerationHealth"].time : 0;
				local bonRepeat = ("regenerationHealth" in Player.foodBonuses) ? Player.foodBonuses["regenerationHealth"].repeattime : 0;
				return {repeattime = Player.Bonuses.regenerationHealth.repeattime + bonRepeat, time = Player.Bonuses.regenerationHealth.time + bonTime, value = Player.Bonuses.regenerationHealth.value + bonVal};
			break;
			case 13: case "regenerationMana": 
				local bonVal = ("regenerationMana" in Player.foodBonuses) ? Player.foodBonuses["regenerationMana"].value : 0;
				local bonTime = ("regenerationMana" in Player.foodBonuses) ? Player.foodBonuses["regenerationMana"].time : 0;
				local bonRepeat = ("regenerationMana" in Player.foodBonuses) ? Player.foodBonuses["regenerationMana"].repeattime : 0;
				return {repeattime = Player.Bonuses.regenerationMana.repeattime + bonRepeat, time = Player.Bonuses.regenerationMana.time + bonTime, value = Player.Bonuses.regenerationMana.value + bonVal};
			break;
			case 14:
				local bonVal = ("bonusPerception" in Player.foodBonuses) ? Player.foodBonuses["bonusPerception"].value : 0;
				local bonTime = ("bonusPerception" in Player.foodBonuses) ? Player.foodBonuses["bonusPerception"].time : 0;
				
				bonVal += Player.Statistics[8] / 10
				bonVal += Player.Statistics[9] / 10
				bonVal += Player.Statistics[10] / 10
				bonVal += Player.Statistics[11] / 10				
				return {time = bonTime, value = (Player.Bonuses.perception + bonVal <= 100) ? Player.Bonuses.perception + bonVal : 100};
			break;
			case 18:
				local bonVal = ("bonusEndurance" in Player.foodBonuses) ? Player.foodBonuses["bonusEndurance"].value : 0;
				local bonTime = ("bonusEndurance" in Player.foodBonuses) ? Player.foodBonuses["bonusEndurance"].time : 0;
				return {time = bonTime, value = Player.Bonuses.endurance + bonVal};
			break;
		}
		return {time = 0, value = 0};
	}
	
	function regenerationCheck(){
		if(isPlayerDead(heroId) == false){
			local bonusRegHP = getFromIdBonus(12);
			bonusRegHP = bonusRegHP.value + Player.Statistics[12];
			
			Food.saveHpOrMana(bonusRegHP,2); //Health
			
			local bonusRegMana = getFromIdBonus(13);
			bonusRegMana = bonusRegMana.value + Player.Statistics[13];
			
			Food.saveHpOrMana(bonusRegMana,3); //Mana
		}
	}
	
	function addBonusToPanel(id){
		local text = "";
		local time = 0;
		local val = -1;
		
		local bonus = getFromIdBonus(id);
		
		("value" in bonus) ? val = bonus.value : val = bonus;
	
		if(id == 14 && Player.Statistics[14] + bonus.value > 100){
			text = ""
			val = 0;
		}
	
		if(id != 2 && id != 3){
			if(val != -1 && val != 0)
				text += " + "+val;
			
			if("time" in bonus && bonus.time != 0)
				text += " / "+bonus.time+"s";
		}	
		
		return text;
	}
	
	function updateStatistic(id,value){
		Player.Statistics[id] = value;
		if(inventory.isOpen && inventory.invOption == 16)
			inventory.playerStatisticsPanelUpdate();
			
		hud.updateHudBars();
		hud.updateBonusEndurance();
	}
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.STAT_UPDATE:
				statistics.updateStatistic(packet.readInt16(),packet.readInt32())
			break;
		}
	}
}

statistics <- Statistics();
addEventHandler("onPacket", statistics.onPacket.bindenv(Statistics));