
/*

	Developed by: Retrok

*/

class AI_Fiting{
	function Match(pid,npcid, reach15lvl = false){
		local child_params = AI.Data.Get(AI.GetIndex(npcid));
		local value = null;
		
		if(child_params){
			local level = ("level" in child_params) ? child_params.level : 1;
			local calc = Player[pid].Statistics[1] - level;
			if(reach15lvl){
				if(calc >= 15)
					return true
				
				if(calc <= -15)
					return true	

				return false
			}
								
			if(calc >= 10)
				value = Config.Fit_Reduction_3
				
			if(calc >= 5 && calc <= 9)
				value = Config.Fit_Reduction_4
			
			if(calc <= -10)
				value = Config.Fit_Reduction_5
				
			if(calc >= -5 && calc <= -9)
				value = Config.Fit_Reduction_6
		}
		return value;
	}
								
}