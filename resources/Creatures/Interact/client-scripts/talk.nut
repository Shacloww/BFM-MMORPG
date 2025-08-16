/*

	Retrok

*/
local talk = {Text = [], Data = {}};
local textData = null;

class Talk_DialogPanel {

	isOpen = false;
	main = null;
	cooldownTalk = null;
	sequenceTalk = 1;
	talkTargetCount = 0;
	talkCharacterCount = 1;

	constructor(){
		GUI();
	}
	
	function GUI(){
		main = [
			Texture(25 * PPI(),5 * PPI(),35 * PPI(),13 * PPI(),"BASIC_BAR.TGA"),
			MyText(25 * PPI(),5.75 * PPI(),35 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Nickname"),
			MyButton2(57.5 * PPI(),5.75 * PPI(),2 * PPI(),2.5 * PPI(),0,"MINI_EXIT_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
		];
		
		main[1].setColor(226, 201, 180);
	}
	
	function start(togg, cooldown = null){
		cooldownTalk = cooldown;
		isOpen = togg;
		
		if(guiValidate.getOpen() == null)
			hud.toggle(!togg)
		
		for(local i = 0; i < main.len(); i++){
			if("type" in main[i]){
				main[i].toggle(togg);
			}else{
				main[i].visible = togg;
			}
		}

		if(togg){
			loadText();
		}else{
			sequenceTalk = 1;
			talk.Text = [];
			talk.Data = {};
			textData = null;
			talkTargetCount = 0;
			talkCharacterCount = 1;			
		}
	}
	
	function loadText(){
		local bgPos = main[0].getPosition();
		local bgSize = main[0].getSize();
		
		local offset = 0;
		switch(talk.Text.len()){
			case 1:
				offset = 11.25
			break;
			case 2:
				offset = 10.75;
			break;
			case 3:
				offset = 10;
			break;			
			case 4:
				offset = 9.5;
			break;
		}
		if(talk.Text.len() >= 5)
			offset = 9.5;

		foreach(id, data in talk.Text){
			if(id < 4){
				local calcheight = data.height + (0.10 * PPI());
				data.visible = true;
				data.setPosition(27.5*PPI(),(offset*PPI()) + (calcheight * id));
			}
		}
	}
	
	function show(data){
		local _text = "Text" in data ? data.Text : "";
		local _wav = "Wav" in data ? data.Wav : null;
		local _action = "Action" in data ? data.Action : null;
		local _tittle = "Tittle" in data ? data.Tittle : "";
		local _color = "Color" in data ? data.Color : [255, 255, 255];
		local _begins = "Begins" in data ? data.Begins : "character";
		
		textData = "Data" in data ? data.Data : null;

		if(_text == "" || _action == null) return;
		
		if(textData != null)
			textData.begins <- _begins
		
		talk.Text = [];
		
		main[1].Update(_tittle);
		
		//Cut text
		local message = _text;
		local dziabanie = getlenFromWidth(_text, 30*PPI(), 2)
		foreach(idText, dataText in dziabanie){
			local makedraw = Draw(0,0,message.slice(0, dataText))
			makedraw.color.set(_color[0],_color[1],_color[2])
			makedraw.setScale(0.88,0.8);
			talk.Text.append(makedraw);
			message = message.slice(dataText);	
		}
		
		local calculateLengthCall = getTickCount() + (100 * _text.len()) //MS
		start(true, calculateLengthCall)
		
		if(_begins == "target"){
			//talk_DialogPanel.sequenceTalk++;
			//talk_DialogPanel.talkTargetCount++;
		}
	}
		
	
	function endSequence(){
		talk_DialogPanel.sequenceTalk++;
		if(textData != null){
			if(talk_DialogPanel.sequenceTalk % 2 == 0){
				local creature_data = AI.Data.Get(textData.actualIndex)
				if(talk_DialogPanel.talkTargetCount in textData.target){
					local message = textData.target[talk_DialogPanel.talkTargetCount][0];
					talk_DialogPanel.show({Tittle = creature_data.name.polish, Text = message, Action = "SUCCESS", Data = textData});
					talk_DialogPanel.talkTargetCount++;

					return;
				}
			}else{
				if(talk_DialogPanel.talkCharacterCount in textData.character){
					local message = textData.character[talk_DialogPanel.talkCharacterCount][0];
					talk_DialogPanel.show({Tittle = getPlayerName(heroId), Text = message, Action = "SUCCESS", Data = textData});
					talk_DialogPanel.talkCharacterCount++;

					return;
				}
			}	
			
			callEvent("onEndDialog",textData.actualIndex,textData.questIndex,textData.questAdditionalIndex);
		}
		talk_DialogPanel.start(false);
	}
	
	function onRender(){
		if(talk_DialogPanel != null){
			if(talk_DialogPanel.isOpen){
				local cursor = getCursorPosition();
				if(talk_DialogPanel.cooldownTalk != null){
					if(getTickCount() >= talk_DialogPanel.cooldownTalk){
						talk_DialogPanel.endSequence();
					}
				}
				
				if(talk_DialogPanel.main[2].isClick(cursor.x,cursor.y)){	
					if(talk_DialogPanel.main[2].getTexture() != "MINI_EXIT.TGA"){
							talk_DialogPanel.main[2].setTexture("MINI_EXIT.TGA");
							Sounds.Play("CHANGE_TIK");
					}
				}else{
					talk_DialogPanel.main[2].setTexture("MINI_EXIT_T.TGA");
				}
			}
		}
	}
	
	function onMouseDown(mouseBtn){
		if(talk_DialogPanel != null){
			if(talk_DialogPanel.isOpen){
				local cursor = getCursorPosition();
				if(talk_DialogPanel.main[2].isClick(cursor.x,cursor.y)){	
					talk_DialogPanel.start(false);
				}
			}
		}	
	}
	
	function onKeyDown(key){
		if(talk_DialogPanel != null){
			if(talk_DialogPanel.isOpen){
				if(key == hotKeys.key_rewind){
					talk_DialogPanel.endSequence();
				}
			}
		}	
	}

	function onHideTalk(){
		talk_DialogPanel.start(false);
	}
}

talk_DialogPanel <- Talk_DialogPanel();
addEventHandler("onKeyDown", talk_DialogPanel.onKeyDown.bindenv(this));
addEventHandler("onMouseDown", talk_DialogPanel.onMouseDown.bindenv(this));
addEventHandler("onRender", talk_DialogPanel.onRender.bindenv(this));
addEventHandler("onHideTalk", talk_DialogPanel.onHideTalk.bindenv(this));

//If player death stop panel and other actions 