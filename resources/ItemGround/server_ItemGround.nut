/*

	Developed by Retrok

*/
local xml = XmlDocument();
local result = xml.loadFile("database/ItemGrounds.xml");
if (result.status != XmlParseStatus.OK) throw "Cannot load ItemGrounds.xml: " + result.description;

local ItemInGround = {};
local ItemTier = {list = {}, GetTier = {}};

class Ground {

	function onInit(){
		Loop.Add({
			delay = 120, // minuta
			function_name = "Ground.CheckSpawn",
			args = "", //	"\"Siema eniu\""
		});		
	
		local item = MySQL.GetAll("SELECT * FROM ground WHERE timetake = ''");
		if(item){
			foreach(i, val in item){
				local position = split(item[i]["position"], ",");			
				Add({
					Instance = item[i]["instance"].tostring(),
					Value = item[i]["value"].tointeger(),
					Position = {x = position[0].tointeger(), y = position[1].tointeger(), z = position[2].tointeger()},
					Spawned = true,
					Uid = item[i]["id"].tointeger(),
					World = item[i]["world"],
					Native = item[i]["native"].tointeger()
				});
			}
		}
		
		foreach (node in xml.documentElement.children("item")){
			local tier = node.getChild("tier").childValue.tointeger()
		
			if(!(tier in ItemTier.list)){
				ItemTier.list[tier] <- [];
			}
			
			ItemTier.GetTier[node.getChild("instance").childValue] <- tier;
				
			ItemTier.list[tier].append({instance = node.getChild("instance").childValue, cooldown = node.getChild("cooldown").childValue.tointeger()})
		}
	}

	function Add(item){
		if(GetSpawn(item.Uid)){
			if(!"Instance" in item)
				return;
		
			local _instance = item.Instance
			local _value = "Value" in item ? item.Value : 1;
			local _uid = "Uid" in item ? item.Uid : -1;
			local _position = "Position" in item ? item.Position : {x = 0,y = 0,z = 0};
			local _world = "World" in item ? item.World : "NEWWORLD//NEWWORLD.ZEN";
			local _spawned = "Spawned" in item ? item.Spawned : true;
			local _parameters = "Parameters" in item ? item.Parameters : {};
			local _takeowner = "TakeOwner" in item ? item.TakeOwner : -1;
			local _nameowner = "NameOwner" in item ? item.NameOwner : "";
			local _time = "Time" in item ? item.Time : -1;
			local _native = "Native" in item ? item.Native : -1;
			
			local _cd = {cdStatic = false, cdDynamic = false, physicsEnabled = false, cdFloor = true, nameOwner = _nameowner}

			local item_id = Ground.getFreeId();
			if(WorldManager.get(_world) != null){
				ItemInGround[item_id] <- {item = item_id, instance = _instance, value = _value, cooldowntime = _time, time = time(), spawned = _spawned, uid = _uid, parameters = _parameters, takeowner = _takeowner, nameowner = _nameowner, position = _position, world = _world, cd = _cd, native = _native}	
			
				Ground.SendGround(item_id,Daedalus.index(_instance.toupper()),_position,WorldManager.get(_world).id, _cd)
			}
		}
	}
	
	function AddUnsynchronized(x,y,z,index,value,world,native){
		local query = MySQL.Set("INSERT INTO ground (position,instance,value,respawntime,timetake,world,native) VALUES ('" + x + "," + y + "," + z + "','"+index+"','"+value+"','1','','"+world+"','"+native+"')")
		if(query != false && typeof(query) == "integer"){	
			Ground.Add({
				Instance = index,
				Value = value,
				Position = {x = x, y = y, z = z},
				Spawned = true,
				Uid = query,
				World = world,
				Native = native
			});	
		
		}	
	}
	
	function getFreeId(){
		local i = 1

		while (i in ItemInGround)
			++i

		return i
	}	
	
	function SendGround(itemid,uid,position,world,cd,pid = -1){
		local packet = Packet(PacketId.ADD_ITEMGROUND);
		packet.writeInt32(itemid);
		packet.writeInt32(uid);
		packet.writeFloat(position.x);
		packet.writeFloat(position.y);
		packet.writeFloat(position.z);
		packet.writeInt8(world);
		packet.writeBool(cd.cdStatic)
		packet.writeBool(cd.cdDynamic)
		packet.writeBool(cd.physicsEnabled)
		packet.writeBool(cd.cdFloor)
		packet.writeString(cd.nameOwner);
		
		if(ItemInGround[itemid].native != -1){
			if(getCharacterIdFromUid(ItemInGround[itemid].native) != null){
				if(ItemInGround[itemid].native == -2){
					if(pid = -1){
						packet.sendToAll(RELIABLE);
					}else{
						packet.send(pid,RELIABLE);
					}
				}else{
					packet.send(getCharacterIdFromUid(ItemInGround[itemid].native),RELIABLE);
				}
			}
			return;
		}
		
		
		if(pid == -1){
			packet.sendToAll(RELIABLE);
		}else{
			packet.send(pid,RELIABLE);
		}
	}
	
	function Remove(uid){
		if(uid in ItemInGround){
			delete ItemInGround[uid];
				
			local packet = Packet(PacketId.REMOVE_ITEMGROUND)
			packet.writeInt32(uid)
			packet.sendToAll(RELIABLE);
		}	
	}
	
	function removeIG(id){
		local packet = Packet(PacketId.REMOVE_ITEMGROUND)
		packet.writeInt32(id)
		packet.sendToAll(RELIABLE);	
	}
	
	function GetItem()
		return ItemInGround;
		
	function GetSpawn(uid){
		foreach (item in ItemInGround){
			if(item.uid == uid && uid != -1){
				return false;
			}
		}
		return true;
	}
	
	function CheckSpawn(){
		foreach (val in ItemInGround){
			if(val.spawned == false){
				if(time() - val.time >= 600){
					this.Remove(val.item)
				}
			}
			if(val.takeowner != -1){
				local cooldown = (val.cooldowntime != -1) ? val.cooldowntime : 30;
				if(time() - val.time >= cooldown){
					val.takeowner = -1;
					//Update all takeowner
					local packet = Packet(PacketId.UPDATE_ITEMGROUND);
					packet.writeInt32(val.item)
					packet.sendToAll(RELIABLE);
				}
			}
		}
		local item = MySQL.GetAll("SELECT * FROM ground WHERE timetake <> '' AND "+time()+" - timetake >= respawntime");
		if(item){
			foreach(i, val in item){
				local position = split(item[i]["position"], ",");
				MySQL.Set("UPDATE ground SET timetake = '' WHERE id = '"+item[i]["id"]+"'");
				Add({
					Instance = item[i]["instance"].tostring(),
					Value = item[i]["value"].tointeger(),
					Position = {x = position[0].tointeger(), y = position[1].tointeger(), z = position[2].tointeger()},
					Spawned = true,
					Uid = item[i]["id"].tointeger(),
					World = item[i]["world"]
				});
			}
		}

	}
	
	function onPlayerEnterWorld(pid,world){
		if(playerController.isPlayerConnected(pid)){
			loadItemGrounds(pid);
		}
	}
	
	function onPlayerJoin(pid){
		//loadItemGrounds(pid);
	}
	
	function loadItemGrounds(pid){
		foreach (val in ItemInGround){
			this.SendGround(val.item,Daedalus.index(val.instance.toupper()),val.position,WorldManager.get(val.world).id,{cdStatic = val.cd.cdStatic, cdDynamic = val.cd.cdDynamic, physicsEnabled = val.cd.physicsEnabled, cdFloor = val.cd.cdFloor,  nameOwner = val.cd.nameOwner},pid)
		}	
	}
	
	function onPlayerTakeItem(pid,ig){
		cancelEvent();
	}
	
	function playerTakeItem(pid,item_id){
		if(isPlayerDead(pid) == false){
			if(item_id in ItemInGround){
				local _item = ItemInGround[item_id];
				if(Inventory.getPlayerLimitInventory(pid,_item.instance)){
					local pos = getPlayerPosition(pid)
					local herb = _item.position;
					local distance = getDistance2d(pos.x, pos.z, herb.x, herb.z)
					//print(distance);
					if(distance <= 200){
						if(_item.takeowner != -1){
							if(_item.takeowner != Player[pid].Uid_character){
								//print("takeowner");
								return;
							}
						}
						if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
							sendMessageToPlayer(pid, 252, 186, 3, "Uid przedmiotu na ziemi: "+_item.uid);
						}
						//
						if(_item.spawned == true){
							if(Inventory.checkStackItem(_item.instance) == false){
								if("owner" in _item.parameters){
									_item.parameters.owner = "1,"+getPlayerName(pid); 
								}else{
									_item.parameters.owner <- "1,"+getPlayerName(pid); 
								}
							}
						}
						local newit = true;
						if(_item.spawned != true)
							newit = false;
						
						
						Inventory.addItem(pid,{Instance = Daedalus.index(_item.instance),Amount = _item.value, Parameters = _item.parameters},Player[pid].Uid_character, newit);
						if(_item.spawned == true){
							if(_item.native != -1){
								MySQL.Set("DELETE FROM ground WHERE id = '"+_item.uid+"'")
							}else{
						
								if(_item.instance in ItemTier.GetTier){
									local tier = ItemTier.GetTier[_item.instance]
									local length = ItemTier.list[tier].len()-1;
									local random = Utils.randomNumber(0,length);
									MySQL.Set("UPDATE ground SET instance = '"+ItemTier.list[tier][random].instance+"', timetake = '"+time()+"', respawntime = '"+ItemTier.list[tier][random].cooldown+"' WHERE id = '"+_item.uid+"'");
								}else{
									MySQL.Set("UPDATE ground SET timetake = '"+time()+"' WHERE id = '"+_item.uid+"'");							
								}
							}
						}
						this.Remove(item_id);
					}
				}
			}
		}
	}
	
	function onPlayerDropItem(pid,ig){
		cancelEvent();
	}
	
	function onPlayerCommand(pid, cmd, params){
		switch (cmd){
			case "unsyncitem": {Cmd_AddUnsyncItem(pid, params); break;}
		}	
	}	
	
	function Cmd_AddUnsyncItem(pid,params){
		if(playerController.isPlayerConnected(pid)){
			if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
				local args = sscanf("sd", params);
				if(args){
					local instance = args[0];
					local value = args[1];
					local pos = getPlayerPosition(pid);
					this.AddUnsynchronized(pos.x,pos.y,pos.z,instance,value,getPlayerWorld(pid),Player[pid].Uid_character)
					sendMessageToPlayer(pid, 255, 255, 0, "ItemGround: Dodano niesynchroniczny item z ziemi "+instance+" iloœæ "+value+" dla uid : "+Player[pid].Uid_character);
				}else{
					sendMessageToPlayer(pid, 255, 0, 0, "ItemGround: /unsyncitem <instancja itemu> <iloœæ>");
				}
			}
		}
	}	
	
	function onPacket(pid,packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.TAKEITEM_ITEMGROUND:
				this.playerTakeItem(pid,packet.readInt32());
			break;
		}
	}
	
}
addEventHandler("onInit", Ground.onInit.bindenv(Ground));
addEventHandler("onPacket", Ground.onPacket.bindenv(Ground));
addEventHandler("onPlayerTakeItem", Ground.onPlayerTakeItem.bindenv(Ground));
addEventHandler("onPlayerJoin", Ground.onPlayerJoin.bindenv(Ground));
addEventHandler("onPlayerDropItem", Ground.onPlayerDropItem.bindenv(Ground));
addEventHandler("onPlayerEnterWorld", Ground.onPlayerEnterWorld.bindenv(Ground));
addEventHandler("onPlayerCommand", Ground.onPlayerCommand.bindenv(Ground));
