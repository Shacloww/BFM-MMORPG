local levelUP = {};

class Level{
	function Add(data){
		if(data.lvl in levelUP)
			delete levelUP[data.lvl];
		
		levelUP[data.lvl] <- data.experience;	
	}

	function Get(value){
		if(value in levelUP)
			return levelUP[value];

		return -1;	
	}
	
	function Length(){
		return levelUP.len();
	}
}