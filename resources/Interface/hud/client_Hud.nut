local dmgText = [];
local cooldown = getTickCount();
local cool_down = time();
local cooldownrenders = getTickCount();

local hudSlotsRender = {
	[0] = {itemId = -1,render = null,draw = Draw(0,0,"")},
	[1] = {itemId = -1,render = null,draw = Draw(0,0,"")},
	[2] = {itemId = -1,render = null,draw = Draw(0,0,"")},
	[3] = {itemId = -1,render = null,draw = Draw(0,0,"")},
	[4] = {itemId = -1,render = null,draw = Draw(0,0,"")},
	[5] = {itemId = -1,render = null,draw = Draw(0,0,"")},
	[6] = {itemId = -1,render = null,draw = Draw(0,0,"")},
	[7] = {itemId = -1,render = null,draw = Draw(0,0,"")},
	[8] = {itemId = -1,render = null,draw = Draw(0,0,"")},
	[9] = {itemId = -1,render = null,draw = Draw(0,0,"")},
	[10] = {itemId = -1,render = null,draw = Draw(0,0,"")},
}

class Hud{
	hudinvisible = false;
	useTool = -1;
	selectedId = -1;
	areaText = "";
	areaMusic = "";
	isOpen = false;
	backgroundSlots = null;
	hudSlots = null;
	hudBars = null;
	backgroundBars = null;
	endurance = 1000;
	endurance_max = 1000;
	endurance_maxOld = 0;
	enduranceStartStop = false;
	plrPos = [0,0,0];
	lvlUpText = null;
	bacgroundSign = null;

	function onInit(){
		Loop.Add({
			delay = 2, // 1 sekund
			function_name = "hud.refreshAreaInHud",
			args = "", //	"\"Siema eniu\""
		});
		
		foreach(id, data in hudSlotsRender)
			data.draw.setScale(0.88,0.8);
	}

	constructor(){ 
		guiValidate.registerMenu("HUD",this)
	
		endurance_maxOld = endurance_max;
		
		backgroundSlots = Texture(26.75*PPI(),78*PPI(),31.0*PPI(),6.25*PPI(),"SKILL_BAR.TGA");
		backgroundBars = Texture(0,0,15*PPI(),8.25*PPI(),"BASIC_BAR2.TGA");
		lvlUpText = MyText(32 * PPI(),33.25 * PPI(),22 * PPI(),0,"FONT_OLD_20_WHITE_HI.TGA","Gratulacje, uda³o Ci siê wbiæ kolejny LVL!");
		bacgroundSign = Texture(0.25*PPI(),9*PPI(),15*PPI(),3.5*PPI(),"LOCATION_SIGN_NONPVP.TGA");
		
		
		hudSlots = {
			[0] = MyButton2(27.0*PPI(),78.5*PPI(),2.6*PPI(),3.6*PPI(),0,"FRAME_GREY.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[1] = MyButton2((27.0+(2.8*1))*PPI(),78.5*PPI(),2.6*PPI(),3.6*PPI(),0,"FRAME_GREY.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[2] = MyButton2((27.0+(2.8*2))*PPI(),78.5*PPI(),2.6*PPI(),3.6*PPI(),0,"FRAME_GREY.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[3] = MyButton2((27.0+(2.8*3))*PPI(),78.5*PPI(),2.6*PPI(),3.6*PPI(),0,"FRAME_GREY.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[4] = MyButton2((27.0+(2.8*4))*PPI(),78.5*PPI(),2.6*PPI(),3.6*PPI(),0,"FRAME_GREY.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[5] = MyButton2((27.0+(2.8*5))*PPI(),78.5*PPI(),2.6*PPI(),3.6*PPI(),0,"FRAME_GREY.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[6] = MyButton2((27.0+(2.8*6))*PPI(),78.5*PPI(),2.6*PPI(),3.6*PPI(),0,"FRAME_GREY.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[7] = MyButton2((27.0+(2.8*7))*PPI(),78.5*PPI(),2.6*PPI(),3.6*PPI(),0,"FRAME_BLUE.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[8] = MyButton2((27.0+(2.8*8))*PPI(),78.5*PPI(),2.6*PPI(),3.6*PPI(),0,"FRAME_BLUE.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[9] = MyButton2((27.0+(2.8*9))*PPI(),78.5*PPI(),2.6*PPI(),3.6*PPI(),0,"FRAME_BLUE.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[10] = MyButton2((27.0+(2.8*10))*PPI(),78.5*PPI(),2.6*PPI(),3.6*PPI(),0,"FRAME_BLUE.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[11] = MyBar(27.0*PPI(), 82.25*PPI(), 30.5*PPI(), 1.75 * PPI(), "XP_LINE.TGA","XP_BAR.TGA"),
		}
		
		hudBars = {
			[0] = MyBar(0.5*PPI(), 1*PPI(), 13.75*PPI(), 1.5 * PPI(), "HP_LINE.TGA"),
			[1] = MyBar(0.5*PPI(), 3.25*PPI(), 13.25*PPI(), 1.5 * PPI(), "MANA_LINE.TGA"),
			[2] = MyBar(0.5*PPI(), 5.5*PPI(), 12.75*PPI(), 1.5 * PPI(), "ENERGY_LINE.TGA"),
		}
	}
	
	function getAreaText()
		return areaText;
	
	function useSlot(itemId,id){
		local coldowncount = 3;
		
		if(!DeathManager.getPlayerWounded(heroId)){
			if(time() >= cool_down){
				local useItem = inventory.getIt(itemId);
				local it = Item.Get(getItemInstanceFromIndex(useItem.instance));
				if(it != null){
					if("type" in it){
						if(it.type == "POTION" || it.type == "FOOD" || it.type == "MATERIAL"){
							if(getPlayerWeaponMode(heroId) != 5 && getPlayerWeaponMode(heroId) != 6){
								inventory.interactItem(useItem.instance,useItem.syncid,itemId)
								//playAni(heroId,"S_RUN");
							}
							//setPlayerWeaponMode(heroId,wp);
						}
						if(it.type == "TOOLS"){
							clearSelectedSlot();
							if("mode" in it && it.mode == "FISHINGROD"){
								if(Fishing.isOpen){
									Fishing.Cast(false);
								}else{
									Fishing.Cast(true);
								}
								return;
							}
							
							
							
							if(hud.useTool == -1 && hud.useTool != useItem.instance){
								setPlayerWeaponMode(heroId,0);
								equipItem(heroId, getItemInstanceFromIndex(useItem.instance));
								local packet = Packet(PacketId.USETOOL);
								packet.writeInt32(useItem.instance);
								packet.send(RELIABLE);
								hud.useTool = useItem.instance;
								hud.selectedId = id
								hud.hudSlots[id].setTexture("FRAME_GREEN.TGA");
							}else{
								setPlayerWeaponMode(heroId,0);
								if("MEELE" in EquipedList){
									equipItem(heroId,getItemInstanceFromIndex(EquipedList["MEELE"].inst))
								}else{
									unequipItem(heroId,getItemInstanceFromIndex(hud.useTool))
								}
								hud.useTool = -1;
								local packet = Packet(PacketId.USETOOL);
								packet.writeInt32(-1);
								packet.send(RELIABLE);
								hud.selectedId = -1;
														
							}
							coldowncount = 1;
						}
						if(it.type == "SPEEL"){
							if("species" in it && it.species == "SUMMONMOUNT"){
								local packet = Packet(PacketId.USESPEEL);
								packet.writeInt32(useItem.instance);
								packet.send(RELIABLE);
							}
						}
					}
				}
				cool_down = time() + coldowncount;
			}
		}
	}
	
	function updateAmountItem(itId,amount){
		foreach(id,dat in hudSlotsRender){
			if(dat.itemId == itId){
				hudSlotsRender[id].draw.text = amount.tostring();
				if(amount <= 0){
					removeSlotData(id)
				}else{
					hudSlotsRender[id].draw.visible = true;
				}				
				return;			
			}
		}	
	
	}
	
	function clearSelectedSlot(){
		if(hud.selectedId != -1){
			hud.hudSlots[hud.selectedId].setTexture("SKILL_FRAME.TGA");
			hud.selectedId = -1;
		}
	}
	
	function addSlotData(itId,inst){
		local _id = -1;
		local cursor = getCursorPosition();
		
		for(local i = 0; i < hudSlots.len()-1; i++){
			if(hudSlots[i].type == "myButton"){
				if(hudSlots[i].isClick(cursor.x,cursor.y)){
					_id = i;
					
					i = hudSlots.len()-1;
				}
			}
		}
		
		if(_id == -1)
			return;
			
		foreach(id,dat in hudSlotsRender){
			if(dat.itemId == itId)
				return;
		}
		
		if(_id <= 6){	
			local test = inventory.getIt(itId);
			hudSlotsRender[_id].itemId = itId
			local slotPos = hudSlots[_id].getPosition();
			local slotSize = hudSlots[_id].getSize();
			hudSlotsRender[_id].render = ItemRender(slotPos[0], slotPos[1], slotSize[0], slotSize[1], getItemInstanceFromIndex(inst));
			
			
			hudSlotsRender[_id].draw.text = (test.amount).tostring();
			local widthwithoffset = hudSlotsRender[_id].draw.width + (0.4*PPI());
			hudSlotsRender[_id].draw.setPosition((slotPos[0] + slotSize[0]) - widthwithoffset, slotPos[1] + (0.3*PPI()))
			
			hudSlotsRender[_id].draw.color.set(235, 180, 52);
			if(hud.isOpen){
				hudSlotsRender[_id].render.visible = true;
				
				if(test.amount >= 1){
					hudSlotsRender[_id].draw.visible = true;
				}else{
					if(hudSlotsRender[_id].render.visible == true)
						hudSlotsRender[_id].render.visible = false;
					if(hudSlotsRender[_id].draw.visible == true)
						hudSlotsRender[_id].draw.visible = false;
				}
			}
				
			local packet = Packet(PacketId.SAVESLOTHUD);
			packet.writeInt8(_id);
			packet.writeInt32(itId);
			packet.send(RELIABLE);
		}else{
			Chat.printText(255,0,0,"Ten slot nie mo¿e posiadaæ przedmiotu tutaj mo¿esz umieœciæ umiejêtnoœæ!");
		}
	}
	
	function addFromDatabase(string){
		string = split(string, ",");
		foreach(id,data in string){
			if(string[id] != "-1"){			
				local test = inventory.getIt(string[id].tointeger())
				if(test != null){
					hudSlotsRender[id].itemId = test.uid;
					local slotPos = hudSlots[id].getPosition();
					local slotSize = hudSlots[id].getSize();
					hudSlotsRender[id].render = ItemRender(slotPos[0], slotPos[1], slotSize[0], slotSize[1], getItemInstanceFromIndex(test.instance));
					
					hudSlotsRender[id].draw.text = (test.amount).tostring();
					local widthwithoffset = hudSlotsRender[id].draw.width + (0.4*PPI());
					hudSlotsRender[id].draw.setPosition((slotPos[0] + slotSize[0]) - widthwithoffset, slotPos[1] + (0.3*PPI()))

					hudSlotsRender[id].draw.color.set(235, 180, 52);
					if(hud.isOpen){
						hudSlotsRender[id].render.visible = true;
						
						if(test.amount >= 1)
							hudSlotsRender[id].draw.visible = true;
					}
				}
			}else{
				if(hudSlotsRender[id].render != null)
					hudSlotsRender[id].render.visible = false;

				hudSlotsRender[id].render = null;
				hudSlotsRender[id].itemId = -1;					
			}
		}
	}
	
	function removeSlotData(id){
		if(id in hudSlotsRender){
			local packet = Packet(PacketId.SAVESLOTHUD);
			packet.writeInt8(id);
			packet.writeInt32(-1);
			packet.send(RELIABLE);
		
			if(hudSlotsRender[id].render != null)
				hudSlotsRender[id].render.visible = false;
				
			hudSlotsRender[id].draw.visible = false;
					
			hudSlotsRender[id].render = null;
			hudSlotsRender[id].itemId = -1;
		}
	}
	
	function onRenderWoG(){
		/*
		if(getTickCount() >= cooldownrenders){
			if(hud.selectedId != -1){
				foreach(_id,_dat in hudSlotsRender){
					if(_id != hud.selectedId){
						hud.hudSlots[_id].setTxtColor(255,255,255);
				}	
			}
			cooldownrenders = getTickCount() + 100;
		}
		*/
		
		removeDmgText();
		hud.renderSprint();
	}
	
	function updateHudBars(){
		hudBars[0].updateBar(Player.Statistics[2],Player.Statistics[15])
		hudBars[1].updateBar(Player.Statistics[3],Player.Statistics[16])
	}
	
	function updateExpBar(min,max){
		hudSlots[11].updateBar(min,max,true);
	}
	
	function removeDmgText(){
		foreach(id, data in dmgText){
			if(getTickCount() >= data.tick){
				data.object.visible = false;
				dmgText.remove(id);
			}
		}
	}
	
	function hideDmgText(){
		foreach(id, data in dmgText){
			data.object.visible = false;
			dmgText.remove(id);		
		}
	}
	
	function addDmgText(pid,value){
		local pos = getPlayerPosition(pid)
		local posScreen = Camera.project(pos.x, pos.y, pos.z)
		if(posScreen == null)
			return;
		
		local pos_X = anx(posScreen.x);
		local pos_Y = any(posScreen.y);
		
		if(Utils.randomNumber(1,2) == 1){
			pos_X = pos_X + (Utils.randomNumber(5,10)*PPI());
		}else{
			pos_X = pos_X - (Utils.randomNumber(5,20)*PPI());
		}
		
		if(Utils.randomNumber(1,2) == 1){
			pos_Y = pos_Y + (Utils.randomNumber(1,3)*PPI());
		}else{
			pos_Y = pos_Y - (Utils.randomNumber(1,10)*PPI());
		}
	
		local dr = Draw(pos_X,pos_Y,value);
		dr.font = "FONT_OLD_20_WHITE_HI.TGA";
		dr.color.set(255,0,0);
		dr.visible = true;
		
		dmgText.append({object = dr, tick = getTickCount()+800});
	}
	
	function toggle(val){
		if(this.hudinvisible && val == true)
			return;
	
		if(val){
			
		
			setHudMode(HUD_HEALTH_BAR,0);
			setHudMode(HUD_MANA_BAR,0);
			setHudMode(HUD_SWIM_BAR,1);
			setHudMode(HUD_FOCUS_BAR,0);
			setHudMode(HUD_FOCUS_NAME,0);
			isOpen = true;
			backgroundSlots.visible = true;
			backgroundSlots.color.a = 190;
			backgroundBars.visible = true;
			backgroundBars.color.a = 190;
			
			for(local i = 0; i < hudSlots.len(); i++){
				if(i in hudSlotsRender){
					if(hudSlotsRender[i].render != null)
						hudSlotsRender[i].render.visible = true;
						//hudSlotsRender[i].render.color.a = 65;
						//hudSlotsRender[i].draw.visible = true;
				}
			
				hudSlots[i].toggle(true);
				hudSlots[i].setAlpha(255);
			}
			
			for(local i = 0; i < hudBars.len(); i++){
				hudBars[i].toggle(true);
				if(i != 2)
					hudBars[i].toggleAdvenced(true);
			}
			hudSlots[11].toggleAdvenced(true);
			bacgroundSign.visible = false;
		}else{
			setHudMode(HUD_HEALTH_BAR,0);
			setHudMode(HUD_MANA_BAR,0);
			setHudMode(HUD_SWIM_BAR,0);
			setHudMode(HUD_FOCUS_BAR,0);
			setHudMode(HUD_FOCUS_NAME,0);
			isOpen = false;
			bacgroundSign.visible = false;
			backgroundSlots.visible = false;
			backgroundBars.visible = false;
			
			for(local i = 0; i < hudSlots.len(); i++){
				if(i in hudSlotsRender){
					if(hudSlotsRender[i].render != null)
						hudSlotsRender[i].render.visible = false;
						hudSlotsRender[i].draw.visible = false;
				}			
				hudSlots[i].toggle(false);
			}
			for(local i = 0; i < hudBars.len(); i++){
				hudBars[i].toggle(false);
				if(i != 2)
					hudBars[i].toggleAdvenced(false);
			}
			hudSlots[11].toggleAdvenced(false);
			hideDmgText();
		}
	}
	
	function setVis(value){
		if(value){
			this.hudinvisible = true;
			return "Poka¿";
		}else{
			this.hudinvisible = false;
			return "Ukryj";
		}
	}
	
	function refreshAreaInHud(){
		local pos = getPlayerPosition(heroId);
		local area = AreaManager.CheckFromPosition(pos.x,null,pos.z);
		
		local formatOldArea = (typeof(areaText) == "string") ? -1 : areaText;
		if(formatOldArea != area){
			if(Sounds.Playing(formatOldArea+"_AREAMUSIC") == true){
				if(LocalStorage.getItem("option_Music") == null || LocalStorage.getItem("option_Music") == true)
					Sounds.fadeOut(formatOldArea+"_AREAMUSIC",1000)			
			}
		}
		
		if(area != false){
			local data = AreaManager.getAreaData(area);
			areaText = area;
			if("music" in data && Player.LogedIn){
				if(Sounds.Playing(area+"_AREAMUSIC") == false){
					if(LocalStorage.getItem("option_Music") == null || LocalStorage.getItem("option_Music") == true)
						Sounds.fadeIn(area+"_AREAMUSIC",1000)
				}
			}
		}else{
			if(areaText != ""){
				if(Sounds.Playing(areaText+"_AREAMUSIC") == true){
					if(LocalStorage.getItem("option_Music") == null || LocalStorage.getItem("option_Music") == true)
						Sounds.fadeOut(areaText+"_AREAMUSIC",1000)			
				}			
			
				areaText = "";
			}
		}
		
		local areaMS = AreaManager.CheckFromPosition(pos.x,null,pos.z,true);
		local formatOldAreaMusic = (typeof(areaMusic) == "string") ? -1 : areaMusic;
		if(formatOldAreaMusic != areaMS){
			if(Sounds.Playing(formatOldAreaMusic+"_AREAMUSIC") == true){
				if(LocalStorage.getItem("option_Music") == null || LocalStorage.getItem("option_Music") == true)
					Sounds.fadeOut(formatOldAreaMusic+"_AREAMUSIC",1000)			
			}
		}		
		
		if(areaMS != false){
			local data = AreaManager.getAreaData(areaMS);
			areaMusic = areaMS;
			if("music" in data && Player.LogedIn){
				if(Sounds.Playing(areaMS+"_AREAMUSIC") == false){
					if(LocalStorage.getItem("option_Music") == null || LocalStorage.getItem("option_Music") == true)
						Sounds.fadeIn(areaMS+"_AREAMUSIC",1000)
				}
			}
		}else{
			if(areaMusic != ""){
				if(Sounds.Playing(areaMusic+"_AREAMUSIC") == true){
					if(LocalStorage.getItem("option_Music") == null || LocalStorage.getItem("option_Music") == true)
						Sounds.fadeOut(areaMusic+"_AREAMUSIC",1000)			
				}			
			
				areaMusic = "";
			}
		}
		
		callEvent("onRefreshArea");
	}
	
	function checkMovement(){
		local pos = getPlayerPosition(heroId);
		
		if(getPlayerAni(heroId).find("S_FALL") != null)
			return false;
			
		if(time() < cool_down)
			return false;
		
		if(Hud.plrPos[0] != format("%.2f", pos.x) || Hud.plrPos[1] != format("%.2f", pos.y) || Hud.plrPos[2] != format("%.2f", pos.z)){	
			Hud.plrPos[0] = format("%.2f", pos.x);
			Hud.plrPos[1] = format("%.2f", pos.y);
			Hud.plrPos[2] = format("%.2f", pos.z);
			return true;
		}
		
		return false;
	}	
	
	function updateBonusEndurance(){
		local calcbonus = 50 * (Player.Statistics[18] + Player.Bonuses.endurance);
		hud.endurance_max = hud.endurance_maxOld + calcbonus;
		hud.hudBars[2].updateBar(hud.endurance,hud.endurance_max)
	}
	
	function renderSprint(){
		if(isKeyPressed(hotKeys.key_interact) == false){
			if(isKeyPressed(hotKeys.key_sprint) == true){
				if(endurance >= 500){
					if(this.checkMovement()){
						if(!chatInputIsOpen() && guiValidate.getOpen() == null){
							endurance = endurance - 3;
					
							hudBars[2].updateBar(endurance,endurance_max)
					
							if(!enduranceStartStop) enduranceStart(true);
						}else{
							if(enduranceStartStop) enduranceStart(false);
							if(endurance < endurance_max){
								endurance = endurance + 1;
								hudBars[2].updateBar(endurance,endurance_max)
							}						
						}
					}else{
						if(enduranceStartStop) enduranceStart(false);
						if(endurance < endurance_max){
							endurance = endurance + 1;
							hudBars[2].updateBar(endurance,endurance_max)
						}
					}
				}else{
					if(endurance >= 1){
						if(enduranceStartStop){
							if(this.checkMovement()){
								endurance = endurance - 5;
								hudBars[2].updateBar(endurance,endurance_max)
							}else{
								if(enduranceStartStop) enduranceStart(false);
								if(endurance < endurance_max){
									endurance = endurance + 1;
									hudBars[2].updateBar(endurance,endurance_max)
								}
							}
						}else{
							if(endurance < endurance_max){
								endurance = endurance + 1;
								hudBars[2].updateBar(endurance,endurance_max)
							}
						}
					}else{
						if(enduranceStartStop) enduranceStart(false);
					}
				}
			}else{
				if(enduranceStartStop) enduranceStart(false);
				if(endurance < endurance_max){
					endurance = endurance + 1;
					hudBars[2].updateBar(endurance,endurance_max)
				}
			}
		}else{
			if(isKeyPressed(hotKeys.key_sprint) == false){
				if(enduranceStartStop) enduranceStart(false);
				if(endurance < endurance_max){
					endurance = endurance + 1;
					hudBars[2].updateBar(endurance,endurance_max)
				}		
			}	
		}

	}


	function enduranceStart(toggle){
		if(toggle){ //Start
			if(getTickCount() >= cooldown){
				if(isKeyPressed(hotKeys.key_sprint)){
					enduranceStartStop = true;
					applyPlayerOverlay(heroId, Mds.id("HUMANS_SPRINT.MDS"));
				}
				cooldown = getTickCount() + 1000;
			}else{
				enduranceStartStop = false;
				removePlayerOverlay(heroId, Mds.id("HUMANS_SPRINT.MDS"));		
			}
		}else{ //Stop
			enduranceStartStop = false;
			removePlayerOverlay(heroId, Mds.id("HUMANS_SPRINT.MDS"));
		}
	}
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.UPDATEEXPBAR:
				hud.updateExpBar(packet.readInt32(),packet.readInt32());
			break;
			case PacketId.ADDFROMDATABASETOSLOT:
				hud.addFromDatabase(packet.readString());
			break;
			case PacketId.LVLUP:
				Sounds.Play("LVLUP");
				Sounds.Play("LVLUP");
				hud.lvlUpText.toggle(true);
				local xd = setTimer(function(){
					hud.lvlUpText.toggle(false);
				}, 5000, 1);		
				
			break;
		}
	}
	
	function onMouseDown(mouseBtn){
		if(hud.isOpen){
			if(mouseBtn == MOUSE_BUTTONLEFT){
				local cursor = getCursorPosition();
				for(local i = 0; i < hud.hudSlots.len()-1; i++){
					if(hud.hudSlots[i].type == "myButton"){
						if(hud.hudSlots[i].isClick(cursor.x,cursor.y)){
							if(hudSlotsRender[i].itemId != -1){
								hud.removeSlotData(i);
								return;
							}
						}
					}
				}
			}
		}
	}
	
	function onKeyDown(key){
		if(hud.isOpen){
			switch(key){
				case hotKeys.key_hud_slot1:
					if(hudSlotsRender[0].itemId != -1){
						hud.useSlot(hudSlotsRender[0].itemId,0);
					}
				break;
				case hotKeys.key_hud_slot2:
					if(hudSlotsRender[1].itemId != -1){
						hud.useSlot(hudSlotsRender[1].itemId,1);
					}				
				break;
				case hotKeys.key_hud_slot3:
					if(hudSlotsRender[2].itemId != -1){
						hud.useSlot(hudSlotsRender[2].itemId,2);
					}				
				break;
				case hotKeys.key_hud_slot4:
					if(hudSlotsRender[3].itemId != -1){
						hud.useSlot(hudSlotsRender[3].itemId,3);
					}				
				break;
				case hotKeys.key_hud_slot5:
					if(hudSlotsRender[4].itemId != -1){
						hud.useSlot(hudSlotsRender[4].itemId,4);
					}				
				break;
				case hotKeys.key_hud_slot6:
					if(hudSlotsRender[5].itemId != -1){
						hud.useSlot(hudSlotsRender[5].itemId,5);
					}				
				break;
				case hotKeys.key_hud_slot7:
					if(hudSlotsRender[6].itemId != -1){
						hud.useSlot(hudSlotsRender[6].itemId,6);
					}				
				break;
			}
		}
	}
	
	function onDropElement(cursor,element, count){
		if(hud.isOpen){
			if(guiValidate.getAccess("SLOTBAR","ADD_ITEM")){
				local bqPos = hud.backgroundSlots.getPosition();
				local bqSize = hud.backgroundSlots.getSize();		
				if(cursor.x > bqPos.x && cursor.x < bqPos.x + bqSize.width && cursor.y > bqPos.y && cursor.y < bqPos.y + bqSize.height){
					local ItemList = inventory.Import({table = "ItemList"});
					local ItemsId = inventory.Import({table = "ItemsId"});	
					hud.addSlotData(element, ItemList[ItemsId[element]].instance)
				}	
			}
		}
	}	
}

hud <- Hud();
addEventHandler("onInit", hud.onInit.bindenv(Hud));
addEventHandler("onKeyDown", hud.onKeyDown.bindenv(Hud));
addEventHandler("onPacket", hud.onPacket.bindenv(Hud));
addEventHandler("onRender", hud.onRenderWoG.bindenv(Hud));
addEventHandler("onMouseDown", hud.onMouseDown.bindenv(Hud));
addEventHandler("onDropElement", hud.onDropElement.bindenv(Hud));