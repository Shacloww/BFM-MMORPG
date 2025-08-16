/*

	Developed by: Retrok

*/
local dataWaypaths = {};

class AI_Waypaths {
	constructor(){}

	function Create(data){
		if(!("index" in data)){
			Console.debug("Some waypath is don't have Index")
			return;
		}
		
		if(data.index in dataWaypaths){
			Console.debug("Index "+data.index+" already exist in AI.Waypaths");
			return;
		}
		
		dataWaypaths[data.index] <- data;
	}
	
	function Get(index){
		if(index in dataWaypaths)
			return dataWaypaths[index];
	
		Console.debug("Index "+index+" does not exist in AI.Waypaths");
		return null;
	}
	
	function GetAll(){
		return dataWaypaths;
	}	
}

AI.Waypaths <- AI_Waypaths();