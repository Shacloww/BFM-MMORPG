local animQueue = {};

class queue_Animation {
	function Add(timems,_target,_animation){
		local timems = getTickCount() + timems;
		
		if(!(timems in animQueue))
			animQueue[timems] <- [];
			
		animQueue[timems].append({target = _target, animation = _animation})	
	}
	
	function IsAnimPlaying(_target){
		local playing = false;
		foreach(id, aq in animQueue){
			foreach(_id, data in aq){
				if(data.target == _target)
					playing = true;
			}
		}
		return playing;
	}
	
	function onRender(){
		foreach(time, data in animQueue){
			if(time.tointeger() <= getTickCount()){
				foreach(id, obj in data){
					if(isPlayerCreated(obj.target)){
						Gesticulation.play(obj.target,9);
						if(obj.animation != "PLAYGESTICULATION"){
							playAni(obj.target,obj.animation);
						}				
					}
				}
				delete animQueue[time]
			}
		}
	}
}
addEventHandler("onRender", queue_Animation.onRender.bindenv(queue_Animation));

local playerGesticulation = {};
local tick = getTickCount();
class Gesticulation {
	function play(target,timems){
		local timems = time() + timems;
		if(!(target in playerGesticulation))
			playerGesticulation[target] <- timems;
	}
	
	function stop(target){
		if(target in playerGesticulation)
			delete playerGesticulation[target];
	}
	
	function onRender(){
		if(getTickCount() >= tick){
			if(playerGesticulation.len() != 0){
				foreach(target, timems in playerGesticulation){
					local target = target.tointeger();
					if(time() >= timems.tointeger()){
						Gesticulation.stop(target);
					}else{
						if(isPlayerCreated(target)){
							playGesticulation(target);
						}else{
							Gesticulation.stop(target);
						}
					}
				}
			}
			tick = getTickCount() + 500;
		}
	}
}
addEventHandler("onRender", Gesticulation.onRender.bindenv(Gesticulation));