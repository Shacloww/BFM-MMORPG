/*

	Dev by Retrok

*/
local labelPartName = ["background","itemframe","item","costframe","greedicon","costtext"]
local globalPanelData = {};
local globalPanelIdList = {};

class GlobalPanel {
	typeUI = "";
	isOpen = false;
	main = null;
	input = null;
	begin = 0;
	pressedStripe = false;
	isOpenInput = false;
	currInput = -1;
	modeInput = "";
	currData = null;
	firstItem = null;
	cancelBtn = null;
	popupTimer = null;
	isFirstItemClick = false; 
	additionalItem = null;
	suretextAccept = null;
	storage = null;
	auction = null;
	add = null;
	
    constructor(){
		GUI();
    }
	
	function GUI(){
		suretextAccept = MyText(29 * PPI(), 13.25*PPI(),27 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Czy napewno?");
		cancelBtn = MyButton2(30 * PPI(),30 * PPI(),2 * PPI(),2.5 * PPI(),0,"MINI_ARROW_LEFT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA","");
	
		main = [
			Texture(29 * PPI(),25 * PPI(),27 * PPI(),48 * PPI(),"BIG_BAR.TGA"),
			MyButton2(32 * PPI(),22 * PPI(),21 * PPI(),7 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			
			MyButton2(53.55 * PPI(),25.75 * PPI(),2 * PPI(),2.5 * PPI(),0,"MINI_EXIT_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),		
			MyButton2(53.5 * PPI(),29.2 * PPI(),1.7 * PPI(),1.7 * PPI(),0,"MINI_ARROW_TOP2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2(53.5 * PPI(),66.9 * PPI(),1.7 * PPI(),1.7 * PPI(),0,"MINI_ARROW_BOT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			
			MyStripe(53.5 * PPI(), 31.4 * PPI(), 1.7 * PPI(), 35 * PPI(), 1.39 * PPI(), 3 * PPI(), "SCROLL_FRAME.TGA", "MID_BUTTON_VERT.TGA"),	
			MyButton2(46.5 * PPI(),70.25 * PPI(),9 * PPI(),2 * PPI(), 0, "INVENTORY_FRAME_LITTLE_LONG_R.TGA","FONT_OLD_10_WHITE_HI.TGA","0"),
			Texture(47 * PPI(),70.6 * PPI(),1.25 * PPI(),1.15 * PPI(),"GREED.TGA"),
		];
		
		input = [
			Texture(29 * PPI(),9.75 * PPI(),27 * PPI(),10 * PPI(),"BIG_BAR.TGA"),
			MyInput(32 * PPI(),13 * PPI(),6 * PPI(),3 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA", "THIN_FRAME.TGA",0,2),
			MyButton2(53.55 * PPI(),10.25 * PPI(),2 * PPI(),2.5 * PPI(),0,"MINI_EXIT_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),	
			MyButton2(35.75 * PPI(),16.6 * PPI(),14.5 * PPI(),2.5 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Akceptuj"),
			MyButton2(32.5 * PPI(),8 * PPI(),20.75 * PPI(),4 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2(38.5 * PPI(),13 * PPI(),13.5 * PPI(),3 * PPI(),0,"INFO_WINDOW_2.TGA","FONT_OLD_10_WHITE_HI.TGA","Wartoœæ: 0"),
		];
		
		storage = [
			MyButton2(26 * PPI(),(35.75+(5.5*0)) * PPI(),3 * PPI(),5 * PPI(),0,"MINI_HEAD1.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2(26 * PPI(),(35.75+(5.5*1)) * PPI(),3 * PPI(),5 * PPI(),0,"MINI_HEAD5-T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2(26 * PPI(),(35.75+(5.5*2)) * PPI(),3 * PPI(),5 * PPI(),0,"MINI_HEAD3-T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2(26 * PPI(),(35.75+(5.5*3)) * PPI(),3 * PPI(),5 * PPI(),0,"MINI_HEAD4-T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2(26 * PPI(),(35.75+(5.5*4)) * PPI(),3 * PPI(),5 * PPI(),0,"MINI_HEAD2-T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2((30.9+(3.5*0)) * PPI(),73 * PPI(),3 * PPI(),4 * PPI(),0,"MINI_HEAD6-T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2((30.5+(3.5*1)) * PPI(),73 * PPI(),3 * PPI(),4 * PPI(),0,"MINI_HEAD8-T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),				
		];
		
		auction = [
			MyInput(30 * PPI(),69 * PPI(),16 * PPI(),2.5 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA", "THIN_FRAME.TGA",2.75 * PPI(),32,[226, 201, 180]),	
			MyButton2(37 * PPI(),72.75 * PPI(),19.5 * PPI(),2 * PPI(), 0, "NAME_FRAME_MID_READY.TGA","FONT_OLD_10_WHITE_HI.TGA","Wszystkie przedmioty",[226, 201, 180],0.88,0.8),
			MyButton2(37 * PPI(),74.75 * PPI(),19.5 * PPI(),2 * PPI(), 0, "NAME_FRAME_MID_READY.TGA","FONT_OLD_10_WHITE_HI.TGA","Portfel: 0",[226, 201, 180],0.88,0.8),
			MyButton2(26.5 * PPI(),73 * PPI(),4.25 * PPI(),4 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Wyp³aæ",[226, 201, 180],0.88,0.8),
		]
		
		add = [
			MyInput(34 * PPI(),(38+(6*0)) * PPI(),16 * PPI(),2.5 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA", "THIN_FRAME.TGA",2.75 * PPI(),32,[255, 255, 255]),
			MyInput(34 * PPI(),(38+(6*1)) * PPI(),16 * PPI(),2.5 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA", "THIN_FRAME.TGA",2.75 * PPI(),32,[255, 255, 255]),
			MyInput(34 * PPI(),(38+(6*2)) * PPI(),16 * PPI(),2.5 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA", "THIN_FRAME.TGA",2.75 * PPI(),32,[255, 255, 255]),
			MyButton2(34 * PPI(),(36+(6*3)) * PPI(),2 * PPI(),2 * PPI(),0,"MINI_EMPTY_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2(34 * PPI(),(36+(6*3)+3) * PPI(),2 * PPI(),2 * PPI(),0,"MINI_EMPTY_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			MyButton2(34 * PPI(),(33+(6*5)) * PPI(),16 * PPI(),2.5 * PPI(),0,"LONG_BUTTON_OFF.TGA", "FONT_OLD_10_WHITE_HI.TGA","Dodaj",[226, 201, 180]),	
			MyButton2(34 * PPI(),(36+(6*5)) * PPI(),16 * PPI(),2.5 * PPI(),0,"LONG_BUTTON_OFF.TGA", "FONT_OLD_10_WHITE_HI.TGA","Zakoñcz",[255, 0, 0]),				
		
			MyText(34 * PPI(), (29+(6*0)) * PPI(),16 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Formularz dodania aukcji",[0, 255, 0]),
			MyText(34 * PPI(), (31.3+(6*0)) * PPI(),16 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","",[255, 255, 255]),	
			MyText(34 * PPI(), (33.4+(6*0)) * PPI(),16 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","",[245, 167, 66]),	
			MyText(34 * PPI(), (35.5+(6*0)) * PPI(),16 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Cena minimalna",[226, 201, 180]),
			MyText(34 * PPI(), (35.5+(6*1)) * PPI(),16 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Cena kup teraz",[226, 201, 180]),
			MyText(34 * PPI(), (35.5+(6*2)) * PPI(),16 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Minimalna kwota przebicia",[226, 201, 180]),
			MyText(37 * PPI(), (36+(6*3)) * PPI(),4.5 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Kup teraz",[226, 201, 180]),
			MyText(37 * PPI(), (36+(6*3)+3) * PPI(),4.5 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Licytacja",[226, 201, 180]),
		]
		
		additionalItem = {
			item = null,
			itemframe = null,
			Event = null,
			
			isBgClick = function(x,y,table = "itemframe"){
				local size = this[table].getSize();
				local pos = this[table].getPosition();
				if(globalPanel.main[0].visible){
					if(x > pos.x && x < pos.x + size.width && y > pos.y && y < pos.y + size.height){
					  return true;
					}
				}
				return false;
			},		
		}
		
		input[3].setColor(226, 201, 180);
		input[4].setColor(226, 201, 180);
		input[5].setColor(226, 201, 180);
		main[6].setColor(226, 201, 180);
		suretextAccept.setColor(226, 201, 180);
	} 
	
	function addAdditionalItem(name,data){
		removeAdditionalItem();
		
		additionalItem.item = (name.find(".") == null) ? ItemRender(0.35 * PPI(),0.41 * PPI(),4 * PPI(),5.6 * PPI(), name) : Texture(0.35 * PPI(),0.41 * PPI(),4 * PPI(),5.6 * PPI(), name);
		
		local txtItemframe = "INVENTORY_FRAME.TGA";
		additionalItem.itemframe = Texture(0.35 * PPI(),0.41 * PPI(),4 * PPI(),5.6 * PPI(), txtItemframe);
		
		additionalItem.Event = data;		
	}
	
	function removeAdditionalItem(){
		additionalItem.item = null;		
		additionalItem.itemframe = null;
		additionalItem.Event = null;
	}
	
	function getLabelData(id){
		if(id in globalPanelData)
			return globalPanelData[id];
			
		return null;
	}
	
	function getGlobalPanelDataLength(){
		return globalPanelData.len();
	}
	
	function GetFreeId(){
		local i = 1;

		while (i in globalPanelData)
			++i;

		return i;
	}	
	
	function createLabel(name, greedtxt = ""){
		local txtGreedIcon = "GREED.TGA";
		local txtGreedIcon2 = "GREED.TGA";
		local txtItemframe = "INVENTORY_FRAME.TGA";
	
		if(typeUI == "CRAFTING_ITEM" || typeUI == "EXPAND") txtGreedIcon = "MATS_ICON.TGA";
			
		if(typeUI == "STORAGE") txtItemframe = "INV_BACKGROUND_SLOT.TGA";		
	
		if(typeUI == "AUCTION"){ 
			txtGreedIcon = "DESTRUCTION.TGA";
			txtGreedIcon2 = "BAG.TGA";
		}

		if(greedtxt != "") txtGreedIcon = greedtxt;
	
		local bonusheight = (typeUI == "AUCTION") ? 5*PPI() : 0;
		local bonusheight2 = (typeUI == "AUCTION") ? 2*PPI() : 0;
		local bonusheight3 = (typeUI == "AUCTION") ? 1*PPI() : 0;
		local bonuswidth = (typeUI == "AUCTION") ? 0.5*PPI() : 0;
	
		local label = {
			background = Texture(0 * PPI(),0 * PPI(),23 * PPI(),(6.5 * PPI()) + bonusheight, "INVENTORY_BUTTON2.TGA"),
			item = (name.find(".") == null) ? ItemRender(0.35 * PPI() + bonuswidth,0.41 * PPI(),4 * PPI(),(5.6 * PPI()) + bonusheight - bonusheight2 - bonuswidth, name) : Texture(0.35 * PPI() + bonuswidth,0.41 * PPI(),4 * PPI(),5.6 * PPI() + bonusheight - bonusheight2 - bonuswidth, name),
			itemframe = Texture(0.35 * PPI() + bonuswidth,0.41 * PPI() + bonusheight3,4 * PPI(),(5.6 * PPI()) + bonusheight - bonusheight2 - (bonuswidth*2) - bonusheight3, txtItemframe),
			costframe = Texture(5.65 * PPI(),(5.6 * PPI()) + bonusheight,15.25 * PPI(),1.75 * PPI(), "INVENTORY_FRAME_LITTLE_LONG_R.TGA"),
			greedicon = Texture(0.4 * PPI(),0.2 * PPI(),1.25 * PPI(),1.25 * PPI(), txtGreedIcon),
			costtext = Draw(0,0,""),
		
			costframe2 = Texture(5.65 * PPI(),(5.6 * PPI()) + bonusheight,15.25 * PPI(),1.75 * PPI(), "INVENTORY_FRAME_LITTLE_LONG_R.TGA"),
			greedicon2 = Texture(0.4 * PPI(),0.2 * PPI(),1.25 * PPI(),1.25 * PPI(), txtGreedIcon2),
			costtext2 = Draw(0,0,""),		
			
			itemtext = {},
			data = {},
		}
		
		if(typeUI == "AUCTION"){
			label.ownername <- Draw(0,0,"Nickname")
			label.ownername.setScale(0.88,0.8);
			label.ownername.color.set(179, 181, 181)
			
			label.auction_bidder <- Draw(0,0,"")
			label.auction_bidder.setScale(0.88,0.8);
			label.auction_bidder.color.set(226, 201, 180)				
			
			label.price_buynow <- Draw(0,0,"")
			label.price_buynow.setScale(0.88,0.8);
			label.price_buynow.color.set(226, 201, 180)
			
			label.price_bidnow <- Draw(0,0,"")
			label.price_bidnow.setScale(0.88,0.8);
			label.price_bidnow.color.set(226, 201, 180)					
			
			label.auction_minimal <- Draw(0,0,"")
			label.auction_minimal.setScale(0.88,0.8);
			label.auction_minimal.color.set(168, 162, 50)				
			
			label.auction_expired <- Draw(0,0,"0:0:0")
			label.auction_expired.setScale(0.88,0.8);
			label.auction_expired.color.set(5, 166, 18)				
		}
		
		local labeltxtPos = label.background.getPosition();
		local labeltxtSize = label.background.getSize();
		label.data.background <- {x = labeltxtPos.x, y = labeltxtPos.y, width = labeltxtSize.width, height = labeltxtSize.height};
		
		labeltxtPos = label.item.getPosition();
		labeltxtSize = label.item.getSize();
		
		local isRender = (name.find(".") == null) ? "render" : "texture";
		
		label.data.item <- {x = labeltxtPos.x, y = labeltxtPos.y, width = labeltxtSize.width, height = labeltxtSize.height, objectType = isRender};
		
		labeltxtPos = label.itemframe.getPosition();
		labeltxtSize = label.itemframe.getSize();
		label.data.itemframe <- {x = labeltxtPos.x, y = labeltxtPos.y, width = labeltxtSize.width, height = labeltxtSize.height};
		
		labeltxtPos = label.costframe.getPosition();
		labeltxtSize = label.costframe.getSize();
		label.data.costframe <- {x = labeltxtPos.x, y = labeltxtPos.y, width = labeltxtSize.width, height = labeltxtSize.height};
	
		labeltxtPos = label.greedicon.getPosition();
		labeltxtSize = label.greedicon.getSize();
		label.data.greedicon <- {x = labeltxtPos.x, y = labeltxtPos.y, width = labeltxtSize.width, height = labeltxtSize.height};
	
		labeltxtPos = label.costframe2.getPosition();
		labeltxtSize = label.costframe2.getSize();
		label.data.costframe2 <- {x = labeltxtPos.x, y = labeltxtPos.y, width = labeltxtSize.width, height = labeltxtSize.height};
	
		labeltxtPos = label.greedicon2.getPosition();
		labeltxtSize = label.greedicon2.getSize();
		label.data.greedicon2 <- {x = labeltxtPos.x, y = labeltxtPos.y, width = labeltxtSize.width, height = labeltxtSize.height};	
		return label;
	}
	
	function Add(obj,first = null){
		local _uid = "Uid" in obj ? obj.Uid : null;
		if(_uid != null && globalPanel.getUid(_uid)){
			updateLabel(_uid,obj);
			return;
		}	
		local _name = "Name" in obj ? obj.Name : "";
		local _text = "Text" in obj ? obj.Text : "";
		local _cost = "Cost" in obj ? obj.Cost : "0";
		local _costColor = "CostColor" in obj ? obj.CostColor : null;
		local _event = "Event" in obj ? obj.Event : null;
		local _offset = "Offset" in obj ? obj.Offset : 0;
		local _texture = "GreedTexture" in obj ? obj.GreedTexture : "";
	
		local label = createLabel(_name, _texture);
		local syncid = GetFreeId();
		
		label.isBgClick <- function(x,y,table = "itemframe"){
			local size = this[table].getSize();
			local pos = this[table].getPosition();
			if(globalPanel.main[0].visible){
				if(x > pos.x && x < pos.x + size.width && y > pos.y && y < pos.y + size.height){
				  return true;
				}
			}
			return false;
		}

		label.isLabelBgClick <- function(x,y){
			local itemf = this.isBgClick(x,y,"itemframe")
			local bg = this.isBgClick(x,y,"background")
			if(bg == true){
				if(itemf == false){
					return true;
				}
			}
			return false
		}
		
		//After
			label.data.itemoffset <- _offset;
			label.data.itemEvent <- _event;
			label.data.itemUid <- _uid;
			//Przycinanie textu
			
			local frametext = getlenFromWidth(_text,18*PPI())
			local message = _text;
			foreach(id,data in frametext){
				if(id <= 2){ // Iloœc max wyœwietlanych textów	
					label.itemtext[id] <- Draw(0,0,message.slice(0, data));
					local scale = label.itemtext[id].getScale();
					local calc = 0.60 - (0.04 * getResolutionScale());
					label.itemtext[id].setScale(0.88,0.8);
					label.itemtext[id].color.set(226, 201, 180)						
					message = message.slice(data);
				}
			}
			//
			label.costtext.text = _cost
			
			local scale = label.costtext.getScale();
			local calc = 0.60 - (0.04 * getResolutionScale());
			label.costtext.setScale(0.88,0.8);	

			if(_costColor != null){
				label.costtext.color.set(_costColor[0],_costColor[1],_costColor[2]);
			}else{
				label.costtext.color.set(226, 201, 180)	
			}
			
			if(typeUI == "AUCTION"){
				label.ownername.text = "S: "+_event.owner
				if(_event.auctionType != 0){
					label.costtext2.text = _event.priceBuynow.tostring();
					label.costtext2.setScale(0.88,0.8);	
					label.costtext2.color.set(59, 125, 46)	
				}
				label.price_buynow.text = "K:";
				
				label.price_bidnow.text = (_event.auctionType == 0) ? "K:" : "L:";
				
				if(_event.bidder != ""){
					label.auction_bidder.text = "L: "+_event.bidder
				}

				label.auction_minimal.text = "Min: "+_event.startingPrice.tostring();

				if(_event.auctionType == 0){
					label.costtext.text = _event.priceBuynow.tostring();
					label.costtext.color.set(59, 125, 46)
				}else{
					label.costtext.text = _event.priceNow.tostring();
					label.costtext.color.set(59, 46, 125)
				}
				
				if(_event.remainingTime != 0){
					local calctime = (time() - _event.remainingTime > 0) ? 0 : abs(time() - _event.remainingTime)
					if(calctime != 0){
						local rTime = Utils.timeSecond(calctime)
				
						label.auction_expired.text = "Koniec: "+rTime.hour+":"+rTime.min+":"+rTime.sec
						label.auction_expired.color.set(5, 166, 18)	
					}else{
						label.auction_expired.text = "Zakoñczona"
						label.auction_expired.color.set(166, 5, 18)	
					}
				}
				
			}
		//
		
		if(first == null){
			globalPanelData[syncid] <- label;
			if(_uid != null && !(_uid in globalPanelIdList))
				globalPanelIdList[_uid] <- {id = syncid, uid = _uid};
		}else{
			firstItem = label;
			label.background.file = "LIL_BAR.TGA";
		}
		if(globalPanel.isOpen)
			globalPanel.updateGlobal();
	}
	
	function Remove(uid){
		if(uid in globalPanelIdList){
			local labelUid = globalPanelIdList[uid].id;
			if(labelUid in globalPanelData){
			//	labelToggle(globalPanelData[labelUid], false)
			
				delete globalPanelData[labelUid]
			}
			delete globalPanelIdList[uid];
		}
		if(globalPanel.isOpen)
			globalPanel.updateGlobal();
	}
	
	function updateLabel(id,obj){
		local _cost = "Cost" in obj ? obj.Cost : null;
		local _costColor = "CostColor" in obj ? obj.CostColor : null;
		if(id in globalPanelIdList){
			if(globalPanelIdList[id].id in globalPanelData){
				if(_cost != null){//Update kosztu
					local costtext = globalPanelData[globalPanelIdList[id].id].costtext;
					
					costtext.text = _cost
					if(_costColor != null){
						label.costtext.color.set(_costColor[0],_costColor[1],_costColor[2]);
					}else{
						costtext.color.set(226, 201, 180)
					}
				}
			}
		}

		if(globalPanel.isOpen)
			globalPanel.updateGlobal();
	}
	
	function updateGold(){ //Update after changeee
		if(globalPanel.isOpen){
			globalPanel.main[6].updateMyButton(48.25 * PPI(),70.25 * PPI(),7.25 * PPI(),2 * PPI(), 0,(inventory.getGoldCount()).tostring())
			globalPanel.main[7].top();
		}
	}
	
	function updateHeader(name){
		main[1].Update(name);
		main[1].setColor(226, 201, 180);
	}
	
	function updateTypeUI(ui){
		typeUI = ui;
		
		return true;
	}
	
	function getUid(uid,all = false){
		if(uid in globalPanelIdList){
			return (all == false) ? true : globalPanelIdList[uid];
		}
		return false;
	}
	
	function labelToggle(label, val, hide = {}){
		if(typeUI != ""){
			local lpn = labelPartName;
			if(typeUI == "AUCTION")
				lpn = ["background","itemframe","item","costframe","greedicon","costtext","ownername","costframe2","greedicon2","costtext2","auction_expired","price_buynow","price_bidnow","auction_minimal","auction_bidder"]
	
			foreach(labelId, labelData in lpn){
				local isHide = (labelData in hide) ? hide[labelData] : false;
				if(!isHide){
					label[labelData].visible = val;
					//label[labelData].top();
				}else{
					label[labelData].visible = false;
				}
			}
			
			foreach(id, datatext in label.itemtext){
				datatext.visible = val;
				if(val)
					datatext.top();
			}
		}
	}
	
	function updateGlobal(){
		if(typeUI == "")
			return;
	
		local count = 0;
		local hide = {};
		local rowLabel = 1;
		local countLabel = 0;
		local labelLimit = 0;
		
		if(typeUI == "TRADE" || typeUI == "LEARN" || typeUI == "CRAFTING" || typeUI == "CRAFTING_ITEM" || typeUI == "EXPAND" || typeUI == "TELEPORT" || typeUI == "AUCTION"){
			labelLimit = 4;
			if(typeUI == "CRAFTING_ITEM" || typeUI == "EXPAND"){
				labelLimit = 3;
				countLabel = 1;	
			}
			
			local eit = 8;
			
			if(typeUI == "AUCTION"){
				labelLimit = 2;
				eit = 13;
			}
			
			
			if(typeUI == "CRAFTING"){
				hide = {cost = true /* Hide */, greedicon = true /* Hide */};
			}
			
			local counter = 0;
			foreach(id, label in globalPanelData){
				if(typeUI == "AUCTION"){
					if(AuctionDialog.AddMode()){
						labelToggle(label, false)
						continue;
					}else if(AuctionDialog.getSelectedHeader() == 6){
						if(label.data.itemEvent.owner != getPlayerName(heroId) || label.data.itemEvent.hide == 1){
							labelToggle(label, false)
							continue;						
						}
					}else if(AuctionDialog.getSelectedHeader() == 7){
						if(label.data.itemEvent.bidder != getPlayerName(heroId) || label.data.itemEvent.selled >= 2){
							labelToggle(label, false)
							continue;						
						}					
					}else{
						if(label.data.itemEvent.selled >= 1 || label.auction_expired.text == "Zakoñczona"){
							labelToggle(label, false)
							continue;					
						}
						
						local it = Item.Get(label.data.itemEvent.itemInstance)
						if(it != null){
							if(AuctionDialog.getSelectedHeader() != 1){
								local head = Config.getBookmarks(AuctionDialog.getSelectedHeader(),("type" in it) ? it.type : "MATERIAL")
								if(head == null){
									labelToggle(label, false)
									continue;
								}
							}
						}						
					}
				}
			
				if(counter >= begin){
					if(count <= labelLimit){
						if(typeUI == "AUCTION"){
							hide["costtext2"] <- (label.data.itemEvent.auctionType != 1) ? true : false;
							hide["costframe2"] <- (label.data.itemEvent.auctionType != 1) ? true : false;
							hide["greedicon2"] <- (label.data.itemEvent.auctionType != 1) ? true : false;
							hide["price_buynow"] <- (label.data.itemEvent.auctionType != 1) ? true : false;
							
							hide["ownername"] <- (label.data.itemEvent.hideOwner == 1) ? true : false;
							
							hide["auction_bidder"] <- (label.data.itemEvent.bidder == "") ? true : false;							
								
							hide["auction_minimal"] <- (label.data.itemEvent.startingPrice == 0) ? true : false;
							
							if(label.data.itemEvent.selled == 1 && AuctionDialog.getSelectedHeader() == 7){
								label.auction_expired.text = "Odbierz"
								label.auction_expired.color.set(5, 166, 18)	
							}							
						}
					
						labelToggle(label, true, hide)
						
						label.background.setPosition(label.data.background.x + ((30)*PPI()), label.data.background.y + ((30+(eit*countLabel))*PPI()))
						
						local startY = 2.5 - (label.itemtext.len() * 0.5)							
						
						foreach(id, datatext in label.itemtext){
							local calcheight = datatext.height + (0.5 * PPI());
							local neweit = eit;
							if(typeUI == "AUCTION")
								startY += 1.7
							
							datatext.setPosition(label.data.background.x + ((34.5)*PPI()) +(((17*PPI())/2)-(datatext.width/2)) , label.data.background.y + (calcheight*id) + (((startY+30)+(neweit*countLabel))*PPI()))
						}
						
						local offitem = 0;
						if(typeUI == "AUCTION")
							offitem = 2.85*PPI()
						
						label.item.setPosition(label.data.item.x + ((30)*PPI()), label.data.item.y + ((30+(eit*countLabel))*PPI()) + offitem)
						label.itemframe.setPosition(label.data.itemframe.x + ((30)*PPI()), label.data.itemframe.y + ((30+(eit*countLabel))*PPI()) + offitem)
						
						local kosztX = label.data.costframe.x + ((32)*PPI())
						local kosztY = label.data.costframe.y + ((30+(eit*countLabel))*PPI())

						label.costframe.setPosition(kosztX, kosztY)
						label.greedicon.setPosition(kosztX + label.data.greedicon.x, kosztY + label.data.greedicon.y)
						
						local offsetgreed = (label.data.greedicon.x + label.data.greedicon.width)
						
						label.costtext.setPosition((kosztX + offsetgreed) + (((label.data.costframe.width - offsetgreed)/2)-(label.costtext.width/2)), kosztY + ((label.data.costframe.height/2)-(label.costtext.height/2)))
						label.costtext.top();
						
						if(typeUI == "AUCTION"){
							kosztY -= 1.80*PPI()							
							
						
							label.costframe2.setPosition(kosztX, kosztY)
							label.greedicon2.setPosition(kosztX + label.data.greedicon2.x, kosztY + label.data.greedicon2.y)
							
							local offsetgreed = (label.data.greedicon2.x + label.data.greedicon2.width)
							
							label.costtext2.setPosition((kosztX + offsetgreed) + (((label.data.costframe2.width - offsetgreed)/2)-(label.costtext2.width/2)), kosztY + ((label.data.costframe2.height/2)-(label.costtext2.height/2)))
							label.costtext2.top();						
						
							label.ownername.setPosition(label.data.item.x + ((30)*PPI()) + (0.75*PPI()),label.data.item.y + ((30+(eit*countLabel))*PPI()) + (0.5*PPI()))
							label.ownername.top();
							
							label.auction_bidder.setPosition(label.data.item.x + ((30)*PPI()) + (4.5*PPI()),label.data.item.y + ((30+(eit*countLabel))*PPI()) + (6.5*PPI()))
							label.auction_bidder.top();							
							
							label.auction_expired.setPosition(label.data.background.x + ((53)*PPI()) - (label.auction_expired.width+(1*PPI())),label.data.item.y + ((30+(eit*countLabel))*PPI()) + (0.5*PPI()))
							label.auction_expired.top();
							
							label.auction_minimal.setPosition(label.data.item.x + ((30)*PPI()) + (0.75*PPI()),label.data.item.y + ((30+(eit*countLabel))*PPI()) + (2*PPI()))
							label.auction_minimal.top();						

							label.price_buynow.setPosition(kosztX + label.price_buynow.width + (1*PPI()),kosztY + ((label.data.costframe2.height/2)-(label.costtext2.height/2)))
							label.price_buynow.top();
							
							label.price_bidnow.setPosition(kosztX + label.price_bidnow.width + (1*PPI()),(label.costtext.getPosition().y) + ((label.data.costframe.height/2)-(label.costtext.height/2)))
							label.price_bidnow.top();	
						}
						
						countLabel++;
					}else{
						labelToggle(label, false)
					}
					count++;
				}else{
					labelToggle(label, false)
				}
				counter++;
			}
		}else if(typeUI == "STORAGE"){
			labelLimit = 29;
				
			hide = {cost = true /* Hide */, greedicon = true /* Hide */, background = true /* Hide */, costframe = true /* Hide */};
			
			local counter = 0;
			foreach(id, label in globalPanelData){
				
				local it = Item.Get(label.data.itemEvent.itemInstance)
				if(it != null){
					local head = Config.getBookmarks(StorageDialog.getSelectedHeader(),("type" in it) ? it.type : "MATERIAL")
					if(head != null || StorageDialog.getSelectedHeader() == 1){
						if(counter >= begin){
							if(count <= labelLimit){
								if(rowLabel >= 1 || rowLabel <= 6){
									if(rowLabel == 6){
										rowLabel = 1;
										countLabel++;
									}	
									labelToggle(label, true, hide)
									
									foreach(id, datatext in label.itemtext){
										datatext.visible = false;
									}

									local posX = (25.6+(4.4*rowLabel))*PPI();

									label.item.setPosition(label.data.item.x + posX, label.data.item.y + ((30+(6*countLabel))*PPI()))
									label.itemframe.setPosition(label.data.itemframe.x + posX, label.data.itemframe.y + ((30+(6*countLabel))*PPI()))						
									label.costtext.setPosition((label.data.itemframe.x + posX) + ((label.data.itemframe.width/2)-(label.costtext.width/2)), ((label.data.itemframe.height + label.data.itemframe.y) - label.costtext.height - (0.5*PPI())) + ((30+(6*countLabel))*PPI()))
									
									label.costtext.color.set(235, 180, 52);
									rowLabel++
								}
							}else{
								labelToggle(label, false)
							}
							count++;
						}else{
							labelToggle(label, false)
						}
						counter++;
					}else{
						labelToggle(label, false)
					}
				}
			}
		}
	}
	
	function startInput(toggle, mode = "", _currData = null){
		isOpenInput = toggle;
		currInput = -1;
		modeInput = mode;
		
		clearInput();
		currData = _currData;

		for(local i = 0; i < input.len(); i++){
			if("type" in input[i]){
				input[i].toggle(toggle);
			}else{
				input[i].visible = toggle;
			}
		}
		
		if(toggle){
			if(mode == "BUY")
				input[4].Update("Kup: wpisz iloœæ!");
				
			if(mode == "SELL")
				input[4].Update("Sprzedaj: wpisz iloœæ!");
				
			if(mode == "CRAFT_ITEM")
				input[4].Update("Wytwórz: wpisz iloœæ!");
				
			if(mode == "STORE_GET")
				input[4].Update("Wyjmij: wpisz iloœæ!");
				
			if(mode == "STORE_SET")
				input[4].Update("Zdeponuj: wpisz iloœæ!");
				
				
			input[1].addLetter("1");
			input[1].updText();
			input[1].topinputtext();
			updateValueItem();
			
			if(mode == "EXPAND_ITEM"){
				input[4].Update("Ulepsz: ZatwierdŸ!");				
				input[1].toggle(false);
				input[5].toggle(false);
				suretextAccept.toggle(true);
			}	
		}else{
			suretextAccept.toggle(false);
		}
		callEvent("onHideTalk");
	}
	
	function clearInput(){
		input[1].realtext = "";
		input[1].setActive(false);
		input[1].updText();
		updateValueItem();
		currInput = -1;
		return true;
	}
	
	
	function start(toggle){
		local twoopen = isOpen;
	
		if(!(toggle))
			AuctionDialog.ShowAddContent(false, true)
	
		isOpen = toggle;
		begin = 0;
		pressedStripe = false;
		isOpenInput = false;
		currInput = -1;
		modeInput = "";
		currData = null;
		startInput(false);
		callEvent("onHideTalk");
		suretextAccept.toggle(false);
		for(local i = 0; i < main.len(); i++){
			if("type" in main[i]){
				main[i].toggle(toggle);
			}else{
				main[i].visible = toggle;
			}
		}
		
		if(typeUI == "STORAGE" || typeUI == "AUCTION"){
			local minus = (typeUI == "STORAGE") ? 3 : 0;
			for(local i = 0; i < storage.len() - minus; i++){
				if("type" in storage[i]){
					storage[i].toggle(toggle);
				}else{
					storage[i].visible = toggle;
				}
			}		
		}
		
		auction[0].setActive(false);
		if(typeUI == "AUCTION"){
			for(local i = 0; i < auction.len(); i++){
				if("type" in auction[i]){
					auction[i].toggle(toggle);
				}else{
					auction[i].visible = toggle;
				}
			}		
		}
		
		for(local i = 0; i < 3; i++)
			add[i].setActive(false);
	
		if(toggle){
			local rpos = main[5].getSliderPosition();
			main[5].setSliderPosition(rpos[0],31.75 * PPI());
			
			if(typeUI == "CRAFTING_ITEM"){
				showFirstItem();
			}
			
			//only no learn
			if(typeUI == "TRADE" || typeUI == "CRAFTING" || typeUI == "CRAFTING_ITEM" || typeUI == "STORAGE" || typeUI == "EXPAND" || typeUI == "AUCTION")
				inventory.start(true, 2);
				
			if(typeUI == "LEARN")
				inventory.start(true, 3);
				
			if(twoopen != true){
	
				guiValidate.addAccess("DIALOG","INV_CLOSE",false)
				guiValidate.addAccess("DIALOG","INV_STOPPANEL",false)
				
				guiValidate.addAccess("INVENTORY","INTERACT_ITEM",false)
				guiValidate.addAccess("INVENTORY","OPEN_DROPPANEL",false)
				guiValidate.addAccess("CHAT","ADD_ITEM",false)
				guiValidate.addAccess("SLOTBAR","ADD_ITEM",false)
			
			}
			updateGold();
		}else{
			guiValidate.clearAccess("DIALOG","INV_STOPPANEL")
			inventory.start(false);
			guiValidate.clearAccess("DIALOG","INV_CLOSE")
			
			guiValidate.clearAccess("INVENTORY","OPEN_DROPPANEL");
			guiValidate.clearAccess("INVENTORY","INTERACT_ITEM");
			guiValidate.clearAccess("CHAT","ADD_ITEM");
			guiValidate.clearAccess("SLOTBAR","ADD_ITEM");			
			typeUI = "";
			globalPanelData = {};
			globalPanelIdList = {};
			firstItem = null;
			removeAdditionalItem();
			cancelBtn.toggle(false);
		} 
	}
	
	function showFirstItem(){
		if(firstItem != null){
			labelToggle(firstItem, true, {cost = true /* Hide */, greedicon = true /* Hide */, costframe = true})
			
			local add = 2.2;
			
			firstItem.background.setPosition(firstItem.data.background.x + ((30+add)*PPI()), firstItem.data.background.y + ((30+(8*0))*PPI()))
				
			firstItem.background.setSize(firstItem.data.background.width - (2.5*PPI()),firstItem.data.background.height)
			
			if(typeUI == "EXPAND"){
				firstItem.itemtext[0].setPosition(firstItem.data.background.x + ((34.35+add)*PPI()) +(((11.3*PPI())/2)-(firstItem.itemtext[0].width/2)) , firstItem.data.background.y + ((32.5+(8*0))*PPI()))			
			}else{
				firstItem.itemtext[0].setPosition(firstItem.data.background.x + ((34.35+add)*PPI()) +(((17*PPI())/2)-(firstItem.itemtext[0].width/2)) , firstItem.data.background.y + ((32.5+(8*0))*PPI()))
			}
			firstItem.item.setPosition(firstItem.data.item.x + ((30+add)*PPI()), firstItem.data.item.y + ((30+(8*0))*PPI()))
			firstItem.itemframe.setPosition(firstItem.data.itemframe.x + ((30+add)*PPI()), firstItem.data.itemframe.y + ((30+(8*0))*PPI()))	

			if(additionalItem.item != null){
				additionalItem.item.setPosition(firstItem.data.item.x + ((45.8+add)*PPI()), firstItem.data.item.y + ((30+(8*0))*PPI()))
				additionalItem.item.visible = true;
			}
			
			if(additionalItem.itemframe != null){
				additionalItem.itemframe.setPosition(firstItem.data.item.x + ((45.8+add)*PPI()), firstItem.data.item.y + ((30+(8*0))*PPI()))
				additionalItem.itemframe.visible = true;
			}			

			cancelBtn.toggle(true);
		}	
	}
	
	function clear(){
		begin = 0;
		pressedStripe = false;
		isOpenInput = false;
		currInput = -1;
		modeInput = "";
		currData = null;
		globalPanelData = {};
		globalPanelIdList = {};
		firstItem = null;
		removeAdditionalItem();
	}
	
	function updateValueItem(){
		local valueItem = 0;
		if(globalPanel.typeUI == "TRADE" || globalPanel.typeUI == "CRAFTING_ITEM"){
			if((actionPanel.getInput()) != "" && (actionPanel.getInput()).tointeger() > 0){
				if(actionPanel.getData() != null){
					local currd = actionPanel.getData();
					
					local data = AI.Interact.Get(currd.npcIdent);
				
					foreach(npcId, npcData in data.dlgbasic){
						if("type" in data.dlgbasic[npcId]){
							if(data.dlgbasic[npcId].type == "TRADE"){
								if(currd.dataId in npcData.Dialog){
									if(actionPanel.getMode() == "TRADE_BUY"){
										valueItem = npcData.Dialog[currd.dataId].price * (actionPanel.getInput()).tointeger();
									}else if(actionPanel.getMode() == "TRADE_SELL"){
										valueItem = npcData.Dialog[currd.dataId].pricesell * (actionPanel.getInput()).tointeger();
									}
								}
							}else if(data.dlgbasic[npcId].type == "CRAFTING"){
								if(currd.dataId in npcData.Dialog){
									if(actionPanel.getMode() == "CRAFT_ITEM"){
										valueItem = npcData.Dialog[currd.dataId].amount * (actionPanel.getInput()).tointeger();
									}
								}
							}
						}
					}		
				}
			}
		}else if(globalPanel.typeUI == "STORAGE" || globalPanel.typeUI == "AUCTION"){
			valueItem = "null";
		}
		
		actionPanel.setFirstButtonName(""+valueItem);
	}
	
	function dataLength(){
		if(globalPanel.typeUI == "STORAGE" || globalPanel.typeUI == "AUCTION"){
			local count = 0;
			foreach(id, label in globalPanelData){
				local it = Item.Get(label.data.itemEvent.itemInstance)
				if(it != null && !(AuctionDialog.AddMode())){
					local sd = (globalPanel.typeUI == "STORAGE") ? StorageDialog.getSelectedHeader() : AuctionDialog.getSelectedHeader()
					if(sd == 6){
						if(label.data.itemEvent.owner == getPlayerName(heroId) && label.data.itemEvent.hide == 0)
							count++
					}else if(sd == 7){
						if(label.data.itemEvent.bidder == getPlayerName(heroId) || label.data.itemEvent.selled < 2)
							count++					
					}else{
						local head = Config.getBookmarks(sd,("type" in it) ? it.type : "MATERIAL")
						if(head != null || sd == 1){
							count++;
						}
					}
				}
			}
			
			return count;
		}
		return globalPanelData.len();
	}
	
	
	
	function scrollGlobalList(value){
		local wallLimit = 4;
		local rowLabelLimit = 1;
		if(typeUI != ""){
			value = value*rowLabelLimit
			
			if(typeUI == "CRAFTING_ITEM" || typeUI == "EXPAND")
				wallLimit = 3
				
			if(typeUI == "AUCTION")
				wallLimit = 4;
				
			if(typeUI == "STORAGE"){
				wallLimit = 29;
				rowLabelLimit = 5;
			}
			
			if(begin == value)
				return;

			local len = (globalPanel.dataLength())-wallLimit;

			if (len < 0){ 
				begin = 0;
				updateGlobal();
				return;
			}

			if(value < 0){
				begin = 0;
				return;
			}
			
			if(len - value <= -rowLabelLimit){
				begin = begin;
				return;
			}else{
				begin = value;
			}
			
			
			len = (globalPanel.dataLength())-wallLimit;
			if(len - begin <= -rowLabelLimit){
				begin = begin - rowLabelLimit;
				return;
			}	
			
			updateGlobal();	
		}
	}
	
	function updateBeginGlobal(){
		local count = 1;
		
		if(typeUI == "TRADE" || typeUI == "LEARN" || typeUI == "CRAFTING" || typeUI == "CRAFTING_ITEM" || typeUI == "EXPAND" || typeUI == "TELEPORT" || typeUI == "EXPAND"){
			count = 1;
		}else if(typeUI == "STORAGE"){
			count = 5;
		}
	
		local rpos = main[5].getSliderPosition();
		local size = main[5].getSize();
		local pos = main[5].getPosition(); 
		
		local pt = null;
		try {
			pt = ceil(((rpos[1]-pos[1])-3*PPI())/(size[1]/(globalPanel.dataLength()/count)));
		}catch (err) {}	
		if(pt != null){
			scrollGlobalList(pt);
		}
	}
	
	function optionValueToPosition(val){
		local rpos = globalPanel.main[5].getSliderPosition();
		local pos = globalPanel.main[5].getPosition(); 
		local size = globalPanel.main[5].getSize();
		local pt = (size[1]-(3*PPI())) * val / globalPanel.dataLength()

		globalPanel.main[5].setSliderPosition(rpos[0],pos[1] + pt);
	}	
	
	function onMouseWheel(value){
		if(value == 1)
			value = 0.5;
			
		if(value == -1)
			value = -0.5;
		
		if(globalPanel.isOpen){
			local txtBGpos = globalPanel.main[0].getPosition();
			local txtBGsize = globalPanel.main[0].getSize();
			local cursor = getCursorPosition();
			if (cursor.x >= txtBGpos.x && cursor.x <= txtBGpos.x + txtBGsize.width && cursor.y >= txtBGpos.y && cursor.y <= txtBGpos.y + txtBGsize.height){
			
				local rpos = globalPanel.main[5].getSliderPosition();
				local size = globalPanel.main[5].getSize();
				local pos = globalPanel.main[5].getPosition();
				local posY = rpos[1] -= (value * PPI());
				if(posY >= pos[1] + 0.2*PPI() && posY <= pos[1]+size[1] - 3.2*PPI()){
					globalPanel.main[5].setSliderPosition(rpos[0],posY);
					globalPanel.updateBeginGlobal();

				}
				
			}
		}	
	}	

	function hideInfoPopup(hide = false){
		if(globalPanel.popupTimer != null){
			killTimer(globalPanel.popupTimer)
			globalPanel.popupTimer = null;
		}
		if(hide == false){
		globalPanel.popupTimer = setTimer(function(){
			inventory.hideDescription()
		}, 2000, 1);	
		}
	}

	function onRender(){
		if(globalPanel != null){
			if(globalPanel.isOpen){
					if(inventory.iconPressed)
						return;			
			
				local cursor = getCursorPosition();
				
				if(globalPanel.typeUI == "AUCTION"){
					if(globalPanel.auction[3].isClick(cursor.x,cursor.y)){
						if(globalPanel.auction[3].getTexture() != "LONG_BUTTON_ON.TGA"){
							globalPanel.auction[3].setTexture("LONG_BUTTON_ON.TGA");
							Sounds.Play("CHANGE_TIK");
						}					
					}else{
						globalPanel.auction[3].setTexture("LONG_BUTTON_OFF.TGA");
					}
				}
				
				if(globalPanel.typeUI == "CRAFTING_ITEM" || globalPanel.typeUI == "EXPAND"){
					if(globalPanel.cancelBtn.isClick(cursor.x,cursor.y)){
						if(globalPanel.cancelBtn.getTexture() != "MINI_ARROW_LEFT2.TGA"){
							globalPanel.cancelBtn.setTexture("MINI_ARROW_LEFT2.TGA");
							Sounds.Play("CHANGE_TIK");
						}
						if(!actionPanel.isOpen)
							inventory.updateDescription();
					}else{
						globalPanel.cancelBtn.setTexture("MINI_ARROW_LEFT2_T.TGA"); 
					}
					if(globalPanel.firstItem != null){		
							if(globalPanel.additionalItem.item != null){
								if(!globalPanel.isLabelClick(globalPanel.additionalItem.itemframe,cursor.x,cursor.y)){
									if(globalPanel.additionalItem.itemframe.file == "INVENTORY_FRAME_LITTLE.TGA")
										globalPanel.additionalItem.itemframe.file = "INVENTORY_FRAME.TGA";										
								}else{
									if(globalPanel.additionalItem.itemframe.file != "INVENTORY_FRAME_LITTLE.TGA"){
										globalPanel.additionalItem.itemframe.file = "INVENTORY_FRAME_LITTLE.TGA";
										
										if(globalPanel.popupTimer != null){
											killTimer(globalPanel.popupTimer)
											globalPanel.popupTimer = null
											inventory.hideDescription()
										}
										
											local ItemList = inventory.Import({table = "ItemList"});
											local ItemsId = inventory.Import({table = "ItemsId"});			
											
											local _cry = ("parameters" in ItemList[ItemsId[globalPanel.additionalItem.Event.dataId]] && "crystals" in ItemList[ItemsId[globalPanel.additionalItem.Event.dataId]].parameters) ? ItemList[ItemsId[globalPanel.additionalItem.Event.dataId]].parameters.crystals : {}
											local _own = ("parameters" in ItemList[ItemsId[globalPanel.additionalItem.Event.dataId]] && "owner" in ItemList[ItemsId[globalPanel.additionalItem.Event.dataId]].parameters) ? ItemList[ItemsId[globalPanel.additionalItem.Event.dataId]].parameters.owner : "";
											local _att = ("parameters" in ItemList[ItemsId[globalPanel.additionalItem.Event.dataId]] && "attainability" in ItemList[ItemsId[globalPanel.additionalItem.Event.dataId]].parameters) ? ItemList[ItemsId[globalPanel.additionalItem.Event.dataId]].parameters.attainability : null;
											inventory.showDescription(globalPanel.additionalItem,Daedalus.index(globalPanel.additionalItem.Event.npcIdent),_own,_cry,true,_att);	
									}
									
									if(!actionPanel.isOpen){
										inventory.updateDescription();		
										return;
									}
								}
								
							}
					
						if(globalPanel.isLabelClick(globalPanel.firstItem.background,cursor.x,cursor.y)){						
						
							if(!globalPanel.isLabelClick(globalPanel.firstItem.itemframe,cursor.x,cursor.y)){
								if(globalPanel.firstItem.background.file != "SKILL_BAR.TGA"){
									globalPanel.firstItem.background.file = "SKILL_BAR.TGA";	
									if(globalPanel.isFirstItemClick == true)
										globalPanel.isFirstItemClick = false;
								}
									
								if(globalPanel.firstItem.itemframe.file == "INVENTORY_FRAME_LITTLE.TGA")
									globalPanel.firstItem.itemframe.file = "INVENTORY_FRAME.TGA";
								
								if(globalPanel.isFirstItemClick == false){
										local message = (globalPanel.typeUI == "CRAFTING_ITEM") ? "LPM/PPM - Aby wytworzyæ ten przedmiot" : "LPM - Aby ulepszyæ ten przedmiot;"
										
										
										local tes = (globalPanel.firstItem.data.item.objectType == "render") ? globalPanel.firstItem.item.instance : globalPanel.firstItem.item.file;
										if(tes != ""){
											inventory.showDescriptionOther(globalPanel.firstItem,[
												{text = message, color = [226, 201, 180]},
											],"isLabelBgClick")
											globalPanel.hideInfoPopup();
											globalPanel.isFirstItemClick = true	
										}
								}								
							}else{
								if(globalPanel.firstItem.background.file == "SKILL_BAR.TGA"){
									globalPanel.firstItem.background.file = "LIL_BAR.TGA";
									globalPanel.hideInfoPopup(true);
									inventory.hideDescription();
								}

								if(globalPanel.firstItem.itemframe.file != "INVENTORY_FRAME_LITTLE.TGA"){
									
								
									globalPanel.firstItem.itemframe.file = "INVENTORY_FRAME_LITTLE.TGA";
									if(globalPanel.typeUI == "CRAFTING_ITEM"){
										local data = AI.Interact.Get(globalPanel.firstItem.data.itemEvent.npcIdent);
										local ty = AI.Interact.GetDialogId(globalPanel.firstItem.data.itemEvent.npcIdent,"CRAFTING");
														
										inventory.showDescription(globalPanel.firstItem,Daedalus.index(data.dlgbasic[ty].Dialog[globalPanel.firstItem.data.itemEvent.dataId].instance),"","",true);
									}else if(globalPanel.additionalItem.item != null){
										local ItemList = inventory.Import({table = "ItemList"});
										local ItemsId = inventory.Import({table = "ItemsId"});		
										
					
										local _cry = (globalPanel.firstItem.data.itemEvent.dataId in ItemsId && "parameters" in ItemList[ItemsId[globalPanel.firstItem.data.itemEvent.dataId]] && "crystals" in ItemList[ItemsId[globalPanel.firstItem.data.itemEvent.dataId]].parameters) ? ItemList[ItemsId[globalPanel.firstItem.data.itemEvent.dataId]].parameters.crystals : {}
										local _own = (globalPanel.firstItem.data.itemEvent.dataId in ItemsId && "parameters" in ItemList[ItemsId[globalPanel.firstItem.data.itemEvent.dataId]] && "owner" in ItemList[ItemsId[globalPanel.firstItem.data.itemEvent.dataId]].parameters) ? ItemList[ItemsId[globalPanel.firstItem.data.itemEvent.dataId]].parameters.owner : "";
										local _att = (globalPanel.firstItem.data.itemEvent.dataId in ItemsId && "parameters" in ItemList[ItemsId[globalPanel.firstItem.data.itemEvent.dataId]] && "attainability" in ItemList[ItemsId[globalPanel.firstItem.data.itemEvent.dataId]].parameters) ? ItemList[ItemsId[globalPanel.firstItem.data.itemEvent.dataId]].parameters.attainability : null;
										
										
										inventory.showDescription(globalPanel.firstItem,ItemList[ItemsId[globalPanel.firstItem.data.itemEvent.dataId]].instance,_own,_cry,true,_att);
									}
								}
								if(!actionPanel.isOpen)
									inventory.updateDescription();
								//return;
							}
						}else{
							if(globalPanel.firstItem.background.file == "SKILL_BAR.TGA")
								globalPanel.firstItem.background.file = "LIL_BAR.TGA";

							if(globalPanel.firstItem.itemframe.file == "INVENTORY_FRAME_LITTLE.TGA")
								globalPanel.firstItem.itemframe.file = "INVENTORY_FRAME.TGA";					
						}	
					}
				}
				
				if(globalPanel.typeUI == "STORAGE"){
					for(local i = 0; i < globalPanel.storage.len() - 3; i++){
						local textura = globalPanel.storage[i].getTexture();
						if(globalPanel.storage[i].isClick(cursor.x,cursor.y)){
							if(textura.find("-T") != null)
								globalPanel.storage[i].setTexture(textura.slice(0, textura.len() - 6)+".TGA");
						}else{
							if(textura.find("-T") == null){
								globalPanel.storage[i].setTexture(textura.slice(0, textura.len() - 4)+"-T.TGA");
							}
						}
					}
				}
				
				foreach(id, label in globalPanelData){
					if(globalPanel.isLabelClick(globalPanel.getLabelData(id).itemframe,cursor.x,cursor.y)){					
						local data = AI.Interact.Get(label.data.itemEvent.npcIdent);
						local ty = AI.Interact.GetDialogId(label.data.itemEvent.npcIdent,globalPanel.typeUI);
					
						if(globalPanel.typeUI == "TRADE" || globalPanel.typeUI == "CRAFTING"){
							if(ty != null){	
								if(!actionPanel.isOpen){
									inventory.showDescription(globalPanel.getLabelData(id),Daedalus.index(data.dlgbasic[ty].Dialog[globalPanel.getLabelData(id).data.itemEvent.dataId].instance),"","",true);
									inventory.updateDescription();
								}
							}
						}else if(globalPanel.typeUI == "LEARN"){
							if(ty != null){
								local dat = data.dlgbasic[ty].Dialog[label.data.itemEvent.dataId]
								//Pokaz statystyk
								if(!actionPanel.isOpen){
									inventory.showDescriptionOther(globalPanel.getLabelData(id),[
										{text = "Wymagane punkty nauki: "+dat.learnSuccess.learnpointCost, color = [226, 201, 180]},
										{text = "Ile otrzymasz po nauce: "+dat.learnSuccess.learnedValue, color = [226, 201, 180]},
										{text = "Koszt nauki: "+dat.learnSuccess.learnPrice, color = [226, 201, 180]},
									])
									inventory.updateDescription();
								}
							}
						}else if(globalPanel.typeUI == "CRAFTING_ITEM"){
							ty = AI.Interact.GetDialogId(label.data.itemEvent.npcIdent, "CRAFTING");
							if(ty != null){
								if(!actionPanel.isOpen){
									inventory.showDescription(globalPanel.getLabelData(id),Daedalus.index(data.dlgbasic[ty].Dialog[label.data.itemEvent.dataIdCI].requiredItems[label.data.itemEvent.dataId].instance),"","",true);
									inventory.updateDescription();
								}
							}
						}else if(globalPanel.typeUI == "STORAGE"){
							for(local i = 0; i < globalPanel.storage.len() - 3; i++){
								local textura = globalPanel.storage[i].getTexture();
								if(globalPanel.storage[i].isClick(cursor.x,cursor.y)){
									if(textura.find("-T") != null)
										globalPanel.storage[i].setTexture(textura.slice(0, textura.len() - 6)+".TGA");
								}else{
									if(textura.find("-T") == null){
										globalPanel.storage[i].setTexture(textura.slice(0, textura.len() - 4)+"-T.TGA");
									}
								}
							}
											
							//print("Test");
							//if(ty != null){		
								local _cry = ("crystals" in label.data.itemEvent.dataTable) ? label.data.itemEvent.dataTable.crystals : {};
								local _owner = ("owner" in label.data.itemEvent.dataTable) ? label.data.itemEvent.dataTable.owner : "";
								local _att = ("attainability" in label.data.itemEvent.dataTable) ? label.data.itemEvent.dataTable.attainability : null;
								if(!actionPanel.isOpen){
									inventory.showDescription(globalPanel.getLabelData(id),Daedalus.index(label.data.itemEvent.itemInstance),_owner,_cry,true,_att);
									inventory.updateDescription();
								}
							//}
						}else if(globalPanel.typeUI == "EXPAND"){//Opis itemków do ulepszenia
								if(!actionPanel.isOpen){
									inventory.showDescription(globalPanel.getLabelData(id),label.data.itemEvent.dataId,"","",true);
									inventory.updateDescription();	
								}
						}else if(globalPanel.typeUI == "TELEPORT"){
							if(ty != null){
								local dat = data.dlgbasic[ty].Dialog[label.data.itemEvent.dataId]						
								local tpDesc = [{text = "LPM/PPM - Teleportuj do wybranej lokacji", color = [80, 201, 0]}];
							
								if("requiredTeam" in dat && "min" in dat.requiredTeam && "max" in dat.requiredTeam)
									tpDesc.append({text = "Wymagana dru¿yna min: "+dat.requiredTeam.min+" max: "+dat.requiredTeam.max+" cz³onków", color = [226, 201, 180]});
						
								if("requiredTimeDate" in dat && "from" in dat.requiredTimeDate && "to" in dat.requiredTimeDate)
									tpDesc.append({text = "Dostêp pomiêdzy: "+dat.requiredTimeDate.from+" / "+dat.requiredTimeDate.to, color = [226, 201, 180]});
									
								if(!actionPanel.isOpen){
									inventory.showDescriptionOther(globalPanel.getLabelData(id),tpDesc)
									inventory.updateDescription();
								}
							}
						}else if(globalPanel.typeUI == "AUCTION"){
								local _cry = ("crystals" in label.data.itemEvent.dataTable) ? label.data.itemEvent.dataTable.crystals : {};
								local _owner = ("owner" in label.data.itemEvent.dataTable) ? label.data.itemEvent.dataTable.owner : "";
								local _att = ("attainability" in label.data.itemEvent.dataTable) ? label.data.itemEvent.dataTable.attainability : null;
								if(!actionPanel.isOpen){
									inventory.showDescription(globalPanel.getLabelData(id),Daedalus.index(label.data.itemEvent.itemInstance),_owner,_cry,true,_att);
									inventory.updateDescription();
								}					
						}
						local txtitemframe = (globalPanel.typeUI != "STORAGE") ? "INVENTORY_FRAME_LITTLE.TGA" : "FRAME_GREEN_EMPTY.TGA";
						
						if(globalPanel.getLabelData(id).itemframe.file != txtitemframe)
							globalPanel.getLabelData(id).itemframe.file = txtitemframe;								
					}else{
						label.itemframe.file = (globalPanel.typeUI != "STORAGE") ? "INVENTORY_FRAME.TGA" : "INV_BACKGROUND_SLOT.TGA";
					}
		
					if(globalPanel.isLabelClick(globalPanel.getLabelData(id).background,cursor.x,cursor.y)){
						if(!globalPanel.isLabelClick(globalPanel.getLabelData(id).itemframe,cursor.x,cursor.y)){
							if(label.background.file != "INVENTORY_BUTTON.TGA"){
								label.background.file = "INVENTORY_BUTTON.TGA";
								
								if(globalPanel.typeUI == "TRADE"){
									inventory.showDescriptionOther(globalPanel.getLabelData(id),[
										{text = "LPM - Kup", color = [226, 201, 180]},
										{text = "PPM - Sprzedaj", color = [226, 201, 180]},
									],"isLabelBgClick")
								}else if(globalPanel.typeUI == "LEARN"){
									inventory.showDescriptionOther(globalPanel.getLabelData(id),[
										{text = "LPM/PPM - Naucz", color = [226, 201, 180]},
									],"isLabelBgClick")
								}else if(globalPanel.typeUI == "CRAFTING"){
									inventory.showDescriptionOther(globalPanel.getLabelData(id),[
										{text = "LPM/PPM - Przejœcie do craftingu przedmiotu", color = [226, 201, 180]},
									],"isLabelBgClick")
								}else if(globalPanel.typeUI == "CRAFTING_ITEM"){
									inventory.showDescriptionOther(globalPanel.getLabelData(id),[
										{text = "LPM/PPM - Wymagany przedmiot do wytworzenia", color = [226, 201, 180]},
									],"isLabelBgClick")
								}else if(globalPanel.typeUI == "AUCTION"){
									local tpDesc = [{text = "LPM/PPM - Aby otworzyæ dostepne opcje", color = [80, 201, 0]}];
									inventory.showDescriptionOther(globalPanel.getLabelData(id),tpDesc)					
								}			
								globalPanel.hideInfoPopup();
							}
							if(!actionPanel.isOpen)
								inventory.updateDescription();
						}else{
							if(label.background.file == "INVENTORY_BUTTON.TGA")
								label.background.file = "INVENTORY_BUTTON2.TGA";
						}
					}else{
						label.background.file = "INVENTORY_BUTTON2.TGA";
					}		
				}
				
					
				if(globalPanel.main[2].isClick(cursor.x,cursor.y)){
					if(globalPanel.main[2].getTexture() != "MINI_EXIT.TGA"){
						globalPanel.main[2].setTexture("MINI_EXIT.TGA");
						Sounds.Play("CHANGE_TIK");
					}
				}else{
					globalPanel.main[2].setTexture("MINI_EXIT_T.TGA"); 
				}
				if(globalPanel.main[3].isClick(cursor.x,cursor.y)){
					if(globalPanel.main[3].getTexture() != "MINI_ARROW_TOP2.TGA"){
						globalPanel.main[3].setTexture("MINI_ARROW_TOP2.TGA");
						Sounds.Play("CHANGE_TIK");
					}
				}else{
					globalPanel.main[3].setTexture("MINI_ARROW_TOP2_T.TGA");
				}
				if(globalPanel.main[4].isClick(cursor.x,cursor.y)){
					if(globalPanel.main[4].getTexture() != "MINI_ARROW_BOT2.TGA"){
						globalPanel.main[4].setTexture("MINI_ARROW_BOT2.TGA");
						Sounds.Play("CHANGE_TIK");
					}
				}else{
					globalPanel.main[4].setTexture("MINI_ARROW_BOT2_T.TGA");
				}
				
				if(isMouseBtnPressed(MOUSE_BUTTONLEFT)){
					local size = globalPanel.main[5].getSize();
					local pos = globalPanel.main[5].getPosition();
					if (cursor.x >= pos[0] && cursor.x <= pos[0]+size[0] && cursor.y >= pos[1] + 1.10*PPI() && cursor.y <= pos[1]+size[1] - 2.4*PPI()){
						globalPanel.pressedStripe = true;
						local rpos = globalPanel.main[5].getSliderPosition();
						globalPanel.main[5].setSliderPosition(rpos[0],cursor.y - 0.90*PPI());
					}
					if(globalPanel.pressedStripe != false){
						if (cursor.y >= pos[1] + 1.10*PPI() && cursor.y <= pos[1]+size[1] - 2.4*PPI()){
							if(globalPanel.dataLength() != 0){
								local rpos = globalPanel.main[5].getSliderPosition();
								globalPanel.main[5].setSliderPosition(rpos[0],cursor.y - 0.90*PPI());
								globalPanel.updateBeginGlobal();
							}
						}
					}
				}else{
					globalPanel.pressedStripe = false;
				}
				
				if(globalPanel.isOpenInput){
					if(globalPanel.input[2].isClick(cursor.x,cursor.y)){
						if(globalPanel.input[2].getTexture() != "MINI_EXIT.TGA"){
							globalPanel.input[2].setTexture("MINI_EXIT.TGA");
							Sounds.Play("CHANGE_TIK");
						}
					}else{
						globalPanel.input[2].setTexture("MINI_EXIT_T.TGA");
					}

					if(globalPanel.input[3].isClick(cursor.x,cursor.y)){
						if(globalPanel.input[3].getTexture() != "LONG_BUTTON_ON.TGA"){
							globalPanel.input[3].setTexture("LONG_BUTTON_ON.TGA");
							Sounds.Play("CHANGE_TIK");
						}
					}else{
						globalPanel.input[3].setTexture("LONG_BUTTON_OFF.TGA");
					}						
				}
				
				if(globalPanel.typeUI == "LEARN" || globalPanel.typeUI == "TELEPORT"){
					if(inventory.checkHideDesc() == false)
						inventory.hideDescription();
				}
			}
		}
	}

	function isLabelClick(label,x,y){
		if("getSize" in label){
			local size = label.getSize();
			local pos = label.getPosition();
			if(x > pos.x && x < pos.x + size.width && y > pos.y && y < pos.y + size.height){
			  if(label.visible)
				return true;
			}
		}
		return false;	
	}
	
	function onDropElement(cursor,element, count){
		if(globalPanel != null){
			if(globalPanel.isOpen){
				local txtBGpos = globalPanel.main[0].getPosition();
				local txtBGsize = globalPanel.main[0].getSize();
				if (cursor.x >= txtBGpos.x && cursor.x <= txtBGpos.x + txtBGsize.width && cursor.y >= txtBGpos.y && cursor.y <= txtBGpos.y + txtBGsize.height){
					if(globalPanel.typeUI == "STORAGE"){
						//Tu cza poprawiæ
						local source = dialogPanel.additionalData;
						if(source != null){
							local cur = {
								npcIdent = source,
								dataId = element,
							}
							local mod = "STORE_SET";								
							makeCooldown(mod,cur.npcIdent, cur.dataId); // Tworzenie cooldownu jeœli niema
							if(time() >= cooldown_GlobalPanel[mod][cur.npcIdent][cur.dataId]){
								cooldown_GlobalPanel[mod][cur.npcIdent][cur.dataId] = time() + 2;

								if(count == "")
									count = "1";
									
								if(typeof(count) != "integer")
									count = count.tointeger();
								
								globalPanel.sendExecute(cur.npcIdent, cur.dataId, types_GlobalPanel[mod], count)
							}							
						}
					}else if(globalPanel.typeUI == "EXPAND"){
						local source = dialogPanel.additionalData;
						if(source != null){
							ExpandDialog.showExpand(source,element);
						}
					}else if(globalPanel.typeUI == "TRADE"){
						local source = dialogPanel.additionalData;
						if(source != null){
							local cur = {
								npcIdent = source,
								dataId = element,
							}
							local mod = "SELL_APART";								
							makeCooldown(mod,cur.npcIdent, cur.dataId); // Tworzenie cooldownu jeœli niema
							if(time() >= cooldown_GlobalPanel[mod][cur.npcIdent][cur.dataId]){
								cooldown_GlobalPanel[mod][cur.npcIdent][cur.dataId] = time() + 2;

								if(count == "")
									count = "1";
									
								if(typeof(count) != "integer")
									count = count.tointeger();
								
								globalPanel.sendExecute(cur.npcIdent, cur.dataId, types_GlobalPanel[mod], count)
							}else{
								talk_DialogPanel.show({Tittle = dialogPanel.actualName, Text = "Za szybko, spróbuj ponownie póŸniej!", Action = "ERROR", Color = [255,0,0]});
								return;						
							}
						}
					}else if(globalPanel.typeUI == "AUCTION"){
						if(count == "")
							count = "1";
							
						if(typeof(count) != "integer")
							count = count.tointeger();					
					
						AuctionDialog.AddAuction(element,count)
					}
				}
			}
		}
	}

	function onMouseDown(mouseBtn){
		if(globalPanel != null){
			if(globalPanel.isOpen){
				local cursor = getCursorPosition();
				if(mouseBtn == MOUSE_BUTTONLEFT){
					if(inventory.iconPressed)
						return;
				
					for(local i = 0; i < globalPanel.main.len(); i++){
						if("type" in globalPanel.main[i]){
							if(globalPanel.main[i].type == "myButton"){
								if(globalPanel.main[i].isClick(cursor.x,cursor.y)){
									if(globalPanel.main[i] == globalPanel.main[2]){// exit
										globalPanel.start(false);
										dialogPanel.hide(false);	
									}else if(globalPanel.main[i] == globalPanel.main[3]){// up
										globalPanel.onMouseWheel(0.5)
									}else if(globalPanel.main[i] == globalPanel.main[4]){// down
										globalPanel.onMouseWheel(-0.5)
									}
								}
							}
						}
					}
				}	
				
				if(globalPanel.typeUI == "CRAFTING_ITEM"){
					if(globalPanel.firstItem != null){
						if(globalPanel.cancelBtn.isClick(cursor.x,cursor.y)){
							CraftingDialog.reloadCrafting(globalPanel.firstItem.data.itemEvent.npcIdent)
							return;
						}
					
						if(globalPanel.isLabelClick(globalPanel.firstItem.background,cursor.x,cursor.y)){
							if(actionPanel.isOpen == false || inventory.isClickAction(cursor.x,cursor.y) ==  false){
								actionPanel.start(true,"CRAFTING",cursor,globalPanel.firstItem.data.itemEvent);
								
							}				
						}
					}
				}
				
				if(globalPanel.typeUI == "EXPAND"){
					if(globalPanel.firstItem != null){
						if(globalPanel.cancelBtn.isClick(cursor.x,cursor.y)){
							globalPanel.start(false);
							dialogPanel.hide(false);
							return;
						}
						if(globalPanel.additionalItem.Event != null){
							if(globalPanel.isLabelClick(globalPanel.firstItem.background,cursor.x,cursor.y)){	
								if(actionPanel.isOpen == false || inventory.isClickAction(cursor.x,cursor.y) ==  false){
									actionPanel.start(true,"PANEL_ACCEPT",cursor,globalPanel.firstItem.data.itemEvent);
									
								}
							}
						}
					}
				}
				
				if(globalPanel.typeUI == "AUCTION"){
					if(AuctionDialog.AddMode()){
						for(local i = 0; i < 3; i++){
							if(globalPanel.add[i].isClick(cursor.x,cursor.y)){
								if(i == 1 && (globalPanel.add[3].getTexture() != "MINI_EXIT.TGA")){
									globalPanel.add[i].setActive(false);
									globalPanel.currInput = -1;
									continue;
								}
							
								if(globalPanel.currInput != -1 && globalPanel.currInput != i)
									globalPanel.add[globalPanel.currInput].setActive(false);
							
								globalPanel.add[i].setActive(true);
								globalPanel.currInput = i;				
							}else{
								if(globalPanel.currInput == i){
									globalPanel.add[i].setActive(false);
									globalPanel.currInput = -1;							
								}
							}	
						}
						
						for(local i = 3; i < 5; i++){
							if(globalPanel.add[i].isClick(cursor.x,cursor.y)){
								if(globalPanel.add[i].getTexture() != "MINI_EMPTY_T.TGA"){
									globalPanel.add[i].setTexture("MINI_EMPTY_T.TGA");
									if(i == 3){
										globalPanel.add[1].realtext = "";
										globalPanel.add[1].updText();
									}
								}else{
									globalPanel.add[i].setTexture("MINI_EXIT.TGA");
								}
							}
						}

						if(globalPanel.add[5].isClick(cursor.x,cursor.y)){ // Dodaj
							if(AuctionDialog.AddModeItemId() != -1){
								local minPrice = (globalPanel.add[0].realtext != "") ? (globalPanel.add[0].realtext).tointeger() : 0;
								local buynowPrice = (globalPanel.add[1].realtext != "") ? (globalPanel.add[1].realtext).tointeger() : 0;
								local minBidPrice = (globalPanel.add[2].realtext != "") ? (globalPanel.add[2].realtext).tointeger() : 10;
							
								local packet = Packet(PacketId.GLOBPANEL_AUCTIONDIALOG_CREATEAUCTION);
								packet.writeInt32(AuctionDialog.AddModeItemId().id);
								packet.writeInt32(AuctionDialog.AddModeItemId().amount);
								packet.writeInt32(minPrice);
								packet.writeInt32(buynowPrice);
								packet.writeInt32(minBidPrice);
								packet.writeBool((globalPanel.add[3].getTexture() == "MINI_EXIT.TGA") ? true : false);
								packet.writeBool((globalPanel.add[4].getTexture() == "MINI_EXIT.TGA") ? true : false);
								packet.send(RELIABLE);
							}
						}else if(globalPanel.add[6].isClick(cursor.x,cursor.y)){ // Zakoñcz
							AuctionDialog.ClearAddAuction()
						}
					}else{
						if(globalPanel.auction[3].isClick(cursor.x,cursor.y)){
							local packet = Packet(PacketId.AUCTION_WITHDRAWGOLD);
							packet.send(RELIABLE);
						}
					
						for(local i = 0; i < globalPanel.storage.len(); i++){
							if(globalPanel.storage[i].isClick(cursor.x,cursor.y)){
								AuctionDialog.Select(i);
							}
						}
						if(globalPanel.auction[0].isClick(cursor.x,cursor.y)){
							globalPanel.auction[0].setActive(true);
							globalPanel.currInput = 1;				
						}else{
							if(globalPanel.currInput == 1){
								globalPanel.auction[0].setActive(false);
								globalPanel.currInput = -1;							
							}
						}
					}
				}
				
				if(globalPanel.typeUI == "STORAGE"){
					for(local i = 0; i < globalPanel.storage.len() - 3; i++){
						if(globalPanel.storage[i].isClick(cursor.x,cursor.y)){
							StorageDialog.Select(i);
						}
					}
				}
					
				
				foreach(id, label in globalPanelData){
					if(globalPanel.isLabelClick(label.background,cursor.x,cursor.y)){
						if(globalPanel.typeUI == "TRADE"){//Trade buy and sell
							//if(getTickCount() >= actionPanel.getUseCooldown()){
								if(actionPanel.isOpen == false || inventory.isClickAction(cursor.x,cursor.y) ==  false){
									if(mouseBtn == MOUSE_BUTTONLEFT){
										actionPanel.start(true,"TRADE_BUY",cursor,label.data.itemEvent);
									}else if(mouseBtn == MOUSE_BUTTONRIGHT){
										actionPanel.start(true,"TRADE_SELL",cursor,label.data.itemEvent);
									}
								}
							//}							
						}else if(globalPanel.typeUI == "LEARN"){
							if(actionPanel.isOpen == false || inventory.isClickAction(cursor.x,cursor.y) ==  false){
								actionPanel.start(true,"PANEL_ACCEPT",cursor,label.data.itemEvent);
								
							}
						}else if(globalPanel.typeUI == "CRAFTING"){
							local cur =  label.data.itemEvent;
							CraftingDialog.showRecipe(cur.npcIdent, cur.dataId);
						}else if(globalPanel.typeUI == "TELEPORT"){
							if(actionPanel.isOpen == false || inventory.isClickAction(cursor.x,cursor.y) ==  false){
								actionPanel.start(true,"PANEL_ACCEPT",cursor,label.data.itemEvent);
								
							}
						}else if(globalPanel.typeUI == "AUCTION"){
							if(actionPanel.isOpen == false || inventory.isClickAction(cursor.x,cursor.y) ==  false){
								//if(AuctionDialog.getSelectedHeader() != 6){
										local auctiontype = label.data.itemEvent.auctionType + 1;
										local prepare = (AuctionDialog.getSelectedHeader() == 7 && label.data.itemEvent.selled == 1) ? "AUCTION_GETITEM" : "AUCTION_MODE"+auctiontype
										if(AuctionDialog.getSelectedHeader() == 6){
											prepare = "AUCTION_CLEARITEM";
											
											if(label.data.itemEvent.bidder == "")
												prepare = "AUCTION_CLEARWITHGETITEM";
										}
										
										actionPanel.start(true,prepare,cursor,label.data.itemEvent);
									if(auctiontype != 1){
										actionPanel.main[6].addLetter((label.data.itemEvent.priceNow).tostring());
										actionPanel.main[6].updText();
									}	
								//}
							}						
						}
					}
					if(globalPanel.isLabelClick(label.itemframe,cursor.x,cursor.y)){
						if(globalPanel.typeUI == "STORAGE"){	
							if(actionPanel.isOpen == false || inventory.isClickAction(cursor.x,cursor.y) ==  false){
								//if(getTickCount() >= actionPanel.getUseCooldown())
									actionPanel.start(true,"STORAGE",cursor,{npcIdent = label.data.itemEvent.npcIdent, dataId = label.data.itemEvent.dataId});
									
							}
						}
					}
				}
				inventory.hideDescription()
			}
		}
	}	
	
	function makeCooldown(dialType,npcIdent,dataId){
		if(!(dialType in cooldown_GlobalPanel))
			cooldown_GlobalPanel[dialType] <- {}
	
		if(!(npcIdent in cooldown_GlobalPanel[dialType]))
			cooldown_GlobalPanel[dialType][npcIdent] <- {}
			
		if(!(dataId in  cooldown_GlobalPanel[dialType][npcIdent])){
			cooldown_GlobalPanel[dialType][npcIdent][dataId] <- time();
		}
		
		return true;
	}
	
	function sendExecute(npc,ident,type,amount = 0){
		local packet = Packet(PacketId.GLOBPANEL_EXECUTE);
		packet.writeString(npc.tostring());
		packet.writeInt32(ident);
		packet.writeInt8(type);
		packet.writeInt32(amount);
		packet.send(RELIABLE);
	}
	
	function onDialogClose(){
		globalPanel.start(false);
	}
	
	function findLabel(){
		local counter = 0;
		foreach(id, label in globalPanelData){
			if(globalPanel.typeUI == "AUCTION"){
				local it = Item.Get(label.data.itemEvent.itemInstance)
				if(it != null){
					if(AuctionDialog.AddMode()){
						continue;
					}else if(AuctionDialog.getSelectedHeader() == 6){
						if(label.data.itemEvent.owner != getPlayerName(heroId) || label.data.itemEvent.hide == 1)
							continue;
							
					}else if(AuctionDialog.getSelectedHeader() == 7){
						if(label.data.itemEvent.bidder != getPlayerName(heroId) || label.data.itemEvent.selled >= 2)
							continue;
							
					}else{
						if(AuctionDialog.getSelectedHeader() != 1){
							local head = Config.getBookmarks(AuctionDialog.getSelectedHeader(),("type" in it) ? it.type : "MATERIAL")
							if(head == null){
								continue;
							}
						}
					}
				}else{
					continue;
				}
				
				local texts = globalPanel.auction[0].realtext;
				local name = (Player.Lang == "PL") ? it.name.pl : it.name.eng
				if((name).find(texts) != null){
					globalPanel.optionValueToPosition(counter)
					globalPanel.scrollGlobalList(counter)
					globalPanel.updateBeginGlobal()
					return;
				}
				counter++;
			}
		}	
	}
	
	function onKeyInput(key,character){
		if(globalPanel != null){
			if(globalPanel.isOpen){
				if(globalPanel.typeUI == "AUCTION"){
					if(!(AuctionDialog.AddMode())){
						if(globalPanel.auction[0].isActive()){
						
							if(chatInputIsOpen())
								return;		
							

							if(key == KEY_BACK){
								globalPanel.auction[0].delLetter(1);
							}else{
								if(allowKeys(key) || allowKeysSpecial(character.tochar())){
									globalPanel.auction[0].addLetter(character.tochar());
								}
							}
							
							globalPanel.findLabel()
						}
					}else{
						if(globalPanel.currInput != -1){
							if(globalPanel.add[globalPanel.currInput].isActive()){
								if(allowOnlyNum(key) && allowKeysSpecial(character.tochar())){
									globalPanel.add[globalPanel.currInput].addLetter(character.tochar());
								}
								if(key == KEY_BACK){
									globalPanel.add[globalPanel.currInput].delLetter(1);
								}
								globalPanel.add[globalPanel.currInput].updText();					
							}
						}
					}
				}	
			}
		}
	}	
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.GLOBPANEL_INFO:
				talk_DialogPanel.show({Tittle = dialogPanel.actualName, Text = packet.readString(), Action = "ERROR", Color = [packet.readInt16(),packet.readInt16(),packet.readInt16()]});
			break;
			case PacketId.GLOBALPANEL_SUCCESS:
				local itemEvent = clone globalPanel.firstItem.data.itemEvent
				globalPanel.clear();	
				ExpandDialog.Load(itemEvent.npcIdent,itemEvent.dataId)
				talk_DialogPanel.show({Tittle = dialogPanel.actualName, Text = "Przedmiot zosta³ ulepszony pomyœlnie", Action = "ERROR", Color = [226, 201, 180]});				
				
			break;
			case PacketId.GLOBALPANEL_FAILURE:
				local itemEvent = clone globalPanel.firstItem.data.itemEvent
				globalPanel.clear();	
				ExpandDialog.Load(itemEvent.npcIdent,itemEvent.dataId)
				talk_DialogPanel.show({Tittle = dialogPanel.actualName, Text = "Ulepszenie nie powiod³o siê, przedmiot zosta³ zniszczony", Action = "ERROR", Color = [255, 0, 0]});				
				
			break;		
			case PacketId.GLOBALPANEL_HIDE:
				globalPanel.start(false);
				dialogPanel.start(false);
			break;
		}
	}
}

globalPanel <- GlobalPanel();
addEventHandler("onMouseDown", globalPanel.onMouseDown.bindenv(GlobalPanel));
addEventHandler("onRender", globalPanel.onRender.bindenv(GlobalPanel));
addEventHandler("onPacket", globalPanel.onPacket.bindenv(GlobalPanel));
addEventHandler("onDialogClose", globalPanel.onDialogClose.bindenv(GlobalPanel));
addEventHandler("onMouseWheel", globalPanel.onMouseWheel.bindenv(GlobalPanel));
addEventHandler("onDropElement", globalPanel.onDropElement.bindenv(GlobalPanel));
addEventHandler("onKeyInput", globalPanel.onKeyInput.bindenv(GlobalPanel));