/*

	Developed by Retrok

*/
local ItemGround_List = {};
local ItemGround_Cell = cell(500);
local focusGroundTick = getTickCount();
local takeItemTick = getTickCount();
local focusCloserItemId = -1;
local focusGreaterItemId = -1;

class ItemGround {
	function onItemGroundCreate(itemground){
		print("test");
		print(itemground.item)
	}

	function Spawn(groundId,itemId,position,world,cd = {}){
		if(getItemInstanceFromIndex(itemId) == null)
			return;
		
		
		local visualik = Daedalus.instance(getItemInstanceFromIndex(itemId)).visual

			
		local result = Vob(visualik);
		world = WorldManager.get(world).world
		if(world == getWorld())
			result.addToWorld();
			
		result.setPosition(position.x, position.y, position.z);
		if("cdStatic" in cd)
			result.cdStatic = cd.cdStatic;
		if("cdDynamic" in cd)	
			result.cdDynamic = cd.cdDynamic;
		
		if("physicsEnabled" in cd)
			result.physicsEnabled = cd.physicsEnabled;
			
		local nameowner = ("nameOwner" in cd) ? cd.nameOwner : "";

		if(!(groundId in ItemGround_List)){
			if("cdFloor" in cd)
				result.floor();
			
		
			position = result.getPosition();
		
			ItemGround_Cell.addToCellByPos(position.x, position.z, groundId, groundId);
			ItemGround_List[groundId] <- {ig = result, world = world, nameowner = nameowner, position = position};
			
			local it = Item.Get(getItemInstanceFromIndex(itemId));
			local _name = (it != null) ? (Player.Lang == "PL") ? it.name.pl : it.name.eng : "Brak"
			Head.Add({
				model = visualik,
				id = groundId,
				name = _name,
				suffix = "H",
				distance = 400,
				position = {x = position.x, y = position.y+125, z = position.z},
			});

			if(nameowner != "")
				Head.updateKeyList("H_"+groundId,["Nale¿y do","("+nameowner+")"])
		}
	}
	
	function onWorldChange(world){
		foreach(id, item in ItemGround_List){
			Head.Remove("H_"+id)
		}
	
		ItemGround_List = {};
		ItemGround_Cell = cell(500);
		focusCloserItemId = -1;
		focusGreaterItemId = -1;
	}
	
	function Refresh(){
		foreach(id, ground in ItemGround_List){
			ItemGround_Cell.removeFromCell(ItemGround_Cell.getIndexByPos(ground.position.x, ground.position.z), id);
			ground.ig.removeFromWorld();		
		}
		
		ItemGround_List = {};
		ItemGround_Cell = cell(500);
		focusCloserItemId = -1;
		focusGreaterItemId = -1;
	}
	
	function Destroy(groundId){
		local ground = this.Get(groundId);
		if(ground == null)
			return;
			
		Head.showAvilableKeys("H_"+groundId,false)
		Head.Remove("H_"+groundId);	
			
		ItemGround_Cell.removeFromCell(ItemGround_Cell.getIndexByPos(ground.position.x, ground.position.z), groundId);
		ItemGround_List[groundId].ig.removeFromWorld();
		
		delete ItemGround_List[groundId];
		
		if(groundId == focusCloserItemId){
			focusCloserItemId = -1;
			focusGreaterItemId = -1;
		}
	}
	
	function SetFloor(groundId){
		local ground = this.Get(groundId);
		if(ground == null)
			return;
			
		ItemGround_List[groundId].ig.floor();
	}
	
	function Get(groundId){
		if(groundId in ItemGround_List)
			return ItemGround_List[groundId];
			
		return null;
	}
	
	function onRender(){
		if(time() > focusGroundTick){
		local pos = getPlayerPosition(heroId);
			foreach(uid, name in ItemGround_Cell.getAdjacentCells(pos.x, pos.z, 5)){	
				local ground = this.Get(uid);
				if(ground == null)
					continue;
				
				local posItem = ground.ig.getPosition();
				local range1 = 150;
				local range2 = 750;
				local roller = 200;

				
				local distance = getDistance2d(pos.x, pos.z, posItem.x, posItem.z);
				if(distance <= range2 && abs(pos.y-posItem.y) < roller){
					local angle = floor(getVectorAngle(pos.x, pos.z, posItem.x, posItem.z) - getPlayerAngle(heroId));

					if(distance <= range1){
						if(angle >= -15 && angle <= 15){
							if(focusCloserItemId != uid){
								focusCloserItemId = uid
							}
							return;
						}
					}else if(distance <= range2){
						if(angle >= -30 && angle <= 30){
							if(focusGreaterItemId != uid){		
								focusGreaterItemId = uid;
							}
							return;
						}
					}
				}

				focusCloserItemId = -1
				focusGreaterItemId = -1
			}
			focusGroundTick = getTickCount() + 100;
		}
	}
	
	function getCloserFocus(){
		return focusCloserItemId;
	}
	
	function getGreaterFocus(){
		return focusGreaterItemId;
	}
	
	function takeItem(groundId){
		if(getTickCount() < takeItemTick)
			return;
		
		if(getPlayerWeaponMode(heroId) != 0)
			return;	
			
		if(groundId == -1)
			return;
	
		playAni(heroId,"T_WYRYWANIE");
		
		local packet = Packet(PacketId.TAKEITEM_ITEMGROUND);
		packet.writeInt32(groundId)
		packet.send(RELIABLE)
		
		takeItemTick = getTickCount() + 500;
	}
	
	function onKeyDown(key){
		if(key == hotKeys.key_interact){	
			if(isPlayerDead(heroId))
				return;
				
			if(!Player.LogedIn)
				return;
								
			this.takeItem(focusCloserItemId);
		}
	}
	
	function Update(groundid){
		if(groundid in ItemGround_List){
			ItemGround_List[groundid].nameowner = "";
			Head.updateKeyList("H_"+groundid,[])
		}
	}	
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.ADD_ITEMGROUND:
				this.Spawn(packet.readInt32(),packet.readInt32(),{x = packet.readFloat(), y = packet.readFloat(), z = packet.readFloat()},packet.readInt8(),{cdStatic = packet.readBool(),cdDynamic = packet.readBool(),physicsEnabled = packet.readBool(),cdFloor = packet.readBool(),nameOwner = packet.readString()});
			break;
			case PacketId.REMOVE_ITEMGROUND:
				local itemid = packet.readInt32();
				this.Destroy(itemid);
			break;
			case PacketId.UPDATE_ITEMGROUND:
				local itemid = packet.readInt32();
				this.Update(itemid);
			break;
		}
	}	
}
addEventHandler("onRender", ItemGround.onRender.bindenv(ItemGround));
addEventHandler("onKeyDown", ItemGround.onKeyDown.bindenv(ItemGround));
addEventHandler("onPacket", ItemGround.onPacket.bindenv(ItemGround));
addEventHandler("onWorldChange", ItemGround.onWorldChange.bindenv(ItemGround));
addEventHandler("onItemGroundCreate", ItemGround.onItemGroundCreate.bindenv(ItemGround));
