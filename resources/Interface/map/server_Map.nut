/*
	Developed by Retrok 

*/
class Map {
	function Add(pid,x,z,r,g,b){
		if(playerController.isPlayerConnected(pid)){
			local result = MySQL.Get("SELECT * FROM blips WHERE owner = '"+ Player[pid].Uid +"' AND x = '"+x+"' AND z = '"+z+"'");
			if(result)
				return;
		
			local query = MySQL.Set("INSERT INTO blips (owner, x, z, color, world) VALUES ('"+ Player[pid].Uid +"', '"+ x +"', '"+ z +"', '"+ r +","+ g +","+ b +"', '"+getPlayerWorld(pid)+"')")
			if(query != false && typeof(query) == "integer"){	
				ShowPacket(pid,x,z,{r = r, g = g, b = b},query,WorldManager.get(getPlayerWorld(pid)).id);
			}
		}
	}
	
	function Remove(pid,uid){
		local result = MySQL.Get("SELECT * FROM blips WHERE id = '"+ uid +"'");
		if(result){
			MySQL.Set("DELETE FROM blips WHERE id = '"+uid+"'");	
		}
	}
	
	function ShowAll(pid){
		local result = MySQL.GetAll("SELECT * FROM blips WHERE owner = '"+ Player[pid].Uid +"'");
		if(result){
			foreach(i, val in result){
				local color = split(result[i]["color"], ",");
				ShowPacket(pid,result[i]["x"].tointeger(),result[i]["z"].tointeger(),{r = color[0].tointeger(), g = color[1].tointeger(), b = color[2].tointeger()},result[i]["id"].tointeger(), WorldManager.get(result[i]["world"]).id)
			}
		}
	}
	
	function ShowPacket(pid,x,z,color,uid,worldid){
		if(worldid == null)
			return;
	
		local packet = Packet(PacketId.MAP_SHOWBLIP);
		packet.writeFloat(x);
		packet.writeFloat(z);
		packet.writeInt16(color.r);
		packet.writeInt16(color.g);
		packet.writeInt16(color.b);
		packet.writeInt32(uid);
		packet.writeInt8(worldid);
		packet.send(pid,RELIABLE);
	}
	
	function getPlayersInGroup(pid){
		if(pid in Player){
			if(Player[pid].Group != -1){
				foreach(tid,data in Groups.getGroupList()[Player[pid].Group].players){
					if(tid != pid){
						local pos = getPlayerPosition(tid);		
						local packet = Packet(PacketId.MAP_UPDATEPLAYERINMAP)
						packet.writeInt16(tid)
						packet.writeFloat(pos.x);
						packet.writeFloat(pos.z);
						packet.send(pid,RELIABLE)
					
					}
				}
			}
		}
	}
}

addEventHandler("onPacket", function(pid,packet){
  local packetId = packet.readId()
    switch(packetId){
	   	case PacketId.MAP_ADDBLIP:
			Map.Add(pid,packet.readFloat(),packet.readFloat(),packet.readInt16(),packet.readInt16(),packet.readInt16());
		break;
		case PacketId.MAP_REMOVEBLIP:
			Map.Remove(pid,packet.readInt32());
		break;
		//
		case PacketId.MAP_GETALLGROUPPOSITONPLAYERS:
			Map.getPlayersInGroup(pid);
		break;
    }
})
