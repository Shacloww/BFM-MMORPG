/*

	Dev by: Retrok

*/
class EscapePanel {
    isOpen = false;
    escape = null;
    logoutCounter = [5,5,time()]; // [0] = liczyd³o, [1] = startowa iloœæ, [2] = czas;
    timer = null;

    constructor(){
		GUI();
    }
	
	function GUI(){
		guiValidate.registerMenu("ESCAPE",this)
	
       escape = [
			Texture(30 * PPI(),21.5 * PPI(),26 * PPI(),34.5 * PPI(),"BIG_BAR.TGA"), // [0]
			MyButton2(31 * PPI(),19.75 * PPI(),24 * PPI(),7 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_20_WHITE_HI.TGA","Battle for Myrtana"), // [1]
			MyButton2(34 * PPI(),27.5 * PPI(),18 * PPI(),5 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Ustawienia"), // [2]
			MyButton2(34 * PPI(),33 * PPI(),18 * PPI(),5 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Znajomi"), // [3]
			MyButton2(34 * PPI(),38.5 * PPI(),18 * PPI(),5 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Ranking"), // [4]
			MyButton2(34 * PPI(),44 * PPI(),18 * PPI(),5 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Lobby ("+logoutCounter[1]+")"), // [5]
			MyButton2(34 * PPI(),49.5 * PPI(),18 * PPI(),5 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","WyjdŸ z gry ("+logoutCounter[1]+")"), // [6]
			MyButton2(30.5 * PPI(),53 * PPI(),2 * PPI(),2.5 * PPI(),0,"MINI_ARROW_LEFT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""), // [7]
			MyButton2(53.5 * PPI(),53 * PPI(),2 * PPI(),2.5 * PPI(),0,"MINI_HELP_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""), // [8]
       ];	
	}

    function startLogoutCounter(){
        timer = setTimer(function(){
            if(time() - escapePanel.logoutCounter[2] >= 1){
                escapePanel.logoutCounter[2] = time();
                escapePanel.logoutCounter[0]--;

                local text = " ("+escapePanel.logoutCounter[0]+")";
                if(escapePanel.logoutCounter[0] <= 0)
                    text = "";

                escapePanel.escape[5].updateMyButton(34 * PPI(),44 * PPI(),18 * PPI(),5 * PPI(),0,"Lobby"+text);
                escapePanel.escape[6].updateMyButton(34 * PPI(),49.5 * PPI(),18 * PPI(),5 * PPI(),0,"WyjdŸ z gry"+text);                
            }
            if(escapePanel.logoutCounter[0] <= 0 && escapePanel.timer != null)
                killTimer(escapePanel.timer)
        }, 1000, 0);
    }

    function restartLogoutCounter(){ 
        logoutCounter[0] = logoutCounter[1];
        escape[5].updateMyButton(34 * PPI(),44 * PPI(),18 * PPI(),5 * PPI(),0,"Lobby ("+logoutCounter[1]+")");
        escape[6].updateMyButton(34 * PPI(),49.5 * PPI(),18 * PPI(),5 * PPI(),0,"WyjdŸ z gry ("+logoutCounter[1]+")");
        logoutCounter[2] = time();
        if(timer != null)
            killTimer(timer)
    }

    function start(toggle, first = true){
        if(toggle){
			escape[0].visible = true;
            restartLogoutCounter();
            for(local i = 1; i < escape.len(); i++){
                escape[i].toggle(true);
                if(i != 5 && i != 6 && i != 3){
                    escape[i].setColor(226, 201, 180);
                }else{
                    escape[i].setColor(255, 0, 0);
                }
				if(i != 1 && i != 7 && i != 8)
					escape[i].setTexture("LONG_BUTTON_OFF.TGA");
            }
            escape[1].setColor(167, 143, 121);
            escape[7].setTexture("MINI_ARROW_LEFT2_T.TGA");
            escape[8].setTexture("MINI_HELP_T.TGA");
            isOpen = true;
			if(first){
				disableAllControls(false);
				Camera.movementEnabled = false;
				setCursorVisible(true);
				setCursorPosition(8192/2, 8192/2);
				//enableEvent_Render(true);
				setFreeze(true);
			}
            Sounds.Play("OPEN_TIK");
            startLogoutCounter();
			guiValidate.setOpen("ESCAPE")
        }else{
            restartLogoutCounter();
            for(local i = 1; i < escape.len(); i++){
                escape[i].toggle(false);
            }
            escape[0].visible = false;

            isOpen = false;
			if(first){
				disableAllControls(true);
				Camera.movementEnabled = true;
				setCursorVisible(false);
				//enableEvent_Render(false);
				setFreeze(false);
				helpPanel.start(false);
				rankingPanel.start(false);
			}
            Sounds.Play("CLOSE_TIK");
			guiValidate.setOpen(null)
			//
        }
    }
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.ESCAPEPANEL_LOGOUT_ACCEPT:
				Main.refreshInterface(false);
				lobbyPanel.startLobby(true);
				lobbyPanel.startPanel(0);
				playerStructure.clear();
				escapePanel.isOpen = false;
			break;
		}
	}
}

addEventHandler("onRender", function(){
	if(escapePanel != null){
        if(escapePanel.isOpen){
		    local cursor = getCursorPosition();
            for(local i = 2; i < escapePanel.escape.len()-1; i++){
				if(i != 3){
					if(escapePanel.escape[i].isClick(cursor.x,cursor.y)){
						if((i != 5 && i != 6) || escapePanel.logoutCounter[0] == 0){
							if(escapePanel.escape[i].getTexture() != "LONG_BUTTON_ON.TGA"){
								escapePanel.escape[i].setTexture("LONG_BUTTON_ON.TGA")
								escapePanel.escape[i].setColor(250, 221, 197);
								Sounds.Play("CHANGE_TIK");
							}
						}
					}else{
						if((i != 5 && i != 6) || escapePanel.logoutCounter[0] == 0){
							escapePanel.escape[i].setColor(226, 201, 180);
						}
						 escapePanel.escape[i].setTexture("LONG_BUTTON_OFF.TGA");
					}
				
					if(escapePanel.escape[7].isClick(cursor.x,cursor.y)){
						if(escapePanel.escape[7].getTexture() != "MINI_ARROW_LEFT2.TGA"){
							escapePanel.escape[7].setTexture("MINI_ARROW_LEFT2.TGA");
							Sounds.Play("CHANGE_TIK");
						}
					}else{
						escapePanel.escape[7].setTexture("MINI_ARROW_LEFT2_T.TGA");
					}
					if(escapePanel.escape[8].isClick(cursor.x,cursor.y)){
						if(escapePanel.escape[8].getTexture() != "MINI_HELP.TGA"){
							escapePanel.escape[8].setTexture("MINI_HELP.TGA");
							Sounds.Play("CHANGE_TIK");
						}
					}else{
						escapePanel.escape[8].setTexture("MINI_HELP_T.TGA");
					}
				}
			}
		}
    }
});

addEventHandler("onMouseDown", function(mouseBtn){
	if(mouseBtn == MOUSE_BUTTONLEFT){
		if(escapePanel != null){
            if(escapePanel.isOpen && !helpPanel.isOpen && !rankingPanel.isOpen && !optionsPanel.isOpen){
                local cursor = getCursorPosition();
                for(local i = 2; i < escapePanel.escape.len(); i++){
                    if(escapePanel.escape[i].isClick(cursor.x,cursor.y)){
                        if(escapePanel.escape[i] == escapePanel.escape[2]){ // Ustawienia
							escapePanel.start(false, false);
							optionsPanel.start(true, false);
							escapePanel.isOpen = true;
                        }else if(escapePanel.escape[i] == escapePanel.escape[3]){ // Znajomi
							// todo
                        }else if(escapePanel.escape[i] == escapePanel.escape[4]){ // Ranking
							escapePanel.start(false, false);
							guiValidate.setOpen("ESCAPE")
							escapePanel.isOpen = true;
							rankingPanel.start(true)
                        }else if(escapePanel.escape[i] == escapePanel.escape[5]){ // Wyloguj
                            if(escapePanel.logoutCounter[0] <= 0){
								local packet = Packet(PacketId.ESCAPEPANEL_LOGOUT)
								packet.send(RELIABLE);
								
								Sounds.Play("SOUNDTRACK");		
                            }
                        }else if(escapePanel.escape[i] == escapePanel.escape[6]){ // Exit
                            if(escapePanel.logoutCounter[0] <= 0){
                                exitGame();
                            }
                        }else if(escapePanel.escape[i] == escapePanel.escape[7]){ // Cofnij
                            escapePanel.start(false);
                        }else if(escapePanel.escape[i] == escapePanel.escape[8]){ // help
							escapePanel.start(false, false);
							guiValidate.setOpen("ESCAPE")
							escapePanel.isOpen = true;
							helpPanel.start(true)
                        }
                    }
                }
            }
        }
    }
});

addEventHandler("onKeyDown", function(key){
	if(escapePanel != null){
		if(Player.LogedIn && key == KEY_ESCAPE){
			cancelEvent();
			local hideallpanels = false;
			local guiVal = guiValidate.getMenu()
			if(!tradePanel.isOpen && (!dialogPanel.isOpen || dialogPanel.isHide)){
				foreach(id, data in guiVal){
					if(id != "CHAT" && id != "HUD"){
						if("isOpen" in data){
							if(data.isOpen == true)
								hideallpanels = true;
						}
					}
				}
				if(hideallpanels == true){
					foreach(id, data in guiVal){
						if(id != "CHAT" && id != "HUD"){
							if("toggle" in data)
								data.toggle(false);
								
							if("start" in data)
								data.start(false);
						}
					}
					return;
				}
			}
		}		
        if(Player.LogedIn && key == hotKeys.key_open_exitpanel){
			if(!chatInputIsOpen()){			
				if(guiValidate.getOpen() == null || guiValidate.getOpen() == "ESCAPE"){
					(escapePanel.isOpen) ? escapePanel.start(false) : escapePanel.start(true);
				}
			}
        }	
    }
});

escapePanel <- EscapePanel();
addEventHandler("onPacket", escapePanel.onPacket.bindenv(EscapePanel));