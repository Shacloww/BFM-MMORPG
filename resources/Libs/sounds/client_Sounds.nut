local fadeList = {};
local list = {};
class Sounds
{
    static function Add(name,value, loop = false, speed = 1000){
        if(!(name in list)){
            list[name] <- {
				wav = Sound(value), 
				faded = null, file = value, 
				volume = 1.0, fadedSpeed = speed, 
				fadedState = null
			};
			list[name].wav.volume = list[name].volume;
			if(loop){
				list[name].wav.looping = loop;
			}
		}
    }

    static function Get(name){
        if(name in list)
            return list[name];

        return false;
    }

    static function Play(name){
        if(name in list){
			if(LocalStorage.getItem("option_AudioEffects") == null || LocalStorage.getItem("option_AudioEffects") == true){
				list[name].wav.stop();
				list[name].wav.play();
				list[name].wav.volume = list[name].volume
			}
        }
    }
	
	static function fadeIn(name,speed = null){
		if(name in list){
			if(name in fadeList)
				delete fadeList[name]
		
			if(speed != null)
				list[name].fadedSpeed = speed;
			list[name].wav.volume = 0.1;
			list[name].fadedState = "IN";
			list[name].faded = getTickCount();
			fadeList[name] <- speed;
		}
	}
	
	static function fadeOut(name,speed = null){
		if(name in list){
			if(name in fadeList)
				delete fadeList[name]		
		
			if(speed != null)
				list[name].fadedSpeed = speed;
			list[name].wav.volume = list[name].volume;
			list[name].fadedState = "OUT";
			list[name].faded = getTickCount();
			fadeList[name] <- speed;			
		}
	}	
	
	static function Volume(name,volume){
        if(name in list){
            list[name].wav.volume = volume;
            list[name].volume = volume;
		}
	}

    static function  Stop(name) {
        if(name in list)
            list[name].wav.stop();
    }
	
    static function  Playing(name) {
        if(name in list)
            return list[name].wav.isPlaying();
			
		return false;
    }	
	
	function onRender(){
		foreach(id, data in fadeList){
			if(getTickCount() >= list[id].faded){
				list[id].faded = getTickCount() + data;
				
				if(list[id].fadedState == "IN"){
					list[id].wav.volume = list[id].wav.volume + 0.1;
					
					if(!(list[id].wav.isPlaying())){
						list[id].wav.stop();
						list[id].wav.play();
					}
				
					if(list[id].wav.volume >= list[id].volume){
						list[id].wav.volume = list[id].volume;
						delete fadeList[id];
					}
				}
				if(list[id].fadedState == "OUT"){
						list[id].wav.volume = list[id].wav.volume - 0.1;
						//print("OUT "+list[id].wav.volume);
					if(list[id].wav.volume < 0.1){
						list[id].wav.stop();
						delete fadeList[id];
					}
				}
			}
		}
	}
}

addEventHandler("onRender", Sounds.onRender.bindenv(this));