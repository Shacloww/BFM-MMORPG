/*
	Dev by Retrok
*/

class PlacesTeleport {
	
	constructor(){}
	
	function onInit(){
		addPlacesToTeleport3d();
	}
	
	function onRefreshArea(){
		local pos = getPlayerPosition(heroId);
		local area = AreaManager.CheckFromPosition(pos.x,pos.y,pos.z,false,"3D");
		if(area != false){
			local data = AreaManager.getAreaData(area);
			teleportManager.startTeleport({
				teleportarea = ("teleport" in data && "teleportarea" in data.teleport) ? data.teleport.teleportarea : null,
				position = ("teleport" in data && "coordinates" in data.teleport) ? data.teleport.coordinates : {x = 0, y = 0, z = 0, angle = 0},
				world = ("teleport" in data && "world" in data.teleport) ? data.teleport.world : "V11X.ZEN",
				repeats = ("teleport" in data && "repeats" in data.teleport) ? data.teleport.repeats : 10,
				onenter = ("teleport" in data && "onenter" in data.teleport) ? data.teleport.onenter : "",
			});
		}
	}
}

placesTeleport <- PlacesTeleport();
addEventHandler("onInit", placesTeleport.onInit.bindenv(PlacesTeleport));
addEventHandler("onRefreshArea", placesTeleport.onRefreshArea.bindenv(PlacesTeleport));