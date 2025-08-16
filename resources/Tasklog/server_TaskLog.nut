/*

	Developed by: Retrok

*/

class TaskLog {

	function Update(pid){
	
	}

	function Read(pid,parameters){
		local header = ("header" in parameters) ? parameters.header : {};
		if(!("line" in header)) header.line <- -1;
		if(!("text" in header)) header.text <- {};	
		if(!("pl" in header.text)) header.text.pl <- "";
		if(!("eng" in header.text)) header.text.pl <- "";		
		
		local message = ("message" in parameters) ? parameters.message : {};
		if(!("line" in message)) message.line <- -1;
		if(!("text" in message)) message.text <- {};
		if(!("pl" in message.text)) message.text.pl <- "";
		if(!("eng" in message.text)) message.text.pl <- "";
		
		
		local tasktype = ("tasktype" in parameters) ? parameters.tasktype : "NPC";
		local taskid = ("taskid" in parameters) ? parameters.taskid : null;
	}
	
	function Write(pid,task){
	
	}
	
	function LoadQuestPage(pid,id){
		local quest = MySQL.Get("SELECT * FROM quests WHERE id = '"+id+"'");
		if(quest){
			Quest_logic.sendAddTaskLog(pid,quest["source"],quest["_index"],quest["step_status"],quest["additional"]);
			local linked = MySQL.GetAll("SELECT * FROM quests WHERE classify = '"+quest["classify"]+"' AND id != '"+id+"' AND c_uid = '"+quest["c_uid"]+"'");
			if(linked){
				foreach(lid,did in linked){
					Quest_logic.sendAddTaskLog(pid,did["source"],did["_index"],did["step_status"],did["additional"]);
				}
			}
		}
	}
	
	function onPacket(pid,packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.TASKLOG_LOADPAGE:
				TaskLog.LoadQuestPage(pid,packet.readInt32());
			break;
		}
	}
}
addEventHandler("onPacket", TaskLog.onPacket.bindenv(TaskLog));