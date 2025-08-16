/*
	Recio
*/

class TradeDialog {
	function Load(ident,npc){
		if("Dialog" in npc){
			dialogPanel.hide(true); // Ukrywanie panelu dialogowego
			globalPanel.updateTypeUI("TRADE");
			
			dialogPanel.additionalData = ident
			
			foreach(id,data in npc.Dialog){
				local it = Item.Get(data.instance);
				if(it != null){
					local name = (Player.Lang == "PL") ? it.name.pl : it.name.eng
					
					if(Player.Statistics[1] >= data.requiredLevel){				
						globalPanel.Add({
							Name = data.instance,
							Text = name,
							Cost = (data.price).tostring(),
							Event = {
								npcIdent = ident,
								dataId = id,
							}, // ID tej tabeli
							Offset = 1,
						})
					}
				}
			}
		}
	
		globalPanel.start(true);
		globalPanel.updateHeader("Handel");
		globalPanel.updateGlobal();
		
		Tutorial.start(true,"TRADE_MOVE_TUT");
	}
	
	function onUnequipItem(data){
		if(globalPanel != null){
			if(globalPanel.isOpen){
				if(globalPanel.typeUI == "TRADE"){
					local mod = "";
				
					switch(actionPanel.getMode()){
						case "TRADE_BUY":
							mod = "BUY";
						break;
						case "TRADE_SELL":
							mod = "SELL"						
						break;					
					}
					
					//Send packet
					local rel = actionPanel.getInput();
					local cur =  actionPanel.getData();
					

					if((rel).tointeger() > 0){
						if(cur == null){
							talk_DialogPanel.show({Tittle = dialogPanel.actualName, Text = "Wyst¹pi³ bl¹d, spróbuj ponownie póŸniej!", Action = "ERROR", Color = [255,0,0]});
							return;
						}
						
						globalPanel.makeCooldown(mod,cur.npcIdent, cur.dataId); // Tworzenie cooldownu jeœli niema
						if(time() >= cooldown_GlobalPanel[mod][cur.npcIdent][cur.dataId]){
							cooldown_GlobalPanel[mod][cur.npcIdent][cur.dataId] = time() + 2;						
							globalPanel.sendExecute(cur.npcIdent, cur.dataId, types_GlobalPanel[mod], (rel).tointeger())
						}else{
							talk_DialogPanel.show({Tittle = dialogPanel.actualName, Text = "Za szybko, spróbuj ponownie póŸniej!", Action = "ERROR", Color = [255,0,0]});
							return;									
						}
					}else{
						talk_DialogPanel.show({Tittle = dialogPanel.actualName, Text = "Przykro mi ale, minimalna iloœæ wynosi 1", Action = "ERROR", Color = [255,0,0]});
					}					
				}
			}
		}		
	}
}
addEventHandler("onUnequipItem", TradeDialog.onUnequipItem.bindenv(this));