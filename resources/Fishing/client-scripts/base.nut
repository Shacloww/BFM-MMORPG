/*

	Developed by: Retrok (CLIENT)
	
*/
local fishingrodline = null;
local wedka = null;
local splawik = null;
local FISHRANGE = 1000;

class fishingg {
	isOpen = false;
	isOpenCast = false;
	main = null;
	throwdistance = 0;
	isThrowFloat = false;
	spacepressed = false;
	cooldown = -1;
	
	constructor(){
		cooldown = getTickCount()
		GUI()
	}
	
	function angleCalc(angle){
		if(angle < 0)
			angle = 360 - abs(angle);	
		if(angle > 360)
			angle = angle - 360;
		
		return angle;
	}	
	
	function GUI(){
		//guiValidate.registerMenu("FISHING",this)
	
		main = {
			[0] = MyBar(32*PPI(), 74*PPI(), 20*PPI(), 1.75 * PPI(), "XP_LINE.TGA","XP_BAR.TGA"),
		};	
		
		main[0].setTxtColor(0,255,0);
	}
	
	function UpdateFishBar(value){
		main[0].updateBar(value,FISHRANGE)
	}
	
	function Cast(toggle){
		isOpenCast = toggle;
		isOpen = toggle;
		
		setFreeze(toggle);
		
		throwdistance = 0
		isThrowFloat = false;
		spacepressed = false;
		
		if(toggle){
			if(wedka == null){
				wedka = Vob("ITMI_ANGEL_2_FISCH.3DS")
				equipItem(heroId,"ITMI_NAPIERDALATOR");
				splawik = Vob(Daedalus.instance("ITMI_STECHBEITEL").visual)
				wedka.addToWorld()
				//koszyk.addToWorld()
				splawik.addToWorld()
			}
		}else{
			if(wedka != null){
				wedka.removeFromWorld()
				//koszyk.removeFromWorld()
				splawik.removeFromWorld()
				wedka = null;
				splawik = null;
			}
		}
		
		for(local i = 0; i < main.len(); i++){
			if("type" in main[i]){
				main[i].toggle(toggle);
			}else{
				main[i].visible = toggle;
			}
		}	
		Fishing.UpdateFishBar(0);
	}
	
	function IncreaseThrow(){
		if(getTickCount() >= Fishing.cooldown){
			playAni(heroId,"T_FISCHEN_STAND_2_S0");
			Fishing.cooldown = getTickCount() + 100;
		}
		
		Fishing.throwdistance += 1
	
		if(Fishing.throwdistance > FISHRANGE)
			Fishing.throwdistance = FISHRANGE;
		
		Fishing.UpdateFishBar(Fishing.throwdistance);
	}
	
	
	function onPlayerChangeWeaponMode(pid, oldWM, newWM){
		if(pid != heroId)
			return;	
	}
	
	function onMouseDown(mouseBtn){
		if(mouseBtn == MOUSE_BUTTONLEFT){
			if(Fishing != null){
				//if(Fishing.isOpen){
					local cursor = getCursorPosition();	
					if(hud.useTool != -1){
						local rod = Item.Get(getItemInstanceFromIndex(hud.useTool))
						if(rod != null){
							if("mode" in rod && rod.mode == "FISHINGROD"){
								if(Fishing.isOpen == false){
									Fishing.Cast(true)
								}
							}
						}
					}					
					
				//}
			}
		}
	}
	
	function calcPosY(y){
		local sy = y - 175
		if(y <= 50){
			
			sy = 300 - abs(sy)
			
		}else{
			sy = 175 - (y - 300) 
			print(sy)
		}
		
		return abs(sy);	
			
	}
	
	function onRender(){
		if(Fishing != null){
			if(Fishing.isOpen){
				if(!Fishing.isThrowFloat){
					if(isKeyPressed(KEY_SPACE)){
						if(!Fishing.spacepressed){
							Fishing.spacepressed = true
							
						}
					}else{
						if(Fishing.spacepressed) {
							if(Fishing.throwdistance != 0){
								Fishing.isThrowFloat = true
								Fishing.UpdateFishBar(0);
							}
							
							Fishing.spacepressed = false;
						}
					}
				}
				
				if(Fishing.spacepressed){
					Fishing.IncreaseThrow();
				}
				
				local heroPtr = getPlayerPtr(heroId)
				local heroVob = Vob(heroPtr)

				wedka.matrix = heroVob.getTrafoModelNodeToWorld("ZS_LEFTHAND")
			
				if(Fishing.isThrowFloat && Fishing.throwdistance != 0){
					
					local pos = wedka.getPosition();
					local vecForward2 = getPlayerForwardVec(heroId);
					local vecForward3 = getPlayerForwardVec(heroId);
					vecForward2 *= wedka.getRotation().x + 20
					
					local rotation = wedka.getRotation().y
					local vecForward = Vector3(sin(deg2Rad * rotation), 0, cos(deg2Rad * rotation));
					vecForward *= 25;
					drawLine3d((pos.x - (vecForward2.x)) + vecForward.x, pos.y + (this.calcPosY(wedka.getRotation().z)), (pos.z - (vecForward2.z)) + vecForward.z,pos.x + (vecForward3.x* Fishing.throwdistance), pos.y - 125, pos.z + (vecForward3.z* Fishing.throwdistance),237, 184, 123)
					splawik.setPosition(pos.x + (vecForward3.x* Fishing.throwdistance), pos.y - 125, pos.z + (vecForward3.z* Fishing.throwdistance));
					
					//print(getActFrame(heroId));
				}
			}
		}
	}
	
	function onKeyDown(key){
		if(Fishing != null){
			if(Fishing.isOpen){
				if(key == KEY_LCONTROL){
					if(Fishing.isThrowFloat)
						Fishing.Cast(false)
				}
			
				if(key == KEY_5)
					playAni(heroId,"T_FISCHEN_S0_2_STAND")
					
				if(key == KEY_6)
					playAni(heroId,"T_FISCHEN_S0_2_S1"); 

				if(key == KEY_7)
					playAni(heroId,"S_FISCHEN_S0");
					
				if(key == KEY_8)
					playAni(heroId,"T_FISCHEN_STAND_2_S0");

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
}

Fishing <- fishingg();
//addEventHandler("onMouseDown", Fishing.onMouseDown.bindenv(fishingg));
addEventHandler("onKeyDown", Fishing.onKeyDown.bindenv(fishingg));
addEventHandler("onRender", Fishing.onRender.bindenv(fishingg));
addEventHandler("onPacket", Fishing.onPacket.bindenv(fishingg));
addEventHandler("onPlayerChangeWeaponMode", Fishing.onPlayerChangeWeaponMode.bindenv(fishingg));
//addEventHandler("onStartPlay", Fishing.onStartPlay.bindenv(fishingg));