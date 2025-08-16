/*

	Developed by Retrok
	
	w piance obok kompa
*/

class DialogPanel{

	function LoadData(pid,npcId,mode,isEmpty = false){
		if(mode == "OBJECT" && Vob.Get(npcId) != null || mode == "NPC" && npcId in AI.List){
			local fillbasic = true;
			local filleo = false;
			
			local uid = -1;
			local instance = "";
			local npc = null
			
			if(mode == "NPC"){
				npc = AI.List[npcId]
				
				instance = npc.Instance;
				uid = npc.Uid;
			}else if(mode == "OBJECT"){
				npc = Vob.Get(npcId)
				
				instance = npc.uid;
				uid = npc.uid;
			}	

			local quests = Quest.Get(mode, uid)
			quests = (quests == null) ? Quest.Get(mode, instance) : quests;
			
			local packet = Packet(PacketId.DIALOGFILLBASICDATA)
			packet.writeString(mode)
			packet.writeString(instance)
			packet.send(pid,RELIABLE);
			
			if(quests != null && isEmpty){
				foreach(_id, _quest in quests){
					if(_id == "source")
						continue
				
					local replaceId = mode+":" + _quest.source;
					
				
					local failed = false;
					local stepStatus = null
					local reqSteps = {};
					local result = MySQL.Get("SELECT * FROM quests WHERE c_uid = '"+ Player[pid].Uid_character +"' AND source = '"+replaceId+"' AND _index = '"+_id+"'");
					if(result){
						if(result["step_status"].find("null") != null)
							failed = true;
					
						stepStatus = (result["step_status"] != "") ? split(result["step_status"], ",") : null;
						if(stepStatus != null && stepStatus.len() != 0){
							foreach(idStep, dataStep in stepStatus){
								reqSteps[dataStep.tointeger()] <- dataStep.tointeger();
							}
						}
					}
					
					local stepsList = (result) ? getExtraSteps(result["additional"]) : [];
					
					if(failed == false){
						local qu = quests[_id];
						local _step = 1
						if(stepStatus != null){
							if(qu != null){
								_step = stepStatus[stepStatus.len()-1].tointeger() + 1
								if(_step > qu.stepsCount)
									_step = null;
							}else{
								_step = null;
							}
						}
						if(_step != null){
							stepsList.append(_step);
							local checkGet = true;
							local _dataSL = null;
							foreach(idSL,dataSL in stepsList){
								if(!((dataSL).tointeger() in reqSteps)){
									_dataSL = dataSL.tointeger();

									if(QuestAction.GET in qu.step[_dataSL]){
										foreach(idGet, dataGet in qu.step[_dataSL][QuestAction.GET]){
											if(!("questSource" in dataGet))
												dataGet.questSource <- replaceId;
											if(!("questIndex" in dataGet))	
												dataGet.questIndex <- _id;
											if(Quest_logic.callEvent(pid,QuestAction.GET,dataGet.type,dataGet) == false){
												if(checkGet == true)
													checkGet = false;
											}else{
												if(dataGet.type == "cancelBasicDialogs")
													fillbasic = false;
											}
										}
									}
								}
							
							if(checkGet){
								DialogPanel.addQuestToDialog(pid,mode,_id,_dataSL);	
								filleo = true;
							}
							}							
						}
					}
				}
			}

			if(mode == "OBJECT")
				uid = mode+"_"+uid;

			local interact = AI.Interact.Get(uid, instance);
			local index = (interact != null) ? interact.identifier + "" : "null";
			
			if(index == "null" && filleo == true)
				index = "empty";
			
			local packet = Packet(PacketId.DIALOG_FILLBASIC)
			packet.writeString(index)
			packet.writeBool(false)
			packet.writeBool(fillbasic)
			packet.send(pid,RELIABLE);
		}
	}
	
	function getExtraSteps(additional){
		local stepsExtra = [];
		local getAdditional = split(additional,",")
		if(getAdditional.len() != 0){
			foreach(idA, dataA in getAdditional){
				local splitData = split(dataA,":");
				if(splitData[0] == "steps"){
					if(splitData.len() >= 2){
						for(local i = 1; i < splitData.len(); i++){
							stepsExtra.append(splitData[i]);
						}
					}
				}
			}
		}
		return stepsExtra;
	}
	
	function ForceQuest(pid,npcIndex,npcId,mode = "NPC"){
		local routine = AI.Interact.Get(npcIndex)
		if(routine == null)
			routine = AI.Interact.Get(npcIndex.tointeger());	
	
		if(routine != null){		
			foreach(id,_data in routine.dlgforce.questIndex){
				local _id = _data[0];
				local _step = _data[1];			
				local quests = Quest.Get(mode,npcIndex,_id)
				if(quests != null){
					local replaceId = mode+":"+npcIndex;
					local failed = false;
					local checkGet = true;
					local result = MySQL.Get("SELECT * FROM quests WHERE c_uid = '"+ Player[pid].Uid_character +"' AND source = '"+replaceId+"' AND _index = '"+_id+"'");
					if(result){
						local split_status = split(result["step_status"], ",");
						if(split_status.find(_step.tostring()) != null)
							failed = true;
							
						if(_step >= 2){
							if(split_status.find((_step-1).tostring()) == null)
								failed = true;
						}
					}
					
					if(!(failed)){
						if(QuestAction.GET in quests.step[_step]){
							foreach(idGet, dataGet in quests.step[_step][QuestAction.GET]){
							if(!("questSource" in dataGet))
								dataGet.questSource <- replaceId;
							if(!("questIndex" in dataGet))	
								dataGet.questIndex <- _id;							

								if(Quest_logic.callEvent(pid,QuestAction.GET,dataGet.type,dataGet) == false){
									if(checkGet == true)
										checkGet = false;
								}
							}
						}
						if(checkGet){
							//Passed!!
							DialogPanel.runQuestDialog(pid,npcId,_id,_step)
						}
						//print(quests.name)
					}
				}
			}
		}
	}
	
	function getLastQuestId(){
		local quests = MySQL.Get("SHOW TABLE STATUS LIKE 'quests'");
		if(quests){
			return quests["Auto_increment"] - 1;
		}
	}	
	
	function FinishQuest(pid,npcIndex,questIndex,stepId,npcid, mode = "NPC"){
		local quests = Quest.Get(mode,npcIndex,questIndex)
		if(quests != null){
			if(stepId <= quests.stepsCount){
				local checkGet = true;		
				if(QuestAction.GET in quests.step[stepId]){
					foreach(idGet, dataGet in quests.step[stepId][QuestAction.GET]){
						if(!("questSource" in dataGet))
							dataGet.questSource <- mode+":"+npcIndex;
						if(!("questIndex" in dataGet))	
							dataGet.questIndex <- questIndex;
						if(Quest_logic.callEvent(pid,QuestAction.GET,dataGet.type,dataGet) == false){
							if(checkGet == true)
								checkGet = false;
						}
					}
				}
				if(checkGet == true){
					local success = false;
					local step_status = "";
					local replaceId = mode+":"+npcIndex;	
					local charIdDb = null;
					local result = MySQL.Get("SELECT * FROM quests WHERE c_uid = '"+ Player[pid].Uid_character +"' AND source = '"+replaceId+"' AND _index = '"+questIndex+"'");
					if(result){
						step_status = (result["step_status"] == "") ? "1" : result["step_status"]+","+stepId;

							MySQL.Set("UPDATE quests SET step_date = '"+Utils.timeNow()+"', step_status = '"+step_status+"' WHERE id = '"+result["id"]+"'")
							
							success = true;
							charIdDb = result["id"].tointeger();
						
					
					}else{
						if(stepId == 1){
							step_status = "1";
							
							local classify = ("classify" in quests) ? quests.classify : questIndex;
						
							local query = MySQL.Set("INSERT INTO quests (source,_index,classify,c_uid,start_date,step_date,step_status,additional) VALUES ('"+replaceId+"','"+questIndex+"','"+classify+"','"+Player[pid].Uid_character+"','"+Utils.timeNow()+"','"+Utils.timeNow()+"', '"+step_status+"', '')")
								
							if(query != false && typeof(query) == "integer"){
								success = true;
								charIdDb = query
							}
						}	
					}
					
					if(success == true){
							Quest_logic.callEvent(pid,QuestAction.SET,"clearCondition",{
								questSource = mode+":"+npcIndex,
								questIndex = questIndex
							})					
						if(QuestAction.SET in quests.step[stepId]){
						
							foreach(idGet, dataGet in quests.step[stepId][QuestAction.SET]){
								dataGet.questSource <- mode+":"+npcIndex;
								dataGet.questIndex <- questIndex;							
								Quest_logic.callEvent(pid,QuestAction.SET,dataGet.type,dataGet);
							}
						}
						local data = "INPROGRESS"; 
						
						if(stepId == quests.stepsCount)
							data = "FINISH"
							
						if(step_status.find("null") != null)
							data = "FAILED";
		
						//if(step_status == "1")
							Quest_logic.sendAddTaskLog(pid,npcIndex,questIndex,data,"",charIdDb)
							
						questionMarks.Remove(pid,npcid,mode)	
					}
				}
			}
		}
	
		if(mode == "OBJECT"){
			npcid = Vob.GetUid(npcIndex.tointeger());
		}
		
		if(npcid != -1){
			DialogPanel.LoadData(pid,npcid,mode, true)
		}
	}
	
	function runQuestDialog(pid,id,index2,step){
		local packet = Packet(PacketId.QUESTS_RUNDIALOG)
		packet.writeInt32(id)
		packet.writeString(index2)
		packet.writeInt8(step)
		packet.send(pid,RELIABLE);	
	}
	
	function addQuestToDialog(pid,mode,index,step){
		local packet = Packet(PacketId.QUESTS_ADDTODIALOG)
		packet.writeString(mode)
		packet.writeString(index)
		packet.writeInt8(step)
		packet.send(pid,RELIABLE);
	}

	function onPacket(pid,packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.DIALOG_LOADDATA:
				DialogPanel.LoadData(pid,packet.readInt32(),packet.readString(),packet.readBool())
			break;
			case PacketId.DIALOG_COMPLETE:
				DialogPanel.FinishQuest(pid,packet.readString(),packet.readString(),packet.readInt8(),packet.readInt16(),packet.readString())
			break;
		}
	}

}

addEventHandler("onPacket", DialogPanel.onPacket.bindenv(DialogPanel));