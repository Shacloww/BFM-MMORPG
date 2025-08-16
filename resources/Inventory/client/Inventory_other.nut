/*
 
  Developed by: Retrok
  
*/

class CharacterLogic extends Inventory {
	rowCount = 18;
	isOpenCumulative = false;
	charGui = null;
	cumBegin = 0;
	pressedSlider = false;
	Cumulative = null;
	ItemMode = false;
	currentFill = -1;
	showDelay = 0;
	delayInteractItem = 0;
	
	constructor(){
		GUI();
	}
	
	function GUI(){
		charGui = {
			[0] = MyStripe(75.2 * PPI(), 30.2 * PPI(), 1.7 * PPI(), 32 * PPI(), 1.39 * PPI(), 3 * PPI(), "SCROLL_FRAME.TGA", "MID_BUTTON_VERT.TGA"),
			[1] = MyButton2(75.2 * PPI(),28.2 * PPI(),1.7 * PPI(),1.7 * PPI(),0,"MINI_ARROW_TOP2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[2] = MyButton2(75.2 * PPI(),62.3 * PPI(),1.7 * PPI(),1.7 * PPI(),0,"MINI_ARROW_BOT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
		}
		
		Cumulative = Import({table = "Cumulative"});	
	}
	
	function addCumulative(data){
		local _text = "text" in data ? data.text : "";
		local _instance = "instance" in data ? data.instance : "ITMI_GOLD";
		local _color = "color" in data ? data.color : {r = 255, g = 255, b = 255};
		local _type = "type" in data ? data.type : "text";
		local _id_item = "id_item" in data ? data.id_item : -1;
	
		local id = Cumulative.len();
		local txtBGpos = inventory.bgTxt.getPosition();
		local txtBGsize = inventory.bgTxt.getSize();

		local off = 2;
		if(_type == "item")
			off = 5.5;
		
		local next = (28.5*PPI()) + ((off*PPI()) * id+1);
		
		local obj = null;
		if(_type == "text"){
			obj = MyText(txtBGpos.x,next,txtBGsize.width,0,"FONT_OLD_10_WHITE_HI.TGA",_text)
			obj.setDrawColor(_color.r,_color.g,_color.b);
			obj.setScale(0.88,0.8)
		}else if(_type == "item"){
			obj = MyItem(70*PPI(),next, 2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "" /* amount */ , ""/* level */, getItemInstanceFromIndex(_instance), "INV_BACKGROUND_SLOT.TGA",2*PPI());
			obj.itcolor(_color.r,_color.g,_color.b);
		}
		
		Cumulative[id] <- {object = obj, color = {r = _color.r, g = _color.g, b = _color.b}, id = _id_item}
		
		if(isOpenCumulative){
			updateCumulativeList();
		}
		return id;
	}
	
	function getLen(){
		return Cumulative.len();
	}
	
	function removeLastCumulative(){
		local id = Cumulative.len()-1;
		
		Cumulative[id].object.toggle(false);
		if(Cumulative[id].object.type == "myItem")
			Cumulative[id].object.bgtoggle(false);
		
		delete Cumulative[id]
		
		if(isOpenCumulative){
			updateCumulativeList();
		}
	}
	
	function clearCumulative(){
		foreach(cum in Cumulative){
			cum.object.toggle(false);
			if(cum.object.type == "myItem")
				cum.object.bgtoggle(false);
		}
		
		Cumulative = {};
		currentFill = -1;
		
		return true;
	}
	
	function changeItem(toggle,type = -1){
		if(toggle){
			clearCumulative();
			ItemMode = true;	
			if(type != -1)
				fillCharacterItems(type);
				
			if(Cumulative.len() == 0)
				changeItem(false);
		}else{
			ItemMode = false;
			clearCumulative();
			DamageSystem.fillCharacterCumulative();
		}
	}
	
	function fillCharacterItems(i){
		if(i == currentFill)
			return;
		currentFill = i;
		
		local types = "";

		local invPartToNumber = Import({table = "invPartToNumber"});
		foreach(_id,dat in invPartToNumber){
			if(dat.id == i && _id.find("RUNE") == null)
				types = _id;
		}
		
		if(types == "" || types == "ARROW" || types == "BELT")
			return;
			
		if(types.find("RING") != null)
			types = "RING";
	
		local ItemsSort = Import({table = "ItemsSort"});
		local ItemList = Import({table = "ItemList"});
		foreach(id, dat in ItemsSort){
			if(dat in ItemList){
				local data = ItemList[dat];
				local it = Item.Get(getItemInstanceFromIndex(data.instance));
				if(it != null && it.type != "ARROW" && it.type != "BELT"){
					local im = it.type;
					if("mode" in it){
						im = it.mode
						local access = true;
					
						if("mode" in it && (it.mode).find("RING") != null)
							im = "RING";
						
						if(it.mode == "1H" || it.mode == "2H")
							im = "MEELE";
							
						if(it.mode == "BOW" || it.mode == "CBOW")
							im = "RANGED";		
					
						
						local access = inventory.checkRequiredStatistics(data.instance);
			
						if(im == types){
							if(access){
								addCumulative({
									instance = data.instance,
									type = "item",
									color = {
										r = 255, 
										g = 0, 
										b = 0,
									},
									id_item = dat,
								});
							}
						}
					}
				}
			}
		}
	}
	
	function start(val){
		if(val != true && val != false)
			return;
			
		if(val)
			DamageSystem.fillCharacterCumulative();
			
			
		delayInteractItem = getTickCount();	
		cumBegin = 0;
		ItemMode = false;
		pressedSlider = false;
		currentFill = -1;
		local rpos = charGui[0].getSliderPosition();
		charGui[0].setSliderPosition(rpos[0],30.55 * PPI());
		
		showDelay = Utils.timeNow();
		
		for(local i = 0; i < charGui.len(); i++){
			charGui[i].toggle(val);
		}
			
		foreach(cum in Cumulative){
			if(cum.object.type == "myText" && val == true)
				cum.object.setDrawColor(cum.color.r,cum.color.g,cum.color.b);
		}
		
		(val == true) ? isOpenCumulative = true : isOpenCumulative = false;
		
		if(val == false) clearCumulative(); 
			
		if(val) updateCumulativeList();
	}
	
	function scrollCumulativeList(value){
		local rowc = rowCount;
		value = value*1
		
		if(cumBegin == value)
			return; 
			
		if(ItemMode)
			rowc = 6;

		local len = (Cumulative.len())-rowc;

		if (len < 0){ 
			cumBegin = 0;
			updateCumulativeList();
			return;
		}

		
		
		if(value < 0){
			cumBegin = 0;
			return;
		}
		
		if(len - value <= -1){
			cumBegin = cumBegin;
			return;
		}else{
			cumBegin = value;
		}
		
		
		len = (Cumulative.len())-rowc;
		if(len - cumBegin <= -1){
			cumBegin = cumBegin - 1;
			return;
		}	
		
		updateCumulativeList();	
	}
	
	function updateCumulativeList(){
		local rowc = rowCount;
		local count = [0,0];
		if(ItemMode)
			rowc = 6;		
		
		foreach(id, cum in Cumulative){
			cum.object.toggle(false);
			if(cum.object.type == "myItem")
				cum.object.bgtoggle(false);
			
			if(count[0] >= cumBegin){
				if(count[1] <= (rowc-1)){
					if(cum.object.type == "myText"){
						local txtPos = cum.object.getDrawPosition();
						local pos_y = (28.5*PPI()) + ((2*PPI()) * count[1]+1);
						cum.object.setDrawPosition(txtPos[0],pos_y);
					}else if(cum.object.type == "myItem"){
						local txtPos = cum.object.getBgPosition()
						local pos_y = (28.5*PPI()) + ((5.5*PPI()) * count[1]+1);
						cum.object.changeInvItem(70*PPI(),pos_y);
					}
					count[1]++;
					cum.object.toggle(true);
					if(cum.object.type == "myItem")
						cum.object.bgtoggle(true);
				}
			}
			count[0]++;
		}	
	}
	
	function updateBeginCumulative(){
		local rpos = charGui[0].getSliderPosition();
		local size = charGui[0].getSize();
		local pos = charGui[0].getPosition(); 
		if(Cumulative.len() != 0){
			local pt = ceil(((rpos[1]-pos[1])-2*PPI())/(size[1]/(Cumulative.len())));
			scrollCumulativeList(pt);
		}		
	}
	
	function onRender(){
		if(characterLogic != null && characterLogic.isOpenCumulative){
			local cursor = getCursorPosition();
			
			for(local i = 1; i < 14; i++){
				local pos = 0;
				local size = 0;
				if(inventory.invGui[i].type == "myItem"){
					pos = inventory.invGui[i].getBgPosition();
					size = inventory.invGui[i].getBgSize();					
				}else{
					pos = inventory.invGui[i].getPosition();
					size = inventory.invGui[i].getSize();						
				}
				if (cursor.x >= pos[0] && cursor.x <= pos[0]+size[0] && cursor.y >= pos[1] && cursor.y <= pos[1]+size[1]){
					if(characterLogic.currentFill != i){
						characterLogic.showDelay = Utils.timeNow()+20;
						characterLogic.changeItem(true,i);
					}
				}else{
					if(characterLogic.currentFill == i){
						if(Utils.timeNow() >= characterLogic.showDelay)
							characterLogic.changeItem(false,i);
					}
				}
			}
			
			if(characterLogic.ItemMode){
				foreach(id, cum in characterLogic.Cumulative){
					if(cum.object.type == "myItem"){
						if(cum.object.getBgVisible()){
							local color = cum.object.getBgColor();
							local pos = cum.object.getBgPosition();
							local size = cum.object.getBgSize();
							if (cursor.x >= pos[0] && cursor.x <= pos[0]+size[0] && cursor.y >= pos[1] && cursor.y <= pos[1]+size[1]){
								if(cum.object.getbgtexture() != "FRAME_RED_EMPTY.TGA"){
									cum.object.bgtexture("FRAME_RED_EMPTY.TGA");
								}							
								if(cum.id != -1){	
									inventory.showDescription(id,cum.id);
									inventory.updateDescription();
								}
							}else{
								if(cum.object.getbgtexture() == "FRAME_RED_EMPTY.TGA"){
									cum.object.bgtexture("INV_BACKGROUND_SLOT.TGA");
								}							
							}

							local ItemList = Import({table = "ItemList"});
							if(cum.id in ItemList){
								if(ItemList[cum.id].isUse == 1){
									if(cum.object.getbgtexture() != "FRAME_GREEN_EMPTY.TGA"){
										cum.object.bgtexture("FRAME_GREEN_EMPTY.TGA");
									}
								}else{
									if(cum.object.getbgtexture() == "FRAME_GREEN_EMPTY.TGA"){
										cum.object.bgtexture("INV_BACKGROUND_SLOT.TGA");
									}									
								}
							}
						}
					}			
				}
			}
			if(isMouseBtnPressed(MOUSE_BUTTONLEFT)){
				local size = characterLogic.charGui[0].getSize();
				local pos = characterLogic.charGui[0].getPosition();
				if (cursor.x >= pos[0] && cursor.x <= pos[0]+size[0] && cursor.y >= pos[1] + 1.25*PPI() && cursor.y <= pos[1]+size[1] - 2.4*PPI()){
					characterLogic.pressedSlider = true;
					local rpos = characterLogic.charGui[0].getSliderPosition();
					characterLogic.charGui[0].setSliderPosition(rpos[0],cursor.y - 0.90*PPI());
				}
				if(characterLogic.pressedSlider != false){
					if (cursor.y >= pos[1] + 1.25*PPI() && cursor.y <= pos[1]+size[1] - 2.4*PPI()){
						if(characterLogic.Cumulative.len() != 0){
							local rpos = characterLogic.charGui[0].getSliderPosition();
							characterLogic.charGui[0].setSliderPosition(rpos[0],cursor.y - 0.90*PPI());
							characterLogic.updateBeginCumulative();
						}
					}
				}
			}else{
				characterLogic.pressedSlider = false;
			}		
		}
	}
	
	function onMouseDown(mouseBtn){
		if(characterLogic != null && characterLogic.isOpenCumulative){
			if(mouseBtn == MOUSE_BUTTONLEFT){
				local cursor = getCursorPosition();	
				if(characterLogic.charGui[1].isClick(cursor.x,cursor.y))
					onMouseWheel(0.5)
					
				if(characterLogic.charGui[2].isClick(cursor.x,cursor.y))
					onMouseWheel(-0.5)
					
				if(characterLogic.ItemMode){
					foreach(id, cum in characterLogic.Cumulative){
						if(cum.object.type == "myItem"){
							if(cum.object.getBgVisible()){
								local color = cum.object.getBgColor();
								local pos = cum.object.getBgPosition();
								local size = cum.object.getBgSize();
								if (cursor.x >= pos[0] && cursor.x <= pos[0]+size[0] && cursor.y >= pos[1] && cursor.y <= pos[1]+size[1]){
									local ItemList = Import({table = "ItemList"});	
									if(!isPlayerInWater(heroId)){
										if(getTickCount() >= characterLogic.delayInteractItem){
											inventory.interactItem(ItemList[cum.id].instance,cum.id,ItemList[cum.id].uid);
											characterLogic.delayInteractItem = getTickCount()+300;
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
		if(value == 1)
			value = 0.5;
			
		if(value == -1)
			value = -0.5;
		
		if(characterLogic.isOpenCumulative){
			local txtBGpos = inventory.bgTxt.getPosition();
			local txtBGsize = inventory.bgTxt.getSize();
			local cursor = getCursorPosition();
			if (cursor.x >= txtBGpos.x && cursor.x <= txtBGpos.x + txtBGsize.width && cursor.y >= txtBGpos.y && cursor.y <= txtBGpos.y + txtBGsize.height){
			
				local rpos = characterLogic.charGui[0].getSliderPosition();
				local size = characterLogic.charGui[0].getSize();
				local pos = characterLogic.charGui[0].getPosition();
				local posY = rpos[1] -= (value * PPI());
				if(posY >= pos[1] + 0.2*PPI() && posY <= pos[1]+size[1] - 3.2*PPI()){
					characterLogic.charGui[0].setSliderPosition(rpos[0],posY);
					characterLogic.updateBeginCumulative();
				}	
			}
		}		
	}
}
characterLogic <- CharacterLogic();
addEventHandler("onRender", characterLogic.onRender.bindenv(CharacterLogic));
addEventHandler("onMouseDown", characterLogic.onMouseDown.bindenv(CharacterLogic));
addEventHandler("onMouseWheel", characterLogic.onMouseWheel.bindenv(CharacterLogic));