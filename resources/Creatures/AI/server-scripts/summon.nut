/*

	Developed by Retrok
	
*/
local SUMMON_LIMIT = 30;

class AI_Summon {
	constructor(){}
	
	function Start(pid,index,position,angle,world){
		if(!(pid in AI.Summoned))
			AI.Summoned[pid] <- {}
			
		if(AI.Summoned[pid].len() > SUMMON_LIMIT)
			return;
			
		local child_params = AI.Data.Get(index)
		if(child_params == null)
			return;
		
		local id = AI.Npc.Create({
			Index = index,
			DatabaseUid = "random", 
			Health = ("health" in child_params) ? child_params.health : 10,
			Mana = ("mana" in child_params) ? child_params.mana : 0,
			RespawnTime = null,
			RecoveryHealth = null,
			Position = {x = position.x, y = position.y, z = position.z, angle = angle},
			World = world,
		});	

		if(id in AI.List){
			AI.Summoned[pid][id] <- {oid = pid, sid = id, respawntime = time()}
			Console.debug("Player id: "+pid+" summoned npc with index: "+index)
		}
	}
	
	function Stop(pid){
		if(pid in AI.Summoned){
			foreach(npcid, ais in AI.Summoned[pid])
				AI.Npc.Destroy(npcid)
		
			delete AI.Summoned[pid];
		}
	}
	
	function onPlayerDead(pid,kid){
		if(pid in AI.Summoned){
			this.Stop(pid);
		}
	}
	
	function onPlayerDisconnect(pid, reason){
		if(pid in AI.Summoned){
			this.Stop(pid);
		}	
	}
	
	function onPlayerCommand(pid, cmd, params){
		switch (cmd){
			case "sum":
				this.Start(pid,"GOBBO_PIRAT_01",getPlayerPosition(pid),getPlayerAngle(pid),getPlayerWorld(pid))
			break		
		}	
	}	
}

AI.Summon = AI_Summon();
addEventHandler("onPlayerDead", AI.Summon.onPlayerDead.bindenv(AI.Summon));
addEventHandler("onPlayerDisconnect", AI.Summon.onPlayerDisconnect.bindenv(AI.Summon));
addEventHandler("onPlayerCommand", AI.Summon.onPlayerCommand.bindenv(AI.Summon));