/*
 
  Developed by: Retrok
  
*/
local countconfig = [1,1,1];
local herbcount = 0;
local mobcount = 0;
local calc = 0;
local buildInfo = {
	[0] = MyButton2(72.5 * PPI(),(60+(2.6*0)) * PPI(),12 * PPI(),2.5 * PPI(),0,"SKILL_BAR.TGA","FONT_OLD_10_WHITE_HI.TGA","Klawisze",[167, 143, 121],0.88,0.8),
	[1] = MyButton2(72.5 * PPI(),(60+(2.6*1)) * PPI(),12 * PPI(),2.5 * PPI(),0,"SKILL_BAR.TGA","FONT_OLD_10_WHITE_HI.TGA","I / Do góry",[167, 143, 121],0.88,0.8),
	[2] = MyButton2(72.5 * PPI(),(60+(2.6*2)) * PPI(),12 * PPI(),2.5 * PPI(),0,"SKILL_BAR.TGA","FONT_OLD_10_WHITE_HI.TGA","K / Do do³u",[167, 143, 121],0.88,0.8),
	[3] = MyButton2(72.5 * PPI(),(60+(2.6*3)) * PPI(),12 * PPI(),2.5 * PPI(),0,"SKILL_BAR.TGA","FONT_OLD_10_WHITE_HI.TGA","J / Rotacja",[167, 143, 121],0.88,0.8),
	[4] = MyButton2(72.5 * PPI(),(60+(2.6*4)) * PPI(),12 * PPI(),2.5 * PPI(),0,"SKILL_BAR.TGA","FONT_OLD_10_WHITE_HI.TGA","L / Rotacja",[167, 143, 121],0.88,0.8),
	[5] = MyButton2(72.5 * PPI(),(60+(2.6*5)) * PPI(),12 * PPI(),2.5 * PPI(),0,"SKILL_BAR.TGA","FONT_OLD_10_WHITE_HI.TGA","U / Rotacja",[167, 143, 121],0.88,0.8),
	[6] = MyButton2(72.5 * PPI(),(60+(2.6*6)) * PPI(),12 * PPI(),2.5 * PPI(),0,"SKILL_BAR.TGA","FONT_OLD_10_WHITE_HI.TGA","O / Rotacja",[167, 143, 121],0.88,0.8),
	[7] = MyButton2(72.5 * PPI(),(60+(2.6*7)) * PPI(),12 * PPI(),2.5 * PPI(),0,"SKILL_BAR.TGA","FONT_OLD_10_WHITE_HI.TGA","+ / Przybli¿",[167, 143, 121],0.88,0.8),
	[8] = MyButton2(72.5 * PPI(),(60+(2.6*8)) * PPI(),12 * PPI(),2.5 * PPI(),0,"SKILL_BAR.TGA","FONT_OLD_10_WHITE_HI.TGA","- / Oddal",[167, 143, 121],0.88,0.8),
}

local Build = {
	distance = 200,
	moveDistance = 10,
	
	udDistance = 0,
	rot1Distance = 0,
	rot2Distance = 0,
	
	dist_ance = 0,
}

function getPlayerForwardVec(pid){
    local angle = getPlayerAngle(heroId)    
    return Vector3(sin(deg2Rad * angle), 0, cos(deg2Rad * angle))
}

function getCameraForwardVec(){
    local rotation = Camera.getRotation()
    return Vector3(cos(deg2Rad * rotation.x) * sin(deg2Rad * rotation.y), sin(deg2Rad * rotation.x), cos(deg2Rad * rotation.x) * cos(deg2Rad * rotation.y))
}

local npc = null;

function addPrevNpc(){
	if(npc != null)
		destroyNpc(npc);
	npc = createNpc("Test");
	spawnNpc(npc);
	setPlayerInstance(npc,"WOLF");
	setPlayerCollision(npc, false);
}

function removePrevNpc(){
	if(npc != null){
		unspawnNpc(npc);
		destroyNpc(npc);
	}
	npc = null;
}

function addPrevNpc1(){
	if(npc != null)
		destroyNpc(npc);
	npc = createNpc("");
	spawnNpc(npc);
	setPlayerInstance(npc,creatureAdd.instance);
	setPlayerCollision(npc, false);
}

class CreatureAdd {
	isOpen = false;
	
	vob = Vob("");
	id = [1,1,1];
	instance = "WOLF"
	index = "";
	Cooldown = false;
	Mode = 0;
	furnishingMode = null;
	Text1 = MyButton2(27 * PPI(),10 * PPI(),32 * PPI(),3 * PPI(),0,"THIN_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","Wilk");
	Text2 = MyButton2(27 * PPI(),14 * PPI(),32 * PPI(),3 * PPI(),0,"THIN_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","");
	Text3 = MyButton2(27 * PPI(),18 * PPI(),32 * PPI(),3 * PPI(),0,"THIN_FRAME.TGA","FONT_OLD_10_WHITE_HI.TGA","");
	
	constructor(){
		guiValidate.registerMenu("ACP_CREATUREADD",this)
	}
	
	function start(toggle,furnishingdata = false){
		if(toggle){
			if(furnishingdata == false){
				if(Mode == 0){ // Npc
					addPrevNpc()
					
					local packet = Packet(PacketId.ADMIN_SHOWDATA);
					packet.writeInt32(id[0])
					packet.writeInt8(0);
					packet.send(RELIABLE);
				}else if(Mode == 1){ // Herbs
					vob.addToWorld();
					vob.visual = "";
				
					local packet = Packet(PacketId.ADMIN_SHOWDATA);
					packet.writeInt32(id[1])
					packet.writeInt8(1);
					packet.send(RELIABLE);
				}else if(Mode == 2){ // Ores
					vob.addToWorld();
					vob.visual = "";
				
					local packet = Packet(PacketId.ADMIN_SHOWDATA);
					packet.writeInt32(id[2])
					packet.writeInt8(2);
					packet.send(RELIABLE);
					
					buildinformation(true);
				}
			
				Text1.toggle(true);
				Text2.toggle(true);
				Text3.toggle(true);
				Cooldown = false;
			}else{
				creatureAdd.Mode = 2
				vob.addToWorld();
				print(furnishingdata.model);
				vob.visual = furnishingdata.model;	
				furnishingMode = furnishingdata.instance;		
				buildinformation(true);
			}
			isOpen = true;
			
			guiValidate.setOpen("ADMIN_CREATOR");
			
			Build.udDistance = 0;
			Build.rot1Distance = 0;
			Build.rot2Distance = 0;
			Build.dist_ance = 0;
		}else{
			removePrevNpc();
			vob.removeFromWorld();
			herbcount = 0;
			mobcount = 0;
			isOpen = false;
			Text1.toggle(false);
			Text2.toggle(false);
			Text3.toggle(false);
			Cooldown = false;
			buildinformation(false);
			
			guiValidate.setOpen(null);
			Build.udDistance = 0;
			Build.rot1Distance = 0;
			Build.rot2Distance = 0;
			Build.dist_ance = 0;
			furnishingMode = null;
			
			furnishing.Clear()
		}
	}
	
	function buildinformation(toggle){
		if(toggle){
			for(local i = 0; i < buildInfo.len(); i++){
				buildInfo[i].toggle(true);
				buildInfo[i].setAlphaTxt(150)
			}		
		}else{
			for(local i = 0; i < buildInfo.len(); i++){
				buildInfo[i].toggle(false);
			}			
		}
	}
	
	function next(){
		id[Mode]++;
	
		if(id[Mode] > countconfig[Mode])
			id[Mode] = 0;
	
		local packet = Packet(PacketId.ADMIN_SHOWDATA);
		packet.writeInt32(id[Mode])
		packet.writeInt8(Mode)
		packet.send(RELIABLE);	
	}
	
	function back(){
		id[Mode] = id[Mode] - 1;
		
		if(id[Mode] <= -1)
			id[Mode] = countconfig[Mode];
	
		local packet = Packet(PacketId.ADMIN_SHOWDATA);
		packet.writeInt32(id[Mode])
		packet.writeInt8(Mode)
		packet.send(RELIABLE);	
	}
	
	function add(){
			
		if(Cooldown){
			Chat.printPlayer(heroId, 255, 255, 255, "Cooldown!!!")
			return;
		}
		if(creatureAdd.furnishingMode == null){
			if(index == "")
				return;
			
			if(Mode == 0){
				local pos = getPlayerPosition(npc)
				local packet = Packet(PacketId.ADMIN_ADDCREATURE);
				packet.writeFloat(pos.x)
				packet.writeFloat(pos.y)
				packet.writeFloat(pos.z)
				packet.writeFloat(getPlayerAngle(npc))
				packet.writeString(index);
				packet.send(RELIABLE);
				unspawnNpc(npc);
				npc = null;
			}else if(Mode == 1){
				local pos = vob.getPosition()
				local packet = Packet(PacketId.ADMIN_ADDHERB);
				packet.writeFloat(pos.x)
				packet.writeFloat(pos.y)
				packet.writeFloat(pos.z)
				packet.writeString(index);
				packet.send(RELIABLE);			
				vob.visual = ""
			}else if(Mode == 2){
				local pos = vob.getPosition()
				local rot = vob.getRotation()
				local packet = Packet(PacketId.ADMIN_ADDORE);
				packet.writeFloat(pos.x)
				packet.writeFloat(pos.y)
				packet.writeFloat(pos.z)
				packet.writeFloat(rot.x)
				packet.writeFloat(rot.y)
				packet.writeFloat(rot.z)
				packet.writeString(index);
				packet.send(RELIABLE);			
				vob.visual = ""
			}
		}else{
			local pos = vob.getPosition()
			local rot = vob.getRotation()
			local packet = Packet(PacketId.FURNISHING_ADD);
			packet.writeFloat(pos.x)
			packet.writeFloat(pos.y)
			packet.writeFloat(pos.z)
			packet.writeFloat(rot.x)
			packet.writeFloat(rot.y)
			packet.writeFloat(rot.z)
			packet.writeInt32(Daedalus.index(creatureAdd.furnishingMode));
			packet.send(RELIABLE);
			vob.visual = ""		
			creatureAdd.start(false)
			
			furnishing.Clear()
		}
		
		Cooldown = true;
		local start = setTimer(clearCooldown, 500, 1);
		
	}
	
	function clearCooldown(){
		if(creatureAdd.Mode == 0){
			addPrevNpc1();
		}else if(creatureAdd.Mode == 1 || creatureAdd.Mode == 2){
			creatureAdd.vob.visual = creatureAdd.instance;
		}
		creatureAdd.Cooldown = false;
	}
}

creatureAdd <- CreatureAdd();

addEventHandler("onInit", function(){
	//enableEvent_RenderFocus(true);
});
/*
addEventHandler("onRenderFocus", function(type, id, xz, yz, name){
		local pos = getPlayerPosition(id);
		
		local posScreen = Camera.project(pos.x, pos.y,  pos.z)
		
		calc = yz - any(posScreen.y)

	local position = Camera.getPosition()
	local direction = Camera.vobMatrix.getAtVector()

	local report = GameWorld.traceRayNearestHit(position, direction * 5000, TRACERAY_POLY_NORMAL)

	if(report) {
	   vob.setPosition(report.intersect.x, report.intersect.y, report.intersect.z)

	}
});
*/
addEventHandler("onRender", function(){
	if(creatureAdd != null){
        if(creatureAdd.isOpen){
			if(!creatureAdd.Cooldown){
				local playerPosition = getPlayerPosition(heroId);
				local vecForward = getPlayerForwardVec(heroId);
				
				if(creatureAdd.Mode == 0){
					if(npc != null){
						vecForward *= 400;
					
						setPlayerPosition(npc,playerPosition.x + vecForward.x, playerPosition.y, playerPosition.z + vecForward.z);
						local npcPosition = getPlayerPosition(npc);
						local angle = getVectorAngle(npcPosition.x, npcPosition.z, playerPosition.x, playerPosition.z)
						
						setPlayerAngle(npc,angle);
						
						setPlayerOnFloor(npc);
					}
				}else if(creatureAdd.Mode == 1){
					vecForward *= 300;
					creatureAdd.vob.setPosition(playerPosition.x + vecForward.x, playerPosition.y, playerPosition.z + vecForward.z);
					creatureAdd.vob.floor();
				}else if(creatureAdd.Mode == 2){ //Ores do przerobienia
					vecForward *= (Build.distance + Build.dist_ance);
					creatureAdd.vob.setPosition(playerPosition.x + vecForward.x, playerPosition.y + Build.udDistance, playerPosition.z + vecForward.z);					
					local angle = getPlayerAngle(heroId) - 180;
					creatureAdd.vob.setRotation(Build.rot1Distance,  angle, Build.rot2Distance);
				}
			}
		}
	}
});

function openCreatureAdd(){
	creatureAdd.start(true);
}

addEventHandler("onKeyDown", function(key){
	if(creatureAdd != null){
		if(key == KEY_F12){
			if(Player.LogedIn){
				if(guiValidate.getOpen() == "ADMIN_CREATOR" || guiValidate.getOpen() == null){
					if(creatureAdd.isOpen){
						creatureAdd.start(false)
					}else{
						local packet = Packet(PacketId.ACP_OPENF12)
						packet.send(RELIABLE);
					}
				}
			}
		}
		if(creatureAdd.isOpen){
			if(key == KEY_Y){
				local visualik = Daedalus.instance(creatureAdd.index).visual
			
				Chat.printPlayer(heroId, 0, 255, 255, "Dodano wielkosc !!!")
				local packet = Packet(PacketId.SENDHEIGH)
				packet.writeInt32(calc);
				packet.writeString(visualik);
				packet.send(RELIABLE);
			}		
		
			switch (key){	
				case KEY_COMMA:
					if(creatureAdd.furnishingMode == null)
						creatureAdd.next();
				break;
				case KEY_PERIOD:
					if(creatureAdd.furnishingMode == null)
						creatureAdd.back();
				break;
				case KEY_RETURN:
					creatureAdd.add();
				break;
				case KEY_8:
					if(creatureAdd.furnishingMode == null){
						if(!creatureAdd.Cooldown){
							creatureAdd.Mode = 2
							if(npc != null)
								unspawnNpc(npc);
							npc = null;
							creatureAdd.vob.removeFromWorld();
							creatureAdd.start(true);
							creatureAdd.buildinformation(true);
						}
					}
				break;
				case KEY_9:
					if(creatureAdd.furnishingMode == null){
						if(!creatureAdd.Cooldown){
							creatureAdd.Mode = 0
							if(npc != null)
								unspawnNpc(npc);
							npc = null;
							creatureAdd.vob.removeFromWorld();
							creatureAdd.start(true);
							creatureAdd.buildinformation(false);
						}
					}
				break;
				case KEY_0:
					if(creatureAdd.furnishingMode == null){
						if(!creatureAdd.Cooldown){
							creatureAdd.Mode = 1
							if(npc != null)
								unspawnNpc(npc);
							npc = null;
							creatureAdd.vob.removeFromWorld();
							creatureAdd.start(true);
							creatureAdd.buildinformation(false);
						}
					}
				break;				
			}
			
			if(creatureAdd.Mode == 2){
				switch(key){
					case KEY_I:
						cancelEvent();
						Build.udDistance += Build.moveDistance;
					break;
					
					case KEY_K:
						cancelEvent();
						Build.udDistance -= Build.moveDistance;
					break;
					
					case KEY_J:
						cancelEvent();
						Build.rot1Distance += Build.moveDistance / 3;
					break;
					
					case KEY_L:
						cancelEvent();
						Build.rot1Distance -= Build.moveDistance / 3;
					break;
					
					case KEY_U:
						cancelEvent();
						Build.rot2Distance += Build.moveDistance / 3;
					break;
					
					case KEY_O:
						cancelEvent();
						Build.rot2Distance -= Build.moveDistance / 3;
					break;
					
					case KEY_EQUALS:
						cancelEvent();
						Build.dist_ance += Build.moveDistance / 2;
					break;			
					
					case KEY_MINUS:
						cancelEvent();
						Build.dist_ance -= Build.moveDistance / 2;
					break;
				}
			}
		}
	}
});
addEventHandler("onPacket", function(packet){
  local packetId = packet.readId()
    switch(packetId){
		case PacketId.ADMIN_SHOWCREATURE:
			local inst = packet.readString();
			local ind = packet.readString();
			local names = packet.readString();
			creatureAdd.instance = inst;
			if(creatureAdd.isOpen){
				if(creatureAdd.Mode == 0){
					creatureAdd.index = ind;
				
					setPlayerInstance(npc,inst);
					
					mobcount = names;
					creatureAdd.Text1.Update("Nazwa: "+mobcount+" || ILOŒÆ: "+mobcount)
					creatureAdd.Text1.setTxtColor(70, 212, 70)
					creatureAdd.Text1.toggle(true);
					
					local packet = Packet(PacketId.ADMIN_GETMOBCOUNT)
					packet.writeString(ind);
					packet.send(RELIABLE);					
					
					creatureAdd.Text2.Update("Instancja: "+inst)
					creatureAdd.Text2.setTxtColor(255, 0, 0)
					creatureAdd.Text2.toggle(true);
					
					creatureAdd.Text3.Update("Index: "+ind)
					creatureAdd.Text3.setTxtColor(0, 212, 0)
					creatureAdd.Text3.toggle(true);
				}else if(creatureAdd.Mode == 1){
					herbcount = 0;
				
					if(Daedalus.index(names) == -1){
						creatureAdd.Text1.Update("Instancja: "+names+" nie istnieje w data.xml lub addonie")
						creatureAdd.Text1.setTxtColor(70, 212, 70)
						creatureAdd.Text1.toggle(true);						
						return;
					}
				
					creatureAdd.index = names;
					creatureAdd.vob.visual = Daedalus.instance(names).visual;
					creatureAdd.Text1.Update("KOD: "+names+" || ILOŒÆ: "+ herbcount)
					
					local packet = Packet(PacketId.ADMIN_GETHERBCOUNT)
					packet.writeString(names);
					packet.send(RELIABLE);
					
					creatureAdd.Text1.setTxtColor(70, 212, 70)
					creatureAdd.Text1.toggle(true);
					
					creatureAdd.Text2.Update("Nazwa: "+ Daedalus.instance(names).name)
					creatureAdd.Text2.setTxtColor(255, 0, 0)
					creatureAdd.Text2.toggle(true);
					
					creatureAdd.Text3.Update("Cooldown: "+ind)
					creatureAdd.Text3.setTxtColor(0, 212, 0)
					creatureAdd.Text3.toggle(true);
				}else if(creatureAdd.Mode == 2){
					creatureAdd.index = names;
					creatureAdd.vob.visual = inst;
					
					creatureAdd.Text1.Update("Nazwa: "+names+" || ILOŒÆ: "+ Ores.getOreSum(names))
					creatureAdd.Text1.setTxtColor(70, 212, 70)
					creatureAdd.Text1.toggle(true);
					
					creatureAdd.Text2.Update("Model: "+ inst)
					creatureAdd.Text2.setTxtColor(255, 0, 0)
					creatureAdd.Text2.toggle(true);
					
					creatureAdd.Text3.Update("Cooldown: "+ind)
					creatureAdd.Text3.setTxtColor(0, 212, 0)
					creatureAdd.Text3.toggle(true);
				}
			}
		break;
		case PacketId.ADMIN_UPDATECOUNT:
			local creatures = packet.readInt32();
			local herbs = packet.readInt32();
			local ores = packet.readInt32();
			countconfig[0] = creatures;
			countconfig[1] = herbs;
			countconfig[2] = ores;
		break;
		case PacketId.ADMIN_SENDHERBCOUNT:
			local inst = packet.readString();
			local count = packet.readInt32();
			herbcount = count;
			creatureAdd.Text1.Update("KOD: "+inst+" || ILOŒÆ: "+ count)
		break;
		case PacketId.ADMIN_SENDMOBCOUNT:
			local count = packet.readInt32();
			creatureAdd.Text1.Update("KOD: "+mobcount+" || ILOŒÆ: "+ count)
		break;		
		case PacketId.ACP_OPENF12_ACCEPT:
			openCreatureAdd();
		break;
	}
});



