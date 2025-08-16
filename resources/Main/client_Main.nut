class Main {
	function refreshInterface(lobby = true){
		if(lobby){
			lobbyPanel.GUI();
		}
		loginPanel.GUI();
		escapePanel.GUI();
		taskLog.clear()
		escapePanel.GUI();
		hud.toggle(false);
		playerStructure.clearFoodBonus();
		playerStructure.clearLogedIn();
		
		Chat.toggle(false);
		
		Faction.ClearData("ALL");
		
		ItemGround.Refresh()		
	}
}

local draw = null;
local draw1 = null;
addEventHandler("onInit", function(){

	print("Welcome in Battle for Myrtana!");
	
	//Initialize sound list
	Sounds.Add("CHANGE_TIK","INV_CHANGE.WAV");
	Sounds.Add("OPEN_TIK","INV_OPEN.WAV");
	Sounds.Add("CLOSE_TIK","INV_CLOSE.WAV");
	Sounds.Add("SWORD_LOBBY","SWORD_DRAW_01.WAV");
	Sounds.Add("CANT_EQUIPITEM","EXTRO_TEMPEL_14_02.WAV");
	Sounds.Add("OPEN_MAP","PAPERHANDLE.WAV");
	Sounds.Add("SOUNDTRACK","SHERGAR.WAV",true);
	Sounds.Volume("SOUNDTRACK",0.35)
	
	Sounds.Add("LVLUP","LEVELUP.WAV");
	Sounds.Volume("LVLUP",0.5);
	//End Initialize sound list
	
	enableEvent_Render(true);
	clearMultiplayerMessages();
	loginPanel.start(1,true);
	if(LocalStorage.getItem("option_Soundtrack") == null || LocalStorage.getItem("option_Soundtrack") == true)
		Sounds.Play("SOUNDTRACK");
		
	if(LocalStorage.getItem("option_HudbarVisible") == null || LocalStorage.getItem("option_HudbarVisible") == true)
		hud.setVis(true)
		
	//if(LocalStorage.getItem("option_ChatVisible") == null || LocalStorage.getItem("option_ChatVisible") == true)
		//Chat.setVisible(false)		
}); 

local onparade = true;
//local unstuckJumpTimer = null;
addEventHandler("onCommand", function(cmd, param){
	switch (cmd)
	{
		//case "parade":
		//	(onparade == true) ? onparade = false : onparade = true;
		//break

		//case "freecm":
		//	enableFreeCam(!isFreeCamEnabled())
		//break;
		
		case "camerapos":
			local pos = Camera.getPosition();
			

			setClipboardText("X: "+pos.x+" Y: "+pos.y+" Z: "+pos.z+" ANGLE: "+getPlayerAngle(heroId))
			Chat.printText(150, 150, 150, "Zapisano pozycje kamery do schowka","L");
		break;
		

		break;		
		case "playerpos":
			local pos = getPlayerPosition(heroId);

			setClipboardText("X: "+pos.x+" Y: "+pos.y+" Z: "+pos.z+" ANGLE: "+getPlayerAngle(heroId))
			
			Chat.printText(150, 150, 150, "Zapisano pozycje gracza do schowka","L");
		break;		
		
		case "stuck":
			if(guiValidate.getOpen() == null || guiValidate.getOpen() == "CHAT"){
				//if(unstuckJumpTimer == null){
					//local pos = getPlayerPosition(heroId);
					//setPlayerPosition(heroId,pos.x,pos.y+50,pos.z)
					playAni(heroId,"T_ODSKOK");			
					
				//}	
			}
			Chat.printText(222, 9, 211, "Lecê, bo chcê! Lecê, bo ¿ycie jest z³e...","L");
		break;
	}	
});
/*
addEventHandler("onConsole", function(cmd, param){
	eventValue(CONSOLE_COMMAND_FOUND)
	switch (cmd)
	{
		case "tesp":
			local pos = getPlayerPosition(heroId);
			local posScreen = Camera.project(pos.x, pos.y,  pos.z)
			print(posScreen.x+" "+posScreen.y);
		break
		
		default:
			print("Command does not exist");
		break;
	}
});
*/