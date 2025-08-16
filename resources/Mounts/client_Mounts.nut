/*
	Developed by: Retrok
*/
local mountList = {};
local mountId = {};
local firstone = false;
class Mount {
	isRide = false;
	tickTime = time();
	keyPressed = {
		up = false,
		down = time(),
		jump = time(),
		fight = false,
	};
	
	constructor(){}
	
	function start(val){
		if(isRide == val)
			return;
	
		isRide = val
	}
	
	function addRider(pid,npcId){
		if(pid in mountList || npcId in mountId)
			return;
			
		if(pid == heroId)
			mount.start(true);
		
		mountList[pid] <- {
			pid = pid,
			indexPalfrey = AI.GetIndex(npcId),
			npcId = npcId,
			orgY = getPlayerPosition(npcId).y,
			first = false,
		}
	
		mountId[npcId] <- pid;
		
		setPlayerCollision(npcId, false);
		setPlayerCollision(pid, false);
		enablePlayerInterpolation(pid,false);
		enablePlayerInterpolation(npcId,false);
		
		Console.debug("Player start riding: "+pid);
	}

	function removeRider(pid){
		if(pid in mountList){
			if(pid == heroId)
				mount.start(false);
				
			local npcId = mountList[pid].npcId;		
				
			setPlayerCollision(npcId, true);
			setPlayerCollision(pid, true);
			enablePlayerInterpolation(pid,true);
			enablePlayerInterpolation(npcId,true);
			
			if(npcId in mountId)
				delete mountId[npcId]
				
			delete mountList[pid];
			
			Console.debug("Player stop riding: "+pid);
		}
	}
	
	function getRider(pid = null){
		if(pid == null){
			return mountList
		}else{
			if(pid in mountList)
				return mountList[pid];
		}
		
		return null
	}
	
	function isCreatureRide(id){
		local result = false;
		if(id in mountId && mountId[id] in mountList){
			if(isPlayerStreamed(mountList[mountId[id]].pid))
				result = true;
		}
	
		return result;
	}

	function onMouseDown(mouseBtn){
		if(mount != null){
		}
	}
	
	function onRender(){
		if(mount != null){
			foreach(id,data in mountList){
				if(isPlayerStreamed(id)){
					local height = getHeightObject(getPlayerInstance(data.npcId)) - 53
					
					local posMount = getPlayerPosition(data.npcId);	
					
					
					
					//if(id == heroId){
						data.orgY = posMount.y;
						setPlayerPosition(id, posMount.x, (posMount.y + height), posMount.z);	
						
					//}
					local posPlayer = getPlayerPosition(id);
					if(data.first == false){
						setPlayerPosition(data.npcId,posPlayer.x, getPlayerPosition(data.npcId).y, posPlayer.z)
						data.first = true;
					}
					
					setPlayerAngle(data.npcId, getPlayerAngle(id), false)	

					if(id == heroId){
						if(isKeyPressed(KEY_UP) || isKeyPressed(KEY_W)){
							if(!isKeyPressed(KEY_LCONTROL)){
								if(!mount.keyPressed.up){
									mount.sendKeyAction(data.npcId,1,true); //Key 1 = up
									 
									mount.keyPressed.up = true;
									//continue;
								}
							}
						}else{
							if(mount.keyPressed.up){	
								mount.sendKeyAction(data.npcId,1, false); //Key 1 = up	

								mount.keyPressed.up = false;
								
								//continue;	
							}
						}
						if(isKeyPressed(KEY_DOWN) || isKeyPressed(KEY_S)){
							if(time() >= mount.keyPressed.down){
								mount.sendKeyAction(data.npcId,3,true); //Key 2 = wsteczny!
								
								mount.keyPressed.down = time() + 2;
								//continue;	
							}						
						}
						
						if(isKeyPressed(KEY_LMENU)){
							if(time() >= mount.keyPressed.jump){
								cancelEvent();
								mount.sendKeyAction(data.npcId,2,true); //Key 2 = jump
								
								mount.keyPressed.jump = time() + 2;
								//continue;	
							}
						}	
						if(isKeyPressed(KEY_SPACE)){
							setPlayerWeaponMode(heroId,3);
						}
					}
				}
			}
		}
	}
	
	function runAction(npcId,animId,toggle){
		local anim = "";
	
		if(toggle){
			if(animId == 1)
				anim = "T_FISTRUN_2_FISTRUNL"
			if(animId == 2)
				anim = "T_STAND_2_JUMP"	
			if(animId == 3)
				anim = "T_FISTPARADEJUMPB";
		}else{
			if(animId == 1)
				anim = "S_FISTRUN"
		}
		
		if(anim == null && anim == "")
			return;	

		playAni(npcId,anim);
	}
	
	function sendKeyAction(npcId,animId,valbool){
		local packet = Packet(PacketId.MOUNTS_KEYACTION)
		packet.writeInt32(npcId);
		packet.writeInt8(animId);
		packet.writeBool(valbool);
		packet.send(RELIABLE_ORDERED)
	}

	function onPacket(packet){
		local packetId = packet.readId();
		switch(packetId){
			case PacketId.MOUNTS_ADDRIDER:
				mount.addRider(packet.readInt16(),packet.readInt32());
			break;			
			case PacketId.MOUNTS_REMOVERIDER:
				mount.removeRider(packet.readInt16());
			break;	
			case PacketId.MOUNTS_RUNACTION:
				mount.runAction(packet.readInt32(),packet.readInt8(),packet.readBool());
			break;
		}
	}
	
	function onAnim(anim){
		if(this.isCreatureRide(heroId) != false){
			if(anim == "S_FALLDN")
				cancelEvent();
		}
	}
	
	function onCommand(cmd, param){
		switch (cmd)
		{
			case "ride":
				local focu = getFocusNpc();
				if(focu != -1){
					local packet = Packet(PacketId.STARTRIDETEST);
					packet.writeInt32(focu)
					packet.send(RELIABLE);
				}
			break
		}	
	}	
}

mount <- Mount();
addEventHandler("onPacket", mount.onPacket.bindenv(Mount));
addEventHandler("onRender", mount.onRender.bindenv(Mount));
addEventHandler("onMouseDown", mount.onMouseDown.bindenv(Mount));
addEventHandler("onCommand", mount.onCommand.bindenv(Mount));
addEventHandler("onAnim", mount.onAnim.bindenv(Mount));