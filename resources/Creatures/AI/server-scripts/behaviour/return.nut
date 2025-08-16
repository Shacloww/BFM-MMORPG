/*

	Developed by Retrok
	
*/
local AI_ReturnList = {};


class AI_Return{
	constructor(){}
	
	function Position(npcid){
		if(npcid in AI.List){
			local Npc = AI.List[npcid]
			local spawnpoint = Npc.SpawnPoint;
		}
	}
	
	function Stop(npcid){
		if(npcid in AI_ReturnList){
			playAni(npcid, "S_RUN");
			delete AI_ReturnList[npcid];
			
			Console.debug("Npc: "+npcid+" finished returning to spawnpoint");
		}
	}
	
	function During(npcid){
		if(npcid in AI_ReturnList)
			return AI_ReturnList[npcid];
			
		return null;
	}
}

AI.Return = AI_Return();

/*
                local vectorAngle = getVectorAngle(position.x, position.z, tPosition.x, tPosition.z);
                if(abs(_angle - vectorAngle) > 2) setPlayerAngle(_localId, _angle = vectorAngle);
                
                if(_targetId == heroId)
                {
                        local vob = Vob(getPlayerPtr(_localId)), targetVob = Vob(getPlayerPtr(_targetId));
                    _obstacle = GameWorld.traceRayFirstHit(position, (targetVob.bbox3dWorld.center - vob.bbox3dWorld.center) * 0.95, TRACERAY_VOB_IGNORE_NO_CD_DYN) != null;
                }

                if(_attackMode)
			    {	                    
                    if(_forceParade() == false) _forceAttack(tick);
                }	
            }
            else
            {
                if(isStreaming() == false) return;

                if(_animation != null && _animation.find("WALKL") != null)
                {
                    local angle = getPlayerAngle(_localId), radians = angle / 180 * PI;

                    local vecTarget = Vec3(
                        position.x + sin(radians) * 350,
                        position.y + 50,
                        position.z + cos(radians) * 350
                    );
                    
                        local vob = Vob(getPlayerPtr(_localId));
                    _obstacle = GameWorld.traceRayFirstHit(position, (vecTarget - vob.bbox3dWorld.center) * 0.95, 0) != null;
                    
                    if(_obstacle) setPlayerAngle(_localId, angle + 10);
                }
            }
*/