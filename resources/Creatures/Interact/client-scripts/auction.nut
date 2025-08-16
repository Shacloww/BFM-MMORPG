/*

	Developed by Retrok

*/
local SELECTED_HEADER = 1;
local AUCTION_ADDMODE = false;
local AUCTION_ADDMODE_ITEM = -1;

class AuctionDialog {
	function Load(ident,npc){
		SELECTED_HEADER = 0;
		AUCTION_ADDMODE = false;
		AUCTION_ADDMODE_ITEM = -1;
		
		globalPanel.add[3].setTexture("MINI_EMPTY_T.TGA");
		globalPanel.add[4].setTexture("MINI_EMPTY_T.TGA");
	
		dialogPanel.hide(true); // Ukrywanie panelu dialogowego
		globalPanel.updateTypeUI("AUCTION");
		
		globalPanel.start(true);
		globalPanel.updateHeader("Dom aukcyjny");
		globalPanel.updateGlobal();
		
	
		local npc = AI.Interact.Get(ident);
		local dialogName = AI.Interact.GetDialogId(ident,"AUCTION")
		if(npc != null && dialogName != null){
			local data = ("adress" in npc.dlgbasic[dialogName]) ? npc.dlgbasic[dialogName].adress : null;
			if(data != null)
				dialogPanel.additionalData = data
		}	
		
		foreach(data in globalPanel.storage){
			data.setTxtColor(150,150,150);
		}
		
		this.Select(0);
		
		this.fillAuction(ident);
		
		globalPanel.auction[0].setPlaceholder("Wyszukaj...")
	}
	
	function AddAuction(itemId,amount){
		AUCTION_ADDMODE = true;
		//print("ItemID: "+itemId+" amoun: "+amount)
		this.ShowAddContent(true)
		globalPanel.updateGlobal();
		AUCTION_ADDMODE_ITEM = {id = itemId, amount = amount};
		for(local i = 0; i < 3; i++){
			globalPanel.add[i].realtext = "";
			globalPanel.add[i].updText();
		}
		
		local ItemList = inventory.Import({table = "ItemList"});
		local ItemsId = inventory.Import({table = "ItemsId"});			
		local it = Item.Get(getItemInstanceFromIndex(ItemList[ItemsId[itemId]].instance))
		local itname = "";
		if(it != null)
			itname = (Player.Lang == "PL") ? it.name.pl : it.name.eng
		
		globalPanel.add[8].Update(itname);
		globalPanel.add[9].Update("Iloœæ: "+amount);

	}
	
	function AddModeItemId(){
		return AUCTION_ADDMODE_ITEM;
	}
	
	function ClearAddAuction(){
		AUCTION_ADDMODE = false;
		this.ShowAddContent(false)
		globalPanel.updateGlobal();	
	}
	
	function ShowAddContent(value,no = false){
		foreach(obj in globalPanel.add){
			if("type" in obj){
				obj.toggle(value);
			}else{
				obj.visible = value;
			}		
		}
		if(!(no))
			globalPanel.auction[0].toggle(!value)
	}
	
	function AddMode(){
		return AUCTION_ADDMODE;
	}
	
	function getSelectedHeader(){
		return SELECTED_HEADER;
	}	
	
	function Select(header){
		if(AUCTION_ADDMODE)
			return;
	
		if(SELECTED_HEADER == header + 1)
			return;
	
		if(SELECTED_HEADER-1 >= 0)
			globalPanel.storage[SELECTED_HEADER-1].setTxtColor(150,150,150);
		SELECTED_HEADER = header + 1
		globalPanel.storage[SELECTED_HEADER-1].setTxtColor(255,255,255);
		
		
		local bookmarkname = Config.getBookmarkName(SELECTED_HEADER);
		bookmarkname = (Player.Lang == "PL") ? bookmarkname.pl : bookmarkname.eng
	
		globalPanel.auction[1].Update(bookmarkname)
		
		local rpos = globalPanel.main[5].getSliderPosition();
		globalPanel.main[5].setSliderPosition(rpos[0],31.75 * PPI());

		globalPanel.begin = 0;
		
		globalPanel.updateGlobal();	
	}
	
	function fillAuction(ident){
		local packet = Packet(PacketId.GLOBPANEL_AUCTIONDIALOG_LOADITEMS)
		packet.writeString(ident.tostring());
		packet.send(RELIABLE);	
	}

	function addItem(idtable,owner,bidder,item,price,startingprice,pricebuynow,remainingtime,type,hideowner,selled,hide){
		local it = Item.Get(getItemInstanceFromIndex(item.Id));
		if(it != null){
			local name = (Player.Lang == "PL") ? it.name.pl : it.name.eng
			
			
			if(item.Amount <= 0){
				globalPanel.Remove(idtable);
				return;
			}
			
			local data = JSONParser.parse(item.Data);
			
			globalPanel.Add({
				Uid = idtable,
				Name = getItemInstanceFromIndex(item.Id),
				Text = name,
				Cost = "",
				Event = {
					npcIdent = item.Id,
					dataTable = data,
					dataId = idtable,
					itemInstance = getItemInstanceFromIndex(item.Id),
					itemAmount = item.Amount,
					auctionType = type,
					owner = owner,
					bidder = bidder,
					hideOwner = hideowner,
					priceNow = price,
					startingPrice = startingprice,
					priceBuynow = pricebuynow,
					remainingTime = remainingtime,
					selled = selled,
					hide = hide,
				},
				Offset = 1,
			})	
		}	
	}
	
	function refreshItem(aid,value){
		if(globalPanel != null){
			if(globalPanel.isOpen){ 
				if(globalPanel.typeUI == "AUCTION"){
					local item = globalPanel.getUid(aid,true)
					item = globalPanel.getLabelData(item.id)
					if(item != null){
						item.data.itemEvent.priceNow = value;
						item.costtext.text = value.tostring();
						globalPanel.updateGlobal();
					}
				}
			}
		}
	}
	
	function hideMyItem(aid){
		if(globalPanel != null){
			if(globalPanel.isOpen){ 
				if(globalPanel.typeUI == "AUCTION"){
					local item = globalPanel.getUid(aid,true)
					item = globalPanel.getLabelData(item.id)
					if(item != null){
						item.data.itemEvent.hide = 1;
						globalPanel.updateGlobal();
					}
				}
			}
		}
	}
	
	function updateItemSelled(aid,_selled){
		if(globalPanel != null){
			if(globalPanel.isOpen){ 
				if(globalPanel.typeUI == "AUCTION"){
					local item = globalPanel.getUid(aid,true)
					item = globalPanel.getLabelData(item.id)
					if(item != null){
						item.data.itemEvent.selled = _selled;
						globalPanel.updateGlobal();
					}
				}
			}
		}	
	}
	
	function updateItemBidder(aid,_bidder){
		if(globalPanel != null){
			if(globalPanel.isOpen){ 
				if(globalPanel.typeUI == "AUCTION"){
					local item = globalPanel.getUid(aid,true)
					item = globalPanel.getLabelData(item.id)
					if(item != null){
						item.data.itemEvent.bidder = "L: "+_bidder;
						globalPanel.updateGlobal();
					}
				}
			}
		}	
	}
	
	function updateWallet(amount){
		if(globalPanel != null){
			if(globalPanel.isOpen){ 
				if(globalPanel.typeUI == "AUCTION"){
					local textString = "Portfel: "+amount;
					globalPanel.auction[2].Update(textString)
					
					globalPanel.updateGold();
				}
			}
		}
	}
	
	function removeItem(aid){
		if(globalPanel != null){
			if(globalPanel.isOpen){ 
				if(globalPanel.typeUI == "AUCTION"){
					local item = globalPanel.getUid(aid,true)
					item = globalPanel.getLabelData(item.id)
					if(item != null){
						globalPanel.Remove(aid)
						globalPanel.updateGlobal();
					}
				}
			}
		}	
	}
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.GLOBPANEL_AUCTIONDIALOG_ADDITEM:
				local idtable = packet.readInt32();
				local owner = packet.readString();
				local bidder = packet.readString();
				local itemId = packet.readInt32();
				local itemAmount = packet.readInt32();
				local itemData = packet.readString();
				local price = packet.readInt32();
				local startingprice = packet.readInt32();
				local pricebuynow = packet.readInt32();
				local remainingtime = packet.readInt32();
				local type = packet.readUInt8();
				local hideowner = packet.readUInt8();
				local selled = packet.readUInt8();
				local hide = packet.readUInt8();
				this.addItem(idtable,owner,bidder,{Id = itemId, Amount = itemAmount, Data = itemData},price,startingprice,pricebuynow,remainingtime,type,hideowner,selled,hide)
			break;		
			case PacketId.GLOBPANEL_AUCTIONDIALOG_ITEMUPDATE:
				local aid = packet.readInt32();
				local value = packet.readInt32();
				this.refreshItem(aid,value)
			break;
			case PacketId.GLOBPANEL_AUCTIONDIALOG_HIDEMYITEMUPDATE:
				local aid = packet.readInt32();
				this.hideMyItem(aid)
			break;	
			case PacketId.GLOBPANEL_AUCTIONDIALOG_ITEMUPDATESELLED:
				local aid = packet.readInt32();
				local selled = packet.readUInt8();
				this.updateItemSelled(aid,selled)
			break;
			case PacketId.GLOBPANEL_AUCTIONDIALOG_ITEMUPDATEBIDDER:
				local aid = packet.readInt32();
				local bidder = packet.readString();
				this.updateItemBidder(aid,bidder)
			break;
			case PacketId.GLOBPANEL_AUCTIONDIALOG_UPDATEWALLET:
				local walletamount = packet.readInt32();
				this.updateWallet(walletamount);
			break;
			case PacketId.GLOBPANEL_AUCTIONDIALOG_ITEMREMOVE:
				local aid = packet.readInt32();
				this.removeItem(aid);
			break;	
			case PacketId.GLOBPANEL_AUCTIONDIALOG_CREATEAUCTIONACCEPT:
				this.ClearAddAuction()
			break;
		}
	}	
	
	function onTakeItem(data){ // Wyœlij PW
		if(globalPanel != null){
			if(globalPanel.isOpen){ 
				if(globalPanel.typeUI == "AUCTION"){
					if(SELECTED_HEADER != 6 && SELECTED_HEADER != 7){
						local selid = -1;
						foreach(player in PlayerList){
							if(getPlayerName(player.Id) == data.owner)
								selid = player.Id
						}
						if(selid != -1){
							chatPressKeyT();
							chatInputSetText("/pw "+selid);
							Chat.updateInputMessage("/pw "+selid);
						}else{
							this.showInformation(255,0,0,"Sprzedaj¹cy nie jest po³¹czony z serwerem")
						}
					}
					if(SELECTED_HEADER == 6){
						local packet = Packet(PacketId.GLOBPANEL_AUCTIONDIALOG_CLEARANDTAKEITEM)
						packet.writeInt32(data.dataId);
						packet.send(RELIABLE);						
					}
				}
			}
		}
	}
	
	function onEquipItem(data){ // Kup
		if(globalPanel != null){
			if(globalPanel.isOpen){
				if(globalPanel.typeUI == "AUCTION"){
					if(SELECTED_HEADER != 6 && SELECTED_HEADER != 7){
						local packet = Packet(PacketId.GLOBPANEL_AUCTIONDIALOG_BUYNOW)
						packet.writeInt32(data.dataId);
						packet.send(RELIABLE);
					}
					
					if(SELECTED_HEADER == 6){
						local packet = Packet(PacketId.GLOBPANEL_AUCTIONDIALOG_CLEARITEM)
						packet.writeInt32(data.dataId);
						packet.send(RELIABLE);						
					}
					
					if(SELECTED_HEADER == 7){
						local packet = Packet(PacketId.GLOBPANEL_AUCTIONDIALOG_TAKEITEM)
						packet.writeInt32(data.dataId);
						packet.send(RELIABLE);						 
					}
				}
			}
		}
	}

	function showInformation(r,g,b,text){
		talk_DialogPanel.show({Tittle = dialogPanel.actualName, Text = text, Action = "ERROR", Color = [r,g,b]});
	}

	function onUnequipItem(data){ // Licytuj
		if(globalPanel != null){
			if(globalPanel.isOpen){
				if(globalPanel.typeUI == "AUCTION"){
					if(SELECTED_HEADER != 6 && SELECTED_HEADER != 7){
						local count = actionPanel.getInput();
						
						if(count == "")
							count = "0";
							
						if(typeof(count) != "integer")
							count = count.tointeger();				
					
						local packet = Packet(PacketId.GLOBPANEL_AUCTIONDIALOG_OUTBID)
						packet.writeInt32(data.dataId);
						packet.writeInt32(count);
						packet.send(RELIABLE);
					}
				}
			}
		}
	}	
}

addEventHandler("onPacket", AuctionDialog.onPacket.bindenv(AuctionDialog));
addEventHandler("onTakeItem", AuctionDialog.onTakeItem.bindenv(AuctionDialog));
addEventHandler("onEquipItem", AuctionDialog.onEquipItem.bindenv(AuctionDialog));
addEventHandler("onUnequipItem", AuctionDialog.onUnequipItem.bindenv(AuctionDialog));