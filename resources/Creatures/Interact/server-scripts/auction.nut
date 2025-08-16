/*

	Developed by: Retrok

*/
local test = {}

class AuctionDialog {
	function onInit(){
		Loop.Add({
			delay = 60, // minuta
			function_name = "AuctionDialog.CheckSell",
			args = "", //	"\"Siema eniu\""
		});	
	}
	
	function CheckSell(){
		local auctions = MySQL.GetAll("SELECT * FROM auctions WHERE remainingTime <> '' AND "+time()+" >= remainingTime");
		if(auctions){
			foreach(auction in auctions){
				if(auction["type"].tointeger() >= 1){
					if(auction["bidder"].tointeger() != -1){
						local wallet = MySQL.Get("SELECT * FROM characters WHERE id = '"+ auction["owner"] +"'");
						if(wallet){
							MySQL.Set(format("UPDATE auctions  SET selled = '%d' WHERE id = '%d'", 1, auction["id"].tointeger()));
							this.ItemUpdateSelled(auction["id"].tointeger(),1)					
						
							local calcwallet = wallet["auctionWallet"].tointeger() + auction["price"].tointeger() 
							
							MySQL.Set(format("UPDATE characters  SET auctionWallet = '%d' WHERE id = '%d'", calcwallet, auction["owner"].tointeger()));
						}						
					}
				}
			}
		}
	}	
	
	function Load(pid,npc){
		if(playerController.isPlayerConnected(pid)){
			try {
				npc = npc.tointeger();
			}catch (err) {
				npc = npc;
			}		
			
			local data = AI.Interact.Get(npc);
			if(data != null){	
				local dialogName = AI.Interact.GetDialogId(npc,"AUCTION")
				if(dialogName == null){
					return;
				}
				
				local _adress = ("adress" in data.dlgbasic[dialogName]) ? data.dlgbasic[dialogName].adress : null;
				if(_adress != null){
					local auctions = MySQL.GetAll("SELECT * FROM auctions WHERE s_perfix = '" + _adress + "'");
					if(auctions){
						foreach(i, val in auctions){
							local owner = MySQL.Get("SELECT * FROM characters WHERE id = '"+ val["owner"] +"'")["name"];
							local bidder = (val["bidder"].tointeger() != -1) ? MySQL.Get("SELECT * FROM characters WHERE id = '"+ val["bidder"] +"'")["name"] : "";
							local remainingtime = (val["remainingTime"] != "") ? val["remainingTime"].tointeger() : 0;
							local dataitem = (val["dataItem"] == "") ? "{}" : val["dataItem"];
							
						
							this.sendToAuctionPanel(pid,val["id"].tointeger(),owner, bidder,{Id = Daedalus.index(val["instanceItem"]), Amount = val["amountItem"].tointeger(), Data = dataitem},val["price"].tointeger(),val["startingprice"].tointeger(),val["pricebuynow"].tointeger(),remainingtime,val["type"].tointeger(),val["hiddenOwner"].tointeger(),val["selled"].tointeger(),val["hide"].tointeger())
						}
					}
					local wallet = MySQL.Get("SELECT * FROM characters WHERE id = '"+ Player[pid].Uid_character +"'");
					if(wallet){
						this.WalletUpdate(pid,wallet["auctionWallet"].tointeger())
					}
				}
			}
		}
	}
	
	function BuyNow(pid,aid){
		if(playerController.isPlayerConnected(pid)){
			local auction = MySQL.Get("SELECT * FROM auctions WHERE id = '"+ aid +"'");
			if(auction){
				if(Player[pid].Uid_character != auction["owner"].tointeger()){
					if(auction["type"].tointeger() != 1){
						if(Inventory.getPlayerItem(pid,"ITMI_GOLD") >= auction["pricebuynow"].tointeger()){
							local wallet = MySQL.Get("SELECT * FROM characters WHERE id = '"+ auction["owner"] +"'");
							if(wallet){
								MySQL.Set(format("UPDATE auctions  SET bidder = '%d' ,selled = '%d' WHERE id = '%d'", Player[pid].Uid_character,1, aid));
								this.ItemUpdateSelled(aid,1)
								this.ItemUpdateBidder(aid,getPlayerName(pid))
							
								Inventory.removeItem(pid,"ITMI_GOLD",auction["pricebuynow"].tointeger())
							
								local calcwallet = wallet["auctionWallet"].tointeger() + auction["pricebuynow"].tointeger() 
								
								MySQL.Set(format("UPDATE characters  SET auctionWallet = '%d' WHERE id = '%d'", calcwallet, auction["owner"].tointeger()));
							}
						}else{
							GlobalPanel.sendInformation(pid,"Nie posiadasz tyle z³ota!",[255, 0, 0]);
						}
					}
				}else{
					GlobalPanel.sendInformation(pid,"Nie mo¿esz kupowaæ swoich przedmiotów!",[255, 0, 0]);
				}
			}
		}
	}
	
	function OutBid(pid,aid,value){
		if(playerController.isPlayerConnected(pid)){
			local auction = MySQL.Get("SELECT * FROM auctions WHERE id = '"+ aid +"'");
			if(auction){
				local minBidding = value - auction["price"].tointeger();
				if(minBidding >= auction["minBidding"].tointeger()){
					if(value >= auction["startingprice"].tointeger()){
						local remainingtime = (auction["remainingTime"] != "") ? auction["remainingTime"].tointeger() : 0;					
						if(time() < remainingtime){
							if(Player[pid].Uid_character != auction["owner"].tointeger()){
								if(Player[pid].Uid_character != auction["bidder"].tointeger()){
									if(Inventory.getPlayerItem(pid,"ITMI_GOLD") >= value){
										if(auction["bidder"].tointeger() != -1){
											local wallet = MySQL.Get("SELECT * FROM characters WHERE id = '"+ auction["bidder"] +"'");
											if(wallet){
												local calcwallet = wallet["auctionWallet"].tointeger() + auction["price"].tointeger() 
												
												MySQL.Set(format("UPDATE characters  SET auctionWallet = '%d' WHERE id = '%d'", calcwallet, auction["bidder"].tointeger()));
											}
										}
									
										Inventory.removeItem(pid,"ITMI_GOLD",value)
									
										MySQL.Set(format("UPDATE auctions  SET bidder = '%d', price = '%d' WHERE id = '%d'", Player[pid].Uid_character, value, aid));
										GlobalPanel.sendInformation(pid,"Przebi³eœ poprzedni¹ oferte "+auction["price"]+", twoja oferta wynosi: "+value,[0, 255, 0]);
										this.ItemUpdate(aid,value)
										this.ItemUpdateBidder(aid,getPlayerName(pid))
									}else{
										GlobalPanel.sendInformation(pid,"Nie posiadasz tyle z³ota!",[255, 0, 0]);
									}
								}else{
									GlobalPanel.sendInformation(pid,"Ju¿ licytujesz t¹ aukcje!",[255, 0, 0]);
								}
							}else{
								GlobalPanel.sendInformation(pid,"Nie mo¿esz licytowaæ swojej aukcji!",[255, 0, 0]);
							}
						}else{
							GlobalPanel.sendInformation(pid,"Wybrana aukcja jest ju¿ zakoñczona!",[255, 0, 0]);
						}
					}else{
						GlobalPanel.sendInformation(pid,"Minimalna cena to: "+auction["startingprice"]+"!",[255, 0, 0]);
					}
				}else{
					GlobalPanel.sendInformation(pid,"Minimalna cena przebicia to: "+auction["minBidding"]+"!",[255, 0, 0]);
				}
			}
		}
	}
	
	function TakeItem(pid,aid){
		if(playerController.isPlayerConnected(pid)){
			local auction = MySQL.Get("SELECT * FROM auctions WHERE id = '"+ aid +"'");
			if(auction){
				if(Inventory.getPlayerLimitInventory(pid,auction["instanceItem"])){
					if(auction["selled"].tointeger() != 2){
						local _data = (auction["dataItem"] != "") ? JSONParser.parse(auction["dataItem"]) : {};
					
						Inventory.addItem(pid,{Instance = Daedalus.index(auction["instanceItem"]),Amount = auction["amountItem"].tointeger(), Parameters = _data},Player[pid].Uid_character, false);
						
						MySQL.Set(format("UPDATE auctions  SET selled = '%d' WHERE id = '%d'", 2, aid));
						
						local it = Item.Get(auction["instanceItem"])
						if(it != null){
							local name = (Player[pid].Languague == "PL") ? it.name.pl : it.name.eng
							GlobalPanel.sendInformation(pid,"Odebra³eœ przedmiot: "+name,[0, 255, 0]);
						}
						this.ItemUpdateSelled(aid,2)
					}
				}else{
					GlobalPanel.sendInformation(pid,"Nie posiadasz miejsca w ekwipunku!",[255, 0, 0]);
				}
			}
		}
	}
	
	
	function TakeOwnItem(pid,aid){
		if(playerController.isPlayerConnected(pid)){
			local auction = MySQL.Get("SELECT * FROM auctions WHERE id = '"+ aid +"'");
			if(auction){
				if(auction["owner"].tointeger() == Player[pid].Uid_character){
					local remainingtime = (auction["remainingTime"] != "") ? auction["remainingTime"].tointeger() : 0;					
					if(time() >= remainingtime){			
						if(Inventory.getPlayerLimitInventory(pid,auction["instanceItem"])){
							if(auction["selled"].tointeger() == 0){	
								local _data = (auction["dataItem"] != "") ? JSONParser.parse(auction["dataItem"]) : {};
							
								Inventory.addItem(pid,{Instance = Daedalus.index(auction["instanceItem"]),Amount = auction["amountItem"].tointeger(), Parameters = _data},Player[pid].Uid_character, false);					
							
								local it = Item.Get(auction["instanceItem"])
								if(it != null){
									local name = (Player[pid].Languague == "PL") ? it.name.pl : it.name.eng
									GlobalPanel.sendInformation(pid,"Odebra³eœ przedmiot: "+name,[0, 255, 0]);
								}
								
								MySQL.Set("DELETE FROM auctions WHERE id = '"+ aid +"'")
								
								this.ItemRemove(aid)
							}
						}else{
							GlobalPanel.sendInformation(pid,"Nie posiadasz miejsca w ekwipunku!",[255, 0, 0]);
						}
					}
				}
			}
		}
	}
	
	function ClearItem(pid,aid){
		if(playerController.isPlayerConnected(pid)){
			local auction = MySQL.Get("SELECT * FROM auctions WHERE id = '"+ aid +"'");
			if(auction){
				if(auction["owner"].tointeger() == Player[pid].Uid_character){
					local remainingtime = (auction["remainingTime"] != "") ? auction["remainingTime"].tointeger() : 0;					
					if(time() >= remainingtime){				
						MySQL.Set(format("UPDATE auctions  SET hide = '%d' WHERE id = '%d'", 1, aid));

						local packet = Packet(PacketId.GLOBPANEL_AUCTIONDIALOG_HIDEMYITEMUPDATE);
						packet.writeInt32(aid);
						packet.send(pid,RELIABLE);

						GlobalPanel.sendInformation(pid,"Usuniêto aukcje z listy!",[0, 255, 0]);
					}else{
						GlobalPanel.sendInformation(pid,"Aby usun¹æ aukcje z listy musi byæ zakoñczona!",[255, 0, 0]);
					}
				}
			}
		}
	}
	
	function WithdrawGold(pid){
		if(playerController.isPlayerConnected(pid)){
			if(Inventory.getPlayerLimitInventory(pid,"ITMI_GOLD")){
				local result = MySQL.Get("SELECT * FROM characters WHERE id = '"+ Player[pid].Uid_character +"'");
				if(result){
					Inventory.addItem(pid,{Instance = Daedalus.index("ITMI_GOLD"),Amount = result["auctionWallet"].tointeger()},Player[pid].Uid_character);
					GlobalPanel.sendInformation(pid,"Wyp³aci³eœ z³oto z portfela w iloœci: "+result["auctionWallet"],[0, 255, 0]);
					this.WalletUpdate(pid,0)
				}
			}else{
				GlobalPanel.sendInformation(pid,"Nie posiadasz miejsca w ekwipunku!",[255, 0, 0]);
			}
		}
	}
	
	function CreateAuction(pid,itemId,amount,price,pricebuynow,minbidprice,isbuynow,isauction){
		if(playerController.isPlayerConnected(pid)){
			local result = MySQL.Get("SELECT * FROM items_"+Player[pid].Uid_character+" WHERE id = '" + itemId + "'");
			if(result){
				//print(pid+" "+itemId+" "+amount+" "+price+" "+pricebuynow+" "+minbidprice+" "+isbuynow+" "+isauction)
				// price < 0 return i do reszty tez inputów
				local remainTime = time() + 86400
				local prepareType = 0;
				if(isbuynow == true && isauction == true)
					prepareType = 1	
				if(isbuynow == false && isauction == true)
					prepareType = 2;
				
				local query = MySQL.Set("INSERT INTO auctions (s_perfix,owner,instanceItem,amountItem,dataItem,price,startingprice,pricebuynow,remainingTime,minBidding,type) VALUES ('AUCTION:G','"+Player[pid].Uid_character+"','"+result["instance"]+"','"+amount+"','"+result["data"]+"','0','"+price+"','"+pricebuynow+"','"+remainTime+"','"+minbidprice+"','"+prepareType+"')");
				if(query != false && typeof(query) == "integer"){
					Inventory.removePlayerItem(pid,itemId,amount);
					GlobalPanel.sendInformation(pid,"Stworzono aukcje!",[0, 255, 0]);

					this.sendToAuctionPanel(-1,query,getPlayerName(pid),"",{Id = Daedalus.index(result["instance"]), Amount = amount, Data = result["data"]},0,pricebuynow,pricebuynow,remainTime,prepareType,0,0,0)				
					
					local packet = Packet(PacketId.GLOBPANEL_AUCTIONDIALOG_CREATEAUCTIONACCEPT);
					packet.send(pid,RELIABLE);
				}
			}
		}
	}
	
	function WalletUpdate(pid,amount){
		MySQL.Set(format("UPDATE characters  SET auctionWallet = '%d' WHERE id = '%d'", amount, Player[pid].Uid_character));
	
		local packet = Packet(PacketId.GLOBPANEL_AUCTIONDIALOG_UPDATEWALLET);
		packet.writeInt32(amount);
		packet.send(pid,RELIABLE);			
	}
	
	function ItemRemove(aid){
		local packet = Packet(PacketId.GLOBPANEL_AUCTIONDIALOG_ITEMREMOVE);
		packet.writeInt32(aid);	
		packet.sendToAll(RELIABLE);
	}
	
	function ItemUpdateSelled(aid,selled){
		local packet = Packet(PacketId.GLOBPANEL_AUCTIONDIALOG_ITEMUPDATESELLED);
		packet.writeInt32(aid);
		packet.writeUInt8(selled);
		packet.sendToAll(RELIABLE);
	}
	
	function ItemUpdateBidder(aid,bidder){
		local packet = Packet(PacketId.GLOBPANEL_AUCTIONDIALOG_ITEMUPDATEBIDDER);
		packet.writeInt32(aid);
		packet.writeString(bidder);
		packet.sendToAll(RELIABLE);
	}	
	
	function ItemUpdate(aid,value){
		local packet = Packet(PacketId.GLOBPANEL_AUCTIONDIALOG_ITEMUPDATE);
		packet.writeInt32(aid);
		packet.writeInt32(value);
		packet.sendToAll(RELIABLE);
	}
	
	function sendToAuctionPanel(pid,id,owner,bidder,item,price,startingprice,pricebuynow,remainingtime,type,hideowner,selled,hide){
		local packet = Packet(PacketId.GLOBPANEL_AUCTIONDIALOG_ADDITEM);
		packet.writeInt32(id);
		packet.writeString(owner);
		packet.writeString(bidder);
		packet.writeInt32(item.Id);
		packet.writeInt32(item.Amount);
		packet.writeString(item.Data);
		packet.writeInt32(price);
		packet.writeInt32(startingprice);
		packet.writeInt32(pricebuynow);
		packet.writeInt32(remainingtime);
		packet.writeUInt8(type);
		packet.writeUInt8(hideowner);
		packet.writeUInt8(selled);
		packet.writeUInt8(hide);
		if(pid == -1){
			packet.sendToAll(RELIABLE);
		}else{
			packet.send(pid,RELIABLE);
		}
	}

	function onPacket(pid, packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.GLOBPANEL_AUCTIONDIALOG_LOADITEMS:
				local npc = packet.readString();
				this.Load(pid,npc);
			break;
			case PacketId.GLOBPANEL_AUCTIONDIALOG_BUYNOW:
				local aid = packet.readInt32();
				this.BuyNow(pid,aid)
			break;			
			case PacketId.GLOBPANEL_AUCTIONDIALOG_OUTBID:
				local aid = packet.readInt32();
				local value = packet.readInt32();
				this.OutBid(pid,aid,value)			
			break;
			case PacketId.GLOBPANEL_AUCTIONDIALOG_TAKEITEM:
				local aid = packet.readInt32();
				this.TakeItem(pid,aid)			
			break;	
			case PacketId.GLOBPANEL_AUCTIONDIALOG_CLEARITEM:
				local aid = packet.readInt32();
				this.ClearItem(pid,aid)			
			break;
			case PacketId.AUCTION_WITHDRAWGOLD:
				this.WithdrawGold(pid)
			break;
			case PacketId.GLOBPANEL_AUCTIONDIALOG_CREATEAUCTION:
				local itemId = packet.readInt32();
				local amount = packet.readInt32();
				local price = packet.readInt32();
				local pricebuynow = packet.readInt32();
				local minbidprice = packet.readInt32();
				local isBuynow = packet.readBool();
				local isAuction = packet.readBool();
				this.CreateAuction(pid,itemId,amount,price,pricebuynow,minbidprice,isBuynow,isAuction)
			break;
			case PacketId.GLOBPANEL_AUCTIONDIALOG_CLEARANDTAKEITEM:
				local aid = packet.readInt32();
				this.TakeOwnItem(pid,aid)			
			break;			
		}
	}
}

addEventHandler("onInit", AuctionDialog.onInit.bindenv(AuctionDialog));
addEventHandler("onPacket", AuctionDialog.onPacket.bindenv(AuctionDialog));