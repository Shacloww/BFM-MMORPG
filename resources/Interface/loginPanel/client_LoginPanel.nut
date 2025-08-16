class LoginPanel{
	isOpen = 0;
	main = null;
	welcome = null;
	login = null;
	register = null;
	savePass = false;
	lang = null;
	isOpenLang = false;
	LangSelectID = 0;

	constructor(){
		GUI();
	}
	
	function GUI(){
		local selectedLanguague = getLanguague()+"_LOGINPANEL";
	
		main = {
			lp_txt1 = Texture(32 * PPI(),33 * PPI(),22 * PPI(),3 * PPI(),"DLG_CONVERSATION.TGA"),
			lp_txt2 = Texture(32 * PPI(),39 * PPI(),22 * PPI(),3 * PPI(),"DLG_CONVERSATION.TGA"),

			rp_txt1 = Texture(32 * PPI(),31.5 * PPI(),22 * PPI(),3 * PPI(),"DLG_CONVERSATION.TGA"),
			rp_txt2 = Texture(32 * PPI(),37.5 * PPI(),22 * PPI(),3 * PPI(),"DLG_CONVERSATION.TGA"),
			rp_txt3 = Texture(32 * PPI(),43.5 * PPI(),22 * PPI(),3 * PPI(),"DLG_CONVERSATION.TGA"),

			login_currinput = -1,
			register_currinput = -1,
			errorTexture = Texture(27 * PPI(),60 * PPI(),32 * PPI(),3 * PPI(),"DLG_CONVERSATION.TGA"),
			errorText = MyButton2(27 * PPI(),60 * PPI(),32 * PPI(),3 * PPI(),0,"THIN_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			errorTimer = null,
		};
		welcome = { // Panel powitania
			// Texturka
			[0] = Texture(30 * PPI(),25 * PPI(),26 * PPI(),30 * PPI(),"BIG_BAR.TGA"),
			// Nag³ówek
			[1] = MyButton2(31 * PPI(),22 * PPI(),24 * PPI(),7 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_20_WHITE_HI.TGA","Battle for Myrtana"),
			// Buttony
			[2] = MyButton2(34 * PPI(),33 * PPI(),18 * PPI(),5 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA",Translate.Get(selectedLanguague,"welcome_LogInBtn")),
			[3] = MyButton2(34 * PPI(),39 * PPI(),18 * PPI(),5 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA",Translate.Get(selectedLanguague,"welcome_RegisterBtn")),
			[4] = MyButton2(34 * PPI(),45 * PPI(),18 * PPI(),5 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA",Translate.Get(selectedLanguague,"welcome_ExitBtn")),
		};
		
		login = { // Panel logowania
			[0] = MyButton2(32 * PPI(),22 * PPI(),22 * PPI(),7 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_20_WHITE_HI.TGA",Translate.Get(selectedLanguague,"login_HeaderText")),
			[1] = MyButton2(34 * PPI(),48 * PPI(),18 * PPI(),5 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA",Translate.Get(selectedLanguague,"login_AcceptBtn")),
			[2] = MyButton2(30.5 * PPI(),52 * PPI(),2 * PPI(),2.5 * PPI(),0,"MINI_ARROW_LEFT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[3] = MyInput(32 * PPI(),33 * PPI(),22 * PPI(),3 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA", "THIN_FRAME.TGA",0,25),
			[4] = MyInput(32 * PPI(),39 * PPI(),22 * PPI(),3 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA", "THIN_FRAME.TGA",0,25),
			[5] = MyText(32 * PPI(),30.75 * PPI(),22 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA",Translate.Get(selectedLanguague,"login_LoginText")),
			[6] = MyText(32 * PPI(),36.75 * PPI(),22 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA",Translate.Get(selectedLanguague,"login_PasswordText")),
			[7] = MyText(32 * PPI(),42.75 * PPI(),22 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA",Translate.Get(selectedLanguague,"login_SavePasswordText")),
			[8] = MyButton2(42 * PPI(),45 * PPI(),2 * PPI(),2 * PPI(),0,"MINI_EMPTY_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
		};
		register = { // Panel rejestracji
			[0] = MyButton2(32 * PPI(),22 * PPI(),22 * PPI(),7 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_20_WHITE_HI.TGA",Translate.Get(selectedLanguague,"register_HeaderText")),
			[1] = MyButton2(34 * PPI(),48 * PPI(),18 * PPI(),5 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA",Translate.Get(selectedLanguague,"register_AcceptBtn")),
			[2] = MyButton2(30.5 * PPI(),52 * PPI(),2 * PPI(),2.5 * PPI(),0,"MINI_ARROW_LEFT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[3] = MyInput(32 * PPI(),31.5 * PPI(),22 * PPI(),3 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA", "THIN_FRAME.TGA",0,25),
			[4] = MyInput(32 * PPI(),37.5 * PPI(),22 * PPI(),3 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA", "THIN_FRAME.TGA",0,25),
			[5] = MyInput(32 * PPI(),43.5 * PPI(),22 * PPI(),3 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA", "THIN_FRAME.TGA",0,25),
			[6] = MyText(32 * PPI(),29.25 * PPI(),22 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA",Translate.Get(selectedLanguague,"register_LoginText")),
			[7] = MyText(32 * PPI(),35.25 * PPI(),22 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA",Translate.Get(selectedLanguague,"register_PasswordText")),
			[8] = MyText(32 * PPI(),41.25 * PPI(),22 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA",Translate.Get(selectedLanguague,"register_RepeatPasswordText")),
		};
		
		lang = {
			[0] = ["PL", MyButton2((79 - 0.5) * PPI(),(75 +(4*0) - 0.5) * PPI(),(2.5 + 1) * PPI(),(2.5 + 1) * PPI(),0,"POLAND.TGA","FONT_OLD_10_WHITE_HI.TGA","")],
			[1] = ["EN", MyButton2(79 * PPI(),(75 +(4*1)) * PPI(),2.5 * PPI(),2.5 * PPI(),0,"UNITED_STATES.TGA","FONT_OLD_10_WHITE_HI.TGA","")],
		}

		login[4].setPass(true);
		register[4].setPass(true);
		register[5].setPass(true);	
	}
	
	function showLanguagues(toggle){
		isOpenLang = toggle;
		for(local i = 0; i < lang.len(); i++){
			lang[i][1].toggle(toggle);
		}
	}
	
	function updateLanguagueButton(i,non = true){
		if(loginPanel.LangSelectID == i)
			return;
	
		if(non)
			translateSet(loginPanel.lang[i][0]);
		
		if(loginPanel.LangSelectID != i){
			loginPanel.lang[loginPanel.LangSelectID][1].updateMyButton2(79 * PPI(),(75 +(4*loginPanel.LangSelectID)) * PPI(),2.5 * PPI(),2.5 * PPI(),0,"")
			loginPanel.lang[loginPanel.LangSelectID][1].toggle(true);
			
		}

		loginPanel.LangSelectID = i;
		
		loginPanel.lang[i][1].updateMyButton2((79 - 0.5) * PPI(),(75 +(4*i) - 0.5) * PPI(),(2.5 + 1) * PPI(),(2.5 + 1) * PPI(),0,"")
		loginPanel.lang[i][1].toggle(true);	
	}

	function error(text, val = true){
		if(main.errorTimer != null){
			killTimer(main.errorTimer);
			main.errorTimer = null;
			main.errorText.toggle(false);
		}

		main.errorText.updateMyButton(27 * PPI(),60 * PPI(),32 * PPI(),3 * PPI(),0,text)
		if(val){
			main.errorText.setTxtColor(255,0,0)
		}else{
			main.errorText.setTxtColor(70, 212, 70)
		}
		main.errorTexture.visible = true;
		main.errorText.setColor(226, 201, 180);
		main.errorText.toggle(true);

		main.errorTimer = setTimer(function(){
			loginPanel.main.errorTimer = null;
			loginPanel.main.errorText.toggle(false);
			loginPanel.main.errorTexture.visible = false;
		}, 5000, 1);
	}

	function start(val, exit = true){ //set
		(val == 0) ? welcome[0].visible = false : welcome[0].visible = true;
		switch(val){
			case 0: // Zamkniêcie panelu
				switch(isOpen){
					case 1: // Panel powitania

						for(local i = 1; i < welcome.len(); i++){
							welcome[i].toggle(false);
						}

					break;
					case 2: // Panel logowania

						for(local i = 0; i < login.len(); i++)
							login[i].toggle(false);

						main.lp_txt1.visible = false;
						main.lp_txt2.visible = false;

						main.login_currinput = -1;
						for(local i = 3; i < 5; i++){
							login[i].toggle(false);
							login[i].setActive(false);
							login[i].setTxtColor(255,255,255);
						}

					break;
					case 3: // Panel rejestracji

						for(local i = 0; i < register.len(); i++)
							register[i].toggle(false);

						main.rp_txt1.visible = false;
						main.rp_txt2.visible = false;
						main.rp_txt3.visible = false;

						main.register_currinput = -1;
						for(local i = 3; i < 6; i++){
							register[i].toggle(false);
							register[i].setActive(false);
							register[i].setTxtColor(255,255,255);
						}

					break;
				}
				main.errorText.toggle(false);
				main.errorTexture.visible = false;
			break;
			case 1: //Panel powitania
				for(local i = 1; i < welcome.len(); i++){
					welcome[i].toggle(true);
					welcome[i].setColor(226, 201, 180);
					if(i != 1)
						welcome[i].setTexture("LONG_BUTTON_OFF.TGA");
				}
				welcome[1].setColor(167, 143, 121);
			break;
			case 2:// Panel logowania
				main.login_currinput = -1;
				for(local i = 0; i < login.len(); i++){
					login[i].toggle(true);
					if(i == 5 || i == 6 || i == 7  || i == 1)
						login[i].setColor(226, 201, 180);

					if(i == 3 || i == 4){
						login[i].setActive(false);
						login[i].setTxtColor(255, 255, 255);
					}
				}

				login[1].setTexture("LONG_BUTTON_OFF.TGA");
				login[2].setTexture("MINI_ARROW_LEFT2_T.TGA");

				login[0].setColor(167, 143, 121);
				main.lp_txt1.visible = true;
				main.lp_txt1.top();
				main.lp_txt2.visible = true;
				main.lp_txt2.top();
				login[3].topinputtext();
				login[4].topinputtext();
				
				savePassword();
			break;
			case 3:// Panel rejestracji
				main.register_currinput = -1;
				for(local i = 0; i < register.len(); i++){
					register[i].toggle(true);

					if(i == 6 || i == 7  || i == 8 || i == 1)
						register[i].setColor(226, 201, 180);

					if(i == 3 || i == 4 || i == 5){
						register[i].setActive(false);
						register[i].setTxtColor(255, 255, 255);
					}
				}
				register[1].setTexture("LONG_BUTTON_OFF.TGA");
				register[2].setTexture("MINI_ARROW_LEFT2_T.TGA");

				register[0].setColor(167, 143, 121);

				main.rp_txt1.visible = true;
				main.rp_txt1.top();
				main.rp_txt2.visible = true;
				main.rp_txt2.top();
				main.rp_txt3.visible = true;
				main.rp_txt3.top();
				register[3].topinputtext();
				register[4].topinputtext();
				register[5].topinputtext();

			break;
		}

		if(exit){
			if(val != 0){
				Camera.setPosition(-107441,4105.83,131140);
				Camera.setRotation(20,-30,0);
				disableAllControls(false);
				Camera.movementEnabled = false;
				setCursorVisible(true);
				setCursorPosition(8192/2, 8192/2);
				//enableEvent_Render(true);
				setFreeze(true);
				hud.toggle(false);
				//Sounds.Play("SOUNDTRACK");
				showLanguagues(true);		
			}else{
				disableAllControls(true);
				Camera.movementEnabled = true;
				setCursorVisible(false);
				//enableEvent_Render(false);
				setFreeze(false);
				main.errorText.toggle(false);
				main.errorTexture.visible = false;
				Camera.setTargetPlayer(heroId);
				hud.toggle(true);
				Sounds.Stop("SOUNDTRACK");
				showLanguagues(false);	
			}
		}
		isOpen = val;
		return (val == 0) ? false : val;
	}

	function get(){
		return (isOpen == 0) ? false : isOpen;
	}
	
	function savePassword(){
		if(LocalStorage.getItem("savepassword") != null){
		
			loginPanel.savePass = LocalStorage.getItem("savepassword");
			if(LocalStorage.getItem("savepassword")){
				
				loginPanel.login[8].setTexture("MINI_EXIT.TGA");
				
				
				if(loginPanel.login[3].realtext == ""){
					loginPanel.login[3].addLetter(LocalStorage.getItem("nickname"));
					loginPanel.login[3].updText();
					loginPanel.login[4].addLetter(LocalStorage.getItem("password"));
					loginPanel.login[4].updText();
				}
			}
		}
	}
	
	function onKeyInput(key, character){
		if(loginPanel != null){
			local loginPanelIsOpen = loginPanel.isOpen;
			if(loginPanelIsOpen != 0){
				switch(loginPanelIsOpen){
					case 2: // Panel logowania
						if(loginPanel.main.login_currinput == 3 || loginPanel.main.login_currinput == 4){
							if(key == KEY_TAB){

								loginPanel.login[loginPanel.main.login_currinput].setTxtColor(255, 255, 255);
								loginPanel.login[loginPanel.main.login_currinput].setActive(false);

								loginPanel.main.login_currinput++;
								if(loginPanel.main.login_currinput > 4)
									loginPanel.main.login_currinput = 3;

								loginPanel.login[loginPanel.main.login_currinput].setTxtColor(167, 143, 121);
								loginPanel.login[loginPanel.main.login_currinput].setActive(true);

								Sounds.Play("CHANGE_TIK");
							}
							if(allowKeys(key) && allowKeysSpecial(character.tochar())){
								loginPanel.login[loginPanel.main.login_currinput].addLetter(character.tochar());
							}
							if(key == KEY_BACK){
								loginPanel.login[loginPanel.main.login_currinput].delLetter(1);
							}
							loginPanel.login[loginPanel.main.login_currinput].updText();
						}
					break;
					case 3: //Panel rejestracji
						if(loginPanel.main.register_currinput == 3 || loginPanel.main.register_currinput == 4 || loginPanel.main.register_currinput == 5){
							if(key == KEY_TAB){

								loginPanel.register[loginPanel.main.register_currinput].setTxtColor(255, 255, 255);
								loginPanel.register[loginPanel.main.register_currinput].setActive(false);

								loginPanel.main.register_currinput++;
								if(loginPanel.main.register_currinput > 5)
									loginPanel.main.register_currinput = 3;

								loginPanel.register[loginPanel.main.register_currinput].setTxtColor(167, 143, 121);
								loginPanel.register[loginPanel.main.register_currinput].setActive(true);

								Sounds.Play("CHANGE_TIK");
							}
							if(allowKeys(key) && allowKeysSpecial(character.tochar())){
								loginPanel.register[loginPanel.main.register_currinput].addLetter(character.tochar());
							}
							if(key == KEY_BACK){
								loginPanel.register[loginPanel.main.register_currinput].delLetter(1);
							}
							loginPanel.register[loginPanel.main.register_currinput].updText();
						}
					break;
				}
			}
		}
	}
	
	function onMouseDown(mouseBtn){
		if(mouseBtn == MOUSE_BUTTONLEFT){
			if(loginPanel != null){
				local loginPanelIsOpen = loginPanel.isOpen;
				if(loginPanelIsOpen != 0){
					local cursor = getCursorPosition();
					switch(loginPanelIsOpen){
						case 1: // Panel powitania
							for(local i = 2; i < loginPanel.welcome.len(); i++){
								if(loginPanel.welcome[i].isClick(cursor.x,cursor.y)){
									if(loginPanel.welcome[i] == loginPanel.welcome[2]){ // Zaloguj siê
										if(loginPanel.start(0, false) == false){
											loginPanel.start(2, false);
										}
									}
									if(loginPanel.welcome[i] == loginPanel.welcome[3]){ // Zarejestruj siê
										if(loginPanel.start(0, false) == false){
											loginPanel.start(3, false);
										}
									}
									if(loginPanel.welcome[i] == loginPanel.welcome[4]){ // WyjdŸ z gry
										exitGame();
									}
								}
							}
						break;
						case 2: // Panel logowania
							loginPanel.main.login_currinput = -1;
							for(local i = 3; i < 5; i++){ // Inputy login i hase³o
								if(loginPanel.login[i].isClick(cursor.x,cursor.y)){
									if(loginPanel.login[i] == loginPanel.login[3]){
										loginPanel.login[i].setTxtColor(167, 143, 121);
										loginPanel.login[i].setActive(true);
										loginPanel.main.login_currinput = 3;
										if(loginPanel.main.login_currinput != 4){
											Sounds.Play("CHANGE_TIK");
										}
									}
									else if(loginPanel.login[i] == loginPanel.login[4]){
										loginPanel.login[i].setTxtColor(167, 143, 121);
										loginPanel.login[i].setActive(true);
										loginPanel.main.login_currinput = 4;
										if(loginPanel.main.login_currinput != 4){
											Sounds.Play("CHANGE_TIK");
										}
									}
								}else{
									loginPanel.login[i].setTxtColor(255, 255, 255);
									loginPanel.login[i].setActive(false);
								}
							}

							if(loginPanel.login[1].isClick(cursor.x,cursor.y)){ //Zaloguj
								local packet = Packet(PacketId.LOGINPANEL_LOGININ);
								packet.writeString(loginPanel.login[3].realtext); //Login
								packet.writeString(loginPanel.login[4].realtext); //Has³o
								packet.send(RELIABLE);
								if(loginPanel.savePass){
									LocalStorage.setItem("nickname", loginPanel.login[3].realtext)
									LocalStorage.setItem("password", loginPanel.login[4].realtext)
								}
							}

							if(loginPanel.login[2].isClick(cursor.x,cursor.y)){ // Eskejp
								if(loginPanel.start(0, false) == false){
									loginPanel.start(1, false);
								}
							}
							
							if(loginPanel.login[8].isClick(cursor.x,cursor.y)){ //Save password
								if(loginPanel.savePass){
									loginPanel.savePass = false;
									LocalStorage.setItem("savepassword", false);
									loginPanel.login[8].setTexture("MINI_EMPTY.TGA");
								}else{
									loginPanel.savePass = true;
									LocalStorage.setItem("savepassword", true);
									loginPanel.login[8].setTexture("MINI_EXIT.TGA");
								}
							}
						break;
						case 3: // Panel rejestracji
							loginPanel.main.register_currinput = -1;
							for(local i = 3; i < 6; i++){ // Inputy login i hase³o
								if(loginPanel.register[i].isClick(cursor.x,cursor.y)){
									if(loginPanel.register[i] == loginPanel.register[3]){
										loginPanel.register[i].setTxtColor(167, 143, 121);
										loginPanel.register[i].setActive(true);
										loginPanel.main.register_currinput = 3;
										if(loginPanel.main.register_currinput != 3){
											Sounds.Play("CHANGE_TIK");
										}
									}
									else if(loginPanel.register[i] == loginPanel.register[4]){
										loginPanel.register[i].setTxtColor(167, 143, 121);
										loginPanel.register[i].setActive(true);
										loginPanel.main.register_currinput = 4;
										if(loginPanel.main.register_currinput != 4){
											Sounds.Play("CHANGE_TIK");
										}
									}
									else if(loginPanel.register[i] == loginPanel.register[5]){
										loginPanel.register[i].setTxtColor(167, 143, 121);
										loginPanel.register[i].setActive(true);
										loginPanel.main.register_currinput = 5;
										if(loginPanel.main.register_currinput != 5){
											Sounds.Play("CHANGE_TIK");
										}
									}
								}else{
									loginPanel.register[i].setTxtColor(255, 255, 255);
									loginPanel.register[i].setActive(false);
								}
							}

							if(loginPanel.register[1].isClick(cursor.x,cursor.y)){ //Zarejestruj

								if(loginPanel.register[3].realtext.len() >= 3 && loginPanel.register[4].realtext.len() >= 3  && loginPanel.register[5].realtext.len() >= 3){
									if(loginPanel.register[4].realtext  == loginPanel.register[5].realtext){
										local packet = Packet(PacketId.LOGINPANEL_REGISTER);
										packet.writeString(loginPanel.register[3].realtext);
										packet.writeString(loginPanel.register[4].realtext);
										packet.send(RELIABLE);
									}else{
										loginPanel.error("Podane has³a nie s¹ identyczne!");
									}
								}else{
									loginPanel.error("Login i has³o musz¹ zawieraæ minimum 3 znaki!");
								}

							}

							if(loginPanel.register[2].isClick(cursor.x,cursor.y)){ // Eskejp
								if(loginPanel.start(0, false) == false){
									loginPanel.start(1, false);
								}
							}
						break;
					}
				}
				if(loginPanel.isOpenLang){
					local cursor = getCursorPosition();
					for(local i = 0; i < loginPanel.lang.len(); i++){
						if(loginPanel.lang[i][1].isClick(cursor.x,cursor.y)){
							loginPanel.updateLanguagueButton(i);
						}
					}					
				}
			}
		}
	}
	
	function onRender(){
		if(loginPanel != null){
			local loginPanelIsOpen = loginPanel.isOpen;
			if(loginPanelIsOpen != 0){
				local cursor = getCursorPosition();
				switch(loginPanelIsOpen){
					case 1: // Panel powitania
						for(local i = 2; i < loginPanel.welcome.len(); i++){
							if(loginPanel.welcome[i].isClick(cursor.x,cursor.y)){
								if(loginPanel.welcome[i].getTexture() != "LONG_BUTTON_ON.TGA"){
									loginPanel.welcome[i].setTexture("LONG_BUTTON_ON.TGA")
									loginPanel.welcome[i].setColor(250, 221, 197);
									Sounds.Play("CHANGE_TIK");
								}
							}else{
								loginPanel.welcome[i].setTexture("LONG_BUTTON_OFF.TGA");
								loginPanel.welcome[i].setColor(226, 201, 180);
							}
						}
					break;
					case 2: // Panel logowania					
						if(loginPanel.login[2].isClick(cursor.x,cursor.y)){
							if(loginPanel.login[2].getTexture() != "MINI_ARROW_LEFT2.TGA"){
								loginPanel.login[2].setTexture("MINI_ARROW_LEFT2.TGA");
								Sounds.Play("CHANGE_TIK");
							}
						}else{
							loginPanel.login[2].setTexture("MINI_ARROW_LEFT2_T.TGA");
						}
						
						local button = loginPanel.login[8];
						local textura = button.getTexture();						
						if(button.isClick(cursor.x,cursor.y)){
							if(textura.find("_T") != null){
								button.setTexture(textura.slice(0, textura.len() - 6)+".TGA");
								Sounds.Play("CHANGE_TIK");
							}
						}else{
							if(textura.find("_T") == null){
								button.setTexture(textura.slice(0, textura.len() - 4)+"_T.TGA");
							}
						}						
						
						if(loginPanel.login[1].isClick(cursor.x,cursor.y)){
							if(loginPanel.login[1].getTexture() != "LONG_BUTTON_ON.TGA"){
								loginPanel.login[1].setTexture("LONG_BUTTON_ON.TGA")
								loginPanel.login[1].setColor(250, 221, 197);
								Sounds.Play("CHANGE_TIK");
							}
						}else{
							loginPanel.login[1].setColor(226, 201, 180);
							loginPanel.login[1].setTexture("LONG_BUTTON_OFF.TGA");
						}
					break;
					case 3: // Panel rejestracji
						if(loginPanel.register[2].isClick(cursor.x,cursor.y)){
							if(loginPanel.register[2].getTexture() != "MINI_ARROW_LEFT2.TGA"){
								loginPanel.register[2].setTexture("MINI_ARROW_LEFT2.TGA");
								Sounds.Play("CHANGE_TIK");
							}
						}else{
							loginPanel.register[2].setTexture("MINI_ARROW_LEFT2_T.TGA");
						}
						if(loginPanel.register[1].isClick(cursor.x,cursor.y)){
							if(loginPanel.register[1].getTexture() != "LONG_BUTTON_ON.TGA"){
								loginPanel.register[1].setTexture("LONG_BUTTON_ON.TGA")
								loginPanel.register[1].setColor(250, 221, 197);
								Sounds.Play("CHANGE_TIK");
							}
						}else{
							loginPanel.register[1].setColor(226, 201, 180);
							loginPanel.register[1].setTexture("LONG_BUTTON_OFF.TGA");
						}
					break;
				}
			}
		}
	}
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.LOGINPANEL_ERROR:
				loginPanel.error(packet.readString());
			break;
			case PacketId.LOGINPANEL_RUNLOBBY:
				if(loginPanel.start(0, false) == false){
					lobbyPanel.startLobby(true, packet.readInt32());
					loginPanel.welcome[0].visible = false;
				}
				//To do uruchamianie lobby....
			break;
		}
	}
	
	function onChangeLanguague(lang){
		loginPanel.GUI();
		loginPanel.start(loginPanel.isOpen,false);
		
		foreach(id, data in loginPanel.lang){
			if(data[0] == lang){
				loginPanel.updateLanguagueButton(id,false);
			}
		}
	}
}

loginPanel <- LoginPanel();
addEventHandler("onKeyInput", loginPanel.onKeyInput.bindenv(LoginPanel));
addEventHandler("onMouseDown", loginPanel.onMouseDown.bindenv(LoginPanel));
addEventHandler("onRender", loginPanel.onRender.bindenv(LoginPanel));
addEventHandler("onPacket", loginPanel.onPacket.bindenv(LoginPanel));
addEventHandler("onChangeLanguague", loginPanel.onChangeLanguague.bindenv(LoginPanel));