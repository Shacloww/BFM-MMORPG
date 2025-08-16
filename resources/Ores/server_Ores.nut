/*

	Developed by Retrok 
	
*/
local _Ores = {}

class Ores {
	function onInit(){
		Loop.Add({
			delay = 120, // minuta
			function_name = "Ores.CheckSpawn",
			args = "", //	"\"Siema eniu\""
		});		
	
		local result = MySQL.GetAll("SELECT * FROM ores WHERE health != '0'");
		if(result){
			foreach(i, val in result){
				local pos = split(result[i]["position"], ",");
				local rot = split(result[i]["rotation"], ",");
				local _id = Vob.Add({
					Visual = result[i]["model"],
					Static = true,
					Dynamic = true,
					Uid = result[i]["id"].tointeger(),
					Position = {x = pos[0].tointeger(), y = pos[1].tointeger() , z = pos[2].tointeger()},
					Rotation = {x = rot[0].tointeger(), y = rot[1].tointeger() , z = rot[2].tointeger()},
					World = result[i]["world"]
				});
				Ores.Add(result[i]["id"].tointeger(),_id, result[i]["name"]);
			}
		}	
	}
	
	function CheckSpawn(){
		local ore = MySQL.GetAll("SELECT * FROM ores WHERE health = '0'");
		if(ore){
			foreach(i, val in ore){
				if(time() - ore[i]["timedestroy"].tointeger()  >= configOres[ore[i]["name"]].cooldown){				
					local find = OresConfig.matchTier(configOres[ore[i]["name"]].tier)
					local length = find.len()-1;
					local random = Utils.randomNumber(0,length);
					find = find[random];
					local upDate = (find != null) ? ", name = '"+find.name+"', model = '"+find.model+"'" : "";
					local orename = (find != null) ? find.name : ore[i]["name"]; //index
					MySQL.Set("UPDATE ores SET health = '"+configOres[orename].maxhealth+"', timedestroy = '' "+upDate+" WHERE id = '"+ore[i]["id"]+"'");
					
					local pos = split(ore[i]["position"], ",");
					local rot = split(ore[i]["rotation"], ",");
					local _id = Vob.Add({
						Visual = (find != null) ? find.model : ore[i]["model"],
						Static = true,
						Dynamic = true,
						Uid = ore[i]["id"].tointeger(),
						Position = {x = pos[0].tointeger(), y = pos[1].tointeger() , z = pos[2].tointeger()},
						Rotation = {x = rot[0].tointeger(), y = rot[1].tointeger() , z = rot[2].tointeger()},
						World = ore[i]["world"]
					});
					Ores.Add(ore[i]["id"].tointeger(),_id, orename);					
				}
			}
		}
	}
	
	function GetOreHealth(pid,id){
		local result = MySQL.Get("SELECT * FROM ores WHERE id = '"+id+"'");
		if(result){
			if(id in _Ores){
				local ores = _Ores[id];
				this.updateOreHealth(pid,ores.vob,result["health"].tointeger());
			}else{
				//if(Player[pid].Rank != null)
					//sendMessageToPlayer(pid,255,0,0,"Wyst¹pi³ problem ze z³o¿em ID: "+id);
			}
		}
	}
	
	function Attack(pid,id,itemid){
		if(playerController.isPlayerConnected(pid)){
			if(!(id in _Ores))
				return;
				
			local ores = _Ores[id];
			
			local result = MySQL.Get("SELECT * FROM ores WHERE id = '"+id+"'");
			if(result){
				local it = Item.Get(getItemInstanceFromIndex(itemid));
				if(it == null)
					return;
					
				local dmg = ("dmg" in it) ? it.dmg : 10;
			
				local value = result["health"].tointeger() - dmg;
				if(value <= 0)
					value = 0;
				
				if(value == 0){
					local oreObject = Vob.Get(_Ores[id].vob);
					if(oreObject == null)
						return;	
						
					experienceController.Add(pid,("exp" in configOres[ores.index]) ? configOres[ores.index].exp : 0);

					Remove(id);
					foreach(drop in configOres[ores.index].drop){
						local chanceRandom = Utils.randomNumber(0,100);
						local dropChance = ("chance" in drop) ? drop.chance : 100;
						if(dropChance >= chanceRandom){					
							local random = Utils.randomNumber(drop.min,drop.max);
							playerLoot.Add(pid,{instance = drop.instance,value = random.tointeger(), position = {x = oreObject.position.x, y = oreObject.position.y, z = oreObject.position.z}, world = getPlayerWorld(pid),  takeowner = Player[pid].Uid_character, nameowner = getPlayerName(pid)})
						}
					}
				}
				
				if(value >= 0)
					MySQL.Set("UPDATE ores SET health = '"+value+"', timedestroy = '"+time()+"' WHERE id = '"+id+"'");
				
				if(Player[pid].Rank != null){
					if(Player[pid].HitLastOre != id){
						Player[pid].HitLastOre = id;
						sendMessageToPlayer(pid,176,176,176,"Identyfikator z³o¿a to: "+id,"I");
					}
				}
				
				this.updateOreHealth(-1,ores.vob,value)
			}
		}
	}
	
	function updateOreHealth(pid,id,value){
		local packet = Packet(PacketId.ORES_UPDATEHEALTH)
		packet.writeInt32(id);
		packet.writeInt32(value);
		if(pid == -1){
			packet.sendToAll(RELIABLE);
		}else{
			packet.send(pid,RELIABLE);
		}
	}
	
	function SyncOre(dat){
		local pid = "pid" in dat ? dat.pid : -1;
		local _uid = "uid" in dat ? dat.uid : -1;
		
		if(_uid == -1){
			foreach(id, data in _Ores){
				local packet = Packet(PacketId.ORES_SYNC);
				packet.writeInt32(data.uid);
				packet.writeInt32(data.vob);
				packet.writeString(data.index);
				if(pid != -1){
					packet.send(pid,RELIABLE);
				}else{
					packet.sendToAll(RELIABLE);
				}
			}
		}else{
			if(_uid in _Ores){
				local data = _Ores[_uid];
				local packet = Packet(PacketId.ORES_SYNC);
				packet.writeInt32(data.uid);
				packet.writeInt32(data.vob);
				packet.writeString(data.index);
				if(pid != -1){
					packet.send(pid,RELIABLE);
				}else{
					packet.sendToAll(RELIABLE);
				}
			}
		}
	}

	function Add(uid, vobid, _index){
		if(uid in _Ores)
			return;

		_Ores[uid] <- {
			uid = uid, 
			vob = vobid,
			index = _index
		};
		
		this.SyncOre({uid = uid})
	}
	
	function Remove(uid){
		if(!(uid in _Ores))
			return;
			
		local packet = Packet(PacketId.ORES_REMOVE);
		packet.writeInt32(_Ores[uid].vob);
		packet.sendToAll(RELIABLE);
			
		Vob.Remove(_Ores[uid].vob);
		delete _Ores[uid];
	}
	
	function onPacket(pid,packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.ORES_HIT:
				this.Attack(pid,packet.readInt32(),packet.readInt32());
			break;
			case PacketId.ORES_GETHEALTH:
				this.GetOreHealth(pid,packet.readInt32());
			break;
		}
	}
}
addEventHandler("onInit", Ores.onInit.bindenv(Ores));
addEventHandler("onPacket", Ores.onPacket.bindenv(Ores));