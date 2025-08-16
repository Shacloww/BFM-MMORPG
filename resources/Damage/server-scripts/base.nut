/*

	Developed by Retrok

	//update hp i many + bonus hp i many liczyæ
*/

class DamageSystem {
	function Update(pid,instance, bonik = null){
		local it = Item.Get(instance);
					
		if(it != null){
			if(bonik != null){
				foreach(cryId, cryData in bonik){
					it[cryData[0].tointeger()].value = cryData[1];
		
					if("name" in it[cryData[0].tointeger()].name){
						it[it[cryData[0].tointeger()].name] = it[cryData[0].tointeger()];
					}else{
						it[it[cryData[0].tointeger()].name] <- it[cryData[0].tointeger()];
					}
				}
			}		
		
			local _vallue = 0;
			if("protection" in it){
				if("edge" in it.protection){
					Player[pid].Protection.edge += it.protection.edge
					Player[pid].Protection.sum += it.protection.edge
				}
				if("blunt" in it.protection){
					Player[pid].Protection.blunt += it.protection.blunt
					Player[pid].Protection.sum += it.protection.blunt
				}
				if("point" in it.protection){
					Player[pid].Protection.point += it.protection.point
					Player[pid].Protection.sum += it.protection.point
				}
				if("fire" in it.protection){
					Player[pid].Protection.fire += it.protection.fire
					Player[pid].Protection.sum += it.protection.fire
				}
				if("magic" in it.protection){
					Player[pid].Protection.magic += it.protection.magic
					Player[pid].Protection.sum += it.protection.magic
				}
			}		
			
			if("bonusHealth" in it && "mode" in it.bonusHealth && "value" in it.bonusHealth){
				_vallue = it.bonusHealth.value
				if(it.bonusHealth.mode == 2){
					_vallue = ((Player[pid].Statistics[2]+0.0) * it.bonusHealth.value/100);
				}
				Player[pid].Bonuses.health += _vallue.tointeger();
			}
			
			if("bonusMana" in it && "mode" in it.bonusMana && "value" in it.bonusMana){
				_vallue = it.bonusMana.value
				if(it.bonusMana.mode == 2){
					_vallue = ((Player[pid].Statistics[3]+0.0) * it.bonusMana.value/100);
				}
				Player[pid].Bonuses.mana += _vallue.tointeger();
			}
			
			if("bonusWisdom" in it && "mode" in it.bonusWisdom && "value" in it.bonusWisdom){
				_vallue = it.bonusWisdom.value
				if(it.bonusWisdom.mode == 2){
					_vallue = ((Player[pid].Statistics[8]+0.0) * it.bonusWisdom.value/100);
				}
				Player[pid].Bonuses.wisdom += _vallue.tointeger();
			}
			
			if("bonusVitality" in it && "mode" in it.bonusVitality && "value" in it.bonusVitality){
				_vallue = it.bonusVitality.value
				if(it.bonusVitality.mode == 2){
					_vallue = ((Player[pid].Statistics[7]+0.0) * it.bonusVitality.value/100);
				}
				Player[pid].Bonuses.vitality += _vallue.tointeger();
			}
			
			if("bonusInteligence" in it && "mode" in it.bonusInteligence && "value" in it.bonusInteligence){
				_vallue = it.bonusInteligence.value
				if(it.bonusInteligence.mode == 2){
					_vallue = ((Player[pid].Statistics[6]+0.0) * it.bonusInteligence.value/100);
				}
				Player[pid].Bonuses.inteligence += _vallue.tointeger();
			}
			
			if("bonusStrength" in it && "mode" in it.bonusStrength && "value" in it.bonusStrength){
				_vallue = it.bonusStrength.value
				if(it.bonusStrength.mode == 2){
					_vallue = ((Player[pid].Statistics[4]+0.0) * it.bonusStrength.value/100);
				}
				Player[pid].Bonuses.strength += _vallue.tointeger();
			}
			
			if("bonusDexterity" in it && "mode" in it.bonusDexterity && "value" in it.bonusDexterity){
				_vallue = it.bonusDexterity.value
				if(it.bonusDexterity.mode == 2){
					_vallue = ((Player[pid].Statistics[5]+0.0) * it.bonusDexterity.value/100);
				}
				Player[pid].Bonuses.dexterity += _vallue.tointeger();
			}
			
			if("bonusInvSlot" in it){
				Player[pid].Bonuses.invSlot += it.bonusInvSlot;
			}

			if("regenerationHealth" in it && "mode" in it.regenerationHealth && "value" in it.regenerationHealth){
				local _time = ("time" in it.regenerationHealth) ? it.regenerationHealth.time : 0;
				local _repeattime = ("repeattime" in it.regenerationHealth) ? it.regenerationHealth.repeattime : 0;			
			
				_vallue = it.regenerationHealth.value
				if(it.regenerationHealth.mode == 2){
					_vallue = ((Player[pid].Statistics[2]+0.0) * it.regenerationHealth.value/100);
				}
				
				Player[pid].Bonuses.regenerationHealth.value += _vallue;
				Player[pid].Bonuses.regenerationHealth.time += _time;							
				if(_repeattime >= Player[pid].Bonuses.regenerationHealth.repeattime)
					Player[pid].Bonuses.regenerationHealth.repeattime = _repeattime;						
			}
			
			if("regenerationMana" in it && "mode" in it.regenerationMana && "value" in it.regenerationMana){
				local _time = ("time" in it.regenerationMana) ? it.regenerationMana.time : 0;
				local _repeattime = ("repeattime" in it.regenerationMana) ? it.regenerationMana.repeattime : 0;		
				
				_vallue = it.regenerationMana.value
				if(it.regenerationMana.mode == 2){
					_vallue = ((Player[pid].Statistics[3]+0.0) * it.regenerationMana.value/100);
				}
				
				Player[pid].Bonuses.regenerationMana.value += _vallue;
				Player[pid].Bonuses.regenerationMana.time += _time;							
				if(_repeattime >= Player[pid].Bonuses.regenerationMana.repeattime)
					Player[pid].Bonuses.regenerationMana.repeattime = _repeattime;						
			}
			
			if("reductionFallingDamage" in it && "mode" in it.reductionFallingDamage && "value" in it.reductionFallingDamage){
				local _time = ("time" in it.reductionFallingDamage) ? it.reductionFallingDamage.time : 0;
				_vallue = it.reductionFallingDamage.value
				if(it.reductionFallingDamage.mode == 2){
					_vallue = ((Player[pid].Statistics[2]+0.0) * it.reductionFallingDamage.value/100);
				}

				Player[pid].Bonuses.reductionFallingDamage.value += _vallue;
				Player[pid].Bonuses.reductionFallingDamage.time += _time;	
			}
			
			if("bonusMeele" in it && "mode" in it.bonusMeele && "value" in it.bonusMeele){
				local _time = ("time" in it.bonusMeele) ? it.bonusMeele.time : 0;
				_vallue = it.bonusMeele.value
				if(it.bonusMeele.mode == 2){
					local summeele = Player[pid].Statistics[9] + Player[pid].Statistics[10];
					_vallue = ((summeele+0.0) * it.bonusMeele.value/100);
				}

				Player[pid].Bonuses.bonusMeele.value += _vallue;
				Player[pid].Bonuses.bonusMeele.time += _time;	
			}

			if("bonusRanged" in it && "mode" in it.bonusRanged && "value" in it.bonusRanged){
				local _time = ("time" in it.bonusRanged) ? it.bonusRanged.time : 0;
				_vallue = it.bonusRanged.value
				if(it.bonusRanged.mode == 2){
					_vallue = ((Player[pid].Statistics[11]+0.0) * it.bonusRanged.value/100);
				}

				Player[pid].Bonuses.bonusRanged.value += _vallue;
				Player[pid].Bonuses.bonusRanged.time += _time;	
			}

			if("protectionMonsterBonus" in it && "mode" in it.protectionMonsterBonus && "value" in it.protectionMonsterBonus && "type" in it.protectionMonsterBonus){
				local _time = ("time" in it.protectionMonsterBonus) ? it.protectionMonsterBonus.time : 0;
				
				if(!(it.type in Player[pid].Bonuses.protectionMonsterBonus)){
					Player[pid].Bonuses.protectionMonsterBonus[it.protectionMonsterBonus.type] <- {
						value = 0,
						time = 0,
						type = it.protectionMonsterBonus.type,
					}
				
				}
				if(it.protectionMonsterBonus.type in Player[pid].Bonuses.protectionMonsterBonus){
					_vallue = it.protectionMonsterBonus.value
					if(it.protectionMonsterBonus.mode == 2){
						_vallue = ((_vallue+0.0) * 100/100);
					}				
				
					Player[pid].Bonuses.protectionMonsterBonus[it.protectionMonsterBonus.type].value += _vallue
					Player[pid].Bonuses.protectionMonsterBonus[it.protectionMonsterBonus.type].time += _time;
					
					if(Player[pid].Bonuses.protectionMonsterBonus[it.protectionMonsterBonus.type].value >= 100)
						Player[pid].Bonuses.protectionMonsterBonus[it.protectionMonsterBonus.type].value = 100;
				}
			}
			
			if("damageMonsterBonus" in it && "mode" in it.damageMonsterBonus && "value" in it.damageMonsterBonus && "type" in it.damageMonsterBonus){
				local _time = ("time" in it.damageMonsterBonus) ? it.damageMonsterBonus.time : 0;
			
				if(!(it.type in Player[pid].Bonuses.damageMonsterBonus)){
					Player[pid].Bonuses.damageMonsterBonus[it.damageMonsterBonus.type] <- {
						value = 0,
						time = 0,
						type = it.damageMonsterBonus.type,
					}
				
				}
				if(it.damageMonsterBonus.type in Player[pid].Bonuses.damageMonsterBonus){
					_vallue = it.damageMonsterBonus.value
					if(it.damageMonsterBonus.mode == 2){
						_vallue = ((_vallue+0.0) * 100/100);
					}				
				
					Player[pid].Bonuses.damageMonsterBonus[it.damageMonsterBonus.type].value += _vallue;
					Player[pid].Bonuses.damageMonsterBonus[it.damageMonsterBonus.type].time += _time;
					
					if(Player[pid].Bonuses.damageMonsterBonus[it.damageMonsterBonus.type].value >= 100)
						Player[pid].Bonuses.damageMonsterBonus[it.damageMonsterBonus.type].value = 100;
				}
			}

			if("bonusPerception" in it && "mode" in it.bonusPerception && "value" in it.bonusPerception){
				_vallue = it.bonusPerception.value

				Player[pid].Bonuses.perception += _vallue.tointeger();
				
				if(Player[pid].Bonuses.perception >= 100)
					Player[pid].Bonuses.perception = 100;
			}

			if("bonusEndurance" in it && "mode" in it.bonusEndurance && "value" in it.bonusEndurance){
				_vallue = it.bonusEndurance.value
				if(it.bonusEndurance.mode == 2){
					_vallue = ((Player[pid].Statistics[18]+0.0) * it.bonusEndurance.value/100);
				}
				Player[pid].Bonuses.endurance += _vallue.tointeger();
			}			
		}	
	}
	
	function calcSum(pid, weapon = null){
		if(playerController.isPlayerConnected(pid)){
			playerStructure.clearPlayerDamageData(pid);	
			local result = MySQL.GetAll("SELECT * FROM items_"+Player[pid].Uid_character+" WHERE eqiped = '1'");
			if(result){
				foreach(i, val in result){
					local instance = result[i]["instance"];
					
					local it = Item.Get(instance)
					
					if(it != null){
						if("type" in it){			
							if(weapon != null && it.type == "SPEEL" && weapon != Daedalus.index(instance) && Player[pid].Meele == -1){
								continue;		
							}else if(weapon != null && it.type == "WEAPON" && weapon != Daedalus.index(instance) && Player[pid].Speel == -1){
								continue;
							}else if(weapon != null && Player[pid].Speel != -1 && Player[pid].Meele != -1){
								local itMeele = Item.Get(getItemInstanceFromIndex(Player[pid].Meele))
								if(itMeele == null || (itMeele.type == "ANKLET" && Player[pid].Meele != Daedalus.index(instance) && Player[pid].Speel == weapon))
									continue;
							}

						}
					}
					
					this.Update(pid,instance);
					local _item = JSON.parse_ansi(result[i]["data"]);
					
					if("crystals" in _item && _item.crystals.len() != 0){
						foreach(nameCrystal, bonusesCrystal in _item.crystals){
							this.Update(pid,nameCrystal,bonusesCrystal);
						}
					}	
				}
			}
			Statistics.updateStatisticWithBonuses(pid);
		}
	}

	function onPlayerBite(pid,kid,_dmg){
		if(pid < getMaxSlots() && kid < getMaxSlots()){		

			//Redukcja obra¿eñ przebicie
			local dmg = DamageCalculation.start(kid, pid);
			
			if(Player[kid].Bonuses.effect.type != null && Player[kid].Bonuses.effect.value != 0 && Player[kid].Bonuses.effect.time != 0){
				local change_action = Utils.randomNumber(0,100);
				if(Player[kid].Statistics[14] > change_action)		
					Skill.Execute(kid, Player[kid].Bonuses.effect.value,[pid],Player[kid].Bonuses.effect.time,true);
			}
				
			local packet = Packet(PacketId.SEND_DMG);
			packet.writeInt32(pid)
			packet.writeInt32(abs(dmg));
			packet.send(kid,RELIABLE);			
				
				
			local newhp = getPlayerHealth(pid) + dmg;
			
			//print(newhp)
			if(newhp <= 20){
				if(DeathManager.getPlayerWounded(pid) == false){
					playerController.setPlayerDatabase(kid,"playerkills",1)
					if(Player[pid].Statistics[19] <= -100){
						experienceController.Remove(pid,10,true)
					}else{
						if(Player[pid].Statistics[19] >= 0)
							Statistics.setStatistic(kid,19,DeathManager.Match(kid,pid),true)
						
						experienceController.Remove(pid,3,true)
					}
				}
				eventValue(0);
				//cancelEvent();
				setPlayerHealth(pid,19);
				Statistics.updateHealth(pid,19)
				return;
			}		
			
			eventValue(dmg);
		}
	}
	
	function isUseTool(pid,wm){
		if(Player[pid].UseTool != -1){
			if(wm == 3 || wm == 4){
				if(Daedalus.index(getPlayerMeleeWeapon(pid)) == Player[pid].UseTool){
					return true;
				}
			}else if(wm == 5 || wm == 6){
				if(Daedalus.index(getPlayerRangedWeapon(pid)) == Player[pid].UseTool){
					return true;
				}
			}
		}
		return false;
	}
	
	function onPlayerChangeWeaponMode(pid, oldWM, newWM){
		if(pid >= getMaxSlots())
			return;
			
		local weapon = -1;
		if(newWM == 3 || newWM == 4) weapon = Player[pid].Meele;		
		if(newWM == 5 || newWM == 6) weapon = Player[pid].Ranged;	
		if(newWM == 7) weapon = Player[pid].Speel;
			
		//Console.debug("Actual weaponmode: "+newWM);	
		if(weapon != -1)
			this.calcSum(pid,weapon);
			
		if(weapon == -1 || this.isUseTool(pid,newWM)){
			Player[pid].WeaponUseNow = -1;
			Player[pid].Damage.sum = 0;
			Player[pid].Damage.edge = 0;
			Player[pid].Damage.blunt = 0;
			Player[pid].Damage.point = 0;
			Player[pid].Damage.fire = 0;
			Player[pid].Damage.magic = 0;
			Player[pid].Bonuses.effect.type = null;
			Player[pid].Bonuses.effect.value = 0;
			Player[pid].Bonuses.effect.time = 0;
			return;
		}else{
		
		}

		local it = Item.Get(getItemInstanceFromIndex(weapon));
		if(it != null){
			if("damage" in it){
				if("edge" in it.damage){
					Player[pid].Damage.edge = it.damage.edge
					Player[pid].Damage.sum += it.damage.edge
				}
				if("blunt" in it.damage){
					Player[pid].Damage.blunt = it.damage.blunt
					Player[pid].Damage.sum += it.damage.blunt
				}
				if("point" in it.damage){
					Player[pid].Damage.point = it.damage.point
					Player[pid].Damage.sum += it.damage.point
				}
				if("fire" in it.damage){
					Player[pid].Damage.fire = it.damage.fire
					Player[pid].Damage.sum += it.damage.fire
				}
				if("magic" in it.damage){
					Player[pid].Damage.magic = it.damage.magic
					Player[pid].Damage.sum += it.damage.magic
				}
			}
		
			if("effect" in it && "value" in it.effect && "time" in it.effect && "type" in it.effect){
				local _vallue = it.effect.value
				
				Player[pid].Bonuses.effect.type = it.effect.type;
				Player[pid].Bonuses.effect.time = it.effect.time;
				Player[pid].Bonuses.effect.value = _vallue;
			}
			
			Player[pid].WeaponUseNow = weapon;
		}
	}
	
	function onPlayerChangeHealth(pid,oldHP,newHP){
		if(playerController.isPlayerConnected(pid)){
			if(oldHP == Player[pid].Statistics[2]){
				Statistics.updateHealth(pid,newHP)
			}
		}
	}
	
	function onPlayerChangeMana(pid,oldMP,newMP){
		if(playerController.isPlayerConnected(pid)){
			if(oldMP == Player[pid].Statistics[3]){
				Statistics.updateMana(pid,newMP)
			}
		}
	}
	
	function calcMultipler(value,coile,getCalc){
		local sum = 0;
		local num = value/coile
		local num2 = coile*num;
		if(value >= num2)
			num++;

		if(num > 1){
			for(local i = 1; i <= num; i++){
				if(i-1 in getCalc){		
					if(i == num){
						sum = sum + ((value - num2) * getCalc[i-1]);
					}else{
						sum = sum + (coile * getCalc[i-1]);
					}
				}
			}
		}else{
			sum = sum + (value * getCalc[0]);
		}
		return sum;
	}	
}
addEventHandler("onPlayerBite", DamageSystem.onPlayerBite.bindenv(DamageSystem));
addEventHandler("onPlayerChangeWeaponMode", DamageSystem.onPlayerChangeWeaponMode.bindenv(DamageSystem));
addEventHandler("onPlayerChangeHealth", DamageSystem.onPlayerChangeHealth.bindenv(DamageSystem));
addEventHandler("onPlayerChangeMana", DamageSystem.onPlayerChangeMana.bindenv(DamageSystem));