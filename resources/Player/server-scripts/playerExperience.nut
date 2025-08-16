/*

	Recio :D

*/

class experienceController {

	function Load(pid){
		if(playerController.isPlayerConnected(pid)){
			local result = MySQL.Get("SELECT * FROM characters WHERE id = '"+ Player[pid].Uid_character +"'");
			if(result){
				local nextLvl = Level.Get(result["level"].tointeger()+1)
				if(nextLvl == -1){
					//sendMessageToPlayer(pid, 255, 0, 0, "Koniec leveli i co ¿eœ narobi³?");
					return;
				}
				
				Update(pid,result["experience"].tointeger(),nextLvl)
			}
		}
	}
	
	function Remove(pid,exp,percent = false){
		local result = MySQL.Get("SELECT * FROM characters WHERE id = '"+ Player[pid].Uid_character +"'");
		if(result){	
			local lev = result["level"].tointeger()+1;
			local nextLvl = Level.Get(lev)
			
			if(percent)
				exp = (exp * nextLvl / 100)

			exp = result["experience"].tointeger() - exp;
				
			if(nextLvl != -1){
				Update(pid,exp,nextLvl);
				MySQL.Set("UPDATE characters SET experience = '"+exp+"'  WHERE id = '"+Player[pid].Uid_character+"'");
				Console.debug("Remove player with id: "+pid+" exp: "+exp);
			}
		}
	}

	function Add(pid,_exp, idNpc = -1){
		local result = MySQL.Get("SELECT * FROM characters WHERE id = '"+ Player[pid].Uid_character +"'");
		if(result){
			local exp = result["experience"].tointeger() + _exp;
			local lev = result["level"].tointeger()+1;
			local nextLvl = Level.Get(lev)
			if(nextLvl != -1){
				local xp = exp
				if(exp >= nextLvl){
					if(nextLvl == -1){
						return;
					}
				
					xp = 0;
					
					Update(pid,xp,nextLvl+1);
					
					Statistics.setStatistic(pid,1,1,true)
					Statistics.setStatistic(pid,17,10,true)
					Statistics.setStatistic(pid,15,15,true)
					Statistics.setStatistic(pid,18,1,true)
					local packet = Packet(PacketId.LVLUP)
					packet.send(pid,RELIABLE);
				}else{
					Update(pid,xp,nextLvl);
				}
				MySQL.Set("UPDATE characters SET experience = '"+xp+"'  WHERE id = '"+Player[pid].Uid_character+"'");
				if(exp > nextLvl){
					exp = exp - nextLvl;
					if(exp > 0)
						experienceController.Add(pid,exp)
				}
			}
		}	
	}


	function Update(pid,min,max){
		local packet = Packet(PacketId.UPDATEEXPBAR);
		packet.writeInt32(min);
		packet.writeInt32(max);
		packet.send(pid,RELIABLE);
	}
}