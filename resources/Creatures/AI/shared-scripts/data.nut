/*

	Developed by: Retrok

*/

class AI_Data {
	constructor(){}

	function Create(data){
		if(!("index" in data)){
			Console.debug(("instance" in data) ? "Npc with instance: "+data.instance+" don't have index" : "Npc don't have a instance and index");
			return;
		}
		
		if(data.index in AI.Preferences){
			Console.debug("Index "+data.index+" already exist in AI.Data");
			return;
		}
		
		data.CountId <- AI.Preferences.len();
		
		AI.Preferences[(data.index).toupper()] <- data;
		AI.PreferencesId[data.uid] <- (data.index).toupper();
	}
	
	function Get(index){
		if(index in AI.Preferences)
			return AI.Preferences[index];
			
		if(index in AI.PreferencesId)
			return AI.Preferences[AI.PreferencesId[index]];
	
		Console.debug("Index "+index+" does not exist in AI.Data");
		return null;
	}
	
	function GetAll(){
		return AI.Preferences;
	}
}

AI.Data <- AI_Data();