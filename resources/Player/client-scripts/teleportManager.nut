/*

	Developed by Retrok

*/

class TeleportManager {
	timer = null;
	counter = 0;
	text = null;

	oldPosition = {
		x = 0,
		y = 0,
		z = 0,
		angle = 0
	}

	newPosition = {
		x = 0,
		y = 0,
		z = 0,
		angle = 0,
		world = 0,
		onenter = "",
		teleportarea = null,
	}
	

	constructor(){
		GUI();
	}
	
	function GUI(){
		text = MyText(0 * PPI(),41 * PPI(),84 * PPI(),0,"FONT_OLD_20_WHITE_HI.TGA","0");
	}
	
	function startTeleport(data){
		clearTeleport();
		local pos = getPlayerPosition(heroId);
		local _position = "position" in data ? data.position : {x = 0, y = 0, z = 0, angle = 0};
		local _color = "color" in data ? data.color : {r = 255, g = 255, b = 255};
		local _counter = "repeats" in data ? data.repeats : 10;
		local _world = "world" in data ? data.world : "V11X.ZEN";
		local _onenter = "onenter" in data ? data.onenter : "";
		local _teleportarea = "teleportarea" in data ? data.teleportarea : null;
		
		oldPosition.x = pos.x;
		oldPosition.y = pos.y;
		oldPosition.z = pos.z;
		
		newPosition.x = _position.x;
		newPosition.y = _position.y;
		newPosition.z = _position.z;
		newPosition.angle = _position.angle;
		newPosition.world = _world;
		newPosition.onenter = _onenter;
		newPosition.teleportarea = _teleportarea;
		counter = _counter;
		
		local timerval = 1000;
		if(_counter == 0)
			timerval = 50;
		
		text.Update(counter.tostring());
		text.setDrawColor(_color.r,_color.g,_color.b);
		if(_counter != 0)
			text.toggle(true);
		
		teleportManager.timer = setTimer(function(){
			
			teleportManager.counter = teleportManager.counter - 1;
			
			teleportManager.text.Update((teleportManager.counter).tostring());
			if(_counter != 0){
				local pos = getPlayerPosition(heroId);
				if(getDistance3d(pos.x, pos.y, pos.z, teleportManager.oldPosition.x, teleportManager.oldPosition.y, teleportManager.oldPosition.z) >= 10){
					teleportManager.text.toggle(false);
					teleportManager.clearTeleport();
					return;
				}
			}
			
			
			if(teleportManager.counter <= 0){
				teleportManager.text.toggle(false);
				
				if(teleportManager.timer != null)
					killTimer(teleportManager.timer);
				teleportManager.timer = null;				
				
				if(teleportManager.newPosition.teleportarea == null){
					local packet = Packet(PacketId.FINISH_TELEPORTMANAGER);
					packet.writeFloat(teleportManager.newPosition.x);
					packet.writeFloat(teleportManager.newPosition.y);
					packet.writeFloat(teleportManager.newPosition.z);
					packet.writeFloat(teleportManager.newPosition.angle);
					packet.writeInt8(WorldManager.get(teleportManager.newPosition.world).id);
					packet.send(RELIABLE);
				}else{
					local packet = Packet(PacketId.FINISH_PLACETELEPORT);
					packet.writeString(teleportManager.newPosition.teleportarea);
					packet.send(RELIABLE);
				}
				
				if(teleportManager.newPosition.onenter != "")
					Chat.printText(235, 116, 52,teleportManager.newPosition.onenter,"I");
				
				teleportManager.clearTeleport();	
			}
		}, timerval, 0);		
	}
	
	function clearTeleport(){
		text.Update("0");
		oldPosition.x = 0;
		oldPosition.y = 0;
		oldPosition.z = 0;
		
		newPosition.x = 0;
		newPosition.y = 0;
		newPosition.z = 0;
		newPosition.angle = 0;
		newPosition.world = 0;
		newPosition.onenter = "";
		newPosition.teleportarea = null;
		counter = 0;
		
		if(timer != null)
			killTimer(timer);
		timer = null;
	}

	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.TM_STARTTP:
				local _x = packet.readFloat();
				local _y = packet.readFloat();
				local _z = packet.readFloat();
				local _angle = packet.readFloat();
				local _color = [packet.readInt16(),packet.readInt16(),packet.readInt16()];
				local _repeats = packet.readInt16();
			
				teleportManager.startTeleport({
					position = {
						x = _x,
						y = _y,
						z = _z,
						angle = _angle,
					},
					repeats = _repeats,
					color = {
						r = _color[0],
						g = _color[1],
						b = _color[2],
					},
				})	
			break;
		}
	}
}

teleportManager <- TeleportManager();
addEventHandler("onPacket", teleportManager.onPacket.bindenv(TeleportManager));