/*

	Developed by Retrok

*/
class _duelController{
	count = 0;
	timer = null;
	counttext = null;
	
	constructor(){
		GUI()
	}
	
	function GUI(){
		counttext = MyText(0 * PPI(),41 * PPI(),84 * PPI(),0,"FONT_OLD_20_WHITE_HI.TGA","0");
		
		counttext.setColor(255,0,0);
	}
	
	function Info(val,text){
		print(val+" "+text)
	}
	
	function Counter(value){
		if(timer != null)
			killTimer(timer)
			
		timer = null;	
	
		if(value){
			counttext.Update((MAX_COUNT_STARTING_DUEL).tostring());
			count = MAX_COUNT_STARTING_DUEL;
			counttext.toggle(true);
			
			timer = setTimer(function(){
				duelController.count--;
				
				duelController.counttext.Update((duelController.count).tostring());
				
				if(duelController.count <= 0){
					killTimer(duelController.timer)
					duelController.timer = null
					
					duelController.counttext.toggle(false);
					
					Sounds.Play("DUELS_START");
				}
			}, 1000, 0);	
		}else{
			Sounds.Play("DUELS_STOP");
			counttext.toggle(false);
		}
	}
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.DUEL_STARTING:
				duelController.Counter(true)
			break;
			case PacketId.DUEL_STOPPING:
				duelController.Counter(false)
			break;	
			case PacketId.DUEL_INFO:
				duelController.Info(true, packet.readString());
			break;
			case PacketId.SEND_HL_TO_DUEL:
				local ownerduel = packet.readInt16();
			
				Chat.addMessageWithHyperLink(255, 54, 54,"Otrzyma³eœ zaproszenie do pojedynku od: "+getPlayerName(ownerduel)+" kliknij w poni¿sz¹ wiadomoœæ aby zaakceptowaæ lub wpisz /pojedynek akceptuj",{
					name = "dueljoin",
					params = [heroId],
				},"ALL")							
			break;			

		}
	}	
}

duelController <- _duelController();
addEventHandler("onPacket", duelController.onPacket.bindenv(_duelController));

eventFromHyperLink["dueljoin"] <- function(pid){
	local packet = Packet(PacketId.DUEL_JOIN)
	packet.send(RELIABLE);
}