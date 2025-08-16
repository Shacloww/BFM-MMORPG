/*

	Recio :D

	disconnect z trade dodac

	PLAYER_TRADE_ITEM_ADD,
	PLAYER_TRADE_ITEM_REMOVE,
	PLAYER_TRADE_ITEM_UPDATE,
	PLAYER_TRADE_BUTTON_ACCEPT,
	PLAYER_TRADE_BUTTON_CANCEL,
*/

local Trade = {};

function getTrade(val = null){
	if(val != null)
		return (val in Trade) ? Trade[val] : null;
	
	return Trade;
}

class TradePanel {

	function ItemAdd(pid,id,slot,amount){
		if(playerController.isPlayerConnected(pid) && Player[pid].Trade != -1){
			if(playerController.isPlayerConnected(Player[pid].Trade) && Player[Player[pid].Trade].Trade == pid){
				local result = MySQL.Get("SELECT * FROM items_"+Player[pid].Uid_character+" WHERE id = '" + id + "'");
				if(result){
					local it = Item.Get(result["instance"]);
					if(it != null){
						if(amount <= result["amount"].tointeger()){
							if(amount > 0){
								if(pid in Trade){
									if(!(slot in Trade[pid])){
										if(!(this.itemIdExist(pid,id))){
											if(Item.isRid(result["instance"])){
												this.sendInformation(pid,"Nie mo¿esz handlowaæ tym przedmiotem!",[255,0,0])
												return;
											}
										
											Trade[pid][slot] <- {itemId = id, slot = slot, amount = amount}
											
											this.ItemUpdate(pid,pid,Daedalus.index(result["instance"]),amount,result["data"],slot);
											this.ItemUpdate(Player[pid].Trade,pid,Daedalus.index(result["instance"]),amount,result["data"],slot);
										}else{
											this.sendInformation(pid,"Ten item jest ju¿ dodany na innym slocie!",[255,0,0])
										}
									}else{
										this.sendInformation(pid,"Ten slot jest ju¿ zajêty!",[255,0,0])
									}
								}
							}else{
								this.sendInformation(pid,"Minimalna iloœæ wynosi 1!",[255,0,0])
							}
						}else{
							this.sendInformation(pid,"Niepoprawna ilosæ!",[255,0,0])
						}
					}else{
						this.sendInformation(pid,"Przedmiot nie istnieje!",[255,0,0])
					}
				}else{
					this.sendInformation(pid,"Nie posiadasz tego przedmiotu!",[255,0,0])
				}
			}
		}
	}
	
	function itemIdExist(pid,id){
		if(pid in Trade){
			foreach(data, slot in Trade[pid]){
				if(slot.itemId == id)
					return true;
			
			}
		}
		return false;
	}
	
	function ItemRemove(pid,slot){
		if(Player[pid].Trade != -1){
			if(pid in Trade){
				if(slot in Trade[pid]){
					this.sendRemove(pid,pid,slot);
					this.sendRemove(Player[pid].Trade,pid,slot);
				
					delete Trade[pid][slot];
				}
			}
		}
	}
	
	function Accept(pid){
		if(playerController.isPlayerConnected(pid) && Player[pid].Trade != -1){
			if(playerController.isPlayerConnected(Player[pid].Trade) && Player[Player[pid].Trade].Trade == pid){
				if(pid in Trade){
					Player[pid].TradeDeal = !Player[pid].TradeDeal;
					if(Player[Player[pid].Trade].TradeDeal == true){// Success
						foreach(id, slot in Trade[pid]){
							local result = MySQL.Get("SELECT * FROM items_"+Player[pid].Uid_character+" WHERE id = '" + slot.itemId + "'");
							if(result["amount"].tointeger() >= slot.amount){
								local data = JSONParser.parse(result["data"]);
								Inventory.addItem(Player[pid].Trade,{Instance = Daedalus.index(result["instance"]) ,Amount = slot.amount, Parameters = data},Player[Player[pid].Trade].Uid_character, false);
														
							
								Inventory.removePlayerItem(pid,slot.itemId,slot.amount)	
							}
						}
						foreach(id, slot in Trade[Player[pid].Trade]){
							local result = MySQL.Get("SELECT * FROM items_"+Player[Player[pid].Trade].Uid_character+" WHERE id = '" + slot.itemId + "'");
							if(result["amount"].tointeger() >= slot.amount){
								local data = JSONParser.parse(result["data"]);
								Inventory.addItem(pid,{Instance = Daedalus.index(result["instance"]) ,Amount = slot.amount, Parameters = data},Player[pid].Uid_character, false);
														
							
								Inventory.removePlayerItem(Player[pid].Trade,slot.itemId,slot.amount)	
							}						
						}	
						sendMessageToPlayer(pid,0, 255, 0,"Transakcja z graczem: "+getPlayerName(Player[pid].Trade)+" zakoñczona pomyœlnie","L");
						sendMessageToPlayer(Player[pid].Trade,0, 255, 0,"Transakcja z graczem: "+getPlayerName(pid)+" zakoñczona pomyœlnie","L");
						this.Cancel(pid,false);
						return;
					}
					this.sendChangeButton(pid,Player[pid].TradeDeal)
					this.sendChangeButton(Player[pid].Trade,Player[pid].TradeDeal)
				}
			}
		}
	}
	
	function Cancel(pid,mess = true){
		if(Player[pid].Trade != -1){
			if(pid in Trade)
				delete Trade[pid]
				
			if(Player[pid].Trade in Trade)
				delete Trade[Player[pid].Trade];

			if(mess){
				sendMessageToPlayer(pid,255, 0, 0,"Handel z graczem: "+getPlayerName(Player[pid].Trade)+" zosta³ przerwany","L");
				sendMessageToPlayer(Player[pid].Trade,255, 0, 0,"Handel z graczem: "+getPlayerName(pid)+" zosta³ przerwany","L");	
			}
			Player[Player[pid].Trade].TradeDeal = false;
			Player[pid].TradeDeal = false;		
			
			this.sendClose(Player[pid].Trade);	
			this.sendClose(pid);		
		
			Player[Player[pid].Trade].Trade = -1;
			Player[pid].Trade = -1;		
		}
	}
	
	function Join(pid){
		if(playerController.isPlayerConnected(pid)){
			if(Player[pid].Trade == -1){
				if(Player[pid].TradeAcceptData != null){
					if(time() - Player[pid].TradeAcceptInterval < 30){
						local args = split(Player[pid].TradeAcceptData,",");
						args[0] = args[0].tointeger();
						args[1] = args[1].tointeger();	
						
						if(args[1] == pid){
							if(!(pid in Trade) && !(args[0] in Trade)){
								Trade[pid] <- {};
								Trade[args[0]] <- {};
							}else{
								return
							}
							
							Player[pid].Trade = args[0];
							Player[args[0]].Trade = pid;
							
							sendMessageToPlayer(pid,82, 148, 46,"Rozpoczynasz handel z graczem: "+getPlayerName(args[0]),"L");
							sendMessageToPlayer(args[0],82, 148, 46,"Rozpoczynasz handel z graczem: "+getPlayerName(pid),"L");
						
							this.sendOpen(pid,args[0])
							this.sendOpen(args[0],pid)
						}else{
							sendMessageToPlayer(pid,255,0,0,"Ups coœ posz³o nie tak","L");
						}
						Player[pid].TradeAcceptData = null
					}else{
						sendMessageToPlayer(pid,255,0,0,"Zaproszenie do handlu wygas³o po 30 sekundach","L");
					}
				}else{
					sendMessageToPlayer(pid,255,0,0,"Nie posiadasz zaproszenia do handlu","L");
				}
			}else{
				sendMessageToPlayer(pid,255,0,0,"Ju¿ rozpocz¹³eœ handlowanie","L");
			}
		}
	}
	
	function TryOpen(pid,target){
		//todo
		if(playerController.isPlayerConnected(pid) && playerController.isPlayerConnected(target)){
			if(Player[pid].Trade == -1){
				if(Player[target].Trade == -1){
					if(Player[target].TradeAcceptInterval == 0 || (time() - Player[target].TradeAcceptInterval) >= 30){
						sendMessageToPlayer(pid, 173, 173, 173,"Wys³a³eœ zaproszenie do handlu graczowi: "+getPlayerName(target),"L")
						Player[target].TradeAcceptInterval = time();
						Player[target].TradeAcceptData = pid+","+target;

						local packet = Packet(PacketId.SEND_HL_TO_TRADE);
						packet.writeInt16(pid);
						packet.send(target,RELIABLE);						
					}else{
						sendMessageToPlayer(pid,255,0,0,"Ten gracz posiada ju¿ zaproszenie do handlu","L");
					}
				}else{
					sendMessageToPlayer(pid,255,0,0,"Ten gracz handluje, poczekaj a¿ zakoñczy i spróbuj ponownie","L");
				}
			}else{
				sendMessageToPlayer(pid,255,0,0,"Ju¿ rozpocz¹³eœ handlowanie","L");
			}
		}else{
			sendMessageToPlayer(pid,255,0,0,"Ten gracz nie jest po³¹czony z serwerem","L");
		}
	}
	
	function command_Accept(pid,params){
		if(playerController.isPlayerConnected(pid)){
			local args = sscanf("s", params);
			if(args){
				if(args[0] == "akceptuj" || args[0] == "accept"){
					TradePanel.Join(pid);
				}
			}else{
				sendMessageToPlayer(pid,255,0,0,"Wpisz: /handel akceptuj","L");
			}
		}
	}
	
	function sendClose(pid){
		local packet = Packet(PacketId.PLAYER_TRADE_CLOSE);
		packet.send(pid,RELIABLE);	
	}
	
	function sendChangeButton(pid,val){
		local packet = Packet(PacketId.PLAYER_TRADE_BUTTON_CHANGE);
		packet.writeBool(val);
		packet.send(pid,RELIABLE);	
	}
	
	function sendOpen(pid,target){
		local packet = Packet(PacketId.PLAYER_TRADE_OPEN);
		packet.writeInt16(target);
		packet.send(pid,RELIABLE);
	}
	
	function ItemUpdate(pid,target,instance,amount,data,slot){
		local packet = Packet(PacketId.PLAYER_TRADE_ITEM_UPDATE);
		packet.writeInt16(target);
		packet.writeInt32(instance);
		packet.writeInt32(amount);
		packet.writeString(data);
		packet.writeInt8(slot);
		packet.send(pid,RELIABLE);	
	}
	
	function sendRemove(pid,target,slot){
		local packet = Packet(PacketId.PLAYER_TRADE_ITEM_UPDATEREMOVE);
		packet.writeInt16(target);	
		packet.writeInt8(slot);
		packet.send(pid,RELIABLE);	
	}

	function sendInformation(pid,text,rgb){
		local packet = Packet(PacketId.PLAYER_TRADE_SEND_INFO)
		packet.writeString(text);
		packet.writeInt16(rgb[0]);
		packet.writeInt16(rgb[1]);
		packet.writeInt16(rgb[2]);
		packet.send(pid,RELIABLE);
	}
	
	function onPlayerDisconnect(pid,reason){
		if(playerController.isPlayerConnected(pid))
			TradePanel.Cancel(pid);
	}

	function onPacket(pid,packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.PLAYER_TRADE_ITEM_ADD:
				TradePanel.ItemAdd(pid,packet.readInt32(),packet.readInt8(),packet.readInt32());
			break;
			case PacketId.PLAYER_TRADE_ITEM_REMOVE:  
				TradePanel.ItemRemove(pid,packet.readInt8())
			break;
			case PacketId.PLAYER_TRADE_BUTTON_ACCEPT:
				TradePanel.Accept(pid);
			break;
			case PacketId.PLAYER_TRADE_BUTTON_CANCEL:
				TradePanel.Cancel(pid);
			break;	
			case PacketId.PLAYER_TRADE_TRYOPEN:
				TradePanel.TryOpen(pid,packet.readInt16());
			break;
			case PacketId.PLAYER_TRADE_JOIN:
				TradePanel.Join(pid);
			break;
		}
	}
	
	function onPlayerCommand(pid, cmd, params){
		switch (cmd){
			//Admin command
			case "handel": case "trade": {TradePanel.command_Accept(pid, params); break;}
		}	
	}
}
addEventHandler("onPacket", TradePanel.onPacket.bindenv(TradePanel));
addEventHandler("onPlayerDisconnect", TradePanel.onPlayerDisconnect.bindenv(TradePanel));
addEventHandler("onPlayerCommand", TradePanel.onPlayerCommand.bindenv(TradePanel));
