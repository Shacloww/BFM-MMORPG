/*

	Developed by Retrok

*/

class headquarters{
	constructor(){}
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			//case PacketId.RANKING_INSERTTEXT:
	
			//break;
		}
	}
}

Headquarters <- headquarters();
addEventHandler("onPacket", Headquarters.onPacket.bindenv(headquarters));