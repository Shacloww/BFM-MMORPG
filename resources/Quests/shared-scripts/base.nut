/*

	Developed by: Retrok

*/
local questData = {};


class Quest{
	constructor(data){
		local index = ("index" in data) ? data.index : null;
		local source = ("source" in data) ? data.source : null;
		local name = ("name" in data) ? data.name : null;
		local description = ("description" in data) ? data.description : null;
		local type = ("type" in data) ? data.type : null;
		if(index == null || source == null || name == null || description == null || type == null)
			return;
			
		source = type+":"+source;
			
		if(!(source in questData))	
			questData[source] <- {};
			
		data.stepsCount <- ("step" in data) ? data.step.len(): 0;
			
		if(!(index in questData[source]))
			questData[source][index] <- data;
	}
	
	function addStep(index,source,content){
		local type = ("type" in content) ? content.type : null;
		if(type == null)
			return;
			
		source = type+":"+source;	
			
		if(index in questData[source]){
			questData[source][index].stepsCount++;
			if(!("step" in questData[source][index]))
				questData[source][index].step <- {};

			if(!(questData[source][index].stepsCount in questData[source][index].step))
				questData[source][index].step[questData[source][index].stepsCount] <- content
		}

	}
	
	function Get(type, source, index = null){
		if(typeof(source) != "string" || source.find(type+":") == null)
			source = type+":"+source;
		
		if(index == null){
			if(source in questData)
				return questData[source];
		}else{
			if(source in questData && index in questData[source])
				return questData[source][index];
		}
		return null;
	}
}