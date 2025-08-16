/*
 
  Developed by: Retrok
  
  To niema wygl¹daæ to ma dzia³aæ :)
*/
local countList = [0,0,0]


local xml2 = XmlDocument();
local result2 = xml2.loadFile("database/ItemGrounds.xml");
if (result2.status != XmlParseStatus.OK) throw "Cannot load config.xml: " + result2.description;

function getLastMobId(){
	local creatures = MySQL.Get("SHOW TABLE STATUS LIKE 'creatures'");
	if(creatures){
		return creatures["Auto_increment"] - 1;
	}
}

function getLastHerbId(){
	local creatures = MySQL.Get("SHOW TABLE STATUS LIKE 'ground'");
	if(creatures){
		return creatures["Auto_increment"] - 1;
	}
}

function getLastOreId(){
	local ores = MySQL.Get("SHOW TABLE STATUS LIKE 'ores'");
	if(ores){
		return ores["Auto_increment"] - 1;
	}
}

addEventHandler("onPacket", function(pid,packet){
  local packetId = packet.readId()
    switch(packetId){
		case PacketId.ADMIN_SHOWDATA:
			scrollCreature(pid,packet.readInt32(),packet.readInt8());
		break;
		case PacketId.ADMIN_ADDCREATURE:
			addCreature(pid,packet.readFloat(),packet.readFloat(),packet.readFloat(),packet.readFloat(),packet.readString());
		break;
		case PacketId.ADMIN_ADDHERB:
			addHerb(pid,packet.readFloat(),packet.readFloat(),packet.readFloat(),packet.readString());
		break;
		case PacketId.ADMIN_ADDORE:
			addOre(pid,packet.readFloat(),packet.readFloat(),packet.readFloat(),packet.readFloat(),packet.readFloat(),packet.readFloat(),packet.readString());
		break;	
		case PacketId.ADMIN_GETHERBCOUNT:
			getHerbCount(pid,packet.readString());
		break;
		case PacketId.ADMIN_GETMOBCOUNT:
			getMobCount(pid,packet.readString());
		break;		
		case PacketId.SENDHEIGH:
			local id = packet.readInt32()
			local stri = packet.readString();
			
			Console.Write({script = "ACP", save = true, location = "ObjectHeight.txt",
				text = "	[\""+stri+"\"] = "+id+",",
			})			
		break;
		
		case PacketId.ACP_OPENF12:
			if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
				local packet = Packet(PacketId.ACP_OPENF12_ACCEPT)
				packet.send(pid,RELIABLE);
			}
		break;
	}
});

function getMobCount(pid,inst){
	local sum = 0;
	local result = MySQL.GetAll("SELECT * FROM creatures WHERE name = '"+inst+"'");
	if(result){
		sum = result.len();
	}
	

	local packet = Packet(PacketId.ADMIN_SENDMOBCOUNT)

	packet.writeInt32(sum);
	packet.send(pid,RELIABLE);

}

function getHerbCount(pid,inst){
	local sum = 0;
	local result = MySQL.GetAll("SELECT * FROM ground WHERE instance = '"+inst+"'");
	if(result){
		sum = result.len();
	}
	
	sum = sum.tointeger();
	
	local packet = Packet(PacketId.ADMIN_SENDHERBCOUNT)
	packet.writeString(inst);
	packet.writeInt32(sum);
	packet.send(pid,RELIABLE);
}

function addOre(pid,x,y,z,rx,ry,rz,index){
	local _Ore = OresConfig.Get(index);
	if(_Ore != null){
		local query = MySQL.Set("INSERT INTO ores (name,model,health,position,rotation,world) VALUES ('"+index+"','"+_Ore.model+"','"+_Ore.maxhealth+"','" + x + "," + y + "," + z + "', '" + rx + "," + ry + "," + rz + "','"+getPlayerWorld(pid)+"')")
		if(query != false && typeof(query) == "integer"){		
			sendMessageToPlayer(pid, 255, 250, 200, "Doda³eœ z³o¿e: "+index+", ID z³o¿a: "+query);
			
			local _id = Vob.Add({
				Visual = _Ore.model,
				Static = true,
				Dynamic = true,
				Uid = query,
				Position = {x = x, y = y , z = z},
				Rotation = {x = rx, y = ry, z = rz},
				World = getPlayerWorld(pid)
			});
			Ores.Add(query,_id, _Ore.index);
		}
		return;
	}
}

function addHerb(pid,x,y,z,index){
	local cooldown = 0;

	foreach (node in xml2.documentElement.children("Creature")){
		if(node.getChild("instance").childValue == index)
			cooldown = node.getChild("cooldown").childValue.tointeger()
	}
	//print("lel");
	local query = MySQL.Set("INSERT INTO ground (position,world,instance,respawntime,timetake) VALUES ('" + x + "," + y + "," + z + "','"+getPlayerWorld(pid)+"','"+index+"','"+cooldown+"','')")
	if(query != false && typeof(query) == "integer"){	
		sendMessageToPlayer(pid, 255, 250, 200, "Doda³eœ przedmiot na ziemi: "+index+", ID przedmiotu: "+getLastHerbId());
		
		Ground.Add({
			Instance = index,
			Value = 1,
			Position = {x = x, y = y, z = z},
			Spawned = true,
			Uid = query,
			World = getPlayerWorld(pid)
		});	
	
	}
}

function addCreature(pid,x,y,z,angle,index){
	local creature_data = AI.Data.Get(index)
	
	if(creature_data == null)
		return;
		
	local health = creature_data.health;	

	local query = MySQL.Set("INSERT INTO creatures (name,position,world,health,respawntime,recoveryhealth) VALUES ('"+index+"','" + x + "," + y + "," + z + "," + angle + "','"+getPlayerWorld(pid)+"','"+health+"','','')")
	if(query != false && typeof(query) == "integer"){	
		sendMessageToPlayer(pid, 255, 250, 200, "Doda³eœ stworzenie: "+index+", ID stworzenia: "+query);
		
		local visual = null;
		local ids = AI.Npc.Create({
			Uid = query,
			Index = index,
			DatabaseUid = query, 
			Health = health,
			Mana = 0,
			Position = {x = x, y = y, z = z, angle = angle},
			World = getPlayerWorld(pid),
			Visual = (visual != null) ? {bodyModel = null, bodyTxt = null, headModel = null, headTxt = null} : null,	
			Reload = false,
		});	

	}
}

function scrollCreature(pid,ids,mode){
	local counter = 0;
	if(mode == 0){
		counter = 0;
		foreach (id , node in AI.Data.GetAll()){
			if(ids == node.CountId){
				if("name" in node){
					local name = {pl = node.name.polish, eng = node.name.english}; // Nazwa stworzenia
				
					local packet = Packet(PacketId.ADMIN_SHOWCREATURE);
					packet.writeString(node.instance);
					packet.writeString(node.index);
					packet.writeString(name.pl);
					packet.send(pid,RELIABLE);
					return;
				}else{
					continue;
				}
			}
			counter++;
		}
	}else if(mode == 1){
		foreach (id , node in xml2.documentElement.children("item")){
			if(ids == id){
				local model = !node.getChild("model").empty ? node.getChild("model").childValue : "itpl_weed.3DS";
				if(model == "")
					model = "itpl_weed.3DS";
			
				local packet = Packet(PacketId.ADMIN_SHOWCREATURE);
				packet.writeString(model);
				packet.writeString(node.getChild("cooldown").childValue);
				packet.writeString(node.getChild("instance").childValue);
				packet.send(pid,RELIABLE);
				return;
			}
		}	
	}else if(mode == 2){
		counter = 0;
		foreach(data in configOres){
			if(ids == counter){
				local packet = Packet(PacketId.ADMIN_SHOWCREATURE);
				packet.writeString(data.model);
				packet.writeString(data.cooldown);
				packet.writeString(data.index);
				packet.send(pid,RELIABLE);
				return;
			}
			counter++;
		}	
	}
}

addEventHandler("onPlayerCommand", function(pid, cmd, params){
	switch (cmd){
		//Admin command
	//	case "remove": {Cmd_RemoveCreature(pid, params); break;}
		case "removeground": {Cmd_RemoveHerb(pid, params); break;}
		case "removeore": {Cmd_RemoveOre(pid, params); break;}
	}
});

function Cmd_RemoveCreature(pid, params){
	if(Player[pid].LogedIn){
		if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
		local args = sscanf("d", params);
			if(args){
				local id = args[0];
				local result = MySQL.Get("SELECT * FROM creatures WHERE id = '"+id+"'");
				if(result){
					local arg_1 = result["name"];
					local arg_2 = result["health"];
					local arg_3 = result["mana"];
					local arg_4 = result["position"];
					local arg_5 = result["world"];
					
					Console.Write({script = "Creature Add", info = true, location = "Logs/remove_Creature.txt", save = true,
						text = "Removed: "+id+" name: "+arg_1+" health: "+arg_2+" mana: "+arg_3+" position: "+arg_4+" world: "+arg_5,
					});						
				
					MySQL.Set("DELETE FROM creatures WHERE id = '"+id+"'")
					if(id in AI.UidList)
						AI.Npc.Destroy(AI.UidList[id]);
					sendMessageToPlayer(pid, 50, 255, 0, "Stworzenia:  Usuniêto stworzenie o ID: "+id);
					
				}else{
					sendMessageToPlayer(pid, 255, 0, 0, "Stworzenia:  B³êdne ID stworzenia");
				}
			}else{
				sendMessageToPlayer(pid, 255, 0, 0, "Stworzenia:  /remove <ID stworzenia>");
			}
		}
	}
}

function Cmd_RemoveHerb(pid, params){
	if(Player[pid].LogedIn){
		if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
		local args = sscanf("d", params);
			if(args){
				local id = args[0];
				local result = MySQL.Get("SELECT * FROM ground WHERE id = '"+id+"'");
				if(result){
					MySQL.Set("DELETE FROM ground WHERE id = '"+id+"'")
					Ground.Remove(id);
					sendMessageToPlayer(pid, 50, 255, 0, "ItemGround: Usuniêto przedmiot o ID: "+id);
				}else{
					sendMessageToPlayer(pid, 255, 0, 0, "ItemGround: B³êdne ID przedmiotu");
				}
			}else{
				sendMessageToPlayer(pid, 255, 0, 0, "ItemGround: /removeherb <ID pzedmiotu>");
			}
		}
	}
}

function Cmd_RemoveOre(pid, params){
	if(Player[pid].LogedIn){
		if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
		local args = sscanf("d", params);
			if(args){
				local id = args[0];
				local result = MySQL.Get("SELECT * FROM ores WHERE id = '"+id+"'");
				if(result){
					MySQL.Set("DELETE FROM ores WHERE id = '"+id+"'")
					Ores.Remove(id)
					sendMessageToPlayer(pid, 50, 255, 0, "Oreore:  Usuniêto z³o¿e o ID: "+id);
				}else{
					sendMessageToPlayer(pid, 255, 0, 0, "Oreore:  B³êdne ID z³o¿a");
				}
			}else{
				sendMessageToPlayer(pid, 255, 0, 0, "Oreore:  /removeore <ID z³o¿a>");
			}
		}
	}
}

addEventHandler("onPlayerJoin", function(pid){
	local packet = Packet(PacketId.ADMIN_UPDATECOUNT);
	packet.writeInt32(countList[0]);
	packet.writeInt32(countList[1]);
	packet.writeInt32(countList[2]);
	packet.send(pid,RELIABLE);
});

addEventHandler("onInit", function(){
countList[0] = AI.Data.GetAll().len();

foreach (id , node in xml2.documentElement.children("item"))
	countList[1] = id;
	
countList[2] = configOres.len();
});
