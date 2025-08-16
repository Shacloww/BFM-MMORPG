/*

	Developed by Retrok

*/
function clearDaggerMds(pid){
   // removePlayerOverlay(pid, Mds.id("HUMANS_DUAL_ST1_XARDAS.MDS"));
	//removePlayerOverlay(pid, Mds.id("HUMANS_DUAL_ST2_XARDAS.MDS"));
   // removePlayerOverlay(pid, Mds.id("HUMANS_DUAL_ST3_XARDAS.MDS"));
}

addEventHandler("onEquip", function(item){
	local it = Item.Get(item.instance);
	if(it != null){	
		if("species" in it && it.species == "DAGGERS"){
			clearDaggerMds(heroId);
			if(Player.Statistics[10] >= 0 && Player.Statistics[10] <= 29){
				applyPlayerOverlay(heroId, Mds.id("HUMANS_DUAL_ST1_XARDAS.MDS"));
			}else if(Player.Statistics[10] >= 30 && Player.Statistics[10] <= 59){
				applyPlayerOverlay(heroId, Mds.id("HUMANS_DUAL_ST2_XARDAS.MDS"));
			}else if(Player.Statistics[10] >= 60){
				applyPlayerOverlay(heroId, Mds.id("HUMANS_DUAL_ST3_XARDAS.MDS"));
			}		
		}
	}
});