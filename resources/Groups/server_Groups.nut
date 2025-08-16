/*
 
  Developed by: Retrok

*/
Group <- {};

class Groups {
	function createGroupStructure(id){
		Group[id] <- {
			loot = "random",
			owner = id,
			players = {},
			lootOrder = 0
		}
	}
	
	function deleteGroupStructure(id){
		if(id in Group){
			delete Group[id];
		}
	}
	
	function clearPlayerGroup(pid){
		Player[pid].Group = -1;
	}
	
	function setLoot(pid,type){
		if(pid in Group){
			if(playerController.isPlayerConnected(pid)){
				switch(type){
					case 1://turowy
						Group[pid].loot = "turnbased";
						foreach(gId, owner in Group[pid].players)
							sendMessageToPlayer(gId,114, 245, 66,"(G) Lider grupy ustawi³ tryb lootu na: Turowy","P");	
					break;
					case 2://losowy
						Group[pid].loot = "random";
						foreach(gId, owner in Group[pid].players)
							sendMessageToPlayer(gId,114, 245, 66,"(G) Lider grupy ustawi³ tryb lootu na: Losowy","P");	
					break;
					case 3://leader
						Group[pid].loot = "leader";
						foreach(gId, owner in Group[pid].players)
							sendMessageToPlayer(gId,114, 245, 66,"(G) Lider grupy ustawi³ tryb lootu na: Lider","P");	
					break;
				}
			}
		}
	}
	
	function getLootGroup(pid){
		local result = -1;
		if(playerController.isPlayerConnected(pid)){
			if(Player[pid].Group != -1){
				local groupId = Player[pid].Group;
				switch(Group[groupId].loot){
					case "turnbased":
						Group[groupId].lootOrder++
						
						if(Group[groupId].lootOrder > Group[groupId].players.len())
							Group[groupId].lootOrder = 1;
						
						local countPlayers = 0;
						foreach(id, data in Group[groupId].players){
							countPlayers++;
							if(Group[groupId].lootOrder == countPlayers)
								result = id;
						}
					break;
					case "random":
						local randomNumber = Utils.randomNumber(1, Group[groupId].players.len())
						local countPlayers = 0;
						foreach(id, data in Group[groupId].players){
							countPlayers++;
							if(countPlayers == randomNumber)
								result = id
						}				
					break;
					case "leader":
						result = Group[groupId].owner;
					break;					
				}
			}
		}
		return	result;
	}
	
	function bonusGroupExp(pid,exp,count){
		local amount = 0;
		local basic = count;
		
		if(count == 2) basic = 2;
		if(count == 3) basic = 4;
		if(count == 4) basic = 6;
		
		amount = (exp+0.0) * (basic+0.0) / 100
		
		return amount;
	}
	
	function divideExperiencePlayers(pid,exp){
		if(playerController.isPlayerConnected(pid)){
			local nowExp = exp;
			if(Player[pid].Group != -1){
				foreach(gId, owner in Group[Player[pid].Group].players){
					if(gId != pid && playerController.isPlayerStreamed(pid,gId)){
						exp += bonusGroupExp(exp, Group[Player[pid].Group].players.len())
					
						experienceController.Add(gId,exp / Group[Player[pid].Group].players.len());
						nowExp = nowExp - (exp / Group[Player[pid].Group].players.len());
					}
				}
			}
			
			experienceController.Add(pid,nowExp);
		}
	}
	
	function Invite(pid,tid){
		if(playerController.isPlayerConnected(pid) && playerController.isPlayerConnected(tid)){
			if(Player[pid].Group != -1){
				if(Group[Player[pid].Group].players.len() >= 5){
					sendMessageToPlayer(pid,255,0,0,"(G) Maxymalna iloœæ graczy w grupie wynosi 4","P");
					return;
				}
			}
			if(Player[tid].GroupAcceptInterval == 0 || (time() - Player[tid].GroupAcceptInterval) >= 30){
				if(Player[tid].Group == -1){
					Player[tid].GroupAcceptInterval = time();
					Player[tid].GroupAcceptData = pid+","+tid;	
						
					sendMessageToPlayer(pid, 173, 173, 173,"(G) Wys³a³eœ zaproszenie do grupy graczowi: "+getPlayerName(tid),"P")
					
					local packet = Packet(PacketId.SEND_HL_TO_GROUP);
					packet.writeInt16(pid);
					packet.send(tid,RELIABLE);
					
					
				}else{
					sendMessageToPlayer(pid,255,0,0,"(G) Ten gracz nale¿y do jakiejœ grupy","P");
				}
			}else{
				sendMessageToPlayer(pid,255,0,0,"(G) Ten gracz ju¿ posiada zaproszenie do grupy","P");
			}
		}else{
			sendMessageToPlayer(pid,255,0,0,"(G) Ten gracz nie jest po³¹czony z serwerem","P");
		}
	}
	
	function Join(pid){
		if(playerController.isPlayerConnected(pid)){
			if(Player[pid].Group == -1){
				if(Player[pid].GroupAcceptData != null){
					if(time() - Player[pid].GroupAcceptInterval < 30){
						local args = split(Player[pid].GroupAcceptData,",");
						args[0] = args[0].tointeger();
						args[1] = args[1].tointeger();
						
						if(args[1] == pid){
						
							if(Player[args[0]].Group != -1){
								if(Group[Player[args[0]].Group].players.len() >= 5){
									sendMessageToPlayer(args[1],255,0,0,"(G) Ta grupa posiada maxymaln¹ iloœæ graczy","P");
									return;
								}						
							}
							
							Groups.Add(args[0],args[1])
							
							Player[args[1]].GroupAcceptData = null
						}else{
							print("(G) cos sie zjebalo");
						}
					}else{
						sendMessageToPlayer(pid,255,0,0,"(G) Zaproszenie wygas³o po up³ywie 30 sekund","P");
					}
				}else{
					sendMessageToPlayer(pid,255,0,0,"(G) Nie posiadasz zaproszenia do grupy","P");
				}
			}else{
				sendMessageToPlayer(pid,255,0,0,"(G) Nale¿ysz ju¿ do jakiejœ grupy","P");
			}
		}
	}

	function Add(pid,tid){
		if(playerController.isPlayerConnected(pid) && playerController.isPlayerConnected(tid)){
			if(!(pid in Group)){
				createGroupStructure(pid)
				
				Group[pid].players[pid] <- 1;
				
				sendMessageToPlayer(pid,114, 245, 66,"(G) Grupa utworzona pomyœlnie!","P");

				Player[pid].Group = pid
			}
			if(pid in Group){
				if(Group[pid].owner == pid){
					Player[tid].Group = pid
					
					local _owner = (pid == tid) ? 1 : 0;
					Group[pid].players[tid] <- _owner;
					
					local _color = (_owner == 1) ? "255,0,0" : "255,255,255";
					
					foreach(gId, owner in Group[pid].players){
						
						foreach(gId2, owner2 in Group[pid].players){
							addToGroup(gId,gId2,owner2,_color,Player[gId2].Statistics[1])
						}
					}
						
					sendMessageToPlayer(pid,114, 245, 66,"(G) Doda³eœ do grupy gracza: "+getPlayerName(tid),"P")
					sendMessageToPlayer(tid,114, 245, 66,"(G) Do³¹czy³eœ do grupy gracza: "+getPlayerName(pid),"P")
				}else{
					sendMessageToPlayer(pid,255,0,0,"(G) Nie posiadasz uprawnieñ do dodawania graczy do dru¿yny","P");
				}
			}
		}else{
			sendMessageToPlayer(pid,255,0,0,"(G) Ten gracz nie jest po³¹czony z serwerem","P");
		}
	}
	
	function Remove(pid,tid){
		if(playerController.isPlayerConnected(pid) && playerController.isPlayerConnected(tid)){
			if(pid in Group){
				if(Group[pid].owner == pid){
					if(Group[pid].owner != tid){
						if(tid in Group[pid].players){
							disconnectFromGroup(tid)
							
							sendMessageToPlayer(pid,255, 0, 0,"(G) Usun¹³eœ z grupy gracza: "+getPlayerName(tid),"P")
							sendMessageToPlayer(tid,255, 0, 0,"(G) Zosta³eœ usuniêty z grupy gracza: "+getPlayerName(pid),"P")
							
							return;
						}				
					}else{
						Groups.solveGroup(pid)
						return;			
					}
				}
			}
		}else{
			sendMessageToPlayer(pid,255,0,0,"(G) Ten gracz nie jest po³¹czony z serwerem","P");
		}
	}
	
	function disconnectFromGroup(tid){
		local pid = Player[tid].Group
		if(pid == -1)
			return;
			
		if(Group[pid].players.len() == 1)
			Groups.solveGroup(pid)			
	
		clearPlayerGroup(tid);
	
		foreach(gId, _owner in Group[pid].players){
			removeFromGroup(gId, tid)
		}
		destroyGroup(tid)
		
		delete Group[pid].players[tid]	
									
	}
	
	function solveGroup(pid){
		foreach(gId, _owner in Group[pid].players){
			destroyGroup(gId);
			clearPlayerGroup(gId);
			sendMessageToPlayer(gId,255, 0, 0,"Grupa zosta³a rozwi¹zana","P")
		}			
	
		deleteGroupStructure(pid);
	}
	
	function Leave(pid){
		if(playerController.isPlayerConnected(pid)){
			local groupId = Player[pid].Group;
			if(groupId != -1){
				if(groupId in Group){
					if(groupId == pid){
						Groups.solveGroup(groupId)
					}else{
						foreach(gId, _owner in Group[groupId].players)
							sendMessageToPlayer(gId,255, 50, 0,"Gracz: "+getPlayerName(pid)+" opuœci³ grupe","P")					
					
						Groups.disconnectFromGroup(pid)
					}
				}
			}
		}
	}
	
	function addToGroup(pid,gpid,owner,color,level){
		local packet = Packet(PacketId.GROUP_ADD)
		packet.writeInt16(gpid)
		packet.writeInt8(owner)
		packet.writeInt16(level)
		packet.writeString(color)		
		packet.send(pid,RELIABLE);
	}
	
	function removeFromGroup(pid, gpid){		
		local packet = Packet(PacketId.GROUP_REMOVE)
		packet.writeInt16(gpid)
		packet.send(pid,RELIABLE);
	}
	
	function destroyGroup(pid){	
		local packet = Packet(PacketId.GROUP_DESTROY)
		packet.send(pid,RELIABLE);
	}
	
	function onPlayerCommand(pid, cmd, params){
		switch (cmd){
			//Admin command
			case "group": case "grupa": {Groups.command_Manage(pid, params); break;}
			case "p": {playerController.sendMessageToChat(pid, "GROUP", params); break;}
		}	
	}
	
	function command_Manage(pid,params){
		local args = split(params, " ");
		if(1 in args){
			try { args[1] = args[1].tointeger(); }catch (err) {}
		}
		if(0 in args){
			switch(args[0]){
				case "leave": case "opusc":
					Groups.Leave(pid)
				break;
				case "join": case "dolacz":
					Groups.Join(pid);
				break;
				case "invite": case "zapros":
					if(args.len() == 2){
						local target = -1;
						
						if(typeof(args[1]) == "integer"){
							target = args[1];
						}else if(typeof(args[1]) == "string"){
							foreach(id, data in Player){
								if(getPlayerName(id) == args[1]){
									if(target == -1)
										target = id;
								}
							}
						}
						
						Groups.Invite(pid,target)
					}
				break;
				case "kick": case "wyrzuc":
					if(args.len() == 2){
						local target = -1;
						
						if(typeof(args[1]) == "integer"){
							target = args[1];
						}else if(typeof(args[1]) == "string"){
							foreach(id, data in Player){
								if(getPlayerName(id) == args[1]){
									if(target == -1)
										target = id;
								}
							}
						}
						
						Groups.Remove(pid,target);
					}
				break;
			}
		}else{
			sendMessageToPlayer(pid,255,0,0,"(G) Error: Podana komenda nie istnieje sprawdŸ panel pomocy","P");
		}
	}
	
	function getGroupList(){
		return Group;
	}
	
	function onPacket(pid,packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.GROUP_INVITE:
				Groups.Invite(pid,packet.readInt16());
			break;	
			case PacketId.GROUP_REMOVE:
				Groups.Remove(pid,packet.readInt16());
			break;
			case PacketId.GROUP_SETLOOT:
				Groups.setLoot(pid,packet.readInt8())
			break;
			case PacketId.GROUP_JOIN:
				Groups.Join(pid);
			break;	
		} 
	} 
}
addEventHandler("onPacket", Groups.onPacket.bindenv(Groups)); 
addEventHandler("onPlayerCommand", Groups.onPlayerCommand.bindenv(Groups)); 
