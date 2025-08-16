/*

	Developed by: Retrok



po wybraniu dialogu rejestracja wyboru i potem wybór mo¿e pokierowaæ do dialogu o odpowiednim identyfikatorze

0 = Krok nieudany
1 = Krok rozpoczêty
2 = Krok ukoñczony


01-1,
02-2, (ID KROKU - STAN KROKU) 

*/

class Quest_logic{

	function callEvent(pid,action,eventname,_parameters){
		if(eventname == "" || typeof(_parameters) != "table" || _parameters.len() == 0)
			return;
			
		if(action != QuestAction.SET && action != QuestAction.GET)
			return;
		
		if(action == QuestAction.SET){	
			switch(eventname){
				case "giveItem": //type, instance, amount
					local instance = ("instance" in _parameters) ? _parameters.instance : null;
					local amount = ("amount" in _parameters) ? _parameters.amount : -1;
					local owner = ("owner" in _parameters) ? _parameters.owner : null;
					if(instance == null || amount == -1)
						return;
						
					local param = {};
					if(Inventory.checkStackItem(instance) == false && owner != null)
						param.owner <- owner;					

					Inventory.addItem(pid,{Instance = Daedalus.index((instance).toupper()),Parameters = param, Amount = amount},Player[pid].Uid_character)				
				
					//Message
				break;
				
				case "removeItem": //type, instance, amount, mode
					local instance = ("instance" in _parameters) ? _parameters.instance : null;
					local amount = ("amount" in _parameters) ? _parameters.amount : -1;
					local mode = ("mode" in _parameters) ? _parameters.mode : "allrows";
					local id = ("id" in _parameters) ? _parameters.id : -1;
					if(instance == null || amount == -1 || mode == null)
						return;
					
					switch(mode){
						case "allrows":
							Inventory.removePlayerItemFromAllRows(pid,(instance).toupper(),amount)
						break;
						case "fromid":
							if(id == -1)
								return;
							
							Inventory.removePlayerItem(pid,id,amount)
						break;	
						case "firstrow":
							Inventory.removeItem(pid,(instance).toupper(),amount)
						break;
					}
					
					//Message
				break;
				
				case "giveStatistics": //type, name, amount
					local name = ("name" in _parameters) ? _parameters.name : null;
					local amount = ("amount" in _parameters) ? _parameters.amount : -1;
					if(name == null || amount == -1)
						return;
						
					name = getStatNameOrId(name);
					
					if(name == null)
						return;
					
					Statistics.setStatistic(pid,name,amount,true)
				break;
		
				case "giveExperience": //type, amount
					local amount = ("amount" in _parameters) ? _parameters.amount : -1;
					if(amount == -1)
						return;
						
					experienceController.Add(pid,amount);
				break;	

				case "insertCondition": // name data questSource, questIndex
					local index = ("index" in _parameters) ? _parameters.index : null;
					local _action = ("action" in _parameters) ? _parameters.action : "killed";
					local value = ("value" in _parameters) ? _parameters.value : null;
					local questSource = ("questSource" in _parameters) ? _parameters.questSource : null;
					local questIndex = ("questIndex" in _parameters) ? _parameters.questIndex : null;	
					local _steps = ("steps" in _parameters) ? _parameters.steps : [];
					if(questSource == null || questIndex == null)
						return;
						
					local minvalue = 0;
					local runthis = false;
					local formtext = (index != null) ? _action+":"+index : _action;					
					if(value != null){
						formtext += ":"+minvalue;
						formtext += ":"+value;
						runthis =  true;
					}
					
					if(_steps.len() != 0){
						runthis =  true;
						foreach(_dataS in _steps){
							foreach(dataS in _dataS)
								formtext += ":"+dataS;
						}
					}					
					
					if(runthis == false)
						return;
					
					local result = MySQL.Get("SELECT * FROM quests WHERE c_uid = '"+ Player[pid].Uid_character +"' AND source = '"+questSource+"' AND _index = '"+questIndex+"'");
					if(result){
						local newformtext = (result["additional"].len() != 0) ? result["additional"]+","+formtext : result["additional"]+""+formtext;
					
						MySQL.Set("UPDATE quests SET additional = '"+newformtext+"' WHERE id = '"+result["id"]+"'")
					}
				break;
				
				case "clearCondition":
					local questSource = ("questSource" in _parameters) ? _parameters.questSource : null;
					local questIndex = ("questIndex" in _parameters) ? _parameters.questIndex : null;					
					if(questSource == null || questIndex == null)
						return;

					local result = MySQL.Get("SELECT * FROM quests WHERE c_uid = '"+ Player[pid].Uid_character +"' AND source = '"+questSource+"' AND _index = '"+questIndex+"'");
					if(result){
						MySQL.Set("UPDATE quests SET additional = '' WHERE id = '"+result["id"]+"'")
					}						
				break;
				
				case "updateCondition":
					local mode = ("mode" in _parameters) ? _parameters.mode : "NPC";
					local index = ("index" in _parameters) ? _parameters.index : null;
					local _action = ("action" in _parameters) ? _parameters.action : "killed";
					local value = ("value" in _parameters) ? _parameters.value : null;
					if(index == null || value == null)
						return;
						
					local result = MySQL.GetAll("SELECT * FROM quests WHERE c_uid = '"+ Player[pid].Uid_character +"' AND additional LIKE '%"+index+":%'");
					if(result){
						local replaceString = "";
						local replaceSplitText = "";
						foreach(i,_quest in result){
							local getAdditional = split(result[i]["additional"],",")
							if(getAdditional.len() != 0){
								foreach(idA, dataA in getAdditional){
									replaceSplitText = "";
									local splitData = split(dataA,":");
									if(splitData[0] == _action && splitData[1] == index){
										local calcSplit2 = splitData[2].tointeger() + value
										if(splitData[2].tointeger() >= splitData[3].tointeger())
											calcSplit2 = splitData[3].tointeger();
									
										splitData[2] = calcSplit2;
										
										local quest = Quest.Get(mode,result[i]["source"],result[i]["_index"])
										local name = (Player[pid].Languague == "PL") ? quest.name.pl : quest.name.eng;
										sendMessageToPlayer(pid,235, 216, 52,"Postêp misji "+name+": "+calcSplit2+"/"+splitData[3].tointeger(),"I");
									}
									foreach(id, data in splitData)
										replaceSplitText = (replaceSplitText.len() !=  0) ? replaceSplitText+":"+data : replaceSplitText+""+data;
									if(replaceSplitText.len() != 0){
										replaceString = (replaceString.len() !=  0) ? replaceString+","+replaceSplitText : replaceString+""+replaceSplitText;
									}								
								}
							}
							MySQL.Set("UPDATE quests SET additional = '"+replaceString+"' WHERE id = '"+result[i]["id"]+"'")
						}
					}
				break;
				
				case "addCreature":
					local index = ("index" in _parameters) ? _parameters.index : null;
					local position = ("position" in _parameters) ? _parameters.position : {x = 0, y = 0, z = 0};
					local angle = ("angle" in _parameters) ? _parameters.angle : 0;
					local world = ("world" in _parameters) ? _parameters.world : "V11X.ZEN";
					if(index == null)
						return
						
					AI.Npc.CreateUnsynchronized(pid,index,position.x,position.y,position.z,angle,world)
				break;
				
				case "setFocus":
					local index = ("index" in _parameters) ? _parameters.index : null;
					local _pid = ("pid" in _parameters) ? _parameters.pid : pid;
					local now = ("now" in _parameters) ? _parameters.now : false;
					if(index == null)
						return
					
					AI.Behaviour.SetFocus(index,_pid,now)
					
				break;
				
				case "sendMessage":
					local header = ("header" in _parameters) ? _parameters.header : "L";
					local color = ("color" in _parameters) ? _parameters.color : [255,255,255];
					local text = ("text" in _parameters) ? _parameters.text : "";
					
					sendMessageToPlayer(pid,color[0],color[1],color[2],text,header);
				break;
				
				case "setPosition":
					local position = ("position" in _parameters) ? _parameters.position : {x = 0, y = 0, z = 0};
					local angle = ("angle" in _parameters) ? _parameters.angle : 0;	
					local world = ("world" in _parameters) ? _parameters.world : null;	
					
					if(world != null){
						if(world != getPlayerWorld(pid))
							WorldManager.changePlayerWorld(pid,world);					
					}
					setPlayerPosition(pid,position.x,position.y,position.z)
					setPlayerAngle(pid,angle)
				break;
				
				case "addItemGround":
					local position = ("position" in _parameters) ? _parameters.position : {x = 0, y = 0, z = 0};
					local world = ("world" in _parameters) ? _parameters.world : "V11X.ZEN";
					
					local index = ("index" in _parameters) ? _parameters.index : null;
					local value = ("value" in _parameters) ? _parameters.value : null;
					if(index == null || value == null)
						return
						
					local syncmode = ("syncmode" in _parameters) ? _parameters.syncmode : "SYNC";
					local nativeid = (syncmode == "SYNC") ? -2 : Player[pid].Uid_character;

					Ground.AddUnsynchronized(position.x.tointeger(),position.y.tointeger(),position.z.tointeger(),index,value,world,nativeid)			
				break;

			}
		}else if(action == QuestAction.GET){
			switch(eventname){
				case "item": //type, instance, amount
					local instance = ("instance" in _parameters) ? _parameters.instance : "";
					local amount = ("amount" in _parameters) ? _parameters.amount : 1;
					
					if(instance == "" || Inventory.getPlayerItem(pid,instance) < amount)
						return false;
				break;
				case "equiped": //type, instance, amount
					local instance = ("instance" in _parameters) ? _parameters.instance : "";
					local result = Inventory.isEquiped(pid,instance)
					if(!result)
						return false;
				break;
				case "unequiped": //type, instance, amount
					local instance = ("instance" in _parameters) ? _parameters.instance : "";
					local result = Inventory.isUnequiped(pid,instance)
					if(!result)
						return false;
				break;
				case "killed": case "condition": { //type, index, amount
					local index = ("index" in _parameters) ? _parameters.index : null;
					local action = ("action" in _parameters) ? _parameters.action : "killed";
					local questSource = ("questSource" in _parameters) ? _parameters.questSource : null;
					local questIndex = ("questIndex" in _parameters) ? _parameters.questIndex : null;
					if(index == null || questSource == null || questIndex == null)
						return false;
					
					local result = MySQL.Get("SELECT * FROM quests WHERE c_uid = '"+ Player[pid].Uid_character +"' AND source = '"+questSource+"' AND _index = '"+questIndex+"'");
					if(result){
						local getAdditional = split(result["additional"],",")
						if(getAdditional.len() != 0){
							foreach(idA, dataA in getAdditional){
								local splitData = split(dataA,":");
								if(splitData[0] == action){
									if(index == splitData[1]){
										if(splitData[3].tointeger() > splitData[2].tointeger()){
											return false;
										}
									}
								}
							}
						}
					}
				break; }
				case "date": //type, time [hour,min,type (game/real)], date [day,month,year]
					local _time = ("time" in _parameters) ? _parameters.time : null;
					local _date = ("date" in _parameters) ? _parameters.date : null;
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
				break;
				case "mounting": //type, index
					local value = ("value" in _parameters) ? _parameters.value : false;
					if(Mount.isRiding(pid) == value)
						return false;
				break;
				case "level": //type, min, max
					local min = ("min" in _parameters) ? _parameters.min : 1;
					local max = ("max" in _parameters) ? _parameters.max : 1;				
					if(Player[pid].Statistics[1].tointeger() >= min && Player[pid].Statistics[1].tointeger() <= max)
						return true;
						
					return false;
				break;
				case "teamed": //type, min, max, kindteam
					local min = ("min" in _parameters) ? _parameters.min : 1;
					local max = ("max" in _parameters) ? _parameters.max : 1;					
					local kindteam = ("kindteam" in _parameters) ? _parameters.kindteam : null;

					if(kindteam == null)
						return;
						
					if(kindteam == "GROUP"){
						if(Player[pid].Group != -1){
							local countPlayers = (Group[Player[pid].Group].players).len();
							
							if(countPlayers >= min && countPlayers <= max)
								return true
								
						}
					}else if(kindteam == "FACTION"){
					
					}
					return false;
				break;
				case "statistics": //type, name, min, max
					local _name = ("name" in _parameters) ? _parameters.name : null;
					local _min = ("min" in _parameters) ? _parameters.min : null;
					local _max = ("max" in _parameters) ? _parameters.max : null;
					if(_name == null || _min == null || _max == null)
						return;
				
					local getStatId = getStatNameOrId(_name)
					if(getStatId != null){	
						local sumstat = Player[pid].Statistics[getStatId] + Statistics.getFromIdBonus(pid,getStatId);	
						if(sumstat >= _min && sumstat <= _max)
							return true;
					}
					
					return false;
				break;
				case "completion": //type, list {[uid,mode,precision]}
					local _mode = ("mode" in _parameters) ? _parameters.mode : "NPC";
					local questSource = ("questSource" in _parameters) ? _parameters.questSource : null;
					local questIndex = ("questIndex" in _parameters) ? _parameters.questIndex : null;
					local _steps = ("steps" in _parameters) ? _parameters.steps : [];

					if(questSource == null || questIndex == null)
						return;
					
					if(questSource.find("NPC:") == null)
						questSource = _mode+":"+questSource;
								
					local result = MySQL.Get("SELECT * FROM quests WHERE c_uid = '"+ Player[pid].Uid_character +"' AND source = '"+questSource+"' AND _index = '"+questIndex+"'");
					if(result){
						result = result["step_status"];
					}else{
						result = "";
					}
					
					local splitek = split(result,",");
					if(_steps.len() != 0){
						foreach(idS, dataS in _steps){
							if(typeof(dataS) == "array"){
								if(dataS.len() >= 2){
									if(dataS[1] == true){
										if(splitek.find(dataS[0].tostring()) == null){
											return false;
										}
											
									}else{
										if(splitek.find(dataS[0].tostring()) != null){
											return false
										}
											
									}
								}
							}
						}
					}
				break;				
			}
			return true;
		}
	}
	
	function getDate(){
	
	}	
	
	function sendAddTaskLog(pid,source,index,step,additional,dbUid = -1){
		local packet = Packet(PacketId.QUESTS_ADDTASKLOG)
		packet.writeString(source);
		packet.writeString(index);
		packet.writeString(step);
		packet.writeString(additional);
		packet.writeInt32(dbUid);
		packet.send(pid,RELIABLE);	
	}
	
	function getFinishQuest(pid,index,mode){
		local quests = MySQL.Get("SELECT * FROM quests WHERE c_uid = '"+ Player[pid].Uid_character +"' AND _index = '"+index+"'");
		if(quests){	
			local stepStatus = (quests["step_status"] != "") ? split(quests["step_status"], ",") : null;
			
			if(stepStatus != null && stepStatus.len() != 0){
				local quest = Quest.Get(mode,quests["source"],quests["_index"])
				if(quest != null && stepStatus[stepStatus.len()-1].tointeger() == quest.stepsCount){
					return true;
				}
			}				
		}
		return false;
	}
	
	function loadQuestTasks(pid){
		local quests = MySQL.GetAll("SELECT * FROM quests WHERE c_uid = '"+Player[pid].Uid_character+"'");
		if(quests){
			foreach(i,_quest in quests){	
				local data = "INPROGRESS";
				local status = quests[i]["step_status"];
				
				if(quests[i]["_index"] != quests[i]["classify"])
					continue;
				
				local stepStatus = (status != "") ? split(status, ",") : null;
				if(stepStatus != null && stepStatus.len() != 0){
					local quest = Quest.Get("NPC",quests[i]["source"],quests[i]["_index"])
					if(quest != null){
						if(stepStatus[stepStatus.len()-1].tointeger() == quest.stepsCount){
							data = "FINISH";
						}
					}
				}
				
				if(status.find("null") != null)
					data = "FAILED";				
			
				this.sendAddTaskLog(pid,quests[i]["source"],quests[i]["_index"],data,"",(quests[i]["id"]).tointeger());
			}
		}
	}
}
