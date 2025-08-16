/*
	
	Developed by Retrok

*/

class AntyCheat{

	function onRender(){
		if (WorldTimer.factorMotion != 1.0){
			local packet = Packet(PacketId.AC_USECHEAT)
			packet.send(RELIABLE);
		}
	}
}
addEventHandler("onRender", AntyCheat.onRender.bindenv(this));