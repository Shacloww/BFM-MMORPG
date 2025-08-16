/*
	Developed by Retrok 
	Date: 30.11.2022
*/
Player <- {};

class playerController
{
	function onInit(){
		Loop.Add({
			delay = 120, // minuta
			function_name = "playerController.SaveAllPlayers",
			args = "", //	"\"Siema eniu\""
		});		
	}

	function createPlayerStructure(pid){
		//local pler = playerStructure(pid);
	
		Player[pid] <- {
			Id = pid,
			Uid = null,
			Uid_character = null,
			LogedIn = false,
			LobbyIn = false,
			Languague = "PL",
			PvPMode = false,
			Reputation = 0,
			DebugMode = true,
			RankColor = [255,255,255],
			Rank = null,
			isSprint = false,
			TAG = "",
			Wounded = false,
			SummonMount = null,
			Herb = null,
			Faction = -1,
			FactionAcceptInterval = 0,
			FactionAcceptData = null,		
			AllianceAcceptInterval = 0,
			AllianceAcceptData = null,					
			UnsynchronizedNpcList = {},
			
			Group = -1,
			GroupAcceptInterval = 0,
			GroupAcceptData = null,
			TimeInServer = 0,
			
			Trade = -1,
			TradeDeal = false,
			TradeAcceptInterval = 0,
			TradeAcceptData = null,
			
			HitLastOre = -1,
			
			WeaponUseNow = -1,
			UseTool = -1,
			Meele = -1,
			Ranged = -1,
			Shield = -1,
			Armor_Helmet = -1,
			Armor_Gloves = -1,
			Armor_Body = -1,
			Armor_Shoes = -1,
			Armor_Costume = -1,
			Speel = -1,
			
			Amulet = -1,
			Ring = {
				[1] = -1, //1
				[2]	= -1, //2
			}
			Strip = -1,
			
			Damage = {
				sum = 0,
				edge = 0,
				blunt = 0,
				point = 0,
				fire = 0,
				magic = 0,	
			}
			
			Protection = {
				sum = 0,
				edge = 0,
				blunt = 0,
				point = 0,
				fire = 0,
				magic = 0,
			}
			
			Bonuses = {
				health = 0,
				mana = 0,
				vitality = 0,
				strength = 0,
				dexterity = 0,
				inteligence = 0,
				wisdom = 0,
				perception = 0,
				invSlot = 0,
				endurance = 0,

				bonusMeele = {
					value = 0,
					time = 0,      
				},
			
				bonusRanged = {
					value = 0,
					time = 0,     
				},
				
				regenerationHealth = {
					value = 0,
					time = 0,
					repeattime = 0,
				},
				
				regenerationMana = {
					value = 0,
					time = 0,
					repeattime = 0,		
				},
				
				reductionFallingDamage = {
					value = 0,
					time = 0,
				},
				
				effect = {
					type = null,
					value = 0,
					time = 0,	
				},
				
				protectionMonsterBonus = {},
				damageMonsterBonus = {},
			}
			
			foodBonuses = {},
			
			Skill = {},
			SkillDelay = {},
			
			cooldown_GlobalPanel = {},
			
			EditorData = {},
			EditorPath = null,
			EditorPassed = false,
			
			Duel = -1,
			DuelAcceptInterval = 0,
			DuelAcceptData = null,			
			
			Statistics = {
				[1] = 0, //level
				[2]	= 0, //health
				[3] = 0, //mana
				[4] = 0, //strength
				[5] = 0, //dexterity
				[6] = 0, //intellect
				[7] = 0, //vitality
				[8] = 0, //wisdom
				[9] = 0, //onehand
				[10] = 0, //twohand
				[11] = 0, //ranged
				[12] = 0, //regHealth
				[13] = 0, //regMana
				[14] = 0, //perception
				[15] = 0, //maxhealth
				[16] = 0, //maxmana
				[17] = 0, //learnpoints
				[18] = 0, //endurance
				[19] = 0, //reputation
			}
		}

		Player[pid].EditorData = {};
		Player[pid].EditorPath = null;
	}
	
	function isPlayerStreamed(pid,tid){
		local pid_pos = getPlayerPosition(pid);
		local tid_pos = getPlayerPosition(tid);
	
		local streamdist = getDistance3d(pid_pos.x,pid_pos.y,pid_pos.z,tid_pos.x,tid_pos.y,tid_pos.z)
		if(streamdist <= 3500)
			return true
			
		return false
	}
	
	function destroyPlayerStructure(pid){
		if(pid in Player)
			delete Player[pid];
	}
	
	function clearPlayerStructure(pid){
		if(pid in Player)
			Player[pid] = Player.clearPlayer(pid);
	}
	
	function isPlayerLogedIn(puid){
		foreach(plr in Player){
			if(plr.Uid == puid)
				return true
		}
		return false;
	}

    function onPlayerJoin(pid) {
		if(Config.Base.blockJoin) kick(pid,"Server temporarily unavailable, please contact with Retrok");
	
		setPlayerPosition(pid,-130439,-206.172,161177);
		setPlayerAngle(pid,166.303);
		createPlayerStructure(pid);
		setPlayerMagicLevel(pid,6);
		setPlayerStrength(pid,200);
		setPlayerDexterity(pid,200);
		
		foreach(id,data in Player){
			local packet = Packet(PacketId.PLAYER_SENDJOIN)
			packet.writeInt32(id)
			packet.writeInt16(Player[id].Statistics[1])
			packet.send(pid,RELIABLE);			
		}
		
		local packet = Packet(PacketId.PLAYER_SENDJOIN)
		packet.writeInt32(pid)
		packet.writeInt16(1)
		packet.sendToAll(RELIABLE);
		setPlayerRespawnTime(pid, 0)
    }
	
	function onPlayerDisconnect(pid, reason){
		if(playerController.isPlayerConnected(pid)){
			if(savePlayer(pid)){
				duelController.OutPlayer(pid)
				updateTimeInServer(pid,Player[pid].TimeInServer);
				playerUidCharacter.remove(Player[pid].Uid_character);
				Groups.Leave(pid);
				//Creatures.ClearFocus(pid);
				playerStructure.clearOtherData(pid);
				destroyPlayerStructure(pid);
			}
		}else{
			destroyPlayerStructure(pid);
		}
		
		local packet = Packet(PacketId.PLAYER_SENDDISCONNECT)
		packet.writeInt32(pid)
		packet.sendToAll(RELIABLE);		
	}
	
	function isPlayerConnected(pid){
		if(pid in Player){
			if(Player[pid].LogedIn)
				return true;
		}
		
		return false;
	}

    function onPlayerRespawn(pid) {
		if(playerController.isPlayerConnected(pid) && Player[pid].LobbyIn == false){
			
			spawnPlayer(pid);
			setPlayerPosition(pid,-130439,-206.172,161177);
			setPlayerAngle(pid,166.303);
			setPlayerMagicLevel(pid,6);
			Inventory.loadItems(pid);
			Statistics.updateHealth(pid,((getPlayerMaxHealth(pid)+0.0) * 10/100))
			Statistics.showAllStatistics(pid);
		}
    }
	
	function setPlayerDatabase(pid,name,value,sum = true){
		if(this.isPlayerConnected(pid)){
			local result = MySQL.Get("SELECT * FROM characters WHERE id = '"+ Player[pid].Uid_character +"'");
			if(result){
				if((Config.setPlayerDatabase_allow).find(name) != null){
					if(sum == true)
						value = result[name].tointeger() + value;
						
					MySQL.Set("UPDATE characters SET "+name+" = '"+value+"' WHERE id = '"+Player[pid].Uid_character+"'");
				}else{
					print("An attempt to change an unauthorized column was detected");
				}
			}
		}
	}
	
	function onPlayerArises(pid) {
		Statistics.setStatistic(pid,19,50,true)	
		Statistics.updateHealth(pid,20)
	}
	
	function clearEquipItemAll(pid){
		Player[pid].clearPlayerItemData(pid);
	}
	
	function savePlayer(pid){
		if(this.isPlayerConnected(pid)){
			local pos = getPlayerPosition(pid);
			MySQL.Set("UPDATE characters SET position = '"+pos.x+","+pos.y+","+pos.z+","+getPlayerAngle(pid)+"', world = '"+getPlayerWorld(pid)+"' WHERE id = '"+Player[pid].Uid_character+"'");
		}
		return true;
	}
	
	function updateTimeInServer(pid,_time){
		if(this.isPlayerConnected(pid)){
			local result = MySQL.Get("SELECT * FROM characters WHERE id = '"+ Player[pid].Uid_character +"'");	
			if(result){
				_time = result["timeonline"].tointeger() + (time() - _time);
				MySQL.Set("UPDATE characters SET timeonline = '"+_time+"' WHERE id = '"+Player[pid].Uid_character+"'");
			}
		}
	}	
	
	function SaveAllPlayers(){
		foreach(id, data in Player){
			this.savePlayer(id);
		}
	}
	
	function logoutPlayer(pid){
		if(savePlayer(pid)){
			//Clear items etc
			Faction.ClearPlayer(pid);
			duelController.OutPlayer(pid);
			updateTimeInServer(pid,Player[pid].TimeInServer);
			playerUidCharacter.remove(Player[pid].Uid_character);
			local packet = Packet(PacketId.INV_CLEARITEM);
			packet.send(pid,RELIABLE);
			Inventory.clearItems(pid);
			Groups.Leave(pid);
			
			//Creatures.ClearFocus(pid);
			setPlayerWeaponMode(pid,0);
			playerStructure.clearPlayerItemData(pid);
			playerStructure.clearPlayerDamageData(pid);
			playerStructure.clearOtherData(pid);
			playerStructure.clearFoodBonus(pid);
			setPlayerName(pid, "Gracz: ("+pid+")");
			unspawnPlayer(pid);
			
			Player[pid].LobbyIn = true;
			
			setPlayerVirtualWorld(pid,0)
		}
	}
	
	function startTeleportMenager(pid,data){
		local _position = "position" in data ? data.position : {x = 0, y = 0, z = 0, angle = 0};
		local _color = "color" in data ? data.color : {r = 255, g = 255, b = 255};
		local _repeats = "repeats" in data ? data.repeats : 10;	
		local packet = Packet(PacketId.TM_STARTTP);
		packet.writeFloat(_position.x);
		packet.writeFloat(_position.y);
		packet.writeFloat(_position.z);
		packet.writeFloat(_position.angle);
		packet.writeInt16(_color.r);
		packet.writeInt16(_color.g);
		packet.writeInt16(_color.b);
		packet.writeInt16(_repeats);
		packet.send(pid,RELIABLE);
	}
	
	function changeLang(pid,lang){
		//if(playerController.isPlayerConnected(pid)){
			Player[pid].Languague = lang;
		//}
	}
	
	function setHerb(pid,value, tag = ""){
		if(playerController.isPlayerConnected(pid)){
			this.sendHerb(-1, pid, value, tag)	
			
			if(value == "") value = null;
			
			Player[pid].Herb = value;
			Player[pid].TAG = tag;
					
		}
	}
	
	function loadHerbs(pid){
		if(playerController.isPlayerConnected(pid)){
			foreach(id, data in Player){
				local _herb = data.Herb;
				local _TAG = data.TAG;
				if(_herb != null){
					this.sendHerb(pid, id, _herb, _TAG);
				}
				if(data.Statistics[19] <= -1)
					this.sendKarmaIcon(pid, id, true);
			}
		}
	}
	
	function sendHerb(sid, pid, value,tag){
		local packet = Packet(PacketId.HERB_UPDATE);
		packet.writeInt32(pid);
		packet.writeString(value);
		packet.writeString(tag);
		(sid == -1) ? packet.sendToAll(RELIABLE) : packet.send(sid,RELIABLE);
	}
	
	function sendKarmaIcon(sid, pid, value){
		local packet = Packet(PacketId.REPUTATION_UPDATE);
		packet.writeInt32(pid);
		packet.writeBool(value);
		(sid == -1) ? packet.sendToAll(RELIABLE) : packet.send(sid,RELIABLE);
	}	
	
	function Kick(pid,reason){
		kick(pid,reason);
		
		Log.Add("resources/kick.log", "Player with serial: "+getPlayerSerial(pid)+" reason: "+reason);
	}
	
	function finishTeleportFromPlace(pid,x,y,z,angle,worldid){
		if(this.isPlayerConnected(pid)){
			local worldname = WorldManager.get(worldid).world;
			if(worldname != getPlayerWorld(pid))
				WorldManager.changePlayerWorld(pid,worldname);
				
			setPlayerPosition(pid,x,y,z);
			setPlayerAngle(pid,angle);		
		}
	}
	
	function finishPlaceTeleportToArea(pid,area){
		if(this.isPlayerConnected(pid)){
			local result = MySQL.Get("SELECT * FROM teleportlist WHERE name  = '"+ area +"'");
			if(result){
				local pos = split(result["position"], ",");
				
				if(result["world"] != getPlayerWorld(pid))
					WorldManager.changePlayerWorld(pid,result["world"]);
				
				setPlayerPosition(pid,pos[0].tointeger(),pos[1].tointeger(),pos[2].tointeger());
				
				setPlayerAngle(pid,(3 in pos) ? pos[3].tointeger() : 0);
			}	
		}
	}
	
	function onPacket(pid,packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.FINISH_TELEPORTMANAGER:
				this.finishTeleportFromPlace(pid,packet.readFloat(),packet.readFloat(),packet.readFloat(),packet.readFloat(),packet.readInt8());
			break;
			case PacketId.FINISH_PLACETELEPORT:
				this.finishPlaceTeleportToArea(pid,packet.readString());
			break;
			case PacketId.FREECAM_VALIDATE:
				if(playerController.isPlayerConnected(pid)){
					if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
						local packet = Packet(PacketId.TOGGLE_FREECAM)
						packet.send(pid,RELIABLE);
					}
				}
			break;
		}
	}
	
	function onPlayerMessage(pid, message){
		this.sendMessageToChat(pid,"LOCAL",message)
	}
	
	function sendToDiscord(type,params){
		_sqLiteDb.saveMessage(type,Utils.timeSecond(time(), true),params)	
	}
	
	function sendMessageToChat(pid, type, params){
		if(this.isPlayerConnected(pid)){
			local slowtext = "Za szybko! Aby napisaæ ponownie odczekaj:";
		
			switch(type){
				case "LOCAL":
					if(params != ""){
						if(!(pid in DelayList.MESSAGE.LOCAL) || (pid in DelayList.MESSAGE.LOCAL && time() >= DelayList.MESSAGE.LOCAL[pid])){ 
							local targets = findNearbyPlayers(getPlayerPosition(pid), 1000, getPlayerWorld(pid))
						
							DelayList.MESSAGE.LOCAL[pid] <- time() + Config.ChatDelay.LOCAL;
						
							local color = Player[pid].RankColor;
							foreach(id, tid in targets){
								sendMessageToPlayer(tid, color[0], color[1], color[2],"L) "+getPlayerName(pid)+" ("+pid+"): "+params)
							}
						}
					}
				break;
				case "GLOBAL":
					if(params != ""){
						local construct_msg = "G) "+getPlayerName(pid)+" ("+pid+"): "+params;
					
						if(Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator"){
							sendMessageToAll(245, 138, 37,construct_msg,"G")
							
							this.sendToDiscord(1,construct_msg);
						}else{
							if(!(pid in BlockList.MESSAGE.GLOBAL)){
								if(!(pid in DelayList.MESSAGE.GLOBAL) || (pid in DelayList.MESSAGE.GLOBAL && time() >= DelayList.MESSAGE.GLOBAL[pid])){ 
									sendMessageToAll(72, 239, 247,construct_msg,"G")
									
									this.sendToDiscord(1,construct_msg);
								}else{
									DelayList.Add(pid,"MESSAGE",type)
									local remaining = Utils.timeSecond(time() - DelayList.MESSAGE.GLOBAL[pid])
									local remainingText = (remaining.min == 1) ? remaining.sec+"s" : remaining.min+"m : "+remaining.sec+"s";
									sendMessageToPlayer(pid,255,0,0,slowtext+" "+remainingText,"G");
									return;
								}
							}else{
								if((pid in BlockList.MESSAGE.GLOBAL && time() >= BlockList.MESSAGE.GLOBAL[pid].delay)){
									DelayList.Remove(pid,"MESSAGE",type)
									return
								}
								
								local remaining = Utils.timeSecond(BlockList.MESSAGE.GLOBAL[pid].delay, true)
							
								sendMessageToPlayer(pid,255,0,0,"Posiadasz blokade pisania na czacie globalnym!","G");
								sendMessageToPlayer(pid,255,0,0,"Na³o¿ona przez: "+BlockList.MESSAGE.GLOBAL[pid].by,"G");
								sendMessageToPlayer(pid,255,0,0,"Blokada potrwa do: "+remaining,"G");
								sendMessageToPlayer(pid,255,0,0,"Powód: "+BlockList.MESSAGE.GLOBAL[pid].reason,"G");
								return;
							}
						}
						Log.Add("Logs/Chat/Global.txt","Player: ("+getPlayerSerial(pid)+":"+getPlayerName(pid)+"): "+params);
					}
				break;
				case "FACTION":
					if(params != ""){
						if(!(pid in DelayList.MESSAGE.FACTION) || (pid in DelayList.MESSAGE.FACTION && time() >= DelayList.MESSAGE.FACTION[pid])){ 
							local factionId = Player[pid].Faction;
							if(factionId != -1){
								if(factionId in Factions){
									local construct_msg = "K) "+getPlayerName(pid)+": "+params;
									foreach(fpid, player in Factions[factionId].players){
										if(player.pid != -1)
											sendMessageToPlayer(player.pid,87, 173, 110,construct_msg,"F")
									}
									DelayList.Add(pid,"MESSAGE",type)
									this.sendToDiscord(2,construct_msg);	
									Log.Add("Logs/Chat/Faction.txt","Player: ("+getPlayerSerial(pid)+":"+getPlayerName(pid)+"): "+params);
								}
							}else{
								sendMessageToPlayer(pid,255,0,0,"(K) Nie nale¿ysz do ¿adnego klanu","F");
								
							}
						}else{
							sendMessageToPlayer(pid,255,0,0,slowtext+" "+(DelayList.MESSAGE.FACTION[pid] - time())+"s","F");
						}
					}			
				break;
				case "GROUP":
					if(params != ""){
						if(!(pid in DelayList.MESSAGE.GROUP) || (pid in DelayList.MESSAGE.GROUP && time() >= DelayList.MESSAGE.GROUP[pid])){ 
							local groupId = Player[pid].Group;
							if(groupId != -1){
								if(groupId in Group){
									foreach(gId, _owner in Group[groupId].players)
										sendMessageToPlayer(gId,66, 135, 245,"(G) "+getPlayerName(pid)+": "+params+"","P")
									
									DelayList.Add(pid,"MESSAGE",type)
									Log.Add("Logs/Chat/Group.txt","Player: ("+groupId+":"+getPlayerSerial(pid)+":"+getPlayerName(pid)+"): "+params);
								}
							}else{
								sendMessageToPlayer(pid,255,0,0,"(G) Nie nale¿ysz do ¿adnej grupy","P");
								
							}
						}else{
							sendMessageToPlayer(pid,255,0,0,slowtext+" "+(DelayList.MESSAGE.GROUP[pid] - time())+"s","P");
						}
					}			
				break;	
				case "PRIVATE":
					local args = sscanf("ds", params);
					if(args){
						if(!(pid in DelayList.MESSAGE.PRIVATE) || (pid in DelayList.MESSAGE.PRIVATE && time() >= DelayList.MESSAGE.PRIVATE[pid])){ 
							local id = args[0];
							if(this.isPlayerConnected(id)){
								if(id != pid){
									if(!(pid in BlockList.MESSAGE.PRIVATE)){
										if(!(id in BlockList.MESSAGE.PRIVATE)){
											sendMessageToPlayer(pid,255, 145, 0,"PW) DO: "+getPlayerName(id)+": "+args[1]+"","L")
											sendMessageToPlayer(id,255, 145, 0,"PW) OD: "+getPlayerName(pid)+": "+args[1]+"","L")
											DelayList.Add(pid,"MESSAGE",type)
											Log.Add("Logs/Chat/PrivateMessages.txt","From: ("+getPlayerSerial(pid)+":"+getPlayerName(pid)+") To: ("+getPlayerSerial(id)+":"+getPlayerName(id)+"): "+args[1]);
										}else{
											sendMessageToPlayer(pid, 255, 0, 0, "(PW) Ten gracz posiada wy³¹czone prywatne wiadomoœci","L");
										}
									}else{
										sendMessageToPlayer(pid, 255, 0, 0, "(PW) Musisz odblokowaæ prywatne wiadomoœci w ustawieniach","L");
									}
								}else{
									sendMessageToPlayer(pid, 255, 0, 0, "(PW) Nie mo¿esz pisaæ sam ze sob¹","L");
								}
							}else{
								sendMessageToPlayer(pid,255,0,0,"(PW) Ten gracz nie jest po³¹czony z serwerem","L");
							}
						}else{
							sendMessageToPlayer(pid,255,0,0,slowtext+" "+(DelayList.MESSAGE.PRIVATE[pid] - time())+"s","L");
						}							
					}else{
						sendMessageToPlayer(pid, 255, 0, 0, "Wpisz: /pw <id_gracza>  <wiadomoœæ>","L");
					}				
				break;
			}
		}
	}
	
	function checkPlayerPenaltyMute(pid,type,mode){
		local identifier = Player[pid].Uid;
		switch(mode){
			case "p":
				identifier = Player[pid].Uid_character;
			break;
			case "g":
				identifier = getPlayerSerial(pid);
			break;
		}	
	
		local result = MySQL.Get("SELECT * FROM penaltylist WHERE identifi = '" + identifier + "' AND penaltytype = '"+type+"'");
		if(result){
			local isExi = null;
			if(time() < result["delaytime"].tointeger()){
				if(type == "MUTE"){
					BlockList.Add(pid,"MESSAGE","GLOBAL",{
						by = result["byid"].tointeger(),
						delay = result["delaytime"],
						reason = result["reason"],
					})
				}else if(type == "BAN"){
					
				}
				isExi = true;
			}else{
				MySQL.Set("DELETE FROM penaltylist WHERE id = '" + result["id"] + "'");
				if(type == "MUTE"){
					BlockList.Remove(pid,"MESSAGE","GLOBAL")
				}else if(type == "BAN"){
				
				}
				isExi = false;
			}
			
			return {id = result["id"], value = isExi};		
		}else{
			if(type == "MUTE"){
				BlockList.Remove(pid,"MESSAGE","GLOBAL")
			}else if(type == "BAN"){
				
			}			
		}	
		return null;
	}
	
	function onPlayerCommand(pid, cmd, params){
		switch (cmd){
			case "pw": case "msg": case "pm":
				this.sendMessageToChat(pid, "PRIVATE", params)
			break
			case "g":
				this.sendMessageToChat(pid, "GLOBAL", params)
			break			
		}	
	}	
}

addEventHandler("onPlayerJoin", playerController.onPlayerJoin.bindenv(playerController));
addEventHandler("onPlayerDisconnect", playerController.onPlayerDisconnect.bindenv(playerController));
addEventHandler("onPlayerRespawn", playerController.onPlayerRespawn.bindenv(playerController));
addEventHandler("onPlayerArises", playerController.onPlayerArises.bindenv(playerController));
addEventHandler("onInit", playerController.onInit.bindenv(playerController));
addEventHandler("onPacket", playerController.onPacket.bindenv(playerController));
addEventHandler("onPlayerMessage", playerController.onPlayerMessage.bindenv(playerController));
addEventHandler("onPlayerCommand", playerController.onPlayerCommand.bindenv(playerController));
