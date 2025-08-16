/*
	Developed by: Retrok
*/
local AITimer = null;
local CooldownRespawn = time();
local CooldownSave = time();


class AI_Main {
	constructor(){}

	function onInit(){
		//Loop.Add({delay = 0, function_name = "AI.Main.Tick", args = ""});		
	
		AITimer = setTimer(AI.Main.Tick, 250, 0);
	
		this.loadFromDatabase(); //Load creatures from database when starting server.	
	}
	
	function onExit(){
		AI.Npc.Save()
	}
	
	function Tick(){
		foreach(pid in AI.Attached){
			if(pid in AI.List)
				AI.Npc.Run(pid);	
		}	
	
		if(time() >= CooldownRespawn){
			AI.Npc.Respawn();
			CooldownRespawn = time() + 60;
		}	
		
		if(time() >= CooldownSave){
			AI.Npc.Save();
			CooldownSave = time() + 120;
		}
	}
	
	function onPlayerCommand(pid, cmd, params){
		switch (cmd){
			//Admin command
			case "npcid": case "creatureid": {
				if(playerController.isPlayerConnected(pid)){
					if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
						local args = sscanf("d", params);
						if(args){
							local id = args[0];
							if(id in AI.List){
								sendMessageToPlayer(pid, 252, 186, 3, "AI.Npc: "+id+" - uid npc: "+AI.List[id].Uid);
							}else{
								sendMessageToPlayer(pid, 255, 0, 0, "AI.Npc: podane id npc nie istnieje w systemie!");
							}
						}else{
							sendMessageToPlayer(pid, 255, 0, 0, "AI.Npc: wpisz /creatureid IDNPC");
						}
					}
				}
			break;}
		
			case "unsync": {
				if(playerController.isPlayerConnected(pid)){
					if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
						local args = sscanf("s", params);
						if(args){
							local id = args[0];
							local pos = getPlayerPosition(pid);
							AI.Npc.CreateUnsynchronized(pid,id,pos.x,pos.y,pos.z,getPlayerAngle(pid),getPlayerWorld(pid))
							sendMessageToPlayer(pid, 252, 186, 3, "Dodano niesynchronicznego npc: "+id);
						}else{
							sendMessageToPlayer(pid, 255, 0, 0, "AI.Npc: wpisz /unsync index");
						}
					}
				}
			break;}			
			
			case "setfocus": {
				if(playerController.isPlayerConnected(pid)){
					if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
						local args = sscanf("s", params);
						if(args){
							local id = args[0];
							AI.Behaviour.SetFocus(id,pid,true)
							sendMessageToPlayer(pid, 252, 186, 3, "Setfocus npc: "+id+" pid: "+pid);
						}else{
							sendMessageToPlayer(pid, 255, 0, 0, "AI.Npc: wpisz /setfocus index");
						}
					}
				}
			break;}					
			//Admin command
			case "npcstr": {
				if(playerController.isPlayerConnected(pid)){
					if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
						local args = sscanf("d", params);
						if(args){
							local id = args[0];
							if(id in AI.List){
								sendMessageToPlayer(pid, 252, 186, 3, "AI.Npc: "+id+" - npc strength: "+getPlayerStrength(id));
							}else{
								sendMessageToPlayer(pid, 255, 0, 0, "AI.Npc: podane id npc nie istnieje w systemie!");
							}
						}else{
							sendMessageToPlayer(pid, 255, 0, 0, "AI.Npc: wpisz /creatureid IDNPC");
						}
					}
				}
			break;}			

			case "removenpc": case "remove": {
				if(playerController.isPlayerConnected(pid)){
					if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
						local args = sscanf("d", params);
						if(args){
							local id = args[0];
							local result = MySQL.Get("SELECT * FROM creatures WHERE id = '"+id+"'");
							if(result){
								if(result["id"].tointeger() in AI.UidList){
									MySQL.Set("DELETE FROM creatures WHERE id = '"+result["id"]+"'")
									AI.Npc.Destroy(AI.UidList[result["id"].tointeger()])
									sendMessageToPlayer(pid, 100, 255, 0, "AI.Npc: usuniêto npc z uid: "+result["id"]);
								}else{
									sendMessageToPlayer(pid, 255, 0, 0, "AI.Npc: podane id nie istnieje w AI.UidList");
								}
							}else{
								sendMessageToPlayer(pid, 255, 0, 0, "AI.Npc: podane id npc nie istnieje w baziedanych");
							}
						}else{
							sendMessageToPlayer(pid, 255, 0, 0, "AI.Npc: wpisz /removenpc IDNPC");
						}
					}
				}
			break;}
			
			case "removenpcall": {
				if(playerController.isPlayerConnected(pid)){
					if( Player[pid].Rank == "H@"){
						local args = sscanf("s", params);
						if(args){
							local id = args[0];
							local res = MySQL.GetAll("SELECT * FROM creatures WHERE name = '"+id+"'");
							if(res){
								foreach(id,result in res){
									if(result["id"].tointeger() in AI.UidList){
										MySQL.Set("DELETE FROM creatures WHERE id = '"+result["id"]+"'")
										AI.Npc.Destroy(AI.UidList[result["id"].tointeger()])
									}
								}
								sendMessageToPlayer(pid, 100, 255, 0, "AI.Npc: usuniêto wszystkie npc: "+id);
							}else{
								sendMessageToPlayer(pid, 255, 0, 0, "AI.Npc: podane id npc nie istnieje w baziedanych");
							}
						}else{
							sendMessageToPlayer(pid, 255, 0, 0, "AI.Npc: wpisz /removenpcall INDEX_NPC");
						}
					}
				}
			break;}			
			
			case "updatenpchp": {
				if(playerController.isPlayerConnected(pid)){
					if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
						local result = MySQL.GetAll("SELECT * FROM creatures");
						if(result){
							foreach(records in result){	
								local child_params = AI.Data.Get(records["name"]);
								if(child_params != null){
									MySQL.Set("UPDATE creatures SET health = '"+child_params.health+"' WHERE id = '"+records["id"]+"'");
								}
								
							}
							sendMessageToPlayer(pid, 100, 255, 0, "AI.Npc: Refresh health all NPCS");
						}
					}
				}
			break;}
		}	
	}
	
	function loadFromDatabase(){
		local result = MySQL.GetAll("SELECT * FROM creatures");
		if(result){
			foreach(records in result){
				local position = split(records["position"], ",");
				local visual = (records["visual"] != "null") ? split(records["visual"], ",") : null;
				
				AI.Npc.Create({
					Index = records["name"],
					DatabaseUid = records["id"].tointeger(), 
					Health = records["health"].tointeger(),
					Mana = records["mana"].tointeger(),
					RespawnTime = (records["respawntime"] != "") ? records["respawntime"].tointeger() : null,
					RecoveryHealth = (records["recoveryhealth"] != "") ? records["recoveryhealth"].tointeger() : null,
					Position = {x = position[0].tofloat(), y = position[1].tofloat(), z = position[2].tofloat(), angle = position[3].tointeger()},
					World = records["world"],
					Visual = (visual != null) ? {bodyModel = visual[0], bodyTxt = visual[1].tointeger(), headModel = visual[2], headTxt = visual[3].tointeger()} : null,	
					Reload = false,
				});
			}
		}
	}
}

AI.Main = AI_Main();

addEventHandler("onInit", AI.Main.onInit.bindenv(AI.Main));
addEventHandler("onExit", AI.Main.onExit.bindenv(AI.Main));
addEventHandler("onPlayerCommand", AI.Main.onPlayerCommand.bindenv(AI.Main));