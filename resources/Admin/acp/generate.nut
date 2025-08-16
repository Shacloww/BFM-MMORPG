/*

	Developed by: Retrok

*/
local configurator = {
	host = "146.59.13.108",
	port = "3306",
	user = "root",
	password = "rw5b-veb1",
	charset = "cp1250",
	database = "database_panel",
}

local Configurator_MySQL = null;


 class Generator{
	
	function start(text){
		text = this.removeQuotes(text);
		text = this.replaceTrueFalse(text);
		text = this.removeQuotesFromIntegers(text);
		return text;
	}
 
	function removeQuotes(text) {
		local regex = regexp("\\\"([^\"]+)\\\":")
		local _text = text;

		local result = null
		while (result = regex.search(_text, 0)){
			local conv = _text.slice(result.begin+1, result.end-2)
			//print(_text.slice(result.begin, result.end));
            local subString = _text.slice(0, result.begin);
            local endString = _text.slice(result.end, _text.len());
			
			_text = subString + conv+" = "+ endString;
		}
		return _text;
    }

	function replaceTrueFalse(text) {
		text = String.replaceAll(text, "\"NIE\"", "false")
		text = String.replaceAll(text, "\"TAK\"", "true")
		text = String.replaceAll(text, "QuestActionGET", "[QuestAction.GET]")
		text = String.replaceAll(text, "QuestActionSET", "[QuestAction.SET]")
	
		return text
	}
	
	
	function removeQuotesFromIntegers(text){
		local regex = regexp("\\\"([\\d\\.]+)\\\"")
		local _text = text;

		local result = null
		while (result = regex.search(_text, 0)){
			local conv = _text.slice(result.begin+1, result.end-1)
            local subString = _text.slice(0, result.begin);
            local endString = _text.slice(result.end, _text.len());
			
			_text = subString + conv + endString;
		}
		
		return _text;
	}
	
	function mergeObject(obj1,obj2){
		local newobj1 = obj1.deepcopy();
		local newobj2 = obj2;

		newobj1.instance = newobj1.instance + "_0" + newobj2.level
		
		foreach(id, data in newobj2){

			if(id != "instance"){
				if(id in newobj1){
					newobj1[id] = data
				}else{
					newobj1[id] <- data
				}
			}
		}
		if("upgradelist" in newobj1)
			delete newobj1.upgradelist;
		if("upgradelist" in obj1)
			delete obj1.upgradelist
			
		if("upgradelist" in obj2)
			delete obj2.upgradelist
		
		return newobj1;	
	}
}

local newskillid = 0;

function Cmd_Generate(pid,params){
	if(playerController.isPlayerConnected(pid)){
		if(Player[pid].Rank == "H@"){
			local args = sscanf("s", params);
			if(args){
				switch(args[0]){
					case "active":
						if(Configurator_MySQL == null){
							Configurator_MySQL = mySQL(configurator);
							sendMessageToPlayer(pid, 0, 255, 0, "ACP: Generator zosta³ aktywowany","I");
						}else{
							sendMessageToPlayer(pid, 255, 0, 0, "ACP: Generator jest aktywowany!","I");
						}
						return
					break;
					
					case "deactive":
						if(Configurator_MySQL != null){
							Configurator_MySQL = null
							sendMessageToPlayer(pid, 255, 0, 0, "ACP: Generator zosta³ dezaktywowany!","I");
						}else{
							sendMessageToPlayer(pid, 255, 0, 0, "ACP: Generator nie jest aktywowany!","I");
						}
						return					
					break;

					default:
						if(Configurator_MySQL != null){
							local files = Configurator_MySQL.GetAll("SELECT * FROM files");
							if(files){
								if(args[0] == "item"){
									Log.Clear("database/Items/Main_Items.nut");
								}else if(args[0] == "npc"){
									Log.Clear("database/Npc/Main_Npc.nut");
								}else if(args[0] == "interaction"){
									Log.Clear("database/Npc/Interaction_Npc.nut");
								}else if(args[0] == "quests"){
									Log.Clear("database/Quests/Main_Quest.nut");
								}else if(args[0] == "levels"){
									Log.Clear("database/Levels.nut");	
								}else if(args[0] == "spawnpoints"){
									Log.Clear("database/SpawnPoints.nut");		
								}else if(args[0] == "runicitems"){
									Log.Clear("database/Items/Enhancer.nut");		
								}else if(args[0] == "skills"){
									Log.Clear("database/Skills/Main_Skills.nut");	
								}else{
									sendMessageToPlayer(pid, 255, 0, 0, "ACP: Wpisa³eœ niepoprawn¹ nazwe arkusza! Dostêpne arkusze:","I");
									sendMessageToPlayer(pid, 255, 255, 255, "item / npc / interaction / quests / levels","I");
									sendMessageToPlayer(pid, 255, 255, 255, "spawnpoints / runicitems / skills","I");
									return;
								}
									
								local countnpc = 0;	
								newskillid = 0;	
									
								foreach(file in files){	
									if(args[0] == "runicitems" && file["filetemplate"].tointeger() == 3){
										local obj = JSON.parse_ansi(file["filetext"])
										if("type" in obj){
											if(obj.type != "ENHANCER")
												continue;										
										}else{
											continue;
										}
										local amountBonus = 0;
										
										obj.instantBonus <- {name = null, id = -1}
										obj.countList <- {};
										
										foreach(id,data in obj.upgradelist){
											if("instant" in data && obj.instantBonus.name == null)
												obj.instantBonus.name = data.instant										
										
											foreach(_id,bonus in data){
												if("mode" in bonus && "value" in bonus && "offset" in bonus){
													local newObj = {
														name = _id.tostring(),
														mode = bonus.mode,
														value = bonus.value,
														offset = bonus.offset
													};
													
													if("type" in bonus)
														newObj.type <- bonus.type;
														
													amountBonus++;
													
													if(obj.instantBonus.name != null && obj.instantBonus.id == -1 && obj.instantBonus.name == _id.tostring())
														obj.instantBonus.id = (amountBonus).tostring()													
													

													local namenew = "["+amountBonus.tostring()+"]"

													obj[namenew] <- clone newObj;
												}
											}
											obj.countList["["+id.tostring()+"]"] <- amountBonus;
										}
										obj.amountBonuses <- amountBonus;
										delete obj.upgradelist;
										
										local othernpc = JSON.dump_ansi(obj, 2)
										othernpc = Generator.start(othernpc)
										
										Log.Add("database/Items/Enhancer.nut","\n Item.Add("+othernpc+")",false);		
									}
									
									if(args[0] == "skills" && file["filetemplate"].tointeger() == 12){
											local obj = JSON.parse_ansi(file["filetext"])
											if("upgradelist" in obj){
											
												foreach(id,data in obj.upgradelist){
												
													newskillid++;
													data.id <- newskillid;	
												
													if("instance" in obj){
														local merge = Generator.mergeObject(obj,data);
														local otheritem = JSON.dump_ansi(merge, 2)
														
														
														otheritem = Generator.start(otheritem)
														
														Log.Add("database/Skills/Main_Skills.nut","\n Skills.Add("+otheritem+")",false);
													}
												}
											}
										
										local otheritem = JSON.dump_ansi(obj, 2)
										otheritem = Generator.start(otheritem)
										
										Log.Add("database/Items/Main_Items.nut","\n Item.Add("+otheritem+")",false);
									}									
								
									if(args[0] == "item" && file["filetemplate"].tointeger() == 3){
											local obj = JSON.parse_ansi(file["filetext"])
											if("upgradelist" in obj){
												if("type" in obj){
													if(obj.type == "ENHANCER")
														continue;
												}
											
												foreach(id,data in obj.upgradelist){
													if("instance" in obj){
														local merge = Generator.mergeObject(obj,data);
														local otheritem = JSON.dump_ansi(merge, 2)
														
														
														otheritem = Generator.start(otheritem)
														
														Log.Add("database/Items/Main_Items.nut","\n Item.Add("+otheritem+")",false);
													}
												}
											}
										
										local otheritem = JSON.dump_ansi(obj, 2)
										otheritem = Generator.start(otheritem)
										
										Log.Add("database/Items/Main_Items.nut","\n Item.Add("+otheritem+")",false);
									}
									
									if(args[0] == "npc" && file["filetemplate"].tointeger() == 1){
										local obj = JSON.parse_ansi(file["filetext"])
										if(!("health" in obj))
											obj.health <- 100;		

										countnpc++;
										obj.uid <- countnpc;											
										local othernpc = JSON.dump_ansi(obj, 2)
										othernpc = Generator.start(othernpc)
													
										Log.Add("database/Npc/Main_Npc.nut","\n AI.Data.Create("+othernpc+")",false);										
									}
									
									if(args[0] == "interaction" && file["filetemplate"].tointeger() == 2){
										local obje = clone JSON.parse_ansi(file["filetext"])
										if("dlgbasic" in obje){
											foreach(id, data in obje.dlgbasic){
												
												if(data.len() == 1){
													obje["dlgbasic"][id] = null;
												
													obje["dlgbasic"].remove(id);
												}
											}
										}										
										local others = JSON.dump_ansi(obje, 2)
										others = Generator.start(others)
												
										Log.Add("database/Npc/Interaction_Npc.nut","\n AI.Interact.Add("+others+")",false);	
										
									}
									
									if(args[0] == "quests" && file["filetemplate"].tointeger() == 4){
										local obj = JSON.parse_ansi(file["filetext"])
										if("step" in obj){
											foreach(id,data in obj.step){
												local value = id;
												try {value = value.tointeger();}catch (err) {}											
											
												if(typeof(value) == "integer"){
													local text = ("["+id+"]").tostring();;
													obj.step[text] <- obj.step[id];
													
													delete obj.step[id];
												}
											}
										}
										
										local others = JSON.dump_ansi(obj, 2)
										others = Generator.start(others)
													
										Log.Add("database/Quests/Main_Quest.nut","\n Quest("+others+")",false);									
									}
									
									if(args[0] == "levels" && file["filetemplate"].tointeger() == 7){
										local obj = JSON.parse_ansi(file["filetext"])
										if("level" in obj){
											foreach(id,data in obj.level){
												local otheritem = JSON.dump_ansi(data, 2)
												
												otheritem = Generator.start(otheritem)
												
												Log.Add("database/Levels.nut","\n Level.Add("+otheritem+")",false);
											}
										}										
									}
									
									if(args[0] == "spawnpoints" && file["filetemplate"].tointeger() == 10){
										local obj = JSON.parse_ansi(file["filetext"])
										if("spawnpoint" in obj){
											Log.Add("database/SpawnPoints.nut","Config.SpawnList <- [", false);
											foreach(id,data in obj.spawnpoint){
												if("x" in data)
													data.x = data.x.tofloat();
													
												if("y" in data)
													data.y = data.y.tofloat();

												if("z" in data)
													data.z = data.z.tofloat();											
											
												local otheritem = JSON.dump_ansi(data, 2)
												
													
												
												otheritem = Generator.start(otheritem)
												
												Log.Add("database/SpawnPoints.nut",otheritem+",",false);
											}
											Log.Add("database/SpawnPoints.nut","]", false);
										}										
									}									
								}
							}
						}else{
							sendMessageToPlayer(pid, 255, 0, 0, "ACP: Generator nie jest aktywowany! Wpisz: /generate active","I");
							return
						}
					break;
				}
				
				sendMessageToPlayer(pid, 0, 255, 0, "ACP: Generowanie arkuszu "+args[0]+" wykonane pomyœlnie!","I");
			}else{
				sendMessageToPlayer(pid, 255, 0, 0, "ACP: /generate <arkusz>","I");
				sendMessageToPlayer(pid, 255, 255, 255, "item / npc / interaction / quests / levels","I");
				sendMessageToPlayer(pid, 255, 255, 255, "spawnpoints / runicitems / skills","I");
			}
		}else{
			sendMessageToPlayer(pid, 255, 0, 0, "ACP: Nie posiadasz uprawnieñ!","I");
		}
	}
}

addEventHandler("onPlayerCommand", function(pid, cmd, params){
	switch (cmd){
		//Admin command
		case "generate": {Cmd_Generate(pid, params); break;}
	}
});

