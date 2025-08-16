/*

	Recio :D
	
*/


class OptionsPanel{

	function setDefaultHotkeys(pid){
		local result = MySQL.Get("SELECT * FROM accounts WHERE id = '"+ Player[pid].Uid +"'");
		if(result){
			MySQL.Set("UPDATE accounts SET hotkeys = 'DEFAULT' WHERE id = '"+Player[pid].Uid+"'");
		}
	}
	
	function updateHotkeys(pid,string){
		local result = MySQL.Get("SELECT * FROM accounts WHERE id = '"+ Player[pid].Uid +"'");
		if(result){
			MySQL.Set("UPDATE accounts SET hotkeys = '"+string+"' WHERE id = '"+Player[pid].Uid+"'");
		}		
	}
	
	function loadHotkeys(pid){
		local result = MySQL.Get("SELECT * FROM accounts WHERE id = '"+ Player[pid].Uid +"'");
		if(result){
			local packet = Packet(PacketId.LOADHOTKEYS);
			packet.writeString(result["hotkeys"]);
			packet.send(pid,RELIABLE);
		}
	}
	
	function createCodeDiscord(pid,code){
		local result = MySQL.Get("SELECT * FROM accounts WHERE id = '"+ Player[pid].Uid +"'");
		if(result){
			if(result["discorduserid"] == ""){
				MySQL.Set("UPDATE accounts SET discordcode = '"+code+"' WHERE id = '"+Player[pid].Uid+"'");
				print("Kod wygenerowany poprawnie: "+code);
			}
		}
	}
	
	function setSettingOption(pid,id){
		switch(id){
			case Option_Setting.PVP_MODE:
				if(playerController.isPlayerConnected(pid)){
					Player[pid].PvPMode = !Player[pid].PvPMode;
				
					this.updateSettingOption(pid,id,Player[pid].PvPMode)
				}
			break;
			case Option_Setting.PRIVATE_MESSAGE:
				if(playerController.isPlayerConnected(pid)){
					local tog = (pid in BlockList.MESSAGE.PRIVATE) ? false : true;
					
					
					if(tog){
						BlockList.Add(pid,"MESSAGE","PRIVATE")
					}else{
						if(BlockList.MESSAGE.PRIVATE[pid].by != null)
							return;
					
						BlockList.Remove(pid,"MESSAGE","PRIVATE")
					}
					
					this.updateSettingOption(pid,id,tog)
				}
			break;
		}
	}
	
	function updateSettingOption(pid,id,toggle){
		local packet = Packet(PacketId.OPTIONS_UPDATESTATE);
		packet.writeUInt8(id);
		packet.writeBool(toggle);
		packet.send(pid,RELIABLE);	
	}

	function onPacket(pid,packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.SETDEFAULTHOTKEYS:
				this.setDefaultHotkeys(pid);
			break;
			case PacketId.UPDATEHOTKEY:
				this.updateHotkeys(pid,packet.readString());
			break;
			case PacketId.GENCODEDISCORD:
				this.createCodeDiscord(pid,packet.readString());
			break;
			case PacketId.OPTIONS_SETSTATE:
				this.setSettingOption(pid,packet.readUInt8())
			break;			
		}
	}
}

addEventHandler("onPacket", OptionsPanel.onPacket.bindenv(OptionsPanel));