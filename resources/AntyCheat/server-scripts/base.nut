/*
	
	Developed by Retrok

*/

class AntyCheat{

	function Use(pid){
		playerController.Kick(pid,"AntyCheat wykry³ ingerencje w kod zród³owy gry!")
	}

    function onPlayerUseCheat(pid, cheatTypeId) {
        playerController.Kick(pid,"AntyCheat wykry³ ingerencje w kod zród³owy gry!");
    }

	function onPacket(pid,packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.AC_USECHEAT:
				this.Use(pid);
			break;		
		}
	}
}
addEventHandler("onPacket", AntyCheat.onPacket.bindenv(AntyCheat));
addEventHandler("onPlayerUseCheat", AntyCheat.onPlayerUseCheat.bindenv(AntyCheat));