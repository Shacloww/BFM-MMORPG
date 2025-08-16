/*

	Developed by Retrok
	
*/

class Furnishing{

	function Add(pid,position,rotation,item){
		if(playerController.isPlayerConnected(pid)){
			local it = Item.Get(getItemInstanceFromIndex(item))
			if(it != null){
				if(it.type == "CONSTRUCTION"){
					local modelname = ("modelname" in it) ? it.modelname : "";
					local modeltype = ("modeltype" in it) ? it.modeltype : 1;
					if(getPlayerVirtualWorld(pid) >= 1){
						WorldBuilder.addVob(pid,position.x,position.y,position.z,rotation.x,rotation.y,rotation.z,true,true,modelname,modeltype,true)
						
						Inventory.removeItem(pid,(it.instance).toupper(),1)
					}
				}
			}
		}
	}

	function onPacket(pid,packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.FURNISHING_ADD:
				this.Add(pid,{x = packet.readFloat(), y = packet.readFloat(), z = packet.readFloat()},{x = packet.readFloat(), y = packet.readFloat(), z = packet.readFloat()},packet.readInt32())
			break;
		}
	}
}
addEventHandler("onPacket", Furnishing.onPacket.bindenv(Furnishing));