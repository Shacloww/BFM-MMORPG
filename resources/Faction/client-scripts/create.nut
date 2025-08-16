/*

	Developed by Retrok
	
*/
local herbslist = {};


class CreateFaction{
	main = null;
	isOpen = false;
	currinput = -1;
	selectstripe = -1;
	selectherb = -1;
	errorTimer = null;
	cooldowncreate = 0

	constructor(){
		for(local i = 1; i < 22; i++){
			local convname = "F_HERB"+i+".TGA";
			herbslist[i] <- MyButton2(0,0,4 * PPI(),4 * PPI(),0,convname,"FONT_OLD_10_WHITE_HI.TGA","")
		}
		GUI()
	}
	
	function GUI(){
		cooldowncreate = time();
	
		guiValidate.registerMenu("FACTIONCREATE",this)
	
		main = [
			Texture(10 * PPI(),15 * PPI(),64 * PPI(),55 * PPI(),"BIG_BAR.TGA"),
			MyButton2(17 * PPI(),12 * PPI(),50.5 * PPI(),7 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_20_WHITE_HI.TGA","Formularz stworzenia klanu",[226, 201, 180]),
			MyText(12 * PPI(),20.5 * PPI(),22 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Nazwa klanu",[226, 201, 180]),
			MyInput(12 * PPI(),23 * PPI(),22 * PPI(),3 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA", "THIN_FRAME.TGA",20.25 * PPI(),19),
			MyText(12 * PPI(),26.5 * PPI(),22 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Skrót klanu",[226, 201, 180]),
			MyInput(12 * PPI(),29 * PPI(),22 * PPI(),3 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA", "THIN_FRAME.TGA",20.25 * PPI(),3),
			MyText(12 * PPI(),32.5 * PPI(),22 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Kolor (RGB)",[226, 201, 180]),
			MyStripe(12 * PPI(), 35.5 * PPI(), 22 * PPI(), 2 * PPI(), 2 * PPI(), 2 * PPI(), "LONG_LINE.TGA", "OPTION_BUTTON.TGA", "ENERGY_LINE.TGA"),
			MyStripe(12 * PPI(), 38.5 * PPI(), 22 * PPI(), 2 * PPI(), 2 * PPI(), 2 * PPI(), "LONG_LINE.TGA", "OPTION_BUTTON.TGA", "ENERGY_LINE.TGA"),
			MyStripe(12 * PPI(), 41.5 * PPI(), 22 * PPI(), 2 * PPI(), 2 * PPI(), 2 * PPI(), "LONG_LINE.TGA", "OPTION_BUTTON.TGA", "ENERGY_LINE.TGA"),		
			MyText(12 * PPI(),44.5 * PPI(),22 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Opis klanu",[226, 201, 180]),
			MyInput(12 * PPI(),47 * PPI(),22 * PPI(),21 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA", "THIN_FRAME.TGA",20.25 * PPI(),256,[226, 201, 180],0.88,0.8),			

			MyText(36 * PPI(),20.5 * PPI(),35 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Herb klanu",[226, 201, 180]),
			Texture(40 * PPI(),23 * PPI(),25 * PPI(),40 * PPI(),"RED_VERT_PANEL.TGA")

			MyStripe(65 * PPI(), 25.15 * PPI(), 1.7 * PPI(), 35.8 * PPI(), 1.39 * PPI(), 3 * PPI(), "SCROLL_FRAME.TGA", "MID_BUTTON_VERT.TGA"),	//[7]
			MyButton2(65 * PPI(),23.4 * PPI(),1.7 * PPI(),1.7 * PPI(),0,"MINI_ARROW_TOP2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2(65 * PPI(),61 * PPI(),1.7 * PPI(),1.7 * PPI(),0,"MINI_ARROW_BOT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			
			MyButton2(40 * PPI(),64*PPI(),27 * PPI(),4 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Stwórz",[226, 201, 180]),
			MyButton2(70.85 * PPI(),16 * PPI(),2 * PPI(),2.5 * PPI(),0,"MINI_EXIT_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
		]
	}
	
	function showHerbList(toggle){
		local countLabel = 0;
		local count = 0;
		foreach(hid, herb in herbslist){
			if("type" in herb){
				herb.setPosition((42+(4.25*countLabel)) * PPI(),(25+(4.5*count)) * PPI(),false)
				herb.toggle(toggle);
				herb.setAlphaTxt(100);
			}
			countLabel++
			
			if(countLabel >= 5){
				count++;
				countLabel = 0;
			}
		}
	}
	
	function addError(id,text){
		if(createFaction.errorTimer != null){
			//killTimer(createFaction.errorTimer);
			//createFaction.errorTimer = null;
			//createFaction.restoreTextLabels();
		}
		
		createFaction.main[id].Update(text);
		createFaction.main[id].setColor(255,0,0)
		
		createFaction.errorTimer = setTimer(function(){
			createFaction.errorTimer = null;
			createFaction.restoreTextLabels();
		}, 5000, 1);		
	}
	
	function restoreTextLabels(){
		createFaction.main[2].Update("Nazwa klanu")
		createFaction.main[2].setColor(226, 201, 180)
		
		createFaction.main[4].Update("Tag klanu")
		createFaction.main[4].setColor(226, 201, 180)

		createFaction.main[10].Update("Opis klanu")
		createFaction.main[10].setColor(226, 201, 180)		
		
		createFaction.main[12].Update("Herb klanu")
		createFaction.main[12].setColor(226, 201, 180)

		createFaction.main[17].Update("Stwórz")
		createFaction.main[17].setColor(226, 201, 180)			
	}
	
	function start(toggle){
		setGui(toggle)
		isOpen = toggle
		hud.toggle(!toggle);
		Chat.toggle(!toggle)
		currinput = -1
		selectherb = -1
		setStripeDefaultPosition();
		selectstripe = -1;
		createFaction.restoreTextLabels();
		for(local i = 0; i < main.len(); i++){
		
			if("type" in main[i]){
				main[i].toggle(toggle);
				
				if(main[i].type == "myInput"){
					createFaction.main[i].setTxtColor(255, 255, 255);
					createFaction.main[i].setActive(false);		
				}
				
			}else{
				main[i].visible = toggle;
			}
		}		
	
		if(toggle){
			main[11].setResponsive(true)
		
			setCursorPosition(8192/2, 8192/2);
			local rpos = main[14].getSliderPosition();
			main[14].setSliderPosition(rpos[0],25.65 * PPI());		
		
			Sounds.Play("OPEN_TIK");
			guiValidate.setOpen("FACTIONCREATE")
		}else{
			Sounds.Play("CLOSE_TIK");
			guiValidate.setOpen(null)
			for(local i = 0; i < main.len(); i++){
				if("type" in main[i]){
					if(main[i].type == "myInput"){
						main[i].realtext = "";
						main[i].updText();
					}
				}
			}
		}
		showHerbList(toggle);
	}
	
	function onMouseDown(mouseBtn){
		if(createFaction != null){
			if(Player.LogedIn){	
				if(createFaction.isOpen){
					local cursor = getCursorPosition();
					if(mouseBtn == MOUSE_BUTTONLEFT){
						for(local i = 0; i < createFaction.main.len(); i++){
							if("type" in createFaction.main[i]){
								if(createFaction.main[i].type == "myInput"){
									if(createFaction.main[i].isClick(cursor.x,cursor.y)){
										if(createFaction.currinput != i){
											if(createFaction.currinput != -1){
												createFaction.main[createFaction.currinput].setTxtColor(255, 255, 255);
												createFaction.main[createFaction.currinput].setActive(false);											
											}	
												
											createFaction.main[i].setTxtColor(167, 143, 121);
											createFaction.main[i].setActive(true);
											createFaction.currinput = i;
											Sounds.Play("CHANGE_TIK");	
										}else{
											createFaction.main[i].setTxtColor(255, 255, 255);
											createFaction.main[i].setActive(false);
											createFaction.currinput = -1;
											Sounds.Play("CHANGE_TIK");											
										}
									}
								}
							}
							if(createFaction.main[i] == createFaction.main[17]){						
								if(createFaction.main[i].isClick(cursor.x,cursor.y)){ // Accept
									local description = (createFaction.main[11].realtext.len() >= 20) ? true : false;
									local name = (createFaction.main[3].realtext.len() >= 5) ? true : false;
									local tag = (createFaction.main[5].realtext.len() >= 2) ? true : false;
									local herb = (createFaction.selectherb != -1) ? true : false;
									
									createFaction.restoreTextLabels();
									
									if(!description)
										createFaction.addError(10,"Opis wymaga min 20 znaków");
										
									if(!name)
										createFaction.addError(2,"Nazwa wymaga min 5 znaków");

									if(!tag)
										createFaction.addError(4,"Tag wymaga min 2 znaki");

									if(!herb)
										createFaction.addError(12,"Wybierz herb!");										
									
									if(description && name && tag && herb){
										if(time() >= createFaction.cooldowncreate){
											local color = createFaction.main[6].getColor();
										
											local packet = Packet(PacketId.FACTION_CREATE);
											packet.writeString(createFaction.main[3].realtext)
											packet.writeString(createFaction.main[5].realtext)
											packet.writeString(createFaction.main[11].realtext)
											packet.writeUInt8(createFaction.selectherb)
											packet.writeUInt8(color[0])
											packet.writeUInt8(color[1])
											packet.writeUInt8(color[2])
											
											packet.send(RELIABLE);
											
											createFaction.cooldowncreate = time() + 5;
										}
									}
								}
							}
							if(createFaction.main[i] == createFaction.main[18]){						
								if(createFaction.main[i].isClick(cursor.x,cursor.y)){ // Exit
									createFaction.start(false)
								}
							}							
						}
						
					
						foreach(id,data in herbslist){
							if(data.isClick(cursor.x,cursor.y)){
								if(createFaction.selectherb != id){
									if(createFaction.selectherb != -1)
										herbslist[createFaction.selectherb].setAlphaTxt(100);
								
									createFaction.selectherb = id
									data.setAlphaTxt(255);
								}else{
									data.setAlphaTxt(100);
									createFaction.selectherb = -1
								}
							}else{
								//if(createFaction.selectherb == id){
								//	data.setAlphaTxt(100);
								//	createFaction.selectherb = -1
								//}
							}
						}
					}
				}
			}
		}
	}
	
	function setColorRGB(id){
	  local rpos = createFaction.main[id].getSliderPosition();
	  local size = createFaction.main[id].getSize();
	  local pos = createFaction.main[id].getPosition(); 
	  local color = createFaction.main[6].getColor();
	  if(id == 7){
		local pt = ceil(((rpos[0]-pos[0]))/(size[0]/255));
		createFaction.main[6].setColor(pt.tointeger(),color[1],color[2]);
	  }else if(id == 8){
		local pt = ceil(((rpos[0]-pos[0]))/(size[0]/255));
		createFaction.main[6].setColor(color[0],pt.tointeger(),color[2]);
	  }else if(id == 9){
		local pt = ceil(((rpos[0]-pos[0]))/(size[0]/255));
		createFaction.main[6].setColor(color[0],color[1],pt.tointeger());
	  }
	}	
	
	function setStripeDefaultPosition(){
		for(local i = 0; i < createFaction.main.len(); i++){
			if("type" in createFaction.main[i] && createFaction.main[i].type == "myStripe"){
				createFaction.main[i].setDefPosition();
			}
		}
		createFaction.main[6].setColor(255,255,255);
	}
	
	function onRender(){
		if(createFaction != null){
			if(createFaction.isOpen){
				local cursor = getCursorPosition();
				for(local i = 0; i < createFaction.main.len(); i++){
					if(createFaction.main[i] == createFaction.main[18]){
						if(createFaction.main[i].isClick(cursor.x,cursor.y)){
							if(createFaction.main[i].getTexture() != "MINI_EXIT.TGA"){
								createFaction.main[i].setTexture("MINI_EXIT.TGA");
								Sounds.Play("CHANGE_TIK");
							}
						}else{
							createFaction.main[i].setTexture("MINI_EXIT_T.TGA");
						}				
					}
					if(createFaction.main[i] == createFaction.main[17]){
						if(createFaction.main[i].isClick(cursor.x,cursor.y)){
							if(createFaction.main[i].getTexture() != "LONG_BUTTON_ON.TGA"){
								createFaction.main[i].setTexture("LONG_BUTTON_ON.TGA");
								Sounds.Play("CHANGE_TIK");
							}
						}else{
							createFaction.main[i].setTexture("LONG_BUTTON_OFF.TGA");
						}				
					}					
					if(isMouseBtnPressed(MOUSE_BUTTONLEFT)){
						if(i >= 7 && i <= 9){
							local size = createFaction.main[i].getSize();
							local pos = createFaction.main[i].getPosition();
							if (cursor.x >= pos[0] + 1*PPI() && cursor.x <= pos[0]+size[0] - 1*PPI() && cursor.y >= pos[1] && cursor.y <= pos[1]+size[1]){
								if(createFaction.selectstripe == -1){
									local rpos = createFaction.main[i].getSliderPosition();
									createFaction.main[i].setSliderPosition(cursor.x - 0.90*PPI(), rpos[1]);
									createFaction.setColorRGB(i)
									createFaction.selectstripe = i;
								}
							}
							if(createFaction.selectstripe != -1){
								if (cursor.x >= pos[0] + 1*PPI() && cursor.x <= pos[0]+size[0] - 1*PPI()){
									local rpos = createFaction.main[createFaction.selectstripe].getSliderPosition();
									createFaction.main[createFaction.selectstripe].setSliderPosition(cursor.x - 0.90*PPI(), rpos[1]);
									createFaction.setColorRGB(createFaction.selectstripe)
								}
							}							
						}
					}else{
						createFaction.selectstripe = -1;
					}
				}
			}
		}
	}
	
	function onKeyInput(key, character){
		if(createFaction != null){
			if(createFaction.isOpen){
				if(createFaction.currinput != -1){
					if(key == KEY_BACK){
						createFaction.main[createFaction.currinput].delLetter(1);
						return;
					}				
				
					if(allowKeys(key) || allowKeysSpecial(character.tochar())){
						if(createFaction.currinput != 11 && !allowKeysSpecial(character.tochar())){

						}else{
							createFaction.main[createFaction.currinput].addLetter(character.tochar());
						}
					}

					
					//createFaction.main[createFaction.currinput].updText();					
					//return
				}
			
				if(key == hotKeys.key_faction){
					if(guiValidate.getOpen() == null || guiValidate.getOpen() == "FACTIONCREATE"){
						if(createFaction.currinput == -1)
							createFaction.start(false);
					}
				}
			}
		}
	}	
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.FACTION_OPENCREATEPANEL:
				createFaction.start(true);
			break;	
			
			case PacketId.FACTION_CREATEERROR:
				createFaction.restoreTextLabels();
				local text = packet.readString();
				if(text == "SUCCESS"){
					createFaction.start(false);
					local packet = Packet(PacketId.FACTION_OPENPANEL)
					packet.send(RELIABLE);					
					return;
				}
				
				createFaction.addError(17,text);
			break;
		}
	}
}

createFaction <- CreateFaction();
addEventHandler("onPacket", createFaction.onPacket.bindenv(CreateFaction));
addEventHandler("onKeyInput", createFaction.onKeyInput.bindenv(CreateFaction));
addEventHandler("onMouseDown", createFaction.onMouseDown.bindenv(CreateFaction));
addEventHandler("onRender", createFaction.onRender.bindenv(CreateFaction));