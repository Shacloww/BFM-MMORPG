/*

	Developed by Retrok
	
*/
local _Vob = {};
local _VobUid = {};

class Vob {
	function Add(data){
		if(!"Visual" in data)
			return null;
	
		local syncid = GetFreeId();
		
		local _visual = data.Visual;
		local _cdStatic = "Static" in data ? data.Static : false;
		local _cdDynamic = "Dynamic" in data ? data.Dynamic : false;
		local _worldBuilder = "WorldBuilder" in data ? data.WorldBuilder : false;
		
		local _uid = "Uid" in data ? data.Uid : -1;
		local _position = "Position" in data ? data.Position : {x = 0,y = 0,z = 0};
		local _rotation = "Rotation" in data ? data.Rotation : {x = 0,y = 0,z = 0};
		local _world = "World" in data ? data.World : "NEWWORLD//NEWWORLD.ZEN";
		local _floor = "Floor" in data ? data.Floor : false
		local _type = "Type" in data ? data.Type : 1
		local _state = "State" in data ? data.State : 0
		local _virtualworld = "VirtualWorld" in data ? data.VirtualWorld : 0
		
		_Vob[syncid] <- {uid = _uid, visual = _visual, cdStatic = _cdStatic, cdDynamic = _cdDynamic, worldBuilder = _worldBuilder, position = _position, rotation = _rotation, world = _world, floor = _floor, type = _type, state = _state, virtualworld = _virtualworld};		
		_VobUid[_uid] <- syncid
		
		Sync(syncid);
		
		return syncid;
	}
	
	function Get(id){
		if(!(id in _Vob))
			return null;	
			
		return _Vob[id];
	}
	
	function GetUid(id){
		if(!(id in _VobUid))
			return null;	
			
		return _VobUid[id];
	}	
	
	function Sync(id){
		if(!(id in _Vob))
			return;
			
		local data = _Vob[id];
		
		local packet = Packet(PacketId.VOB_ADD);
		packet.writeInt32(id);
		packet.writeInt32(data.uid);
		packet.writeString(data.visual);
		packet.writeBool(data.cdStatic);
		packet.writeBool(data.cdDynamic);
		packet.writeBool(data.worldBuilder);
		packet.writeBool(data.floor);
		packet.writeFloat(data.position.x)
		packet.writeFloat(data.position.y)
		packet.writeFloat(data.position.z)
		packet.writeFloat(data.rotation.x)
		packet.writeFloat(data.rotation.y)
		packet.writeFloat(data.rotation.z)
		packet.writeString(data.world);
		packet.writeUInt8(data.type);
		packet.writeUInt8(data.state);
		packet.writeInt32(data.virtualworld);
		packet.sendToAll(RELIABLE);	
	}
	
	function SyncAll(pid){
		foreach(id, data in _Vob){
			local packet = Packet(PacketId.VOB_ADD);
			packet.writeInt32(id);
			packet.writeInt32(data.uid);
			packet.writeString(data.visual);
			packet.writeBool(data.cdStatic);
			packet.writeBool(data.cdDynamic);
			packet.writeBool(data.worldBuilder);
			packet.writeBool(data.floor);
			packet.writeFloat(data.position.x);
			packet.writeFloat(data.position.y);
			packet.writeFloat(data.position.z);
			packet.writeFloat(data.rotation.x);
			packet.writeFloat(data.rotation.y);
			packet.writeFloat(data.rotation.z);
			packet.writeString(data.world);
			packet.writeUInt8(data.type);
			packet.writeUInt8(data.state);
			packet.writeInt32(data.virtualworld);
			packet.send(pid,RELIABLE);
		}
	}
	
	function Remove(id){
		if(!(id in _Vob))
			return;
			
		if(_Vob[id].uid in _VobUid)	
			delete _VobUid[_Vob[id].uid];
		delete _Vob[id];
			
		local packet = Packet(PacketId.VOB_REMOVE);
		packet.writeInt32(id);
		packet.sendToAll(RELIABLE);	
	}
	
	function SetVisual(id,name){
		if(!(id in _Vob))
			return;
			
		_Vob[id].visual = name;
		
		local packet = Packet(PacketId.VOB_CHANGEVISUAL);
		packet.writeInt32(id);
		packet.writeString(name);
		packet.sendToAll(RELIABLE);			
	}	
	
	function SetFloor(id,value){
		if(!(id in _Vob))
			return;
			
		_Vob[id].floor = value;
		
		local packet = Packet(PacketId.VOB_FLOOR);
		packet.writeInt32(id);
		packet.writeBool(value);
		packet.sendToAll(RELIABLE);			
	}	
	
	function SetStatic(id,value){
		if(!(id in _Vob))
			return;
			
		_Vob[id].cdStatic = value;
		
		local packet = Packet(PacketId.VOB_CDSTATIC);
		packet.writeInt32(id);
		packet.writeBool(value);
		packet.sendToAll(RELIABLE);			
	}
	
	function SetDynamic(id,value){
		if(!(id in _Vob))
			return;
			
		_Vob[id].cdDynamic = value;
		
		local packet = Packet(PacketId.VOB_CDDYNAMIC);
		packet.writeInt32(id);
		packet.writeBool(value);
		packet.sendToAll(RELIABLE);			
	}
	
	function SetPosition(id,x,y,z){
		if(!(id in _Vob))
			return;
			
		_Vob[id].position.x = x;	
		_Vob[id].position.y = y;	
		_Vob[id].position.z = z;
		
		local packet = Packet(PacketId.VOB_SETPOSITION);
		packet.writeInt32(id);
		packet.writeFloat(x);
		packet.writeFloat(y);
		packet.writeFloat(z);
		packet.sendToAll(RELIABLE);			
	}
	
	function SetRotation(id,x,y,z){
		if(!(id in _Vob))
			return;
			
		_Vob[id].rotation.x = x;	
		_Vob[id].rotation.y = y;	
		_Vob[id].rotation.z = z;
		
		local packet = Packet(PacketId.VOB_SETROTATION);
		packet.writeInt32(id);
		packet.writeFloat(x);
		packet.writeFloat(y);
		packet.writeFloat(z);
		packet.sendToAll(RELIABLE);			
	}
	
	function SetWorld(id,value){
		if(!(id in _Vob))
			return;

		_Vob[id].world = value;
		
		local packet = Packet(PacketId.VOB_WORLD);
		packet.writeInt32(id);
		packet.writeString(value);
		packet.sendToAll(RELIABLE);	
	}
	
	function SetState(id,value){
		if(!(id in _Vob))
			return;
			
		_Vob[id].state = value;
		
		local packet = Packet(PacketId.VOB_SETSTATE);
		packet.writeInt32(id);
		packet.writeUInt8(value);
		packet.sendToAll(RELIABLE);			
	}

	function SetType(id,value){
		if(!(id in _Vob))
			return;
			
		_Vob[id].type = value;
		
		local packet = Packet(PacketId.VOB_SETTYPE);
		packet.writeInt32(id);
		packet.writeUInt8(value);
		packet.sendToAll(RELIABLE);			
	}	
	

	function SetVirtualWorld(id,value){
		if(!(id in _Vob))
			return;
			
		_Vob[id].type = value;
		
		local packet = Packet(PacketId.VOB_SETVIRTUALWORLD);
		packet.writeInt32(id);
		packet.writeInt32(value);
		packet.sendToAll(RELIABLE);			
	}		
	
	function GetFreeId(){
		local i = 1;

		while (i in _Vob)
			++i;

		return i;
	}
	
	function onPlayerJoin(pid) {
		this.SyncAll(pid);
	}
	
	function onPlayerEnterWorld(pid,world){
		if(playerController.isPlayerConnected(pid)){
			this.SyncAll(pid);
			Ores.SyncOre({pid = pid});
		}
	}
}

addEventHandler("onPlayerJoin", Vob.onPlayerJoin.bindenv(Vob));
addEventHandler("onPlayerEnterWorld", Vob.onPlayerEnterWorld.bindenv(Vob));