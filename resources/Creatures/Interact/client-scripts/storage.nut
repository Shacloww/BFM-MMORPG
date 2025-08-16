/*
	Recio
	
for(local i = 0; i < 30; i++){
			globalPanel.Add({
				Name = "ITMI_GOLD",
				Text = "Test",
				Cost = "0",
				Event = {
					npcIdent = ident,
					dataId = i,
				}, // ID tej tabeli
				Offset = 1,
			})
		}	
*/
local SELECTED_HEADER = 1;

class StorageDialog {
	function Load(ident,npc){
		SELECTED_HEADER = 0;
	
		dialogPanel.hide(true); // Ukrywanie panelu dialogowego
		globalPanel.updateTypeUI("STORAGE");
		
		globalPanel.start(true);
		globalPanel.updateHeader("Depozyt");
		globalPanel.updateGlobal();
		
	
		local npc = AI.Interact.Get(ident);
		local dialogName = AI.Interact.GetDialogId(ident,"STORAGE")
		if(npc != null && dialogName != null){
			local data = ("adress" in npc.dlgbasic[dialogName]) ? npc.dlgbasic[dialogName].adress : null;
			if(data != null)
				dialogPanel.additionalData = data
		}	
		
		foreach(data in globalPanel.storage){
			data.setTxtColor(150,150,150);
		}
		
		this.Select(0);
		
		this.fillStorage(ident);
	}
	
	function Select(header){
		if(SELECTED_HEADER == header + 1)
			return;
	
		if(SELECTED_HEADER-1 >= 0)
			globalPanel.storage[SELECTED_HEADER-1].setTxtColor(150,150,150);
		SELECTED_HEADER = header + 1
		globalPanel.storage[SELECTED_HEADER-1].setTxtColor(255,255,255);
		
		local rpos = globalPanel.main[5].getSliderPosition();
		globalPanel.main[5].setSliderPosition(rpos[0],31.75 * PPI());

		globalPanel.begin = 0;
		
		globalPanel.updateGlobal();
	}
	
	function getSelectedHeader(){
		return SELECTED_HEADER;
	}
	
	function addItem(id,instance,amount,data){
		local it = Item.Get(getItemInstanceFromIndex(instance));
		if(it != null){
			local name = (Player.Lang == "PL") ? it.name.pl : it.name.eng
			
			data = JSONParser.parse(data);
			
			local _npcIdent = ("source" in data) ? data.source : "LODGE:G";
	
			if(amount <= 0){
				globalPanel.Remove(id);
				return;
			}
			globalPanel.Add({
				Uid = id,
				Name = getItemInstanceFromIndex(instance),
				Text = name,
				Cost = amount.tostring(),
				Event = {
					npcIdent = _npcIdent,
					dataTable = data,
					dataId = id,
					itemInstance = getItemInstanceFromIndex(instance),
				}, // ID tej tabeli
				Offset = 1,
			})	
		}
	}
	
	function fillStorage(ident){
		local packet = Packet(PacketId.GLOBPANEL_STORAGEDIALOG_LOADITEMS)
		packet.writeString(ident.tostring());
		packet.send(RELIABLE);
	}
	
	function reloadLearn(ident){
		globalPanel.clear();
		globalPanel.updateTypeUI("STORAGE");
		local npc = AI.Interact.Get(ident);
		local dialogName = AI.Interact.GetDialogId(ident,"STORAGE")
		if(npc != null && dialogName != null){
		
		}
		globalPanel.updateGlobal();
	}
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.GLOBPANEL_STORAGEDIALOG_ADDITEM:
				local idtable = packet.readInt32();
				local instanceid = packet.readInt32();
				local amount = packet.readInt32();
				local data = packet.readString();
				this.addItem(idtable,instanceid,amount,data)
			break;		
			case PacketId.GLOBPANEL_STORAGEDIALOG_REMOVEITEM:
			
			break;
		}
	}	
	
	function onTakeItem(data){
		if(globalPanel != null){
			if(globalPanel.isOpen){
				if(globalPanel.typeUI == "STORAGE"){
					local mod = "STORE_GET";								
					//globalPanel.makeCooldown(mod,data.npcIdent, data.dataId); // Tworzenie cooldownu jeœli niema
					//if(time() >= cooldown_GlobalPanel[mod][data.npcIdent][data.dataId]){
						//cooldown_GlobalPanel[mod][data.npcIdent][data.dataId] = time() + 2;
							
						local count = actionPanel.getInput();
						
						if(count == "")
							count = "1";
							
						if(typeof(count) != "integer")
							count = count.tointeger();
						
						globalPanel.sendExecute(data.npcIdent, data.dataId, types_GlobalPanel[mod], count)
					//}											
				}
			}
		}
	}	
}

addEventHandler("onPacket", StorageDialog.onPacket.bindenv(StorageDialog));
addEventHandler("onTakeItem", StorageDialog.onTakeItem.bindenv(StorageDialog));