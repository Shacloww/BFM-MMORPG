class OptionsPanel{
	isOpen = false;
	options = null;
	optionsmode = null;
	header = null;
	selected = -1;
	selectedHeader = -1;
	buttonDefault = null;
	genDelay = -1;
	begin = 0;
	isPressedStripe = false;
	cooldownStart = 0;

    constructor(){
		GUI();
    }
	
	function GUI(){
		guiValidate.registerMenu("OPTIONS",this)
	
		buttonDefault = MyButton2(35 * PPI(),(22.25+(3*14)) * PPI(),16 * PPI(),2.5 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","domyœlne ustawienia") 
	
		cooldownStart = time();
		
		
       options = [
			Texture(28 * PPI(),18 * PPI(),30 * PPI(),50 * PPI(),"BIG_BAR.TGA"), // [0]
			MyButton2(30 * PPI(),15 * PPI(),26 * PPI(),7 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_20_WHITE_HI.TGA","OPCJE"), // [1]
			MyButton2(25 * PPI(),(30.5+(5.5*0)) * PPI(),3 * PPI(),5 * PPI(),0,"MINI_OPTION_HEADER_GAME.TGA","FONT_OLD_10_WHITE_HI.TGA",""), // [2]
			MyButton2(25 * PPI(),(30.5+(5.5*1)) * PPI(),3 * PPI(),5 * PPI(),0,"MINI_OPTION_HEADER_MUSIC.TGA","FONT_OLD_10_WHITE_HI.TGA",""), // [3]
			MyButton2(25 * PPI(),(30.5+(5.5*2)) * PPI(),3 * PPI(),5 * PPI(),0,"MINI_OPTION_HEADER_ACCOUNT.TGA","FONT_OLD_10_WHITE_HI.TGA",""), // [4]
			MyButton2(25 * PPI(),(30.5+(5.5*3)) * PPI(),3 * PPI(),5 * PPI(),0,"MINI_OPTION_HEADER_HOTKEYS.TGA","FONT_OLD_10_WHITE_HI.TGA",""), // [5]
			MyButton2(28.5 * PPI(),64.5 * PPI(),2 * PPI(),2.5 * PPI(),0,"MINI_ARROW_LEFT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""), // [6]
			MyStripe(55.5 * PPI(), 23.75 * PPI(), 1.7 * PPI(), 41.1 * PPI(), 1.39 * PPI(), 3 * PPI(), "SCROLL_FRAME.TGA", "MID_BUTTON_VERT.TGA"),	//[7]
			MyButton2(55.5 * PPI(),22.1 * PPI(),1.7 * PPI(),1.7 * PPI(),0,"MINI_ARROW_TOP2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2(55.5 * PPI(),64.7 * PPI(),1.7 * PPI(),1.7 * PPI(),0,"MINI_ARROW_BOT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			Texture(30.25 * PPI(),21.5 * PPI(),25.25 * PPI(),46 * PPI(),"RED_VERT_PANEL.TGA"), // [8]			
       ];
	   
	   local musicLobby = (LocalStorage.getItem("option_Soundtrack") != null && LocalStorage.getItem("option_Soundtrack") == true) ? "ON" : "OFF";
	   local music = (LocalStorage.getItem("option_Music") != null && LocalStorage.getItem("option_Music") == true) ? "ON" : "OFF";
	   local audioEffects = (LocalStorage.getItem("option_AudioEffects") != null && LocalStorage.getItem("option_AudioEffects") == true) ? "ON" : "OFF";
	   local chatvisible = (LocalStorage.getItem("option_ChatVisible") != null && LocalStorage.getItem("option_ChatVisible") == true) ? "Poka¿" : "Ukryj"; 
	   local hotbarvisible = (LocalStorage.getItem("option_HudbarVisible") != null && LocalStorage.getItem("option_HudbarVisible") == true) ? "Poka¿" : "Ukryj"; 
	   
	   local musicGame = (isMusicSystemDisabled()) ? "ON" : "OFF"; 

	   
	   
	      
	   optionsmode = {
			["GAME"] = {
			
				[0] = [
					MyText(31.5 * PPI(), 0,null,0,"FONT_OLD_20_WHITE_HI.TGA","Ogólne:",[226, 201, 180]),
					-1,
				],		
				
				[1] = [
					MyButton2(31 * PPI(),0,23.25 * PPI(),4 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Chat: "+chatvisible),
					-1,
				],

				[2] = [
					MyButton2(31 * PPI(),0,23.25 * PPI(),4 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Pasek wyboru: "+hotbarvisible),
					-1,
				],	
				
				[3] = [
					MyButton2(31 * PPI(),0,23.25 * PPI(),4 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Tryb PVP: OFF"),
					-1,
				],	

				[4] = [
					MyButton2(31 * PPI(),0,23.25 * PPI(),4 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Prywatne wiadomoœci: OFF"),
					-1,
				],				
			},
			["SOUNDS"] = {
			
				[0] = [
					MyText(31.5 * PPI(), 0,null,0,"FONT_OLD_20_WHITE_HI.TGA","SERWER:",[226, 201, 180]),
					-1,
				],
				
				[1] = [
					MyButton2(31 * PPI(),0,23.25 * PPI(),4 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Muzyka w Lobby: "+musicLobby),
					-1,
				],				
				
				[2] = [
					MyButton2(31 * PPI(),0,23.25 * PPI(),4 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Muzyka: "+music),
					-1,
				],

				[3] = [
					MyButton2(31 * PPI(),0,23.25 * PPI(),4 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Efekty dŸwiêkowe: "+audioEffects),
					-1,
				],
				

				[4] = [
					[ // Inline group
						MyText(32 * PPI(), 0,null,0,"FONT_OLD_10_WHITE_HI.TGA","G³oœnoœæ muzyki:", [255, 255, 255]),
						MyStripe(43 * PPI(), 0, 11 * PPI(), 2 * PPI(), 2 * PPI(), 2 * PPI(), "LONG_LINE.TGA", "OPTION_BUTTON.TGA", "ENERGY_LINE.TGA"),
					],
				],

				[5] = [
					[ // Inline group
						MyText(32 * PPI(), 0,null,0,"FONT_OLD_10_WHITE_HI.TGA","G³oœnoœæ efektów:", [255, 255, 255]),
						MyStripe(43 * PPI(), 0, 11 * PPI(), 2 * PPI(), 2 * PPI(), 2 * PPI(), "LONG_LINE.TGA", "OPTION_BUTTON.TGA", "ENERGY_LINE.TGA"),
					],
					-1,
				],
				
				[6] = [
					MyText(31.5 * PPI(), 0,null,0,"FONT_OLD_20_WHITE_HI.TGA","GRA:",[226, 201, 180]),
					-1,
				],
				[7] = [
					MyButton2(31 * PPI(),0,23.25 * PPI(),4 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Muzyka: "+musicGame),
					-1,
				],
				
				[8] = [
					[ // Inline group
						MyText(32 * PPI(), 0,null,0,"FONT_OLD_10_WHITE_HI.TGA","G³oœnoœæ muzyki:", [255, 255, 255]),
						MyStripe(43 * PPI(), 0, 11 * PPI(), 2 * PPI(), 2 * PPI(), 2 * PPI(), "LONG_LINE.TGA", "OPTION_BUTTON.TGA", "ENERGY_LINE.TGA"),
					],
				],		
			},
			["ACCOUNT"] = {
				[0] = [
					MyText(31.5 * PPI(), 0,null,0,"FONT_OLD_20_WHITE_HI.TGA","Integracja:",[226, 201, 180]),
					-1,
				],	
				[1] = [
					MyButton2(31 * PPI(),0,23.5 * PPI(),3 * PPI(),0,"INVENTORY_FRAME_LITTLE_LONG_R.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
				],
				[2] = [
					[
						MyButton2(31 * PPI(),0,13 * PPI(),3 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","WYGENERUJ KOD"),
						MyButton2(44.5 * PPI(),0,10 * PPI(),3 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","KOPIUJ KOD"),
					]
				],
				/*
				[0] = [
					MyText(40 * PPI(), 0,16.5 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Po³¹cz konto z kontem discord, kod wpisz na kanale #integracja", [255, 255, 255], 0.88, 0.8),
					[ //Group Inline end
						MyButton2(40.5 * PPI(),0,15.5 * PPI(),3 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","WYGENERUJ KOD"),
						MyButton2(40.5 * PPI(),0,5.5 * PPI(), 3 * PPI(),0,"INVENTORY_FRAME_LITTLE_LONG_R.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
					], // Group inline end
					MyButton2(50.5 * PPI(),0,5.5 * PPI(),3 * PPI(),0,"INVENTORY_BUTTON.TGA","FONT_OLD_10_WHITE_HI.TGA","SKOPIUJ"),			
				],	
				*/
			},
			["HOTKEY"] = {
				//
				[0] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","TAB"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","ekwipunek"),					
					],
				],
				
				[1] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","ESC"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","escape panel"),				
					],
				],

				[2] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","B"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","statystyki"),				
					],
				],

				[3] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","M"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","mapa"),				
					],
				],

				[4] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","N"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","dziennik zadañ"),					
					],
				],				

				[5] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","C"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","postaæ"),				
					],
				],	
				
				[6] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","L-CTRL"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","interkacja"),				
					],
				],	
				
				[7] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","T"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","chat"),				
					],
				],
				
				[8] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","H"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","handel"),				
					],
				],				
				
				[9] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","G"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","grupa"),				
					],
				],					
				
				[10] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","F1"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","slot 1"),			
					],
				],	
				
				[11] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","F2"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","slot 2"),			
					],
				],	
				
				[12] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","F3"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","slot 3"),					
					],
				],
				
				[13] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","F4"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","slot 4"),				
					],
				],

				[14] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","F5"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","slot 5"),				
					],
				],

				[15] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","F6"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","slot 6"),				
					],
				],

				[16] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","F7"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","slot 7"),					
					],
				],
				
				[17] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","1"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","chat #1"),					
					],
				],
				
				[18] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","2"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","chat #2"),					
					],
				],	

				[19] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","3"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","chat #3"),					
					],
				],	

				[20] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","4"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","chat #4"),					
					],
				],	

				[21] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","5"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","chat #5"),					
					],
				],					

				[22] = [
					[ // Inline group
						MyButton2(35.5 * PPI(),0,6 * PPI(),2.5 * PPI(),0,"SKILL_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","Z"),
						MyText(41.5 * PPI(),0,9 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","sprint"),					
					],
				],	
				
			},
	   }; 	  
		this.updateSliderSerwerMusicVolume();
	}
	
	function updateOptionSetting(id,toggle){
		switch(id){
			case Option_Setting.PVP_MODE:
				local totext = (toggle) ? "ON" : "OFF";
			
				optionsPanel.optionsmode["GAME"][3][0].Update("Tryb PVP: "+totext)
			break;
			case Option_Setting.PRIVATE_MESSAGE:
				local totext = (toggle) ? "ON" : "OFF";
			
				optionsPanel.optionsmode["GAME"][4][0].Update("Prywatne wiadomoœci: "+totext)
			break;			
		
		}	
	}
	
	function updateSliderSerwerMusicVolume(){
		local ww = this.optionVolumeToPosition(this.optionsmode["SOUNDS"][4][0][1],getAudioVolume("Music"))
		local rpos = this.optionsmode["SOUNDS"][4][0][1].getSliderPosition();
		local pos = this.optionsmode["SOUNDS"][4][0][1].getPosition();
		
		this.optionsmode["SOUNDS"][4][0][1].setSliderPosition(pos[0] + ww, rpos[1]);		
	}
	
	function updateHotkeys(){
		optionsmode["HOTKEY"][0][0][0].Update(getKeyDesc(hotKeys.key_open_inventory))
		optionsmode["HOTKEY"][1][0][0].Update(getKeyDesc(hotKeys.key_open_exitpanel))
		optionsmode["HOTKEY"][2][0][0].Update(getKeyDesc(hotKeys.key_open_statistics))
		optionsmode["HOTKEY"][3][0][0].Update(getKeyDesc(hotKeys.key_open_map))
		optionsmode["HOTKEY"][4][0][0].Update(getKeyDesc(hotKeys.key_open_tasklog))
		optionsmode["HOTKEY"][5][0][0].Update(getKeyDesc(hotKeys.key_open_character))
		optionsmode["HOTKEY"][6][0][0].Update(getKeyDesc(hotKeys.key_interact))
		optionsmode["HOTKEY"][7][0][0].Update(getKeyDesc(hotKeys.key_open_chat))
		optionsmode["HOTKEY"][8][0][0].Update(getKeyDesc(hotKeys.key_trade))
		optionsmode["HOTKEY"][9][0][0].Update(getKeyDesc(hotKeys.key_invite_group))
		optionsmode["HOTKEY"][10][0][0].Update(getKeyDesc(hotKeys.key_hud_slot1))
		optionsmode["HOTKEY"][11][0][0].Update(getKeyDesc(hotKeys.key_hud_slot2))
		optionsmode["HOTKEY"][12][0][0].Update(getKeyDesc(hotKeys.key_hud_slot3))
		optionsmode["HOTKEY"][13][0][0].Update(getKeyDesc(hotKeys.key_hud_slot4))
		optionsmode["HOTKEY"][14][0][0].Update(getKeyDesc(hotKeys.key_hud_slot5))
		optionsmode["HOTKEY"][15][0][0].Update(getKeyDesc(hotKeys.key_hud_slot6))
		optionsmode["HOTKEY"][16][0][0].Update(getKeyDesc(hotKeys.key_hud_slot7))
		optionsmode["HOTKEY"][17][0][0].Update(getKeyDesc(hotKeys.key_chat_1))
		optionsmode["HOTKEY"][18][0][0].Update(getKeyDesc(hotKeys.key_chat_2))
		optionsmode["HOTKEY"][19][0][0].Update(getKeyDesc(hotKeys.key_chat_3))
		optionsmode["HOTKEY"][20][0][0].Update(getKeyDesc(hotKeys.key_chat_4))		
		optionsmode["HOTKEY"][21][0][0].Update(getKeyDesc(hotKeys.key_chat_5))		
		optionsmode["HOTKEY"][22][0][0].Update(getKeyDesc(hotKeys.key_sprint))		
	}
	
    function start(toggle, first = true){
        if(toggle){
            isOpen = true;
			begin = 0;
			
			local rpos = options[7].getSliderPosition();
			options[7].setSliderPosition(rpos[0],24 * PPI());			
			
            for(local i = 0; i < options.len(); i++){
				if("type" in options[i]){
					options[i].toggle(true);
				}else{
					options[i].visible = true;
				}
            }
			options[1].setColor(167, 143, 121);
			isPressedStripe = false;
			options[10].color.a = 65;
			options[6].setTexture("MINI_ARROW_LEFT2_T.TGA");
			selected = -1;
			selectedHeader = -1;
			buttonDefault.toggle(false);
			if(first){
				disableAllControls(false);
				Camera.movementEnabled = false;
				setCursorVisible(true);
				setCursorPosition(8192/2, 8192/2);
				//enableEvent_Render(true);
				setFreeze(true);
			}
            Sounds.Play("OPEN_TIK");
			guiValidate.setOpen("OPTIONS")
			startMode(true, "GAME")
        }else{
			isPressedStripe = false;
			
			clearOption();
			
			header = null;
            isOpen = false;
			begin = 0;
			buttonDefault.toggle(false);
            for(local i = 0; i < options.len(); i++){
				if("type" in options[i]){
					options[i].toggle(false);
				}else{
					options[i].visible = false;
				}
            }			
			
			selected = -1;
			selectedHeader = -1;
			
			if(first){
				disableAllControls(true);
				Camera.movementEnabled = true;
				setCursorVisible(false);
				//enableEvent_Render(false);
				setFreeze(false);
			}
            Sounds.Play("CLOSE_TIK");
			guiValidate.setOpen(null)
        }
    }
	
	function clearOption(){
		if(optionsPanel.header != null){
			for(local i = 0; i < optionsPanel.optionsmode[optionsPanel.header].len(); i++){
				foreach(objectid,object in optionsPanel.optionsmode[optionsPanel.header][i]){
					if(object != -1){
						if(!("type" in object)){
							foreach(nextobjectid, nextobject in object)
								nextobject.toggle(false);
						}else{
							object.toggle(false);
						}
					}
				}
			}
		}
	}
	
	function getHeaderOptionId(option){
		local value = -1
		switch(option){
			case "GAME":
				value = 2;
			break;
			case "SOUNDS":
				value = 3;
			break;
			case "ACCOUNT":
				value = 4;
			break;
			case "HOTKEY":
				value = 5;
			break;			
		}
		return value;
	}
	
	function startMode(toggle, option){
		if(toggle){
			header = option;
			selected = -1;
			
			cooldownStart = time() + 1;
			
			selectedHeader = getHeaderOptionId(option);
		
			if(header == "HOTKEY"){
				buttonDefault.toggle(true);
				updateHotkeys()
			}else{
				buttonDefault.toggle(false);
			}
			options[selectedHeader].setTxtColor(255,255,255);
			
			showList();
		}else{
			clearOption();
			header = null;
			selected = -1;
			selectedHeader = -1;
			buttonDefault.toggle(false);
		}
	}
	
	function syncHotKeys(string){
		if(string != "DEFAULT"){
			local keyList = split(string, ",");

			hotKeys.key_open_inventory = keyList[0].tointeger();
			hotKeys.key_open_exitpanel = keyList[1].tointeger();
			hotKeys.key_open_statistics = keyList[2].tointeger();
			hotKeys.key_open_map = keyList[3].tointeger();
			hotKeys.key_open_tasklog = keyList[4].tointeger();
			hotKeys.key_open_character = keyList[5].tointeger();
			hotKeys.key_interact = keyList[6].tointeger();
			hotKeys.key_open_chat = keyList[7].tointeger();
			hotKeys.key_trade = keyList[8].tointeger();
			hotKeys.key_invite_group = keyList[9].tointeger();
			hotKeys.key_hud_slot1 = keyList[10].tointeger();
			hotKeys.key_hud_slot2 = keyList[11].tointeger();
			hotKeys.key_hud_slot3 = keyList[12].tointeger();	
			hotKeys.key_hud_slot4 = keyList[13].tointeger();	
			hotKeys.key_hud_slot5 = keyList[14].tointeger();	
			hotKeys.key_hud_slot6 = keyList[15].tointeger();	
			hotKeys.key_hud_slot7 = keyList[16].tointeger();	
			hotKeys.key_chat_1 = keyList[17].tointeger();	
			hotKeys.key_chat_2 = keyList[18].tointeger();	
			hotKeys.key_chat_3 = keyList[19].tointeger();	
			hotKeys.key_chat_4 = keyList[20].tointeger();	
			hotKeys.key_chat_5 = keyList[21].tointeger();	
			hotKeys.key_sprint = keyList[22].tointeger();	
		}
	}
	
	function showList(){
		local count = 0;
		local count2 = 0;
		local count3 = 0;
		if(optionsPanel.header != null){
			for(local i = 0; i < optionsPanel.optionsmode[optionsPanel.header].len(); i++){
				foreach(objectid,object in optionsPanel.optionsmode[optionsPanel.header][i]){
					if(count2 >= optionsPanel.begin){
						if(object != -1){
							if(!("type" in object)){
								foreach(nextobjectid, nextobject in object){
									if(count <= 13){
										local pos = nextobject.getPosition();
										nextobject.setPosition(pos[0],(22.5+(3*(count+count3))) * PPI())
										nextobject.toggle(true);
										
										//if("type" in nextobject && "myStripe" in nextobject.type)
											this.updateSliderSerwerMusicVolume();
									}else{
										nextobject.toggle(false);
									}
								}
								count2++;
							}else{
								if(count <= 13){
									local pos1 = object.getPosition();
									object.setPosition(pos1[0],(22.5+(3*(count+count3))) * PPI())
									object.toggle(true);
								
									//if("type" in object && "myStripe" in object.type)
										this.updateSliderSerwerMusicVolume();								
								}else{
									object.toggle(false);
								}
								count2++;
							}	
						}else{
							//count2++;
							//count3++;
						}
						count++;
					}else{
						if(object != -1){
							if(!("type" in object)){
								foreach(nextobjectid, nextobject in object)
									nextobject.toggle(false);
								
							}else{
									object.toggle(false);
								
							}
							count2++;
						}
					}
				}
			}
		}
	}
	
	function scrollList(value){
		if(header == null)
			return;
	
		local addlen = 0;
		foreach(id, data in optionsPanel.optionsmode[optionsPanel.header]){
			addlen += data.len() - 1;
		}
		
		addlen -= 2;
	
		local len =  (addlen + optionsPanel.optionsmode[optionsPanel.header].len()) - 12;
		
		if(value == begin)
			return;
		
		if (len < 0) len = 0;
		
		begin = value;

		if(begin < 0){
			begin = 0;
		}else if(begin > len){
			begin = len;
		}
		
		optionsPanel.showList();	
	}
	
	function updateBegin(){
		if(optionsPanel.header == null)
			return;	
	
		local rpos = optionsPanel.options[7].getSliderPosition();
		local size = optionsPanel.options[7].getSize();
		local pos = optionsPanel.options[7].getPosition(); 

		local addlen = 0;
		foreach(id, data in optionsPanel.optionsmode[optionsPanel.header]){
			addlen += data.len() - 1;
		}
		

		addlen -= 2;		

		local pt = ceil(((rpos[1]-pos[1])-2*PPI())/(size[1]/(addlen + optionsPanel.optionsmode[optionsPanel.header].len())));
		optionsPanel.scrollList(pt);		
	}	

	function onRender(){
		if(optionsPanel != null){
			if(optionsPanel.isOpen){
				local cursor = getCursorPosition();
				
				for(local i = 2; i < optionsPanel.options.len()-5; i++){
					local color = optionsPanel.options[i].getTxtColor();
					if(optionsPanel.options[i].isClick(cursor.x,cursor.y)){
						if(color[0] != 255 && color[1] != 255 && color[2] != 255){
							Sounds.Play("CHANGE_TIK");
						}
						optionsPanel.options[i].setTxtColor(255,255,255);
					}else{
						if(i != optionsPanel.selectedHeader)
							optionsPanel.options[i].setTxtColor(150,150,150);
					}
				}
				
				if(optionsPanel.options[6].isClick(cursor.x,cursor.y)){
					if(optionsPanel.options[6].getTexture() != "MINI_ARROW_LEFT2.TGA"){
						optionsPanel.options[6].setTexture("MINI_ARROW_LEFT2.TGA");
						Sounds.Play("CHANGE_TIK");
					}
				}else{
					optionsPanel.options[6].setTexture("MINI_ARROW_LEFT2_T.TGA");
				}
				
				if(optionsPanel.options[8].isClick(cursor.x,cursor.y)){
					if(optionsPanel.options[8].getTexture() != "MINI_ARROW_TOP2.TGA"){
						optionsPanel.options[8].setTexture("MINI_ARROW_TOP2.TGA");
						Sounds.Play("CHANGE_TIK");
					}
				}else{
					optionsPanel.options[8].setTexture("MINI_ARROW_TOP2_T.TGA");
				}	

				if(optionsPanel.options[9].isClick(cursor.x,cursor.y)){
					if(optionsPanel.options[9].getTexture() != "MINI_ARROW_BOT2.TGA"){
						optionsPanel.options[9].setTexture("MINI_ARROW_BOT2.TGA");
						Sounds.Play("CHANGE_TIK");
					}
				}else{
					optionsPanel.options[9].setTexture("MINI_ARROW_BOT2_T.TGA");
				}					
				
				
				if(optionsPanel.header == "HOTKEY"){
					if(optionsPanel.buttonDefault.isClick(cursor.x,cursor.y)){
						if(optionsPanel.buttonDefault.getTexture() != "LONG_BUTTON_ON.TGA"){
							optionsPanel.buttonDefault.setTexture("LONG_BUTTON_ON.TGA")
							Sounds.Play("CHANGE_TIK");
						}
					}else{
						optionsPanel.buttonDefault.setTexture("LONG_BUTTON_OFF.TGA")
					}
				
					foreach(id,data in optionsPanel.optionsmode["HOTKEY"]){
						foreach(objectid,object in optionsPanel.optionsmode["HOTKEY"][id]){
							if(object != -1){
								if(!("type" in object)){
									foreach(nextobjectid, nextobject in object){
										if(nextobject.type == "myButton"){
											if(nextobject.isClick(cursor.x,cursor.y)){
												if(optionsPanel.selected != objectid+id){
													optionsPanel.selected = objectid+id;
												}
												nextobject.setColor(0,200,0)
											}else{
												if(optionsPanel.selected == objectid+id)
													optionsPanel.selected = -1;
												nextobject.setColor(255,255,255)
											}
										}
									}
								}else{
									if(object.type == "myButton"){
										if(object.isClick(cursor.x,cursor.y)){
											if(optionsPanel.selected != id){
												optionsPanel.selected = id;
											}
											object.setColor(0,200,0)
										}else{
											if(optionsPanel.selected == id)
												optionsPanel.selected = -1;
											object.setColor(255,255,255)
										}
									}							
								}
							}
						}
					}
				}
				
				if(optionsPanel.header == "SOUNDS"){	
					foreach(id,data in optionsPanel.optionsmode["SOUNDS"]){
						foreach(objectid,object in optionsPanel.optionsmode["SOUNDS"][id]){
							if(object != -1){
								local clickObject = null
								local clickId = null;
								if(!("type" in object)){
									foreach(nextobjectid, nextobject in object){
										if(nextobject.isClick(cursor.x,cursor.y)){
											
											clickObject = nextobject;
											clickId = id
											
										}
									}
								}else{
									if(object.type == "myButton"){
										if(object.isClick(cursor.x,cursor.y)){	
											
												clickObject = object;
												clickId = id
											
										}
									}
								}
								
								if(clickObject != null){
									if(isMouseBtnPressed(MOUSE_BUTTONLEFT)){
										switch(clickId){
											case 4:
												local size = clickObject.getSize();
												local pos = clickObject.getPosition();
												if (cursor.x >= pos[0] + 1*PPI() && cursor.x <= pos[0]+size[0] - 1*PPI() && cursor.y >= pos[1] && cursor.y <= pos[1]+size[1]){
													local rpos = clickObject.getSliderPosition();
													clickObject.setSliderPosition(cursor.x - 0.90*PPI(), rpos[1]);
													optionsPanel.saveAudioVolume(optionsPanel.optionSoundSlider(clickObject),"Music")
												}
	
											break;
											case 5:
												local size = clickObject.getSize();
												local pos = clickObject.getPosition();
												if (cursor.x >= pos[0] + 1*PPI() && cursor.x <= pos[0]+size[0] - 1*PPI() && cursor.y >= pos[1] && cursor.y <= pos[1]+size[1]){
													local rpos = clickObject.getSliderPosition();
													clickObject.setSliderPosition(cursor.x - 0.90*PPI(), rpos[1]);
													optionsPanel.saveAudioVolume(optionsPanel.optionSoundSlider(clickObject),"AudioEffects")
												}
	
											break;
										}
									}
								}
							}
						}
					}
				}				
				
					if(isMouseBtnPressed(MOUSE_BUTTONLEFT)){
						local size = optionsPanel.options[7].getSize();
						local pos = optionsPanel.options[7].getPosition();
						if (cursor.x >= pos[0] && cursor.x <= pos[0]+size[0] && cursor.y >= pos[1] + 1.1*PPI() && cursor.y <= pos[1]+size[1] - 0.05*PPI()){
							optionsPanel.isPressedStripe = true;
							local rpos = optionsPanel.options[7].getSliderPosition();
							optionsPanel.options[7].setSliderPosition(rpos[0],cursor.y - 0.90*PPI());
						}
						if(optionsPanel.isPressedStripe != false){
							if (cursor.y >= pos[1] + 1.1*PPI() && cursor.y <= pos[1]+size[1] - 0.05*PPI()){
								if(optionsPanel.header != null && optionsPanel.optionsmode[optionsPanel.header].len() != 0){
									local rpos = optionsPanel.options[7].getSliderPosition();
									optionsPanel.options[7].setSliderPosition(rpos[0],cursor.y - 0.90*PPI());
									optionsPanel.updateBegin();
								}
							}
						}
					}else{
						optionsPanel.isPressedStripe = false;
					}				
			}
		}
	}
	
	function saveAudioVolume(volume,type){
		if(volume > 100)
			volume = 100;
		
		if(volume < 0)
			volume = 0;
			
		LocalStorage.setItem("option_"+type+"Volume", volume)
	}
	
	function getAudioVolume(type){
		return (LocalStorage.getItem("option_"+type+"Volume") != null) ? LocalStorage.getItem("option_"+type+"Volume") : 100;
	}
	
	function optionSoundSlider(object){
		local rpos = object.getSliderPosition();
		local size = object.getSize();
		local pos = object.getPosition(); 
		local pt = ceil(((rpos[0]-pos[0]))/(size[0]/110));
		return pt;	
	}
	
	function optionVolumeToPosition(object,volume){
		local rpos = object.getSliderPosition();
		local pos = object.getPosition(); 
		local size = object.getSize();
		local pt = (size[0] - (2*PPI())) * volume / 100
		return pt;
	}
	
	function onKeyDown(key){
		if(optionsPanel != null){
			if(optionsPanel.isOpen){
				if(optionsPanel.header == "HOTKEY"){
					if(optionsPanel.selected != -1){
						if(hotKeys.isExist(key))
							return;
					
						if(optionsPanel.selected == 0) hotKeys.key_open_inventory = key;
						if(optionsPanel.selected == 1) hotKeys.key_open_exitpanel = key;
						if(optionsPanel.selected == 2) hotKeys.key_open_statistics = key;
						if(optionsPanel.selected == 3) hotKeys.key_open_map = key;
						if(optionsPanel.selected == 4) hotKeys.key_open_tasklog = key;
						if(optionsPanel.selected == 5) hotKeys.key_open_character = key;
						if(optionsPanel.selected == 6) hotKeys.key_interact = key;
						if(optionsPanel.selected == 7) hotKeys.key_open_chat = key;
						if(optionsPanel.selected == 8) hotKeys.key_trade = key;
						if(optionsPanel.selected == 9) hotKeys.key_invite_group = key;
						if(optionsPanel.selected == 10) hotKeys.key_hud_slot1 = key;
						if(optionsPanel.selected == 11) hotKeys.key_hud_slot2 = key;
						if(optionsPanel.selected == 12) hotKeys.key_hud_slot3 = key;
						if(optionsPanel.selected == 13) hotKeys.key_hud_slot4 = key;
						if(optionsPanel.selected == 14) hotKeys.key_hud_slot5 = key;
						if(optionsPanel.selected == 15) hotKeys.key_hud_slot6 = key;
						if(optionsPanel.selected == 16) hotKeys.key_hud_slot7 = key;
						if(optionsPanel.selected == 17) hotKeys.key_chat_1 = key;
						if(optionsPanel.selected == 18) hotKeys.key_chat_2 = key;
						if(optionsPanel.selected == 19) hotKeys.key_chat_3 = key;
						if(optionsPanel.selected == 20) hotKeys.key_chat_4 = key;
						if(optionsPanel.selected == 21) hotKeys.key_chat_5 = key;
						if(optionsPanel.selected == 22) hotKeys.key_sprint = key;
				
						local packet = Packet(PacketId.UPDATEHOTKEY)
						packet.writeString(hotKeys.key_open_inventory+","+hotKeys.key_open_exitpanel+","+hotKeys.key_open_statistics+","+hotKeys.key_open_map+","+hotKeys.key_open_tasklog+","+hotKeys.key_open_character+","+hotKeys.key_interact+","+hotKeys.key_open_chat+","+hotKeys.key_trade+","+hotKeys.key_invite_group+","+hotKeys.key_hud_slot1+","+hotKeys.key_hud_slot2+","+hotKeys.key_hud_slot3+","+hotKeys.key_hud_slot4+","+hotKeys.key_hud_slot5+","+hotKeys.key_hud_slot6+","+hotKeys.key_hud_slot7+","+hotKeys.key_chat_1+","+hotKeys.key_chat_2+","+hotKeys.key_chat_3+","+hotKeys.key_chat_4+","+hotKeys.key_chat_5+","+hotKeys.key_sprint)
						packet.send(RELIABLE);
						optionsPanel.updateHotkeys()
					}
				}
			}
		}
	}
	function onMouseDown(mouseBtn){
		if(mouseBtn == MOUSE_BUTTONLEFT){
			if(optionsPanel != null){
				if(optionsPanel.isOpen){
					local cursor = getCursorPosition();
					for(local i = 2; i < optionsPanel.options.len()-1; i++){
						if(optionsPanel.options[i].isClick(cursor.x,cursor.y)){
							if(optionsPanel.options[i] == optionsPanel.options[2]){ // GRA
								optionsPanel.clearOption();
								optionsPanel.startMode(true, "GAME");
							}else if(optionsPanel.options[i] == optionsPanel.options[3]){ // DWIÊKI
								optionsPanel.clearOption();
								optionsPanel.startMode(true, "SOUNDS");
							}else if(optionsPanel.options[i] == optionsPanel.options[4]){ // KONTO
								optionsPanel.clearOption();
								optionsPanel.startMode(true, "ACCOUNT");
							}else if(optionsPanel.options[i] == optionsPanel.options[5]){ // HOTKEY
								optionsPanel.clearOption();
								optionsPanel.startMode(true, "HOTKEY");
							}else if(optionsPanel.options[i] == optionsPanel.options[6]){ // WRÓÆ
								if(lobbyPanel.isStart){
									optionsPanel.start(false, false);
									lobbyPanel.startPanel(0);
								}else if(escapePanel.isOpen){
									escapePanel.start(true, false);
									optionsPanel.start(false, false);
								}else{
									optionsPanel.start(false, true);
								}
							}else if(optionsPanel.options[i] == optionsPanel.options[8]){ // UP
								optionsPanel.onMouseWheel(0.5)
							}else if(optionsPanel.options[i] == optionsPanel.options[9]){ // WRÓÆ
								optionsPanel.onMouseWheel(-0.5)
							}
						}
					}
					
					if(time() >= optionsPanel.cooldownStart){
						
						if(optionsPanel.header == "HOTKEY"){
							if(optionsPanel.buttonDefault.isClick(cursor.x,cursor.y)){ //Default
								hotKeys.setDefault();
								optionsPanel.updateHotkeys();
								local packet = Packet(PacketId.SETDEFAULTHOTKEYS);
								packet.send(RELIABLE);
								//refresh data player
							}
						}
						
						if(optionsPanel.header == "GAME"){		
							foreach(id,data in optionsPanel.optionsmode["GAME"]){
								foreach(objectid,object in optionsPanel.optionsmode["GAME"][id]){
									if(object != -1){
										local clickObject = null
										local clickId = null;
										if(!("type" in object)){
											foreach(nextobjectid, nextobject in object){
												if(nextobject.isClick(cursor.x,cursor.y)){
													
													clickObject = nextobject;
													clickId = id
													
												}
											}
										}else{
											if(object.type == "myButton"){
												if(object.isClick(cursor.x,cursor.y)){	
													
														clickObject = object;
														clickId = id
													
												}
											}
										}
										if(clickObject != null){
											switch(clickId){
												case 1:
													if(LocalStorage.getItem("option_ChatVisible") != null && LocalStorage.getItem("option_ChatVisible") == true){
														LocalStorage.setItem("option_ChatVisible", false)
														clickObject.Update("Chat: Ukryj");
														if(Player.LogedIn){
															Chat.setVisible(true)
															Chat.toggle(true);
														}
													}else{
														LocalStorage.setItem("option_ChatVisible", true)
														clickObject.Update("Chat: Poka¿");
														Chat.setVisible(false)
														Chat.toggle(false);
													}	
													return;											
												break;
												case 2:
													if(LocalStorage.getItem("option_HudbarVisible") != null && LocalStorage.getItem("option_HudbarVisible") == true){
														LocalStorage.setItem("option_HudbarVisible", false)
														clickObject.Update("Pasek wyboru: Ukryj");
														if(Player.LogedIn){
															hud.setVis(false)
															hud.toggle(true);
														}
													}else{
														LocalStorage.setItem("option_HudbarVisible", true)
														clickObject.Update("Pasek wyboru: Poka¿");
														hud.setVis(true)
														hud.toggle(false);
													}	
													return;											
												break;
												case 3:
													local packet = Packet(PacketId.OPTIONS_SETSTATE);
													packet.writeUInt8(Option_Setting.PVP_MODE)
													packet.send(RELIABLE);
													return;											
												break;
												case 4:
													local packet = Packet(PacketId.OPTIONS_SETSTATE);
													packet.writeUInt8(Option_Setting.PRIVATE_MESSAGE)
													packet.send(RELIABLE);
													return;											
												break;													
											}
										}
									}
								}
							}
						}					
						
						if(optionsPanel.header == "SOUNDS"){	
							foreach(id,data in optionsPanel.optionsmode["SOUNDS"]){
								foreach(objectid,object in optionsPanel.optionsmode["SOUNDS"][id]){
									if(object != -1){
										local clickObject = null
										local clickId = null;
										if(!("type" in object)){
											foreach(nextobjectid, nextobject in object){
												if(nextobject.isClick(cursor.x,cursor.y)){
													
													clickObject = nextobject;
													clickId = id
													
												}
											}
										}else{
											if(object.type == "myButton"){
												if(object.isClick(cursor.x,cursor.y)){	
													
														clickObject = object;
														clickId = id
													
												}
											}
										}
										
										if(clickObject != null){
											switch(clickId){
												case 1:
													if(LocalStorage.getItem("option_Soundtrack") != null && LocalStorage.getItem("option_Soundtrack") == true){
														LocalStorage.setItem("option_Soundtrack", false)
														clickObject.Update("Muzyka w Lobby: OFF");
														Sounds.Stop("SOUNDTRACK");
													}else{
														LocalStorage.setItem("option_Soundtrack", true)
														clickObject.Update("Muzyka w Lobby: ON");
														if(!Player.LogedIn){
															
															Sounds.Play("SOUNDTRACK");
														}
													}	
													return;
												break;
												case 2:
													if(LocalStorage.getItem("option_Music") != null && LocalStorage.getItem("option_Music") == true){
														LocalStorage.setItem("option_Music", false)
														clickObject.Update("Muzyka: OFF");
														if(hud.areaMusic != "")
															Sounds.fadeOut(hud.areaMusic+"_AREAMUSIC",1000)		
													}else{
														LocalStorage.setItem("option_Music", true)
														clickObject.Update("Muzyka: ON");
														
														hud.areaMusic = "";
													}	
													return;											
												break;
												case 3:
													if(LocalStorage.getItem("option_AudioEffects") != null && LocalStorage.getItem("option_AudioEffects") == true){
														LocalStorage.setItem("option_AudioEffects", false)
														clickObject.Update("Efekty dŸwiêkowe: OFF");
													}else{
														LocalStorage.setItem("option_AudioEffects", true)
														clickObject.Update("Efekty dŸwiêkowe: ON");
													}	
													return;											
												break;											
												case 7:
													if(isMusicSystemDisabled()){
														disableMusicSystem(false)
														clickObject.Update("Muzyka: ON");
													}else{
														disableMusicSystem(true)
														clickObject.Update("Muzyka: OFF");
													}
												break;
											}
										}
									}
								}
							}
						}
						

						if(optionsPanel.header == "ACCOUNT"){		
							foreach(id,data in optionsPanel.optionsmode["ACCOUNT"]){
								foreach(objectid,object in optionsPanel.optionsmode["ACCOUNT"][id]){
									if(object != -1){
										local clickObject = null
										local clickId = null;
										if(!("type" in object)){
											foreach(nextobjectid, nextobject in object){
												if(nextobject.isClick(cursor.x,cursor.y)){
													
													clickObject = nextobject;
													clickId = id
													
												}
											}
										}else{
											if(object.type == "myButton"){
												if(object.isClick(cursor.x,cursor.y)){	
													
														clickObject = object;
														clickId = id
													
												}
											}
										}
										if(clickObject != null){
											switch(clickId){
												case 2:
													if(clickObject == optionsPanel.optionsmode["ACCOUNT"][2][0][0]){
														if(time() >= optionsPanel.genDelay){
															local code = Utils.randomChars(6);
														
															optionsPanel.optionsmode["ACCOUNT"][1][0].Update(code)
															
															optionsPanel.genDelay = time() + 180;
															
															local packet = Packet(PacketId.GENCODEDISCORD);
															packet.writeString(code)
															packet.send(RELIABLE);
														}else{
															print("Musisz odczekaæ 3 minuty");
														}
													}else if(clickObject == optionsPanel.optionsmode["ACCOUNT"][2][0][1]){
														setClipboardText(optionsPanel.optionsmode["ACCOUNT"][1][0].getText())
														
													}
												break;
											}
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
	
	function onMouseWheel(value){
		if(optionsPanel != null){
			if(optionsPanel.isOpen){
				if(value == 1)
					value = 0.5;
					
				if(value == -1)
					value = -0.5;
					
				local txtBGpos = optionsPanel.options[10].getPosition();
				local txtBGsize = optionsPanel.options[10].getSize();
				local cursor = getCursorPosition();
				if (cursor.x >= txtBGpos.x && cursor.x <= txtBGpos.x + txtBGsize.width && cursor.y >= txtBGpos.y && cursor.y <= txtBGpos.y + txtBGsize.height){
				
					local rpos = optionsPanel.options[7].getSliderPosition();
					local size = optionsPanel.options[7].getSize();
					local pos = optionsPanel.options[7].getPosition();
					local posY = rpos[1] -= (value * PPI());
					if(posY >= pos[1] + 0.2*PPI() && posY <= pos[1]+size[1] - 3.2*PPI()){
						optionsPanel.options[7].setSliderPosition(rpos[0],posY);
						optionsPanel.updateBegin();
					}
				}
			}		
		}
	}
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.LOADHOTKEYS:
				this.syncHotKeys(packet.readString())
			break;
			case PacketId.OPTIONS_UPDATESTATE:
				this.updateOptionSetting(packet.readUInt8(),packet.readBool())
			break;
		}
	}
}

optionsPanel <- OptionsPanel();
addEventHandler("onMouseDown", optionsPanel.onMouseDown.bindenv(OptionsPanel));
addEventHandler("onRender", optionsPanel.onRender.bindenv(OptionsPanel));
addEventHandler("onKeyDown", optionsPanel.onKeyDown.bindenv(OptionsPanel));
addEventHandler("onPacket", optionsPanel.onPacket.bindenv(OptionsPanel));
addEventHandler("onMouseWheel", optionsPanel.onMouseWheel.bindenv(OptionsPanel));