/*
Config.Creature_AnimBasic <- [
	"T_NO",
	"T_YES",
]
print(getKeyDesc(hotKeys.key_trade));
Config.Creature_ButtonInteractBasic <- [
	(" - Handel").tostring(), 
]
*/

class AI_Interact {
	constructor(){}

	function Add(data){
		if(!("identifier" in data)){
			Console.debug("CO TY KURWA ODPIERDALASZ, BRAK IDENTYFIKATORA W ARKUSZU INTERAKCJI!!");
			return;
		}
		
		if(data.identifier in AI.Interacts){
			delete AI.Interacts[data.identifier];
		}
		
		if("dlgbasic" in data){
			foreach(id, datas in data.dlgbasic){
												
				if(datas.len() == 1){	
					data.dlgbasic.remove(id);
					//print(datas.len());			
				}
			}
		}
		
		AI.Interacts[data.identifier] <- data;
	}
	
	function Get(identifier,instance = null){
		if(identifier in AI.Interacts)
			return AI.Interacts[identifier];
			
		if(instance != null && instance in AI.Interacts)
			return AI.Interacts[instance];
		
	
		return null;
	}

	function GetDialogId(identifier,name){
		if(identifier in AI.Interacts){
			foreach(id, data in AI.Interacts[identifier].dlgbasic){
				if("type" in data && name == data.type){
					return id;
				}
			}	
		}
		return null;
	}
	
	function addDialogContent(identifier,name,data, typOne = null, typTwo = "Dialog"){
		if(identifier in AI.Interacts){
			foreach(id, content in AI.Interacts[identifier].dlgbasic){
				if("type" in content && name == content.type){
					if(typTwo == null && typOne != null){
						content[typOne]  <- data;
						return;
					}				
				
					typOne = (typOne == null) ? "event" : typOne;
				
					content[typOne][typTwo] <- data;
				}
			}	
		}	
	}
}
AI.Interact <- AI_Interact();