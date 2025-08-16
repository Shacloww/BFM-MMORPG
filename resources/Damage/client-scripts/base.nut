/*

	Developed by Retrok
	
*/

class DamageSystem {

	function fillCharacterCumulative(){
		if(Player.Damage.sum != 0){
			characterLogic.addCumulative({text = "-- Obra¿enia --",color = {r = 255,g = 50,b = 50}});
			characterLogic.addCumulative({text = "Suma: "+Player.Damage.sum ,color = {r = 167,g = 143,b = 121}});
		}
		if(Player.Damage.edge != 0)
			characterLogic.addCumulative({text = "Sieczne: "+Player.Damage.edge ,color = {r = 167,g = 143,b = 121}});
		if(Player.Damage.blunt != 0)
			characterLogic.addCumulative({text = "Obuchowe: "+Player.Damage.blunt,color = {r = 167,g = 143,b = 121}});
		if(Player.Damage.point != 0)
			characterLogic.addCumulative({text = "K³ute: "+Player.Damage.point,color = {r = 167,g = 143,b = 121}});
		if(Player.Damage.fire != 0)
			characterLogic.addCumulative({text = "Od ¿ywio³ów: "+Player.Damage.fire,color = {r = 167,g = 143,b = 121}});
		
		if(Player.Protection.sum != 0){
			characterLogic.addCumulative({text = "-- Ochrona --",color = {r = 255,g = 50,b = 50}});
			characterLogic.addCumulative({text = "Suma: "+Player.Protection.sum ,color = {r = 121, g = 143, b = 167}});
		}
		if(Player.Protection.edge != 0)
			characterLogic.addCumulative({text = "Sieczne: "+Player.Protection.edge ,color = {r = 121, g = 143, b = 167}});
		if(Player.Protection.blunt != 0)
			characterLogic.addCumulative({text = "Obuchowe: "+Player.Protection.blunt,color = {r = 121, g = 143, b = 167}});
		if(Player.Protection.point != 0)
			characterLogic.addCumulative({text = "K³ute: "+Player.Protection.point,color = {r = 121, g = 143, b = 167}});
		if(Player.Protection.fire != 0)
			characterLogic.addCumulative({text = "Od ¿ywio³ów: "+Player.Protection.fire,color = {r = 121, g = 143, b = 167}});
		
		
		local bon = characterLogic.addCumulative({text = "-- Bonusy --",color = {r = 255,g = 50,b = 50}});
		
		if(Player.Bonuses.health != 0){
			characterLogic.addCumulative({text = "Zdrowia: "+Player.Bonuses.health,color = {r = 121, g = 167, b = 121}});
		}
		if(Player.Bonuses.mana != 0)
			characterLogic.addCumulative({text = "Many: "+Player.Bonuses.mana,color = {r = 121, g = 167, b = 121}});
		if(Player.Bonuses.vitality != 0)
			characterLogic.addCumulative({text = "Witalnoœci: "+Player.Bonuses.vitality,color = {r = 121, g = 167, b = 121}});
		if(Player.Bonuses.strength != 0)
			characterLogic.addCumulative({text = "Si³y: "+Player.Bonuses.strength,color = {r = 121, g = 167, b = 121}});
		if(Player.Bonuses.dexterity != 0)
			characterLogic.addCumulative({text = "Zrêcznoœci: "+Player.Bonuses.dexterity,color = {r = 121, g = 167, b = 121}});
		if(Player.Bonuses.inteligence != 0)
			characterLogic.addCumulative({text = "Inteligencji: "+Player.Bonuses.inteligence,color = {r = 121, g = 167, b = 121}});
		if(Player.Bonuses.wisdom != 0)
			characterLogic.addCumulative({text = "M¹droœci: "+Player.Bonuses.wisdom,color = {r = 121, g = 167, b = 121}});
		if(Player.Bonuses.perception != 0){
			characterLogic.addCumulative({text = "Percepcji: "+Player.Bonuses.perception+"%",color = {r = 121, g = 167, b = 121}});
		}
			
		if(Player.Bonuses.protectionMonsterBonus.len() != 0){
			foreach(id, data in Player.Bonuses.protectionMonsterBonus){
				local creaturegroup = (data.type in Config.Groups) ? Config.Groups[data.type] : null;
				if(creaturegroup != null){
					local textt = (Player.Lang == "PL") ? creaturegroup.pl : creaturegroup.eng
					characterLogic.addCumulative({text = "Obrona przed",color = {r = 121, g = 167, b = 50}});
					characterLogic.addCumulative({text = textt+": "+data.value+"%",color = {r = 121, g = 167, b = 50}});
					characterLogic.addCumulative({text = "czas: "+data.time+" sec.",color = {r = 121, g = 167, b = 50}});
				}
			}
		}
		
		if(Player.Bonuses.damageMonsterBonus.len() != 0){
			foreach(id, data in Player.Bonuses.damageMonsterBonus){
				local creaturegroup = (data.type in Config.Groups) ? Config.Groups[data.type] : null;
				if(creaturegroup != null){
					local textt = (Player.Lang == "PL") ? creaturegroup.pl : creaturegroup.eng
					characterLogic.addCumulative({text = "Obra¿eñ na:",color = {r = 121, g = 167, b = 50}});
					characterLogic.addCumulative({text = textt+": "+data.value+"%",color = {r = 121, g = 167, b = 50}});
					characterLogic.addCumulative({text = "czas: "+data.time+" sec.",color = {r = 121, g = 167, b = 50}});
				}
			}		
		}			
			
		if(Player.Bonuses.endurance != 0)
			characterLogic.addCumulative({text = "Kondycji : "+Player.Bonuses.endurance,color = {r = 121, g = 167, b = 121}});
			
		if(Player.Bonuses.bonusMeele.value != 0){
			local stat = Player.Statistics[9] + Player.Statistics[10]; 
			local percent = ceil(((Player.Bonuses.bonusMeele.value+ 0.0) / (stat + 0.0)) * 100.0)
			characterLogic.addCumulative({text = "Broni bia³ych: "+percent+"%",color = {r = 121, g = 167, b = 121}});
			characterLogic.addCumulative({text = "czas: "+Player.Bonuses.bonusMeele.time+" sec.",color = {r = 121, g = 167, b = 121}});
		}
		
		if(Player.Bonuses.bonusRanged.value != 0){
			local percent = ceil(((Player.Bonuses.bonusRanged.value+ 0.0) / (Player.Statistics[11] + 0.0)) * 100.0)
			characterLogic.addCumulative({text = "Broni dystansowych: "+percent+"%",color = {r = 121, g = 167, b = 121}});
			characterLogic.addCumulative({text = "czas: "+Player.Bonuses.bonusRanged.time+" sec.",color = {r = 121, g = 167, b = 121}});
		}

		if(Player.Bonuses.regenerationHealth.value != 0){
			local percent = ceil(((Player.Bonuses.regenerationHealth.value+ 0.0) / (Player.Statistics[2] + 0.0)) * 100.0)
			characterLogic.addCumulative({text = "Reg zdrowia: "+percent+"%",color = {r = 121, g = 167, b = 121}});
			characterLogic.addCumulative({text = "czas: "+Player.Bonuses.regenerationHealth.time+" sec.",color = {r = 121, g = 167, b = 121}});
		}
		
		if(Player.Bonuses.regenerationMana.value != 0){
			local percent = ceil(((Player.Bonuses.regenerationMana.value+ 0.0) / (Player.Statistics[3] + 0.0)) * 100.0)
			characterLogic.addCumulative({text = "Reg many: "+percent+"%",color = {r = 121, g = 167, b = 121}});
			characterLogic.addCumulative({text = "czas: "+Player.Bonuses.regenerationMana.time+" sec.",color = {r = 121, g = 167, b = 121}});
		}
		
		if(Player.Bonuses.reductionFallingDamage.value != 0){
			local percent = ceil(((Player.Bonuses.reductionFallingDamage.value+ 0.0) / (Player.Statistics[2] + 0.0)) * 100.0)
		
			characterLogic.addCumulative({text = "Redukcja od upadku: "+percent+"%",color = {r = 121, g = 167, b = 121}});
			
			if(Player.Bonuses.reductionFallingDamage.time != 0)
				characterLogic.addCumulative({text = "czas: "+Player.Bonuses.reductionFallingDamage.time+" sec.",color = {r = 121, g = 167, b = 121}});
		}

		if(Player.Bonuses.invSlot != 0)
			characterLogic.addCumulative({text = "Dodatkowe sloty: "+Player.Bonuses.invSlot,color = {r = 121, g = 167, b = 121}});
			
		if(bon == characterLogic.getLen()-1)
			characterLogic.removeLastCumulative()
			
		if(bon == 0 && characterLogic.getLen() == 1)
			characterLogic.removeLastCumulative()
	}

	function Update(instance, bonik = null){
		local _vallue = 0;
		local it = Item.Get(instance);
		
		if(it != null){	
			if(bonik != null){
				it = it.deepcopy();
				foreach(cryId, cryData in bonik){
					
					it[cryData[0]].value = cryData[1];
				
					if("name" in it[cryData[0]].name){
						it[it[cryData[0]].name] = clone it[cryData[0]];
					}else{
						it[it[cryData[0]].name] <- clone it[cryData[0]];
					}
				}
			}		
			if("protection" in it){
				if("edge" in it.protection){
					Player.Protection.edge += it.protection.edge
					Player.Protection.sum += it.protection.edge
				}
				if("blunt" in it.protection){
					Player.Protection.blunt += it.protection.blunt
					Player.Protection.sum += it.protection.blunt
				}
				if("point" in it.protection){
					Player.Protection.point += it.protection.point
					Player.Protection.sum += it.protection.point
				}
				if("fire" in it.protection){
					Player.Protection.fire += it.protection.fire
					Player.Protection.sum += it.protection.fire
				}
				if("magic" in it.protection){
					Player.Protection.magic += it.protection.magic
					Player.Protection.sum += it.protection.magic
				}
			}		
			
			if("bonusHealth" in it && "mode" in it.bonusHealth && "value" in it.bonusHealth){
				_vallue = it.bonusHealth.value
				if(it.bonusHealth.mode == 2){
					_vallue = ((Player.Statistics[2]+0.0) * it.bonusHealth.value/100);
				}
				Player.Bonuses.health += _vallue.tointeger();
			}
			
			if("bonusMana" in it && "mode" in it.bonusMana && "value" in it.bonusMana){
				_vallue = it.bonusMana.value
				if(it.bonusMana.mode == 2){
					_vallue = ((Player.Statistics[3]+0.0) * it.bonusMana.value/100);
				}
				Player.Bonuses.mana += _vallue.tointeger();
			}
			
			if("bonusWisdom" in it && "mode" in it.bonusWisdom && "value" in it.bonusWisdom){
				_vallue = it.bonusWisdom.value
				if(it.bonusWisdom.mode == 2){
					_vallue = ((Player.Statistics[8]+0.0) * it.bonusWisdom.value/100);
				}
				Player.Bonuses.wisdom += _vallue.tointeger();
			}
			
			if("bonusEndurance" in it && "mode" in it.bonusEndurance && "value" in it.bonusEndurance){
				_vallue = it.bonusEndurance.value
				if(it.bonusEndurance.mode == 2){
					_vallue = ((Player.Statistics[18]+0.0) * it.bonusEndurance.value/100);
				}
				Player.Bonuses.endurance += _vallue.tointeger();
			}
			
			if("bonusVitality" in it && "mode" in it.bonusVitality && "value" in it.bonusVitality){
				_vallue = it.bonusVitality.value
				if(it.bonusVitality.mode == 2){
					_vallue = ((Player.Statistics[7]+0.0) * it.bonusVitality.value/100);
				}
				Player.Bonuses.vitality += _vallue.tointeger();
			}
			
			if("bonusInteligence" in it && "mode" in it.bonusInteligence && "value" in it.bonusInteligence){
				_vallue = it.bonusInteligence.value
				if(it.bonusInteligence.mode == 2){
					_vallue = ((Player.Statistics[6]+0.0) * it.bonusInteligence.value/100);
				}
				Player.Bonuses.inteligence += _vallue.tointeger();
			}
			
			if("bonusStrength" in it && "mode" in it.bonusStrength && "value" in it.bonusStrength){
				_vallue = it.bonusStrength.value
				if(it.bonusStrength.mode == 2){
					_vallue = ((Player.Statistics[4]+0.0) * it.bonusStrength.value/100);
				}
				Player.Bonuses.strength += _vallue.tointeger();
			}
			
			if("bonusDexterity" in it && "mode" in it.bonusDexterity && "value" in it.bonusDexterity){
				_vallue = it.bonusDexterity.value
				if(it.bonusDexterity.mode == 2){
					_vallue = ((Player.Statistics[5]+0.0) * it.bonusDexterity.value/100);
				}
				Player.Bonuses.dexterity += _vallue.tointeger();
			}
			
			if("bonusInvSlot" in it){
				Player.Bonuses.invSlot += it.bonusInvSlot;
			}

			if("regenerationHealth" in it && "mode" in it.regenerationHealth && "value" in it.regenerationHealth){
				local _time = ("time" in it.regenerationHealth) ? it.regenerationHealth.time : 0;
				local _repeattime = ("repeattime" in it.regenerationHealth) ? it.regenerationHealth.repeattime : 0;
			
				_vallue = it.regenerationHealth.value
				if(it.regenerationHealth.mode == 2){
					_vallue = ((Player.Statistics[2]+0.0) * it.regenerationHealth.value/100);
				}
				
				Player.Bonuses.regenerationHealth.value += _vallue;
				Player.Bonuses.regenerationHealth.time += _time;							
				if(_repeattime >= Player.Bonuses.regenerationHealth.repeattime)
					Player.Bonuses.regenerationHealth.repeattime = _repeattime;						
			}
			
			if("regenerationMana" in it && "mode" in it.regenerationMana && "value" in it.regenerationMana){
				local _time = ("time" in it.regenerationMana) ? it.regenerationMana.time : 0;
				local _repeattime = ("repeattime" in it.regenerationMana) ? it.regenerationMana.repeattime : 0;
				
				_vallue = it.regenerationMana.value
				if(it.regenerationMana.mode == 2){
					_vallue = ((Player.Statistics[3]+0.0) * it.regenerationMana.value/100);
				}
				
				Player.Bonuses.regenerationMana.value += _vallue;
				Player.Bonuses.regenerationMana.time += _time;							
				if(_repeattime >= Player.Bonuses.regenerationMana.repeattime)
					Player.Bonuses.regenerationMana.repeattime = _repeattime;						
			}
			
			if("reductionFallingDamage" in it && "mode" in it.reductionFallingDamage && "value" in it.reductionFallingDamage){
				local _time = ("time" in it.reductionFallingDamage) ? it.reductionFallingDamage.time : 0;
				_vallue = it.reductionFallingDamage.value
				if(it.reductionFallingDamage.mode == 2){
					_vallue = ((Player.Statistics[2]+0.0) * it.reductionFallingDamage.value/100);
				}

				Player.Bonuses.reductionFallingDamage.value += _vallue;
				Player.Bonuses.reductionFallingDamage.time += _time;	
			}
			
			if("bonusMeele" in it && "mode" in it.bonusMeele && "value" in it.bonusMeele){
				local _time = ("time" in it.bonusMeele) ? it.bonusMeele.time : 0;
				_vallue = it.bonusMeele.value
				if(it.bonusMeele.mode == 2){
					local summeele = Player.Statistics[9] + Player.Statistics[10];
					_vallue = ((summeele+0.0) * it.bonusMeele.value/100);
				}

				Player.Bonuses.bonusMeele.value += _vallue;
				Player.Bonuses.bonusMeele.time += _time;	
			}

			if("bonusRanged" in it && "mode" in it.bonusRanged && "value" in it.bonusRanged){
				local _time = ("time" in it.bonusRanged) ? it.bonusRanged.time : 0;
				_vallue = it.bonusRanged.value
				if(it.bonusRanged.mode == 2){
					_vallue = ((Player.Statistics[11]+0.0) * it.bonusRanged.value/100);
				}

				Player.Bonuses.bonusRanged.value += _vallue;
				Player.Bonuses.bonusRanged.time += _time;	
			}

			if("protectionMonsterBonus" in it && "mode" in it.protectionMonsterBonus && "value" in it.protectionMonsterBonus && "type" in it.protectionMonsterBonus){
				local _time = ("time" in it.protectionMonsterBonus) ? it.protectionMonsterBonus.time : 0;
			
				if(!(it.protectionMonsterBonus.type in Player.Bonuses.protectionMonsterBonus)){
					Player.Bonuses.protectionMonsterBonus[it.protectionMonsterBonus.type] <- {
						value = 0,
						time = 0,
						type = it.protectionMonsterBonus.type,
					}
				}
				if(it.protectionMonsterBonus.type in Player.Bonuses.protectionMonsterBonus){
					_vallue = it.protectionMonsterBonus.value
					if(it.protectionMonsterBonus.mode == 2){
						_vallue = ((_vallue+0.0) * 100/100);
					}				
					Player.Bonuses.protectionMonsterBonus[it.protectionMonsterBonus.type].value += _vallue
					Player.Bonuses.protectionMonsterBonus[it.protectionMonsterBonus.type].time += _time;
					
					if(Player.Bonuses.protectionMonsterBonus[it.protectionMonsterBonus.type].value >= 100)
						Player.Bonuses.protectionMonsterBonus[it.protectionMonsterBonus.type].value = 100;
				}
			}
			
			if("damageMonsterBonus" in it && "mode" in it.damageMonsterBonus && "value" in it.damageMonsterBonus && "type" in it.damageMonsterBonus){
				local _time = ("time" in it.damageMonsterBonus) ? it.damageMonsterBonus.time : 0;
			
				if(!(it.damageMonsterBonus.type in Player.Bonuses.damageMonsterBonus)){
					Player.Bonuses.damageMonsterBonus[it.damageMonsterBonus.type] <- {
						value = 0,
						time = 0,
						type = it.damageMonsterBonus.type,
					}
				
				}
				if(it.damageMonsterBonus.type in Player.Bonuses.damageMonsterBonus){
					_vallue = it.damageMonsterBonus.value
					if(it.damageMonsterBonus.mode == 2){
						_vallue = ((_vallue+0.0) * 100/100);
					}				
				
					Player.Bonuses.damageMonsterBonus[it.damageMonsterBonus.type].value += _vallue
					Player.Bonuses.damageMonsterBonus[it.damageMonsterBonus.type].time += _time;
					
					if(Player.Bonuses.damageMonsterBonus[it.damageMonsterBonus.type].value >= 100)
						Player.Bonuses.damageMonsterBonus[it.damageMonsterBonus.type].value = 100;
				}
			}

			if("bonusPerception" in it && "mode" in it.bonusPerception && "value" in it.bonusPerception){
				_vallue = it.bonusPerception.value

				Player.Bonuses.perception += _vallue.tointeger();
				
				if(Player.Bonuses.perception >= 100)
					Player.Bonuses.perception = 100;
			}			
		}	
	}
	
	function calcSum(weapon = null){
		playerStructure.clearPlayerDamageData();
		foreach(ids,data in EquipedList){
			local it = Item.Get(getItemInstanceFromIndex(data.inst));
			if(it != null){
				local _item = inventory.getItemInventory(data.id)
				if(_item != false){
					if(weapon != null && "type" in it && it.type == "WEAPON" && weapon != data.inst)
						continue;
						
					//Próba raz raz!
				
					Update(getItemInstanceFromIndex(data.inst))
					if("crystals" in _item.parameters && _item.parameters.crystals.len() != 0){
						foreach(nameCrystal, bonusesCrystal in _item.parameters.crystals){
							Update(nameCrystal,bonusesCrystal);
						}
					}
				}
			}
		}
		hud.updateBonusEndurance()
	}

	
	function onPlayerChangeWeaponMode(pid, oldWM, newWM){
		if(pid != heroId)
			return;
	
		local weapon = "";
	
		if("MEELE" in EquipedList){
			if(newWM == 3 || newWM == 4)
				weapon = EquipedList["MEELE"];
		}
		if("RANGED" in EquipedList){
			if(newWM == 5 || newWM == 6)
				weapon = EquipedList["RANGED"];
		}
			
		if(newWM == 7)
			weapon = {inst = Player.Speel};
		
			
		if(weapon == "" || hud.useTool != -1){
			Player.WeaponUseNow = -1;
			Player.Damage.sum = 0;
			Player.Damage.edge = 0;
			Player.Damage.blunt = 0;
			Player.Damage.point = 0;
			Player.Damage.fire = 0;
			Player.Damage.magic = 0;
			Player.Bonuses.effect.type = null;
			Player.Bonuses.effect.value = 0;
			Player.Bonuses.effect.time = 0;
			return;
		}
	
		local it = Item.Get(getItemInstanceFromIndex(weapon.inst));
		if(it != null){
			if("damage" in it){
				if("edge" in it.damage){
					Player.Damage.edge = it.damage.edge
					Player.Damage.sum += it.damage.edge
				}
				if("blunt" in it.damage){
					Player.Damage.blunt = it.damage.blunt
					Player.Damage.sum += it.damage.blunt
				}
				if("point" in it.damage){
					Player.Damage.point = it.damage.point
					Player.Damage.sum += it.damage.point
				}
				if("fire" in it.damage){
					Player.Damage.fire = it.damage.fire
					Player.Damage.sum += it.damage.fire
				}
				if("magic" in it.damage){
					Player.Damage.magic = it.damage.magic
					Player.Damage.sum += it.damage.magic
				}
			}
		
			if("effect" in it && "mode" in it.effect && "value" in it.effect && "time" in it.effect && "type" in it.effect){
				local _vallue = it.effect.value
				if(it.effect.mode == 2){
					_vallue = ((Player.Damage.sum+0.0) * it.effect.value/100);
				}
				
				Player.Bonuses.effect.type = it.effect.type;
				Player.Bonuses.effect.time = it.effect.time;
				Player.Bonuses.effect.value = _vallue;
			}
			
			Player.WeaponUseNow = weapon.inst;
		}
	}
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.SEND_DMG:
				local apid = packet.readInt32();
				local dmg = packet.readInt32();
				hud.addDmgText(apid,dmg.tostring());
			break;
		}
	}
	
	function calcMultipler(value,coile,getCalc){
		local sum = 0;
		local num = value/coile
		local num2 = coile*num;
		if(value > num2)
			num++;

		if(num > 1){
			for(local i = 1; i <= num; i++){
				if(i == num){
					sum = sum + ((value - num2) * getCalc[i-1]);
				}else{
					sum = sum + (coile * getCalc[i-1]);
				}
			}
		}else{
			sum = sum + (value * getCalc[0]);
		}
		return sum;
	}
}
addEventHandler("onPlayerChangeWeaponMode", DamageSystem.onPlayerChangeWeaponMode.bindenv(DamageSystem));
addEventHandler("onPacket", DamageSystem.onPacket.bindenv(DamageSystem));