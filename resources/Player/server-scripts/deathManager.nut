/*
 
  Developed by: Retrok
 
*/

class DeathManager {

	function Match(kid,pid){
		local value = -100;
		local level = Player[kid].Statistics[1]
		local calc = Player[pid].Statistics[1] - level;
							
		if(calc <= -15)
			value = -300;
			
		if(calc >= -5 && calc <= -14)
			value = - 150;
				
		return value;
	}

	function setPlayerWounded(pid,toggle){
		if(pid in Player){
			Player[pid].Wounded = toggle;
			
			callEvent(toggle ? "onPlayerWounded" : "onPlayerArises", pid);
			
			//if(getPlayerHealth(pid) < 1)
			//	Statistics.updateHealth(pid,20)

		}
	}
	
	function getPlayerWounded(pid){
		if(pid in Player)
			return Player[pid].Wounded;
			
		return false;
	}

	function keepAlive(pid, hp = null){
		if(hp == null)
			hp = getPlayerHealth(pid);
	
		if(hp <= 19){
			 if(getPlayerWounded(pid)){
				this.setPlayerWoundedHealth(pid);
			 }		
		}	
	}
	
	function setPlayerWoundedHealth(pid){
		Statistics.updateHealth(pid,20)
	}
	
	function checkSefty(pid,kid, npc = true){
		if(npc == true && pid >= getMaxSlots() && kid in Player){
			local pos = getPlayerPosition(pid);
			local area = AreaManager.CheckFromPosition(pos.x,null,pos.z);
			if(area != false){
				local data = AreaManager.getAreaData(area);
				if(data.pvp == false){
					return true
				}
			}			
		}
	
		if(pid in Player && kid in Player){
			local pos = getPlayerPosition(pid);
			local area = AreaManager.CheckFromPosition(pos.x,null,pos.z);
			if(area != false){
				local data = AreaManager.getAreaData(area);
				if(data.pvp == false){
					return true
				}
			}	
			
			if(Player[pid].Faction != -1 && Player[kid].Faction != -1 && (Player[pid].Faction == Player[kid].Faction || Factions[Player[kid].Faction].name in Factions[Player[pid].Faction].enemies))
				return false;
	
			if(#(Player[pid].Group != -1 && Player[kid].Group != -1 && Player[pid].Group == Player[kid].Group) ||
				(Player[pid].Faction != -1 && Player[kid].Faction != -1 && (Player[pid].Faction == Player[kid].Faction || Factions[Player[pid].Faction].name in Factions[Player[kid].Faction].allies)) ||
				(Player[pid].PvPMode == false && Player[kid].PvPMode == false)){

				return true
			}	
		}
		return false
	}	

	function onPlayerHit(pid,kid,data){
		if(this.checkSefty(pid,kid,false)){
			cancelEvent();
			return;
		}
		callEvent("onPlayerBite", pid,kid,data);
	}
	
	function onPlayerDead(pid, kid) {
		if(this.getPlayerWounded(pid)){
			cancelEvent();
		}
	}
	
	function onPacket(pid,packet){
		local packetId = packet.readId();
		switch(packetId){
			case PacketId.DEATHMANAGER_UPDATEWOUNDED:
				this.setPlayerWounded(pid,packet.readBool());
			break;	
			case PacketId.DEATHMANAGER_UPDATEHP:
				this.setPlayerWoundedHealth(pid);
			break;				
		}	
	}	
}

//addEventHandler("onPlayerDead", DeathManager.onPlayerDead.bindenv(DeathManager));
//addEventHandler("onPlayerChangeHealth", DeathManager.onPlayerChangeHealth.bindenv(DeathManager));
addEventHandler("onPlayerHit", DeathManager.onPlayerHit.bindenv(DeathManager));
addEventHandler("onPacket", DeathManager.onPacket.bindenv(DeathManager));
