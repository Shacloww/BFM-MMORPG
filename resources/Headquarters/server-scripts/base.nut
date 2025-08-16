/*

	Developed by Retrok

*/

class headquarters{
	constructor(){}
	
	function onInit(){

	}
	
	function Add(owner,type, data = {}){
		local result = MySQL.Get("SELECT * FROM headquarters WHERE owner  = '"+ owner +"' AND type = '"+type+"'");
		if(!result){
			data = JSON.dump_ansi(data, 2)
		
			local query = MySQL.Set("INSERT INTO headquarters (owner, type, data) VALUES ('"+ owner +"', '"+ type +"', '"+ data +"')");
			if(query != false && typeof(query) == "integer"){	
				Console.debug("HeadQuarter was successfully created, owner is: "+owner);
			}
		}
	}
	
	function Teleport(pid,type){
		if(playerController.isPlayerConnected(pid)){
			local owner = "";
	
			if(type == "FACTION")
				owner = Player[pid].Faction
				
			if(owner == "" || owner == -1)
				return;
	
			local result = MySQL.Get("SELECT * FROM headquarters WHERE owner  = '"+ owner +"' AND type = '"+type+"'");
			if(result){
				local data = JSON.parse_ansi(result["data"])
				
				local result = MySQL.Get("SELECT * FROM teleportlist WHERE name  = '"+ data["tparea"] +"'");
				if(result){
					setPlayerVirtualWorld(pid,data["virtualWorld"])
				
					local pos = split(result["position"], ",");
					
					if(result["world"] != getPlayerWorld(pid))
						WorldManager.changePlayerWorld(pid,result["world"]);
					
					setPlayerPosition(pid,pos[0].tointeger(),pos[1].tointeger(),pos[2].tointeger());
					
					setPlayerAngle(pid,(3 in pos) ? pos[3].tointeger() : 0);
					
					sendMessageToPlayer(pid,146, 147, 148,"Witamy w siedzibie klanu: "+Factions[Player[pid].Faction].name,"L");
				}
			}
				
		}
	}
	
	function onPlayerCommand(pid, cmd, params){
		switch (cmd){
			case "hq": {headquarters.Teleport(pid, "FACTION"); break;}
		}	
	}
	function onPacket(pid, packet){
	  local packetId = packet.readId()
		switch(packetId){
			//case PacketId.RANKING_INSERTTEXT:
	
			//break;
		}
	}
}

addEventHandler("onPacket", headquarters.onPacket.bindenv(this));
addEventHandler("onPlayerCommand", headquarters.onPlayerCommand.bindenv(this));
addEventHandler("onInit", headquarters.onInit.bindenv(this)); 