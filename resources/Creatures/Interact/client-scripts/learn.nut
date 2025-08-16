/*
	Recio
*/

class LearnDialog {
	function Load(ident,npc){
		if("Dialog" in npc){
		dialogPanel.hide(true); // Ukrywanie panelu dialogowego
		globalPanel.updateTypeUI("LEARN");
		
		foreach(id,data in npc.Dialog){
			local getStatId = getStatNameOrId(data.statisticName)
			if(getStatId != null){
				local statsum = Player.Statistics[getStatId] + statistics.getFromIdBonus(getStatId).value;
				if(statsum >= data.minLearn && statsum <= data.maxLearn){
					if(Player.Statistics[1] >= data.requiredLevel){	
						globalPanel.Add({
							Name = data.icon,
							Text = data.text,
							Cost = (data.learnSuccess.learnPrice).tostring(),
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
		globalPanel.updateHeader("Nauka umiejêtnoœci");
		globalPanel.updateGlobal();
		}
	}
	
	function reloadLearn(ident){
		globalPanel.clear();
		globalPanel.updateTypeUI("LEARN");
		local npc = AI.Interact.Get(ident);
		local dialogName = AI.Interact.GetDialogId(ident,"LEARN")
		if(npc != null && dialogName != null && "Dialog" in npc.dlgbasic[dialogName]){
			foreach(id,data in npc.dlgbasic[dialogName].Dialog){
				local getStatId = getStatNameOrId(data.statisticName)
				if(getStatId != null){
					local statsum = Player.Statistics[getStatId] + statistics.getFromIdBonus(getStatId).value;
					if(statsum >= data.minLearn && statsum <= data.maxLearn){
						if(Player.Statistics[1] >= data.requiredLevel){	
							globalPanel.Add({
								Name = data.icon,
								Text = data.text,
								Cost = (data.learnSuccess.learnPrice).tostring(),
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
		}
		globalPanel.updateGlobal();
	}
	
	function onEquipItem(data){
		if(globalPanel != null){
			if(globalPanel.isOpen){
				if(globalPanel.typeUI == "LEARN"){
					local mod = globalPanel.typeUI
					local cur =  actionPanel.getData();
					

					globalPanel.makeCooldown("LEARN",cur.npcIdent, cur.dataId); // Tworzenie cooldownu jeœli niema
					if(time() >= cooldown_GlobalPanel["LEARN"][cur.npcIdent][cur.dataId]){									
					
						local data = AI.Interact.Get(cur.npcIdent);
						local dialogName = AI.Interact.GetDialogId(cur.npcIdent,"LEARN")
						if(dialogName == null || data == null){
							return;
						}					
						local learndata = data.dlgbasic[dialogName].Dialog[cur.dataId];							
					
						local getStatId = getStatNameOrId(learndata.statisticName)
						if(getStatId != false){
							local statsum = Player.Statistics[getStatId] + statistics.getFromIdBonus(getStatId).value;
						
							if(statsum < learndata.minLearn || statsum > learndata.maxLearn){
								LearnDialog.reloadLearn(cur.npcIdent)
								return;
							}
						}					
					
						cooldown_GlobalPanel["LEARN"][cur.npcIdent][cur.dataId] = time() + 2; // OpóŸnienie 2 sec	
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

addEventHandler("onEquipItem", LearnDialog.onEquipItem.bindenv(this));