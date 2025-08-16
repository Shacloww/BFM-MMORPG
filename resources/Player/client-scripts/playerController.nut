/*

	Developed by Retrok 
	
*/
PlayerSpawnList <- {};
PlayerList <- {};

class playerController {

	function addPlayer(pid,_lvl){
		if(!(pid in PlayerList)){
			PlayerList[pid] <- {};
			PlayerList[pid].Nickname <- getPlayerName(pid);
			PlayerList[pid].Id <- pid;
			PlayerList[pid].Ping <- 0;
			
			local pos = getPlayerPosition(pid);
			if(!(isPlayerStreamed(pid))){
				pos = {x=-1000000000,y=-1000000000,z=-1000000000};
			}
			
			Head.Add({
				model = getPlayerInstance(pid),
				id = pid,
				name = getPlayerName(pid),
				lvl = _lvl,
				logo = "",
				suffix = "P",
				distance = 1100,
				position = {x = pos.x, y = pos.y, z = pos.z},
			});
		}
	}

	function removePlayer(pid){
		if(pid in PlayerList){
			delete PlayerList[pid];
			
			Head.Remove("P_"+pid);
		}
	}
	
	function isPlayerConnected(pid){
		if(typeof(pid) == "string"){
			foreach(player in PlayerList){
				if(getPlayerName(player.Id) == pid)
					return true;
			}
		}else if(typeof(pid) == "integer"){
			if(pid in PlayerList)
				return true;
		}
		
		return false;
	}
	
	function onPlayerChangePing(pid, ping){
		if(pid in PlayerList)
			PlayerList[pid].Ping = ping;
	}

	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.PLAYER_SENDJOIN:
				this.addPlayer(packet.readInt32(),packet.readInt16());
			break;
			case PacketId.PLAYER_SENDDISCONNECT:
				this.removePlayer(packet.readInt32());
			break;
			case PacketId.LEVEL_UPDATE:
				local level = packet.readInt32();
				local pid = packet.readInt32();
				Head.updateLevel("P_"+pid,level)
				
				groups.Update(pid,"level",level)
			break;
			case PacketId.HERB_UPDATE:
				local pid = packet.readInt32();		
				local herb = packet.readString();
				local tag = packet.readString();
				Head.updateHerb("P_"+pid,herb)
				Head.updateTag("P_"+pid,tag)
			break;
			case PacketId.REPUTATION_UPDATE:
				local pid = packet.readInt32();	
				local rep = packet.readBool();
				rep = (rep) ? "SCULL.TGA" : "";
				Head.updateIcon(2,"P_"+pid,rep)
			break;
			case PacketId.TOGGLE_FREECAM:
				enableFreeCam(freecamState() ? false : true)
			break;
		}
	}
	
	function getNearestSpawnPosition(){
		local selectedSpawn = 0;
		local nearestDist = null;
		local pos = getPlayerPosition(heroId);
		
		foreach(id,data in Config.SpawnList){
			local dist = getDistance2d(pos.x, pos.z, data.x.tofloat(), data.z.tofloat());
			if(nearestDist == null || dist < nearestDist){
				if(Player.Statistics[1] >= data.level){
					selectedSpawn = id
					nearestDist = dist;
				}
			}
		}
		
		return Config.SpawnList[selectedSpawn];
	}
	
	function changeLang(lang){
		//if(Player[pid].LogedIn){
			Player.Lang = lang;
		//}
	}

	
	
	function onKeyDown(key){
		if(key == KEY_LWIN){
			if(Player.LogedIn){
				local packet = Packet(PacketId.FREECAM_VALIDATE)
				packet.send(RELIABLE);
			}
		}
	}		
}
addEventHandler("onPacket", playerController.onPacket.bindenv(playerController));
addEventHandler("onPlayerChangePing", playerController.onPlayerChangePing.bindenv(playerController));
addEventHandler("onKeyDown", playerController.onKeyDown.bindenv(playerController));