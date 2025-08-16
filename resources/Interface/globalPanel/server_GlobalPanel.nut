/*

	Dev by Retrok

*/

class GlobalPanel {

    function Execute(pid,npc,ident,type,amount){
		try {
			npc = npc.tointeger();
		}catch (err) {
			npc = npc;
		}		
		
		local data = AI.Interact.Get(npc);
		if(data != null){
			switch(types_GlobalPanel[type]){
				case "BUY":
					local dialogName = AI.Interact.GetDialogId(npc,"TRADE")
					if(dialogName == null){
						return;
					}					

					local itemname = "";		
					local buydata = data.dlgbasic[dialogName].Dialog[ident];
					local it = Item.Get(buydata.instance);
					
					if(it == null){
						this.sendInformation(pid,"Wyst¹pi³ nieoczekiwany bl¹d, spróbuj ponownie póŸniej!",[255, 0, 0]);
						return;
					}
					
					if("name" in it)
						itemname = (Player[pid].Languague == "PL") ? it.name.pl : it.name.eng;	

					if(Item.isRid(buydata.instance)){
						this.sendInformation(pid,"Nie mo¿esz wykonaæ tej czynnoœci tym przedmiotem!",[255, 0, 0]);
						return;
					}
				
					if(Inventory.getPlayerItem(pid,"ITMI_GOLD") < buydata.price * amount){
						this.sendInformation(pid,"Przykro mi, ale nie posiadasz tyle z³ota.",[255, 0, 0]);
						return;					
					}
					
					if(Player[pid].Statistics[1] < buydata.requiredLevel){
						playerController.Kick(pid,"Wykryto ingerencje w kod gry");
						return
					}					
					
					Inventory.removeItem(pid,"ITMI_GOLD",buydata.price * amount)
				
					Inventory.addItem(pid,{Instance = Daedalus.index(buydata.instance),Amount = (buydata.amount * amount)},Player[pid].Uid_character);
					
					this.sendInformation(pid,"Interesy z tob¹ to czysta przyjemnoœæ! W³aœnie kupi³eœ: "+itemname+" w iloœci: "+(buydata.amount * amount),[226, 201, 180])
				break;
				case "SELL":
					local dialogName = AI.Interact.GetDialogId(npc,"TRADE")
					if(dialogName == null){
						return;
					}				
				
					local itemname = "";
					local buydata = data.dlgbasic[dialogName].Dialog[ident];
					local it = Item.Get(buydata.instance);
					
					if(it == null){
						this.sendInformation(pid,"Wyst¹pi³ nieoczekiwany bl¹d, spróbuj ponownie póŸniej!",[255, 0, 0]);
						return;
					}

					if(Item.isRid(buydata.instance)){
						this.sendInformation(pid,"Nie mo¿esz wykonaæ tej czynnoœci tym przedmiotem!",[255, 0, 0]);
						return;
					}

					if("name" in it)
						itemname = (Player[pid].Languague == "PL") ? it.name.pl : it.name.eng;

					if(Inventory.getPlayerItem(pid,buydata.instance) < amount){
						this.sendInformation(pid,"Przykro mi, ale brakuje Ci przedmiotu: "+itemname+" w iloœci: "+amount,[255, 0, 0]);
						return;					
					}
					
					if(Player[pid].Statistics[1] < buydata.requiredLevel){
						playerController.Kick(pid,"Wykryto ingerencje w kod gry");
						return
					}					

					Inventory.removeItem(pid,buydata.instance,(buydata.amount * amount));
					Inventory.addItem(pid,{Instance = Daedalus.index("ITMI_GOLD"),Amount = (buydata.pricesell * amount)},Player[pid].Uid_character);
					this.sendInformation(pid,"Interesy z tob¹ to czysta przyjemnoœæ! W³aœnie sprzeda³eœ: "+itemname+" w iloœci: "+(buydata.amount * amount),[226, 201, 180])
				break;
				case "SELL_APART":
					local dialogName = AI.Interact.GetDialogId(npc,"TRADE")
					if(dialogName == null)
						return;
					
					local result = MySQL.Get("SELECT * FROM items_"+Player[pid].Uid_character+" WHERE id = '" + ident + "'");
					if(result){
						local it = Item.Get(result["instance"]);
						if(it != null){
							foreach(id,dialog in data.dlgbasic[dialogName].Dialog){
								if("pricemode" in dialog && ("pricesell" in dialog || "pricepercent" in dialog)){
									local type = (("type" in it) && dialog.instance == it.type) ? it.type : null;
									local mode = (("mode" in it) && dialog.instance == it.mode) ? it.mode : null;
									local instance = (dialog.instance == it.instance) ? it.instance : null;
									if(type != null || mode != null || instance != null){
										local target = (type != null) ? type : mode;
										target = (target == null) ? instance : target;
										if(target != null){
											local price = ("price" in it) ? it.price : 1;
											local priceSell = ("pricesell" in dialog) ? dialog.pricesell : 0;
											local pricePercent = ("pricepercent" in dialog) ? dialog.pricepercent : 1;
										
											local itemname = "";
											if("name" in it)
												itemname = (Player[pid].Languague == "PL") ? it.name.pl : it.name.eng;											
										
											local profit = (dialog.pricemode == "constantPriceSell") ? priceSell : null;
											if(profit == null)
												profit = (dialog.pricemode == "percentFrompPiceItem") ? (price * pricePercent / 100) : null;
												
											if(profit == null)
												profit = (dialog.pricemode == "percentFromPriceSell") ? (priceSell * pricePercent / 100) : null;
																		
											if(result["amount"].tointeger() < amount){
												this.sendInformation(pid,"Przykro mi, ale brakuje Ci przedmiotu: "+itemname+" w iloœci: "+amount,[255, 0, 0]);
												return;					
											}
											
											if("requiredLevel" in dialog && Player[pid].Statistics[1] < dialog.requiredLevel){
												playerController.Kick(pid,"Wykryto ingerencje w kod gry");
												return
											}														

											if(profit >= 1){										
											
												Inventory.removePlayerItem(pid,ident,amount);
												Inventory.addItem(pid,{Instance = Daedalus.index("ITMI_GOLD"),Amount = (profit * amount)},Player[pid].Uid_character);
												this.sendInformation(pid,"Interesy z tob¹ to czysta przyjemnoœæ! W³aœnie sprzeda³eœ: "+itemname+" w iloœci: "+amount,[226, 201, 180])
												
											}else{
												this.sendInformation(pid,"Wartoœæ tego przedmiotu jest za niska!",[255, 0, 0]);
												return;											
											}
										}
									}
								}
							}						
						}
					}
					
					
					
				break;				
				case "LEARN":
					local dialogName = AI.Interact.GetDialogId(npc,"LEARN")
					if(dialogName == null){
						return;
					}					
					local learndata = data.dlgbasic[dialogName].Dialog[ident];
					
					if(Player[pid].Statistics[17] < learndata.learnSuccess.learnpointCost){
						this.sendInformation(pid,"Nie mogê ciê niczego nauczyæ, nie posiadasz wystarczaj¹co punktów nauki",[255, 0, 0]);
						return;							
					}
					
					if(Inventory.getPlayerItem(pid,"ITMI_GOLD") < learndata.learnSuccess.learnPrice){
						this.sendInformation(pid,"Przykro mi, ale nie posiadasz tyle z³ota!",[255, 0, 0]);
						return;					
					}
					
					if(Player[pid].Statistics[1] < learndata.requiredLevel){
						playerController.Kick(pid,"Wykryto ingerencje w kod gry");
						return
					}
					
					//Console.debug("Trying learn! "+ident+" "+learndata.statisticName)
					
					local gets = getStatNameOrId(learndata.statisticName)
					if(gets != null){
						local sumstat = Player[pid].Statistics[gets] + Statistics.getFromIdBonus(pid,gets);	
						if(sumstat >= learndata.minLearn && sumstat <= learndata.maxLearn){
							//Console.debug("Trying learn3!")
							Inventory.removeItem(pid,"ITMI_GOLD",learndata.learnSuccess.learnPrice)
							Statistics.setStatistic(pid,gets,learndata.learnSuccess.learnedValue,true)
							Statistics.setStatistic(pid,17,- learndata.learnSuccess.learnpointCost,true)
							this.sendInformation(pid,"Ca³kiem nieŸle, w³aœnie nauczy³eœ siê "+learndata.learnSuccess.learnedValue+" punkt: "+learndata.statisticName,[226, 201, 180])
						}else{
							this.sendInformation(pid,"Wyst¹pi³ nieoczekiwany bl¹d, spróbuj ponownie póŸniej!",[255, 0, 0]);
							return;							
						}
					}else{
						this.sendInformation(pid,"Wyst¹pi³ nieoczekiwany bl¹d, spróbuj ponownie póŸniej!",[255, 0, 0]);
						return;					
					}
				break;
				case "CRAFT_ITEM":
				
					local dialogName = AI.Interact.GetDialogId(npc,"CRAFTING")
					if(dialogName == null){
						return;
					}					
					local craftdata = data.dlgbasic[dialogName].Dialog[ident];
					
					local regItemsError = "";
					foreach(id, data in craftdata.requiredItems){
						if(Inventory.getPlayerItem(pid,data.instance) < data.value * amount){
							local it = Item.Get(data.instance);
							if(it != null){
								if("name" in it){
									local itemname = (Player[pid].Languague == "PL") ? it.name.pl : it.name.eng;	
									regItemsError +=  itemname+" "+(data.value * amount)+"szt. ";
								}else{
									this.sendInformation(pid,"Wyst¹pi³ nieoczekiwany bl¹d, spróbuj ponownie póŸniej!",[255, 0, 0]);
									return;										
								}
							}else{
								this.sendInformation(pid,"Wyst¹pi³ nieoczekiwany bl¹d, spróbuj ponownie póŸniej!",[255, 0, 0]);
								return;							
							}
						}
					}
					
					if(makeCooldown(pid,"CRAFTING",npc,ident)){
						//print("Stworzono zapis cooldownu");
					}
					
					if(regItemsError == ""){
						local it = Item.Get(craftdata.instance);
						if(it != null){
							if("name" in it){
								if(time() >= Player[pid].cooldown_GlobalPanel["CRAFTING"][npc][ident]){
									local itemname = (Player[pid].Languague == "PL") ? it.name.pl : it.name.eng;						
									this.sendInformation(pid,"Uda³o Ci siê wytworzyæ: "+itemname,[226, 201, 180])
									foreach(id, data in craftdata.requiredItems){
										Inventory.removeItem(pid,data.instance,data.value * amount)
									}
									Inventory.addItem(pid,{Instance = Daedalus.index(craftdata.instance),Amount = (craftdata.amount * amount)},Player[pid].Uid_character);
									
									Player[pid].cooldown_GlobalPanel["CRAFTING"][npc][ident] = time() + craftdata.cooldown
									return;
								}else{
									this.sendInformation(pid,"Za szybko, spróbuj ponownie póŸniej!",[255, 0, 0]);
									return;									
								}
							}
						}
						this.sendInformation(pid,"Wyst¹pi³ nieoczekiwany bl¹d, spróbuj ponownie póŸniej!",[255, 0, 0]);
						return;							
					}else{
						this.sendInformation(pid,"Przykro mi, ale brakuje Ci jeszcze: "+regItemsError,[255, 0, 0]);
						return;					
					} 
				break;
				case "EXPAND_ITEM":
					local dialogName = AI.Interact.GetDialogId(npc,"EXPAND")
					if(dialogName == null){
						return;
					}
					local result = MySQL.Get("SELECT * FROM items_"+Player[pid].Uid_character+" WHERE id = '" + ident + "'");
					if(result){
						local itexpand = Item.findExpandItem(result["instance"])
						local it = Item.Get(result["instance"]);
						if(it != null && itexpand != null){

							if("expandMaterials" in itexpand){
								foreach(id, data in itexpand.expandMaterials){
									if(Inventory.getPlayerItem(pid,data.instance) < data.amount){
										
										this.sendInformation(pid,"Przykro mi, ale nie posiadasz wszystkich przedmiotów!",[255, 0, 0]);
										return;
									}	
								}
					
								foreach(id, data in itexpand.expandMaterials)
									Inventory.removePlayerItemFromAllRows(pid,data.instance,data.amount)
								
							}

							local chance = ("chanceExpand" in itexpand) ? itexpand.chanceExpand : 100;
							local random = Utils.randomNumber(0,99);
							
							if(Player[pid].Rank != null)
								sendMessageToPlayer(pid,255,255,0,"Wylosowoa³o podczas ulepszenia: szansa: "+chance+" > "+random,"I")
							
							if(chance > random){
								local data = JSONParser.parse(result["data"]);
							
								
								Inventory.addItem(pid,{Instance = Daedalus.index(itexpand.instance),Amount = 1, Parameters = data},Player[pid].Uid_character, false)							
								Inventory.removePlayerItem(pid,ident,1);
								
								this.onSuccess(pid);
							}else{
								//Inventory.removePlayerItem(pid,ident,1);
								this.onFailure(pid);
							}
						}
					}
				break;
				case "TELEPORT":
					local dialogName = AI.Interact.GetDialogId(npc,"TELEPORT")
					if(dialogName == null){
						return;
					}	

					local tpdata = data.dlgbasic[dialogName].Dialog[ident];
			
					if(makeCooldown(pid,"TELEPORT",npc,ident)){
						//print("Stworzono zapis cooldownu");
					}
			
				
					if(time() >= Player[pid].cooldown_GlobalPanel["TELEPORT"][npc][ident]){
						local reqError = false;
						if("requiredData" in tpdata){
							foreach(id, data in tpdata.requiredData){
								if(data.type == "item"){
									if(Inventory.getPlayerItem(pid,data.instance) < data.value){
										reqError = true;
									}	
								}else if(data.type == "statistics"){
									local gets = getStatNameOrId(data.instance)
									if(gets != null){		
										local sumstat = Player[pid].Statistics[gets] + Statistics.getFromIdBonus(pid,gets);	
										if(sumstat < data.value){
											reqError = true;
										}
									}else{
										reqError = true;
									}
								}else if(data.type == "completion"){
									local model = ("mode" in data) ? data.mode : "NPC";
									if("index" in data && "source" in data && "steps" in data){
										local completion = Quest_logic.callEvent(pid,QuestAction.GET,"completion",{mode = model, questSource = data.index, questIndex = data.source, steps = data.steps})
										if(completion == false)
											reqError = true;
									}
								}else if(data.type == "equiped"){
									local result = Inventory.isEquiped(pid,data.instance)
									if(!result)
										reqError = true;								
								}else if(data.type == "unequiped"){
									local result = Inventory.isUnequiped(pid,data.instance)
									if(!result)
										reqError = true;									
								}else if(data.type == "mounting"){
									local value = ("value" in data) ? data.value : false;
									if(Mount.isRiding(pid) == value)
										reqError = true;
								}
							}
							
							if(reqError){
								this.sendInformation(pid,"Przykro mi, ale nie spe³niasz wymagañ do teleportacji w wybran¹ lokacjê!",[255, 0, 0]);
								return;
							}
				
							foreach(id, data in tpdata.requiredData){
								if(data.type == "item"){
									Inventory.removePlayerItemFromAllRows(pid,data.instance,data.value)
								}								
							}
						}

						if("requiredTeam" in tpdata){
							if("min" in tpdata.requiredTeam && "max" in tpdata.requiredTeam){
								if("type" in tpdata.requiredTeam){
									if(tpdata.requiredTeam.type == "GROUP"){
										if(Player[pid].Group != -1){
											local countPlayers = (Group[Player[pid].Group].players).len();
											
											if(tpdata.requiredTeam.min < countPlayers && countPlayers > tpdata.requiredTeam.max)
												return;
										}
									}else if(tpdata.requiredTeam.type == "FACTION"){
										local countPlayers = 0;
										if(tpdata.requiredTeam.min < countPlayers && countPlayers > tpdata.requiredTeam.max)
											return;								
									}
								}else{//wszystkie z frakcji z grupy
									local countPlayers = 0;
									//group
									if(Player[pid].Group != -1)
										countPlayers += (Group[Player[pid].Group].players).len();
									//faction
									countPlayers += 0;
						
									if(tpdata.requiredTeam.min < countPlayers && countPlayers > tpdata.requiredTeam.max)
										return;	
								}
							}
						}
						
						if("requiredTimeData" in tpdata){
							local _time = ("time" in tpdata.requiredTimeData) ? tpdata.requiredTimeData.time : null;
							local _date = ("date" in tpdata.requiredTimeData) ? tpdata.requiredTimeData.date : null;
							if(_time != null){
								local aTime = Utils.timeNow();
								if(_time.type == "game")
									aTime = getTime();
								
								if((aTime.hour < _time.hour && aTime.hour > _time.hour + _time.hourOffset) || (aTime.min < _time.min && aTime.min > _time.min + _time.minOffset))
									return false
								
							}
							
							if(_date != null){
								local monthOffset = ("monthOffset" in _date) ? _date.monthOffset : 0;
								local yearOffset = ("yearOffset" in _date) ? _date.yearOffset : 0;
								local dayOffset = ("dayOffset" in _date) ? _date.dayOffset : 0;
							
								local aDate = date();
								if((aDate.year < _date.year && aDate.year > _date.year + _date.yearOffset) || (aDate.month < _date.month && aDate.month > _date.month + _date.monthOffset) || (aDate.day < _date.day && aDate.day > _date.day + _date.dayOffset))
									return false;
							}
						}
					
						if("teleport" in tpdata){
							if("area" in tpdata.teleport){
								this.onHide(pid);
								playerController.finishPlaceTeleportToArea(pid,tpdata.teleport.area)
							}else if("position" in tpdata.teleport){
								if("x" in tpdata.teleport.position && "y" in tpdata.teleport.position && "z" in tpdata.teleport.position && "angle" in tpdata.teleport.position && "world" in tpdata.teleport.position){
									this.onHide(pid);
							
									if(tpdata.teleport.world != getPlayerWorld(pid))
										WorldManager.changePlayerWorld(pid,tpdata.teleport.world);
									
									setPlayerPosition(pid,tpdata.teleport.x,tpdata.teleport.y,tpdata.teleport.z);
									setPlayerAngle(pid,tpdata.teleport.angle);
								}else{
									this.sendInformation(pid,"Wyst¹pi³ nieoczekiwany bl¹d, spróbuj ponownie póŸniej!",[255, 0, 0]);
									return;							
								}
							}else{
								this.sendInformation(pid,"Wyst¹pi³ nieoczekiwany bl¹d, spróbuj ponownie póŸniej!",[255, 0, 0]);
								return;
							}
						}else{
							this.sendInformation(pid,"Wyst¹pi³ nieoczekiwany bl¹d, spróbuj ponownie póŸniej!",[255, 0, 0]);
							return;
						}
				
						if("onenter" in tpdata)
							sendMessageToPlayer(pid,235, 116, 52,tpdata.onenter);
							
						Player[pid].cooldown_GlobalPanel["TELEPORT"][npc][ident] = time() + tpdata.cooldown
					}else{
						this.sendInformation(pid,"Za szybko, spróbuj ponownie póŸniej!",[255, 0, 0]);
						return;
					}
						
				break;
			}
		}
		
		switch(types_GlobalPanel[type]){
			case "STORE_GET":
				StorageDialog.takeItem(pid,npc,ident,amount)
			break;
			case "STORE_SET":
				StorageDialog.hideItem(pid,npc,ident,amount)
			break;			
		}
    }
	
	function onSuccess(pid){
		local packet = Packet(PacketId.GLOBALPANEL_SUCCESS)
		packet.send(pid,RELIABLE);
	}
	
	function onFailure(pid){
		local packet = Packet(PacketId.GLOBALPANEL_FAILURE)
		packet.send(pid,RELIABLE);	
	}
	
	function onHide(pid){
		local packet = Packet(PacketId.GLOBALPANEL_HIDE)
		packet.send(pid,RELIABLE);		
	}
	
	function makeCooldown(pid,dialType,npcIdent,dataId){
		if(!(dialType in Player[pid].cooldown_GlobalPanel))
			Player[pid].cooldown_GlobalPanel[dialType] <- {}
	
		if(!(npcIdent in Player[pid].cooldown_GlobalPanel[dialType]))
			Player[pid].cooldown_GlobalPanel[dialType][npcIdent] <- {}
			
		if(!(dataId in  Player[pid].cooldown_GlobalPanel[dialType][npcIdent])){
			Player[pid].cooldown_GlobalPanel[dialType][npcIdent][dataId] <- time();
		}
		
		return true;
	}

	function sendInformation(pid,text,rgb){
		local packet = Packet(PacketId.GLOBPANEL_INFO)
		packet.writeString(text);
		packet.writeInt16(rgb[0]);
		packet.writeInt16(rgb[1]);
		packet.writeInt16(rgb[2]);
		packet.send(pid,RELIABLE);
	}

	function onPacket(pid,packet){
        local packetId = packet.readId()
          switch(packetId){
              case PacketId.GLOBPANEL_EXECUTE:
                  this.Execute(pid,packet.readString(),packet.readInt32(),packet.readInt8(),packet.readInt32());
              break;
          }
      }
}

addEventHandler("onPacket", GlobalPanel.onPacket.bindenv(GlobalPanel));