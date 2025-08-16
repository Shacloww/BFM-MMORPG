/*
	Recio
*/

class TeleportDialog {
	function Load(ident,npc){
		if("Dialog" in npc){
			dialogPanel.hide(true); // Ukrywanie panelu dialogowego
			globalPanel.updateTypeUI("TELEPORT");
			
			foreach(id,data in npc.Dialog){
				if(Player.Statistics[1] >= data.requiredLevel){	
					local costFormatText = "Lokacja dostêpna";
					local greedTxt = "";
					local _CostColor = [59, 125, 46];
					if("requiredItems" in data){
						foreach(_id, _data in data.requiredItems){
							local isHave = 0;
							
							if(_data.type == "completion")
								continue;
							
							if(_data.type == "item")
								isHave = inventory.getItemCount(_data.instance)
								
							if(_data.type == "statistics"){
								local gets = getStatNameOrId(_data.instance);
								if(gets != null){
									isHave = Player.Statistics[gets] + statistics.getFromIdBonus(gets).value;
								}else{
									isHave = null;
								}
							}
								
							if(isHave != null && isHave != 0){
								if(isHave < _data.value){
									costFormatText = "Lokacja niedostêpna";
									greedTxt = "4926.TGA";
									_CostColor = [153, 35, 29];
								}
							}else{
								costFormatText = "Lokacja niedostêpna";
								greedTxt = "4926.TGA";
								_CostColor = [153, 35, 29];
							}
						}
					}
					
					globalPanel.Add({
						Name = data.icon,
						Text = data.text,
						Cost = costFormatText,
						Event = {
							npcIdent = ident,
							dataId = id,
						}, // ID tej tabeli
						Offset = 1,
						CostColor = _CostColor,
						GreedTexture = greedTxt,
					})
				}
			}
		}
	
		globalPanel.start(true);
		globalPanel.updateHeader("Teleportacja");
		globalPanel.updateGlobal();
	}


	function onEquipItem(data){
		if(globalPanel != null){
			if(globalPanel.isOpen){
				if(globalPanel.typeUI == "TELEPORT"){
					local mod = globalPanel.typeUI
					local cur =  actionPanel.getData();
					

					globalPanel.makeCooldown("TELEPORT",cur.npcIdent, cur.dataId); // Tworzenie cooldownu jeœli niema
					if(time() >= cooldown_GlobalPanel["TELEPORT"][cur.npcIdent][cur.dataId]){	
						local data = AI.Interact.Get(cur.npcIdent);
						local dialogName = AI.Interact.GetDialogId(cur.npcIdent,"TELEPORT")
						if(dialogName == null || data == null){
							return;
						}					

						cooldown_GlobalPanel["TELEPORT"][cur.npcIdent][cur.dataId] = time() + 2; // OpóŸnienie 2 sec	
						globalPanel.sendExecute(cur.npcIdent, cur.dataId, types_GlobalPanel[mod], 1);
					}else{
						talk_DialogPanel.show({Tittle = dialogPanel.actualName, Text = "Za szybko, spróbuj ponownie póŸniej!", Action = "ERROR", Color = [255,0,0]});
						return;									
					}				
				}
			}
		}		
	}
}

addEventHandler("onEquipItem", TeleportDialog.onEquipItem.bindenv(this));