/*

	Developed by Retrok

*/

class Food {
	function onInit(){

	}
	
	function StartLoobFood(pid,instance){
		local packet = Packet(PacketId.LOOP_FOOD);
		packet.writeInt32(instance);
		packet.send(pid,RELIABLE);
	}

	function Eat(pid, instance){
		if(Player[pid].LogedIn){
			local result = MySQL.Get("SELECT * FROM characters WHERE id = '"+ Player[pid].Uid_character +"'");
			if(result){
				local it = Item.Get(instance);
				if(it != null){
					if("type" in it){
						if(it.type == "POTION" || it.type == "FOOD"){
							if("regeneration" in it){
								local _health = "health" in it.regeneration ? it.regeneration.health : 0;
								local _mana = "mana" in it.regeneration ? it.regeneration.mana : 0;
								
								if("mode" in it.regeneration && it.regeneration.mode == 2){
									_health = (Player[pid].Statistics[15] * _health / 100);
									_mana = (Player[pid].Statistics[16] * _mana / 100);
								}
								
								Statistics.setStatistic(pid,2,_health.tointeger(),true,false)
								Statistics.setStatistic(pid,3,_mana.tointeger(),true,false)
							}
							
							StartLoobFood(pid,Daedalus.index(instance));
							
							if("returnItem" in it){
								local _inst = "instance" in it.returnItem ? it.returnItem.instance : 0; 
								local _val = "value" in it.returnItem ? it.returnItem.value : 0; 
								local _chance = "chance" in it.returnItem ? it.returnItem.chance : 0; 
								if(Utils.randomNumber(0,100) <= _chance)
									Inventory.addItem(pid,{Instance = Daedalus.index(_inst),Amount = _val},Player[pid].Uid_character);
							}
						}
					}
				}
			}
		}
	}
	
	function bonusStartOrStop(pid,type,idit,idname,toggle){
		if(Player[pid].LogedIn){
			if(toggle){
				if(type == "I"){
					local it = Item.Get(getItemInstanceFromIndex(idit));
					if(idname in Player[pid].foodBonuses){
						Player[pid].foodBonuses[idname] = it[idname];
					}else{
						Player[pid].foodBonuses[idname] <- it[idname];
					}
					
					if(idname == "sideEffects"){
						if("sideEffects" in it && "chance" in it.sideEffects){
							if(Utils.randomNumber(0,100) <= it.sideEffects.chance){
								local eff = Item.getSideEffect(it.sideEffects.type)
								eff.event(pid);
							}
						}
					}
				}else if(type == "S"){
					local skill = Skills.Get(Skills.Type.Name(idit))
					if(skill != null){
						local statistic = ("action" in skill && "statistic" in skill.action) ? skill.action.statistic : [];
						local idskillname = (idname.tointeger() in statistic && "name" in statistic[idname.tointeger()]) ? statistic[idname.tointeger()].name : null;
						if(idskillname != null){
							if(idskillname in Player[pid].foodBonuses){
								Player[pid].foodBonuses[idskillname] = statistic[idname.tointeger()];
							}else{
								Player[pid].foodBonuses[idskillname] <- statistic[idname.tointeger()];
							}
						}
					}
				}
			}else{
				if(idname in Player[pid].foodBonuses)
					delete Player[pid].foodBonuses[idname];
			}
			
			Statistics.updateStatisticWithBonuses(pid);
		}
	}
	
	function saveHpOrMana(pid,value,id)
		Statistics.setStatistic(pid,id,value,true,false)
	
	function onPacket(pid,packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.FOOD_BONUSTARTORSTOP:
				this.bonusStartOrStop(pid,packet.readString(),packet.readInt32(),packet.readString(),packet.readBool());
			break;
			case PacketId.FOOD_SAVEHPORMANA:
				this.saveHpOrMana(pid,packet.readInt32(),packet.readInt8());
			break;
		}
	}
}
addEventHandler("onPacket", Food.onPacket.bindenv(Food));
addEventHandler("onInit", Food.onInit.bindenv(Food));