/*

	Developed by: Retrok

*/

class AI_Fiting{
	constructor(){}
	
	function Match(npcid){
		local head = Head.getHead("P_"+npcid);
		if(head != null){
			local colors = head.rows["row1_0"].color;
			
			if(npcid in PlayerSpawnList){
				local child_params = AI.Data.Get(AI.GetIndex(npcid));
				if(child_params != null){
					local _color = Config.Fit_1
					if("level" in child_params){
						local interact = AI.Interact.Get(AI.GetUid(npcid), AI.GetIndex(npcid));
						if(interact != null){
						
							_color = Config.Fit_2
							
						}else{
							local calc = Player.Statistics[1] - child_params.level;
								
							if(calc >= 10)
								_color = Config.Fit_5
								
							if(calc >= 5 && calc <= 9)
								_color = Config.Fit_6
							
							if(calc <= -10)
								_color = Config.Fit_3
								
							if(calc >= -5 && calc <= -9)
								_color = Config.Fit_4								
										
						}
					
					}
					if(colors[0] != _color[0] || colors[1] != _color[1] || colors[2] != _color[2]){
						Head.setColor(npcid,_color)
					}
				}
			}
		}
	}
}

AI.Fiting <- AI_Fiting();