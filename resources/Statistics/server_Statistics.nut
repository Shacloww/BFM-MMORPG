/*

	Developed by Retrok
	
*/
class Statistics {

	function getFromIdBonus(pid,id){
		switch(id){
			case 2: case "bonusHealth":
				local bonVal = ("bonusHealth" in Player[pid].foodBonuses) ? Player[pid].foodBonuses["bonusHealth"].value : 0;				
				return Player[pid].Bonuses.health + bonVal;
			break;
			case 3: case "bonusMana":
				local bonVal = ("bonusMana" in Player[pid].foodBonuses) ? Player[pid].foodBonuses["bonusMana"].value : 0;
				return Player[pid].Bonuses.mana + bonVal;
			break;
			case 4: case "bonusStrength":
				local bonVal = ("bonusStrength" in Player[pid].foodBonuses) ? Player[pid].foodBonuses["bonusStrength"].value : 0;
				return Player[pid].Bonuses.strength + bonVal;
			break;
			case 5: case "bonusDexterity":
				local bonVal = ("bonusDexterity" in Player[pid].foodBonuses) ? Player[pid].foodBonuses["bonusDexterity"].value : 0;
				return Player[pid].Bonuses.dexterity + bonVal;
			break;
			case 6: case "bonusInteligence":
				local bonVal = ("bonusInteligence" in Player[pid].foodBonuses) ? Player[pid].foodBonuses["bonusInteligence"].value : 0;
				return Player[pid].Bonuses.inteligence + bonVal;
			break;
			case 7: case "bonusVitality":
				local bonVal = ("bonusVitality" in Player[pid].foodBonuses) ? Player[pid].foodBonuses["bonusVitality"].value : 0;
				return Player[pid].Bonuses.vitality + bonVal;
			break;
			case 8: case "bonusWisdom":
				local bonVal = ("bonusWisdom" in Player[pid].foodBonuses) ? Player[pid].foodBonuses["bonusWisdom"].value : 0;
				return Player[pid].Bonuses.wisdom + bonVal;
			break;
			case 9: case "bonusMeele":
				local bonVal = ("bonusMeele" in Player[pid].foodBonuses) ? Player[pid].foodBonuses["bonusMeele"].value : 0;
				return Player[pid].Bonuses.bonusMeele.value + bonVal;
			break;
			case 10: case "bonusMeele":
				local bonVal = ("bonusMeele" in Player[pid].foodBonuses) ? Player[pid].foodBonuses["bonusMeele"].value : 0;
				return Player[pid].Bonuses.bonusMeele.value + bonVal;
			break;
			case 11: case "bonusRanged":
				local bonVal = ("bonusRanged" in Player[pid].foodBonuses) ? Player[pid].foodBonuses["bonusRanged"].value : 0;
				return Player[pid].Bonuses.bonusRanged.value + bonVal;
			break;
			case 12: case "regenerationHealth":
				local bonVal = ("regenerationHealth" in Player[pid].foodBonuses) ? Player[pid].foodBonuses["regenerationHealth"].value : 0;
				return Player[pid].Bonuses.regenerationHealth.value + bonVal;
			break;
			case 13: case "regenerationMana":
				local bonVal = ("regenerationMana" in Player[pid].foodBonuses) ? Player[pid].foodBonuses["regenerationMana"].value : 0;
				return Player[pid].Bonuses.regenerationMana.value + bonVal;
			break;
			case 14: case "bonusPerception":
				local bonVal = ("bonusPerception" in Player[pid].foodBonuses) ? Player[pid].foodBonuses["bonusPerception"].value : 0;
				return Player[pid].Bonuses.perception + bonVal;
			break;
			case 18: case "bonusEndurance":
				local bonVal = ("bonusEndurance" in Player[pid].foodBonuses) ? Player[pid].foodBonuses["bonusEndurance"].value : 0;
				return Player[pid].Bonuses.endurance + bonVal;
			break;
		}
		return 0;
	}

	function showAllStatistics(pid){
		local result = MySQL.Get("SELECT * FROM characters WHERE id = '"+ Player[pid].Uid_character +"'");
		if(result){
			updateStatisticClient(pid,1,result["level"].tointeger());
			updateStatisticClient(pid,2,result["health"].tointeger());
			updateStatisticClient(pid,3,result["mana"].tointeger());
			updateStatisticClient(pid,4,result["strength"].tointeger());
			updateStatisticClient(pid,5,result["dexterity"].tointeger());
			updateStatisticClient(pid,6,result["intellect"].tointeger());
			updateStatisticClient(pid,7,result["vitality"].tointeger());
			updateStatisticClient(pid,8,result["wisdom"].tointeger()); 
			updateStatisticClient(pid,9,result["onehand"].tointeger());
			updateStatisticClient(pid,10,result["twohand"].tointeger());
			updateStatisticClient(pid,11,result["ranged"].tointeger());
			updateStatisticClient(pid,12,result["regHealth"].tointeger());
			updateStatisticClient(pid,13,result["regMana"].tointeger());
			updateStatisticClient(pid,14,result["perception"].tointeger());
			
			local sumbonhp =  result["maxhealth"].tointeger() + this.getFromIdBonus(pid,"bonusHealth") + multiplierDmg("hp", pid) ;
			local sumbonmana =  result["maxmana"].tointeger() +  this.getFromIdBonus(pid,"bonusMana") + multiplierDmg("mana", pid) ;

			updateStatisticClient(pid,15,sumbonhp);
			updateStatisticClient(pid,16,sumbonmana);
			
			updateStatisticClient(pid,17,result["learnpoints"].tointeger());
			updateStatisticClient(pid,18,result["endurance"].tointeger());
			updateStatisticClient(pid,19,result["reputation"].tointeger());
			
			if(result["reputation"].tointeger() <= -1)
				playerController.sendKarmaIcon(-1, pid, true);				
			
			setPlayerStrength(pid,200);
			setPlayerDexterity(pid,200);
			//if(isPlayerSpawned(pid)){
				setPlayerMaxHealth(pid,sumbonhp);
				local health = (result["health"].tointeger() < 20) ? 19 : result["health"].tointeger();
					
				setPlayerHealth(pid,health);
			//}
			//if(isPlayerSpawned(pid)){
				setPlayerMaxMana(pid,sumbonmana);
				setPlayerMana(pid,result["mana"].tointeger());
			//}
			setPlayerMagicLevel(pid,6);
			setPlayerSkillWeapon(pid, 0, result["onehand"].tointeger());
			setPlayerSkillWeapon(pid, 1, result["twohand"].tointeger());
			setPlayerSkillWeapon(pid, 2, result["ranged"].tointeger());
			setPlayerSkillWeapon(pid, 3, result["ranged"].tointeger());
			
			local vis = split(result["visual"], ",");
			setPlayerVisual(pid, vis[0].tostring(), vis[1].tointeger(), vis[2].tostring(), vis[3].tointeger());
			
			updateStatisticWithBonuses(pid);
		}
	}
	
	function updateStatisticWithBonuses(pid){
		local result = MySQL.Get("SELECT * FROM characters WHERE id = '"+ Player[pid].Uid_character +"'");
		if(result){
			local sumbonstr = this.getFromIdBonus(pid,"bonusStrength");
			Player[pid].Statistics[4] = result["strength"].tointeger() + sumbonstr;
	
			//setPlayerStrength(pid,result["strength"].tointeger() + sumbonstr);
			
			local sumbondex = this.getFromIdBonus(pid,"bonusDexterity");
			Player[pid].Statistics[5] = result["dexterity"].tointeger() + sumbondex;
			
			//setPlayerDexterity(pid,result["dexterity"].tointeger() + sumbondex);
			
			local sumbonmeele = this.getFromIdBonus(pid,"bonusMeele");
		
			setPlayerSkillWeapon(pid, 0, result["onehand"].tointeger() + sumbonmeele);
			Player[pid].Statistics[9] = result["onehand"].tointeger() + sumbonmeele;
			
			setPlayerSkillWeapon(pid, 1, result["twohand"].tointeger() + sumbonmeele);
			Player[pid].Statistics[10] = result["twohand"].tointeger() + sumbonmeele;
			
			local sumbonranged = this.getFromIdBonus(pid,"bonusRanged");
		
			setPlayerSkillWeapon(pid, 2, result["ranged"].tointeger() + sumbonranged);
			setPlayerSkillWeapon(pid, 3, result["ranged"].tointeger() + sumbonranged);
			Player[pid].Statistics[11] = result["ranged"].tointeger() + sumbonranged;


			local sumbonhp =  result["maxhealth"].tointeger() + this.getFromIdBonus(pid,"bonusHealth") + multiplierDmg("hp", pid) ;
			if(result["health"].tointeger() >= sumbonhp){
				if(sumbonhp < 20)
					sumbonhp = 19;
				
				setPlayerHealth(pid,sumbonhp);
			}

			local sumbonmana =  result["maxmana"].tointeger() +  this.getFromIdBonus(pid,"bonusMana") + multiplierDmg("mana", pid) ;
			if(result["mana"].tointeger() >= sumbonmana)
				setPlayerMana(pid,sumbonmana);
			
			
			local sumbonint = this.getFromIdBonus(pid,"bonusInteligence");
			Player[pid].Statistics[6] = result["intellect"].tointeger() + sumbonint;
			
			local sumbonvit = this.getFromIdBonus(pid,"bonusVitality");
			Player[pid].Statistics[7] = result["vitality"].tointeger() + sumbonvit;	

			local sumbonvit = this.getFromIdBonus(pid,"bonusWisdom");
			Player[pid].Statistics[8] = result["wisdom"].tointeger() + sumbonvit;				
			
			local sumbonreghp = this.getFromIdBonus(pid,"regenerationHealth");
			Player[pid].Statistics[12] = result["regHealth"].tointeger() + sumbonreghp;		

			local sumbonregmana = this.getFromIdBonus(pid,"regenerationMana");
			Player[pid].Statistics[13] = result["regMana"].tointeger() + sumbonregmana;		

			local sumbonperc = this.getFromIdBonus(pid,"bonusPerception");
			sumbonperc += Player[pid].Statistics[8] / 10
			sumbonperc += Player[pid].Statistics[9] / 10
			sumbonperc += Player[pid].Statistics[10] / 10
			sumbonperc += Player[pid].Statistics[11] / 10
			Player[pid].Statistics[14] = (result["perception"].tointeger() + sumbonperc <= 100) ? result["perception"].tointeger() + sumbonperc : 100;		

			local sumbonendurance = this.getFromIdBonus(pid,"bonusEndurance");
			Player[pid].Statistics[18] = result["endurance"].tointeger() + sumbonendurance;			
		}
	}
	
	function updateHealth(pid,_alue){
		local result = MySQL.Get("SELECT * FROM characters WHERE id = '"+ Player[pid].Uid_character +"'");
		if(result){
			local sumbonhp = this.getFromIdBonus(pid,"bonusHealth") + multiplierDmg("hp", pid);
			
			if(_alue >= result["maxhealth"].tointeger() + sumbonhp)
				_alue = result["maxhealth"].tointeger() + sumbonhp ;
				
				
			if(_alue <= 0)
				_alue = 0;
			
			updateStatisticClient(pid,2,_alue);
			MySQL.Set("UPDATE characters SET health = '"+_alue+"' WHERE id = '"+Player[pid].Uid_character+"'");
		}
	}
	
	function updateMana(pid,_alue){
		local result = MySQL.Get("SELECT * FROM characters WHERE id = '"+ Player[pid].Uid_character +"'");
		if(result){
			local sumbonhp = this.getFromIdBonus(pid,"bonusMana") + multiplierDmg("mana", pid);
			if(_alue >= result["maxmana"].tointeger() + sumbonhp)
				_alue = result["maxmana"].tointeger() + sumbonhp;
				
				
			if(_alue <= 0)
				_alue = 0;
			
			updateStatisticClient(pid,3,_alue);
			setPlayerMana(pid,_alue);
			MySQL.Set("UPDATE characters SET mana = '"+_alue+"' WHERE id = '"+Player[pid].Uid_character+"'");
		}
	}	
	
	function setStatistic(pid,id,value,update = false,all = true){
		local result = MySQL.Get("SELECT * FROM characters WHERE id = '"+ Player[pid].Uid_character +"'");
		if(result){
			local text = "";
			if(id in statIdTable){
				if(update)
					value = result[statIdTable[id]].tointeger() + value;
				
				if(statIdTable[id] in Config.StatisticsLimit){
					if(Config.StatisticsLimit[statIdTable[id]][0] != null && value <= Config.StatisticsLimit[statIdTable[id]][0]){
						value = Config.StatisticsLimit[statIdTable[id]][0]
					}else if(Config.StatisticsLimit[statIdTable[id]][1] != null && value >= Config.StatisticsLimit[statIdTable[id]][1]){
						value = Config.StatisticsLimit[statIdTable[id]][1]
					}
				}
			
				if(update){
					if(statIdTable[id] == "health"){
						local sumbonhp = this.getFromIdBonus(pid,"bonusHealth") + multiplierDmg("hp", pid);			
						if(all == true){
							text = ",maxhealth = '"+value+"'";
							value = value + sumbonhp;
						}else{
							if(value >= result["maxhealth"].tointeger() + sumbonhp)
								value = result["maxhealth"].tointeger() + sumbonhp;
								
						}
						updateStatisticClient(pid,15,result["maxhealth"].tointeger() + sumbonhp);
					}
						
					if(statIdTable[id] == "mana"){
						local sumbonmana = this.getFromIdBonus(pid,"bonusMana") + multiplierDmg("mana", pid);	
						if(all == true){
							text = ",maxmana = '"+value+"'";
							updateStatisticClient(pid,16,value + sumbonmana);
							value = value + sumbonmana;
						}else{
							if(value >= result["maxmana"].tointeger() + sumbonmana)
								value = result["maxmana"].tointeger() + sumbonmana;							
						}
						updateStatisticClient(pid,16,result["maxmana"].tointeger() + sumbonmana);
					}
					
					MySQL.Set("UPDATE characters SET "+statIdTable[id]+" = '"+value+"' "+text+" WHERE id = '"+Player[pid].Uid_character+"'");
					updateStatisticClient(pid,id,value);			
				}else{
					if(statIdTable[id] == "health" && all == true){
						text = ",maxhealth = '"+value+"'";
						local sumbonhp = this.getFromIdBonus(pid,"bonusHealth") + multiplierDmg("hp", pid);
						updateStatisticClient(pid,15,value + sumbonhp);
					}
						
					if(statIdTable[id] == "mana" && all == true){
						text = ",maxmana = '"+value+"'";
						local sumbonmana = this.getFromIdBonus(pid,"bonusMana") + multiplierDmg("mana", pid);
						updateStatisticClient(pid,16,value + sumbonmana);
					}
				
					MySQL.Set("UPDATE characters SET "+statIdTable[id]+" = '"+value+"' "+text+" WHERE id = '"+Player[pid].Uid_character+"'");
					updateStatisticClient(pid,id,value);
				}
				
				switch(id){
					case 2:
						if(all)
							setPlayerMaxHealth(pid,value);						
							
							setPlayerHealth(pid,value);				
					break;
					case 3:
						if(all)
							setPlayerMaxMana(pid,value);
							
							setPlayerMana(pid,value);					
					break;
					case 4:
						//setPlayerStrength(pid,value);			
					break;
					case 5:
						//setPlayerDexterity(pid,value);
					break;
					case 9:
						setPlayerSkillWeapon(pid, 0, value);		
					break;
					case 10:
						setPlayerSkillWeapon(pid, 1, value);
					break;
					case 11:
						setPlayerSkillWeapon(pid, 2, value);
						setPlayerSkillWeapon(pid, 3, value);
					break;
					case 15:
						setPlayerMaxHealth(pid,value);	
					break;
					case 19:
						local karmaold = result["reputation"].tointeger();
					
						if(value <= -1 && karmaold > -1)
							playerController.sendKarmaIcon(-1, pid, true);
						
						
						if(value > -1 && karmaold <= -1)
							playerController.sendKarmaIcon(-1, pid, false);
					break;
				}
			}
		}
		updateStatisticWithBonuses(pid)
	}
	
	function updateStatisticClient(pid,id,value){
		local packet = Packet(PacketId.STAT_UPDATE);
		packet.writeInt16(id);
		packet.writeInt32(value);
		packet.send(pid,RELIABLE);
		
		Player[pid].Statistics[id] = value;
		
		if(id == 1){ //Level update in all players!
			local packet = Packet(PacketId.LEVEL_UPDATE);
			packet.writeInt32(value);
			packet.writeInt32(pid);
			packet.sendToAll(RELIABLE);
		}
	}

	function onPacket(pid,packet){
		local packetId = packet.readId();
		switch(packetId){
		}	
	}
}
addEventHandler("onPacket", Statistics.onPacket.bindenv(Statistics));
