/*

	Recio

*/

class Hud {

	function loadSlots(pid){
		if(playerController.isPlayerConnected(pid)){
			local result = MySQL.Get("SELECT * FROM characters WHERE id = '"+ Player[pid].Uid_character +"'");
			if(result){
				local packet = Packet(PacketId.ADDFROMDATABASETOSLOT);
				packet.writeString(result["slots"])
				packet.send(pid,RELIABLE);		
			}
		}
	}

	function saveSlotHud(pid,id,itemid){
		local result = MySQL.Get("SELECT * FROM characters WHERE id = '"+ Player[pid].Uid_character +"'");
		if(result){
			local text = split(result["slots"], ",");
			text[id] = itemid;
			
			local finishstring = "";
			foreach(id,data in text)
				finishstring += text[id]+",";
				
			finishstring = finishstring.slice(0, finishstring.len()-1);
			MySQL.Set("UPDATE characters SET slots = '"+finishstring+"' WHERE id = '"+Player[pid].Uid_character+"'");
		}
	}

	function startSprint(pid,toggle){
		if(playerController.isPlayerConnected(pid)){
			if(toggle){
				if(Player[pid].isSprint == true){
					removePlayerOverlay(pid, Mds.id("HUMANS_SPRINT.MDS"));
					Player[pid].isSprint = false;				
				}else{
					applyPlayerOverlay(pid, Mds.id("HUMANS_SPRINT.MDS"));
					Player[pid].isSprint = true;
				}
			}else{
				removePlayerOverlay(pid, Mds.id("HUMANS_SPRINT.MDS"));
				Player[pid].isSprint = false;
			}
		}
	}

	function onPacket(pid,packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.STARTSPR1:
				this.startSprint(pid,packet.readBool())
			break;
			case PacketId.SAVESLOTHUD:
				this.saveSlotHud(pid,packet.readInt8(),packet.readInt32())
			break;
			case PacketId.USETOOL:
				local val = packet.readInt32();
				Player[pid].UseTool = val;
			break;
		}
	}	
}
addEventHandler("onPacket", Hud.onPacket.bindenv(Hud));