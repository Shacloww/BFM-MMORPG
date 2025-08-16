/*

	Developed by Retrok 

*/
local _Ores = {};
local _OresUid = {};
local OreCell = cell(500);
local focus = getTickCount();
local focusid = -1;
local attack = getTickCount();

class Ores {
	function Add(uid,idvob,index){
		local vob = _Vob.Get(idvob)
		if(vob == false)
			return;
			
		local pos = vob.object.getPosition();		
	
		_Ores[idvob] <- {uid = uid, idvob = idvob, index = index,x = pos.x, z = pos.z, health = configOres[index].maxhealth};
		_OresUid[uid] <- idvob;
		OreCell.addToCellByPos(pos.x, pos.z, idvob, idvob);
		
		Head.Add({
			model = vob.object.visual,
			world = vob.world,
			id = idvob,
			name = configOres[index].name.pl,
			suffix = "O",
			distance = 1000,
			position = {x = pos.x, y = pos.y, z = pos.z},
		});
	}
	
	function onWorldChange(world){
		foreach(id,oreid in _OresUid)
			Head.Remove("O_"+oreid);
			
		_Ores = {};
		_OresUid = {};
		OreCell = cell(500);
		focusid = -1;		
	}
	
	function Get(id){
		if(!(id in _Ores))
			return false;
			
		return _Ores[id];
	}
	
	function Remove(id){
		if(id in _Ores){
			OreCell.removeFromCell(OreCell.getIndexByPos(_Ores[id].x, _Ores[id].z), id);
			if(_Ores[id].uid in _OresUid)
				delete _OresUid[_Ores[id].uid];
			delete _Ores[id];
			Head.Remove("O_"+id);
		}
	}
	
	function getOreSum(inde){
		local sum = 0;
		foreach(id,val in _Ores){
			if(val.index == inde)
				sum++;
		}
		
		return sum;
	}
	
	function Attack(id){
		if(guiValidate.getOpen() == null){
			if(getTickCount() > attack){
				if(getPlayerWeaponMode(heroId) == 3 || getPlayerWeaponMode(heroId) == 4){
					local vob = _Vob.Get(id);
					if(getItemInstanceFromIndex(hud.useTool) in configOres[_Ores[id].index].requiredItems){
						local packet = Packet(PacketId.ORES_HIT);
						packet.writeInt32(vob.uid)
						packet.writeInt32(hud.useTool);
						packet.send(RELIABLE);
						attack = getTickCount() + 1500;
					}
				}
			}
		}
	}
	
	function onRenderWoG(){
		if(getTickCount() > focus){
		local pos = getPlayerPosition(heroId);
			foreach(uid, name in OreCell.getAdjacentCells(pos.x, pos.z, 5)){
				local vob = _Vob.Get(uid);
				if(vob == false)
					return;
				local posvob = vob.object.getPosition();
				local dist = 275;
				local roller = 450;
				local unfocus = true;
				if(getDistance2d(pos.x, pos.z, posvob.x, posvob.z) <= dist && abs(pos.y-posvob.y) < roller){
					local angle = floor(getVectorAngle(pos.x, pos.z, posvob.x, posvob.z) - getPlayerAngle(heroId));
					if(angle >= -50 && angle <= 50){
						if(focusid != vob.id){
							focusid = uid
							local packet = Packet(PacketId.ORES_GETHEALTH)
							packet.writeInt32(_Ores[focusid].uid)
							packet.send(RELIABLE);
						}
						
						if(focusid != -1){
							if(getPlayerAni(heroId).find("ATTACK") != null){
								this.Attack(focusid);
								unfocus = false;
							}
						}
						return;
					}
				}
				if(unfocus)
					focusid = -1
			}
		focus = getTickCount() + 100;
		}
	}
	
	function getOreFocus(){
		return focusid;
	}

	function onFocusCollect(focuslist){
		if(focusid != -1){
			//focuslist.clear();
		}
	}

	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.ORES_SYNC:
				this.Add(packet.readInt32(),packet.readInt32(),packet.readString())
			break;
			case PacketId.ORES_REMOVE:
				this.Remove(packet.readInt32());
			break;
			case PacketId.ORES_UPDATEHEALTH:
				local id = packet.readInt32();
				local value = packet.readInt32();
				if(id in _Ores){
					_Ores[id].health = value;
					Head.updateHealthBar("O_"+id,_Ores[id].health,configOres[_Ores[id].index].maxhealth)
				}
			break;
		}
	}
}
addEventHandler("onPacket", Ores.onPacket.bindenv(Ores));
addEventHandler("onRenderWoG", Ores.onRenderWoG.bindenv(Ores));
addEventHandler("onWorldChange", Ores.onWorldChange.bindenv(Ores));
addEventHandler("onFocusCollect", Ores.onFocusCollect.bindenv(Ores));