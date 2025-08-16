/*

	Developed by: Retrok

*/

class Quest_logic{

	function AddToTaskLog(source,index,status,additional,dbUid = -1){
		local task = Quest.Get("NPC",source,index)
		if(task != null){
			if(status == "" || status == "FINISH" || status == "FAILED" || status == "INPROGRESS"){
				local texPin = "LITTLE_ROUND_FRAME2_ELITE";
				if(status == "FINISH")
					texPin = "MENU_GREEN_CIRCLE.TGA";
				if(status == "FAILED")
					texPin = "MENU_RED_CIRCLE.TGA";
				if(status == "INPROGRESS")
					texPin = "MENU_YELLOW_CIRCLE.TGA";		
			
				TaskLog.Add({
					status = status,
					id = source+","+index+""+Utils.randomNumber(0,10000),
					tittle = {
						text = (Player.Lang == "PL") ? task.name.pl : task.name.eng,
					},
					description = {
						text = (Player.Lang == "PL") ? task.description.pl : task.description.eng,					
					},
					pin = {
						width = 1.75,
						height = 1.75,
						txt = texPin,
						//color = [255,255,0],
						
						offset = {
							vertical = -0.35, //Pionowe
							horizontal = -0.25, // Poziome
						}
						
					},
					fotter = {
						width = 17,
						height = 0.3,
						txt = "XP_LINE.TGA",
						/*
						offset = {
							vertical = 0, //Pionowe
							horizontal = 0, // Poziome
						}
						*/
					},
					dbUid = dbUid,
				})			
			}else{	
				local failed = (status.find("null") != null) ? true : false;
				status = split(status, ",")			
				foreach(id, content in status){
					local _step = content.tointeger()
					if("taskLog" in task.step[_step]){
						local _pin = ("pin" in task.step[_step].taskLog) ? task.step[_step].taskLog.pin : {}
						if(_pin.len() != 0){
							if(failed == true){
								_pin.color <- [255,0,0];
							}
						}
						
						local tittlenew = (Player.Lang == "PL") ? task.step[_step].taskLog.pl.tittle : task.step[_step].taskLog.eng.tittle
						
						foreach(taskall in TaskLog.getTaskListTwo()){
							if(taskall.tittleName == tittlenew){
								tittlenew = "";
								_pin = {};
							}
						}
						
						TaskLog.Add({
							id = _step,
							tittle = {
								text = tittlenew,
								/*color = [255,0,0]
								offset = {
									["left"] = 0,
									["right"] = 0,
									["up"] = 0,
									["down"] = 0,
								}
								*/
							},
							description = {
								text = (Player.Lang == "PL") ? task.step[_step].taskLog.pl.text : task.step[_step].taskLog.eng.text,					
								/*color = [255,0,0]
								offset = {
									["left"] = 0,
									["right"] = 0,
									["up"] = 0,
									["down"] = 0,
								}
								*/
							},
							pin = _pin,
							fotter = ("fotter" in task.step[_step].taskLog) ? task.step[_step].taskLog.fotter : {},
							dbUid = dbUid,
						})	
					}
				}
				
				local getAdditional = split(additional,",")

				if(getAdditional.len() != 0){
					foreach(idA, dataA in getAdditional){
						local splitData = split(dataA,":");
						//if(splitData[0] == _action && splitData[1] == index){
							local calcSplit2 = splitData[2].tointeger()
							if(splitData[2].tointeger() >= splitData[3].tointeger())
								calcSplit2 = splitData[3].tointeger();
						
							splitData[2] = calcSplit2;
							local textnew = "";
							
							local child_params = AI.Data.Get(splitData[1])						
							if(child_params != null){
								local mobname = (Player.Lang == "PL") ? child_params.name.polish : child_params.name.english
								local type = (splitData[0] == "killed") ? "zabij" : "";
								textnew = "Postêp: "+type+" "+mobname+" "+(calcSplit2+"/"+splitData[3].tointeger());

								TaskLog.Add({
									id = status.len() + 1,
									tittle = {},
									description = {
										text = textnew,					
										color = [0,255,0],
										/*
										offset = {
											["left"] = 0,
											["right"] = 0,
											["up"] = 0,
											["down"] = 0,
										}
										*/
									},
									pin = {},
									fotter = {},
								});
							}
						//}							
					}
				}					
			}
		}
	}
	
	function AddToDialog(mode,indexQuest,id){
		if(dialogPanel.actualIndex == null)
			return;	
	
		local actindex = dialogPanel.actualIndex;
		if(mode == "OBJECT")
			actindex = actindex.tointeger();
			
		local task = Quest.Get(mode,actindex,indexQuest)
		if(task != null){
			if(id in task.step){
				local dialog = (Player.Lang == "PL") ? task.step[id].Dialog.character : task.step[id].Dialog.character;
				if(dialog[0][6] == 1){
					dialogPanel.Add(dialog[0][0],indexQuest,id)
					return;
				}		
			}
		}
	}
	
	function RunDialog(idNpc,indexQuest,id){
		local child_params = (dialogPanel.actualMode == "NPC") ? AI.Data.Get(AI.GetIndex(idNpc)) : idNpc;
		if(child_params != null){
			local index = (dialogPanel.actualMode == "NPC") ? child_params.index : idNpc
		
			local quest = Quest.Get(dialogPanel.actualMode,index,indexQuest)
			if(quest != null){
				if(isCallEvent(index,indexQuest,id,"noOpenDialog", dialogPanel.actualMode) == true){
					setFreeze(true);
					disableAllControls(false);
					Camera.movementEnabled = false;
					CameraManager.startDialogCamera(true, idNpc)			
				}else{
					dialogPanel.open(idNpc,true);
				}
				
				local completeData = clone quest.step[id].Dialog;
				completeData.actualIndex <- index;
				completeData.questIndex <- indexQuest;
				completeData.questAdditionalIndex <- id;
				
				local name = (dialogPanel.actualMode == "NPC") ? child_params.name.polish : "Obiekt";
			
				local message = quest.step[id].Dialog.target[0][0];
				talk_DialogPanel.show({Tittle = name, Text = message, Action = "SUCCESS", Data = completeData, Begins = "target"});
			}
		}
	}

	function onEndDialog(npcIndex, questIndex, questStep){
		dialogPanel.selectedId = [-1,-1];	
		local aktualneid = ""+dialogPanel.actualId;
		
		local getOpenParam = isCallEvent(npcIndex,questIndex,questStep,"noOpenDialog", dialogPanel.actualMode);
		if(getOpenParam == true){
			if(dialogPanel.isOpen){
				dialogPanel.offCancel = false;
				dialogPanel.start(false);
			}
			setFreeze(false);
			disableAllControls(true);
			Camera.movementEnabled = true;
		}else{	
			dialogPanel.hide(false,false);
		}
		
		if(dialogPanel.isOpen)
			dialogPanel.clearQuests();		
		
		local packet = Packet(PacketId.DIALOG_COMPLETE)
		packet.writeString(npcIndex)
		packet.writeString(questIndex)
		packet.writeInt8(questStep)
		packet.writeInt16(aktualneid.tointeger())
		packet.writeString(dialogPanel.actualMode)
		packet.send(RELIABLE)			
	}
	
	function isCallEvent(npcIndex,questIndex,questStep,action, questType = "NPC"){
		local quests = Quest.Get(questType,npcIndex,questIndex)
		if(quests != null){
			if(questStep <= quests.stepsCount){
				if(QuestAction.GET in quests.step[questStep]){
					foreach(idGet, dataGet in quests.step[questStep][QuestAction.GET]){
						if(action == dataGet.type)
							return Quest_logic.callEvent(QuestAction.GET,dataGet.type,dataGet);
					}
				}
			}
		}
		return null;
	}

	function callEvent(action,eventname,parameters){
		if(eventname == "" || typeof(parameters) != "table" || parameters.len() == 0)
			return null;
			
		if(action != QuestAction.SET && action != QuestAction.GET)
			return null;			
			
		if(action == QuestAction.SET){	
			switch(eventname){
			}
		}else if(action == QuestAction.GET){
			switch(eventname){
				case "cancelClose": //type
					return true;
				break;
				case "cancelBasicDialogs": //type
					return true;
				break;
				case "noOpenDialog": //type
					return true;
				break;
			}		
		}
		
		return false;
	}
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.QUESTS_ADDTASKLOG:
				Quest_logic.AddToTaskLog(packet.readString(),packet.readString(),packet.readString(),packet.readString(),packet.readInt32())
			break;
			case PacketId.QUESTS_ADDTODIALOG:
				Quest_logic.AddToDialog(packet.readString(),packet.readString(),packet.readInt8());
			break;
			case PacketId.QUESTS_RUNDIALOG:
				Quest_logic.RunDialog(packet.readInt32(),packet.readString(),packet.readInt8());
			break;

		}	
	}
}
addEventHandler("onPacket", Quest_logic.onPacket.bindenv(Quest_logic));
addEventHandler("onEndDialog", Quest_logic.onEndDialog.bindenv(Quest_logic));