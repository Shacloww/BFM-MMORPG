 /*
 
	Dev by Retrok
 
 */
 
class playerLoot {

	function Add(pid,data){
		if(!"instance" in data)
			return;		
			
		local _value = "value" in data ? data.value : null;
		if(_value == null)
			return;
			
		local _position = "position" in data ? data.position : {x = 0,y = 0,z = 0};
		local _world = "world" in data ? data.world : "NEWWORLD//NEWWORLD.ZEN";
		local _takeowner = "takeowner" in data ? data.takeowner : -1;	
		local _nameowner = "nameowner" in data ? data.nameowner : "";	

		local takeownerPid = getCharacterIdFromUid(_takeowner)

		local it = Item.Get(data.instance);
		if(it != null){		
			local nameit = (Player[pid].Languague == "PL") ? it.name.pl : it.name.eng;
			
			if(takeownerPid != null && takeownerPid in Player)
				nameit = (Player[takeownerPid].Languague == "PL") ? it.name.pl : it.name.eng;
			
			if(takeownerPid != null && Inventory.getPlayerLimitInventory(takeownerPid, data.instance)){
				Inventory.addItem(takeownerPid,{Instance = Daedalus.index(data.instance),Amount = _value},_takeowner);
			}else{
				Ground.Add({
					Instance = data.instance,
					Value = _value.tointeger(),
					Position = {x = _position.x, y = _position.y, z = _position.z},
					Spawned = false,
					Uid = -1,
					World = _world,
					TakeOwner = _takeowner,
					NameOwner = _nameowner,
					Parameters = {},
				});	
			}
			if(takeownerPid != null && takeownerPid in Player)
				sendMessageToPlayer(takeownerPid, 197, 201, 183, "Zdoby³eœ przedmiot: "+nameit+" iloœæ: "+_value,"L");
		}
	}
}