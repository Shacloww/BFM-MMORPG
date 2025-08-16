/*
	Dev by Retrok

[#00d62b]Test rankingu ;p
*/
local rankText = "";
class RankingPanel {
	isOpen = false;
	main = null;
	rankOption = -1;
	constructor(){
		GUI();
	}
	
	function GUI(){
		main = {
			[1] = MyButton2(27 * PPI(),(30.5+(5.5*0)) * PPI(),3 * PPI(),5 * PPI(),0,"MINI_MOBS.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[2] = MyButton2(27 * PPI(),(30.5+(5.5*1)) * PPI(),3 * PPI(),5 * PPI(),0,"MINI_PLAYERS.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[3] = MyButton2(27 * PPI(),(30.5+(5.5*2)) * PPI(),3 * PPI(),5 * PPI(),0,"MINI_BOSS.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[4] = MyButton2(27 * PPI(),(30.5+(5.5*3)) * PPI(),3 * PPI(),5 * PPI(),0,"MINI_TIMEONLINE.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
		}
	}

	function start(val){
		isOpen = val;
		generalPanel.start(val)
		if(val){
			generalPanel.fillData(rankText);
			generalPanel.setHeader("Ranking");
			selectOption(1);
		}else{
			rankOption = -1;
		}
		
		for(local i = 1; i < main.len()+1; i++){
			main[i].toggle(val);
		}
	}
	
	function selectOption(option){	
		for(local i = 1; i < main.len()+1; i++){
			main[i].setTxtColor(150,150,150);
		}
				
		main[option].setTxtColor(255,255,255);
		
		rankText = "";
		rankOption = option;
			
		showOption(option);	
		Sounds.Play("OPEN_TIK");
	}

	function showOption(option){
		local packet = Packet(PacketId.RANKING_FILLOPTION)
		packet.writeInt8(option)
		packet.send(RELIABLE);
	}

	function onMouseDown(mouseBtn){
		if(mouseBtn == MOUSE_BUTTONLEFT){
			if(rankingPanel != null){
				if(rankingPanel.isOpen){
					local cursor = getCursorPosition();
					for(local i = 1; i < rankingPanel.main.len()+1; i++){
						if(rankingPanel.main[i].isClick(cursor.x,cursor.y)){
							generalPanel.clearData()
							rankingPanel.selectOption(i);
						}
					}	
				}
			}
		}
	}
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.RANKING_INSERTTEXT:
				generalPanel.fillData(packet.readString());
			break;
		}
	}
}

rankingPanel <- RankingPanel();
addEventHandler("onMouseDown", rankingPanel.onMouseDown.bindenv(RankingPanel));
addEventHandler("onPacket", rankingPanel.onPacket.bindenv(RankingPanel));