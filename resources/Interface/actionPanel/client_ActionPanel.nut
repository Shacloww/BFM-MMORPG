local showModeGuiList = {
	["INVENTORY_EQUIP"] = [0,1,4,5,6,7,8],
	["INVENTORY_USE"] = [0,4,5,6,7,8],
	["INVENTORY_UNEQUIP"] = [0,2,4,5,6,7,8],
	["STORAGE"] = [0,3,6,7,8],
	["FACTION_MEMBER_MANAGE"] = [0,1,2,3,4,8],
	["FACTION_MEMBER"] = [0,2,3,8],
	["FACTION_FACTIONLIST"] = [0,1,2,3,8],
	["FACTION_ALLIESLIST"] = [0,1,8],
	["PANEL_ACCEPT"] = [0,1,8],
	["FACTION_ENEMIESLIST"] = [0,8],
	
	["CRAFTING"] = [0,2,6,7,8],
	["TRADE_BUY"] = [0,1,2,6,7,8],
	["TRADE_SELL"] = [0,1,2,6,7,8],
	
	["AUCTION_MODE1"] = [0,1,3,8],
	["AUCTION_MODE2"] = [0,1,2,3,6,7,8],
	["AUCTION_MODE3"] = [0,2,3,6,7,8],
	["AUCTION_GETITEM"] = [0,1,8],
	["AUCTION_CLEARITEM"] = [0,1,8],
	["AUCTION_CLEARWITHGETITEM"] = [0,1,3,8],
}

class ActionPanel {
	isOpen = false;
	currInput = -1;
	main = null;
	cooldown = getTickCount();
	currData = null;
	cooldownuse = 0;
	selectedMode = "";
	
	constructor(){
		cooldownuse = getTickCount();
		GUI();
	}

	function GUI(){
		main = [
			Texture(31.75 * PPI(),9.75 * PPI(),7.5 * PPI(),11.5 * PPI(),"BIG_BAR.TGA"),
			MyButton2(0,0,7 * PPI(),2.5 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","U¿yj",[226, 201, 180],0.88,0.8),
			MyButton2(0,0,7 * PPI(),2.5 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Zdejmij",[226, 201, 180],0.88,0.8),
			MyButton2(0,0,7 * PPI(),2.5 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","WeŸ",[226, 201, 180],0.88,0.8),
			MyButton2(0,0,7 * PPI(),2.5 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Wyrzuæ",[226, 201, 180],0.88,0.8),
			MyButton2(0,0,7 * PPI(),2.5 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Przenieœ",[226, 201, 180],0.88,0.8),
			MyInput(0,0,7 * PPI(),2.5 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA", "THIN_FRAME.TGA",0,7,[226, 201, 180]),
			MyText(0,0,7 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Wpisz iloœæ",[176,176,176],0.88,0.8),
			MyButton2(0,0,7 * PPI(),2.5 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Zamknij",[226, 201, 180],0.88,0.8),
		]		
	} 
	
	function start(toggle,mode = "INVENTORY_EQUIP",position = null, data = null){
		if(isOpen == toggle && toggle == true){
			local cursor = getCursorPosition();
			if(actionPanel.isClickInput(cursor.x,cursor.y)){
				return;
			}
		}
	
		isOpen = toggle;
		currInput = -1;
		main[6].setActive(false);
		main[1].Update("U¿yj");
		main[2].Update("Zdejmij");
		main[3].Update("WeŸ");
		
		switch(mode){
			case "FACTION_MEMBER": case "FACTION_MEMBER_MANAGE":
				main[1].Update("Zmieñ rangê");
				main[2].Update("Wyœlij PW");
				main[3].Update("Dodaj do GRP");
			break;
			case "FACTION_FACTIONLIST":
				main[1].Update("Sojusz");
				main[2].Update("Wojna");
				main[3].Update("Informacje");
			break;
			case "FACTION_ALLIESLIST":
				main[1].Update("Przerwij");
			break;
			case "TRADE_BUY":
				main[1].Update("");
				main[2].Update("Kup");
			break;
			case "TRADE_SELL":
				main[1].Update("");
				main[2].Update("Sprzedaj");
			break;
			case "PANEL_ACCEPT":
				main[1].Update("ZatwierdŸ");
			break;
			case "CRAFTING":
				main[2].Update("Wytwórz");
			break;	
			case "AUCTION_MODE1":
				main[1].Update("Kup teraz");
				main[3].Update("Wyœlij PW");
			break;
			case "AUCTION_MODE2":
				main[1].Update("Kup teraz");	
				main[2].Update("Licytuj");	
				main[3].Update("Wyœlij PW");
			break;
			case "AUCTION_MODE3":
				main[2].Update("Licytuj");
				main[3].Update("Wyœlij PW");
			break;	
			case "AUCTION_GETITEM":
				main[1].Update("Odbierz");
			break;
			case "AUCTION_CLEARITEM":
				main[1].Update("Usuñ z listy");
			break;	
			case "AUCTION_CLEARWITHGETITEM":
				main[1].Update("Usuñ z listy");
				main[3].Update("Odbierz");
			break;				
		}
		
		if(isOpen == toggle && toggle == true){
			for(local i = 0; i < main.len(); i++){
				if("type" in main[i]){
					main[i].toggle(false);
				}
			}		
		}
		
		if(toggle){
			selectedMode = mode;
		
			if(getTickCount() >= cooldown){
				inventory.hideDescription();
				if(data != null){
					currData = data;	
					if("instance" in currData){
						local it = Item.Get(getItemInstanceFromIndex(currData.instance));
						if(it != null){
							if(it.type == "ARMOR" || it.type == "WEAPON" || it.type == "JEWELRY" || it.type == "SPEEL"){
								if("use" in currData){
									if(currData.use == 1){
										main[1].Update("Zdejmij");
									}else{
										main[1].Update("Za³ó¿");
									}
								}
							}else if(it.type == "MATERIAL" || it.type == "ENHANCER"){
								if(mode != "STORAGE"){
									show("INVENTORY_USE",position);
									return;
								}
							}
						}
					}
				}
				show(mode,position);
			}else{
				start(false);
			}
		}else{
			selectedMode = "";
		
			currData = null;
		
			if(toggle != isOpen)
			cooldown = getTickCount() + 100;
		
			for(local i = 0; i < main.len(); i++){
				if("type" in main[i]){
					main[i].toggle(false);
				}else{
					main[i].visible = false;
				}
			}
		}
	}
	
	function getMode(){
		return selectedMode
	}
	
	function setFirstButtonName(name){
		if(name == "" && name != "null"){
			main[1].Update("U¿yj");
		}else{
			main[1].Update(name);
		}
	}
	
	function getData(){
		return currData;
	}
	
	function setData(data){
		actionPanel.currData = data
	}
	
	function getInput(){
		return main[6].realtext;
	}
	
	function getPositionBackground(){
		return main[0].getPosition()
	}
	
	function getSizeBackground(){
		return main[0].getSize()
	}	
	
	function show(mode,position){
		if(actionPanel.isOpen){
			local count = 0;
			main[0].setPosition(position.x,position.y-(0.3*PPI()))
			for(local i = 0; i < main.len(); i++){
				if(showModeGuiList[mode].find(i) != null){
					if("type" in main[i]){
						if(i == 4 && !guiValidate.getAccess("INVENTORY","OPEN_DROPPANEL"))
							continue;
					
						if(i == 6){
							main[i] = MyInput(position.x + (0.25*PPI()),position.y + ((2.6*count)*PPI()) + (0.25*PPI()),7 * PPI(),2.5 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA", "THIN_FRAME.TGA",0,7,[226, 201, 180])
							main[7].setPosition(position.x + (1*PPI()),position.y + ((2.6*count)*PPI()) + (0.75*PPI()))
						}else{
							if(i != 7)
								main[i].setPosition(position.x + (0.25*PPI()),position.y + ((2.6*count)*PPI()) + (0.25*PPI()))
						}
						main[i].toggle(true);
						if(i != 7 && i != 8)
							count++;
					}else{
						main[i].visible = true;
					}
				}
			}
			count++;
			main[0].setSize(7.5 * PPI(),((2.6*count)*PPI()) + (1*PPI()));
		}
	}
	
	function onMouseDown(mouseBtn){
		if(mouseBtn == MOUSE_BUTTONLEFT){
			if(actionPanel != null){
				if(actionPanel.isOpen){
					local cursor = getCursorPosition();
					for(local i = 0; i < actionPanel.main.len(); i++){
						if("type" in actionPanel.main[i]){
							if(actionPanel.main[i].texture != null && actionPanel.main[i].texture.visible){
								if(actionPanel.main[i].isClick(cursor.x,cursor.y)){
									if(actionPanel.main[i] == actionPanel.main[1]){ // Zaloz
										callEvent("onEquipItem",actionPanel.currData);
										//actionPanel.start(false);	
										callEvent("onActionClose")
									}else if(actionPanel.main[i] == actionPanel.main[2]){ // Zdejmij
										callEvent("onUnequipItem",actionPanel.currData);
										//actionPanel.start(false);
										callEvent("onActionClose")
									}else if(actionPanel.main[i] == actionPanel.main[3]){ // WeŸ
										callEvent("onTakeItem",actionPanel.currData);
										//actionPanel.start(false);
										callEvent("onActionClose")
									}else if(actionPanel.main[i] == actionPanel.main[4]){ // Wyrzuæ
										callEvent("onDropItem",actionPanel.currData);
										//actionPanel.start(false);	
										callEvent("onActionClose")
									}else if(actionPanel.main[i] == actionPanel.main[5]){ // Przenieœ
										callEvent("onMoveItem",actionPanel.currData);
										//actionPanel.start(false);
										callEvent("onActionClose")
									}else if(actionPanel.main[i] == actionPanel.main[6]){ // Input
										actionPanel.main[i].setActive(true);
										actionPanel.currInput = 1;	
										//callEvent("onActionClose")
									}else if(actionPanel.main[i] == actionPanel.main[8]){ // Zamknij
										//actionPanel.start(false);	
										callEvent("onActionClose")
									}
								}else{
									if(actionPanel.main[i] == actionPanel.main[6]){ // Input
										actionPanel.checkEmptyInputText();
										actionPanel.main[i].setActive(false);
										actionPanel.currInput = -1;									
									}							
								}
							}
						}
					}
				}else{
					if(inventory.iconPressed != false){
						inventory.connectItem()
					}				
				}
			}
		}
	}
	
	function isClickInput(x,y){
		if(actionPanel.isOpen){
			if(actionPanel.main[6].isClick(x,y))
				return true;
			
		}
		return false;
	}

	function checkEmptyInputText(){
		if(actionPanel.currInput != -1){
			main[7].toggle(false);
		}else{
			if(main[6].realtext == ""){
				if(selectedMode != "" && showModeGuiList[selectedMode].find(7) != null){
					main[7].toggle(true);
				}else{
					main[7].toggle(false);
				}
			}else{
				main[7].toggle(false);
			}	
		}
	}

    function onRender(){
		if(actionPanel != null){
			if(actionPanel.isOpen){
				actionPanel.checkEmptyInputText()
				
				local cursor = getCursorPosition();
				for(local i = 0; i < actionPanel.main.len(); i++){
					if("type" in actionPanel.main[i]){
						if(actionPanel.main[i].texture != null && actionPanel.main[i].texture.visible){
							if(actionPanel.main[i].isClick(cursor.x,cursor.y)){
								if(actionPanel.main[i].getTexture() == "LONG_BUTTON_OFF.TGA"){
									actionPanel.main[i].setTexture("LONG_BUTTON_ON.TGA");
									Sounds.Play("CHANGE_TIK");
								}								
							}else{
								if(actionPanel.main[i].getTexture() == "LONG_BUTTON_ON.TGA"){
									actionPanel.main[i].setTexture("LONG_BUTTON_OFF.TGA");
								}							
							}
						}
					}
				}
			}
		}
	}
	
	function onActionClose(){
		actionPanel.cooldownuse = getTickCount() + 200;
		if(actionPanel.isOpen)
			actionPanel.start(false);	
	}
	
	function getUseCooldown(){
		return actionPanel.cooldownuse;
	}

	function onKeyInput(key,character){
		if(actionPanel != null){
		
			if(actionPanel.isOpen){
				if(actionPanel.currInput != -1){
					if(allowOnlyNum(key) && allowKeysSpecial(character.tochar())){
						actionPanel.main[6].addLetter(character.tochar());
					}
					if(key == KEY_BACK){
						actionPanel.main[6].delLetter(1);
					}
					actionPanel.main[6].updText();
					if(actionPanel.selectedMode == "TRADE_BUY" || actionPanel.selectedMode == "TRADE_SELL") 
						globalPanel.updateValueItem()
				}	
			}
		}
	}
}
actionPanel <- ActionPanel();

addEventHandler("onKeyInput", actionPanel.onKeyInput.bindenv(ActionPanel));
addEventHandler("onMouseDown", actionPanel.onMouseDown.bindenv(ActionPanel));
addEventHandler("onRender", actionPanel.onRender.bindenv(ActionPanel));
addEventHandler("onActionClose", actionPanel.onActionClose.bindenv(ActionPanel));
//addEventHandler("onPacket", groups.onPacket.bindenv(Groups));