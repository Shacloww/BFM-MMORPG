/*

	Developed by Retrok

*/
local _removeItem  = removeItem 

local LIMIT_INVENTORY = 49;

class Inventory {

	function getLastId(uid_character){
		local item = MySQL.Get("SHOW TABLE STATUS LIKE 'items_" + uid_character + "'");
		if(item){
			return item["Auto_increment"] - 1;
		}
	}

	function makeTable(uid_character)
		MySQL.Set("CREATE TABLE items_" + uid_character + " (id int NOT NULL AUTO_INCREMENT, instance text, amount int(11), data text, eqiped int(1) NOT NULL DEFAULT '0', PRIMARY KEY (id)) DEFAULT CHARSET=utf8");

	function checkStackItem(instance){
		local it = Item.Get(instance);
		if(it == null)
			return true;
			
		if("type" in it){
			if(it.type == "ARMOR" || it.type == "WEAPON" || it.type == "JEWELRY" || ("mode" in it && it.mode == "RUNE"))
				return false;
		}
		return true;
	}
	
	function checkPassedData(data_1, data_2){
		//https://stackoverflow.com/questions/6229197/how-to-know-if-two-arrays-have-the-same-values
		foreach(id, data in data_1){
		
		}
	}

	function mergeNewItem(pid,instance){
		local it = Item.Get(instance);
		if(it != null){
			if("upgrades" in it){
				local crystals = {};
				local crystalList = [];
				local crystalIndex = [];			
				local crystalName = [];			
				local random = rand() % 100
				local lastid = null
				local lastcount = 0;
				local one = true;
				foreach(id, merge in it.upgrades){
					local randomBonus = Item.Get(merge.instance);
					if(randomBonus != null){
						local mergechance = merge.chance; 
						if(it.upgrades.len() - 1 == id){
							mergechance += 1;
						}
						
						local last = (lastid != null) ? it.upgrades[lastid].chance : 0
						lastcount += last
						
						//print(""+randomBonus.instantBonus.id);
						if(random >= lastcount && random < lastcount + mergechance){
							if(randomBonus.instantBonus.id != -1){
								local bonus = randomBonus[randomBonus.instantBonus.id];
								
								crystalList.append([(randomBonus.instantBonus.id).tointeger(), Utils.randomNumber(bonus.value,bonus.value + bonus.offset)]);
								crystalName.append(bonus.name);
								crystalIndex.append((randomBonus.instantBonus.id).tointeger());
							}							
						
							for(local i = 0; i < randomBonus.countRandomBonuses; i++){
								
							local randomBon = Utils.randomNumberExcept(1,randomBonus.amountBonuses,crystalIndex)
						
								//Not the same
								if(randomBon.tointeger() in randomBonus){
									local bonus = randomBonus[randomBon.tointeger()];

									if(crystalName.find(bonus.name) != null)
										continue;
									
									foreach(_id, _data in randomBonus){
										if(_id == "instantBonus" || _id == "amountBonuses")
											continue;												
										local _name = ("name" in _data) ? _data.name : ""
										
										if(bonus.name == _name){
											crystalIndex.append(_id.tointeger());				
										}
									}

									crystalList.append([randomBon.tointeger(), Utils.randomNumber(bonus.value,bonus.value + bonus.offset)]);
									crystalIndex.append(randomBon.tointeger());
									crystalName.append(bonus.name);
								}
							}

							if(!(merge.instance in crystals))
								crystals[merge.instance] <- crystalList;
							return {crystals = crystals, attainability = ("attainability" in merge) ? merge.attainability : ""};
						}
					}
					lastid = id;
				}
			}
		}	
		
		return null
	}


	function addItem(pid,data,uidChar = -1, newit = true){
		local _instance = "Instance" in data ? data.Instance : Daedalus.index("ITMI_GOLD");
		local _amount = "Amount" in data ? data.Amount : 1;
		local _id = "Id" in data ? data.Id : -1;
		local _use = "IsUse" in data ? data.IsUse : 0;
		
		local parametersList = "Parameters" in data ? data.Parameters : {};
		/*
		foreach(idparam in Item.getParameters()){
			local parameterdata = idparam in data ? data[idparam] : "";
			if(!((idparam).tolower() in parametersList))
				parametersList[(idparam).tolower()] <- parameterdata;
		}
	*/
	
		local insttext = getItemInstanceFromIndex(_instance);
		if(insttext == null) return;
	
		giveItem(pid,insttext,_amount.tointeger());
		
		local uidCh = (Player[pid].Uid_character != -1) ? uidChar : Player[pid].Uid_character;
		
		if(newit){
			if(!("crystals" in parametersList)){
				local merge = mergeNewItem(pid,insttext)
				if(merge != null){
					parametersList.crystals <- merge.crystals;
					parametersList.attainability <- merge.attainability;
				}
			}	
		}

		local result = MySQL.Get("SELECT * FROM items_"+uidCh+" WHERE instance = '" + insttext + "'");
		if(result){
			if(checkStackItem(insttext)){
				_amount = _amount + result["amount"].tointeger();
				MySQL.Set("UPDATE items_"+uidCh+" SET amount = '"+_amount+"' WHERE instance = '"+insttext+"'");
				sendItemToInventory(pid, result["id"].tointeger(), _instance, _amount)
			}else{
				for(local i = 0; i < _amount; ++i){
					local parameterString = JSONEncoder.encode(parametersList);
					local query = MySQL.Set("INSERT INTO items_"+uidCh+" (instance,amount,data,eqiped) VALUES ('"+insttext+"','"+1+"','"+parameterString+"','"+_use+"')")
					if(query != false && typeof(query) == "integer")	
						sendItemToInventory(pid, query, _instance, 1,_use, parameterString)
				}
			}
		}else{	
			if(checkStackItem(instance)){
				local parameterString = JSONEncoder.encode(parametersList);
				local query = MySQL.Set("INSERT INTO items_"+uidCh+" (instance,amount,data,eqiped) VALUES ('"+insttext+"','"+_amount+"','"+parameterString+"','"+_use+"')")
				if(query != false && typeof(query) == "integer")	
					sendItemToInventory(pid, query, _instance, _amount,_use, parameterString)
			}else{ 
				for(local i = 0; i < _amount; ++i){
					local parameterString = JSONEncoder.encode(parametersList);
					local query = MySQL.Set("INSERT INTO items_"+uidCh+" (instance,amount,data,eqiped) VALUES ('"+insttext+"','"+1+"','"+parameterString+"','"+_use+"')")
					if(query != false && typeof(query) == "integer")
						sendItemToInventory(pid, query _instance, 1,_use, parameterString)		
				}			
			}
		}
		
		//print("GetLast Auto_increment items_"+uidCh+" "+getLastId(uidCh));
	}
	
	function removePlayerItem(pid,id,amount){
		if(playerController.isPlayerConnected(pid)){
			local result = MySQL.Get("SELECT * FROM items_"+Player[pid].Uid_character+" WHERE id = '" + id + "'");
			if(result){
				if(result["eqiped"].tointeger() == 1)
					Inventory.setEquipMode(pid,result["instance"],-1, true);
					
			
				local instance = Daedalus.index(result["instance"]);
			
				_removeItem(pid,result["instance"],amount);
				amount = result["amount"].tointeger() - amount;
				if(amount <= 0){
					MySQL.Set("DELETE FROM items_"+Player[pid].Uid_character+" WHERE id = '" + id + "'");
				}else{
					MySQL.Set(format("UPDATE items_"+Player[pid].Uid_character+" SET amount = '%d' WHERE id = '%d'", amount, id));
				}
				sendItemToInventory(pid, result["id"].tointeger(), instance, amount)
			}
		}
	}
	
	function sendItemToInventory(pid,id,instance,amount,use = 0,parameters = ""){
		local packet = Packet(PacketId.INV_ADDITEM);
		packet.writeInt32(id);
		packet.writeInt32(instance);
		packet.writeInt32(amount);
		packet.writeInt8(use);
		packet.writeString(parameters);
		packet.send(pid,RELIABLE);
	}
	
	function loadItems(pid){
		if(playerController.isPlayerConnected(pid)){
			local items = MySQL.GetAll("SELECT * FROM items_"+Player[pid].Uid_character);
			if(items){
				foreach(item in items){
					if(getItemInstanceFromIndex(item["instance"]) == null)
						continue;
					
					giveItem(pid,item["instance"],item["amount"].tointeger());
						
					sendItemToInventory(pid, item["id"].tointeger(), Daedalus.index(item["instance"]),item["amount"].tointeger(),item["eqiped"].tointeger(), item["data"])
				}
				return true;
			}
		}	
	}
	
	function clearItems(pid){
		local items = MySQL.GetAll("SELECT * FROM items_"+Player[pid].Uid_character);
		if(items){
			foreach(i, val in items){
				_removeItem(pid,items[i]["instance"],items[i]["amount"].tointeger());
			}
		}
	}
	
	function isEquiped(pid,instance){
		if(playerController.isPlayerConnected(pid)){
			local items = MySQL.GetAll("SELECT * FROM items_"+Player[pid].Uid_character+" WHERE eqiped = '1' AND instance = '"+ instance +"'");
			if(items){
				return true;
			}
			
			if(Player[pid].UseTool != -1 && Player[pid].UseTool == Daedalus.index(instance))
				return true;
		}
		return false;
	}
	
	function isUnequiped(pid,instance){
		if(playerController.isPlayerConnected(pid)){
			local items = MySQL.GetAll("SELECT * FROM items_"+Player[pid].Uid_character+" WHERE eqiped = '0' AND instance = '"+ instance +"'");
			if(items){
				return true;
			}
			
			if(Player[pid].UseTool != -1 && Player[pid].UseTool == Daedalus.index(instance))
				return false;
		}
		return false;
	}	
	
	function setItemInstance(pid,id,instance,checkDB = false){
		if(checkDB){
			local result = MySQL.Get("SELECT * FROM items_"+Player[pid].Uid_character+" WHERE id = '" + id + "'");
			if(!(result))
				return;
		}
		
		MySQL.Set("UPDATE items_"+Player[pid].Uid_character+" SET instance = '"+getItemInstanceFromIndex(instance)+"' WHERE id = '"+id+"'");
		
		local packet = Packet(PacketId.INV_UPDATEITEMINSTANCE)
		packet.writeInt32(id);
		packet.writeInt32(instance);
		packet.send(pid,RELIABLE);
	}
	
	function useSummonScroll(pid,itemid){
		local it = Item.Get(getItemInstanceFromIndex(itemid));
		if(it != null){
			if(it.type == "SPEEL"){
				if("species" in it && it.species == "SUMMONMOUNT"){
					local mount = Mount.isRiding(pid);
					if(mount == false){
						if(Player[pid].SummonMount == null){
							local pos = getPlayerPosition(pid);
							local visual = null;
							
							local mountindex = ("mount" in it) ? it.mount : "";
							if(mountindex == "")
								return;
							
							local ids = AI.Npc.Create({
								Index = mountindex,
								DatabaseUid = "random", 
								Health = 10000,
								Mana = 0,
								Position = {x = pos.x, y = pos.y, z = pos.z, angle = getPlayerAngle(pid)},
								World = getPlayerWorld(pid),
								Visual = (visual != null) ? {bodyModel = null, bodyTxt = null, headModel = null, headTxt = null} : null,	
								Reload = false,
								Native = pid,
								MdsRide = ("mountmds" in it) ? it.mountmds : "HUMANS_HORSE2.MDS"
							});
							
							playAni(pid,"T_PRACTICEMAGIC");

							Player[pid].SummonMount = ids
						}
					}else{
						if(mount in AI.List)
							AI.Npc.Destroy(mount);	
							
						Mount.ride(false,pid);
					}
				}
			}
		}
	}
	
	function setEquipMode(pid,instance,ringid,all = false){
		local it = Item.Get(instance);
		if(it != null){
			local id_inst = Daedalus.index(instance);
			if(it.type == "COSTUME"){
				if(id_inst == Player[pid].Armor_Costume){
					Player[pid].Armor_Costume = -1;
				}else{
					Player[pid].Armor_Costume = id_inst;
				}			
				return;
			}
			if(it.mode == "HELMET"){
				if(id_inst == Player[pid].Armor_Helmet){
					Player[pid].Armor_Helmet = -1;
				}else{
					Player[pid].Armor_Helmet = id_inst;
				}			
			}
			if(it.mode == "GLOVES"){
				if(id_inst == Player[pid].Armor_Gloves){
					Player[pid].Armor_Gloves = -1;
				}else{
					Player[pid].Armor_Gloves = id_inst;
				}				
			}
			if(it.mode == "BODY"){
				if(id_inst == Player[pid].Armor_Body){
					Player[pid].Armor_Body = -1;
				}else{
					Player[pid].Armor_Body = id_inst;
				}				
			}
			if(it.mode == "SHOES"){
				if(id_inst == Player[pid].Armor_Shoes){
					Player[pid].Armor_Shoes = -1;
				}else{
					Player[pid].Armor_Shoes = id_inst;
				}			
			}			
			if(it.mode == "1H" || it.mode == "2H"){
				if(id_inst == Player[pid].Meele){
					Player[pid].Meele = -1;
				}else{
					Player[pid].Meele = id_inst;
				}
			}
			if(it.mode == "BOW" || it.mode == "CBOW"){
				if(id_inst == Player[pid].Ranged){
					Player[pid].Ranged = -1;
				}else{
					Player[pid].Ranged = id_inst;
				}			
			}
			if(it.mode == "RING"){
				if(all){
					foreach(idring, ring in Player[pid].Ring){
						if(id_inst == ring)
							Player[pid].Ring[idring] = -1;
					}
				}else{
					if(ringid != -1){			
						if(id_inst == Player[pid].Ring[ringid]){
							Player[pid].Ring[ringid] = -1;
						}else{
							Player[pid].Ring[ringid] = id_inst;
						}
					}
				}
			}
			if(it.mode == "SHIELD"){
				if(id_inst == Player[pid].Shield){
					Player[pid].Shield = -1;
				}else{
					Player[pid].Shield = id_inst;
				}				
			}
			if(it.mode == "STRIP"){
				if(id_inst == Player[pid].Strip){
					Player[pid].Strip = -1;
				}else{
					Player[pid].Strip = id_inst;
				}				
			}
			if(it.mode == "AMULET"){
				if(id_inst == Player[pid].Amulet){
					Player[pid].Amulet = -1;
				}else{
					Player[pid].Amulet = id_inst;
				}				
			}
			DamageSystem.calcSum(pid);
		}
	}
	
	function setEquipItem(pid,id,val,ringid){
		if(playerController.isPlayerConnected(pid)){
			local result = MySQL.Get("SELECT * FROM items_"+Player[pid].Uid_character+" WHERE id = '" + id + "'");
			if(result){
				if(val == 0 || val == 1){
					MySQL.Set("UPDATE items_"+Player[pid].Uid_character+" SET eqiped = '"+val+"' WHERE id = '"+id+"'");	
					this.setEquipMode(pid,result["instance"],ringid);
				}
				if(val == 2){ //Jedzonko
					removePlayerFood(pid,id,Daedalus.index(result["instance"]),1)
					Food.Eat(pid,result["instance"]);
				}
			}
		}
	}
	
	function removePlayerFood(pid,id,instance,amount){
		if(playerController.isPlayerConnected(pid)){
			local result = MySQL.Get("SELECT * FROM items_"+Player[pid].Uid_character+" WHERE id = '" + id + "'");
			if(result){
				amount = result["amount"].tointeger() - amount;
				if(amount <= 0){
					MySQL.Set("DELETE FROM items_"+Player[pid].Uid_character+" WHERE id = '" + id + "'");
				}else{ 
					MySQL.Set(format("UPDATE items_"+Player[pid].Uid_character+" SET amount = '%d' WHERE id = '%d'", amount, id));
				}
				sendItemToInventory(pid, id, instance, amount)
			}
		}
	}
	
	function updateArrowsPlayer(pid,instance){
		if(playerController.isPlayerConnected(pid)){
			local result = MySQL.Get("SELECT * FROM items_"+Player[pid].Uid_character+" WHERE instance = '" + getItemInstanceFromIndex(instance) + "'");
			if(result){
				local amount = result["amount"].tointeger() - 1;
				if(amount <= 0){
					MySQL.Set("DELETE FROM items_"+Player[pid].Uid_character+" WHERE instance = '" + getItemInstanceFromIndex(instance) + "'");
				}else{
					MySQL.Set(format("UPDATE items_"+Player[pid].Uid_character+" SET amount = '%d' WHERE instance = '%s'", amount, getItemInstanceFromIndex(instance)));
				}
				sendItemToInventory(pid, result["id"].tointeger(), instance, amount)
			}
		}
	}
	
	function updateManaPlayer(pid,instance){
		if(playerController.isPlayerConnected(pid)){
			local it = Item.Get(getItemInstanceFromIndex(instance));
			if(it != null){
				if("type" in it && it.type == "SPEEL"){
					local cost = ("manacost" in it) ? it.manacost : 0;
					
					local manaafter = Player[pid].Statistics[3] - cost;
					
					//Console.debug("Manacost is: "+cost+" mana after change: "+manaafter);
					
					callEvent("onPlayerChangeMana",pid,Player[pid].Statistics[3],manaafter);
					
					if("sideEffects" in it){
						if(Utils.randomNumber(0,100) <= it.sideEffects.chance){
							local eff = Item.getSideEffect(it.sideEffects.type)
							eff.event(pid);
						}
					}
				}
			}
		}
	}
	
	function getPlayerItem(pid,instance){
		if(playerController.isPlayerConnected(pid)){
			local amount = 0;
			
			local items = MySQL.GetAll("SELECT * FROM items_"+Player[pid].Uid_character+" WHERE instance = '"+instance+"'");
			if(items){
				foreach(i, val in items){
					amount = amount + items[i]["amount"].tointeger();
				}
			}
			return amount;
		}
	}

	function getPlayerItemId(pid,id){
		if(playerController.isPlayerConnected(pid)){
			local amount = 0;
			
			local result = MySQL.Get("SELECT * FROM items_"+Player[pid].Uid_character+" WHERE id = '" + id + "'");
			if(result){
				amount = result["amount"].tointeger();
			}
			return amount;
		}
	}
	
	function checkAllowItemModeCrystal(pid,id){
		foreach(data in s_It.equipData.itemTypes){
			if(id == data)
				return true;
		}
		 
		
		return false;
	}
	
	function addCrystal(pid,idselect,iddrop){
		if(playerController.isPlayerConnected(pid)){
			local selected = MySQL.Get("SELECT * FROM items_"+Player[pid].Uid_character+" WHERE id = '" + idselect + "'");
			local dropped = MySQL.Get("SELECT * FROM items_"+Player[pid].Uid_character+" WHERE id = '" + iddrop + "'");
			if(selected && dropped){
				local s_It = Item.Get(selected["instance"]);
				local d_It = Item.Get(dropped["instance"]);
				if(s_It != null && d_It != null){
					if("crystalslots" in d_It && d_It.crystalslots != 0){
						if(s_It.type == "ENHANCER"){
							if("equipData" in s_It && "itemTypes" in s_It.equipData){
								local success = ((s_It.equipData.itemTypes).find(d_It.mode) != null) ? true : false;
								if("species" in d_It && success == false)
									success = ((s_It.equipData.itemTypes).find(d_It.species) != null) ? true : false;
								
								local error = true;
								local json = null;
								local crystalList = [];
								local crystalIndex = [];
								if("level" in s_It.equipData && "min" in s_It.equipData.level && "max" in s_It.equipData.level && "chanceAddedSuccess" in s_It.equipData && "equiplevel" in d_It){
									if(d_It.equiplevel >= s_It.equipData.level.min && d_It.equiplevel <= s_It.equipData.level.max){
										local random = Utils.randomNumber(0,100);
										if(s_It.equipData.chanceAddedSuccess >= random){
											if(success){
												error = false;
												
												local data = JSONParser.parse(dropped["data"]);
												
												if(!("crystals" in data))
													data.crystals <- {};
												
												
												for(local i = 0; i < s_It.countRandomBonuses; i++){

													local randomBon = Utils.randomNumberExcept(1,s_It.amountBonuses,crystalIndex)
												
													//Not the same
													if(randomBon.tointeger() in s_It){
														local bonus = s_It[randomBon.tointeger()];
														
														foreach(_id, _data in s_It){
															local _name = ("name" in _data) ? _data.name : ""
															
														
															if(bonus.name == _name)
																crystalIndex.append(_id.tointeger());
															
															
														}
														
														crystalList.append([randomBon.tointeger(), Utils.randomNumber(bonus.value,bonus.value + bonus.offset)]);
														crystalIndex.append(randomBon.tointeger());
													}
												}
												
												if(!(selected["instance"] in data.crystals)){
													data.crystals[selected["instance"]] <- crystalList;
												}else{
													error = 1;
												}

												if(data.crystals.len() <= d_It.crystalslots){
													json = JSONEncoder.encode(data);
												
													MySQL.Set(format("UPDATE items_"+Player[pid].Uid_character+" SET data = '%s' WHERE id = '%d'", json, iddrop));
												}else{
													error = 1;
												}
											}
										}else{
											if(error == false){
												Inventory.removePlayerItem(pid,selected["id"].tointeger(),1)
												sendMessageToPlayer(pid,255,0,0,"Ulepszenie nie powiod³o siê!");
												return;
											}else{
												sendMessageToPlayer(pid,255,0,0,"Ten kryszta³ nie mo¿e byæ po³¹czony z tym przedmiotem");
												return;
											}
										}
									}
								}
								
								if(error != false){
									sendMessageToPlayer(pid,255,0,0,"Ten kryszta³ nie mo¿e byæ po³¹czony z tym przedmiotem");
								}else{
									if(json != null){
										local amount = selected["amount"].tointeger() - 1;
								
										Inventory.removePlayerItem(pid,selected["id"].tointeger(),1)
										Inventory.sendItemToInventory(pid,iddrop,Daedalus.index(dropped["instance"]),1,(dropped["eqiped"]).tointeger(),json)								
									
										local cryName = (Player[pid].Languague == "PL") ? s_It.name.pl : s_It.name.eng;
										local itemName = (Player[pid].Languague == "PL") ? d_It.name.pl : d_It.name.eng;
									 
										sendMessageToPlayer(pid,36, 133, 39,"Kryszta³ ("+cryName+") zosta³ po³¹czony z przedmiotem: "+itemName);
									}
								}
							}
						}
					}
				}
			}
		}
	}
	
	function dropItem(pid,id,amo){
		local pos = getPlayerPosition(pid);
		local result = MySQL.Get("SELECT * FROM items_"+Player[pid].Uid_character+" WHERE id = '" + id + "'");
		if(result){
			local amount = result["amount"].tointeger() - amo;
			
			local it = Item.Get(result["instance"].tostring());
			if(it != null && "type" in it && it.type == "MISSION"){
				return;
			}
			
			if(amount >= 0){
				local data = JSONParser.parse(result["data"]);
			
				Ground.Add({
					Instance = result["instance"].tostring(),
					Value = amo,
					Position = {x = pos.x, y = pos.y - 100, z = pos.z},
					Spawned = false,
					Uid = -1,
					TakeOwner = Player[pid].Uid_character,
					NameOwner = getPlayerName(pid),
					Time = 30,
					World = getPlayerWorld(pid),
					Parameters = data,
				});
				Inventory.removePlayerItem(pid,result["id"].tointeger(),amo)
			}
		}
	}
	
	function removePlayerItemFromAllRows(pid,instance,amount){
		if(playerController.isPlayerConnected(pid)){
			local items = MySQL.GetAll("SELECT * FROM items_"+Player[pid].Uid_character+" WHERE instance = '"+instance+"'");
			if(items){
				removeItem(pid,Daedalus.index(instance),amount);
				
				local ity = amount;
				local amo;
				local sumItems = [];
				foreach(i, val in items){
					if(ity >= 1){
						ity = ity - items[i]["amount"].tointeger();
						if(ity <= 0){
							amo = abs(ity);
						}
						if(amo == null){
							amo = 0;
						}
						sumItems.append({uid = items[i]["id"].tointeger(), amount = amo, instance = instance, ids = i});
					}
				}
				
				foreach(i, val in sumItems){
					if(val.amount == 0){
						if(items[val.ids]["eqiped"].tointeger() == 1)
							Inventory.setEquipMode(pid,instance,-1, true);					
					
						MySQL.Set("DELETE FROM items_"+Player[pid].Uid_character+"  WHERE id = '" + val.uid + "'");						
						
					}else{
						MySQL.Set(format("UPDATE items_"+Player[pid].Uid_character+"  SET amount = '%d' WHERE id = '%d'", val.amount, val.uid));
					}
					sendItemToInventory(pid,val.uid,Daedalus.index(val.instance),val.amount)
				}
			}
		}
	}		
	
	function removeItem(pid,instance,amo){ // tutej problem
		local result = MySQL.Get("SELECT * FROM items_"+Player[pid].Uid_character+" WHERE instance = '"+instance+"'");
		if(result){
			local amount = result["amount"].tointeger() - amo;
			Inventory.removePlayerItem(pid,result["id"].tointeger(),amo)
		}
	}	
	
	function getPlayerLimitInventory(pid, item = null, mess = true){
		if(typeof(item) == "integer")
			item = getItemInstanceFromIndex(item);
			
		if(typeof(item) != "string"){
			print("Smeting went wrong in getPlayerLimitInventory("+pid+" "+item+" "+mess+")");		
			return false;
		}
	
		if(playerController.isPlayerConnected(pid)){
			local itemlist = MySQL.GetAll("SELECT * FROM items_"+Player[pid].Uid_character);
			if(itemlist){
				if(item != null){
					foreach(i, val in itemlist){
						if(this.checkStackItem(item)){
							if(item == itemlist[i]["instance"])
								return true;
						}
					}
				}
				if(itemlist.len() > LIMIT_INVENTORY + Player[pid].Bonuses.invSlot){
					if(mess)
						sendMessageToPlayer(pid, 255, 0, 0, "Limit ekwipunku zosta³ przekroczony!");
					return false;
				}				
			}
		}else{
			return false;
		}
		return true;
	}
	
	function onPlayerSpellSetup(pid, item){
		local itemId = (item != null) ? Daedalus.index(item) : -1
		//print("Prepare "+itemId);
		if(itemId == -1){
			cancelEvent();
			return;
		}
		Player[pid].Speel = itemId;
		local packet = Packet(PacketId.INV_PREPARESPELL);
		packet.writeInt32(itemId);
		packet.send(pid,RELIABLE);
		DamageSystem.calcSum(pid);
		callEvent("onPlayerChangeWeaponMode",pid,7,7);
	}
	
	function hide(pid){
		local packet = Packet(PacketId.INV_HIDE);
		packet.send(pid,RELIABLE);
	}
	
	function onPacket(pid,packet){
		local packetId = packet.readId();
		switch(packetId){
			case PacketId.INV_EQUIPITEM:
				this.setEquipItem(pid,packet.readInt32(),packet.readInt8(),packet.readInt8());
			break;
			case PacketId.INV_SHOOT:
				this.updateArrowsPlayer(pid,packet.readInt32());
			break;
			case PacketId.INV_UPDATEMANA:
				this.updateManaPlayer(pid,packet.readInt32());
			break;
			case PacketId.INV_DROPITEM:
				this.dropItem(pid,packet.readInt32(),packet.readInt32());
			break;
			case PacketId.INV_ADDCRYSTAL:
				this.addCrystal(pid,packet.readInt32(),packet.readInt32());
			break;
			case PacketId.USESPEEL:
				this.useSummonScroll(pid,packet.readInt32());
			break;
		}	
	}
}
addEventHandler("onPacket", Inventory.onPacket.bindenv(Inventory));
addEventHandler("onPlayerSpellSetup", Inventory.onPlayerSpellSetup.bindenv(Inventory));