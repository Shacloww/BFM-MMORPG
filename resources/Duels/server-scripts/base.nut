/*

	Developed by Retrok

*/
local DuelList = {}


class duelController{

	function GetFreeId(){
		local i = 1;

		while (i in DuelList)
			++i;

		return i;
	}
	
	function Start(playersteam,amount,constancy,dtype){
		local duelid = duelController.GetFreeId()
		
		local preparePlayers = {};
		foreach(teamid, plrteam in playersteam){
			foreach(pid, players in plrteam){
				if(Player[pid].Duel == -1){
					if(!(teamid in preparePlayers))
						preparePlayers[teamid] <- {};
				
					Player[pid].Duel = {duelid = duelid, team = teamid}
					
					preparePlayers[teamid][pid] <- {
						id = pid,
						alive = true,
						killer = -1,
					}					
				}else{
					sendMessageToFightingPlayers(playersteam,255,0,0,"Pojedynek nie mo¿e siê rozpocz¹æ, jeden z graczy prowadzi teraz inny pojedynek","L")
					return;				
				}
			}
		}
		
		DuelList[duelid] <- {
			players = preparePlayers	
			betamount = amount,
			duration = time() + constancy + MAX_COUNT_STARTING_DUEL,
			type = dtype
		}
		
		foreach(plrteam in preparePlayers){
			foreach(pid, players in plrteam){
				sendMessageToPlayer(pid,102, 2, 2,"Pojedynek za chwile siê rozpocznie, rozpoczynanie odliczania...","L");
				local packet = Packet(PacketId.DUEL_STARTING);
				packet.send(pid,RELIABLE);
			}
		}	
	}
	
	function sendMessageToFightingPlayers(playersteam,r,g,b,text,header){
		foreach(teamid, plrteam in playersteam){
			foreach(pid, players in plrteam){
				sendMessageToPlayer(pid,r,g,b,text,header);
			}
		}
	}
	
	function Stop(duelid, reason = -1){
		if(duelid in DuelList){
			local objDuel = DuelList[duelid];

			local winner = duelController.CalculateKills(duelid)

			foreach(teamid, plrteam in objDuel.players){
				foreach(pid, plr in plrteam){
					if(pid in Player)
						Player[pid].Duel = -1;
						
					local packet = Packet(PacketId.DUEL_STOPPING);
					packet.send(pid,RELIABLE);	

					switch(reason){
						case DuelTermination.PLAYERLEAVING:
				
							sendMessageToPlayer(pid,255, 0, 0,"Pojedynek zosta³ przerwany poniewa¿ jeden z uczestników opuœci³ grê","L");
							return
						break;
						case DuelTermination.ERROR:
						
							sendMessageToPlayer(pid,255, 0, 0,"Wyst¹pi³ b³¹d, pojedynek zosta³ przerwany","L");
							return;
						break;						
					}
					
					switch(winner.reasontermination){
						case DuelTermination.DEAD_HEAT:
						
							sendMessageToPlayer(pid,0, 255, 0,"Pojedynek zakoñczony remisem obydwu stron!","L");
						break;	
						case DuelTermination.WIN: // ZAWSZE DOWÓDCA MUSI BYÆ PIERWSZY NA LIŒCIE
							if(winner.teamidwin != -1){
								local name = getPlayerName(DuelList[duelid].players[winner.teamidwin][0].id)
								
								sendMessageToPlayer(pid,0, 255, 0,"Pojedynek zakoñczony wygran¹: "+name,"L");
							}
						break;	
					}
						
				}
			}
			delete DuelList[duelid];
		}
	}

	function CalculateKills(duelid){
		if(duelid in DuelList){
			local objDuel = DuelList[duelid];
			
			local teamidwin = -1
			local reasonTermination = DuelTermination.NONE;
			local teamwinner = -1
			local teamkills = {}
			foreach(teamid, plrteam in objDuel.players){
				if(!(teamid in teamkills))
					teamkills[teamid] <- 0
			
				foreach(pid, plr in plrteam)
					teamkills[teamid] += 1
				
				if(teamkills[teamid] > teamwinner){
					reasonTermination = DuelTermination.WIN;
					teamwinner = teamkills[teamid]
					teamidwin = teamid;
				}else if(teamkills[teamid] == teamwinner){
					if(reasonTermination != DuelTermination.WIN)
						reasonTermination = DuelTermination.DEAD_HEAT;
				}
			}
			return {teamidwin = teamidwin, reasontermination = reasonTermination}
		}
	}

	function Challenge(pid,params,type){
		if(playerController.isPlayerConnected(pid)){
			local args = sscanf("dd", params);
			if(args){
				local tid = args[0];
				local betAmount = args[1];
				if(playerController.isPlayerConnected(tid)){
					if(Inventory.getPlayerItem(pid,"ITMI_GOLD") >= betAmount){
						if(Player[tid].DuelAcceptInterval == 0 || (time() - Player[tid].DuelAcceptInterval) >= 30){
							if(Player[tid].Duel == -1){
								Player[tid].DuelAcceptInterval = time();
								Player[tid].DuelAcceptData = pid+","+tid+","+betAmount;	
									
								sendMessageToPlayer(pid, 173, 173, 173,"Wys³a³eœ zaproszenie do pojedynku: "+getPlayerName(tid),"L")
								
								local packet = Packet(PacketId.SEND_HL_TO_DUEL);
								packet.writeInt16(pid);
								packet.send(tid,RELIABLE);	
							}else{
								sendMessageToPlayer(pid,255,0,0,"Ten cel prowadzi aktualnie jakiœ pojedynek","L");
							}
						}else{
							sendMessageToPlayer(pid,255,0,0,"Ten cel posiada zaproszenie na pojedynek","P");
						}
					}else{
						sendMessageToPlayer(pid,255,0,0,"Nie posiadasz tyle z³ota","L");
					}
				}else{
					sendMessageToPlayer(pid,255,0,0,"Ten cel nie jest po³¹czony z serwerem","L");
				}	
			}else{
				sendMessageToPlayer(pid,255,0,0,"Wpisz: /duel ID_GRACZA KWOTA_POJEDYNKU_W_ZLOCIE","L");
			}
		}
	}
	
	function Join(pid){
		if(playerController.isPlayerConnected(pid)){
			if(Player[pid].Duel == -1){
				if(Player[pid].DuelAcceptData != null){
					if(time() - Player[pid].DuelAcceptInterval < 30){
						local args = split(Player[pid].DuelAcceptData,",");
						args[0] = args[0].tointeger();
						args[1] = args[1].tointeger();
						args[2] = args[2].tointeger();
						
						duelController.Start([
							[
								args[0]
							],
							[
								args[1]
							]
						],args[2],120,DuelType.PLAYER_VS_PLAYER)
						Player[args[1]].DuelAcceptData = null
					}else{
						sendMessageToPlayer(pid,255,0,0,"Zaproszenie do pojedynku wygas³o po up³ywie 30 sekund","L");
					}
				}else{
					sendMessageToPlayer(pid,255,0,0,"Nie posiadasz zaproszenia do pojedynku","L");
				}
			}else{
				sendMessageToPlayer(pid,255,0,0,"Jesteœ w trakcie pojedynku","L");
			}
		}
	}

	function OutPlayer(pid){
		if(Player[pid].Duel != -1){
			
			DuelList[Player[pid].Duel.duelid].players[Player[pid].Duel.team][pid].alive = false;
			
			local count = 0;
			foreach(data in DuelList[Player[pid].Duel.duelid].players[Player[pid].Duel.team]){
				if(data.alive == false)
					count++;
			}

			if(count == DuelList[Player[pid].Duel.duelid].players[Player[pid].Duel.team].len()){
				duelController.Stop(Player[pid].Duel.duelid) 
			}
		}	
	}
	
	function onPlayerBite(pid,kid,_dmg){
		//Przerywanie pojedynku
	}
	
	function onPlayerWounded(pid){
		if(playerController.isPlayerConnected(pid)){
			duelController.OutPlayer(pid)
		}	
	}

	function onPlayerCommand(pid, cmd, params){
		switch (cmd){
			case "pojedynek": case "duel": {duelController.Challenge(pid, params, DuelType.PLAYER_VS_PLAYER); break;}
			case "pojedynekgrupowy": case "partyduel": {duelController.Challenge(pid, params, DuelType.PARTY_VS_PARTY); break;}
		}	
	}	

	function onPacket(pid,packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.DUEL_JOIN:
				duelController.Join(pid);
			break;
		}
	}	
}

addEventHandler("onPlayerCommand", duelController.onPlayerCommand.bindenv(this));
addEventHandler("onPlayerBite", duelController.onPlayerBite.bindenv(this));
addEventHandler("onPacket", duelController.onPacket.bindenv(this));
addEventHandler("onPlayerWounded", duelController.onPlayerWounded.bindenv(this));