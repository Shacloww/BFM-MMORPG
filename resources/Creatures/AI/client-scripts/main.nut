/*

	Developed by: Retrok

*/

class AI_Main {
	constructor(){}

	function onPlayerCreate(pid){
		if(pid >= getMaxSlots()){
			local child_params = AI.Data.Get(AI.GetIndex(pid));
			local position = getPlayerPosition(pid);
			if(child_params != null){	
				local _native = ("typesync" in child_params) ? child_params.typesync : true;
				Head.Add({
					model = ("instance" in child_params) ? child_params.instance : "",
					id = pid,
					world = getWorld(),
					name = (Player.Lang == "PL") ? child_params.name.polish : child_params.name.english,
					lvl = ("level" in child_params) ? child_params.level : 1,
					logo = ("logo" in child_params) ? child_params.logo : "",
					suffix = "P",
					distance = 3500,
					position = {x = position.x, y = position.y, z = position.z},
					color = ("color" in child_params) ? child_params.color : [255,255,255],
					native = _native,
				});	
			}
		}
	}
	
	function setNpcNative(pid, tid){
		Head.updateNative("P_"+pid, tid)
	}
	
	function onPlayerDestroy(pid){
		if(pid >= getMaxSlots()){
			Head.Remove("P_"+pid);
		}
		if(pid in PlayerSpawnList)
			delete PlayerSpawnList[pid];
	}
	
	function onPlayerSpawn(pid){
		local pos = getPlayerPosition(pid);
		Head.updatePosition("P_"+pid,pos)
		local child_params = AI.Data.Get(AI.GetIndex(pid));
		if(child_params != null){
			local _native = ("typesync" in child_params) ? child_params.typesync : true;
			if(_native != true){
				local native = Head.getNative(pid)
				if(native != true && native == heroId){	
					setPlayerInstance(pid,child_params.instance);
				}else{
					setPlayerInstance(pid,"PC_BFM");	
					setPlayerPosition(pid,-26765, 6322, 47082)
				}
			}		
		}

		if(!(pid in PlayerSpawnList))
			PlayerSpawnList[pid] <- {spawned = true};
		
		if(pid >= getMaxSlots()){
			local packet = Packet(PacketId.NPC_ATTACHED);
			packet.writeInt16(pid);
			packet.send(RELIABLE);	
			
			questionMarks.Check(pid,"NPC")
		}
	}
	
	function onPlayerUnspawn(pid){
		if(pid >= getMaxSlots()){
		
			if(pid in PlayerSpawnList)
				delete PlayerSpawnList[pid];		
		
			local packet = Packet(PacketId.NPC_DEATTACHED);
			packet.writeInt16(pid);
			packet.send(RELIABLE);
		}
	}
	
	function updateNpcHealth(npcid,value){
		local hp = getPlayerHealth(npcid)
		setPlayerHealth(npcid, hp - value);
	
		attackPlayerWithEffect(heroId, npcid, 0, value, false, 0, "")
	}
	
	function onPacket(packet){
		local packetId = packet.readId()
		switch(packetId){
			case PacketId.NPCMESSAGE:
				this.Message(packet.readInt32(),packet.readString(),packet.readInt8(),packet.readUInt8());
			break;
			case PacketId.NPC_SENDNATIVE:
				this.setNpcNative(packet.readInt32(), heroId)
			break;
			case PacketId.SKILL_UPDATEHEALTH:
				this.updateNpcHealth(packet.readInt32(),packet.readInt32());
			break;
		}	
	}
	
	function Message(npcid,index,dialogId,typeDialog){
		local dialogLangId = (Player.Lang == "PL") ? 0 : 4;
		
		try {index = index.tointeger()}catch (err) {}		
		
		local interact = AI.Interact.Get(index);
		
		local dialogsound = null;
		local distance = null;
		
		if(guiValidate.getOpen() != "CHAT" && guiValidate.getOpen() != "HUD"){
			if(interact != null){
				switch(typeDialog){
					case TypeDialog.dlgwarn:
						Head.addToPopup("P_"+npcid, interact.dlgwarn.Dialog[dialogId][dialogLangId]);
						
						distance = ("distance" in interact.dlgwarn) ? interact.dlgwarn.distance : 500;
						dialogsound = interact.dlgwarn.Dialog[dialogId][dialogLangId+1]
						
					break;
					case TypeDialog.dlgroutine:
						if(getPlayerWeaponMode(npcid) == WEAPONMODE_NONE){
							local dialogAnim = interact.dlgroutine.Dialog[dialogId][2];
							local dialog = interact.dlgroutine.Dialog[dialogId][3];
							queue_Animation.Add(dialog,npcid,dialogAnim);
						
							Head.addToPopup("P_"+npcid, interact.dlgroutine.Dialog[dialogId][dialogLangId]);
							
							distance = ("distance" in interact.dlgroutine) ? interact.dlgroutine.distance : 500;
							dialogsound = interact.dlgroutine.Dialog[dialogId][dialogLangId+1]	
						}
					break;
					case TypeDialog.dlgfocus:
						local selectedLanguague = getLanguague()+"_NPC_INTERACT";
						local makeKeyList = [];
						foreach(fId, fData in interact.dlgfocus){
							makeKeyList.append(getKeyDesc(hotKeys[fData.hotkey])+" - "+Translate.Get(selectedLanguague,fData.translateId))
						}
					
						Head.updateKeyList("P_"+npcid,makeKeyList)					
					break;
					case TypeDialog.dlgobjectinteract:
						useClosestMob(npcid, interact.ineractWithObject, 1)
					break;
					case TypeDialog.dlganim:
						if(getPlayerWeaponMode(npcid) == WEAPONMODE_NONE){
							if(queue_Animation.IsAnimPlaying(npcid) == false){
								if(npcid != heroId);
									playAni(npcid, interact.dlganim.Animations[dialogId]);
							}					
						}
					break;
				}
			}
		}	

		if(distance != null && dialogsound != null){
			if(npcid in AI.Routines)
				delete AI.Routines[npcid];
			
			local pid_pos = getPlayerPosition(heroId);
			
			if(dialogsound.find(".WAV") != null){
				foreach(id, _ in AI.Routines){
					if(isPlayerStreamed(id)){
						local tid_pos = getPlayerPosition(id);
						local dist = getDistance3d(pid_pos.x, pid_pos.y, pid_pos.z, tid_pos.x, tid_pos.y, tid_pos.z)
						if(dist < 500)
							return;
					}
				}
			
				AI.Routines[npcid] <- Sound3d(dialogsound);
				AI.Routines[npcid].looping = false
				AI.Routines[npcid].radius = distance;
				AI.Routines[npcid].stop()
				AI.Routines[npcid].setTargetPlayer(npcid)
				AI.Routines[npcid].play()
			}else{
				Console.debug("This sound does not have .WAV format!");
			}
		}
	}
	
	function onFocus(currId,prevId){
		if(getPlayerInstance(currId) == "PC_BFM")
			cancelEvent();
	}
	
	function onCommand(cmd, param){
		switch (cmd)
		{
			case "sethp":
				try
					param = param.tointeger()
				catch (msg){
					Chat.printText(255,0,0,"/sethp VALUE");
					return
				}

				local focus = getFocusNpc();
				if(focus != -1){
					setPlayerHealth(focus,getPlayerHealth(focus) - param)
					Chat.printText(0,255,0,"Zmieniono hp na: "+getPlayerHealth(focus))
				}
			break
		}	
	}
	
}
AI.Main <- AI_Main();

addEventHandler("onPlayerCreate", AI.Main.onPlayerCreate.bindenv(AI.Main));
addEventHandler("onPlayerDestroy", AI.Main.onPlayerDestroy.bindenv(AI.Main));
addEventHandler("onPlayerSpawn", AI.Main.onPlayerSpawn.bindenv(AI.Main));
addEventHandler("onPlayerUnspawn", AI.Main.onPlayerUnspawn.bindenv(AI.Main));
addEventHandler("onPacket", AI.Main.onPacket.bindenv(AI.Main));
addEventHandler("onFocus", AI.Main.onFocus.bindenv(AI.Main));
addEventHandler("onCommand", AI.Main.onCommand.bindenv(AI.Main));