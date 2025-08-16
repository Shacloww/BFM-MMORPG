/*

	Developed by: Retrok

*/
local AI_MoveList = {};
local TIMER_TEST_AI = null;
class AI_Walk {
	constructor(){}
	
	function onInit(){
		//TIMER_TEST_AI = setTimer(AI.Walk.Controller, 50, 0);
			
	}
	
	function onPlayerCommand(pid, cmd, params){
		switch (cmd){
			//Admin command
			case "zapierdalajczarnuchu": {
				if(playerController.isPlayerConnected(pid)){
					if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
						local args = sscanf("d", params);
						if(args){
							local id = args[0];
							this.moveTo(id,"TEST_WAY1");
							sendMessageToPlayer(pid,255,155,155,"JAZDA KURWAA!!");
						}
					}
				}
			break;}
		}
	}
	
	function onMoveSequenceCompleted(npcid){
		sendMessageToAll(0,255,0,"Sekwencja zakoñczona!");
		playAni(npcid, "S_RUN");
	}
	 
	function Controller(){
		local waypaths = AI.Waypaths.GetAll()
	
		foreach(id, data in AI_MoveList){
			local currentWaypoint = waypaths[data.index].positions[data.currentWaypath]
			local distanceToWaypoint = AI.Walk.calculateDistanceToWaypoint(data.id,currentWaypoint)
			//print(distanceToWaypoint);
			if (distanceToWaypoint <= 100.0) {
				if (data.currentWaypath < waypaths[data.index].positions.len() - 1) {
				
					data.currentWaypath++
				
					local pos = getPlayerPosition(data.id);
					local firstwaypath = waypaths[data.index].positions[data.currentWaypath]
				
					local direction = floor(getVectorAngle(pos.x, pos.z, firstwaypath.x, firstwaypath.z));				
					setPlayerAngle(data.id,direction);
					
				}
				if (data.currentWaypath >= waypaths[data.index].positions.len() - 1) {
					delete AI_MoveList[data.id];
					data.currentWaypath = 0
					AI.Walk.onMoveSequenceCompleted(data.id);
					
				}
			}	
		}
		
	}

	function moveTo(npc,idwaypath){
		local waypath = AI.Waypaths.Get(idwaypath)
		if(waypath != null){
			if(!(npc in AI_MoveList)){
				AI_MoveList[npc] <- {
					index = waypath.index,
					currentWaypath = 0,
					id = npc,
				}
				local pos = getPlayerPosition(npc);
				local firstwaypath = waypath.positions[0]
				
				local direction = floor(getVectorAngle(pos.x, pos.z, firstwaypath.x, firstwaypath.z));
				
				setPlayerAngle(npc,direction);
				
				playAni(npc, "S_WALKL");
			}else{
				Console.debug("Cannot waypath changed while moving")
			}
		}else{
			Console.debug("Waypath with id: "+idwaypath+" does not exist");
		}
	}
	
	function calculateDistanceToWaypoint(npc,waypoint) {
		local pos = getPlayerPosition(npc);
		return getDistance3d(pos.x, pos.y, pos.z, waypoint.x, waypoint.y, waypoint.z)
	}	
}

AI.Walk = AI_Walk();
addEventHandler("onInit", AI.Walk.onInit.bindenv(AI.Walk));
addEventHandler("onPlayerCommand", AI.Walk.onPlayerCommand.bindenv(AI.Walk));