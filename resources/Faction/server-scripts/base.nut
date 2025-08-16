/*

	Developed by Retrok
	
			if(data.permissions.len() == 0)
				data.permissions = {["Lider"] = FactionPermissions}	
*/
Factions <- {};

class Faction{
	
	function onInit(){
		Faction.LoadStructures();
	}
	
	function getLastId(){
		local result = MySQL.Get("SHOW TABLE STATUS LIKE 'factions_players'");
		if(result){
			return result["Auto_increment"];
		}
	}	
	
	function LoadStructures(id = -1){
		local textnewm = (id != -1) ? " WHERE id = '"+id+"'" : "";
	
		local query = MySQL.GetAll("SELECT * FROM factions"+textnewm);
		if(query){
			foreach(result in query){
				local faction_id = result["id"].tointeger();
			
				local _color = split(result["color"], ",");
				local data = JSON.parse_ansi(result["data"])
				
				local _description = ("description" in data) ? data.description : "Brak";
				local _mainpage = ("mainpage" in data) ? data.mainpage : "Witaj w klanie!";				
				local _permissions = ("permissions" in data) ? data.permissions : {};
				local _allies = ("allies" in data) ? data.allies : {};
				local _enemies = ("enemies" in data) ? data.enemies : {};

				Faction.CreateStructure(faction_id,{
					name = result["name"],
					tag = result["tag"],
					color = [_color[0].tointeger(),_color[1].tointeger(),_color[2].tointeger(),_color[3].tointeger()],
					herb = result["herb"],
					permissions = _permissions,
					description = _description,
					mainpage = _mainpage,
					allies = _allies,
					enemies = _enemies,
					points = result["points"]
				})
				
				local players = MySQL.GetAll("SELECT * FROM factions_players WHERE f_uid = '"+faction_id+"'");
				foreach(player in players){
					local _playercolor = split(player["color"], ",");
					
					local playername = MySQL.Get("SELECT * FROM characters WHERE id = '"+player["c_uid"]+"'")
					local _name = (playername) ? playername["name"] : null;
					
					if(_name == null)
						continue;			
					
					Faction.AddPlayer({
						save = false,
						uid = faction_id,
						cid = player["c_uid"].tointeger(),
						name = _name,
						pid = -1,
						rank = player["rank"],
						color = [_playercolor[0].tointeger(),_playercolor[1].tointeger(),_playercolor[2].tointeger(),_playercolor[3].tointeger()],
					})
				}				
			}
		}
	}

	function CreateStructure(id, data = {}){
		if(!(id in Factions)){
			local _name = ("name" in data) ? data.name : "Brak";
			local _tag = ("tag" in data) ? data.tag : "BRAK";
			local _description = ("description" in data) ? data.description : "Brak";
			local _mainpage = ("mainpage" in data) ? data.mainpage : "Witaj w klanie!";
			local _herb = ("herb" in data) ? data.herb : "TEST.TGA";
			local _color = ("color" in data) ? data.color : [255, 255, 255, 255];
			local _permissions = ("permissions" in data) ? data.permissions : {};
			local _allies = ("allies" in data) ? data.allies : {};
			local _enemies = ("enemies" in data) ? data.enemies : {};
			local _players = ("players" in data) ? data.players : {};
			local _points = ("points" in data) ? data.points : 0;
			
			Factions[id] <- {
				name = _name,
				tag = _tag,
				description = _description,
				mainpage = _mainpage,
				herb = _herb,
				color = _color,
				allies = _allies,
				enemies = _enemies,
				players = _players,
				permissions = _permissions,
				points = _points
			}
		}
	}
	
	function Load(pid, all = false){
		local result = MySQL.Get("SELECT * FROM factions_players WHERE c_uid = '"+Player[pid].Uid_character+"'");
		if(result){
			local faction_id = result["f_uid"].tointeger();
		
			Player[pid].Faction = faction_id;
			
			playerController.setHerb(pid,Factions[faction_id].herb,Factions[faction_id].tag)
			
			Factions[faction_id].players[Player[pid].Uid_character.tointeger()].pid = pid;
			
			
			local player = Factions[faction_id].players[Player[pid].Uid_character.tointeger()];
			local _colorrank = Factions[faction_id].permissions
			_colorrank = (player.rank in _colorrank && "color" in _colorrank[player.rank]) ? _colorrank[player.rank].color : [255,255,255,255];
				
			local newid = (all) ? -1 : pid;
			if(newid == -1){
				Faction.Send(newid,"MEMBERLIST",faction_id,{
					id = player.id,
					name = player.name,
					rank = player.rank,
					colorname = player.color,
					colorrank = _colorrank,
				})				
			}
			
			local packet = Packet(PacketId.FACTION_SETNAME)
			packet.writeString(Factions[faction_id].name)
			packet.send(pid,RELIABLE);
		}
	}
	
	function SetRank(pid,tid,rank){
		local faction_id = Player[pid].Faction;
		if(faction_id == -1)
			return;
			
		if(tid in Factions[faction_id].players){
			local player = Factions[faction_id].players[tid];
			
			player.rank = rank;
			MySQL.Set("UPDATE factions_players SET `rank` = '"+rank+"' WHERE c_uid = '"+tid+"'");
			
			local _colorrank = Factions[faction_id].permissions
			_colorrank = (player.rank in _colorrank && "color" in _colorrank[player.rank]) ? _colorrank[player.rank].color : [255,255,255,255];
				
			Faction.Send(-1,"MEMBERLIST",faction_id,{
				id = player.id,
				name = player.name,
				rank = player.rank,
				colorname = player.color,
				colorrank = _colorrank,
			})
			
			sendMessageToPlayer(pid, 0, 173, 173,"(K) Zmieni³eœ rangê graczowi: "+player.name+" na: "+player.rank,"F")
			if(player.pid != -1)
				sendMessageToPlayer(player.pid, 0, 173, 173,"(K) Twoja ranga zosta³a zmieniona przez: "+getPlayerName(pid)+" na: "+player.rank,"F")
		}else{
			sendMessageToPlayer(pid,255,0,0,"(K) Ten gracz nie nale¿y do klanu","F");
		}
	}
	
	function LoadAll(pid){
		local faction_id = Player[pid].Faction;
		if(faction_id == -1)
			return;
			
		if(!(Player[pid].Uid_character.tointeger() in Factions[faction_id].players))
			return;	
		
		foreach(fpid, player in Factions[faction_id].players){
			local _colorrank = Factions[faction_id].permissions
			_colorrank = (player.rank in _colorrank && "color" in _colorrank[player.rank]) ? _colorrank[player.rank].color : [255,255,255,255];
					
			Faction.Send(pid,"MEMBERLIST",faction_id,{
				id = player.id,
				name = player.name,
				rank = player.rank,
				colorname = player.color,
				colorrank = _colorrank,
			})
		}
		
		local count = 1;
		foreach(id, data in Factions){
			Faction.Send(pid,"FACTIONLIST",faction_id,{
				id = count,
				name = data.name,
				tag = data.tag,
				points = data.points
			});	
			count++;
		}
		
		foreach(aid, ally in Factions[faction_id].allies){
			Faction.Send(pid,"ALLIESLIST",faction_id,{
				id = ally.id,
				name = ally.name,
				tag = Factions[ally.id].tag,
				relations = FactionRelation[ally.relations].id
			});
		}
		
		foreach(aid, ene in Factions[faction_id].enemies){
			Faction.Send(pid,"ENEMIESLIST",faction_id,{
				id = ene.id,
				name = ene.name,
				tag = Factions[ene.id].tag,
				relations = FactionRelation[ene.relations].id
			});
		}		
	}
	
	function Send(pid,option,faction_id,data){
		local header = getFactionHeaderIdFromName(option);
		if(header == -1)
			return;
	
		local packet = Packet(PacketId.FACTION_SENDDATA)
		packet.writeInt8(header)
		switch(option){
			case "MEMBERLIST":
				if(!("name" in data) && !("rank" in data) && !("id" in data) && !("colorname" in data) && !("colorrank" in data))
					return
				
				packet.writeInt32(data.id)
				packet.writeString(data.name)
				packet.writeString(data.rank)
				packet.writeUInt8(data.colorname[0])
				packet.writeUInt8(data.colorname[1])
				packet.writeUInt8(data.colorname[2])
				packet.writeUInt8(data.colorname[3])
				
				packet.writeUInt8(data.colorrank[0])
				packet.writeUInt8(data.colorrank[1])
				packet.writeUInt8(data.colorrank[2])
				packet.writeUInt8(data.colorrank[3])				
			break;
			
			case "ALLIESLIST": case "ENEMIESLIST":
				if(!("name" in data) && !("relations" in data) && !("id" in data) && !("tag" in data))
					return
				packet.writeInt32(data.id)
				packet.writeString(data.name)
				packet.writeString(data.tag)
				packet.writeUInt8(data.relations)		
			break;

			case "FACTIONLIST":
				if(!("name" in data) && !("tag" in data) && !("points" in data))
					return
				packet.writeInt32(data.id)
				packet.writeString(data.name)
				packet.writeString(data.tag)
				packet.writeInt32(data.points)		
			break;				
		}
		
		if(pid == -1){
			if(faction_id != -1){
				foreach(_id, player in Factions[faction_id].players){
					if(player.pid != -1)
						packet.send(player.pid,RELIABLE);
				}
			}
		}else{
			packet.send(pid,RELIABLE)
		}
	}
	
	function Remove(pid,option,id){
		local faction_id = pid;
		if(faction_id == -1)
			return;	
	
		local header = getFactionHeaderIdFromName(option);
		
		if(header == -1)
			return;
			
		local packet = Packet(PacketId.FACTION_REMOVEDATA)
		packet.writeInt8(header)
		packet.writeInt32(id)

		foreach(_id, player in Factions[faction_id].players){
			if(player.pid != -1)
				packet.send(player.pid,RELIABLE);
		}	
	}
	
	function DeleteStructure(id){
		if(id in Factions){
			delete Factions[id];
		}
	}
	
	function ClearPlayer(pid){
		if(playerController.isPlayerConnected(pid)){
			if(Player[pid].Faction != -1 && Player[pid].Uid_character.tointeger() in Factions[Player[pid].Faction])
				Factions[Player[pid].Faction][Player[pid].Uid_character.tointeger()].pid = null;
				
			if(Player[pid].Herb != null)
				playerController.setHerb(pid,"")
			
			Player[pid].Faction = -1;
			Player[pid].Herb = null;
		}
	}
	
	function AcceptAlliance(pid){
		if(playerController.isPlayerConnected(pid)){
			if(Player[pid].Faction != -1){
				if(Player[pid].AllianceAcceptData != null){
					if(time() - Player[pid].AllianceAcceptInterval < 30){
						local args = split(Player[pid].AllianceAcceptData,",");
						args[0] = args[0].tointeger();
						args[1] = args[1].tointeger();	
						if(args[0] in Player){
							Faction.AddConnexion(args[0],{
								uid = Player[args[0]].Faction,
								id = Player[args[1]].Faction,
								type = "ALLIES",
								name = Factions[Player[args[1]].Faction].name,
								tag = Factions[Player[args[1]].Faction].tag,
								relations = "SOJUSZ"
							})
						}
						Player[pid].FactionAcceptData = null
					}else{
						sendMessageToPlayer(pid,255,0,0,"(K) Zaproszenie do sojuszu wygas³o po up³ywie 30 sekund","F");
					}
				}else{
					sendMessageToPlayer(pid,255,0,0,"(K) Nie posiadasz zaproszenia do sojuszu z klanem","F");
				}
			}else{t
				sendMessageToPlayer(pid,255,0,0,"(K) Nie nale¿ysz do ¿adnego klanu","F");
			}
		}
	}
	
	function InviteAlliance(pid,fid){
		local result = MySQL.Get("SELECT * FROM factions WHERE id = '"+fid+"'");
		if(result){
			local tid = getCharacterIdFromUid(result["owner"].tointeger())
			if(tid != null){	
				if(playerController.isPlayerConnected(pid) && playerController.isPlayerConnected(tid)){
					if(Player[pid].Faction == -1)
						return;
					local permission = Faction.GetPlayerPermissions(Player[pid].Faction,Player[pid].Uid_character.tointeger());
					if("ADD_ALLIES" in permission){		
						if(Player[tid].AllianceAcceptInterval == 0 || (time() - Player[tid].AllianceAcceptInterval) >= 30){
							if(Player[tid].Faction != -1){
								Player[tid].AllianceAcceptInterval = time();
								Player[tid].AllianceAcceptData = pid+","+tid;	
									
								sendMessageToPlayer(pid, 173, 173, 173,"(K) Wys³a³eœ zaproszenie do sojuszu klanowi: "+Factions[Player[tid].Faction].name,"F")
								
								local packet = Packet(PacketId.SEND_HL_TO_ALLIANCE);
								packet.writeString(Factions[Player[pid].Faction].name);
								packet.send(tid,RELIABLE);

							}else{
								sendMessageToPlayer(pid,255,0,0,"(K) Ten gracz nie nale¿y do klanu","F");
							}
						}else{
							sendMessageToPlayer(pid,255,0,0,"(K) Ten gracz ju¿ posiada zaproszenie do klanu","F");
						}
					}else{
						sendMessageToPlayer(pid,255,0,0,"(K) Nie posiadasz uprawnieñ do wykonania tej czynnoœci","F");
					}
				}else{
					sendMessageToPlayer(pid,255,0,0,"(K) Ten gracz nie jest po³¹czony z serwerem","F");
				}
			}else{
				sendMessageToPlayer(pid,255,0,0,"(K) W³aœciciel klanu nie jest po³¹czony z serwerem","F");
			}
		}
	}	
	
	function JoinPlayer(pid){
		if(playerController.isPlayerConnected(pid)){
			if(Player[pid].Faction == -1){
				if(Player[pid].FactionAcceptData != null){
					if(time() - Player[pid].FactionAcceptInterval < 30){
						local args = split(Player[pid].FactionAcceptData,",");
						args[0] = args[0].tointeger();
						args[1] = args[1].tointeger();
						
						if(args[1] == pid){
							if(args[0] in Player && Player[args[0]].Faction != -1){
								Faction.AddPlayer({
									save = true,
									uid = Player[args[0]].Faction,
									cid = Player[args[1]].Uid_character.tointeger(),
									name = getPlayerName(args[1]),
									pid = pid,
									rank = "Nowy",
									color = [255,255,255,255],							
								});
								
								Player[args[1]].FactionAcceptData = null
							}
						}
					}else{
						sendMessageToPlayer(pid,255,0,0,"(K) Zaproszenie wygas³o po up³ywie 30 sekund","F");
					}
				}else{
					sendMessageToPlayer(pid,255,0,0,"(K) Nie posiadasz zaproszenia do klanu","F");
				}
			}else{
				sendMessageToPlayer(pid,255,0,0,"(K) Nale¿ysz ju¿ do jakiegoœ klanu","F");
			}
		}	
	}
	
	function InvitePlayer(pid,tid){
		if(playerController.isPlayerConnected(pid) && playerController.isPlayerConnected(tid)){
			if(Player[pid].Faction == -1)
				return;
			local permission = Faction.GetPlayerPermissions(Player[pid].Faction,Player[pid].Uid_character.tointeger());
			if("ADD_MEMBER" in permission){		
				if(Player[tid].FactionAcceptInterval == 0 || (time() - Player[tid].FactionAcceptInterval) >= 30){
					if(Player[tid].Faction == -1){
						Player[tid].FactionAcceptInterval = time();
						Player[tid].FactionAcceptData = pid+","+tid;	
							
						sendMessageToPlayer(pid, 173, 173, 173,"(K) Wys³a³eœ zaproszenie do klanu graczowi: "+getPlayerName(tid),"F")
						
						local packet = Packet(PacketId.SEND_HL_TO_FACTION);
						packet.writeInt16(pid);
						packet.send(tid,RELIABLE);

					}else{
						sendMessageToPlayer(pid,255,0,0,"(K) Ten gracz nale¿y do jakiegoœ klanu","F");
					}
				}else{
					sendMessageToPlayer(pid,255,0,0,"(K) Ten gracz ju¿ posiada zaproszenie do klanu","F");
				}
			}else{
				sendMessageToPlayer(pid,255,0,0,"(K) Nie posiadasz uprawnieñ do wykonania tej czynnoœci","F");
			}
		}else{
			sendMessageToPlayer(pid,255,0,0,"(K) Ten gracz nie jest po³¹czony z serwerem","F");
		}	
	}
	
	function CreateFaction(pid,name,tag,description,herbid,color){
		local result = MySQL.Get("SELECT * FROM factions WHERE name != '"+name+"' AND tag != '"+tag+"'");
		if(result){
			local newdataobj = {}
			newdataobj.allies <- {};
			newdataobj.enemies <- {};
			newdataobj.description <- description;
			newdataobj.mainpage <- "Witaj w klanie!";
			newdataobj.permissions <- {["Lider"] = FactionPermissions, ["Nowy"] = {}}
			
			local newdata = JSON.dump_ansi(newdataobj, 2)
		
			local query =  MySQL.Set("INSERT INTO factions (`owner`, `name`, `tag`, `herb`, `color`, `data`) VALUES ('"+ Player[pid].Uid_character +"', '"+ name +"', '"+ tag +"', 'F_HERB"+herbid+".TGA', '"+ color[0] +","+ color[1] +","+ color[2] +",255', '"+newdata+"')");
			if(query != false && typeof(query) == "integer"){	
				local query2 =  MySQL.Set("INSERT INTO factions_players (`f_uid`, `c_uid`, `rank`, `color`) VALUES ('"+ query +"', '"+ Player[pid].Uid_character +"', 'Lider', '255,0,0,255')");
				if(query2 != false && typeof(query2) == "integer"){
					Faction.sendError(pid,"SUCCESS")
					Faction.LoadStructures(query)
					Faction.Load(pid, true)
					Faction.LoadAll(pid)
					
					Faction.Send(-1,"FACTIONLIST",query,{
						id = Factions.len(),
						name = name,
						tag = tag,
						points = 0
					});	
				}
			}
		}else{
			Faction.sendError(pid,"Tag lub nazwa jest zajêta")
		} 
	}
	
	function sendError(pid,text){
		local packet = Packet(PacketId.FACTION_CREATEERROR)
		packet.writeString(text)
		packet.send(pid,RELIABLE);
	}
	
	function AddPlayer(data = {}){
		local _uid = ("uid" in data) ? data.uid : -1;
		local _save = ("save" in data) ? data.save : false;
		local _cid = ("cid" in data) ? data.cid : -1;
		local _pid = ("pid" in data) ? data.pid : -1;
		
		local inFaction = GetPlayerInFaction(_uid,_cid)	
		
		if(inFaction == null){
			local _name = ("name" in data) ? data.name : "Brak";
			local _rank = ("rank" in data) ? data.rank : "Brak";
			local _color = ("color" in data) ? data.color : [255, 255, 255, 255];
			
			Factions[_uid].players[_cid] <- {
				pid = _pid,
				id = _cid,
				name = _name,
				rank = _rank,
				color = _color
			}

			if(_save && _cid != -1){
				local query =  MySQL.Set("INSERT INTO factions_players (`f_uid`, `c_uid`, `rank`, `color`) VALUES ('"+ _uid +"', '"+ _cid +"', '"+ _rank +"', '"+ _color[0] +","+ _color[1] +","+ _color[2] +","+ _color[3] +"')");
				if(query != false){
					if(_pid != -1){
						sendMessageToPlayer(_pid,0,255,0,"(K) Do³¹czy³eœ do klanu: "+Factions[_uid].name,"F");
						foreach(player in Factions[_uid].players){
							if(player.pid != -1 && player.pid != _pid)
								sendMessageToPlayer(player.pid,0,255,0,"(K) Do³¹czy³ do klanu: "+_name,"F");
						}
						
						Faction.Load(_pid, true)
						Faction.LoadAll(_pid)
					}
				}
			}
		}else{
			if(!_save)
				sendMessageToPlayer(_pid,255,0,0,"(K) Ten gracz jest ju¿ w jakimœ klanie","F");
		}
	}
	
	function RemovePlayer(pid,tid){
		local member = Player[pid].Faction;
		if(member != -1){
			local inFaction = Faction.GetPlayerInFaction(member,tid)
			if(inFaction != null){
				local permission = Faction.GetPlayerPermissions(member,Player[pid].Uid_character.tointeger());
				if("REMOVE_MEMBER" in permission){
					if("OWNER" in Faction.GetPlayerPermissions(member,inFaction.id)){
						sendMessageToPlayer(pid,255,0,0,"(K) Nie mo¿na wyrzuciæ w³aœciciela klanu","F");
						return;
					}
					
					MySQL.Set("DELETE FROM factions_players WHERE c_uid = '"+Factions[member].players[tid].id+"'")
					foreach(player in Factions[member].players){
						if(player.pid != -1 && player.pid != pid && player.pid != Factions[member].players[tid].pid)					
							sendMessageToPlayer(player.pid,107, 189, 91,"(K) Z klanu zosta³ wyrzucony: "+Factions[member].players[tid].name,"F");
					}
					
					sendMessageToPlayer(pid,107, 189, 91,"(K) Wyrzuci³eœ z klanu gracza: "+Factions[member].players[tid].name,"F");
					
					if(Factions[member].players[tid].name != -1)
						sendMessageToPlayer(Factions[member].players[tid].pid,255, 0, 0,"(K) Zosta³eœ wyrzucony z klanu: "+Factions[member].name,"F");
				
					Faction.Remove(member,"MEMBERLIST",tid)
					if(Factions[member].players[tid].pid != -1)
						Faction.ClearPlayer(Factions[member].players[tid].pid);
					delete Factions[member].players[tid]
				}else{
					sendMessageToPlayer(pid,255,0,0,"(K) Nie posiadasz uprawnieñ do wykonania tej czynnoœci","F");
				}
			}
		}
	}
	
	function LeavePlayer(pid){
		local member = Player[pid].Faction;
		if(member != -1){
			local tid = Player[pid].Uid_character.tointeger();
			if("OWNER" in Faction.GetPlayerPermissions(member,tid)){
				sendMessageToPlayer(pid,255,0,0,"(K) Nie mo¿esz opuœciæ klanu","F");
				return;
			}			
			
			MySQL.Set("DELETE FROM factions_players WHERE c_uid = '"+Player[pid].Uid_character+"'")
			foreach(player in Factions[member].players){
				if(player.pid != -1 && player.pid != pid)
					sendMessageToPlayer(player.pid,107, 189, 91,"(K) Klan opuœci³ gracz: "+getPlayerName(pid),"F");
			}
			sendMessageToPlayer(pid,255, 0, 0,"(K) Opuœci³eœ klan: "+Factions[member].name,"F");
			
			Faction.Remove(member,"MEMBERLIST",tid)
			Faction.ClearPlayer(pid);
			delete Factions[member].players[tid]			
		}else{
			sendMessageToPlayer(pid,255,0,0,"(K) Nie nale¿ysz do ¿adnego klanu","F");
		}
	}
	
	function AddConnexion(pid,data){
		local _uid = ("uid" in data) ? data.uid : -1;
		local _type = ("type" in data) ? data.type : "ALLIES";
		if(Player[pid].Faction != -1){
			local permission = Faction.GetPlayerPermissions(_uid,Player[pid].Uid_character.tointeger());

			if("ADD_ENEMY" in permission || "ADD_ALLIES" in permission){
				local _id = ("id" in data) ? data.id : -1;
				local _name = ("name" in data) ? data.name : "Brak";
				local _relations = ("relations" in data) ? data.relations : "NEUTRAL";	
				local _tag = ("tag" in data) ? data.tag : "BRAK";	
				
				if(!(_relations in FactionRelation))
					return;
				
				if(!(_name in Factions[_uid].allies) && !(_name in Factions[_uid].enemies)){
					if(_type == "ALLIES"){
						if(Factions[_uid].allies.len() >= FACTION_MAX_ALLIES){
							sendMessageToPlayer(pid,255,0,0,"(K) Przekroczono maxymaln¹ iloœæ sojuszników, limit wynosi: "+FACTION_MAX_ALLIES,"F");
							return
						}
						foreach(player in Factions[_uid].players)
							sendMessageToPlayer(player.pid,107, 189, 91,"(K) Zawi¹zano sojusz z klanem: "+_name,"F");
							
						foreach(player in Factions[_id].players)
							sendMessageToPlayer(player.pid,107, 189, 91,"(K) Zawi¹zano sojusz z klanem: "+Factions[_uid].name,"F");							
						
						Factions[_uid].allies[_name] <- {id = _id, name = _name, relations = _relations, tag = _tag}
						Factions[_id].allies[Factions[_uid].name] <- {id = _uid, name = Factions[_uid].name, tag = Factions[_uid].tag, relations = _relations}
					}else{
						if(Factions[_uid].enemies.len() >= FACTION_MAX_ENEMIES){
							sendMessageToPlayer(pid,255,0,0,"(K) Przekroczono maxymaln¹ iloœæ wrogów, limit wynosi: "+FACTION_MAX_ALLIES,"F");
							return
						}					
					
						foreach(player in Factions[_uid].players)
							sendMessageToPlayer(player.pid,107, 189, 91,"(K) Rozpoczêto wojne z klanem: "+_name,"F");
							
						foreach(player in Factions[_id].players)
							sendMessageToPlayer(player.pid,107, 189, 91,"(K) Rozpoczêto wojne z klanem: "+Factions[_uid].name,"F");		

						Factions[_uid].enemies[_name] <- {id = _id, name = _name, relations = _relations, tag = _tag}
						Factions[_id].enemies[Factions[_uid].name] <- {id = _uid, name = Factions[_uid].name, tag = Factions[_uid].tag, relations = _relations}							
					}				
				
					Faction.Send(-1,_type+"LIST",_uid,{ id = _id, name = _name, tag = _tag, relations = FactionRelation[_relations].id});
					Faction.Send(-1,_type+"LIST",_id,{id = _uid, name = Factions[_uid].name, tag = Factions[_uid].tag, relations = FactionRelation[_relations].id});					
					
					Faction.SaveFaction(_uid);
					Faction.SaveFaction(_id);
					
				}else{
					if(_name in Factions[_uid].allies)
						sendMessageToPlayer(pid,255,0,0,"(K) Ten klan jest ju¿ na liœcie sojuszników","F");
					if(_name in Factions[_uid].enemies)	
						sendMessageToPlayer(pid,255,0,0,"(K) Ten klan jest ju¿ na liœcie wrogów","F");
				}
			}else{
					sendMessageToPlayer(pid,255,0,0,"(K) Nie posiadasz uprawnieñ do wykonania tej czynnoœci","F");
			}
		}
	}
	
	function SaveFaction(id){
		if(id in Factions){
			local data = Factions[id];
			
			local obj = {description = data.description, mainpage = data.mainpage, permissions = data.permissions, allies = data.allies, enemies = data.enemies}
			local newobj = JSON.dump_ansi(obj, 2)
			MySQL.Set("UPDATE factions SET data = '"+newobj+"' WHERE id = '"+id+"'");
		}
	}
	
	function GetPlayerPermissions(fid,uid){
		local inFaction = GetPlayerInFaction(fid,uid)	
		if(inFaction != null){	
			local permission = Factions[fid].permissions
			if(permission.len() != 0){
				if(inFaction.rank in permission){
					return permission[inFaction.rank];
				}
			}
		}
		return {};
	}
	
	function GetPlayerInFaction(id,pid){
		if(id == -1)
			return false;
		
		if(id in Factions){
			if(pid in Factions[id].players)
				return Factions[id].players[pid];
				
			return null;	
		}
		return false;
	}

	function Command_Manage(pid,params){
		local args = split(params, " ");
		if(1 in args){
			try { args[1] = args[1].tointeger(); }catch (err) {}
		}
		if(0 in args){
			switch(args[0]){
				case "leave": case "opusc":
					Faction.LeavePlayer(pid)
				break;
				
				case "join": case "dolacz":
					Faction.JoinPlayer(pid);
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
						
						if(target == -1)
							return;						
						
						Faction.InvitePlayer(pid,target)
					}
				break;
				
				case "kick": case "wyrzuc":
					local target = -1;
					
					if(typeof(args[1]) == "integer"){
						target = args[1];
						if(playerController.isPlayerConnected(target)){
							target = Player[target].Uid_character
						}else{
							sendMessageToPlayer(pid,255,0,0,"(K) Ten gracz nie jest po³¹czony z serwerem","F");
							return;
						}

					}else if(typeof(args[1]) == "string"){
						if(Player[pid].Faction != -1){
							foreach(id, data in Factions[Player[pid].Faction].players){
								if(data.name == args[1]){
									if(target == -1)
										target = data.id;
								}
							}
						}
					}
					
					if(target == -1){
						sendMessageToPlayer(pid,255,0,0,"(K) Ten gracz nie nale¿y do klanu","F");
						return;
					}
	
					Faction.RemovePlayer(pid,target)
				break;
				
				case "alliance": case "sojusz":
					Faction.AcceptAlliance(pid);
				break;				
			}
		}else{
			sendMessageToPlayer(pid,255,0,0,"(K) Error: Podana komenda nie istnieje sprawdŸ panel pomocy","F");
		}	
	}
	
	function SendMessageToPlayersInFaction(pid,params){
		if(playerController.isPlayerConnected(pid)){
			local factionId = Player[pid].Faction;
			if(factionId != -1){
				if(factionId in Factions){
					foreach(fpid, player in Factions[factionId].players){
						if(player.pid != -1)
							sendMessageToPlayer(player.pid,87, 173, 110,"(K) "+getPlayerName(pid)+": "+params+"","F")
					}
				}
			}else{
				sendMessageToPlayer(pid,255,0,0,"(K) Nie nale¿ysz do ¿adnego klanu","F");
				
			}
		}	
	}
	
	function FactionList_Click(pid,type,tag){
		if(playerController.isPlayerConnected(pid)){
			local factionId = Player[pid].Faction;
			if(factionId != -1){		
				local result = MySQL.Get("SELECT * FROM factions WHERE tag = '"+tag+"'");
				if(result && factionId != result["id"].tointeger()){
					switch(type){
						case 1: //Sojusz
							Faction.InviteAlliance(pid,result["id"].tointeger())
						break;
						case 2: //Wojna
							Faction.AddConnexion(pid,{
								uid = factionId,
								id = result["id"].tointeger(),
								type = "ENEMIES",
								name = result["name"],
								tag = result["tag"],
								relations = "WAR"
							})
						break;
						case 3: //Showinfo
						
						break;
					}
				}
			}
		}
	}
	
	function AlliesList_Click(pid,type,fid){
		if(playerController.isPlayerConnected(pid)){
			local factionId = Player[pid].Faction;
			if(factionId != -1){
				switch(type){
					case 1: //Stop
						if(fid in Factions){
							if(Factions[fid].name in Factions[factionId].allies){
								delete Factions[factionId].allies[Factions[fid].name]
								delete Factions[fid].allies[Factions[factionId].name]
								
								Faction.SaveFaction(factionId);
								Faction.SaveFaction(fid);	

								foreach(player in Factions[factionId].players)
									sendMessageToPlayer(player.pid,107, 189, 91,"(K) Sojusz z klanem: "+Factions[fid].name+" zosta³ rozwi¹zany","F");
							
								foreach(player in Factions[fid].players)
									sendMessageToPlayer(player.pid,107, 189, 91,"(K) Sojusz z klanem: "+Factions[factionId].name+" zosta³ rozwi¹zany","F");									
							
								Faction.Remove(factionId,"ALLIESLIST",fid)
								Faction.Remove(fid,"ALLIESLIST",factionId)
							}else{
								sendMessageToPlayer(pid,255,0,0,"(K) Nie posiadasz sojuszu z tym klanem","F");
							}					
						}
					break;
				}			
			}
		}
	}
	
	function EnemiesList_Click(pid,type,fid){
		if(playerController.isPlayerConnected(pid)){
			local factionId = Player[pid].Faction;
			if(factionId != -1){
				switch(type){
					case 1: //Stop
						
					break;
				}			
			}
		}
	}	

	function Kick(pid,tid){
		Faction.RemovePlayer(pid,tid)
	}

	function ChangeRank(pid,tid,rank){
		Faction.SetRank(pid,tid,rank)
	}

	function AddToGroup(pid,tid){
		Faction.InvitePlayer(pid,tid)
	}

	function onPlayerCommand(pid, cmd, params){
		switch (cmd){
			//Admin command
			case "klan": case "clan": {Faction.Command_Manage(pid, params); break;}
			case "k": {playerController.sendMessageToChat(pid, "FACTION", params); break;}
		}	
	}

	function onPacket(pid, packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.FACTION_CHANGERANK:
				Faction.ChangeRank(pid,packet.readInt16(),packet.readString())
			break;		
			case PacketId.FACTION_KICK:
				Faction.Kick(pid,packet.readInt16())
			break;
			case PacketId.FACTION_ADDTOGROUP:
				Faction.AddToGroup(pid,packet.readInt16())
			break;
			case PacketId.FACTION_OPENPANEL:
				if(Player[pid].Faction != -1){
					local packet = Packet(PacketId.FACTION_STARTPANEL)
					packet.send(pid,RELIABLE);
				}else{
					if(Quest_logic.getFinishQuest(pid,"GIRION_KLAN","NPC")){
						local packet = Packet(PacketId.FACTION_OPENCREATEPANEL)
						packet.send(pid,RELIABLE);
					}
				}
			break;
			case PacketId.FACTION_JOIN:
				Faction.JoinPlayer(pid);				
			break;
			case PacketId.FACTION_CREATE:
				Faction.CreateFaction(pid,packet.readString(),packet.readString(),packet.readString(),packet.readUInt8(),[packet.readUInt8(),packet.readUInt8(),packet.readUInt8()])
			break;
			case PacketId.FACTION_FACTIONLISTCLICK:
				Faction.FactionList_Click(pid,packet.readUInt8(),packet.readString());
			break;
			case PacketId.FACTION_ALLIESLISTCLICK:
				Faction.AlliesList_Click(pid,packet.readUInt8(),packet.readInt16())
			break;
			case PacketId.FACTION_ENEMIESLISTCLICK:
				Faction.EnemiesList_Click(pid,packet.readUInt8(),packet.readInt16())
			break;
			case PacketId.FACTION_ACCEPTALLIANCE:
				Faction.AcceptAlliance(pid);
			break;
		}
	}	
}

addEventHandler("onPacket", Faction.onPacket.bindenv(this));
addEventHandler("onPlayerCommand", Faction.onPlayerCommand.bindenv(this));
addEventHandler("onInit", Faction.onInit.bindenv(this));