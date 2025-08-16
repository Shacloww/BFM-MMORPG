class LoginPanel
{
	function loginAccount(pid, name, password){
		if(Player[pid].LobbyIn || playerController.isPlayerConnected(pid)) 
			return;
		local result = MySQL.Get("SELECT * FROM accounts WHERE name = '"+ name +"'");
		if(result){
			local penalty = MySQL.Get("SELECT * FROM penaltylist WHERE identifi = '"+ getPlayerSerial(pid) +"' AND penaltytype = 'BAN'");
			if(penalty){
				local packet = Packet(PacketId.LOGINPANEL_ERROR);
				packet.writeString("Jesteœ zbanowany!");
				packet.send(pid,RELIABLE);
				return;
			}	
		
			if(result["password"] == sha256(password)){
				if(!playerController.isPlayerLogedIn(result["id"].tointeger())){		
					Player[pid].Uid = result["id"];
					Player[pid].LobbyIn = true;
					local packet = Packet(PacketId.LOGINPANEL_RUNLOBBY);
					packet.writeInt32(result["gold"].tointeger());
					packet.send(pid,RELIABLE);
					OptionsPanel.loadHotkeys(pid);
					local characters = MySQL.GetAll("SELECT * FROM characters WHERE auth_id = '"+ result["id"] +"'");
					if(characters){
						foreach(i, val in characters){
							local packet = Packet(PacketId.LOBBY_FILLCHARACTERS);
							packet.writeInt8(characters[i]["slot"].tointeger());
							packet.send(pid,RELIABLE);
						}
					}
				}else{
					local packet = Packet(PacketId.LOGINPANEL_ERROR);
					packet.writeString("Te konto jest ju¿ w grze!");
					packet.send(pid,RELIABLE);				
				}
			}else{
				local packet = Packet(PacketId.LOGINPANEL_ERROR);
				packet.writeString("Podane has³o jest nieprawid³owe!");
				packet.send(pid,RELIABLE);
			}
		}else{
			local packet = Packet(PacketId.LOGINPANEL_ERROR);
			packet.writeString("Takie konto nie istnieje");
			packet.send(pid,RELIABLE);	
		}
	}
	
	function registerAccount(pid, name, password){
		if(Player[pid].LobbyIn || playerController.isPlayerConnected(pid)) 
		return;	
		
		local penalty = MySQL.Get("SELECT * FROM penaltylist WHERE identifi = '"+ getPlayerSerial(pid) +"' AND penaltytype = 'BAN'");
		if(penalty){
			local packet = Packet(PacketId.LOGINPANEL_ERROR);
			packet.writeString("Jesteœ zbanowany!");
			packet.send(pid,RELIABLE);
			return;
		}		
		
		local countAccount = MySQL.GetAll("SELECT * FROM accounts WHERE serial = '"+ getPlayerSerial(pid) +"'");
		if("len" in countAccount && countAccount.len() > 3){
			local packet = Packet(PacketId.LOGINPANEL_ERROR);
			packet.writeString("Przekroczy³eœ maxymaln¹ iloœæ kont!");
			packet.send(pid,RELIABLE);
			return;
		}
		
		local result = MySQL.Get("SELECT * FROM accounts WHERE name = '"+ name +"'");
		if(!(result)){
			local query = MySQL.Set("INSERT INTO accounts (name, password, serial, discorduserid) VALUES ('"+ name +"', '"+ sha256(password) +"', '"+ getPlayerSerial(pid) +"','')");
			if(query != false && typeof(query) == "integer"){
				Player[pid].LobbyIn = true;
				local result2 = MySQL.Get("SELECT * FROM accounts WHERE id = '"+ query +"'");
				Player[pid].Uid = result2["id"];
				
				local packet = Packet(PacketId.LOGINPANEL_RUNLOBBY);
				packet.writeInt32(result2["gold"].tointeger());
				packet.send(pid,RELIABLE);
				
				local characters = MySQL.GetAll("SELECT * FROM characters WHERE auth_id = '"+ result2["id"] +"'");
				if(characters){
					foreach(i, val in characters){
						local packet = Packet(PacketId.LOBBY_FILLCHARACTERS);
						packet.writeInt8(characters[i]["slot"].tointeger());
						packet.send(pid,RELIABLE);
					}
				}		
				LobbyPanel.sendMessageToLobbyPanel(pid,"Konto stworzone pomyœlnie!",false);
			}
		}else{
			local packet = Packet(PacketId.LOGINPANEL_ERROR);
			packet.writeString("Takie konto ju¿ istnieje!");
			packet.send(pid,RELIABLE);
		}
	}
}

addEventHandler("onPacket", function(pid, packet){
  local packetId = packet.readId();
	switch(packetId){
		case PacketId.LOGINPANEL_LOGININ:
			LoginPanel.loginAccount(pid,packet.readString(),packet.readString());
		break;
		case PacketId.LOGINPANEL_REGISTER:
			LoginPanel.registerAccount(pid,packet.readString(),packet.readString());
		break;
	}
});