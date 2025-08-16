/*

	Developed by Retrok
	
W kladasz np kamieñ mocy i losowo przypisuje statystykê z puli jak i wide³kami	
*/

enum ItemEffects {
	POISON, //Trucizna
	BLEEDING, //Krwawienie
	IGNITE, //Podpalenie
	DEVASTATINGBLOW, //Druzgoc¹ce uderzenie
	MAGICTOUCH, //Magiczny dotyk
	VAMPIRISM, //Wampiryzm
	CURSE, //Kl¹twa
}

ItemParameters <- {}
ItemData <- {};
ItemSideEffects <- {};

class Item {
	function Add(data){
		if(!("instance" in data))
			return;
	
		if(data.instance in ItemData)
			return
		
		ItemData[data.instance] <- data;
	}
	
	function levelFromInstance(instance){
		local getItemLevel = split(instance,"_")
		if(getItemLevel.len() == 1){
			getItemLevel = null;
		}else{
			try {
				getItemLevel = (getItemLevel[getItemLevel.len()-1]).tointeger();
			}catch (err) {
				getItemLevel = null;
			}
		}
		return getItemLevel;
	}
	
	function isRid(instance){
		if(instance in ItemData){
			local it = ItemData[instance];
			if("attainability" in it && it.attainability != "COMMON")
				return true;
			if("type" in it && it.type == "MISSION")
				return true;
		}
		return false;
	}
	
	function removeLevelFromInstance(instance){
		local getItemLevel = split(instance,"_")
		local completeInstance = "";
		foreach(id,data in getItemLevel){
			if(getItemLevel.len() - 1 != id){
				completeInstance += data+"_"
			}
		}
		
		completeInstance = (completeInstance != "") ? completeInstance.slice(0,completeInstance.len()-1) : instance;
		
		return completeInstance;
	}
	
	function findExpandItem(instance){
		local getlvlinst = this.levelFromInstance(instance)
		local propablyinstance = []
		if(instance.len() >= 2){
			instance = instance.slice(0,instance.len()-2)
		}else{
			instance = null;
		}
		
		if(instance != null && getlvlinst != null){
			getlvlinst = getlvlinst+1;
			propablyinstance.append(instance+"0"+getlvlinst)
			propablyinstance.append(instance+getlvlinst)
		}
		
		foreach(id,data in propablyinstance){
			if(data in ItemData){
				return ItemData[data];
			}
		}		
		return null
	}
	
	function Get(instance){
		if(instance in ItemData)
			return ItemData[instance];
	
		return null;
	}
	
	function addParameter(name){
		if(!(name in ItemParameters))
			ItemParameters[name] <- name;
	}
	
	function getParameter(name){
		if(name in ItemParameters)
			return ItemParameters[name];
	
		return null;		
	}
	
	function getParameters(){
		return ItemParameters;
	}
	
	function Set(instance,value,indexes){
		if(instance in ItemData){
			local indexs = "";
			foreach(data in indexes){
				indexs += "[\""+data+"\"]";
			}
			
			indexs = "ItemData[\""+instance+"\"]"+indexs+" = "+value;
		
			local compil = compilestring(indexs);
			compil();
			//ItemData[instance][index1] = value;
		}
	}
	
	function ItemSpecies(instance){
		local specie = -1;
		if(instance in ItemData){
			if("species" in ItemData[instance]){
				if(ItemData[instance].species == "SWORD" || ItemData[instance].species == "AXE")
					specie = 1; // -- miecze, topory. 
					
				if(ItemData[instance].species == "BOWCBOW" || ItemData[instance].species == "SPEAR" || ItemData[instance].species == "SPADE" || ItemData[instance].species == "DAGGERS")
					specie = 2; // --  ³uki, kusze, w³ócznie i szpady. 
				
				if(ItemData[instance].species == "ANKLET")
					specie = 3; // --  runy oraz kostury
					
				if(ItemData[instance].species == "HEAD")
					specie = 4; // --  obuchy			
			}
			
			if(ItemData[instance].type == "SPEEL")
				specie = 3; // --  runy oraz kostury
			
		}
		return specie;
	}
	
	function getItemEffect(effect){
		switch(effect){
			case "ItemEffects.POISON": case ItemEffects.POISON:
				return {key = ItemEffects.POISON, name = {pl = "Trucizna", eng = "Poison"}}
			break;
			case "ItemEffects.BLEEDING": case ItemEffects.BLEEDING:
				return {key = ItemEffects.BLEEDING, name = {pl = "Krwawienie", eng = "Bleeding"}}
			break;
			case "ItemEffects.IGNITE": case ItemEffects.IGNITE:
				return {key = ItemEffects.IGNITE, name = {pl = "Podpalenie", eng = "Ignite"}}
			break;
			case "ItemEffects.DEVASTATINGBLOW": case ItemEffects.DEVASTATINGBLOW:
				return {key = ItemEffects.DEVASTATINGBLOW, name = {pl = "Druzgoc¹ce uderzenie", eng = "Devastating blow"}}
			break;
			case "ItemEffects.MAGICTOUCH": case ItemEffects.MAGICTOUCH:
				return {key = ItemEffects.MAGICTOUCH, name = {pl = "Magiczny dotyk", eng = "Magictouch"}}
			break;	
			case "ItemEffects.VAMPIRISM": case ItemEffects.VAMPIRISM:
				return {key = ItemEffects.VAMPIRISM, name = {pl = "Wampiryzm", eng = "Vampirism"}}
			break;
			case "ItemEffects.CURSE": case ItemEffects.CURSE:
				return {key = ItemEffects.CURSE, name = {pl = "Kl¹twa", eng = "Curse"}}
			break;		
		}
		return null
	}	
	
	function addSideEffect(efekt,data){
		if(!(efekt in ItemSideEffects))
			ItemSideEffects[efekt] <- data;
	}
	
	function getSideEffect(efekt){
		if(efekt in ItemSideEffects)
			return ItemSideEffects[efekt];
			
		return {};
	}
}

class Enhancer {
	function registerBonus(data){
		if("instance" in data && "upgradelist" in data){
			if(data.instance in ItemData){
			
				if(!("amountBonuses" in ItemData[data.instance]))
					ItemData[data.instance].amountBonuses <- 0;
					
				if(!("instantBonus" in ItemData[data.instance]))
					ItemData[data.instance].instantBonus <- {name = null, id = -1};					
				
				
				for(local i = 0; i < data.upgradelist.len(); i++){
					if("instant" in data.upgradelist[i] && ItemData[data.instance].instantBonus.name == null)
						ItemData[data.instance].instantBonus.name = data.upgradelist[i].instant
				
					foreach(_id, bonus in data.upgradelist[i]){
						if(_id.tostring() != "instant"){			
							if("mode" in bonus && "value" in bonus && "offset" in bonus){
								local newObj = {
									name = _id.tostring(),
									mode = bonus.mode,
									value = bonus.value,
									offset = bonus.offset
								};
								
								if("type" in bonus)
									newObj.type <- bonus.type;
							
								ItemData[data.instance].amountBonuses++;
								
								if(ItemData[data.instance].instantBonus.name != null && ItemData[data.instance].instantBonus.id == -1 && ItemData[data.instance].instantBonus.name == _id.tostring())
									ItemData[data.instance].instantBonus.id = (ItemData[data.instance].amountBonuses).tostring()
								
								ItemData[data.instance][(ItemData[data.instance].amountBonuses).tostring()] <- clone newObj;
								
								if((data.instance).find("BUTY_1_35LVL_") != null){
									print((ItemData[data.instance].amountBonuses).tostring()+" "+_id.tostring())
								}
							}
						}
					}
				}				
			}
		}
	}

}
