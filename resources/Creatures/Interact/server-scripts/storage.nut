/*
	Developed by: Retrok
	
	insert into destination_table_new (address,city,pincode) select address,city,pincode from source_table;
	
	//jeœli jest inna data item ma inny stack
*/

class StorageDialog {
	//Hase³ko jeszcze dodaæ
	function addItem(pid,source,instance,_amount,data = {},cUid = null){
		data = (data != "") ? data : {};
	
		if(cUid == null && source != "LODGE:G")
			return;		
	
		if(cUid == null)
			cUid = Player[pid].Uid_character;
	
		local result = MySQL.Get("SELECT * FROM characters_storage WHERE c_uid = '"+cUid+"' AND s_perfix = '"+ source +"' AND instance = '" + instance + "'");
		if(result){
			if(Inventory.checkStackItem(instance)){
				_amount = _amount + result["amount"].tointeger();
				MySQL.Set("UPDATE characters_storage SET amount = '"+_amount+"' WHERE id = '"+result["id"]+"'");
				sendToStoragePanel(pid,result["id"].tointeger(),Daedalus.index(instance),_amount,result["data"])
			}else{
				for(local i = 0; i < _amount; ++i){
					local parameterString = JSONEncoder.encode(data);
					local query = MySQL.Set("INSERT INTO characters_storage (c_uid,instance,amount,data,s_perfix) VALUES ('"+cUid+"','"+instance+"','"+1+"','"+parameterString+"','"+source+"')");	
					if(query != false && typeof(query) == "integer")
						sendToStoragePanel(pid,query,Daedalus.index(instance),1,parameterString)
				}
			}
		}else{
			if(Inventory.checkStackItem(instance)){
				local parameterString = JSONEncoder.encode(data);
				local query = MySQL.Set("INSERT INTO characters_storage (c_uid,instance,amount,data,s_perfix) VALUES ('"+cUid+"','"+instance+"','"+_amount+"','"+parameterString+"','"+source+"')");	
				if(query != false && typeof(query) == "integer")	
					sendToStoragePanel(pid,query,Daedalus.index(instance),_amount,parameterString)
			}else{ 
				for(local i = 0; i < _amount; ++i){
					local parameterString = JSONEncoder.encode(data);
					local query = MySQL.Set("INSERT INTO characters_storage (c_uid,instance,amount,data,s_perfix) VALUES ('"+cUid+"','"+instance+"','"+1+"','"+parameterString+"','"+source+"')");	
					if(query != false && typeof(query) == "integer")	
						sendToStoragePanel(pid,query,Daedalus.index(instance),1,parameterString)
				}			
			}
		}	
	}

	function takeItem(pid,source,id,amount, cUid = null){
		if(cUid == null && source != "LODGE:G")
			return;	
	
		if(cUid == null)
			cUid = Player[pid].Uid_character;
	
		local result = MySQL.Get("SELECT * FROM characters_storage WHERE id = '" + id + "' AND c_uid = '"+cUid+"'");
		if(result){
			if(amount < 0){
				GlobalPanel.sendInformation(pid,"Niepoprawna iloœæ!",[255, 0, 0]);
				return;
			}
			if(Inventory.getPlayerLimitInventory(pid,result["instance"])){
				if(amount <= result["amount"].tointeger()){
					
					local _data = (result["data"] != "") ? JSONParser.parse(result["data"]) : {};
					
					sendToStoragePanel(pid,id,Daedalus.index(result["instance"]),result["amount"].tointeger() - amount,result["data"])
					
					if(result["amount"].tointeger() - amount <= 0){
						MySQL.Set("DELETE FROM characters_storage  WHERE id = '" + id + "'");
					}else{
						MySQL.Set(format("UPDATE characters_storage  SET amount = '%d' WHERE id = '%d'", result["amount"].tointeger() - amount, id));
					}
					Inventory.addItem(pid,{Instance = Daedalus.index(result["instance"]),Amount = amount, Parameters = _data},Player[pid].Uid_character, false);
					
					GlobalPanel.sendInformation(pid,"Wzi¹³eœ item: "+result["instance"]+" iloœæ: "+amount,[0, 255, 0]);
					
					Log.Add("Logs/storage.txt","Player: "+getPlayerName(pid)+" get: "+result["instance"]+" amount: "+amount+" data "+result["s_perfix"]+" "+result["s_location"]+" "+result["c_uid"]);
				}else{
					GlobalPanel.sendInformation(pid,"Nieposiadasz takiej iloœci!",[255, 0, 0]);
				}
			}
		}
	}
	
	function hideItem(pid,source,id,amount,cUid = null){
		if(cUid == null && source != "LODGE:G")
			return;
	
		if(cUid == null)
			cUid = Player[pid].Uid_character;
		
		if(playerController.isPlayerConnected(pid)){
			local result = MySQL.Get("SELECT * FROM items_"+Player[pid].Uid_character+" WHERE id = '" + id + "'");
			if(result){
				if(amount <= result["amount"].tointeger()){
					local _data = (result["data"] != "") ? JSONParser.parse(result["data"]) : {};
					StorageDialog.addItem(pid,source,result["instance"],amount,_data, cUid)
					Inventory.removePlayerItem(pid,id,amount)
					
					GlobalPanel.sendInformation(pid,"Schowa³eœ item: "+result["instance"]+" iloœæ: "+amount,[0, 255, 0]);
				} 
			}
		}
	}

	function loadItems(pid,npc,params = {}){
		if(playerController.isPlayerConnected(pid)){
			try {
				npc = npc.tointeger();
			}catch (err) {
				npc = npc;
			}		
			
			local data = AI.Interact.Get(npc);
			if(data != null){	
				local dialogName = AI.Interact.GetDialogId(npc,"STORAGE")
				if(dialogName == null){
					return;
				}
				
				local _adress = ("adress" in data.dlgbasic[dialogName]) ? data.dlgbasic[dialogName].adress : null;
				if(_adress != null){
					local _location = "location" in params ? params.location : -1;
					local _uid = "uid" in params ? params.uid : Player[pid].Uid_character;
					local _password = "password" in params ? params.password : null;
					local _isAuthorized = "isAuthorized" in params ? params.isAuthorized : false;
				
					local query = (_location != null) ? " AND s_location = '"+_location+"'" : "";
					if(_isAuthorized == false)
						query += (_password != null) ? " AND s_password = '"+md5(_password)+"'" : " AND s_password = 'null'";					  
					query += " AND c_uid = '"+_uid+"'";
					
					local items = MySQL.GetAll("SELECT * FROM characters_storage WHERE s_perfix = '" + _adress + "'"+query);
					if(items){
						foreach(i, val in items){
							sendToStoragePanel(pid,items[i]["id"].tointeger(), Daedalus.index(items[i]["instance"]),items[i]["amount"].tointeger(),items[i]["data"])
						}
						
						Log.Add("Logs/storage.txt","Player: "+getPlayerName(pid)+" u: "+_uid+" l: "+_location+" authorized "+_isAuthorized);
					}
				}
			}
		}
	}
	
	function sendToStoragePanel(pid,id,instance,amount,data = "{}"){
		local packet = Packet(PacketId.GLOBPANEL_STORAGEDIALOG_ADDITEM);
		packet.writeInt32(id);
		packet.writeInt32(instance);
		packet.writeInt32(amount);
		packet.writeString(data);
		packet.send(pid,RELIABLE);	
	}

	function onPacket(pid, packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.GLOBPANEL_STORAGEDIALOG_LOADITEMS:
				local npc = packet.readString();
				this.loadItems(pid,npc);
			break;
		}
	}
}
addEventHandler("onPacket", StorageDialog.onPacket.bindenv(StorageDialog));