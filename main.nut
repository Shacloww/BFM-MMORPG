Timer <- null;

addEventHandler("onInit", function(){
	local min = 0;
	local max = 100;
	local roll = sqrt(rand()) % max
	
	if(20 > (format("%.2f", roll)).tofloat())
		print("test")

});

function Test(){
	local min = 0;
	local max = 100;
	local roll = sqrt(rand()) % max
	
	print(">> "+format("%.2f", roll)+" ");
}

addEventHandler("onPlayerJoin", function(pid){
	setPlayerHealth(pid, 1000)
	setPlayerMaxHealth(pid, 1000)
	setPlayerStrength(pid, 200)
	setPlayerDexterity(pid, 200)
	
	// Weapon skill percent
	setPlayerSkillWeapon(pid, WEAPON_1H, 100)
	setPlayerSkillWeapon(pid, WEAPON_2H, 100)
	setPlayerSkillWeapon(pid, WEAPON_BOW, 100)
	setPlayerSkillWeapon(pid, WEAPON_CBOW, 100)
	setPlayerMagicLevel(pid,6);
	// Items
	giveItem(pid, "ITFO_BEER", 1000)
    giveItem(pid, "ITFO_WINE", 1000)
    giveItem(pid, "ITFO_BOOZE", 1000)
    giveItem(pid, "ITFO_ADDON_RUM", 1000)
    giveItem(pid, "ITFO_ADDON_GROG", 1000)
    giveItem(pid, "ITMI_JOINT", 1000)
	giveItem(pid, "ITRW_ARROW", 1000)
	giveItem(pid, "ITRU_INSTANTFIREBALL", 1000)
	giveItem(pid, "ITPO_HEALTH_ADDON_04", 1000)
	giveItem(pid, "ITMW_1H_SPECIAL_04", 20)
	
	applyPlayerOverlay(pid,Mds.id("HumanS_Arrogance.mds"))
});
