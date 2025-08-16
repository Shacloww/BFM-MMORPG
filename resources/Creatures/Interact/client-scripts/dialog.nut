/*

	Developed by Retrok
	
*/
local dialogData = {};
local otherDialogData = {};

class DialogPanel{

	isOpen = false;
	main = null;
	delay = -1;
	begin = 0;
	labelCount = 1;
	selectedId = [-1,-1];
	isHide = false;
	pressedStripe = false;
	actualIndex = null;
	actualName = null;
	actualMode = null;
	actualId = -1;
	additionalData = null;
	offCancel = false;

    constructor(){
		GUI();
    }
	
	function GUI(){
		guiValidate.registerMenu("DIALOG",this)
	
		main = [
			Texture(19.5*PPI(),63*PPI(),44*PPI(),17*PPI(),"SKILL_BAR.TGA"),
			MyButton2(61 * PPI(),64.5 * PPI(),2 * PPI(),2.5 * PPI(),0,"MINI_ARROW_TOP2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			
			MyStripe(61 * PPI(),67.1 * PPI(),2 * PPI(),6 * PPI(), 1.5 * PPI(), 0.8 * PPI(), "SCROLL_FRAME.TGA", "MID_BUTTON_VERT.TGA"),
			
			MyButton2(61 * PPI(),73.25 * PPI(),2 * PPI(),2.5 * PPI(),0,"MINI_ARROW_BOT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2(61 * PPI(),76 * PPI(),2 * PPI(),2.5 * PPI(),0,"MINI_EXIT_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
		]
		
	}
	
	function open(npcId, mode, empty = false){
		local packet = Packet(PacketId.DIALOG_LOADDATA);
		packet.writeInt32(npcId);
		packet.writeString(mode);
		packet.writeBool(empty);
		packet.send(RELIABLE);
	}
	
	function loadBasicDialog(index,isEmpty,fillbasic){
		(index != "null") ? start(true, (isEmpty == true) ? true : false) : start(false);
		
		local isEmptyDialog = (dialogData.len() != 0) ? false : true;
		
		if(fillbasic && index != "null"){
			local data = AI.Interact.Get(index);
			if("dlgbasic" in data){
				foreach(id, dialog in data.dlgbasic){
					local newId = dialogData.len()
					//print("new: "+newId)
					if("character" in dialog){
						local basic = Utils.randomNumber(0, dialog.character.len()-1)
					
						if(basic in dialog.character){
							local reglvl = ("requiredLevel" in dialog) ? dialog.requiredLevel : 1;
							if(Player.Statistics[1] >= reglvl){
								basic = dialog.character[basic];
								dialogData[newId] <- [];
								local message = basic[0];
								local test = getlenFromWidth(basic[0],main[0].getSize().width -(6*PPI()),2)
								foreach(ids, datas in test){
									dialogData[newId].append(Draw(0,0,message.slice(0, datas)));
									message = message.slice(datas);
									dialogPanel.labelCount++;
								}
								
								otherDialogData[newId] <- {oldId = id, pin = Texture(0,0,1.5*PPI(),1.5*PPI(),"LITTLE_ROUND_FRAME2_ELITE.TGA"), fot = Texture(0,0,38.5*PPI(),0.25*PPI(),"ENERGY_LINE.TGA"), ident = index, additionalindex = -1};
							}
						}
					}
				}
			}
		}	
		if(!isHide)
			updateCharacterDialog();		
	}
	
	function Add(text,index,additionalindex = -1){
		local id = dialogData.len();
		dialogData[id] <- [];
		local message = text;		
		local test = getlenFromWidth(text,main[0].getSize().width -(6*PPI()),2)
		foreach(ids, datas in test){
			dialogData[id].append(Draw(0,0,message.slice(0, datas)));
			message = message.slice(datas);
			dialogPanel.labelCount++;
			//print("old: "+id);
		}
		
		
		local cancelClose = Quest_logic.isCallEvent(dialogPanel.actualIndex,index,additionalindex,"cancelClose", "NPC");
		if(cancelClose == true)
			offCancel = true;

			
		otherDialogData[id] <- {pin = Texture(0,0,1.5*PPI(),1.5*PPI(),"LITTLE_ROUND_FRAME2_ELITE.TGA"), fot = Texture(0,0,38.5*PPI(),0.25*PPI(),"ENERGY_LINE.TGA"), ident = index, additionalindex = additionalindex};
		if(!isHide)
			updateCharacterDialog();
	}
	
	function clearQuests(){
		dialogData = {};
		otherDialogData = {};	
		labelCount = 1;	
	}
	
	function updateBeginDialog(){
		local rpos = main[2].getSliderPosition();
		local size = main[2].getSize();
		local pos = main[2].getPosition(); 
	  
		local pt = ceil(((rpos[1]-pos[1]))/(size[1]/(dialogData.len()/1)));
		scrollDialog(pt);
	}	
	
	function scrollDialog(value){
		local len = dialogPanel.labelCount - 5;
		
		if(value == begin)
			return;
		
		if (len < 0) len = 0;
		
		begin = value;

		if(begin < 0){
			begin = 0;
		}else if(begin > len){
			begin = len;
		}
		
		dialogPanel.updateCharacterDialog();
	}	
	
	function onMouseWheel(value){
		if(value == 1)
			value = 0.5;
			
		if(value == -1)
			value = -0.5;
		
		if(dialogPanel.isOpen && !dialogPanel.isHide){
			local txtBGpos = dialogPanel.main[0].getPosition();
			local txtBGsize = dialogPanel.main[0].getSize();
			local cursor = getCursorPosition();
			if (cursor.x >= txtBGpos.x && cursor.x <= txtBGpos.x + txtBGsize.width && cursor.y >= txtBGpos.y && cursor.y <= txtBGpos.y + txtBGsize.height){
			
				local rpos = dialogPanel.main[2].getSliderPosition();
				local size = dialogPanel.main[2].getSize();
				local pos = dialogPanel.main[2].getPosition();
				local posY = rpos[1] -= (value * PPI());
				if(posY >= pos[1] + 0.1*PPI() && posY <= pos[1]+size[1] - 0.65*PPI()){
					dialogPanel.main[2].setSliderPosition(rpos[0],posY);
					dialogPanel.updateBeginDialog();
				}
				
			}
		}	
	}		
	
	function updateCharacterDialog(){
		local countLabel = 0;
		local countVisible = 0;
		local border = 0;
		foreach(dId, dDat in dialogData){
			local showBorder = false;
			local countFirstId = 0;
			foreach(id, text in dDat){
				if(id + countLabel >= begin){
					countVisible++;
					countFirstId++;
					if(countVisible <= 4){
						local calcheight = text.height + (0.10 * PPI());
					
						text.setPosition(22*PPI(),(63 *PPI()) + (calcheight*countVisible) + border);
						text.visible = true;
						text.top();
						text.color.set(226, 201, 180);
						showBorder = true;
						
						if(countFirstId == 1){
							local textPos = text.getPosition();
							otherDialogData[dId].pin.setPosition(textPos.x - (2*PPI()),textPos.y + (0.10*PPI()))
							otherDialogData[dId].pin.top();
							otherDialogData[dId].pin.visible = true;
						}
					}else{
						text.visible = false;
						otherDialogData[dId].fot.visible = false;
						otherDialogData[dId].pin.visible = false;
					}
				}else{
					text.visible = false;
					otherDialogData[dId].fot.visible = false;
					otherDialogData[dId].pin.visible = false;
				}
				countLabel++;
			}
			if(showBorder){
				local last = dDat[dDat.len()-1];
				local lastPos = last.getPosition();
				local lastHeight = last.height + (0.5 * PPI());
				otherDialogData[dId].fot.visible = true;
				otherDialogData[dId].fot.setPosition(lastPos.x, lastPos.y + lastHeight)
			}
			border += (1.25*PPI());
		}
	}
	
	function start(toggle, hide = false){
		if(offCancel && toggle == false)
			return
	
		local equ = toggle ? false : true;
	
		isOpen = toggle;
		setFreeze(toggle);
		setCursorVisible(toggle);
		disableAllControls(equ);
		Camera.movementEnabled = equ;	
		
		pressedStripe = false;
		
		hud.toggle(equ);
		Chat.toggle(equ)
		
		begin = 0;
		selectedId = [-1,-1];

		
		if(toggle){
			local rpos = main[2].getSliderPosition();
			main[2].setSliderPosition(rpos[0],67.4 * PPI());					
			setCursorPosition(8192/2, 8192/2);		
			guiValidate.setOpen("DIALOG");
			CameraManager.startDialogCamera(true)
			
			actualId = getFocusNpc()
			
		}else{
			guiValidate.setOpen(null);
			dialogData = {};
			otherDialogData = {};
			CameraManager.startDialogCamera(false)
			isHide = false;
			labelCount = 1;		
			callEvent("onDialogClose");
			callEvent("onHideTalk");
			actualIndex = null;
			actualName = null;
			actualMode = null;
			actualId = -1;
			additionalData = null;
			offCancel = false;
		}
		if(hide == false)
			mainDialog(toggle);
	}
	
	function mainDialog(toggle){
		for(local i = 0; i < main.len(); i++){
			if("type" in main[i]){
				main[i].toggle(toggle);
			}else{
				main[i].visible = toggle;
			}
		}

		if(main[0].visible == true)
			updateCharacterDialog();		
	}
	
	function hide(toggle,no = true){
		isHide = toggle;
		if(no){
			hud.toggle(toggle);
			Chat.toggle(toggle);
		}
		mainDialog(!toggle);
		if(toggle == false){
			updateCharacterDialog()
			//callEvent("onDialogClose");
		}else{
			foreach(dId, dDat in dialogData){
				foreach(id, text in dDat){
					text.visible = false;
					otherDialogData[dId].fot.visible = false;
					otherDialogData[dId].pin.visible = false;
				}
				otherDialogData[dId].fot.visible = false;
			}		
		}		
	}
	
	function onRender(){
		if(dialogPanel != null){
			if(dialogPanel.isOpen && !dialogPanel.isHide){
				local cursor = getCursorPosition();
				
				if(dialogPanel.main[4].isClick(cursor.x,cursor.y)){
					if(dialogPanel.main[4].getTexture() != "MINI_EXIT.TGA"){
						dialogPanel.main[4].setTexture("MINI_EXIT.TGA");
						Sounds.Play("CHANGE_TIK");
					}
				}else{
					dialogPanel.main[4].setTexture("MINI_EXIT_T.TGA");
				}
				if(dialogPanel.main[1].isClick(cursor.x,cursor.y)){
					if(dialogPanel.main[1].getTexture() != "MINI_ARROW_TOP2.TGA"){
						dialogPanel.main[1].setTexture("MINI_ARROW_TOP2.TGA");
						Sounds.Play("CHANGE_TIK");
					}
				}else{
					dialogPanel.main[1].setTexture("MINI_ARROW_TOP2_T.TGA");
				}
				if(dialogPanel.main[3].isClick(cursor.x,cursor.y)){
					if(dialogPanel.main[3].getTexture() != "MINI_ARROW_BOT2.TGA"){
						dialogPanel.main[3].setTexture("MINI_ARROW_BOT2.TGA");
						Sounds.Play("CHANGE_TIK");
					}
				}else{
					dialogPanel.main[3].setTexture("MINI_ARROW_BOT2_T.TGA");
				}				
				
				local bqPos = dialogPanel.main[0].getPosition()
				local bqSize = dialogPanel.main[0].getSize()
				foreach(dId, dDat in dialogData){
					if(dialogPanel.selectedId[0] != -1 && dialogPanel.selectedId[1] != -1){
						if(!dialogPanel.isClickDialog(cursor,dialogPanel.selectedId)){
							foreach(color in dialogData[dialogPanel.selectedId[0]]){
								color.color.set(226, 201, 180);
							}
							dialogPanel.selectedId = [-1,-1];
						}
					}

					foreach(dId, dDat in dialogData){
						if(dialogPanel.isClickDialog(cursor,[dId,dDat])){
							if(dialogPanel.selectedId[0] != dId){
								dialogPanel.selectedId = [dId,dDat];
								foreach(color in dialogData[dId]){
									color.color.set(255, 255, 255);
								}
							}							
						}
					}
				}
				
				if(isMouseBtnPressed(MOUSE_BUTTONLEFT)){
					local size = dialogPanel.main[2].getSize();
					local pos = dialogPanel.main[2].getPosition();
					if (cursor.x >= pos[0] && cursor.x <= pos[0]+size[0] && cursor.y >= pos[1] + 1.1*PPI() && cursor.y <= pos[1]+size[1] - 0.05*PPI()){
						dialogPanel.pressedStripe = true;
						local rpos = dialogPanel.main[2].getSliderPosition();
						dialogPanel.main[2].setSliderPosition(rpos[0],cursor.y - 0.90*PPI());
					}
					if(dialogPanel.pressedStripe != false){
						if (cursor.y >= pos[1] + 1.1*PPI() && cursor.y <= pos[1]+size[1] - 0.05*PPI()){
							if(dialogData.len() != 0){
								local rpos = dialogPanel.main[2].getSliderPosition();
								dialogPanel.main[2].setSliderPosition(rpos[0],cursor.y - 0.90*PPI());
								dialogPanel.updateBeginDialog();
							}
						}
					}
				}else{
					dialogPanel.pressedStripe = false;
				}					
			}
		}
	}
	
	function onKeyDown(key){
		if(dialogPanel != null){
			if(key == hotKeys.key_interact){
				if(Player.LogedIn){
					if(chatInputIsOpen())
						return;
					local fokus = getFocusNpc();
					if(!dialogPanel.isOpen && fokus != -1 && fokus >= getMaxSlots()){
						if(getPlayerWeaponMode(heroId) == 0){
							if(guiValidate.getOpen() == null){
								dialogPanel.open(fokus,"NPC", true)
							}
						}
					}
				}
			}
		}
	}
	
	function isClickDialog(cursor,dd = [-1, -1]){
		local bqPos = dialogPanel.main[0].getPosition()
		local bqSize = dialogPanel.main[0].getSize()
		if(dd[0] in dialogData){
			local first = dialogData[dd[0]][0].getPosition();
			local last = dialogData[dd[0]][dd[1].len()-1].getPosition();
			if(cursor.x > bqPos.x && cursor.x < bqPos.x + (bqSize.width - (5 * PPI())) && cursor.y > first.y && cursor.y < last.y + (1.9*PPI())){
				return true;
			}else{
				return false;
			}
		}else{
			return false;
		}		
	}

	function onMouseDown(mouseBtn){
		if(mouseBtn == MOUSE_BUTTONLEFT){
			if(dialogPanel != null){
				if(dialogPanel.isOpen && !dialogPanel.isHide){
					local cursor = getCursorPosition();
					local bqPos = dialogPanel.main[0].getPosition()
					local bqSize = dialogPanel.main[0].getSize()

					foreach(dId, dDat in dialogData){
						if(dialogPanel.isClickDialog(cursor,[dId,dDat])){
							if(otherDialogData[dId].additionalindex == -1){
								
								local oldId = otherDialogData[dId].oldId;
								local data = AI.Interact.Get(otherDialogData[dId].ident);
								if("type" in data.dlgbasic[oldId]){
									if(data.dlgbasic[oldId].type == "TRADE"){
										TradeDialog.Load(otherDialogData[dId].ident,data.dlgbasic[oldId]);
									}else if(data.dlgbasic[oldId].type == "LEARN"){
										LearnDialog.Load(otherDialogData[dId].ident,data.dlgbasic[oldId]);
									}else if(data.dlgbasic[oldId].type == "CRAFTING"){
										CraftingDialog.Load(otherDialogData[dId].ident,data.dlgbasic[oldId]);
									}else if(data.dlgbasic[oldId].type == "STORAGE"){
										StorageDialog.Load(otherDialogData[dId].ident,data.dlgbasic[oldId]);
									}else if(data.dlgbasic[oldId].type == "EXPAND"){
										ExpandDialog.Load(otherDialogData[dId].ident,data.dlgbasic[oldId]);
									}else if(data.dlgbasic[oldId].type == "TELEPORT"){
										TeleportDialog.Load(otherDialogData[dId].ident,data.dlgbasic[oldId]);
									}else if(data.dlgbasic[oldId].type == "AUCTION"){
										AuctionDialog.Load(otherDialogData[dId].ident,data.dlgbasic[oldId]);
									}else if(data.dlgbasic[oldId].type == "HIDE"){
										dialogPanel.start(false);
									}
								}
							}else{						
								//local creature_data = AI.Data.Get(dialogPanel.actualIndex)
								//if(creature_data != null){
								
								
									local quest = Quest.Get(dialogPanel.actualMode,dialogPanel.actualIndex,otherDialogData[dId].ident)
									if(quest != null){
										local message = quest.step[otherDialogData[dId].additionalindex].Dialog.character[0][0];
										
										local completeData = clone quest.step[otherDialogData[dId].additionalindex].Dialog;
										completeData.actualIndex <- dialogPanel.actualIndex;
										completeData.questIndex <- otherDialogData[dId].ident;
										completeData.questAdditionalIndex <- otherDialogData[dId].additionalindex;
										
										talk_DialogPanel.show({Tittle = getPlayerName(heroId), Text = message, Action = "SUCCESS", Data = completeData, Begins = "character"});
									
									}
								//}		
								dialogPanel.selectedId = [-1,-1];
								dialogPanel.hide(true,false);
								return;
								
							}
						}
					}

					if(dialogPanel.main[1].isClick(cursor.x,cursor.y)){ //Up
						dialogPanel.onMouseWheel(0.5)
					}
					if(dialogPanel.main[3].isClick(cursor.x,cursor.y)){ // Down
						dialogPanel.onMouseWheel(-0.5)
					}
					
					if(dialogPanel.main[4].isClick(cursor.x,cursor.y)){ // Down
						//Stopped bywaj
						dialogPanel.start(false);
					}					
				}
			}
		}
	}
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.DIALOG_FILLBASIC:
				dialogPanel.loadBasicDialog(packet.readString(),packet.readBool(),packet.readBool())
			break;
			case PacketId.DIALOGFILLBASICDATA:
				local mode = packet.readString();
				local index = packet.readString();
				if(mode == "OBJECT")
					index = index.tointeger();
				
				dialogPanel.actualIndex = index
				dialogPanel.actualMode = mode;
				//actualName = "lel";			
			break;
		}
	}

}

dialogPanel <- DialogPanel();
addEventHandler("onMouseDown", dialogPanel.onMouseDown.bindenv(DialogPanel));
addEventHandler("onRender", dialogPanel.onRender.bindenv(DialogPanel));
addEventHandler("onKeyDown", dialogPanel.onKeyDown.bindenv(DialogPanel));
addEventHandler("onPacket", dialogPanel.onPacket.bindenv(DialogPanel));
addEventHandler("onMouseWheel", dialogPanel.onMouseWheel.bindenv(DialogPanel));