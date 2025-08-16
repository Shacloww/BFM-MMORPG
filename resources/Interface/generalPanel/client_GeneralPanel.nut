/*

	Developed by: Retrok

*/
local textHelp = "[#00d62b]Skróty klawiszowe i komendy:\nB - panel statystyk postaci\nC - wyposa¿enie postaci\nTAB - ekwipunek\nN - dziennik zadañ\nM - mapa œwiata\nZ (trzymaæ) - sprint\nT - chat\nCTRL - interakcja z NPC\nCTRL+H - Handel\n/stuck - odblokowanie postaci\n\n[#fff700]Ekwipunek:\nLPM - u¿ycie/na³o¿enie\nPPM - wyrzucenie\nDodawanie HOTKEYA - Trzymanie CTRL + przesuniêcie przedmiotu na pasek szybkiego wyboru\nSystem wzmocnieñ - Trzymanie CTRL + po³¹czenie kamienia z wybranym przedmiotem\nDodanie przedmiotu na chat - Trzymanie CTRL + przesuniêcie przedmiotu na chat\nChowanie do magazynu - Trzymanie CTRL + przesuniêcie do magazynu\nWyci¹ganie z magazynu - LPM na przedmiot\n\n[#ffbb00]Grupa:\nCTRL+G - Dodanie do grupy\nlub /grupa zapros id\nlub /grupa zapros nazwagracza\n/grupa opusc - wyjœcie z grupy\n\n[#001aff]Statystyki:\nSi³a - zwiêkszenie obra¿eñ mieczy, toporów i obuchów\nZrêcznoœæ - zwiêkszenie obra¿eñ szpad, w³óczni i ³uków\nInteligencja - zwiêkszenie obra¿eñ kosturów i run\nWitalnoœæ - zwiêkszenie iloœci punktów ¿ycia\nM¹droœæ - Zwiêkszenie iloœci punktów many\nRegeneracja HP - regeneracja punktów ¿ycia /5s\nRegenracja MP - regenracja punktów many /5s\nKondycja - zwiêkszenie d³ugoœci sprintu\nPercepcja - szansa na³o¿enia specjalnego\n";

local generalData = [];

class GeneralPanel {
	main = null;
	isOpen = false;
	begin = 0;
	isPressedStripe = false;
	tickDelay = getTickCount();

	constructor(){
		GUI();
	}
	
	function GUI(){
		main = {
			[0] = MyButton2(30.5 * PPI(),55.75 * PPI(),2 * PPI(),2.5 * PPI(),0,"MINI_ARROW_LEFT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[1] = MyButton2(32 * PPI(),20 * PPI(),22 * PPI(),7 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_20_WHITE_HI.TGA","POMOC"),
			[2] = Texture(30 * PPI(),23 * PPI(),26 * PPI(),36 * PPI(),"BIG_BAR.TGA"),
			[3] = Texture(30.6 * PPI(),26.8 * PPI(),22 * PPI(),28.7 * PPI(),"PAPER_01.TGA"),
			[4] = MyStripe(53.5 * PPI(), 28 * PPI(), 1.7 * PPI(), 27 * PPI(), 1.39 * PPI(), 3 * PPI(), "SCROLL_FRAME.TGA", "MID_BUTTON_VERT.TGA"),	
			[5] = MyButton2(53.5 * PPI(),26 * PPI(),1.7 * PPI(),2.2 * PPI(),0,"MINI_ARROW_TOP2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[6] = MyButton2(53.5 * PPI(),55 * PPI(),1.7 * PPI(),2.2 * PPI(),0,"MINI_ARROW_BOT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
		}
	}

	function start(val){
		if(val == isOpen)
			return;
	
		if(val)
			tickDelay = getTickCount() + 500;
		isOpen = val;
		begin = 0;	
		isPressedStripe = false;
		for(local i = 0; i < main.len(); i++){
			if("type" in main[i]){
				main[i].toggle(val);
			}else{
				main[i].visible = val;
			}
		}
		
		if(val){
			local rpos = main[4].getSliderPosition();
			main[4].setSliderPosition(rpos[0],28.5 * PPI());
			main[1].setColor(167, 143, 121);
			main[1].topbutton2();
			main[0].topbutton2();
		}else{
			generalData = [];
			
			helpPanel.start(false);
			rankingPanel.start(false);
		}	
	}
	
	function setHeader(head){
		main[1].Update(head);
	}
	
	function fillData(_text){
		local idLabelText = generalData.len();
		
		local texform = split(_text,"\n");
		foreach(id,splittext in texform){
			local colorRGB = {r = 226,g = 201,b = 180}
			local checkEqual = splittext.find("[");
			local checkComma = splittext.find("]");

			if(checkEqual != null || checkComma != null){
				colorRGB = hexToRgb(splittext.slice(checkEqual+2, checkComma))
				//print(splittext.slice(checkEqual+2, checkComma));
				splittext = split(splittext,"]")[1]
			}		
		
			local message = splittext;		
			local sliceText = getlenFromWidth(splittext,main[3].getSize().width - (2*PPI()))
			foreach(idSlice, sliceNum in sliceText){
				local makeDraw = Draw(0,0,message.slice(0, sliceNum))
				makeDraw.setScale(0.88,0.8);
				
				
				makeDraw.color.set(colorRGB.r, colorRGB.g, colorRGB.b);
				generalData.append(makeDraw);
				message = message.slice(sliceNum);
			}		
		}

		if(generalPanel.isOpen)
			generalPanel.showList();
	}
	
	function clearData(){
		generalData = [];
	}
	
	function showList(){
		local count = 0;
		foreach(id, data in generalData){
			if(id >= begin){
				if(count <= 14){
					//show
					local windowPos = main[3].getPosition();
					
					windowPos.x += 1*PPI();
					windowPos.y += (1.75 * count) * PPI();
					
					data.setPosition(windowPos.x, windowPos.y + (1.25*PPI()));
					data.visible = true;
					data.top();
				}else{
					//hide
					data.visible = false;
				}
				count++;			
			}else{
				//hide
				data.visible = false;
			}
		}
	}
	
	function scrollList(value){
		local len = generalData.len() - 14;
		
		if(value == begin)
			return;
		
		if (len < 0) len = 0;
		
		begin = value;

		if(begin < 0){
			begin = 0;
		}else if(begin > len){
			begin = len;
		}
		
		generalPanel.showList();	
	}
	
	function updateBegin(){
		local rpos = main[4].getSliderPosition();
		local size = main[4].getSize();
		local pos = main[4].getPosition(); 

		local pt = ceil(((rpos[1]-pos[1])-2*PPI())/(size[1]/(generalData.len())));
		scrollList(pt);		
	}
	
	function onMouseDown(mouseBtn){
		if(generalPanel != null){
			if(generalPanel.isOpen){
				if(getTickCount() >= generalPanel.tickDelay){ 
					local cursor = getCursorPosition();
					if(generalPanel.main[5].isClick(cursor.x,cursor.y)){ //Up
						generalPanel.onMouseWheel(0.5)
					}
					if(generalPanel.main[6].isClick(cursor.x,cursor.y)){ // Down
						generalPanel.onMouseWheel(-0.5)
					}
					
					if(generalPanel.main[0].isClick(cursor.x,cursor.y)){ // stop
						if(lobbyPanel.isOpen != 0){
							lobbyPanel.startPanel(0);		
						}
						
						if(escapePanel.isOpen){
							escapePanel.start(true, false);
						}
						
						Sounds.Play("CLOSE_TIK");
						generalPanel.start(false);
					}	
				}
			}
		}	
	}
	
	function onRender(){
		if(generalPanel != null){
			if(generalPanel.isOpen){
				if(getTickCount() >= generalPanel.tickDelay){ 
					local cursor = getCursorPosition();
				
					if(generalPanel.main[0].isClick(cursor.x,cursor.y)){
						if(generalPanel.main[0].getTexture() != "MINI_ARROW_LEFT2.TGA"){
							generalPanel.main[0].setTexture("MINI_ARROW_LEFT2.TGA");
							Sounds.Play("CHANGE_TIK");
						}
					}else{
						generalPanel.main[0].setTexture("MINI_ARROW_LEFT2_T.TGA");
					}
					if(generalPanel.main[5].isClick(cursor.x,cursor.y)){
						if(generalPanel.main[5].getTexture() != "MINI_ARROW_TOP2.TGA"){
							generalPanel.main[5].setTexture("MINI_ARROW_TOP2.TGA");
							Sounds.Play("CHANGE_TIK");
						}
					}else{
						generalPanel.main[5].setTexture("MINI_ARROW_TOP2_T.TGA");
					}
					if(generalPanel.main[6].isClick(cursor.x,cursor.y)){
						if(generalPanel.main[6].getTexture() != "MINI_ARROW_BOT2.TGA"){
							generalPanel.main[6].setTexture("MINI_ARROW_BOT2.TGA");
							Sounds.Play("CHANGE_TIK");
						}
					}else{
						generalPanel.main[6].setTexture("MINI_ARROW_BOT2_T.TGA");
					}				
				
					if(isMouseBtnPressed(MOUSE_BUTTONLEFT)){
						local size = generalPanel.main[4].getSize();
						local pos = generalPanel.main[4].getPosition();
						if (cursor.x >= pos[0] && cursor.x <= pos[0]+size[0] && cursor.y >= pos[1] + 1.1*PPI() && cursor.y <= pos[1]+size[1] - 0.05*PPI()){
							generalPanel.isPressedStripe = true;
							local rpos = generalPanel.main[4].getSliderPosition();
							generalPanel.main[4].setSliderPosition(rpos[0],cursor.y - 0.90*PPI());
						}
						if(generalPanel.isPressedStripe != false){
							if (cursor.y >= pos[1] + 1.1*PPI() && cursor.y <= pos[1]+size[1] - 0.05*PPI()){
								if(generalData.len() != 0){
									local rpos = generalPanel.main[4].getSliderPosition();
									generalPanel.main[4].setSliderPosition(rpos[0],cursor.y - 0.90*PPI());
									generalPanel.updateBegin();
								}
							}
						}
					}else{
						generalPanel.isPressedStripe = false;
					}	
				}
			}		
		}	
	}
	
	function onMouseWheel(value){
		if(generalPanel != null){
			if(generalPanel.isOpen){
				if(value == 1)
					value = 0.5;
					
				if(value == -1)
					value = -0.5;
					
				local txtBGpos = generalPanel.main[2].getPosition();
				local txtBGsize = generalPanel.main[2].getSize();
				local cursor = getCursorPosition();
				if (cursor.x >= txtBGpos.x && cursor.x <= txtBGpos.x + txtBGsize.width && cursor.y >= txtBGpos.y && cursor.y <= txtBGpos.y + txtBGsize.height){
				
					local rpos = generalPanel.main[4].getSliderPosition();
					local size = generalPanel.main[4].getSize();
					local pos = generalPanel.main[4].getPosition();
					local posY = rpos[1] -= (value * PPI());
					if(posY >= pos[1] + 0.2*PPI() && posY <= pos[1]+size[1] - 3.2*PPI()){
						generalPanel.main[4].setSliderPosition(rpos[0],posY);
						generalPanel.updateBegin();
					}
				}
			}		
		}
	}
}

generalPanel <- GeneralPanel();
addEventHandler("onMouseDown", generalPanel.onMouseDown.bindenv(GeneralPanel));
addEventHandler("onRender", generalPanel.onRender.bindenv(GeneralPanel));
addEventHandler("onMouseWheel", generalPanel.onMouseWheel.bindenv(GeneralPanel));