/*
 
  Developed by: Retrok
 
 
 Opcje s¹ 3 
-Powrót do najbli¿szego miasta (gracz traci 4% max expa)
-Powrót do siedziby klanu  (gracz traci od 4% do 0,5% max expa)
-Czekasz 60 sek w trakcie czekania animacja jak w singlu le¿ysz na ziemi i siê zwijasz 
w trakcie czekania regeneruj¹ siê HP I MP W tym czasie potwory ignoruj¹ gracza gracze natomiast widz¹ postêp regeneracji konaj¹cego gracza mog¹ go atakowaæ zbijaj¹c z regenerowane hp aby gracz nie by³ wstanie wstaæ (gracz nie traci nic expa)

*/
local COUNT_SETTING = 60;

class DeathPanel {

	isOpen = false;
	main = null;
	counter = -1;
	countertimer = null;

	constructor(){
		GUI();
	}
	
	function GUI(){
		main = {
			[0] = MyText(2 * PPI(),44.5 * PPI(),84 * PPI(),0,"FONT_OLD_20_WHITE_HI.TGA","00"),
			[1] = MyButton2(21 * PPI(),43 * PPI(),20 * PPI(),4 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Powrót do najbli¿szego miasta"),
			[2] = MyButton2(47 * PPI(),43 * PPI(),20 * PPI(),4 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Powrót do siedziby klanu"),
			[3] = MyButton2(34 * PPI(),49 * PPI(),20 * PPI(),4 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Powrót na arene"),
			[4] = MyText(28 * PPI(),37 * PPI(),32 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Wybierz miejsce respawnu, jeœli chcesz pozostaæ w tym samym miejscu poczekaj"),
		}
		
		main[0].setColor(255,0,0);
		main[3].setColor(226, 201, 180);
	}

	function start(togg){
		isOpen = togg;
		
		setCursorVisible(togg);
		Camera.movementEnabled = !togg;			

		if(togg){				
			setCursorPosition(8192/2, 8192/2);		
		
			//guiValidate.hideAll(); // to do
		}else{
			startCounting(false)
		}

		guiValidate.setOpen((togg) ? "DEATH" : null);

		for(local i = 0; i < main.len(); i++){
			main[i].toggle(togg);
		}
		
		local pos = getPlayerPosition(heroId);
		local area = AreaManager.CheckFromPosition(pos.x,null,pos.z);
		if(area != 1)
			main[3].toggle(false);
	}
	
	function startCounting(clear = true){
		if(deathPanel.countertimer != null)
			killTimer(deathPanel.countertimer);
			
		deathPanel.countertimer = null;
		deathPanel.counter = COUNT_SETTING;
		
		deathPanel.main[0].Update(COUNT_SETTING.tostring());

		if(clear == true){
			deathPanel.countertimer = setTimer(function(){
				deathPanel.counter = deathPanel.counter - 1;
				deathPanel.main[0].Update((deathPanel.counter).tostring());

				if(deathPanel.counter <= 0){
					deathPanel.start(false);
					DeathManager.setPlayerWounded(heroId,false)
				}
			}, 1000, 0);
		}
	}	

	function onMouseDown(mouseBtn){
		if(mouseBtn == MOUSE_BUTTONLEFT){
			if(deathPanel != null){
				if(deathPanel.isOpen){
					local cursor = getCursorPosition();
					for(local i = 0; i < deathPanel.main.len(); i++){
						if(deathPanel.main[i].type == "myButton"){
							if(deathPanel.main[i].isClick(cursor.x,cursor.y)){
								if(deathPanel.main[i] == deathPanel.main[1]){ // Near city
								
									local nearSpawn = playerController.getNearestSpawnPosition()
									setPlayerPosition(heroId,nearSpawn.x,nearSpawn.y,nearSpawn.z);
									setPlayerAngle(heroId,nearSpawn.angle);
									
									deathPanel.start(false);
									DeathManager.setPlayerWounded(heroId,false)
									
									DeathManager.clearAnim(heroId);
								}else if(deathPanel.main[i] == deathPanel.main[2]){ // Faction
									
								}else if(deathPanel.main[i] == deathPanel.main[3]){ // Arena
									local pos = getPlayerPosition(heroId);
									local area = AreaManager.CheckFromPosition(pos.x,null,pos.z);
									
									local nearSpawn = {x = -118154, y = 3100.47,z = 136178, angle = 217.467}
									if(area != false && area == 1){										
										setPlayerPosition(heroId,nearSpawn.x,nearSpawn.y,nearSpawn.z);
										setPlayerAngle(heroId,nearSpawn.angle);								
										deathPanel.start(false);
										DeathManager.setPlayerWounded(heroId,false)
										
										DeathManager.clearAnim(heroId);	
									}
								}
							}
						}
					}
				}
			}
		}
	}

	function onRender(){
		if(deathPanel != null){
			if(deathPanel.isOpen){
				local cursor = getCursorPosition();
				for(local i = 0; i < deathPanel.main.len(); i++){
					if(deathPanel.main[i].type == "myButton"){
						if(deathPanel.main[i].isClick(cursor.x,cursor.y)){
							if(deathPanel.main[i].getTexture() != "LONG_BUTTON_ON.TGA"){
								deathPanel.main[i].setTexture("LONG_BUTTON_ON.TGA")
								deathPanel.main[i].setColor(250, 221, 197);
								Sounds.Play("CHANGE_TIK");
							}
						}else{
							deathPanel.main[i].setTexture("LONG_BUTTON_OFF.TGA");
							deathPanel.main[i].setColor(226, 201, 180);
						}
					}
				}
			}
		}
	}

	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			//case PacketId.TEST:
				
			//break;
		}
	}
	
	function onPlayerWounded(pid){
		if(pid == heroId){
			deathPanel.start(true);
			deathPanel.startCounting(true);
		}
	}
}

deathPanel <- DeathPanel();
addEventHandler("onMouseDown", deathPanel.onMouseDown.bindenv(DeathPanel));
addEventHandler("onRender", deathPanel.onRender.bindenv(DeathPanel));
addEventHandler("onPacket", deathPanel.onPacket.bindenv(DeathPanel));
addEventHandler("onPlayerWounded", deathPanel.onPlayerWounded.bindenv(DeathPanel));