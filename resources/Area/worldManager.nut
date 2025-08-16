/*
	Developed by Retrok 
*/

local WorldList = {};
class WorldManager {
	function Add(data){
		local _worldname = "world" in data ? data.world : null;
		local _worldid = "id" in data ? data.id : 0;
		if(_worldname == null || _worldid == 0)
			return;
			
		if(!(_worldname in WorldList) && !(_worldid in WorldList)){
			WorldList[_worldname] <- data;
			WorldList[_worldid] <- data;
			
			Console.Write({script = "World Manager", info = true,
				text = " + World name: "+_worldname+", id: "+_worldid
			});			
		}else{
			local _text = ""
			if(_worldid in WorldList) _text = "World id is exist!"+ _id
			if(_worldname in WorldList) _text = "World name is not exist!"+ _worldname;
			
			Console.Write({script = "World Manager",
				text = _text
			} /*info,save,location,text,script*/)
		}
	}
	
	function changePlayerWorld(pid,world){
		if(isExist(world)){
			setPlayerWorld(pid,world);
		} 
	}
	
	function isExist(world){
		if(world in WorldList){
			return true;	
		}
		return false;
	}
	
	function get(world){
		if(world in WorldList)
			return WorldList[world];
			
		return null;
	}
}

if(SERVER_SIDE){
	local _setPlayerVirtualWorld  = setPlayerVirtualWorld

	function setPlayerVirtualWorld(pid,vw)
	{
	  _setPlayerVirtualWorld(pid,vw);
	  
	  local packet = Packet(PacketId.SET_VIRTUALWORLD)
	  packet.writeInt32(vw);
	  packet.send(pid,RELIABLE)
	}
}

if(CLIENT_SIDE){
	addEventHandler("onPacket", function (packet){
		local packetId = packet.readId()
		switch(packetId){
			case PacketId.SET_VIRTUALWORLD:
				local vw = packet.readInt32();
				
				Player.VirtualWorld = vw;
				
				callEvent("onVirtualWorldChange",vw)
			break;
		}
	});
}