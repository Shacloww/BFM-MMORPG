/*
 
  Developed by: Retrok

*/
Admin <- {};

Admin.debug <- function(pid,r,g,b,text,header = "L"){
	if(Player[pid].Rank != null && Player[pid].DebugMode != false)
		sendMessageToPlayer(pid,r,g,b,text,header);
}

addEventHandler("onPlayerCommand", function(pid, cmd, params){
	switch (cmd){
		//Admin command
		case "tp": {Cmd_Teleport(pid, params); break;}
		case "tpto": {Cmd_TeleportTo(pid, params); break;}
		case "tpall": {Cmd_TeleportAll(pid, params); break;}
		case "tparea": {Cmd_TeleportArea(pid, params); break;}
		case "addarea": {Cmd_AddTeleportArea(pid, params); break;}
		case "giveitem": {Cmd_GiveItems(pid, params); break;}
		case "cleareq": {Cmd_ClearEq(pid); break;}
		case "kill": {Cmd_Kill(pid); break;}
		case "givestat": {Cmd_AddStatistics(pid,params); break;}
		case "time": {Cmd_Time(pid, params); break;}
		case "changeworld": {Cmd_TpWorld(pid,params); break;}
		case "open": {Cmd_Open(pid,params); break;}
		case "refreshcreatures": {Cmd_RefreshCreatures(pid); break;}
		case "restart": {Cmd_Restart(pid, params); break;}
		case "setherb": {Cmd_SetHerb(pid, params); break;}
		case "mds": {Cmd_SetMds(pid, params); break;}
		
		case "ban": {Cmd_Ban(pid, params, "BAN"); break;}
		case "unban": {Cmd_UnBan(pid, params, "BAN"); break;}
		
		case "list": {Cmd_List(pid); break;}
		
		case "rank": {Cmd_Rank(pid, params); break;}
		case "unrank": {Cmd_UnRank(pid, params); break;}
		case "kick": {Cmd_Kick(pid, params); break;}
		
		case "mute": {Cmd_Ban(pid,params, "MUTE"); break;}
		case "unmute": {Cmd_UnBan(pid, params, "MUTE"); break;}
		
		case "learnskill": {Cmd_LearnSkill(pid, params); break;}
		
		case "runskill": {
			if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator"){
				local args = split(params, " ");
				if(1 in args){
					try { args[1] = args[1].tointeger(); }catch (err) {}
				}				
				
				if(args.len() == 2){
					Skill.Execute(pid, args[0],[args[1]]);
					Console.debug("Player with id: "+pid+" execute skill: "+args[0]+" target: "+args[1]);
				}else if(args.len() == 1){
					Skill.Execute(pid, args[0],[]);
					Console.debug("Player with id: "+pid+" execute skill: "+args[0]);				
				}else{
					sendMessageToPlayer(pid, 255, 0, 0, "ACP) /runskill INDEX_SKILLA <OPCJONALNE: IDGRACZA>");
				}
			}
		break;}	

		case "debugmode": {
			if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator"){
				Player[pid].DebugMode = !Player[pid].DebugMode
				if(!Player[pid].DebugMode){
					sendMessageToPlayer(pid, 255, 0, 0,"Ustawiono DebugMode na: OFF")
				}else{
					sendMessageToPlayer(pid, 0, 255, 0,"Ustawiono DebugMode na: ON")
				}
			}
		break;}	

		case "inv": {
			if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator"){
				setPlayerInvisible(pid, !getPlayerInvisible(pid))
				if(!getPlayerInvisible(pid)){
					sendMessageToPlayer(pid, 255, 0, 0,"Ustawiono niewidzialnoœæ na: OFF")
				}else{
					sendMessageToPlayer(pid, 0, 255, 0,"Ustawiono niewidzialnoœæ na: ON")
				}
			}
		break;}			
		
		case "cp": {savePosition(pid,params,false); break;}
		case "dp": {savePosition(pid,params,true); break;}		
	}
});

function Cmd_LearnSkill(pid,params){
	if(playerController.isPlayerConnected(pid)){
		if(Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
			local args = sscanf("s", params);
			if(args){
				local item = args[0];	
				local index = null;
				
				local child_params = (item in Skills.Merge) ? Skills.Merge[item] : null;
				if(child_params != null){
					index = args[0]; 
					item = -1;
				}
				
				Skill.Learn(pid,item,index)
				
			}else{
				sendMessageToPlayer(pid, 255, 0, 0, "ACP) /learnskill <instancjaitemu/indexskilla>");
			}
		}
	}
}

function Cmd_Kick(pid, params){
	if(playerController.isPlayerConnected(pid)){
		if(Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
		local args = sscanf("ds", params);
			if(args){
				local id = args[0];
				if(playerController.isPlayerConnected(id)){
					if(id != pid){
						sendMessageToAll(255,0,0,"Gracz: " + getPlayerName(id) + " zosta³ wyrzucony z serwera!");
						sendMessageToAll(255,0,0,"Przez: "+getPlayerName(pid));
						sendMessageToAll(255,0,0,"Powód: "+args[1]);
						kick(id,args[1]);
					}else{
						sendMessageToPlayer(pid, 255, 0, 0, "ACP) Nie mo¿esz wykopaæ sam siebie");
					}
				}
			}else{
				sendMessageToPlayer(pid, 255, 0, 0, "ACP) /kick <idgracza> <powód>");
			}
		}
	}
}

function Cmd_Rank(pid, params){
	if(playerController.isPlayerConnected(pid)){
		if(Player[pid].Rank == "H@"){
			local args = sscanf("dsddd", params);
			if(args){
				local id = args[0];
				if(playerController.isPlayerConnected(id)){
					if(id != pid){
						local result = MySQL.Get("SELECT * FROM ranks WHERE login = '" + getPlayerName(id) + "'");
						if(!(result)){
							local query = MySQL.Set("INSERT INTO ranks (serial, rank, color, login) VALUES ('" + getPlayerSerial(id) + "', '" + args[1] + "', '" + args[2] + "," + args[3] + "," + args[4] + "', '" + getPlayerName(id) + "')")
							if(query != false && typeof(query) == "integer"){
								Player[id].Rank = args[1];
								Player[id].RankColor = [args[2],args[3],args[4]];

								sendMessageToPlayer(pid,227, 131, 14,"Nadano rangê: "+ args[1] +" graczowi: "+ getPlayerName(id) +" kolor (" + args[2] + "," + args[3] + "," + args[4]+")");
							}else{
								sendMessageToPlayer(pid, 255, 0, 0, "ACP) Wyst¹pi³ b³¹d podczas nadawania rangi","L");
							}
						}else{
							sendMessageToPlayer(pid, 255, 0, 0, "ACP) Ten gracz ju¿ posiada rangê","L");
						}
					}else{
						sendMessageToPlayer(pid, 255, 0, 0, "ACP) Nie mo¿esz daæ rangi sam sobie","L");
					}
				}
			}else{
				sendMessageToPlayer(pid, 255, 0, 0, "ACP) /rank <idgracza> <ranga> <0-255> <0-255> <0-255>","L");
			}
		}
	}
}

function Cmd_UnRank(pid, params){
	if(playerController.isPlayerConnected(pid)){
		if(Player[pid].Rank == "H@"){
			if(params != ""){
				local result = MySQL.Get("SELECT * FROM ranks WHERE login = '" + params + "'");
				if(result){
					MySQL.Set("DELETE FROM ranks WHERE login = '" + params + "'");
					sendMessageToPlayer(pid,227, 131, 14,"Uprawnienia: "+result["rank"]+" zosta³y odebrane graczowi: "+params,"L");
					
					foreach(tid, data in Player){
						if(getPlayerName(tid) == params){
							Player[tid].Rank = null;
							Player[tid].RankColor = [255,255,255];
						}
					}
				}else{
					sendMessageToPlayer(pid, 255, 0, 0, "ACP) Ten gracz nie posiada rangi!");
				}
			}else{
				sendMessageToPlayer(pid, 255, 0, 0, "ACP) /unrank <nick>");
			}
		}
	}
}

function Cmd_List(pid){
	if(playerController.isPlayerConnected(pid)){
		if(Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator"){
			local list = MySQL.GetAll("SELECT * FROM penaltylist");
			sendMessageToPlayer(pid,235, 52, 125,"ACP) Lista ukaranych:","I");
			foreach(data in list){
				sendMessageToPlayer(pid,255, 255, 255,"TYP: "+data["penaltytype"]+" UID: "+data["id"]+" UKARANY: "+data["identifi"]+" PRZEZ: "+data["byid"]+"...","I");
			}
		}
	}
}

function Cmd_UnBan(pid,params, state){
	if(playerController.isPlayerConnected(pid)){
		if(Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator"){
			local args = sscanf("d", params);
			if(args){
				local uid = args[0]
				local result = MySQL.Get("SELECT * FROM penaltylist WHERE id = '" + uid + "' AND penaltytype == '"+state+"'");
				if(result){
					MySQL.Set("DELETE FROM penaltylist WHERE id = '"+uid+"'")
					
					if(state == "BAN") sendMessageToPlayer(pid, 255, 255, 0, "Banicja z gracza: "+result["name"]+" zosta³a zdjêta!","L");
					
					if(state == "MUTE"){
						foreach(tid, data in Player){
							if(getPlayerName(tid) == result["name"])
								BlockList.Remove(tid,"MESSAGE","GLOBAL")	
						}
						sendMessageToPlayer(pid, 255, 255, 0, "Wyciszenie z gracza: "+result["name"]+" zosta³o zdjête!","L");
					}
				}else{
					sendMessageToPlayer(pid,255,0,0,"ACP) Te uid nie jest ukarane lub nie ten typ kary","I");
				}
			}else{
				if(state == "BAN") sendMessageToPlayer(pid,255,0,0,"ACP) Wpisz: /unban <uid>","I");
				if(state == "MUTE") sendMessageToPlayer(pid,255,0,0,"ACP) Wpisz: /unmute <uid>","I");
			}
		}
	}
}

function Cmd_Ban(pid,params, state){
	if(playerController.isPlayerConnected(pid)){
		if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator"){
			local args = sscanf("ddsss", params);
			if(args){
				local type = args[2].tolower();
				local id = args[0];
				local delay = args[1];
				local unittype = args[3].tolower();
				local reason = args[4]
				if(playerController.isPlayerConnected(id)){
					if(id == pid){
						if(type == "k" || type == "p" || type == "g"){
							if(unittype == "g" || unittype == "m" || unittype == "s" || unittype == "d" || unittype == "mi" || unittype == "l"){
								if(reason != ""){
									if(delay > 0){	
										local identifier = Player[id].Uid;
										local unitname =  "Konto";
										
										switch(type){
											case "p":
												identifier = Player[id].Uid_character;
												unitname =  "Postaæ";
											break;
											case "g":
												identifier = getPlayerSerial(id);
												unitname =  "Globalny";
											break;
										}
										
										local result = MySQL.Get("SELECT * FROM penaltylist WHERE identifi = '" + identifier + "' AND penaltytype != '"+state+"'");
										if(result){
											sendMessageToPlayer(pid, 255, 0, 0, "ACP) Ten gracz jest ju¿ ukarany","L");
											return;
										}
									
										switch(unittype){
											case "g":
												delay = (delay * 3600).tointeger();
											break;
											case "m":
												delay = (delay * 60).tointeger();
											break;
											case "d":
												delay = (delay * 86400).tointeger();
											break;
											case "mi":
												delay = (delay * 2629743.83).tointeger();
											break;
											case "l":
												delay = (delay * 31556926).tointeger();
											break;
										}
										delay += time();
										
										local query = MySQL.Set("INSERT INTO penaltylist (`penaltytype`, `identifi`, `typename`, `byid`, `delaytime`, `reason`, `name`) VALUES ('"+state+"', '"+ identifier +"', '"+ type +"', '"+ Player[pid].Uid +"', '"+ delay +"', '"+ reason +"', '"+ getPlayerName(id) +"')");
										if(query != false && typeof(query) == "integer"){	
											local remaining = Utils.timeSecond(delay, true)
											switch(state){
												case "BAN":
													sendMessageToAll(255,0,0,"Gracz: " + getPlayerName(id) + " zosta³ skazany na banicje!");
													sendMessageToAll(255,0,0,"Rodzaj: "+unitname);	
													sendMessageToAll(255,0,0,"Przez: "+getPlayerName(pid));
													sendMessageToAll(255,0,0,"Ban potrwa do: "+remaining);
													sendMessageToAll(255,0,0,"Powód: "+reason);										
													
													Log.Add("Logs/Bans.txt","From: ("+getPlayerSerial(pid)+":"+getPlayerName(pid)+") To: ("+getPlayerSerial(id)+":"+getPlayerName(id)+") Reason: "+reason);
													
													kick(id,"You have been banned");
												break;
												case "MUTE":
													sendMessageToAll(200,0,0,"Gracz: " + getPlayerName(id) + " zosta³ wyciszony!");
													sendMessageToAll(200,0,0,"Rodzaj: "+unitname);	
													sendMessageToAll(200,0,0,"Przez: "+getPlayerName(pid));
													sendMessageToAll(200,0,0,"Wyciszenie potrwa do: "+remaining);
													sendMessageToAll(200,0,0,"Powód: "+reason);	

													BlockList.Add(id,"MESSAGE","GLOBAL",{
														by = getPlayerName(pid),
														delay = remaining,
														reason = reason,
													})
												
													Log.Add("Logs/Mute.txt","From: ("+getPlayerSerial(pid)+":"+getPlayerName(pid)+") To: ("+getPlayerSerial(id)+":"+getPlayerName(id)+") Reason: "+reason);
												break;
											}
										}
									}else{
										sendMessageToPlayer(pid, 255, 0, 0, "ACP) Czas musi wynosiæ minimum 1","L");
									}
								}else{
									sendMessageToPlayer(pid, 255, 0, 0, "ACP) Wpisz powód","L");
								}
							}else{
								sendMessageToPlayer(pid, 255, 0, 0, "ACP) Niepoprawna jednostka czasowa! Dostêpne jednostki czasowe: g/m/s/d/mi/l","L");
							}							
						}else{
							sendMessageToPlayer(pid, 255, 0, 0, "ACP) Niepoprawny typ! Dostêpne typy: k/p/g","L");
						}
					}else{
						sendMessageToPlayer(pid, 255, 0, 0, "ACP) Nie mo¿esz ukaraæ sam siebie","L");
					}
				}else{
					sendMessageToPlayer(pid,255,0,0,"ACP) Ten gracz nie jest po³¹czony z serwerem","I");
				}						
			}else{
				if(state == "BAN") sendMessageToPlayer(pid, 255, 0, 0, "ACP) /ban <idgracza> <czas> <typ(k/p/g)> <jednostka czasowa(g/m/s/d/mi/l)> <powód>");
				if(state == "MUTE") sendMessageToPlayer(pid, 255, 0, 0, "ACP) /mute <idgracza> <czas> <typ(g)> <jednostka czasowa(g/m/s/d/mi/l)> <powód>");
			}
		}
	}
}

function savePosition(pid,params,data){
	if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator"){
		local ct = "";
		if(!data){
			local args = sscanf("d", params);
			if(args){
				local id = args[0];
				local pos = getPlayerPosition(pid)
				
				ct = Console.Write({script = "Area manager", info = true, location = "Logs/checkpoint.txt", save = true,
					text = "Add("+id+","+pos.x+","+pos.z+")"
				});			
			}else{
				return;
			}
		}else{
			local args = sscanf("dssddd", params);
			if(args){
				local id = args[0];
				local name = args[1];
				local pvpen = args[2];
				(pvpen == "false") ? pvpen = false : pvpen = true;
				local color = "["+args[3]+","+args[4]+","+args[5]+"]";
				local pos = getPlayerPosition(pid)
				local cs = split(name, "_");
				local newname = "";
				foreach(id, data in cs){
					newname += data+" ";
				}
				newname = strip(newname);
				
				ct = Console.Write({script = "Area manager", info = true, location = "Logs/checkpoint.txt", save = true,
					text = "Add("+id+","+pos.x+","+pos.z+",{\n name = {\n 	pl = \""+newname+"\",\n 	eng = \""+newname+"\",\n },\n 	pvp = "+pvpen+",\n 	color = "+color+",\n})",
				});			
			}else{
				sendMessageToPlayer(pid, 255, 0, 0, "Area adder: /dp <idterenu> <nazwa terenu> <pvp true/false>  <255> <255> <255>");
				return;
			}
		}
		sendMessageToPlayer(pid,0,255,0,"Dodano:"+ct);
	}
}

function Cmd_SetMds(pid,params){
	if(Player[pid].LogedIn){
		if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator"){
			local args = sscanf("ss", params);
			if(args){
				local mode = args[0];
				local id = args[1];
				if(mode == "start"){
					applyPlayerOverlay(pid, Mds.id(id))
					sendMessageToPlayer(pid,0,255,0,"Mds start: "+id);
				}
				if(mode == "stop"){
					removePlayerOverlay(pid, Mds.id(id))
					sendMessageToPlayer(pid,255,0,0,"Mds stop "+id);
				}
			}else{
				sendMessageToPlayer(pid, 255, 0, 0, "ACP) /mds <start/stop> <nazwa mds z .mds>");
			}
		}
	}
}


local restartcount = 121;
local restarttimer = null;

function Cmd_Restart(pid, params){
	if(Player[pid].LogedIn){
		if(Player[pid].Rank == "H@"){
			if(restarttimer == null){
				restarttimer = setTimer(function(){
					
					restartcount = restartcount - 1;
					
					if(params == "now")
						restartcount = 1;
					
					sendMessageToAll(255,0,0,"The server will restart in: " + restartcount);
					if(restartcount <= 1){
						print(">>>>> Restart time now!");
						restartcount = 121
						
						// Server restart
						exit(1)
						
						
					}

				}, 1000, 120);		
			}
		}
	}
}


function Cmd_RefreshCreatures(pid){
	if( Player[pid].Rank == "H@"){
		Creatures.clearAndUpdate();
		sendMessageToPlayer(pid,255,255,0,"Refresh wszystkich stworzeñ...");
	}
}

function Cmd_RemoveBw(pid){
	if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
		setPlayerWounded(pid,false);
	}
}

local timeinterval = time();

function Cmd_Time(pid, params){
	if(Player[pid].LogedIn){
		if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" || time() >= timeinterval){
			local args = sscanf("dd", params);
			if(args){
				setTime(args[0],args[1]);
				sendMessageToAll(255,0,0,"Ustawiono czas serwerowy na: "+args[0]+":"+args[1]);
				timeinterval = time() + 600;
			}else{
				sendMessageToPlayer(pid, 255, 0, 0, "ACP) /time GODZINA MINUTA","I");
			}
		}else{
			if(time() < timeinterval)
				sendMessageToPlayer(pid, 255, 0, 0, "ACP) T¹ komende mo¿na u¿yæ raz na 10 minut, administracja mo¿e bez limitu :)","I");
		}
	}
}

function Cmd_Kill(pid){
	if(Player[pid].LogedIn){
		if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator"){
			setPlayerHealth(pid,1);
			sendMessageToPlayer(pid,255,255,0,"Pope³ni³eœ samobójstwo.");
		}
	}
}

function Cmd_SetHerb(pid,params){
	if(Player[pid].LogedIn){
		if(Player[pid].Rank == "H@"){
			local args = sscanf("s", params);
			if(args){
				local herb = args[0];
				playerController.setHerb(pid,herb)
				sendMessageToPlayer(pid,255,255,0,"Zmieni³eœ herb nad g³ow¹ na: "+herb);
			}else{
				sendMessageToPlayer(pid, 255, 0, 0, "ACP) /setherb <TEXTURA>");
			}
		}
	}
}

function Cmd_TpWorld(pid,params){
	if(Player[pid].LogedIn){
		if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
			local args = sscanf("s", params);
			if(args){
				local world = args[0];
				WorldManager.changePlayerWorld(pid,world);
				sendMessageToPlayer(pid,255,255,0,"Teleportacja do: "+world);
			}else{
				sendMessageToPlayer(pid, 255, 0, 0, "ACP) /changeworld <nazwa œwiata>");
			}
		}
	}
}

function Cmd_AddStatistics(pid,params){
	if(Player[pid].LogedIn){
		if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
			local args = sscanf("dd", params);
			if(args){
				local id = args[0];
				local amount = args[1];
				if(id in statIdTable){
					Statistics.setStatistic(pid,id,amount,false)
					sendMessageToPlayer(pid,255,255,0,"Dodano statystyke: "+id+" wartoœæ: "+amount);
				}else{
					sendMessageToPlayer(pid, 255, 0, 0, "Takie id statystyki nie istnieje");
				}
			}else{
				sendMessageToPlayer(pid, 255, 0, 0, "ACP) /givestat <idstatystyki> <wartoœæ>");
				sendMessageToPlayer(pid, 255, 155, 0, "Statystyki: 1 = level , 2 = zdrowie, 3 = mana, 4 = si³a, 5 = zrêcznoœæ, 6 = inteligencja, 7 = witalnoœæ");
				sendMessageToPlayer(pid, 255, 155, 0, "Statystyki: 8 = m¹droœæ , 9 = 1h, 10 = 2h, 11 = ³uki i kusze, 12 = reg zdrowia, 13 = reg many, 14 = percepcja");
				sendMessageToPlayer(pid, 255, 155, 0, "Statystyki: 17 = punkty nauki, 18 = kondycja, 19 = karma");
			}
		}
	}
}

function Cmd_GiveItems(pid, params){
	if(Player[pid].LogedIn){
		if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
			local args = sscanf("sd", params);
			if(args){
				local amount = args[1];
				local instance = args[0].toupper();
				if(instance in ItemData){
					if(Daedalus.index(instance) == -1){
						sendMessageToPlayer(pid,255,255,0,"Item nie istnieje: "+instance);
					}else{
						local param = {}
						if(Inventory.checkStackItem(instance) == false){
							param.owner <- "3,"+getPlayerName(pid);
						}
					
						Inventory.addItem(pid,{Instance = Daedalus.index(instance),Amount = amount, Parameters = param},Player[pid].Uid_character);
						sendMessageToPlayer(pid,255,255,0,"Dodano przedmiot: "+instance+" iloœæ: "+amount);
					}
				}else{
					sendMessageToPlayer(pid,255,255,0,"Item nie istnieje: "+instance);
				}
			}else{
				sendMessageToPlayer(pid, 255, 0, 0, "ACP) /giveitem <instancja> <iloœæ>");
			}
		}
	}
}

function Cmd_ClearEq(pid){
	if(Player[pid].LogedIn){
		if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
			local items = MySQL.GetAll("SELECT * FROM items_"+Player[pid].Uid_character+" ORDER BY id ASC");
			if(items){
				foreach(i, val in items){
					Inventory.removePlayerItem(pid,items[i]["id"].tointeger(),items[i]["amount"].tointeger())
				}
			}

			sendMessageToPlayer(pid,0,250,0,"ACP) Wyczyszczono ekwipunek.");
		}
	}
}

function Cmd_AddTeleportArea(pid,params){
	if(Player[pid].LogedIn){
		if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
			local args = sscanf("s", params);
			if(args){
				local id = args[0];
				local result = MySQL.Get("SELECT * FROM teleportlist WHERE name = '"+ id +"'");
				if(!result){
					local pos = getPlayerPosition(pid)
					MySQL.Set("INSERT INTO teleportlist (name,position,world) VALUES ('"+id+"','"+pos.x+","+pos.y+","+pos.z+","+getPlayerAngle(pid)+"', '"+getPlayerWorld(pid)+"')");
					sendMessageToPlayer(pid,255,0,0,"Doda³eœ teleport o nazwie: " + id);					
				}else{
					sendMessageToPlayer(pid, 255, 0, 0, "ACP) Teleport o takiej nazwie ju¿ istnieje");
				}
			}else{
				sendMessageToPlayer(pid, 255, 0, 0, "ACP) /addarea <nazwa>");
			}
		}
	}
}

function Cmd_TeleportArea(pid, params){
	if(Player[pid].LogedIn){
		if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
			local args = sscanf("s", params);
			if(args){
				local id = args[0];
				local result = MySQL.Get("SELECT * FROM teleportlist WHERE name  = '"+ id +"'");
				if(result){
					local pos = split(result["position"], ",");
					
					if(result["world"] != getPlayerWorld(pid))
						WorldManager.changePlayerWorld(pid,result["world"]);
					
					setPlayerPosition(pid,pos[0].tointeger(),pos[1].tointeger(),pos[2].tointeger());
					
					setPlayerAngle(pid,(3 in pos) ? pos[3].tointeger() : 0);
					
					setPlayerVirtualWorld(pid,0)
					
					sendMessageToPlayer(pid,255,0,0,"Teleportowa³eœ siê do: " + id);
				}else{
					local stringSplit = [];
					local stringCount = 0;
					local result = MySQL.GetAll("SELECT * FROM teleportlist");
					foreach(i, val in result){
						if(!(stringCount in stringSplit))
							stringSplit.append("");
					
						stringSplit[stringCount] = stringSplit[stringCount] + " "+result[i]["name"]+",";
						
						if(stringSplit[stringCount].len() > 250)
							stringCount++;
					}
					sendMessageToPlayer(pid, 255, 0, 0, "ACP) Nie znaleziono takiej nazwy.");
					sendMessageToPlayer(pid, 255, 155, 0,"Dostêpne teleporty:");
					foreach(id,data in stringSplit)
						sendMessageToPlayer(pid, 255, 255, 255,data);
				}
			}else{
				sendMessageToPlayer(pid, 255, 0, 0, "ACP) /tparea <nazwa>");
			}
		}
	}
}

function Cmd_TeleportAll(pid, params){
	if(Player[pid].LogedIn){
		if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
		local args = sscanf("d", params);
			if(args){
				local id = args[0];
				if(id in Player && Player[id].LogedIn){
					sendMessageToAll(255,0,0,"Wymuszona teleportacja do: " + getPlayerName(id));
					local pos_g = getPlayerPosition(id);
					for(local i = 0; i <= getMaxSlots(); ++i){
						if(i in Player && Player[i].LogedIn){
							if(getPlayerWorld(id) == getPlayerWorld(i)){
								setPlayerPosition(i, pos_g.x, pos_g.y, pos_g.z);
							}else{
								WorldManager.changePlayerWorld(i, getPlayerWorld(id));
								setPlayerPosition(i, pos_g.x, pos_g.y, pos_g.z);
							}
							
							if(getPlayerVirtualWorld(id) != getPlayerVirtualWorld(i))
								setPlayerVirtualWorld(i,getPlayerVirtualWorld(id))
						}
					}
				}
			}else{
			sendMessageToPlayer(pid, 255, 0, 0, "ACP) /tpall <idgracza>");
			}
		}
	}
}

function Cmd_Open(pid,params){
	if(Player[pid].LogedIn && Player[pid].Rank == "H@"){
		local args = sscanf("s", params)
		if(args){		
			local args = args[0];
			if(args in allowedfiles){
				local checkUse = Editor.checkSomebodyUseEditorWithThisPath(args);
				if(checkUse == false){
					sendMessageToPlayer(pid, 255, 255, 0, "Rozpoczynam otwieranie pliku...")
					Editor.sendLineToSerwer(pid,allowedfiles[args]+""+args);
						if(Player[pid].EditorPath != null){
							local packet = Packet(PacketId.OPENEDITOR)
							packet.writeString(Player[pid].EditorPath)
							packet.send(pid,RELIABLE);
						}else{
							sendMessageToPlayer(pid, 255, 0, 0, "Wyst¹pi³ problem z otwarciem pliku...")
						}
				}else{
					sendMessageToPlayer(pid, 255, 0, 0, "Plik jest aktualnie modyfikowany przez: "+getPlayerName(checkUse))
				}
			}else{
				sendMessageToPlayer(pid, 255, 0, 0, "Ten plik nie jest dostêpny do edycji!")
			}
		}else{
			sendMessageToPlayer(pid, 255, 0, 0, "Wpisz : /open <nazwapliku>")
		}
	}
}

function Cmd_Teleport(pid, params){
	if(Player[pid].LogedIn){
		if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
		local args = sscanf("d", params);
			if(args){
				local id = args[0];
				if(id in Player && Player[id].LogedIn){
					sendMessageToPlayer(pid,255,0,0,"Teleportowa³eœ siê do: " + getPlayerName(id));
					local pos_g = getPlayerPosition(id);
					if(getPlayerWorld(pid) == getPlayerWorld(id)){
						setPlayerPosition(pid, pos_g.x, pos_g.y, pos_g.z);
					}else{
						WorldManager.changePlayerWorld(pid, getPlayerWorld(id));
						setPlayerPosition(pid, pos_g.x, pos_g.y, pos_g.z);
					}
				
					if(getPlayerVirtualWorld(pid) != getPlayerVirtualWorld(id))
						setPlayerVirtualWorld(id,getPlayerVirtualWorld(pid))				
				}
			}else{
			sendMessageToPlayer(pid, 255, 0, 0, "ACP) /tp <idgracza>");
			}
		}
	}
}

function Cmd_TeleportTo(pid, params){
	if(Player[pid].LogedIn){
		if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
		local args = sscanf("d", params);
			if(args){
				local id = args[0];
				if(id in Player && Player[id].LogedIn){
					sendMessageToPlayer(id,255,0,0,"Teleportowa³eœ siê do: " + getPlayerName(id));
					sendMessageToPlayer(pid,255,0,0,"Teleportowa³eœ gracza: " + getPlayerName(id));
					local pos_g = getPlayerPosition(pid);
					if(getPlayerWorld(pid) == getPlayerWorld(id)){
						setPlayerPosition(id, pos_g.x, pos_g.y, pos_g.z);
					}else{
						WorldManager.changePlayerWorld(id, getPlayerWorld(pid));
						setPlayerPosition(id, pos_g.x, pos_g.y, pos_g.z);
					}
					
					if(getPlayerVirtualWorld(id) != getPlayerVirtualWorld(pid))
						setPlayerVirtualWorld(pid,getPlayerVirtualWorld(id))						
				}
			}
			else
			sendMessageToPlayer(pid, 255, 0, 0, "ACP) /tpto <idgracza>");
		}
	}
}
