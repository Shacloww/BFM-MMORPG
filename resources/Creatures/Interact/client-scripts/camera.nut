/*

	Developed by Retrok 

*/

class CameraManager {

	function getCamForwardVec(pid, angle){   
		return Vector3(sin(deg2Rad * angle), 0, cos(deg2Rad * angle))
	}

	function startDialogCamera(toggle, focus = null){
		focus = heroId;
	
		if(toggle){
			local playerPosition = getPlayerPosition(heroId);
			local focusPosition = getPlayerPosition(focus)
			local vecForward = getCamForwardVec(heroId, Utils.angleCalc(getPlayerAngle(heroId)+90));
			vecForward *= 250;
			Camera.setPosition(playerPosition.x + vecForward.x, playerPosition.y+50, playerPosition.z + vecForward.z);	
			local angle = getVectorAngle(playerPosition.x + vecForward.x, playerPosition.z + vecForward.z, focusPosition.x, focusPosition.z);
		
			if(focus == heroId)
				angle = Utils.angleCalc(angle+40)		
			
			Camera.setRotation(0, angle, 0);
		}else{
			Camera.setTargetPlayer(heroId)
		}
	}
} 