/*

	Developed by Retrok

*/

class Objects_Interact{
	constructor(){}
	
	function Start(pid,uid,type){
		if(playerController.isPlayerConnected(pid)){
			Quest_logic.callEvent(pid,QuestAction.SET,"updateCondition",{
				action = "objInterStart",
				index = "O_"+uid,
				value = 1,
			});
		}		
	}
	
	function Stop(pid,uid,type){
		if(playerController.isPlayerConnected(pid)){
			Quest_logic.callEvent(pid,QuestAction.SET,"updateCondition",{
				action = "objInterStop",
				index = "O_"+uid,
				value = 1,
			});
		}	
	}

	function ChangeState(pid,uid,type,from,to){
		if(playerController.isPlayerConnected(pid)){
			Quest_logic.callEvent(pid,QuestAction.SET,"updateCondition",{
				action = "objInterChangeState",
				index = "O_"+uid,
				value = to+1,
			});
		}	
	}

	function onPacket(pid, packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.INTER_OBJECT_START:
				this.Start(pid,packet.readInt32(),packet.readInt32())
			break;
			case PacketId.INTER_OBJECT_STOP:
				this.Stop(pid,packet.readInt32(),packet.readInt32());
			break;
			case PacketId.INTER_OBJECT_STATECHANGE:
				this.ChangeState(pid,packet.readInt32(),packet.readInt32(),packet.readInt8(),packet.readInt8());
			break;
		}
	}
}

Objects.Interact <- Objects_Interact();
addEventHandler("onPacket", Objects.Interact.onPacket.bindenv(Objects_Interact));
