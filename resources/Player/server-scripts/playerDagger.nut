/*

	Developed by Retrok

*/

function clearDaggerMds(pid){
    removePlayerOverlay(pid, Mds.id("HUMANS_DUAL_ST1_XARDAS.MDS"));
	removePlayerOverlay(pid, Mds.id("HUMANS_DUAL_ST2_XARDAS.MDS"));
    removePlayerOverlay(pid, Mds.id("HUMANS_DUAL_ST3_XARDAS.MDS"));
}

addEventHandler("onPlayerChangeWeaponMode", function(pid, oldWM, newWM){
	if(playerController.isPlayerConnected(pid)){
		if(Player[pid].Meele != -1){
			local it = Item.Get(getItemInstanceFromIndex(Player[pid].Meele));
			if(it != null){	
				if("species" in it && it.species == "DAGGERS"){
					if(newWM == 3 || newWM == 4){
						clearDaggerMds(pid);
						if(Player[pid].Statistics[10] >= 0 && Player[pid].Statistics[10] <= 29){
							applyPlayerOverlay(pid, Mds.id("HUMANS_DUAL_ST1_XARDAS.MDS"));
						}else if(Player[pid].Statistics[10] >= 30 && Player[pid].Statistics[10] <= 59){
							applyPlayerOverlay(pid, Mds.id("HUMANS_DUAL_ST2_XARDAS.MDS"));
						}else if(Player[pid].Statistics[10] >= 60){
							applyPlayerOverlay(pid, Mds.id("HUMANS_DUAL_ST3_XARDAS.MDS"));
						}
					
					}
				}
			}
		}
	}
});