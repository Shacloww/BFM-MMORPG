//Events
local mHead = [
"HEAD_PIR_UCHO",
"HEAD_PIR_ADEYAR",
"HUM_HEAD_PONY",
"HUM_HEAD_BALD",
"HUM_HEAD_BEARD.",
"HUM_HEAD_BEARD1",
"HUM_HEAD_BEARD3",
"HUM_HEAD_BEARD4",
"HUM_HEAD_FATBALD",
"HUM_HEAD_FIGHTER",
"HUM_HEAD_FLAIL",
"HUM_HEAD_LUTTER",
"HUM_HEAD_PFEIFFER",
"HUM_HEAD_PSIONIC",
"HUM_HEAD_PYMONTE",
"HUM_HEAD_THIEF",
"HUM_HEAD_THOMAS",
"HUM_HEAD_UNICORN",
"HUM_NOWY_HEAD_BRODA2",
"HUM_NOWY_HEAD_LONGHAIR",
"HUM_NOWY_HEAD_LONGHAIR2",
"BAB_HEAD_AMAZONE",
"HUM_HEAD_BABE",
"HUM_HEAD_BABE1",
"HUM_HEAD_BABE2",
"HUM_HEAD_BABE3",
"HUM_HEAD_BABE4",
"HUM_HEAD_BABE5",
"HUM_HEAD_BABE6",
"HUM_HEAD_BABE7",
"HUM_HEAD_BABE8",
"HUM_HEAD_BABEHAIR",
"HUM_HEAD_BRODA2",

];
local txtHead = 354;
local mHeadNumber = 32
local mBody = ["HUM_BODY_NAKED0","HUM_BODY_BABE0"];
local txtBody = 87;



local visual = {
  [0] = getPlayerVisual(heroId).headModel,
  [1] = getPlayerVisual(heroId).headTxt,
  [2] = getPlayerVisual(heroId).bodyModel,
  [3] = getPlayerVisual(heroId).bodyTxt,
};
local equipItemLobby = [];

class LobbyPanel{
	isStart = false;
	isOpen = 0;
	backgroundNpc = null;
	main = null;
	exit = null;
	premium = null;
	errorpanel = null;
	charactercreate = null;
	characterRotate = false;
	createlobby_currinput = -1;
	selectedMode = -1;
	charactername = null;
	characterStatistics = null;
	worldCurr = "";
	worldNew = "";
	isLoading = false;
	
	constructor(){
		GUI();
	}
	
	function GUI(){
		charactername = MyButton2(30 * PPI(),9.5 * PPI(),25 * PPI(),4 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_10_WHITE_HI.TGA",""), 
	
		errorpanel = {
			errorTexture = Texture(27 * PPI(),40 * PPI(),32 * PPI(),3 * PPI(),"DLG_CONVERSATION.TGA"),
			errorText = MyButton2(27 * PPI(),40 * PPI(),32 * PPI(),3 * PPI(),0,"THIN_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			errorTimer = null,
		}
		characterStatistics = {
			[0] = MyText(9.5 * PPI(), (30+4) * PPI(),20 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Level : 0"),
			[1] = MyText(9.5 * PPI(), (32+4) * PPI(),20 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Zdrowie : 0"),
			[2] = MyText(9.5 * PPI(), (34+4) * PPI(),20 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Mana : 0"),
			[3] = MyText(9.5 * PPI(), (36+4) * PPI(),20 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Si³a : 0"),
			[4] = MyText(9.5 * PPI(), (38+4) * PPI(),20 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Zrêcznoœæ : 0"),
			[5] = MyText(9.5 * PPI(), (40+4) * PPI(),20 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Inteligencja : 0"),
			[6] = MyText(9.5 * PPI(), (42+4) * PPI(),20 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Czas Online : 0"),
			[7] = MyText(9.5 * PPI(), (44+4) * PPI(),20 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Liczba zabitych potworów : 0"),
			[8] = MyText(9.5 * PPI(), (46+4) * PPI(),20 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Liczba zabitych graczy : 0"),
			[9] = MyText(9.5 * PPI(), (48+4) * PPI(),20 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Liczba zabitych bossów : 0"),
			[10] = MyText(9.5 * PPI(), (50+4) * PPI(),20 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Punkty karmy : 0"),
			[11] = MyButton2(10 * PPI(),22 * PPI(),18 * PPI(),6 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_20_WHITE_HI.TGA","STATYSTYKI"),
			[12] = Texture(8 * PPI(),25 * PPI(),22 * PPI(),40 * PPI(),"BIG_BAR.TGA"),
			[13] = Texture(9 * PPI(),29 * PPI(),20 * PPI(),33 * PPI(),"RED_VERT_PANEL.TGA"),
		}
		backgroundNpc = {
			[0] = ["S_CHAIR_S1",-115498,3443.28,141066,25.236,null,"ITAR_BAU_L","Hum_Head_Fighter", 59,"ITMW_1H_SLD_AXE",""],
			[1] = ["S_CHAIR_S1",-115348,3443.28,141417,11.5358,null,"ITAR_BDT_H","Hum_Head_Psionic", 60,"ITMW_1H_MIL_SWORD","ITRW_BOW_L_02"],
			[2] = ["S_LGUARD",-115804,3443.28,142036,119.769,null,"ITAR_BAU_M","Hum_Head_Fighter", 61,"ITMW_1H_SLD_AXE",""],
			[3] = ["S_HGUARD",-116331,3443.36,141386,69.9236,null,"ITAR_DIEGO","Hum_Head_Psionic", 62,"ITMW_ELBASTARDO","ITRW_BOW_L_03"],
			[4] = ["S_CHAIR_S1",-116886,3443.36,141693,298.849,null,"ITAR_SLD_M","Hum_Head_Bald", 30,"ITMW_2H_BAU_AXE","ITRW_CROSSBOW_L_02"],
			[5] = ["S_CHAIR_S1",-116957,3443.36,141831,211.095,null,"ITAR_VLK_M","Hum_Head_Psionic", 51,"ITMW_1H_VLK_MACE",""],
			[6] = ["T_STAND_2_SLEEPGROUND",-115932,3443.36,141244,163.93,null,"ITAR_PRISONER","Hum_Head_Thief", 52,"ITMW_1H_SLD_AXE",""],
			[7] = ["S_REPAIR_S1",-116382,3443.36,141665,28.7736,null,"ITAR_SMITH","Hum_Head_Fighter", 30,"ITMW_1H_MACE_L_04",""],
		}
		main = {
			vobCamera = Vob(""),
			[0] = Texture(-5 * PPI(),-1 * PPI(),95 * PPI(),8 * PPI(),"SKILL_BAR.TGA"),
			[1] = MyButton2(33.4 * PPI(),5.5 * PPI(),3 * PPI(),3 * PPI(),0,"MINI_ADD_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[2] = MyButton2(38.4 * PPI(),5.5 * PPI(),3 * PPI(),3 * PPI(),0,"MINI_ADD_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[3] = MyButton2(43.4 * PPI(),5.5 * PPI(),3 * PPI(),3 * PPI(),0,"MINI_ADD_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[4] = MyButton2(48.4 * PPI(),5.5 * PPI(),3 * PPI(),3 * PPI(),0,"MINI_ADD_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),			
			[5] = Texture(75 * PPI(),1.75 * PPI(),2 * PPI(),2.5 * PPI(),"SANDGLASS_ICON.TGA"), //tymczasowe
			[6] = Draw(77.5 * PPI(),2 * PPI(), "100"), //2
			[7] = MyButton2(35 * PPI(),0.5 * PPI(),15 * PPI(),4 * PPI(),0,"INVENTORY_BUTTON.TGA","FONT_OLD_10_WHITE_HI.TGA","GRAJ!"), //3
			[8] = MyButton2(1 * PPI(),1.25 * PPI(),3 * PPI(),3.5 * PPI(),0,"MINI_EXIT_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""), //4
			[9] = MyButton2(5 * PPI(),1.25 * PPI(),3 * PPI(),3.5 * PPI(),0,"MINI_OPTION_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""), //5
			[10] = MyButton2(9 * PPI(),1.25 * PPI(),3 * PPI(),3.5 * PPI(),0,"MINI_HELP_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""), //6
			//[11] = MyButton2(13 * PPI(),1.25 * PPI(),3 * PPI(),3.5 * PPI(),0,"MINI_SHOP_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""), //7
		}
		exit = {
			[0] = Texture(30 * PPI(),25 * PPI(),26 * PPI(),30 * PPI(),"BIG_BAR.TGA"),
			[1] = MyButton2(32 * PPI(),22 * PPI(),22 * PPI(),7 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_20_WHITE_HI.TGA","WYJŒCIE"),
			[2] = MyButton2(34 * PPI(),35 * PPI(),18 * PPI(),5 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Wyloguj"),
			[3] = MyButton2(34 * PPI(),42 * PPI(),18 * PPI(),5 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","WyjdŸ z gry"),
			[4] = MyButton2(30.5 * PPI(),52 * PPI(),2 * PPI(),2.5 * PPI(),0,"MINI_ARROW_LEFT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),			
		}

		premium = {
			[0] = Texture(5 * PPI(),23 * PPI(),26 * PPI(),36 * PPI(),"BIG_BAR.TGA"),
			[1] = MyButton2(7 * PPI(),20 * PPI(),22 * PPI(),7 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_20_WHITE_HI.TGA","SKLEP"),
			[2] = MyButton2(5.5 * PPI(),55.75 * PPI(),2 * PPI(),2.5 * PPI(),0,"MINI_ARROW_LEFT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
		}
		
		charactercreate = {
			[0] = MyButton2(41.70 * PPI(),21 * PPI(),2.5 * PPI(),5 * PPI(),0,"BUTTON_MAN_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[1] = MyButton2(44.30 * PPI(),21 * PPI(),2.5 * PPI(),5 * PPI(),0,"BUTTON_WOMAN_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			
			//modelg³owy
			[2] = MyButton2((29.5) * PPI(),26 * PPI(),9.5 * PPI(),3 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_10_WHITE_HI.TGA","G³owa"),
			[3] = MyButton2(30.5 * PPI(),29 * PPI(),7.5 * PPI(),3 * PPI(),0,"LIL_BAR.TGA","FONT_OLD_10_WHITE_HI.TGA","Model"),
			[4] = MyButton2(29.5 * PPI(),29 * PPI(),2 * PPI(),3 * PPI(),0,"MINI_ARROW_LEFT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[5] = MyButton2(37 * PPI(),29 * PPI(),2 * PPI(),3 * PPI(),0,"MINI_ARROW_RIGHT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			//textura g³owy
			[6] = MyButton2(30 * PPI(),32.5 * PPI(),8.5 * PPI(),3 * PPI(),0,"LIL_BAR.TGA","FONT_OLD_10_WHITE_HI.TGA","Textura"),
			[7] = MyButton2(29 * PPI(),32.5 * PPI(),2 * PPI(),3 * PPI(),0,"MINI_ARROW_LEFT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[8] = MyButton2(37.5 * PPI(),32.5 * PPI(),2 * PPI(),3 * PPI(),0,"MINI_ARROW_RIGHT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			
			//modelcia³a
			[9] = MyButton2((31.5+16.5) * PPI(),(38+7) * PPI(),9.5 * PPI(),3 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_10_WHITE_HI.TGA","Cia³o"),
			[10] = MyButton2((31.5+17.5) * PPI(),(38+10) * PPI(),7.5 * PPI(),3 * PPI(),0,"LIL_BAR.TGA","FONT_OLD_10_WHITE_HI.TGA","Textura"),
			[11] = MyButton2((30.5+17.5) * PPI(),(38+10) * PPI(),2 * PPI(),3 * PPI(),0,"MINI_ARROW_LEFT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[12] = MyButton2((38+17.5) * PPI(),(38+10) * PPI(),2 * PPI(),3 * PPI(),0,"MINI_ARROW_RIGHT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			
			[13] = MyButton2(39.50 * PPI(),17.5 * PPI(),9.5 * PPI(),3 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_10_WHITE_HI.TGA","P³eæ"),
			[14] = MyInput(31 * PPI(),80 * PPI(),22 * PPI(),3 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA", "THIN_FRAME.TGA",0,25),
			[15] = Texture(31 * PPI(),80 * PPI(),22 * PPI(),3 * PPI(),"DLG_CONVERSATION.TGA"),
			[16] = MyButton2(22.5 * PPI(),80 * PPI(),9.5 * PPI(),3 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_10_WHITE_HI.TGA","Nazwa"),
			[17] = MyButton2(52.5 * PPI(),80 * PPI(),9.5 * PPI(),3 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Stwórz"),
			[18] = MyStripe(39 * PPI(), 77 * PPI(), 14.5 * PPI(), 2 * PPI(), 2 * PPI(), 2 * PPI(), "LONG_LINE.TGA", "OPTION_BUTTON.TGA", "ENERGY_LINE.TGA"),
			[19] = MyButton2(29.75 * PPI(),76.5 * PPI(),9.5 * PPI(),3 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_10_WHITE_HI.TGA","Obracanie"),
			[20] = MyButton2(43.25 * PPI(),14.5 * PPI(),2 * PPI(),2.5 * PPI(),0,"MINI_ARROW_LEFT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),	
		}	
	}
	
	function updateLobbyVisual(){
		 setPlayerVisual(heroId, visual[2], visual[3].tointeger(), visual[0], visual[1].tointeger());
	}
	
	function error(text, val = true){
		if(errorpanel.errorTimer != null){
			killTimer(errorpanel.errorTimer);
			errorpanel.errorTimer = null;
			errorpanel.errorText.toggle(false);	
		}
	
		errorpanel.errorText.updateMyButton(27 * PPI(),40 * PPI(),32 * PPI(),3 * PPI(),0,text)
		if(val){
			errorpanel.errorText.setTxtColor(255,0,0)
		}else{
			errorpanel.errorText.setTxtColor(70, 212, 70)	
		}
		errorpanel.errorTexture.visible = true;
		errorpanel.errorText.setColor(226, 201, 180);
		errorpanel.errorText.toggle(true);
	
		errorpanel.errorTimer = setTimer(function(){
			lobbyPanel.errorpanel.errorTimer = null;
			lobbyPanel.errorpanel.errorText.toggle(false);
			lobbyPanel.errorpanel.errorTexture.visible = false;
		}, 5000, 1);
	}
	
	function loadBackgroundLobby(toggle){
		if(toggle){
			for(local i = 0; i < backgroundNpc.len(); ++i){
				local npc = backgroundNpc[i];
				npc[5] = createNpc("");
				spawnNpc(npc[5]);
				setPlayerPosition(npc[5], npc[1], npc[2], npc[3]);
				setPlayerAngle(npc[5], npc[4]);
				setPlayerCollision(npc[5], false);
				setPlayerOnFloor(npc[5]);
				setPlayerHealth(npc[5], 1000);
				setPlayerMaxHealth(npc[5], 1000);
				setPlayerDexterity(npc[5],200);
				setPlayerStrength(npc[5],200);
				setPlayerVisual(npc[5], "Hum_Body_Naked0", 3, npc[7], npc[8]);
				equipItem(npc[5], npc[6]);
				equipItem(npc[5], npc[9])
				equipItem(npc[5], npc[10])		
				if(i == 8)
					setPlayerWeaponMode(npc[5],2);
				
				playAni(npc[5], npc[0]);	
			}
		}else{
			for(local i = 0; i < backgroundNpc.len(); ++i){
				local npc = backgroundNpc[i];
				unspawnNpc(npc[5]);
				destroyNpc(npc[5]);
				npc[5] = null;
			}
		}
	}
	
	function exitReaction(toggle){
		if(toggle){
			for(local i = 0; i < backgroundNpc.len(); ++i){
				local npc = backgroundNpc[i];
				local pos = Camera.getPosition();
				local angle = getVectorAngle(npc[1], npc[3], pos.x, pos.z);
				stopAni(npc[5])
				setPlayerWeaponMode(npc[5],2);
				setPlayerAngle(npc[5], angle);
				if(i == 0){
					Sounds.Play("SWORD_LOBBY");
				}
			}
		}else{
			for(local i = 0; i < backgroundNpc.len(); ++i){
				local npc = backgroundNpc[i];
				setPlayerWeaponMode(npc[5],0);
				setPlayerPosition(npc[5], npc[1], npc[2], npc[3]);
				setPlayerAngle(npc[5], npc[4]);
				setPlayerOnFloor(npc[5]);
				if(i == 8)
					setPlayerWeaponMode(npc[5],2);
				
				playAni(npc[5], npc[0]);
			}		
		}
	}
	
	function startLobby(toggle, gold = 250){
		if(toggle){
			loadBackgroundLobby(true)
			
			Camera.setPosition(-114987,3543.36,141833);
			Camera.setRotation(0,258.578,0);
			setPlayerPosition(heroId,0,0,0);
			for(local i = 0; i < main.len()-1; i++){
				if(i == 0 || i == 5 || i == 6){
					main[i].visible = true;
				}else{
					main[i].toggle(true);
				}
				if(i >= 1 && i <= 4){
					if("setColor" in main[i]){
						main[i].setColor(226, 201, 180);
					}else{
						main[i].color.set(226, 201, 180);
					}
				}
			}
			main[7].setColor(226, 201, 180);
			main[6].color.set(226, 201, 180);
			local data = date();
			main[6].text = data.hour+":"+data.min;
			
			/*
			Sounds.Play("CHANGE_TIK");
			changeSound.volume = optionsPanel.panelVolume;
			openSound.volume = optionsPanel.panelVolume;
			closeSound.volume = optionsPanel.panelVolume;
			soundSword.volume = optionsPanel.panelVolume;
			*/
			isStart = true;
		}else{
			loadBackgroundLobby(false)
			
			for(local i = 0; i < main.len()-1; i++){
				if(i == 0 || i == 5 || i == 6){
					main[i].visible = false;
				}else{
					main[i].toggle(false);
				}
			}
			
			isStart = false;
		}	
	}
	
	function startPanel(val){ //set	
		switch(val){
			case 0: // Zamkniêcie panelu
				switch(isOpen){
					case 1: // Panel powitania
						exit[0].visible = false;
						for(local i = 1; i < exit.len(); i++){
							exit[i].toggle(false);
						}	//reaction
						exitReaction(false);
					break;
					case 2:
						helpPanel.start(false)
					break;
					case 3:
						for(local i = 0; i < premium.len(); i++){
							if(i == 0){
								premium[i].visible = false;
							}else{
								premium[i].toggle(false);
							}		
						}
					break;
					case 4:
						optionsPanel.start(false, false);
					break;
					case 5: //tworzenie postaci
						for(local i = 0; i < charactercreate.len(); i++){
							if(i == 15){
								charactercreate[i].visible = false;
							}else{
								charactercreate[i].toggle(false);
							}
							if(i == 14){
								charactercreate[i].setActive(false);
								charactercreate[i].setTxtColor(255, 255, 255);
							}
						}
						setPlayerPosition(heroId,0,0,0)
						characterRotate = false;
						createlobby_currinput = -1;
					break;
					case 6:
						characterStatistics[12].visible = false;
						characterStatistics[13].visible = false;
						for(local i = 0; i < characterStatistics.len()-2; i++){
							characterStatistics[i].toggle(false);	
						}					
					
						charactername.toggle(false);
						if(isStart){
							setPlayerPosition(heroId,0,0,0)
							foreach(id in equipItemLobby){
								unequipItem(heroId,getItemInstanceFromIndex(id))
								//print(id);
							}
							
							equipItemLobby = [];
							clearInventory();
							setPlayerVisual(heroId,"Hum_Body_Naked0",9,"Hum_Head_Pony",18);	
						}
					break;
				}
				if(isOpen != 1 && isOpen != 0){
					Camera.setPosition(-114987,3543.36,141833);
					Camera.setRotation(0,258.578,0);
					selectedMode = -1;
				}
				errorpanel.errorText.toggle(false);
				errorpanel.errorTexture.visible = false;
			break;
			case 1: //Panel powitania
				exit[0].visible = true;
				for(local i = 1; i < exit.len(); i++){
					exit[i].toggle(true); 
					exit[i].setColor(226, 201, 180);
					if(i != 1)
						exit[i].setTexture("LONG_BUTTON_OFF.TGA");
				}
				exit[1].setColor(167, 143, 121);
				exitReaction(true);
				Sounds.Play("OPEN_TIK");
			break;	
			case 2:
				helpPanel.start(true)

				Camera.setPosition(-115247,3523.28,141712);
				Camera.setRotation(15,179.799,0);
				Sounds.Play("OPEN_TIK");
			break;
			case 3:
				for(local i = 0; i < premium.len(); i++){
					if(i == 0){
						premium[i].visible = true;
					}else{
						premium[i].setColor(167, 143, 121);
						premium[i].toggle(true);
						premium[i].topbutton2();
					}		
				}
				Camera.setPosition(-115464,3543.28,141867);
				Camera.setRotation(0,297.668,0);	
				Sounds.Play("OPEN_TIK");
			break;
			case 4:
				Camera.setPosition(-116287,3543.28,141426);
				Camera.setRotation(0,347.695,0);
				optionsPanel.start(true, false);
				Sounds.Play("OPEN_TIK");
			break;
			case 5: // postac tworzenie
				setPlayerPosition(heroId,-115785,3443.36,141428)
				setPlayerAngle(heroId,52.4276);
				setPlayerOnFloor(heroId);
				for(local i = 0; i < charactercreate.len(); i++){
					if(i == 15){
						charactercreate[i].visible = true;
					}else{
						charactercreate[i].toggle(true);
						if(i != 18)
						charactercreate[i].setColor(226, 201, 180);
					}
					if(i == 14){
						charactercreate[i].setActive(false);
						charactercreate[i].setTxtColor(255, 255, 255);
					}
				}
				characterRotate = false;
				Camera.setPosition(-115474,3470.28,141644);
				Camera.setRotation(0,232.4276,0);
				
				createlobby_currinput = -1;
				
				Sounds.Play("OPEN_TIK");
			break;
			case 6:	
				showCharacterStatistics(true);
				setPlayerPosition(heroId,-115785,3443.36,141428)
				setPlayerAngle(heroId,52.4276);
				setPlayerOnFloor(heroId);
				Camera.setPosition(-115495,3470.28,141644);
				Camera.setRotation(0,232.4276,0);
				Sounds.Play("OPEN_TIK");			
			break;
		}
		isOpen = val;
		return (val == 0) ? false : val;
	}

	function showCharacterStatistics(val){
		characterStatistics[12].visible = val;
		characterStatistics[13].visible = val;
		characterStatistics[13].color.a = 65;
		for(local i = 0; i < characterStatistics.len()-2; i++){
			if(i == 11){
				characterStatistics[i].setColor(167, 143, 121);
				characterStatistics[i].topbutton2();	
			}else{
				characterStatistics[i].setColor(226, 201, 180);
			}
			characterStatistics[i].toggle(val);	
		}
	
		charactername.setColor(167, 143, 121);
		charactername.toggle(val);	
	}

	function getStart(){
		return isStart;
	}

	function getOpen(){
		return (isOpen == 0) ? false : isOpen;
	}
	
    function onRender(){
		if(lobbyPanel != null){
			local cursor = getCursorPosition();
			if(lobbyPanel.getStart() && lobbyPanel.isLoading == false){
				for(local i = 0; i < lobbyPanel.main.len()-1; i++){
					if(i == 7){
						if(lobbyPanel.main[7].isClick(cursor.x,cursor.y)){
							if(lobbyPanel.main[7].getTexture() != "INVENTORY_BUTTON2.TGA"){
								lobbyPanel.main[7].setColor(250, 221, 197);
								lobbyPanel.main[7].setTexture("INVENTORY_BUTTON2.TGA");
								Sounds.Play("CHANGE_TIK");
							}
						}else{
							lobbyPanel.main[7].setColor(226, 201, 180);
							lobbyPanel.main[7].setTexture("INVENTORY_BUTTON.TGA");					
						}
					}else if((i >= 1 && i <= 4) || (i >= 8 && i <= 11)){
						local button = lobbyPanel.main[i];
						local textura = button.getTexture();
						if(button.isClick(cursor.x,cursor.y)){
							if(textura.find("_T") != null){
								button.setTexture(textura.slice(0, textura.len() - 6)+".TGA");
								Sounds.Play("CHANGE_TIK");
							}
						}else{
							if(textura.find("_T") == null){
								if(lobbyPanel.selectedMode != i){
									button.setTexture(textura.slice(0, textura.len() - 4)+"_T.TGA");
								}
							}
						}
					}
				}
				if(lobbyPanel.isOpen != 0){
					switch(lobbyPanel.isOpen){
						case 1:
							for(local i = 2; i < lobbyPanel.exit.len()-1; i++){
								if(lobbyPanel.exit[i].isClick(cursor.x,cursor.y)){
									if(lobbyPanel.exit[i].getTexture() != "LONG_BUTTON_ON.TGA"){
										lobbyPanel.exit[i].setTexture("LONG_BUTTON_ON.TGA")
										lobbyPanel.exit[i].setColor(250, 221, 197);
										Sounds.Play("CHANGE_TIK");
									}
								}else{
									lobbyPanel.exit[i].setTexture("LONG_BUTTON_OFF.TGA");
									lobbyPanel.exit[i].setColor(226, 201, 180);
								}
							}
							if(lobbyPanel.exit[4].isClick(cursor.x,cursor.y)){
								if(lobbyPanel.exit[4].getTexture() != "MINI_ARROW_LEFT2.TGA"){
									lobbyPanel.exit[4].setTexture("MINI_ARROW_LEFT2.TGA");
									Sounds.Play("CHANGE_TIK");
								}
							}else{
								lobbyPanel.exit[4].setTexture("MINI_ARROW_LEFT2_T.TGA");
							}
						break;
						case 2:
				
						break;
						case 3:
							if(lobbyPanel.premium[2].isClick(cursor.x,cursor.y)){
								if(lobbyPanel.premium[2].getTexture() != "MINI_ARROW_LEFT2.TGA"){
									lobbyPanel.premium[2].setTexture("MINI_ARROW_LEFT2.TGA");
									Sounds.Play("CHANGE_TIK");
								}
							}else{
								lobbyPanel.premium[2].setTexture("MINI_ARROW_LEFT2_T.TGA");
							}
						break;
						case 5:
							for(local i = 0; i < lobbyPanel.charactercreate.len(); i++){
								local textura = "";
								local button = null;
								if(i != 15){
									button = lobbyPanel.charactercreate[i];
									textura = button.getTexture();
								}
								if(i == 0 || i == 1 || i == 4 || i == 5 || i == 7 || i == 8 || i == 11 || i == 12 || i == 20){
									if(lobbyPanel.charactercreate[i].isClick(cursor.x,cursor.y)){
										if(textura.find("_T") != null){
											button.setTexture(textura.slice(0, textura.len() - 6)+".TGA");
											
											Sounds.Play("CHANGE_TIK");
										}
									}else{
										if(textura.find("_T") == null)
											button.setTexture(textura.slice(0, textura.len() - 4)+"_T.TGA");
									}
								}
								if(i == 17){
									if(lobbyPanel.charactercreate[i].isClick(cursor.x,cursor.y)){
										if(lobbyPanel.charactercreate[i].getTexture() != "LONG_BUTTON_ON.TGA"){
											lobbyPanel.charactercreate[i].setTexture("LONG_BUTTON_ON.TGA");
											Sounds.Play("CHANGE_TIK");							
										}
									}else{
										lobbyPanel.charactercreate[i].setTexture("LONG_BUTTON_OFF.TGA");
									}
								}
							}
							if(isMouseBtnPressed(MOUSE_BUTTONLEFT)){
								local size = lobbyPanel.charactercreate[18].getSize();
								local pos = lobbyPanel.charactercreate[18].getPosition();
								if (cursor.x >= pos[0] + 1*PPI() && cursor.x <= pos[0]+size[0] - 1*PPI() && cursor.y >= pos[1] && cursor.y <= pos[1]+size[1]){
									local rpos = lobbyPanel.charactercreate[18].getSliderPosition();
									lobbyPanel.charactercreate[18].setSliderPosition(cursor.x - 0.90*PPI(), rpos[1]);
									setLobbyCharacterRotation(18);
									lobbyPanel.characterRotate = true;
								}
								if(lobbyPanel.characterRotate != false){
									if (cursor.x >= pos[0] + 1*PPI() && cursor.x <= pos[0]+size[0] - 1*PPI()){
										local rpos = lobbyPanel.charactercreate[18].getSliderPosition();
										lobbyPanel.charactercreate[18].setSliderPosition(cursor.x - 0.90*PPI(), rpos[1]);
										setLobbyCharacterRotation(18);
									}
								}
							}else{
								lobbyPanel.characterRotate = false;
							}
						break;
					}
				}
			}
		}
	}
	
	function setLobbyCharacterRotation(id){
		local rpos = lobbyPanel.charactercreate[id].getSliderPosition();
		local size = lobbyPanel.charactercreate[id].getSize();
		local pos = lobbyPanel.charactercreate[id].getPosition(); 
		local pt = ceil(((rpos[0]-pos[0])+0*PPI())/(size[0]/360));
		setPlayerAngle(heroId, pt-120);
	}
	
	function onMouseDown(mouseBtn){
		if(mouseBtn == MOUSE_BUTTONLEFT){
			if(lobbyPanel != null){
				local cursor = getCursorPosition();
				if(lobbyPanel.getStart() && lobbyPanel.isLoading == false){
					for(local i = 1; i < lobbyPanel.main.len()-1; i++){
						if(i != 5 && i != 6){
							if(lobbyPanel.main[i].isClick(cursor.x,cursor.y)){
								if(lobbyPanel.main[i] == lobbyPanel.main[1]){ // Slot 1
									
										if(lobbyPanel.isOpen == 5 || lobbyPanel.isOpen == 6){
											lobbyPanel.startPanel(0)
											return;
										}
										local packet = Packet(PacketId.LOBBY_SELECTMODE)
										packet.writeInt8(1);
										packet.send(RELIABLE);
									
								}else if(lobbyPanel.main[i] == lobbyPanel.main[2]){ // Slot 2
										if(lobbyPanel.isOpen == 5 || lobbyPanel.isOpen == 6){
											lobbyPanel.startPanel(0)
											return;
										}
										local packet = Packet(PacketId.LOBBY_SELECTMODE)
										packet.writeInt8(2);
										packet.send(RELIABLE);
								}else if(lobbyPanel.main[i] == lobbyPanel.main[3]){ // Slot 3
										if(lobbyPanel.isOpen == 5 || lobbyPanel.isOpen == 6){
											lobbyPanel.startPanel(0)
											return;
										}

										local packet = Packet(PacketId.LOBBY_SELECTMODE)
										packet.writeInt8(3);
										packet.send(RELIABLE);
									
								}else if(lobbyPanel.main[i] == lobbyPanel.main[4]){ // Slot 4

										if(lobbyPanel.isOpen == 5 || lobbyPanel.isOpen == 6){
											lobbyPanel.startPanel(0)
											return;
										}

										local packet = Packet(PacketId.LOBBY_SELECTMODE)
										packet.writeInt8(4);
										packet.send(RELIABLE);
									
								}else if(lobbyPanel.main[i] == lobbyPanel.main[7]){ // Graj
									if(lobbyPanel.selectedMode != -1){
										
											local packet = Packet(PacketId.LOBBY_STARTPLAY)
											packet.writeInt8(lobbyPanel.selectedMode)
											packet.send(RELIABLE);

									}else{
										lobbyPanel.error("Wybierz postaæ!");
									}
								}else if(lobbyPanel.main[i] == lobbyPanel.main[8]){ // Exit
									if(lobbyPanel.isOpen == 1){
										lobbyPanel.startPanel(0)
										return;
									}						
									if(lobbyPanel.startPanel(0) == false){
										lobbyPanel.startPanel(1);
									}
								}else if(lobbyPanel.main[i] == lobbyPanel.main[9]){ // Opcje
									if(lobbyPanel.isOpen == 4){
										lobbyPanel.startPanel(0)
										return;
									}						
									if(lobbyPanel.startPanel(0) == false)
										lobbyPanel.startPanel(4);
								}else if(lobbyPanel.main[i] == lobbyPanel.main[10]){ // Pomoc
									if(lobbyPanel.isOpen == 2){
										lobbyPanel.startPanel(0)
										return;
									}						
									if(lobbyPanel.startPanel(0) == false)
										lobbyPanel.startPanel(2);
								}/*else if(lobbyPanel.main[i] == lobbyPanel.main[11]){ // Sklep
									if(lobbyPanel.isOpen == 3){
										lobbyPanel.startPanel(0)
										return;
									}						
									if(lobbyPanel.startPanel(0) == false)
										lobbyPanel.startPanel(3);
								}*/
							}
						}
					}
				}
				if(lobbyPanel.isOpen != 0){
					switch(lobbyPanel.isOpen){
						case 1:
							for(local i = 2; i < lobbyPanel.exit.len(); i++){
								if(lobbyPanel.exit[i].isClick(cursor.x,cursor.y)){
									if(lobbyPanel.exit[i] == lobbyPanel.exit[2]){ // Wyloguj
										local packet = Packet(PacketId.LOBBY_LOGOUT)
										packet.send(RELIABLE);
									}else if(lobbyPanel.exit[i] == lobbyPanel.exit[3]){ // WyjdŸ z gry
										Sounds.Stop("SWORD_LOBBY");
										exitGame();
									}else if(lobbyPanel.exit[i] == lobbyPanel.exit[4]){ // Wróæ
										lobbyPanel.startPanel(0);
										Sounds.Play("CLOSE_TIK");
									}
								}
							}
						break;
						case 2:
				
						break;
						case 3:
							if(lobbyPanel.premium[2].isClick(cursor.x,cursor.y)){ //Wróæ
								lobbyPanel.startPanel(0);
								Sounds.Play("CLOSE_TIK");
							}					
						break;
						case 5:
							for(local i = 0; i < lobbyPanel.charactercreate.len(); i++){
								if(i != 15){
									if(lobbyPanel.charactercreate[i].isClick(cursor.x,cursor.y)){
										if(lobbyPanel.charactercreate[i] == lobbyPanel.charactercreate[0]){ // Man
											visual[2] = mBody[0];
											lobbyPanel.updateLobbyVisual();
										}else if(lobbyPanel.charactercreate[i] == lobbyPanel.charactercreate[1]){ // Woman
											visual[2] = mBody[1];
											lobbyPanel.updateLobbyVisual();
										}else if(lobbyPanel.charactercreate[i] == lobbyPanel.charactercreate[4]){ // Model g³owy -
											local id = mHead.find((getPlayerVisual(heroId).headModel).toupper())
											id--;
											if(id < 0)
												id = mHead.len()-1;
										
											visual[0] = mHead[id];
											lobbyPanel.updateLobbyVisual();
										}else if(lobbyPanel.charactercreate[i] == lobbyPanel.charactercreate[5]){ // Model g³owy +
											local id = mHead.find((getPlayerVisual(heroId).headModel).toupper())
											id++;
											if(id > mHead.len()-1)
												id = 0;
										
											visual[0] = mHead[id];
											lobbyPanel.updateLobbyVisual();										
										}else if(lobbyPanel.charactercreate[i] == lobbyPanel.charactercreate[7]){ // textura g³owy -
											local id = getPlayerVisual(heroId).headTxt;
											id--;
											if(id < 0)
												id = txtHead;
												
											visual[1] = id;
											lobbyPanel.updateLobbyVisual();
										}else if(lobbyPanel.charactercreate[i] == lobbyPanel.charactercreate[8]){ // textura g³owy +
											local id = getPlayerVisual(heroId).headTxt;
											id++;
											if(id > txtHead)
												id = 0;
												
											visual[1] = id;
											lobbyPanel.updateLobbyVisual();																		
										}else if(lobbyPanel.charactercreate[i] == lobbyPanel.charactercreate[11]){ // textura cia³a -
											local id = getPlayerVisual(heroId).bodyTxt;
											id--;
											if(id < 0)
												id = txtBody;
										
											visual[3] = id;
											lobbyPanel.updateLobbyVisual();
										}else if(lobbyPanel.charactercreate[i] == lobbyPanel.charactercreate[12]){ // textura cia³a +
											local id = getPlayerVisual(heroId).bodyTxt;
											id++;
											if(id > txtBody)
												id = 0;
										
											visual[3] = id;
											lobbyPanel.updateLobbyVisual();										
										}else if(lobbyPanel.charactercreate[i] == lobbyPanel.charactercreate[17]){ // stworz
											if(lobbyPanel.charactercreate[14].realtext.len() >= 3){			
												local packet = Packet(PacketId.LOBBYPANEL_MAKECHARACTER);
												packet.writeString(lobbyPanel.charactercreate[14].realtext);
												local vis = getPlayerVisual(heroId);	
												packet.writeString(vis.bodyModel);
												packet.writeInt16(vis.bodyTxt);
												packet.writeString(vis.headModel);
												packet.writeInt16(vis.headTxt);
												packet.writeInt8(lobbyPanel.selectedMode)
												packet.send(RELIABLE);
											}else{
												lobbyPanel.error("Nazwa musi zawieraæ minimum 3 znaki!");
											}
										}else if(lobbyPanel.charactercreate[i] == lobbyPanel.charactercreate[20]){ // cofnij
											lobbyPanel.startPanel(0);
											Sounds.Play("CLOSE_TIK");									
										}
									}
								}
							}
							lobbyPanel.createlobby_currinput = -1;
							if(lobbyPanel.charactercreate[14].isClick(cursor.x,cursor.y)){
								lobbyPanel.charactercreate[14].setTxtColor(167, 143, 121);
								lobbyPanel.charactercreate[14].setActive(true);
								lobbyPanel.createlobby_currinput = 14;
								if(lobbyPanel.createlobby_currinput != 14){
									Sounds.Play("CHANGE_TIK");
								}
							}else{
								lobbyPanel.charactercreate[14].setTxtColor(255, 255, 255);
								lobbyPanel.charactercreate[14].setActive(false);
							}					
						break;
					}
				}
			}
		}
	}
	
	function onKeyInput(key,character){
		if(lobbyPanel != null){
			local lobbyPanelIsOpen = lobbyPanel.isOpen;
			if(lobbyPanelIsOpen != 0){
				switch(lobbyPanelIsOpen){
					case 5: // Panel tworzenia postaci
						if(lobbyPanel.createlobby_currinput == 14){
							if(allowKeys(key) && allowKeysSpecial(character.tochar())){
								lobbyPanel.charactercreate[lobbyPanel.createlobby_currinput].addLetter(character.tochar());
							}
							if(key == KEY_BACK){
								lobbyPanel.charactercreate[lobbyPanel.createlobby_currinput].delLetter(1);
							}
							lobbyPanel.charactercreate[lobbyPanel.createlobby_currinput].updText();
						}
					break;		
				}
			}
		}
	}
	
	function fixCam(){
		if(lobbyPanel.isStart == true){
			Camera.movementEnabled = false;
			Camera.setPosition(-114987,3543.36,141833);
			Camera.setRotation(0,258.578,0);
		}
	}
	
	function onWorldEnter(world){
		if(lobbyPanel.worldCurr != "V11X.ZEN"){
			local start = setTimer(lobbyPanel.fixCam, 200, 5);
		}
		lobbyPanel.worldCurr = "";
	}
	
	function onWorldChange(world){
		lobbyPanel.worldCurr = getWorld();
	}
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.LOBBYPANEL_ERROR:
				lobbyPanel.error(packet.readString(),packet.readBool());
			break;
			case PacketId.LOBBY_SHOWCREATECHARACTER:
				local id = packet.readInt8();
				if(lobbyPanel.startPanel(0) == false){
					lobbyPanel.selectedMode = id;
					lobbyPanel.startPanel(5);
				}
			break;
			case PacketId.LOBBY_SHOWCHARACTER:
				local id = packet.readInt8();
				lobbyPanel.charactername.updateMyButton(30 * PPI(),9.5 * PPI(),25 * PPI(),4 * PPI(),0,packet.readString());
				if(lobbyPanel.startPanel(0) == false){
					lobbyPanel.selectedMode = id;
					lobbyPanel.startPanel(6);
				}
				lobbyPanel.main[id].setTexture("MINI_HERO_T.TGA");
			break;
			case PacketId.LOBBYPANEL_STARTED:
				lobbyPanel.startLobby(false);
				lobbyPanel.startPanel(0);
				loginPanel.start(0);
				Player.LogedIn = true;
				guiValidate.setOpen(null);
				callEvent("onStartPlay");	
				setPlayerColor(heroId,255,0,0);
				lobbyPanel.isLoading = false;
				
				if((getPlayerVisual(heroId).bodyModel).toupper() == "HUM_BODY_BABE0"){
					applyPlayerOverlay(heroId, Mds.id("HUMANS_BABE.MDS"))
				}else{
					removePlayerOverlay(heroId, Mds.id("HUMANS_BABE.MDS"))
				}
				
				if(getPlayerHealth(heroId) < 20){
					setPlayerHealth(heroId,19)			
				}

				for(local i = 0; i < Option_SettingLength; i++)
					optionsPanel.updateOptionSetting(i,false)				
			break;
			case PacketId.LOBBY_FILLCHARACTERS:
				local id = packet.readInt8();
				lobbyPanel.main[id].setTexture("MINI_HERO_T.TGA");
			break;
			case PacketId.LOBBY_LOGOUT_ACCEPT:
				lobbyPanel.startPanel(0);
				lobbyPanel.startLobby(false);
				Main.refreshInterface();
				setPlayerVisual(heroId,"Hum_Body_Naked0",9,"Hum_Head_Pony",18);	
				loginPanel.start(1,true);	
				groups.start(false);		
			break;
			case PacketId.LOBBY_STATISTICS_FILL:
				local id = packet.readInt8();
				local text = packet.readString();
				lobbyPanel.characterStatistics[id].Update(text);				
			break;
			case PacketId.LOBBY_EQUIPITEM:
				local id = packet.readInt32();
				
				if(getItemInstanceFromIndex(id) == null)
					return;
					
				equipItem(heroId,getItemInstanceFromIndex(id));
				equipItemLobby.append(id);
			break;
			case PacketId.LOBBY_STARTLOADING:
				lobbyPanel.isLoading = true;
				lobbyPanel.showCharacterStatistics(false);
				setCursorVisible(false);
			break;
		}
	}
}

lobbyPanel <- LobbyPanel();
addEventHandler("onKeyInput", lobbyPanel.onKeyInput.bindenv(LobbyPanel));
addEventHandler("onMouseDown", lobbyPanel.onMouseDown.bindenv(LobbyPanel));
addEventHandler("onRender", lobbyPanel.onRender.bindenv(LobbyPanel));
addEventHandler("onPacket", lobbyPanel.onPacket.bindenv(LobbyPanel));
addEventHandler("onWorldEnter", lobbyPanel.onWorldEnter.bindenv(LobbyPanel));
addEventHandler("onWorldChange", lobbyPanel.onWorldChange.bindenv(LobbyPanel));