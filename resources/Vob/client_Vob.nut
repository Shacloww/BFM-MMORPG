/*

	Developed by Retrok
	
*/
local voblist = {};
local vobptr = {};

class _Vob {

	function Add(_id,_uid,_visual,_cdstatic,_cddynamic,_worldBuilder,_floor,_position,_rotation,_world,_type, _state, _virtualworld = 0){
		if(_id in voblist)
			return;
		
		voblist[_id] <- {id = _id, object = null, uid = _uid, world = _world, position = _position, rotation = _rotation, cdDynamic = _cddynamic, cdStatic = _cdstatic, visual = _visual, floor = _floor, type = _type, state = _state, virtualworld = _virtualworld};		
		result <- this.CreateVob(_id)
		voblist[_id].object = result;
		vobptr[result.ptr] <- _id;		
	}
	
	function CreateVob(id, type = null){
		local result = null;
		if(id in voblist){
			local vob = voblist[id]		
			
			if(type == null)
				type = vob.type
			
			switch(type){
				case 1:
					result = Vob(vob.visual);
				break;
				case 2:
					result = Mob(vob.visual);
				break;
				case 3:
					result = MobInter(vob.visual);
				break;
				case 4:
					result = MobLockable(vob.visual);
				break;	
				case 5:
					result = MobDoor(vob.visual);
				break;	
				case 6:
					result = MobLadder(vob.visual);
				break;				
			}	
		
			if(vob.world == getWorld() && vob.virtualworld == Player.VirtualWorld)
				result.addToWorld();		
		
			result.setPosition(vob.position.x, vob.position.y, vob.position.z);
			result.setRotation(vob.rotation.x, vob.rotation.y, vob.rotation.z);	
			
			result.cdStatic = vob.cdStatic;
			result.cdDynamic = vob.cdDynamic;

			if(vob.floor == true)
				result.floor();

		}
		return result;
	}
	
	function Remove(_id){
		if(!(_id in voblist))
			return;
	
		if(voblist[_id].world == getWorld())
			voblist[_id].object.removeFromWorld();
			
		delete voblist[_id];
	}
	
	function Get(id){
		if(!(id in voblist))
			return false;
			
		return voblist[id];
	}


	function onWorldChange(world){
		voblist = {};
		vobptr = {};
	}
	
	function onVirtualWorldChange(vw){
		foreach(vob in voblist){
			if(vob.virtualworld == vw){
				vob.object.addToWorld();
			}else{
				vob.object.removeFromWorld();
			}
		}
	}

	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.VOB_ADD:
				this.Add(packet.readInt32(),packet.readInt32(),packet.readString(),packet.readBool(),packet.readBool(),packet.readBool(),packet.readBool(),{x = packet.readFloat(), y = packet.readFloat(), z = packet.readFloat()},{x = packet.readFloat(), y = packet.readFloat(), z = packet.readFloat()},packet.readString(),packet.readUInt8(),packet.readUInt8(),packet.readInt32())
			break;
			case PacketId.VOB_REMOVE:
				Remove(packet.readInt32());
			break;
			case PacketId.VOB_CHANGEVISUAL:
				local _id = packet.readInt32();
				local _visual = packet.readString();
				if(!(_id in voblist))
					return;
				
				voblist[_id].object.visual = _visual;
			break;
			case PacketId.VOB_CDSTATIC:
				local _id = packet.readInt32();
				local _cdstatic = packet.readBool();
				if(!(_id in voblist))
					return;
				
				voblist[_id].object.cdStatic = _cdstatic;
			break;
			case PacketId.VOB_CDDYNAMIC:
				local _id = packet.readInt32();
				local _cddynamic = packet.readBool();
				if(!(_id in voblist))
					return;
				
				voblist[_id].object.cdDynamic = _cddynamic;
			break;
			case PacketId.VOB_FLOOR:
				local _id = packet.readInt32();
				local _floor = packet.readBool();
				if(!(_id in voblist))
					return;
				
				if(_floor == true)
					voblist[_id].object.floor();
			break;
			case PacketId.VOB_WORLD:
				local _id = packet.readInt32();
				local _world = packet.readString();
				if(!(_id in voblist))
					return;
				
				voblist[_id].world = _world;
			break;
			case PacketId.VOB_SETTYPE:
				local _id = packet.readInt32();
				local _type = packet.readUInt8();
				if(!(_id in voblist))
					return;
				
				voblist[_id].type = _type;
				this.CreateVob(_id, _type)
			break;			
			case PacketId.VOB_SETSTATE:
				local _id = packet.readInt32();
				local _state = packet.readUInt8();
				if(!(_id in voblist))
					return;
				
				voblist[_id].state = _state;
				voblist[_id].object.state = voblist[_id].state
				voblist[_id].object.stateTarget = voblist[_id].state
			break;				
			case PacketId.VOB_SETPOSITION:
				local _id = packet.readInt32();
				if(!(_id in voblist))
					return;
				
				voblist[_id].object.setPosition(packet.readFloat(),packet.readFloat(),packet.readFloat());
			break;
			case PacketId.VOB_SETROTATION:
				local _id = packet.readInt32();
				if(!(_id in voblist))
					return;
				
				voblist[_id].object.setRotation(packet.readFloat(),packet.readFloat(),packet.readFloat());
			break;
			case PacketId.VOB_SETVIRTUALWORLD:
				local _id = packet.readInt32();
				local _vw = packet.readInt32();
				if(!(_id in voblist))
					return;
				
				voblist[_id].virtualworld = _vw;
			break;				
		}
	}
}
addEventHandler("onPacket", _Vob.onPacket.bindenv(_Vob));
addEventHandler("onWorldChange", _Vob.onWorldChange.bindenv(_Vob));
addEventHandler("onVirtualWorldChange", _Vob.onVirtualWorldChange.bindenv(_Vob));
//addEventHandler("onWorldEnter", _Vob.onWorldEnter.bindenv(_Vob));

function getVobIdFromPtr(ptr){
	if(ptr in vobptr)
		return vobptr[ptr]
	
	return -1
}