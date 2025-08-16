/*
	Developed by: Retrok
*/
local mountList = {};

class Mount {

	function ride(toggle,pid,npcId = null, mdsname = "HUMANS_HORSE2.MDS"){
		if(toggle){
			if(pid in mountList)
				return;
				
			if(npcId == null)
				return;
				
			mountList[pid] <- {pid = pid, npcId = npcId, mdsname = mdsname}
		
			if(npcId in AI.List)
				AI.List[npcId].Rider = pid;
		
			this.sendAddRider(pid,npcId);
			
			setNpcHostPlayer(npcId, pid);
			
			setPlayerCollision(npcId, false);
			
			Console.debug("Player: "+pid+" start ride");
			applyPlayerOverlay(pid, Mds.id(mdsname))	
			
			//playAni(pid,"S_XAR_BFM_RIDE_BHO");
		}else{
			if(!(pid in mountList))
				return;			
				
			if(mountList[pid].npcId in AI.List){
				AI.List[mountList[pid].npcId].Rider = -1;
			
				if(AI.List[mountList[pid].npcId].Native != -1)
					AI.Npc.Destroy(mountList[pid].npcId);		
				setPlayerCollision(mountList[pid].npcId, true);
	
			}
				
			removePlayerOverlay(pid, Mds.id(mountList[pid].mdsname))	
				
			delete mountList[pid];
		
			local packet = Packet(PacketId.MOUNTS_REMOVERIDER)
			packet.writeInt16(pid);
			packet.sendToAll(RELIABLE);
			
			
			Console.debug("Player: "+pid+" stop ride");
		}
	}
	
	function action(pid,npcId,animId,toggle){
		if(!(pid in mountList))
			return;	
		
		local packet = Packet(PacketId.MOUNTS_RUNACTION)
		packet.writeInt32(npcId);		
		packet.writeInt8(animId);		
		packet.writeBool(toggle);
		packet.sendToAll(RELIABLE);
	}
	
	function sendAddRider(id,npcId,pid = null){
		local packet = Packet(PacketId.MOUNTS_ADDRIDER)
		packet.writeInt16(id);
		packet.writeInt32(npcId);
		if(pid != null){
			packet.send(pid,RELIABLE);
		}else{
			packet.sendToAll(RELIABLE);
		}
	}
	
	function Load(_pid){
		foreach(id, data in mountList)
			this.sendAddRider(data.pid,data.npcId,_pid)
	}
	
	function onPlayerDisconnect(pid, reason){
		if(pid in mountList)
			this.ride(false,pid);
	}
	
	function onPlayerStartPlay(pid){
		this.Load(pid);
	}

	function isRiding(pid){
		if(pid in mountList)
			return mountList[pid].npcId;
			
		return false;
	}

	function onPacket(pid,packet){
		local packetId = packet.readId();
		switch(packetId){
			case PacketId.STARTRIDETEST:
				if(Player[pid].Rank == "H@"){
					if(!(pid in mountList))
						this.ride(true,pid,packet.readInt32());
				}
			break;
			case PacketId.MOUNTS_KEYACTION:
				this.action(pid,packet.readInt32(),packet.readInt8(),packet.readBool());
			break;
		}
	}
	
	function stopRideTest(pid){
		if(Player[pid].Rank == "H@"){
			if(pid in mountList){
				this.ride(false,pid);
			}
		}
	}
	
	function RunAnim(pid,params){
		local args = sscanf("d", params);
		if(args){
			local anim = "";
			switch(args[0]){
				case 1:
					anim = "S_XAR_BFM_RIDE_BHO";
				break;
				case 2:
					anim = "S_XAR_BFM_RIDE_SHB";
				break;
				case 3:
					anim = "S_XAR_BFM_RIDE_COW";
				break;
				case 4:
					anim = "S_XAR_BFM_RIDE_GOAT";
				break;		
				case 5:
					anim = "S_XAR_BFM_RIDE_PIG";
				break;	
				case 6:
					anim = "S_XAR_BFM_RIDE_SNAPPER";
				break;	
				case 7:
					anim = "S_XAR_BFM_RIDE_WCRL";
				break;	
				case 8:
					anim = "S_XAR_BFM_RIDE_1";
				break;	
				case 9:
					anim = "S_XAR_BFM_RIDE_ATREUS";
				break;				
			}
			if(anim != ""){
				playAni(pid,anim);
				Admin.debug(pid,255,255,255,"Animation: "+anim+" is playing");
			}
		}
	}
	
	function onPlayerCommand(pid, cmd, params){
		switch (cmd){
			//Admin command
			case "stopride": {Mount.stopRideTest(pid); break;}
			case "anim": {Mount.RunAnim(pid, params); break;}
		}	
	}	
}
addEventHandler("onPacket", Mount.onPacket.bindenv(Mount));
addEventHandler("onPlayerStartPlay", Mount.onPlayerStartPlay.bindenv(Mount));
addEventHandler("onPlayerDisconnect", Mount.onPlayerDisconnect.bindenv(Mount));
addEventHandler("onPlayerCommand", Mount.onPlayerCommand.bindenv(Mount));