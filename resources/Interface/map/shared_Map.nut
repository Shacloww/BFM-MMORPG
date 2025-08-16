/*

	Developed by: Retrok

*/
local bliplist = {}


class Blip {
	function Add(data){
		if(data.index in bliplist){
			delete bliplist[data.index];
		}
		
		if(data.index == 1)
			return;
		
		bliplist[data.index] <- data;
	}
	
	function Get(index){
		if(index in bliplist)
			return bliplist[index];
	
		return null;
	}
	
	function GetAll(){
		return bliplist;
	}
}