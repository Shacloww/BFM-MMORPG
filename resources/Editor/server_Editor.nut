local changes = {};

allowedfiles <- {
	["Main_Npc.nut"] = "database/Npc/",
	["Main_Items.nut"] = "database/Items/",
}

class Editor {
	function sendLineToSerwer(pid,path){
		Player[pid].EditorData = {};
		Player[pid].EditorPath = path;
		Player[pid].EditorPassed = false;
		local myFile = file(path, "r+");
		if(fileExists(path)){	
			for(local i = 0; i < 500000; i++){
				local linia = myFile.read("L");
				
				if(linia == null)
					return;			
			
				local packet = Packet(PacketId.SENDTEXT)
				packet.writeString(linia);
				packet.writeInt32(i);
				packet.send(pid,RELIABLE);		
				Player[pid].EditorData[i] <- {id = i, line = linia, modify = false};
			}
		}
		Player[pid].EditorPassed = true;
		myFile.close();
	}
	
	function checkSomebodyUseEditorWithThisPath(path){
		foreach(_id,_data in Player){
			if(Player[_id].EditorPath == path){
				return _id;
			}
		}
		return false;
	}
	
	function saveFile(pid,string,lin){
		Player[pid].EditorData[lin].line = string;
		Player[pid].EditorData[lin].modify = true;
		local myfile = file(Player[pid].EditorPath, "w+");
		if(fileExists(Player[pid].EditorPath)){		
			foreach(_id,_data in Player[pid].EditorData){
				local string = _data.line;
			
				myfile.write(string);
				
				local packet = Packet(PacketId.CHANGELINEAFTERSAVE);
				packet.writeString(string);
				packet.writeInt32(_data.id);
				packet.send(pid,RELIABLE);
			}
			myfile.close();
		}
	}
	
	function fileExists(path){
		try 
		{
			file(path, "r+");
			return true
		}
		catch(exception) 
		{
			return false
		}
	}	
	
	function onPacket(pid,packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.HIDEEDITOR:
				Player[pid].EditorData.clear();
				Player[pid].EditorPath = null;
			break;
			case PacketId.SENDRENAME:
				this.saveFile(pid,packet.readString(),packet.readInt32());
			break;
			case PacketId.UPDATEINSERVER:
				local indexes = [];
				local id = packet.readInt32();
				local inst = packet.readString();
				local index = packet.readString();
				local value = packet.readString();
				//check
				indexes.append(index);
				for (local i=id; i>=(id-50); i--){
					if((Player[pid].EditorData[i].line).find("},") == null && (Player[pid].EditorData[i].line).find("Item.Add({") == null){
						if((Player[pid].EditorData[i].line).find("= {") != null){
							indexes.append(strip(split(Player[pid].EditorData[i].line, "=")[0]));
						}
					}else{
						i = id-50;
					}
				}
				
				local type = 2;
				try {
					value = value.tointeger();
					type = 1;
				}catch (err) {
					local cs = split(value, "\"");
					value = cs[1];
					type = 2;
				}	
				
				//Sort!!
				local sort = [];
				local indx = "";
				for (local i=(indexes.len()-1); i>=0; i--){
					sort.append(indexes[i]);
					indx += indexes[i]+",";
				}
				//sumind
				if(indx.len() != 0){
					indx = indx.slice(0, indx.len()-1);
				}else{
					return;
				}

				Item.Set(inst,value,sort);
				
				
				if(!(inst in changes))
					changes[inst] <- {}
				if(!(indx in changes[inst])){
					changes[inst][indx] <- value;
				}else{
					changes[inst][indx] = value;
				}

				local packet = Packet(PacketId.UPDATEALLCFG)
				packet.writeInt8(type);
				packet.writeString(inst)
				packet.writeString(indx);
				if(type == 1){
					packet.writeInt32(value)
				}else{
					packet.writeString(value);
				}
				packet.sendToAll(RELIABLE);	
			break;
			case PacketId.UPDATEXML:
				//Creatures.refreshAllCreatures();
			break;
		}
	}
	
	function onPlayerJoin(pid){
		foreach(_instance,_data in changes){
			foreach(id,data in changes[_instance]){
				local value = data;
				local type = 2;
				try {
					value = value.tointeger();
					type = 1;
				}catch (err) {
					local cs = split(value, "\"");
					value = cs[1];
					type = 2;
				}

				local packet = Packet(PacketId.UPDATEALLCFG)
				packet.writeInt8(type);
				packet.writeString(_instance)
				packet.writeString(id);
				if(type == 1){
					packet.writeInt32(value)
				}else{
					packet.writeString(value);
				}
				packet.send(pid,RELIABLE);					
			}
		}
	}
}
addEventHandler("onPacket", Editor.onPacket.bindenv(Editor));
//addEventHandler("onPlayerJoin", Editor.onPlayerJoin.bindenv(Editor));
