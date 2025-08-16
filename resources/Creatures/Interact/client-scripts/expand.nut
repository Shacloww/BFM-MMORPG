/*

	Dev by: Retrok

*/

class ExpandDialog {
	function Load(ident,npc){
		dialogPanel.hide(true); // Ukrywanie panelu dialogowego
		globalPanel.updateTypeUI("EXPAND");
			
		globalPanel.start(true);
		globalPanel.updateHeader("Ulepszanie przedmiotów");
		
		dialogPanel.additionalData = ident
		
		globalPanel.Add({
			Name = "",
			Text = "Przeci¹gnij przedmiot",
			Cost = "",
			Event = {
				npcIdent = ident,
				dataId = npc,
			},
			Offset = 1,
		},true)			
		globalPanel.updateGlobal();
		globalPanel.showFirstItem();
	}
	
	function showExpand(identNpc,element){
		globalPanel.clear();
		local ItemList = inventory.Import({table = "ItemList"});
		local ItemsId = inventory.Import({table = "ItemsId"});	

		local data = AI.Interact.Get(identNpc);
		local dialogName = AI.Interact.GetDialogId(identNpc,"EXPAND")
		if(data != null && dialogName != null){		
			
			local it = Item.findExpandItem(getItemInstanceFromIndex(ItemList[ItemsId[element]].instance))
			if(it != null){
				local allowaccess = true;
				if("allowList" in data.dlgbasic[dialogName]){
					//print(data.dlgbasic[dialogName].allowList);
					local _mode = ("mode" in it.mode) ? it.mode : "";
					local _type = ("type" in it.type) ? it.type : "";
					
					local acIndexAll = ("ALL" in data.dlgbasic[dialogName].allowList) ? data.dlgbasic[dialogName].allowList["ALL"] : null;
					local acIndexInstance = (it.instance in data.dlgbasic[dialogName].allowList) ? data.dlgbasic[dialogName].allowList[it.instance] : null;
					
					if(acIndexInstance == null){
						acIndexInstance = (Item.removeLevelFromInstance(it.instance) in data.dlgbasic[dialogName].allowList) ? data.dlgbasic[dialogName].allowList[Item.removeLevelFromInstance(it.instance)] : null;
						print("Expand instance: "+Item.removeLevelFromInstance(it.instance))
					}
					
					local acIndexMode = (_mode in data.dlgbasic[dialogName].allowList) ? data.dlgbasic[dialogName].allowList[_mode] : null;						
					local acIndexType = (_type in data.dlgbasic[dialogName].allowList) ? data.dlgbasic[dialogName].allowList[_type] : null;
					

					if(acIndexAll != null){
						if("expand" in acIndexAll && it.level < acIndexAll.expand.min && it.level > acIndexAll.expand.max)
							allowaccess = false;
					}
					if(acIndexMode != null){
						if("expand" in acIndexMode &&  it.level <  acIndexMode.expand.min && it.level > acIndexMode.expand.max)
							allowaccess = false;
					}
					if(acIndexType != null){
						if("expand" in acIndexType &&  it.level < acIndexType.expand.min && it.level > acIndexType.expand.max)
							allowaccess = false;
					}						
					if(acIndexInstance != null){
						if("expand" in acIndexInstance && (it.level < acIndexInstance.expand.min || it.level > acIndexInstance.expand.max))
							allowaccess = false;
					}
					
					if(acIndexAll == null && acIndexMode == null && acIndexType == null && acIndexInstance == null)
						allowaccess = false;
				}		
				if(allowaccess){			
					local namez = (Player.Lang == "PL") ? it.name.pl : it.name.eng
					
					local _uid = ItemList[ItemsId[element]].uid;
					
					local chance = ("chanceExpand" in it) ? it.chanceExpand : 100;
					
					globalPanel.Add({
						Name = getItemInstanceFromIndex(ItemList[ItemsId[element]].instance),
						Text = "Szansa: "+chance+"% \n ==========>",
						Cost = "",
						Event = {
							npcIdent = identNpc,
							dataId = _uid,
							dataIdInstance = ItemList[ItemsId[element]].instance,
						},
						Offset = 1,
					},true)
					
					globalPanel.addAdditionalItem(it.instance,{
						npcIdent = it.instance,
						dataId = _uid,					
					})
					if("expandMaterials" in it){
						foreach(idexp, dataexp in it.expandMaterials){
							local its = Item.Get(dataexp.instance)
							if(its != null){
							local name = (Player.Lang == "PL") ? its.name.pl : its.name.eng
								globalPanel.Add({
									Name = dataexp.instance,
									Text = name,
									Cost = inventory.getItemCount(dataexp.instance)+"/"+dataexp.amount,
									Event = {
										npcIdent = idexp,
										dataIdCI = dataexp.amount,
										dataId = Daedalus.index(dataexp.instance),
									}, // ID tej tabeli
									Offset = 1,
								})
							}
						}
					}
				}
			}
		}
		if(globalPanel.getGlobalPanelDataLength() == 0){
			globalPanel.Add({
				Name = "",
				Text = "Przeci¹gnij przedmiot",
				Cost = "",
				Event = {
					npcIdent = identNpc,
					dataId = data.dlgbasic[dialogName],
				},
				Offset = 1,
			},true)			
		}
		globalPanel.updateGlobal();
		globalPanel.showFirstItem();
	}
	
	function onEquipItem(data){
		if(globalPanel != null){
			if(globalPanel.isOpen){
				if(globalPanel.typeUI == "EXPAND"){
					local mod = "EXPAND_ITEM"
					local cur =  actionPanel.getData();
					

					if(cur == null){
						talk_DialogPanel.show({Tittle = dialogPanel.actualName, Text = "Wyst¹pi³ bl¹d, spróbuj ponownie póŸniej!", Action = "ERROR", Color = [255,0,0]});
						return;
					}

					globalPanel.makeCooldown(mod,cur.npcIdent, cur.dataId); // Tworzenie cooldownu jeœli niema
					if(time() >= cooldown_GlobalPanel[mod][cur.npcIdent][cur.dataId]){
						cooldown_GlobalPanel[mod][cur.npcIdent][cur.dataId] = time() + 2;						
						globalPanel.sendExecute(cur.npcIdent, cur.dataId, types_GlobalPanel[mod], 1)
					}else{
						talk_DialogPanel.show({Tittle = dialogPanel.actualName, Text = "Za szybko, spróbuj ponownie póŸniej!", Action = "ERROR", Color = [255,0,0]});
						return;									
					}			
				}
			}
		}		
	}	
}
addEventHandler("onEquipItem", ExpandDialog.onEquipItem.bindenv(this));