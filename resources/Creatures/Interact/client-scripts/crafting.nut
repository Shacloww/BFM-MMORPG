/*
	Recio

*/

class CraftingDialog {
	function Load(ident,npc){
		if("Dialog" in npc){
		dialogPanel.hide(true); // Ukrywanie panelu dialogowego
		globalPanel.updateTypeUI("CRAFTING");
			foreach(id,data in npc.Dialog){
				if(Player.Statistics[1] >= data.requiredLevel){	
					local its = Item.Get(data.instance);
					
					local costFormatText = "Posiadasz materia³y";
					local _CostColor = [59, 125, 46];
					if("requiredItems" in data){
						foreach(_id, _data in data.requiredItems){
							
							local isHave = inventory.getItemCount(_data.instance)
							if(isHave != 0){
								if(isHave < _data.value){
									costFormatText = "Nieposiadasz materia³ów";
									_CostColor = [153, 35, 29];
								}
							}else{
								costFormatText = "Nieposiadasz materia³ów";
								_CostColor = [153, 35, 29];
							}
						}
					}
					if(its != null){
						globalPanel.Add({
							Name = data.instance,
							Text = (Player.Lang == "PL") ? its.name.pl : its.name.eng,
							Cost = costFormatText,
							Event = {
								npcIdent = ident,
								dataId = id,
							},
							Offset = 1,
							CostColor = _CostColor,
						})
					}
				}
			}
		}
	
		globalPanel.start(true);
		globalPanel.updateHeader("Rzemios³o");
		globalPanel.updateGlobal();
	}
	
	function reloadCrafting(ident){
		globalPanel.clear();
		globalPanel.updateTypeUI("CRAFTING");
		local npc = AI.Interact.Get(ident);
		local dialogName = AI.Interact.GetDialogId(ident,"CRAFTING")
		if(npc != null && dialogName != null && "Dialog" in npc.dlgbasic[dialogName]){
			foreach(id,data in npc.dlgbasic[dialogName].Dialog){
				if(Player.Statistics[1] >= data.requiredLevel){
					local its = Item.Get(data.instance);
					local costFormatText = "Posiadasz materia³y";
					local _CostColor = [59, 125, 46];
					if("requiredItems" in data){
						foreach(_id, _data in data.requiredItems){
							
							local isHave = inventory.getItemCount(_data.instance)
							if(isHave != 0){
								if(isHave < _data.value){
									costFormatText = "Nieposiadasz materia³ów";
									_CostColor = [153, 35, 29];
								}
							}else{
								costFormatText = "Nieposiadasz materia³ów";
								_CostColor = [153, 35, 29];
							}
						}
					}					
					if(its != null){
						globalPanel.Add({
							Name = data.instance,
							Text = (Player.Lang == "PL") ? its.name.pl : its.name.eng,
							Cost = costFormatText,
							Event = {
								npcIdent = ident,
								dataId = id,
							},
							Offset = 1,
							CostColor = _CostColor,
						})
					}
				}
			}		
		}
		globalPanel.updateGlobal();
	}
	
	function showRecipe(identNpc,idial){
		globalPanel.clear();
		globalPanel.updateTypeUI("CRAFTING_ITEM");
	
		local data = AI.Interact.Get(identNpc);
		local dialogName = AI.Interact.GetDialogId(identNpc,"CRAFTING")
		if(data != null && dialogName != null && "Dialog" in data.dlgbasic[dialogName]){	
			data = data.dlgbasic[dialogName].Dialog[idial];	
			local its = Item.Get(data.instance);
			if(Player.Statistics[1] >= data.requiredLevel){
				globalPanel.Add({
					Name = data.instance,
					Text = (Player.Lang == "PL") ? its.name.pl : its.name.eng,
					Cost = "",
					Event = {
						npcIdent = identNpc,
						dataId = idial,
					},
					Offset = 1,
				},true)			
				
				foreach(_id, _data in data.requiredItems){
					local it = Item.Get(data.requiredItems[_id].instance);
					if(it != null){
						local name = (Player.Lang == "PL") ? it.name.pl : it.name.eng
						globalPanel.Add({
							Name = _data.instance,
							Text = name,
							Cost = inventory.getItemCount(_data.instance)+"/"+_data.value,
							Event = {
								npcIdent = identNpc,
								dataIdCI = idial,
								dataId = _id,
							}, // ID tej tabeli
							Offset = 1,
						})	
					}
				}
			}
		}
		globalPanel.updateGlobal();
		globalPanel.showFirstItem();
	}
	
	function onUnequipItem(data){
		if(globalPanel != null){
			if(globalPanel.isOpen){
				if(globalPanel.typeUI == "CRAFTING_ITEM"){
					local mod = "CRAFT_ITEM"
					local cur =  actionPanel.getData();
					local rel = actionPanel.getInput();
					if(rel.tointeger() > 0){
						if(cur == null){
							talk_DialogPanel.show({Tittle = dialogPanel.actualName, Text = "Wyst¹pi³ bl¹d, spróbuj ponownie póŸniej!", Action = "ERROR", Color = [255,0,0]});
							return;
						}

						globalPanel.makeCooldown(mod,cur.npcIdent, cur.dataId); // Tworzenie cooldownu jeœli niema
						if(time() >= cooldown_GlobalPanel[mod][cur.npcIdent][cur.dataId]){
							cooldown_GlobalPanel[mod][cur.npcIdent][cur.dataId] = time() + 2;						
							globalPanel.sendExecute(cur.npcIdent, cur.dataId, types_GlobalPanel[mod], rel.tointeger())
						}else{
							talk_DialogPanel.show({Tittle = dialogPanel.actualName, Text = "Za szybko, spróbuj ponownie póŸniej!", Action = "ERROR", Color = [255,0,0]});
							return;									
						}					
					}
				}
			}
		}		
	}	
}

addEventHandler("onUnequipItem", CraftingDialog.onUnequipItem.bindenv(this));