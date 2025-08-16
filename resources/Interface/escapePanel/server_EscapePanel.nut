class EscapePanel {
	function logoutToLobby(pid){
		if(Player[pid].LogedIn){
			local uid = Player[pid].Uid;
			local languague = Player[pid].Languague;
			playerController.savePlayer(pid);
			
			if(getPlayerWorld(pid) != "V11X.ZEN")
				WorldManager.changePlayerWorld(pid,"V11X.ZEN");
			
			playerController.logoutPlayer(pid);	
			
			local packet = Packet(PacketId.ESCAPEPANEL_LOGOUT_ACCEPT)
			packet.send(pid,RELIABLE);		
			
			Player[pid].LobbyIn = true;
			Player[pid].LogedIn = false;
			Player[pid].Uid = uid;
			Player[pid].Languague = languague;		
		}
	}
}

addEventHandler("onPacket", function(pid, packet){
  local packetId = packet.readId();
	switch(packetId){
		case PacketId.ESCAPEPANEL_LOGOUT:
			EscapePanel.logoutToLobby(pid);
		break;
	}
});