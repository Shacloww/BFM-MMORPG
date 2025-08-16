types_GlobalPanel <- {}
cooldown_GlobalPanel <- {};

function add_TypesGlobalPanel(id,string){
	types_GlobalPanel[id] <- string;
	types_GlobalPanel[string] <- id;
	
	cooldown_GlobalPanel[string] <- {};
}

//Types \/

add_TypesGlobalPanel(1,"BUY");
add_TypesGlobalPanel(2,"SELL");
add_TypesGlobalPanel(3,"LEARN");
add_TypesGlobalPanel(4,"CRAFTING");
add_TypesGlobalPanel(5,"STORAGE");
add_TypesGlobalPanel(6,"CRAFT_ITEM");
add_TypesGlobalPanel(7,"STORE_GET");
add_TypesGlobalPanel(8,"STORE_SET");
add_TypesGlobalPanel(9,"EXPAND_ITEM");
add_TypesGlobalPanel(10,"TELEPORT");
add_TypesGlobalPanel(11,"SELL_APART");