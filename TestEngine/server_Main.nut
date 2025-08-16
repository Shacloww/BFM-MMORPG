//
class Main{
	function onInit(){

	}

	function onPlayerJoin(pid){
		setPlayerPosition(pid,-10,0,0);
		setPlayerStrength(pid,200)
		//giveItem(pid,"ITMW_MIECZ1H01_00",1)
		spawnPlayer(pid);
	}
	
	function onPlayerCommand(pid, cmd, params){
		switch (cmd){
			case "show": {Main.cmd_Test(pid, params); break;}
		}
	}

	function cmd_Test(pid, params){
		local args = sscanf("s", params);
		if(args){
			this.mergeNewItem(pid,args[0])
		}else{
			print("Error: Invalid command, enter command: /show <instance>")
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
								if(one){
									local bonuss = randomBonus[randomBonus.instantBonus.id];
									print("Wylosowalo: "+bonuss.value+" "+(bonuss.offset + bonuss.value)+" "+(randomBonus.instantBonus.id).tointeger())
									local randomnum =  Utils.randomNumber(bonuss.value, bonuss.offset + bonuss.value)
									crystalList.append([(randomBonus.instantBonus.id).tointeger(),randomnum]);
									crystalName.append(bonuss.name);
									crystalIndex.append((randomBonus.instantBonus.id).tointeger());
									
									one = false;
								}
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
	
	function onPlayerHit(pid,kid,data){
		callEvent("onPlayerBite", pid,kid,data);
	}
	
	function onPlayerMessage(pid, message){
		sendMessageToAll(255,0,0,getPlayerName(pid)+" :"+message)
	}
}

addEventHandler("onInit", Main.onInit.bindenv(this));
addEventHandler("onPlayerJoin", Main.onPlayerJoin.bindenv(this));
addEventHandler("onPlayerHit", Main.onPlayerHit.bindenv(this));
addEventHandler("onPlayerCommand", Main.onPlayerCommand.bindenv(this));
addEventHandler("onPlayerMessage", Main.onPlayerMessage.bindenv(this));