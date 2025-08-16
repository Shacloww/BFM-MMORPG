/*

	Developed by Retrok
	
*/

class _Furnishing{
	isOpen = false;
	iteminstance = "";

	constructor(){}

	function Start(item){
		isOpen = !isOpen;
		
		if(item == iteminstance && isOpen)
			isOpen = false;
					
		if(isOpen){
			iteminstance = item
			
			local it = Item.Get(item)
			if(it != null){
				local modelname = ("modelname" in it) ? it.modelname : "";
				inventory.start(false)
				creatureAdd.start(true,{model = modelname, instance = item})
			}
		}else{
			creatureAdd.start(false)
			iteminstance = ""
		}
	}
	
	function Clear(){
		this.iteminstance = ""
		this.isOpen = false;
	}
}

furnishing <- _Furnishing();