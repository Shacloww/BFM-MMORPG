/*

	Developed by Retrok

*/

class questionMarks{

	function Check(pid,tid,mode){
		if(mode == "OBJECT" || mode == "NPC"){
			local obj = (mode == "NPC") ? AI.List[tid] :  Vob.Get(tid);	
			local uid = (mode == "NPC") ? obj.Uid : obj.uid;
			local instance = (mode == "NPC") ? obj.Instance : obj.uid;	
		
			local quests = Quest.Get(mode, uid)
			quests = (quests == null) ? Quest.Get(mode, instance) : quests;	
			
			if(quests != null){
				local failed = false;
				local stepStatus = null
				local reqSteps = {};			
			
				foreach(_id, _quest in quests){
					local replaceId = mode+":" + _quest.source;
					local result = MySQL.Get("SELECT * FROM quests WHERE c_uid = '"+ Player[pid].Uid_character +"' AND source = '"+replaceId+"' AND _index = '"+_id+"'");
					if(result){
						if(result["step_status"].find("null") != null)
							failed = true;

						if(!failed){
							stepStatus = (result["step_status"] != "") ? split(result["step_status"], ",") : null;
							if(stepStatus != null && stepStatus.len() != 0){
								foreach (dataStep in stepStatus){
									reqSteps[dataStep.tointeger()] <- dataStep.tointeger();
								}
							}
						}
					}

					local stepsList = result ? DialogPanel.getExtraSteps(result["additional"]) : [];

					if(!failed){
						local qu = quests[_id];
						local _step = 1;

						if(stepStatus){
							if(qu){
								_step = (stepStatus[stepStatus.len() - 1]).tointeger() + 1;
								if(_step > qu.stepsCount){
									_step = null;
								}
							}else{
								_step = null;
							}
						}

						if(_step){

						
							stepsList.append(_step);
							
							local checkGet = true;
							foreach(dataSL in stepsList){
								if(!(dataSL.tostring() in reqSteps)){
									
									dataSL = dataSL.tointeger();

									if(QuestAction.GET in qu.step[dataSL]){
										foreach(dataGet in qu.step[dataSL][QuestAction.GET]){
											if(!Quest_logic.callEvent(pid, QuestAction.GET, dataGet.type, dataGet))
												checkGet = false;
										}
									}
								}
							}
							
							if(checkGet){
								if(_step == 1)
									this.Add(pid,tid,1, mode)							
								if(_step != 1)
									this.Add(pid,tid,2, mode)
							}
						}
					}
				}			
			}
		}
	}

	function Add(pid,tid,type, mode){
		local packet = Packet(PacketId.QUESTIONMARKS_ADD)
		packet.writeUInt8(type)
		packet.writeString(mode)
		packet.writeInt32(tid)
		packet.send(pid,RELIABLE)
	}
	
	function Remove(pid,tid,mode){
		local packet = Packet(PacketId.QUESTIONMARKS_REMOVE)
		packet.writeInt32(tid)
		packet.writeString(mode)
		packet.send(pid,RELIABLE)	
	}

	function onPacket(pid,packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.QUESTIONMARKS_CHECK:
				this.Check(pid,packet.readInt32(),packet.readString())
			break;
		}
	}
}

addEventHandler("onPacket", questionMarks.onPacket.bindenv(questionMarks));
