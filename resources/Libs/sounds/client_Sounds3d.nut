/*

	Distance 3d sounds controller

*/
local soundEvent = {};

class _Sound {

	static list = {};

	static function Add(type,data = {}){
		if(type != "3D" && type != "2D")
			return;
			
		if(data.len() == 0)
			return;
			

		local index = ("index" in data) ? data.index : null;
		local filename = ("filename" in data) ? data.filename : "";
		
		local volume = ("volume" in data) ? data.volume : 1;
		local loop = ("loop" in data) ? data.loop : false;
		local radius = ("radius" in data) ? data.radius : -1;
		local fadespeed = ("fadespeed" in data) ? data.fadespeed : -1;
		
		if(filename == "" || index == null) return;
		
		
		local makesound = (type == "3D") ? Sound3d(filename) : Sound(filename);
		
		list[type+"_"+index] <- {
			timeStart = null,
			type = type,
			object = makesound, 
			index = index,
			filename = filename,
			volume = volume,
			loop = loop,
			radius = radius,
			fade = {
				phase = null,
				speed = fadespeed,
				state = null,
			},
			eventList = {},
		};	
	}
	
	static function Play(type,index){
		local _index = type+"_"+index;
		if(_index in list)
			list[_index].timeStart = getTickCount();
			
		
	}
	
	static function AddEvent(type,index,dataEvent){
		local _index = type+"_"+index;
		if(!(_index in list))
			return;
			
		local timems = ("miliseconds" in dataEvent) ? dataEvent.miliseconds : null;
		
		if(timems == null)
			return;
		
		if(!(timems in list[_index].eventList))
			list[_index].eventList[timems] <- [];
			
		list[_index].eventList[timems].append({

		});
	}
	
	function onRender(){
	
	}

} 
addEventHandler("onRender", _Sound.onRender.bindenv(_Sound));
