/*
	
	Developed by Retrok
	
*/ 

//Parametry do bazy danych
Item.addParameter("Crystals");
Item.addParameter("Owner");

//Efekty
Item.addSideEffect("effect.POISON",{
    event = function(pid){ // Wykonywanie jakiejœ funkcji...
		Cmd_TeleportArea(pid, "TP_1")
		
		Inventory.hide(pid);
    }
});

Item.addSideEffect("effect.TP",{
	event = function(pid){ // Wykonywanie jakiejœ funkcji...
		Cmd_TeleportArea(pid, "TP_1")
	
		Inventory.hide(pid);
	}
});