/*
	Dev by retrok
*/
local optionHeader = {
	[1] = ["Ranking (20) - Zabitych stworzeñ", "mobkills"],
	[2] = ["Ranking (20) - Zabitych graczy", "playerkills"],
	[3] = ["Ranking (20) - Zabitych bossów", "bosskills"],
	[4] = ["Ranking (20) - Czasu online", "timeonline"],
}

class RankingPanel {
	
	function fillOption(pid,option){
		insertText(pid,"[#fcc600]"+optionHeader[option][0]+" \n ")
		
		local ranking = MySQL.GetAll("SELECT * FROM characters ORDER BY "+optionHeader[option][1]+" DESC");
		local count = 0;
		if(ranking){
			foreach(i, val in ranking){
				count++;
				local colorRgB = "[#ffffff]";
				if(count == 1)
					colorRgB = "[#ff0000]"
					
				if(count == 2)
					colorRgB = "[#00ff15]"
				
				if(count == 3)
					colorRgB = "[#0962e8]"
					
				if(count == 4 || count == 5)
					colorRgB = "[#b3e8f2]"
				
				if(count <= 20){
					local ranktext = ranking[i][optionHeader[option][1]]
					
					if(optionHeader[option][1] == "timeonline"){
						local secondToTime = Utils.timeSecond(ranktext.tointeger())
						
						ranktext = secondToTime.hour+"h: "+secondToTime.min+"m: "+secondToTime.sec+"s";	
					}
				
					insertText(pid,colorRgB+" "+count+" - "+ranking[i]["name"]+" : "+ranktext+"")
				}
			}
		}
	}
	
	function insertText(pid,text){
		local packet = Packet(PacketId.RANKING_INSERTTEXT)
		packet.writeString(text)
		packet.send(pid,RELIABLE);
	}

	function onPacket(pid,packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.RANKING_FILLOPTION:
				this.fillOption(pid,packet.readInt8())
			break;
		}
	}
}
addEventHandler("onPacket", RankingPanel.onPacket.bindenv(RankingPanel));