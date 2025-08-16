/*

	Developed by Retrok
	
*/
local Factions = {["MAIN"] = {},["MEMBERLIST"] = {},["ALLIESLIST"] = {},["ENEMIESLIST"] = {},["RANKING"] = {},["SETTINGS"] = {},["NOTICE"] = {},["ACADEMY"] = {},["SKILLS"] = {},["CASTLE"] = {},["FACTIONLIST"] = {},["CHAT"] = {}};
local WarList = {};

class faction {
	selectedHeader = "";
	isOpen = false;
	main = null;
	navbar = null;
	headers = null;
	begin = 0;
	listLength = 0;
	isPressedStripe = false;
	selectTxt = null;
	selectedId = -1;
	cooldown = 0;
	
	constructor(){
		cooldown = getTickCount();
		GUI();
	}
	
	function onInit(){
	}
	
	function GUI(){
		guiValidate.registerMenu("FACTION",this)
		
		selectTxt = Texture(31.5 * PPI(),26.8 * PPI(),21 * PPI(),0.25 * PPI(),"ENERGY_LINE.TGA");
	
		main = [
			MyButton2(30.5 * PPI(),55.75 * PPI(),2 * PPI(),2.5 * PPI(),0,"MINI_ARROW_LEFT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			Texture(30 * PPI(),23 * PPI(),26 * PPI(),36 * PPI(),"BIG_BAR.TGA"),
			Texture(30.6 * PPI(),26.8 * PPI(),22.5 * PPI(),30.25 * PPI(),"RED_VERT_PANEL.TGA"),
			MyStripe(53.5 * PPI(), 28 * PPI(), 1.7 * PPI(), 27 * PPI(), 1.39 * PPI(), 3 * PPI(), "SCROLL_FRAME.TGA", "MID_BUTTON_VERT.TGA"),	
			MyButton2(53.5 * PPI(),26 * PPI(),1.7 * PPI(),2.2 * PPI(),0,"MINI_ARROW_TOP2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2(53.5 * PPI(),55 * PPI(),1.7 * PPI(),2.2 * PPI(),0,"MINI_ARROW_BOT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),	

			MyButton2(32 * PPI(),20 * PPI(),22 * PPI(),7 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_10_WHITE_HI.TGA","Nazwa klanu"),

			MyButton2(54.1 * PPI(),23.25 * PPI(),1.7 * PPI(),2.2 * PPI(),0,"MINI_EXIT_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),				
		];	
		
		navbar = [	
			MyButton2(27.25 * PPI(),(28.35+(4.5*0)) * PPI(),3 * PPI(),4 * PPI(),0,"ICON_NEWHEADER4.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2(27.25 * PPI(),(28.25+(4.5*1)) * PPI(),3 * PPI(),4 * PPI(),0,"MEMBER_LIST.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2(27.25 * PPI(),(28.25+(4.5*2)) * PPI(),3 * PPI(),4 * PPI(),0,"ALLIES_LIST.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2(27.25 * PPI(),(28.25+(4.5*3)) * PPI(),3 * PPI(),4 * PPI(),0,"ENEMIES_LIST.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2(27.25 * PPI(),(28.25+(4.5*4)) * PPI(),3 * PPI(),4 * PPI(),0,"RANKING.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2(27.25 * PPI(),(28.25+(4.5*5)) * PPI(),3 * PPI(),4 * PPI(),0,"SETTINGS.TGA","FONT_OLD_10_WHITE_HI.TGA",""),		
			MyButton2((32.75+(3.5*0)) * PPI(),58.75 * PPI(),3 * PPI(),4 * PPI(),0,"ICON_NEWHEADER1.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2((32.75+(3.5*1)) * PPI(),58.75 * PPI(),3 * PPI(),4 * PPI(),0,"ICON_NEWHEADER2.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2((32.75+(3.5*2)) * PPI(),58.75 * PPI(),3 * PPI(),4 * PPI(),0,"ICON_NEWHEADER3.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2((32.75+(3.5*3)) * PPI(),58.75 * PPI(),3 * PPI(),4 * PPI(),0,"ICON_NEWHEADER5.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2((32.75+(3.5*4)) * PPI(),58.75 * PPI(),3 * PPI(),4 * PPI(),0,"MEMBER_LIST.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2((32.75+(3.5*5)) * PPI(),58.75 * PPI(),3 * PPI(),4 * PPI(),0,"ICON_NEWHEADER6.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
		]
		
		headers = {
			["MAIN"] = {
				id = 0,
				data = {
				//	[0] = {x = 31*PPI(), y = 28*PPI(), width = 0, height = 0},
					//[1] = {x = 43*PPI(), y = 28*PPI(), width = 0, height = 0},
				},
				elements = [
					MyText(31.5 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_10_WHITE_HI.TGA","Opis klanu:",[226, 201, 180]),
					//MyText(40.5 * PPI(), 28.5 * PPI(),null,0,"FONT_OLD_10_WHITE_HI.TGA","Test1:",[226, 201, 180]),	
				]
				header = MyText(30 * PPI(),28.5 * PPI(),24 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Strona g³ówna",[226, 201, 180])
			},
			
			["MEMBERLIST"] = {
				id = 1,
				data = {
					[0] = [148, 131, 117,255],
					[1] = [255,255,255,255],
					[2] = [207, 57, 27,255],
					[3] = [27, 207, 57,255],
					
					labelLimit = 10,
				},
				elements = [
					MyText(31.5 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_10_WHITE_HI.TGA","Nazwa:",[150, 148, 141]),
					MyText(43.5 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_10_WHITE_HI.TGA","Ranga:",[168, 168, 5]),	
					MyText(48.5 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_10_WHITE_HI.TGA","Status:",[49, 163, 0]),	
				]
				header = MyText(30 * PPI(),28.5 * PPI(),24 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Lista cz³onków",[226, 201, 180])
			},

			["ALLIESLIST"] = {
				id = 2,
				data = {
					[0] = [148, 131, 117,255],
					[1] = [255,255,255,255],
					[2] = [255,255,255,255],
					
					labelLimit = 10,
				},
				elements = [
					MyText(31.5 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_10_WHITE_HI.TGA","Klan:",[226, 201, 180]),
					MyText(45.5 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_10_WHITE_HI.TGA","Stosunki:",[168, 168, 5]),	
					MyText(100 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_10_WHITE_HI.TGA","Tag:",[255, 198, 0]),
				]
				header = MyText(30 * PPI(),28.5 * PPI(),24 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Lista sojuszników",[226, 201, 180])
			},

			["ENEMIESLIST"] = {
				id = 3,
				data = {
					[0] = [148, 131, 117,255],
					[1] = [255,255,255,255],
					[2] = [255, 255, 255,255],
					
					labelLimit = 10,
				},
				elements = [
					MyText(31.5 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_10_WHITE_HI.TGA","Klan:",[226, 201, 180]),
					MyText(45.5 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_10_WHITE_HI.TGA","Stosunki:",[168, 168, 5]),	
					MyText(100 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_10_WHITE_HI.TGA","Tag:",[255, 198, 0]),
				]
				header = MyText(30 * PPI(),28.5 * PPI(),24 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Lista wrogów",[226, 201, 180])
			},

			["RANKING"] = {
				id = 4,
				data = {
					[0] = [148, 131, 117,255],
					[1] = [255,255,255,255],
					[2] = [27, 207, 57,255],
					
					labelLimit = 10,
				},
				elements = [
					MyText(31.5 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_10_WHITE_HI.TGA","Nr:",[255, 198, 0]),
					MyText(35.5 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_10_WHITE_HI.TGA","Klan:",[186, 161, 20]),	
					MyText(48 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_10_WHITE_HI.TGA","Punkty:",[58, 146, 148]),	
				]
				header = MyText(30 * PPI(),28.5 * PPI(),24 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Ranking",[226, 201, 180])
			},

			["SETTINGS"] = {
				id = 5,
				data = {},
				elements = [
						//MyText(31.5 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_20_WHITE_HI.TGA","Test6:",[226, 201, 180])
				]
				header = MyText(30 * PPI(),28.5 * PPI(),24 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Ustawienia",[226, 201, 180])
			},	

			["NOTICE"] = {
				id = 6,
				data = {},
				elements = [
						//MyText(31.5 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_20_WHITE_HI.TGA","Test6:",[226, 201, 180])
				]
				header = MyText(30 * PPI(),28.5 * PPI(),24 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Og³oszenia",[226, 201, 180])
			},	

			["ACADEMY"] = {
				id = 7,
				data = {},
				elements = [
						//MyText(31.5 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_20_WHITE_HI.TGA","Test6:",[226, 201, 180])
				]
				header = MyText(30 * PPI(),28.5 * PPI(),24 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Akademia",[226, 201, 180])
			},	

			["SKILLS"] = {
				id = 8,
				data = {},
				elements = [
						//MyText(31.5 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_20_WHITE_HI.TGA","Test6:",[226, 201, 180])
				]
				header = MyText(30 * PPI(),28.5 * PPI(),24 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Umiejêtnoœci",[226, 201, 180])
			},	

			["CASTLE"] = {
				id = 9,
				data = {},
				elements = [
						//MyText(31.5 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_20_WHITE_HI.TGA","Test6:",[226, 201, 180])
				]
				header = MyText(30 * PPI(),28.5 * PPI(),24 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Zamek",[226, 201, 180])
			},	

			["FACTIONLIST"] = {
				id = 10,
				data = {
					[0] = [148, 131, 117,255],
					[1] = [255, 255, 255,255],
					[2] = [27, 207, 57,255],
					
					labelLimit = 10,
				},
				elements = [
					MyText(31.5 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_10_WHITE_HI.TGA","Klan:",[255, 198, 0]),
					MyText(44.5 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_10_WHITE_HI.TGA","Tag:",[255, 198, 0]),
					MyText(48 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_10_WHITE_HI.TGA","Punkty:",[58, 146, 148]),	
				]
				header = MyText(31.5 * PPI(),28.5 * PPI(),null,0,"FONT_OLD_10_WHITE_HI.TGA","Lista klanów",[226, 201, 180]),
				search = MyInput(42 * PPI(),28 * PPI(),10 * PPI(),3 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA", "THIN_FRAME.TGA",3.25 * PPI(),3,[226, 201, 180]),
			},

			["CHAT"] = {
				id = 11,
				data = {},
				elements = [
						//MyText(31.5 * PPI(), 31.5 * PPI(),null,0,"FONT_OLD_20_WHITE_HI.TGA","Test6:",[226, 201, 180])
				]
				header = MyText(30 * PPI(),28.5 * PPI(),24 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Chat",[226, 201, 180])
			},				
		}
		
		main[2].color.a = 65;
		main[6].setColor(226, 201, 180)
		headers["FACTIONLIST"].search.setPlaceholder("Wpisz TAG")
	}
	
	function ClearData(option,index = -1){
		if(option == "ALL"){
			foreach(id, _ in Factions)
				Factions[id] = {};
				
			return true;
		}else{
			if(Faction.IsExist(option,index)){
				delete Factions[option][index];
				return true;
			}
		}
		return false
	}
	
	function UpdateData(option,index,data){
		if(Faction.IsExist(option,index)){
			local obj = Factions[option][index];
			local _id = ("id" in data) ? data.id : -1;
			if(_id in obj.objects){
				local _text = ("text" in data) ? data.text : null;
				local _color = ("color" in data) ? data.color : null;
			
				switch(_id){
					case 1: // Draw
						if(_text != null) obj.objects[_id].text = _text;
						if(_color != null){
							obj.colors[_id] = _colorl;
							obj.objects[_id].color.set(_color[0],_color[1],_color[2],_color[3]);
						}
					break;
					
					default:
						return false;
					break;
				}
				return true;
			}
		}
		return false;
	}
	
	function findLabel(){
		local texts = Faction.headers["FACTIONLIST"].search.realtext;
		if(texts.len() >= 1){
			local data = Factions[Faction.selectedHeader];
			foreach(id, _obj in data){
				local newobj = ("objects" in _obj) ? _obj.objects : {};
				foreach(_id, obj in newobj){
					if(_id == 1){
						if(obj.text.find(texts) != null){
							Faction.scrollList(id-1)
						}
					}
				}
			}
		}
	}
	
	function InsertData(option,index,data){
		local obj = {};
		local col = {};
		local otherdata = {};
		foreach(_id, _obj in data){
			if("type" in _obj && "text" in _obj){
				local _color = ("color" in _obj) ? _obj.color : null;
				local _otherdata = ("otherdata" in _obj) ? _obj.otherdata : {};
			
				if(_obj.type == -1)
					continue;
				
				
				if(_obj.type = 1) //Draw
					obj[obj.len()] <- Draw(0,0,_obj.text)
					
				if(_color != null)
					obj[col.len()].color.set(_color[0],_color[1],_color[2],_color[3])
					
				col[col.len()] <- _color;
				otherdata[otherdata.len()] <- _otherdata;
			}
		}
	
		Faction.AddData(option,index,{objects = obj, colors = col, data = otherdata})
		
		if(Faction.isOpen && Faction.selectedHeader == option)
			Faction.ShowData(true,option)
			
	}
	
	function checkWarStatus(tag){
		if(tag in WarList)
			return true;
			
		return false;
	}
	
	function AddData(option,index, dat){
		if(Faction.IsExist(option, index, false))
			Factions[option][index] <- dat
			
		if(Faction.IsExist(option, index))
			Factions[option][index] = dat
	}
	
	function RemoveData(option, index){
		Faction.ClearData(option,index)

		if(Faction.isOpen && Faction.selectedHeader == option)
			Faction.ShowData(true,option)			
	}
	
	function IsExist(option,index, val = true){
		if(option in Factions){
			if(val && index in Factions[option])
				return true;
				
			if(!val && !(index in Factions[option]))
				return true;				
			
		}
		return false;
	}
	
	function getMemberlistPermissions(){
		foreach(player in Factions["MEMBERLIST"]){
			if(player.objects[0].text == getPlayerName(heroId)){
			}
		}
		return true;
	}
	
	function setName(name){
		Faction.main[6].Update(name);
	}
	
	function startHeader(val, option){
		if(val == false)
			option = "";
		
		if(Faction.selectedHeader != "")
			Faction.showElements(false,Faction.selectedHeader)
		
		if(option != ""){
			local rpos = Faction.main[3].getSliderPosition();
			Faction.main[3].setSliderPosition(rpos[0],28.25 * PPI());		
		
			Faction.refreshPagination()
			
			Faction.showElements(val,option)
			
		}
		Faction.selectedHeader = option;
		
		if(val){
			if(option in headers){
				Faction.select(headers[option].id);
			}
		}	
	}
	
	function refreshPagination(){
		Faction.begin = 0;
		Faction.selectTxt.visible = false;
		Faction.selectedId = -1;	
		Faction.isPressedStripe = false;
	}
	
	function ShowData(val,option){
		if(option == "")
			return;
			
		local data = Factions[option];

		local count = 0;
		
		Faction.listLength = Factions[option].len();
		
		foreach(id, _obj in data){
			local newobj = ("objects" in _obj) ? _obj.objects : {};
			local labelcount = 0;
			local addto = false;
				foreach(_id, obj in newobj){
					local basicpos = headers[option].elements[labelcount].getDrawPosition();
					local color = headers[option].data[labelcount];
					labelcount++;	
					
					if(option == "MEMBERLIST" && _id == 2 && playerController.isPlayerConnected(newobj[0].text)) color = headers[option].data[3];
					if(_id in _obj.colors && _obj.colors[_id] != null) color = _obj.colors[_id];
						
					
					
					if(val){
						if(id > Faction.begin){
							if(count <= Faction.getLabelLimit()){							
								if("type" in obj){
									//obj.setPosition()
								}else{
									local bonus = (option != "RANKING" && labelcount == 3) ? 2.6*PPI() : 0;
								
									obj.setScale(0.88,0.8);
									obj.setPosition(basicpos[0] + bonus,(basicpos[1] + (3*PPI())) + ((2*PPI()) * count));
									obj.color.set(color[0], color[1], color[2], color[3]);
									
								}
								
								Faction.showElement(obj,val)
								
								addto = true;
							}
						}
					}
					if(addto){
						Faction.showElement(obj,val)
					}else{
						obj.setPosition(0,0)
						Faction.showElement(obj,false)	
					}
				}
			if(addto)
				count++;
		}
	}
	
	function showElement(obj,val){
		if("type" in obj){
			obj.toggle(val);
		}else{
			obj.visible = val;
		}		
	}
	
	function showElements(val,option){
		if(option in headers){
			headers[option].header.toggle(val);
			
			if("search" in headers[option])
				headers[option].search.toggle(val);
		
			for(local i = 0; i < headers[option].elements.len(); i++){
				if("type" in headers[option].elements[i]){
					headers[option].elements[i].toggle(val);
				}else{
					headers[option].elements[i].visible = val;
				}			
			}
			
			Faction.ShowData(val,option)
		}	
	}
	
	function start(val){
		isOpen = val;
		disableAllControls(!val);
		setCursorVisible(val);
		Camera.movementEnabled = !val;
		setFreeze(val);	
		
		Faction.headers["FACTIONLIST"].search.clearInput();
		Faction.headers["FACTIONLIST"].search.updText();
		Faction.headers["FACTIONLIST"].search.setActive(false);
		
		Faction.refreshPagination();
		
		if(val){
			setCursorPosition(8192/2, 8192/2);
			local rpos = main[3].getSliderPosition();
			main[3].setSliderPosition(rpos[0],28.25 * PPI());
			Sounds.Play("OPEN_TIK");
			guiValidate.setOpen("FACTION")
			
			guiValidate.addAccess("CHAT","OPEN",true)
		}else{
			Faction.ShowData(false,selectedHeader);
            Sounds.Play("CLOSE_TIK");
			guiValidate.setOpen(null)	
			guiValidate.clearAccess("CHAT","OPEN")
		}
		
		for(local i = 0; i < main.len(); i++){
			if("type" in main[i]){
				main[i].toggle(val);
			}else{
				main[i].visible = val;
			}
		}	

		for(local i = 0; i < navbar.len(); i++){
			if("type" in navbar[i]){
				navbar[i].toggle(val);
			}else{
				navbar[i].visible = val;
			}
		}	
			
		Faction.startHeader(val, (selectedHeader != "") ? selectedHeader : "MAIN")
	}
	
	function select(option){	
		for(local i = 0; i < navbar.len(); i++){
			navbar[i].setTxtColor(150,150,150);
		}
				
		navbar[option].setTxtColor(255,255,255);

		Sounds.Play("OPEN_TIK");
		
		Faction.updateBegin()
	}	
	
	function scrollList(value){
		local option = Faction.selectedHeader;
		if(option in headers){
			local len = Faction.listLength - Faction.getLabelLimit();
			
			if(value == Faction.begin)
				return;
			
			if (len < 0) len = 0;
			
			Faction.begin = value;

			if(Faction.begin < 0){
				Faction.begin = 0;
			}else if(Faction.begin > len){
				Faction.begin = len;
			}
			
			Faction.ShowData(true,option);	
		}
	}	
	
	function getLabelLimit(){
		local option = Faction.selectedHeader;
		if(option in headers){	
			if("labelLimit" in headers[option].data)
				return headers[option].data.labelLimit
		}
		return 10;
	}
	
	function updateBegin(){
		local rpos = Faction.main[3].getSliderPosition();
		local size = Faction.main[3].getSize();
		local pos = Faction.main[3].getPosition(); 
		
		if(Faction.listLength == 0)
			return;
		
		local pt = ceil(((rpos[1]-pos[1])-3*PPI())/(size[1] / Faction.listLength));
		Faction.scrollList(pt);
	}	
	
	function onMouseWheel(value){
		if(value == 1)
			value = 0.5;
			
		if(value == -1)
			value = -0.5;
		
		if(Faction.isOpen){
			local txtBGpos = Faction.main[1].getPosition();
			local txtBGsize = Faction.main[1].getSize();
			local cursor = getCursorPosition();
			if (cursor.x >= txtBGpos.x && cursor.x <= txtBGpos.x + txtBGsize.width && cursor.y >= txtBGpos.y && cursor.y <= txtBGpos.y + txtBGsize.height){
			
				local rpos = Faction.main[3].getSliderPosition();
				local size = Faction.main[3].getSize();
				local pos = Faction.main[3].getPosition();
				local posY = rpos[1] -= (value * PPI());
				if(posY >= pos[1] + 0.2*PPI() && posY <= pos[1]+size[1] - 3.2*PPI()){
					Faction.main[3].setSliderPosition(rpos[0],posY);
					Faction.updateBegin();
				}
				
			}
		}	
	}	
	
	function onRender(){
		if(Faction != null){
			if(Faction.isOpen){
				local cursor = getCursorPosition();
				for(local i = 0; i < Faction.navbar.len(); i++){
					local color = Faction.navbar[i].getTxtColor();
					if(Faction.navbar[i].isClick(cursor.x,cursor.y)){	
						if(color[0] != 255 && color[1] != 255 && color[2] != 255){
							Sounds.Play("CHANGE_TIK");
						}
						Faction.navbar[i].setTxtColor(255,255,255);
					}else{
						if(getFactionHeaderNameFromId(i) != Faction.selectedHeader)
							Faction.navbar[i].setTxtColor(150,150,150);
					}
				}

				if(Faction.main[4].isClick(cursor.x,cursor.y)){
					if(Faction.main[4].getTexture() != "MINI_ARROW_TOP2.TGA"){
						Faction.main[4].setTexture("MINI_ARROW_TOP2.TGA");
						Sounds.Play("CHANGE_TIK");
					}
				}else{
					Faction.main[4].setTexture("MINI_ARROW_TOP2_T.TGA");
				}	

				if(Faction.main[5].isClick(cursor.x,cursor.y)){
					if(Faction.main[5].getTexture() != "MINI_ARROW_BOT2.TGA"){
						Faction.main[5].setTexture("MINI_ARROW_BOT2.TGA");
						Sounds.Play("CHANGE_TIK");
					}
				}else{
					Faction.main[5].setTexture("MINI_ARROW_BOT2_T.TGA");
				}	


				if(Faction.main[7].isClick(cursor.x,cursor.y)){
					if(Faction.main[7].getTexture() != "MINI_EXIT.TGA"){
						Faction.main[7].setTexture("MINI_EXIT.TGA");
						Sounds.Play("CHANGE_TIK");
					}
				}else{
					Faction.main[7].setTexture("MINI_EXIT_T.TGA");
				}				
					
				local click = false;
				local option = Faction.selectedHeader;
				
				
				if(option in Faction.headers){
					foreach(id, _obj in Factions[option]){
						click = Faction.isLabelClick(_obj);
						if(click != false){
							if(Faction.selectedId != id){
								if(inventory.isClickAction(cursor.x,cursor.y) ==  false){
									Faction.selectedId = id;
									
									local pos = click.getPosition();
									local postxt = Faction.selectTxt.getPosition();
									
									Faction.selectTxt.setPosition(postxt.x, pos.y + (1.60*PPI()));
									
									Faction.selectTxt.visible = true;
								}
							}
						}else{
							if(Faction.selectedId == id){
								Faction.selectedId = -1;
							}
						}
					}
				}
				
				if(Faction.selectedId == -1 && Faction.selectTxt.visible)
					Faction.selectTxt.visible = false
				//	Faction.selectedId = -1;
				//}
				
				if(isMouseBtnPressed(MOUSE_BUTTONLEFT)){
					local size = Faction.main[3].getSize();
					local pos = Faction.main[3].getPosition();
					if (cursor.x >= pos[0] && cursor.x <= pos[0]+size[0] && cursor.y >= pos[1] + 1.1*PPI() && cursor.y <= pos[1]+size[1] - 0.05*PPI()){
						Faction.isPressedStripe = true;
						local rpos = Faction.main[3].getSliderPosition();
						Faction.main[3].setSliderPosition(rpos[0],cursor.y - 0.90*PPI());
					}
					if(Faction.isPressedStripe != false){
						if (cursor.y >= pos[1] + 1.1*PPI() && cursor.y <= pos[1]+size[1] - 0.05*PPI()){
							if(Faction.selectedHeader != ""){
								local rpos = Faction.main[3].getSliderPosition();
								Faction.main[3].setSliderPosition(rpos[0],cursor.y - 0.90*PPI());
								Faction.updateBegin();
							}
						}
					}
				}else{
					Faction.isPressedStripe = false;
				}				
			}
		}
	}
	
	function isLabelClick(obj){
		local cursor = getCursorPosition();
		local newobj = ("objects" in obj) ? obj.objects : {};
		if(newobj.len() != 0){
			newobj = newobj[0];
			if(!newobj.visible)
				return false;
			
			local bqPos = newobj.getPosition();
			local bqSize = Faction.selectTxt.getSize();	
			
			//print(cursor.x +" "+ bqPos.x +" "+ cursor.x +" "+ bqPos.x + (bqSize.width) +" "+ cursor.y +" "+ bqPos.y - (1.75*PPI()) +" "+ cursor.y +" "+ bqPos.y - (0.1*PPI()));
			
			if(cursor.x > bqPos.width && cursor.x < bqPos.width + (bqSize.width) && cursor.y > (bqPos.height) && cursor.y < (bqPos.height + (2*PPI()))){
				return newobj;
			}
		}
		
		return false;
	}
	
	function onMouseDown(mouseBtn){
		if(Faction != null){
			if(Player.LogedIn){	
				if(Faction.isOpen){
					local cursor = getCursorPosition();
					if(mouseBtn == MOUSE_BUTTONLEFT){
						
						if(Faction.main[4].isClick(cursor.x,cursor.y)){ // UP
							Faction.onMouseWheel(0.5)
						}
						if(Faction.main[5].isClick(cursor.x,cursor.y)){ // DOWN
							Faction.onMouseWheel(-0.5)
						}						
						if(Faction.main[7].isClick(cursor.x,cursor.y)){ // Exit
							Faction.start(false)
						}
						
						for(local i = 0; i < Faction.navbar.len(); i++){
							if(Faction.navbar[i].isClick(cursor.x,cursor.y)){
								Faction.startHeader(true,getFactionHeaderNameFromId(i))
							}
						}
					}
					
					if(Faction.selectedHeader == "FACTIONLIST"){
						if(Faction.headers["FACTIONLIST"].search.isClick(cursor.x,cursor.y)){
							if(!Faction.headers["FACTIONLIST"].search.isActive()){
								Faction.headers["FACTIONLIST"].search.setTxtColor(167, 143, 121);
								Faction.headers["FACTIONLIST"].search.setActive(true);
								Sounds.Play("CHANGE_TIK");
								
								Chat.closeChatInput(false);
							}else{
								Faction.headers["FACTIONLIST"].search.setTxtColor(255, 255, 255);
								Faction.headers["FACTIONLIST"].search.setActive(false);
								Sounds.Play("CHANGE_TIK");											
							}						
						}else{
							if(Faction.headers["FACTIONLIST"].search.isActive()){
								Faction.headers["FACTIONLIST"].search.setTxtColor(255, 255, 255);
								Faction.headers["FACTIONLIST"].search.setActive(false);
								Sounds.Play("CHANGE_TIK");								
							}
						}
					}
					
					local option = Faction.selectedHeader;
					if(option in Faction.headers){
						foreach(id, _obj in Factions[option]){
						
							local click = Faction.isLabelClick(_obj)
							if(click != false){
								if(actionPanel.getData() == null || ("dataId" in actionPanel.getData() && actionPanel.getData().dataId != id)){
									if(getTickCount() >= actionPanel.getUseCooldown()){
										switch(option){
											case "MEMBERLIST":
												if(Faction.getMemberlistPermissions()){
													actionPanel.start(true,"FACTION_MEMBER_MANAGE",cursor,{dataId = id});
												}else{
													actionPanel.start(true,"FACTION_MEMBER",cursor,{dataId = id});
												}										
											break;
											case "FACTIONLIST":
												actionPanel.start(true,"FACTION_FACTIONLIST",cursor,{dataId = id});
											break;
											case "ALLIESLIST":
												actionPanel.start(true,"FACTION_ALLIESLIST",cursor,{dataId = id});
											break;	
											case "ENEMIESLIST":
												actionPanel.start(true,"FACTION_ENEMIESLIST",cursor,{dataId = id});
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
	
	function onDropItem(data){
		if(Faction != null){
			if(Faction.isOpen){	
				switch(Faction.selectedHeader){
					case "MEMBERLIST":
						Console.debug("Faction.Kick "+data.dataId);	
						local packet = Packet(PacketId.FACTION_KICK)
						packet.writeInt16(data.dataId)
						packet.send(RELIABLE);					
					break;
				}
			}
		}	
	}	
	
	function onEquipItem(data){
		if(Faction != null){
			if(Faction.isOpen){		
				switch(Faction.selectedHeader){
					case "MEMBERLIST":
						local packet = Packet(PacketId.FACTION_CHANGERANK)
						packet.writeInt16(data.dataId)
						packet.writeString("Przydupas");
						packet.send(RELIABLE);	
					break;
					case "FACTIONLIST":
						local packet = Packet(PacketId.FACTION_FACTIONLISTCLICK)
						packet.writeUInt8(1)
						local factData = Factions[Faction.selectedHeader][data.dataId].objects[1].text;
						packet.writeString(factData)
						packet.send(RELIABLE);								
					break;		
					case "ALLIESLIST":
						local packet = Packet(PacketId.FACTION_ALLIESLISTCLICK)
						packet.writeUInt8(1)
						packet.writeInt16(data.dataId)
						packet.send(RELIABLE);								
					break;
					case "ENEMIESLIST":
						local packet = Packet(PacketId.FACTION_ENEMIESLISTCLICK)
						packet.writeUInt8(1)
						packet.writeInt16(data.dataId)
						packet.send(RELIABLE);								
					break;					
				}
			}
		}		
	}
	
	function onTakeItem(data){
		if(Faction != null){
			if(Faction.isOpen){	
				switch(Faction.selectedHeader){
					case "MEMBERLIST":			
						local packet = Packet(PacketId.FACTION_ADDTOGROUP)
						packet.writeInt16(data.dataId)
						packet.send(RELIABLE);	
					break;
					case "FACTIONLIST":
						local packet = Packet(PacketId.FACTION_FACTIONLISTCLICK)
						packet.writeUInt8(3)
						local factData = Factions[Faction.selectedHeader][data.dataId].objects[1].text;
						packet.writeString(factData)
						packet.send(RELIABLE);								
					break;
				}
			}
		}		
	}	
	
	function onUnequipItem(data){
		if(Faction != null){
			if(Faction.isOpen){	
				switch(Faction.selectedHeader){
					case "MEMBERLIST":
						Console.debug("Faction.SendPW "+data.dataId);
					break;
					case "FACTIONLIST":
						local packet = Packet(PacketId.FACTION_FACTIONLISTCLICK)
						packet.writeUInt8(2)
						local factData = Factions[Faction.selectedHeader][data.dataId].objects[1].text;
						packet.writeString(factData)
						packet.send(RELIABLE);							
					break;					
				}
			}
		}		
	}		
	
	function onKeyDown(key){
		if(Faction != null){
			if(Player.LogedIn){
				if(chatInputIsOpen())
					return;						
					
				if(key == hotKeys.key_faction && !createFaction.isOpen && isKeyPressed(hotKeys.key_interact) == false && !Faction.headers["FACTIONLIST"].search.isActive()){
					if(!Faction.isOpen){
						if(guiValidate.getOpen() == null || guiValidate.getOpen() == "FACTION"){
							local packet = Packet(PacketId.FACTION_OPENPANEL)
							packet.send(RELIABLE);
						}
					}else{
						Faction.start(false)
					}
				}
			}
		}
	}
	
	
	function onKeyInput(key, character){
		if(Faction != null){
			if(Faction.isOpen){	
				if(Faction.headers["FACTIONLIST"].search.isActive()){
					if(chatInputIsOpen())
						return;						
				
					if(key == KEY_BACK){
						Faction.headers["FACTIONLIST"].search.delLetter(1);
						return;
					}				
				
					if(allowKeys(key) || !allowKeysSpecial(character.tochar())){
						Faction.headers["FACTIONLIST"].search.addLetter(character.tochar());
						
						
					}
	
					Faction.findLabel()
					
					//createFaction.main[createFaction.currinput].updText();					
					return
				}	
			}
		}
	}		
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.FACTION_SENDDATA:
				local option = getFactionHeaderNameFromId(packet.readInt8())
				if(option != ""){
					switch(option){
						case "MEMBERLIST":
							local id = packet.readInt32();
							local name = packet.readString();
							local rank = packet.readString();
							local color = [packet.readUInt8(),packet.readUInt8(),packet.readUInt8(),packet.readUInt8()];
							local color2 = [packet.readUInt8(),packet.readUInt8(),packet.readUInt8(),packet.readUInt8()];
						
							Faction.InsertData(option,id,[
								{text = name, type = 1, color = color},
								{text = rank, type = 1, color = color2},
								{text = "o", type = 1},
							]);						
						break;
						case "ALLIESLIST": case "ENEMIESLIST":
							local id = packet.readInt32();
							local clan = packet.readString();
							local tag = packet.readString();
							local connexion = packet.readUInt8();
							local textconnexion = (Player.Lang == "PL") ? FactionRelation[connexion].pl : FactionRelation[connexion].eng;
						
							Faction.InsertData(option,id,[
								{text = clan, type = 1},
								{text = textconnexion, type = 1, otherdata = {key = FactionRelation[connexion]}},
								{text = tag, type = 1},
							]);	

							if(option == "ENEMIESLIST" && !(tag in WarList)){
								WarList[tag] <- id;
							}
							
						break;
						case "FACTIONLIST":
							local id = packet.readInt32();
							local name = packet.readString();
							local tag = packet.readString();
							local points = packet.readInt32();

							Faction.InsertData(option,id,[
								{text = name, type = 1},
								{text = tag, type = 1},
								{text = points+"", type = 1},
							]);						
						break;							
					}
				}
			break;
			case PacketId.FACTION_SETNAME:
				Faction.setName(packet.readString());
			break;
			case PacketId.FACTION_STARTPANEL:
				Faction.start(true);
			break;
			case PacketId.FACTION_REMOVEDATA:
				local option = getFactionHeaderNameFromId(packet.readInt8())
				local id = packet.readInt32();
				if(option != "")
					Faction.RemoveData(option,id);
					
				if(option == "ENEMIESLIST"){
					foreach(idenem, enem in WarList){
						if(enem == id){
							delete WarList[idenem]
							return;
						}
					}
				}	
			break;
			case PacketId.SEND_HL_TO_FACTION:
				local ownergroup = packet.readInt16();
			
				Chat.addMessageWithHyperLink(255, 54, 54,"Otrzyma³eœ zaproszenie do klanu od: "+getPlayerName(ownergroup)+" kliknij w poni¿sz¹ wiadomoœæ aby zaakceptowaæ lub wpisz /klan dolacz",{
					name = "factionjoin",
					params = [heroId],
				},"ALL")			
			break;		
			case PacketId.SEND_HL_TO_ALLIANCE:
				local namefaction = packet.readString();
			
				Chat.addMessageWithHyperLink(255, 54, 54,"Otrzyma³eœ zaproszenie do sojuszu od klanu: "+namefaction+" kliknij w poni¿sz¹ wiadomoœæ aby zaakceptowaæ lub wpisz /klan sojusz",{
					name = "factionalliance",
					params = [heroId],
				},"ALL")			
			break;					
			break;
		}
	}
}

Faction <- faction();
addEventHandler("onPacket", Faction.onPacket.bindenv(faction));
addEventHandler("onInit", Faction.onInit.bindenv(faction));
addEventHandler("onRender", Faction.onRender.bindenv(faction));
addEventHandler("onKeyDown", Faction.onKeyDown.bindenv(faction));
addEventHandler("onKeyInput", Faction.onKeyInput.bindenv(faction));
addEventHandler("onMouseDown", Faction.onMouseDown.bindenv(faction));
addEventHandler("onMouseWheel", Faction.onMouseWheel.bindenv(faction));
addEventHandler("onEquipItem", Faction.onEquipItem.bindenv(faction));
addEventHandler("onDropItem", Faction.onDropItem.bindenv(faction));
addEventHandler("onTakeItem", Faction.onTakeItem.bindenv(faction));
addEventHandler("onUnequipItem", Faction.onUnequipItem.bindenv(faction));

eventFromHyperLink["factionjoin"] <- function(pid){
	local packet = Packet(PacketId.FACTION_JOIN)
	packet.send(RELIABLE);
}

eventFromHyperLink["factionalliance"] <- function(pid){
	local packet = Packet(PacketId.FACTION_ACCEPTALLIANCE)
	packet.send(RELIABLE);
}