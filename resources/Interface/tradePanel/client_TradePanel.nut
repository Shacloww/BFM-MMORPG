/*

	Recio :D

	Blokada
	
	PLAYER_TRADE_ITEM_ADD,
	PLAYER_TRADE_ITEM_REMOVE,
	PLAYER_TRADE_ITEM_UPDATE,
	PLAYER_TRADE_BUTTON_ACCEPT,
	PLAYER_TRADE_BUTTON_CANCEL,	
*/
local TradePanel_cooldown = time();

class TradePanel {
	isOpen = false;
	isOpenQuantity = false;
	main = null;
	slots = null;
	selectedSlot = null;
	amountpanel = null;
	constructor(){
		GUI();
	}
	
	function GUI(){
		//guiValidate.registerMenu("TRADE",this)
	
		main = {
			[0] = Texture(24 * PPI(),30 * PPI(),32 * PPI(),23 * PPI(),"BIG_BAR.TGA"),
			[1] = MyButton2(32.5 * PPI(),27 * PPI(),15 * PPI(),7 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_20_WHITE_HI.TGA","HANDEL"),
			[2] = MyButton2(24 * PPI(),50 * PPI(),17 * PPI(),3 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[3] = MyButton2(39 * PPI(),50 * PPI(),17.5 * PPI(),3 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[4] = MyButton2(37.5 * PPI(),34.5 * PPI(),5 * PPI(),7.5 * PPI(),0,"TRADE_FRAME_ACCEPT_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[5] = MyButton2(37.5 * PPI(),42.5 * PPI(),5 * PPI(),7.5 * PPI(),0,"TRADE_FRAME_EXIT_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
		}
		main[1].setColor(226, 201, 180);
		
		slots = {
			buyer = {
				[0] = MyItem(((4.1*0)+26)*PPI(),34.5*PPI(),2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", "", "EMPTY_SLOT", "FRAME_EMPTY.TGA",2*PPI()),
				[1] = MyItem(((4.1*1)+26)*PPI(),34.5*PPI(),2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", "", "EMPTY_SLOT", "FRAME_EMPTY.TGA",2*PPI()),
				[2] = MyItem(((4.1*2)+26)*PPI(),34.5*PPI(),2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", "", "EMPTY_SLOT", "FRAME_EMPTY.TGA",2*PPI()),
				
				[3] = MyItem(((4.1*0)+26)*PPI(),39.7*PPI(),2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", "", "EMPTY_SLOT", "FRAME_EMPTY.TGA",2*PPI()),
				[4] = MyItem(((4.1*1)+26)*PPI(),39.7*PPI(),2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", "", "EMPTY_SLOT", "FRAME_EMPTY.TGA",2*PPI()),
				[5] = MyItem(((4.1*2)+26)*PPI(),39.7*PPI(),2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", "", "EMPTY_SLOT", "FRAME_EMPTY.TGA",2*PPI()),
				
				[6] = MyItem(((4.1*0)+26)*PPI(),44.9*PPI(),2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", "", "EMPTY_SLOT", "FRAME_EMPTY.TGA",2*PPI()),
				[7] = MyItem(((4.1*1)+26)*PPI(),44.9*PPI(),2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", "", "EMPTY_SLOT", "FRAME_EMPTY.TGA",2*PPI()),
				[8] = MyItem(((4.1*2)+26)*PPI(),44.9*PPI(),2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", "", "EMPTY_SLOT", "FRAME_EMPTY.TGA",2*PPI()),
			},
			you = {
				[0] = MyItem(((4.1*0)+43.75)*PPI(),34.5*PPI(),2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", "", "EMPTY_SLOT", "FRAME_EMPTY.TGA",2*PPI()),
				[1] = MyItem(((4.1*1)+43.75)*PPI(),34.5*PPI(),2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", "", "EMPTY_SLOT", "FRAME_EMPTY.TGA",2*PPI()),
				[2] = MyItem(((4.1*2)+43.75)*PPI(),34.5*PPI(),2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", "", "EMPTY_SLOT", "FRAME_EMPTY.TGA",2*PPI()),
				
				[3] = MyItem(((4.1*0)+43.75)*PPI(),39.7*PPI(),2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", "", "EMPTY_SLOT", "FRAME_EMPTY.TGA",2*PPI()),
				[4] = MyItem(((4.1*1)+43.75)*PPI(),39.7*PPI(),2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", "", "EMPTY_SLOT", "FRAME_EMPTY.TGA",2*PPI()),
				[5] = MyItem(((4.1*2)+43.75)*PPI(),39.7*PPI(),2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", "", "EMPTY_SLOT", "FRAME_EMPTY.TGA",2*PPI()),
				
				[6] = MyItem(((4.1*0)+43.75)*PPI(),44.9*PPI(),2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", "", "EMPTY_SLOT", "FRAME_EMPTY.TGA",2*PPI()),
				[7] = MyItem(((4.1*1)+43.75)*PPI(),44.9*PPI(),2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", "", "EMPTY_SLOT", "FRAME_EMPTY.TGA",2*PPI()),
				[8] = MyItem(((4.1*2)+43.75)*PPI(),44.9*PPI(),2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", "", "EMPTY_SLOT", "FRAME_EMPTY.TGA",2*PPI()),					
			},
			input = {
				[0] = Texture(24 * PPI(),53 * PPI(),32 * PPI(),4 * PPI(),"LIL_BAR.TGA"),
				[1] = MyInput(24.5 * PPI(),53.5 * PPI(),13.5 * PPI(),3 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA", "NAME_FRAME_MID_READY.TGA",0,25),
				[2] = MyButton2(38.35 * PPI(),53.5 * PPI(),8 * PPI(),3 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Akceptuj"),
				[3] = MyButton2(47 * PPI(),53.5 * PPI(),8 * PPI(),3 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Anuluj"),
			},
			curr = {
				Input = -1,
				Item = null,
				Slot = -1,
			},
		}
	}
	
	function start(togg, focus = -1){
		isOpen = togg;
		selectedSlot = null;
		for(local i = 0; i < main.len(); i++){
			if("type" in main[i])
				main[i].toggle(togg);
			else
				main[i].visible = togg;
		}
		
		for(local i = 0; i < slots.input.len(); i++){
			if(("type" in slots.input[i]) && slots.input[i].type == "myInput"){
				slots.input[i].realtext = "";
				slots.input[i].setActive(false);
				slots.input[i].updText();
			} 
			if("type" in slots.input[i]){
				slots.input[i].toggle(false);
			}else{
				slots.input[i].visible = false;
			}
		}
		
		for(local i = 0; i < slots.you.len(); i++){
			slots.you[i].addMyItemData(null);
			slots.you[i].ittext("");
			slots.you[i].leveltext("");
			slots.you[i].setItem("EMPTY_SLOT");
			slots.you[i].toggleItem(togg,false);
		}
				
		for(local i = 0; i < slots.buyer.len(); i++){
			slots.buyer[i].addMyItemData(null);
			slots.buyer[i].ittext("");
			slots.buyer[i].leveltext("");
			slots.buyer[i].setItem("EMPTY_SLOT");		
			slots.buyer[i].toggleItem(togg,false)
		}
		
	
		if(togg){
			main[4].setTxtColor(100,100,100);
			//guiValidate.setOpen("TRADE");
			if(!inventory.isOpen || inventory.invOption != 15) 
				inventory.start(true, 2);
			
			main[3].Update(getPlayerName(heroId));
			main[2].Update(getPlayerName(focus));
			
			guiValidate.addAccess("DIALOG","INV_CLOSE",false)
			guiValidate.addAccess("DIALOG","INV_STOPPANEL",false)			
			
			guiValidate.addAccess("INVENTORY","OPEN_DROPPANEL",false)
			guiValidate.addAccess("INVENTORY","INTERACT_ITEM",false)
			guiValidate.addAccess("INVENTORY","ADD_CRYSTAL",false)
			guiValidate.addAccess("CHAT","ADD_ITEM",false)
			guiValidate.addAccess("SLOTBAR","ADD_ITEM",false)
		}else{
		
			guiValidate.clearAccess("DIALOG","INV_STOPPANEL")
			guiValidate.clearAccess("DIALOG","INV_CLOSE")
			inventory.start(false);
			guiValidate.clearAccess("INVENTORY","ALL");
			guiValidate.clearAccess("CHAT","ADD_ITEM");
			guiValidate.clearAccess("SLOTBAR","ADD_ITEM");
			showQuantityPanel(false);
		}
	}

	function showQuantityPanel(togg){
	
		for(local i = 0; i < slots.input.len(); i++){
			if(("type" in slots.input[i]) && slots.input[i].type == "myInput"){
				slots.input[i].realtext = "";
				slots.input[i].setActive(false);
				slots.input[i].updText();
			} 
			if("type" in slots.input[i]){
				slots.input[i].toggle(togg);
			}else{
				slots.input[i].visible = togg;
			}
		}
		
		if(togg){
			//Todo
		}else{
			slots.curr.Input = -1;
			slots.curr.Item = null;
			slots.curr.Slot = null;
		}
		
		isOpenQuantity = togg;
	}
	
	function addItemToTrade(itId, count){
		local _id = -1;
		local cursor = getCursorPosition();
		
		for(local i = 0; i < slots.you.len(); i++){
			if(slots.you[i].type == "myItem"){
				if(slots.you[i].isClick(cursor.x,cursor.y)){
					_id = i;
					
					i = slots.you.len();
				}
			}
		}
		
		if(_id == -1)
			return;	
	
		//showQuantityPanel(true);
	
		local count = actionPanel.getInput();
		
		if(count == "")
			count = "1";
			
		if(typeof(count) != "integer")
			count = count.tointeger();
		

		local packet = Packet(PacketId.PLAYER_TRADE_ITEM_ADD);
		packet.writeInt32(itId)
		packet.writeInt8(_id)
		packet.writeInt32(count)
		packet.send(RELIABLE)	
	}
	
	function totalItemsCount(){
		local count = 0;
		for(local i = 0; i < slots.you.len(); i++){
			if(slots.you[i].type == "myItem"){
				if(slots.you[i].isEmpty == false)
					count++;
			}
		}
		for(local i = 0; i < slots.buyer.len(); i++){
			if(slots.buyer[i].type == "myItem"){
				if(slots.buyer[i].isEmpty == false)
					count++;
			}
		}
		return count;
	}
	
	function updateItem(pid,instance,amount,parameters,slot){
		//print(pid+" "+instance+" "+amount+" "+parameters+" "+slot);
		parameters = (parameters != "") ? JSONParser.parse(parameters) : {};
		if(pid == heroId){
			slots.you[slot].setItem(getItemInstanceFromIndex(instance))
			slots.you[slot].addMyItemData(parameters)
			slots.you[slot].setCountText(amount.tostring());
			slots.you[slot].toggleItem(true,true)
		}else{
			slots.buyer[slot].setItem(getItemInstanceFromIndex(instance))
			slots.buyer[slot].addMyItemData(parameters)
			slots.buyer[slot].setCountText(amount.tostring());	
			slots.buyer[slot].toggleItem(true,true)				
		}
	}
	
	function removeItem(pid,slot){
		if(pid == heroId){
			tradePanel.slots.you[slot].addMyItemData(null);
			tradePanel.slots.you[slot].ittext("");
			tradePanel.slots.you[slot].leveltext("");
			tradePanel.slots.you[slot].setItem("EMPTY_SLOT");		
			tradePanel.slots.you[slot].toggleItem(true,true)	
		}else{
			tradePanel.slots.buyer[slot].addMyItemData(null);
			tradePanel.slots.buyer[slot].ittext("");
			tradePanel.slots.buyer[slot].leveltext("");
			tradePanel.slots.buyer[slot].setItem("EMPTY_SLOT");
			tradePanel.slots.buyer[slot].toggleItem(true,true)	
		}
	}
	
	function showInformation(text,color){
		talk_DialogPanel.show({Tittle = "Handel", Text = text, Action = "ERROR", Color = color});
	}
	
	function onRender(){
		if(tradePanel != null){
			if(tradePanel.isOpen){
				local cursor = getCursorPosition();
				if(tradePanel.selectedSlot != null && tradePanel.selectedSlot.isClick(cursor.x,cursor.y) == false){
					tradePanel.selectedSlot.bgtexture("FRAME_EMPTY.TGA");
					tradePanel.selectedSlot = null;
				}				
				
				for(local i = 0; i < 9; i++){
					if(tradePanel.slots.you[i].isClick(cursor.x,cursor.y)){
						if(tradePanel.selectedSlot != tradePanel.slots.you[i]){
							tradePanel.selectedSlot = tradePanel.slots.you[i]
							tradePanel.slots.you[i].bgtexture("FRAME_GREEN_EMPTY.TGA");
						}
						local data = tradePanel.slots.you[i].getMyItemData();
						inventory.showDescription(tradePanel.slots.you[i],Daedalus.index(tradePanel.slots.you[i].textureName),("owner" in data) ? data.owner : "",("crystals" in data) ? data.crystals : {},true, ("attainability" in data) ? data.attainability : null);
						inventory.updateDescription();						
					}else if(tradePanel.slots.buyer[i].isClick(cursor.x,cursor.y)){
						if(tradePanel.selectedSlot != tradePanel.slots.buyer[i]){
							tradePanel.selectedSlot = tradePanel.slots.buyer[i]
							tradePanel.slots.buyer[i].bgtexture("FRAME_RED_EMPTY.TGA");
						}
						local data = tradePanel.slots.buyer[i].getMyItemData();
						inventory.showDescription(tradePanel.slots.buyer[i],Daedalus.index(tradePanel.slots.buyer[i].textureName),("owner" in data) ? data.owner : "",("crystals" in data) ? data.crystals : {},true, ("attainability" in data) ? data.attainability : null);
						inventory.updateDescription();						
					}
				}
				
				if(tradePanel.main[4].isClick(cursor.x,cursor.y)){
					if(tradePanel.main[4].getTexture() == "TRADE_FRAME_ACCEPT_T.TGA"){
						tradePanel.main[4].setTexture("TRADE_FRAME_ACCEPT.TGA");
					}
				}else{
					if(tradePanel.main[4].getTexture() == "TRADE_FRAME_ACCEPT.TGA"){
						tradePanel.main[4].setTexture("TRADE_FRAME_ACCEPT_T.TGA");
					}				
				}
				
				if(tradePanel.main[5].isClick(cursor.x,cursor.y)){
					if(tradePanel.main[5].getTexture() == "TRADE_FRAME_EXIT_T.TGA"){
						tradePanel.main[5].setTexture("TRADE_FRAME_EXIT.TGA");
					}
				}else{
					if(tradePanel.main[5].getTexture() == "TRADE_FRAME_EXIT.TGA"){
						tradePanel.main[5].setTexture("TRADE_FRAME_EXIT_T.TGA");
					}				
				}
				
				if(tradePanel.isOpenQuantity){
					for(local i = 0; i < tradePanel.slots.input.len(); i++){
						if(("type" in tradePanel.slots.input[i]) && tradePanel.slots.input[i].type == "myButton"){
							if(tradePanel.slots.input[i].isClick(cursor.x,cursor.y)){ //Akceptuj
								if(tradePanel.slots.input[i].getTexture() != "LONG_BUTTON_ON.TGA"){
									tradePanel.slots.input[i].setTexture("LONG_BUTTON_ON.TGA");
									Sounds.Play("CHANGE_TIK");
								}	
							}else{
								tradePanel.slots.input[i].setTexture("LONG_BUTTON_OFF.TGA");
							}
						}
					}
				}
			}
		}
	}
	
	function onKeyInput(key,character){
		if(tradePanel != null){
			if(isKeyPressed(hotKeys.key_interact) == true && key == hotKeys.key_trade){
				if(!tradePanel.isOpen){
					if(Player.LogedIn && getFocusNpc() != -1 && getPlayerWeaponMode(heroId) == 0){
						if(time() >= TradePanel_cooldown){
							local packet = Packet(PacketId.PLAYER_TRADE_TRYOPEN)
							packet.writeInt16(getFocusNpc());
							packet.send(RELIABLE);
							TradePanel_cooldown = time() + 1;
						}
					}
				}
			}
			
			if(tradePanel.isOpen && tradePanel.isOpenQuantity){
				if(tradePanel.slots.curr.Input != -1){
					if(allowOnlyNum(key) && allowKeysSpecial(character.tochar())){
						tradePanel.slots.input[1].addLetter(character.tochar(key));
					}
					if(key == KEY_BACK){
						tradePanel.slots.input[1].delLetter(1);
					}
					tradePanel.slots.input[1].updText();
				}		
			}			
		}
	}

	function onMouseDown(mouseBtn){
		if(tradePanel != null){
			if(mouseBtn == MOUSE_BUTTONLEFT){
				if(tradePanel.isOpen){
					local cursor = getCursorPosition();
					if(tradePanel.isOpenQuantity){
						tradePanel.slots.input[1].setActive(false);
						tradePanel.slots.curr.Input = -1;					
						for(local i = 0; i < tradePanel.slots.input.len(); i++){
							if(("type" in tradePanel.slots.input[i]) && tradePanel.slots.input[i].isClick(cursor.x,cursor.y)){
								if(tradePanel.slots.input[i] == tradePanel.slots.input[1]){ // Input
									tradePanel.slots.input[i].setActive(true);
									tradePanel.slots.curr.Input = 1;
								}else if(tradePanel.slots.input[i] == tradePanel.slots.input[2]){ // Accept
									local rel = tradePanel.slots.input[1].realtext;
									if((rel).tointeger() > 0){
										if(tradePanel.slots.curr.Item != null && tradePanel.slots.curr.Slot != null){
											local packet = Packet(PacketId.PLAYER_TRADE_ITEM_ADD);
											packet.writeInt32(tradePanel.slots.curr.Item)
											packet.writeInt8(tradePanel.slots.curr.Slot)
											packet.writeInt32(rel.tointeger())
											packet.send(RELIABLE)
										}
									}else{
										//blad Iloœæ
										this.showInformation("Minimalna iloœæ wynosi 1!",[255, 0, 0]);
									}
									tradePanel.showQuantityPanel(false);
								}else if(tradePanel.slots.input[i] == tradePanel.slots.input[3]){ // Cancel
									tradePanel.showQuantityPanel(false);
								}
							}
						}
					}else{
						if(tradePanel.main[4].isClick(cursor.x,cursor.y)){
							if(tradePanel.totalItemsCount() > 0){
								if(time() >= TradePanel_cooldown){
									local packet = Packet(PacketId.PLAYER_TRADE_BUTTON_ACCEPT)
									packet.send(RELIABLE);
									TradePanel_cooldown = time() + 1;
								}
							}
						}
						if(tradePanel.main[5].isClick(cursor.x,cursor.y)){
							if(time() >= TradePanel_cooldown){
								local packet = Packet(PacketId.PLAYER_TRADE_BUTTON_CANCEL)
								packet.send(RELIABLE);	
								TradePanel_cooldown = time() + 1;
							}						
						}					
					}
				}
			}else if(mouseBtn == MOUSE_BUTTONRIGHT){
				if(tradePanel.isOpen){
					local cursor = getCursorPosition();
					if(!tradePanel.isOpenQuantity){			
						for(local i = 0; i < 9; i++){
							if(tradePanel.slots.you[i].isClick(cursor.x,cursor.y)){
								if(tradePanel.slots.you[i].isClick(cursor.x,cursor.y)){
									if(time() >= TradePanel_cooldown){
										if(tradePanel.slots.you[i].textureName != "EMPTY_SLOT"){
											local packet = Packet(PacketId.PLAYER_TRADE_ITEM_REMOVE);
											packet.writeInt8(i)
											packet.send(RELIABLE);
										}
										TradePanel_cooldown = time() + 1;
									}
								}
							}
						}	
					}
				}
			}
		}
	}
	
	function onDropElement(cursor,element,count){
		if(tradePanel != null){
			if(tradePanel.isOpen){
				if(guiValidate.getAccess("TRADE","ADD_TRADE")){
					local tradebgPos = tradePanel.main[0].getPosition();
					local tradebgSize = tradePanel.main[0].getSize();		
					if(cursor.x > tradebgPos.x && cursor.x < tradebgPos.x + tradebgSize.width && cursor.y > tradebgPos.y && cursor.y < tradebgPos.y + tradebgSize.height){
						tradePanel.addItemToTrade(element,count)					
					}
				}
			}
		}
	}
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.PLAYER_TRADE_ITEM_UPDATE:
				tradePanel.updateItem(packet.readInt16(),packet.readInt32(),packet.readInt32(),packet.readString(),packet.readInt8())
			break;
			case PacketId.PLAYER_TRADE_ITEM_UPDATEREMOVE:
				TradePanel.removeItem(packet.readInt16(),packet.readInt8());
			break;
			case PacketId.PLAYER_TRADE_SEND_INFO:
				tradePanel.showInformation(packet.readString(),[packet.readInt16(),packet.readInt16(),packet.readInt16()]);
			break;
			case PacketId.PLAYER_TRADE_OPEN:
				tradePanel.start(true, packet.readInt16());
			break;
			case PacketId.SEND_HL_TO_TRADE:
				local ownergroup = packet.readInt16();
			
				Chat.addMessageWithHyperLink(255, 54, 54,"Otrzyma³eœ zaproszenie do handlu od: "+getPlayerName(ownergroup)+" kliknij w poni¿sz¹ wiadomoœæ aby zaakceptowaæ lub wpisz /handel akceptuj",{
					name = "tradejoin",
					params = [heroId],
				},"ALL")				
			break;
			case PacketId.PLAYER_TRADE_CLOSE:
				tradePanel.start(false);
			break;
			case PacketId.PLAYER_TRADE_BUTTON_CHANGE:
				local isAccept = packet.readBool();
				if(isAccept){
					tradePanel.main[4].setTxtColor(55,255,55);
				}else{
					tradePanel.main[4].setTxtColor(100,100,100);
				}
			break;
		}
	}	
}

tradePanel <- TradePanel();
addEventHandler("onKeyInput", tradePanel.onKeyInput.bindenv(TradePanel));
addEventHandler("onRender", tradePanel.onRender.bindenv(TradePanel));
addEventHandler("onMouseDown", tradePanel.onMouseDown.bindenv(TradePanel));
addEventHandler("onDropElement", tradePanel.onDropElement.bindenv(TradePanel));
addEventHandler("onPacket", tradePanel.onPacket.bindenv(TradePanel));

eventFromHyperLink["tradejoin"] <- function(pid){
	local packet = Packet(PacketId.PLAYER_TRADE_JOIN)
	packet.send(RELIABLE);
}