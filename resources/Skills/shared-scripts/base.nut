/*

	Developed by Retrok

*/
Skills <- {
	List = {},
	Types = {},
	Merge = {},
}

Skills.Add <- function(data){
	if(!("instance" in data))
		return;

	if(!("id" in data))
		data.id <- Skills.List.len();
		
	Skills.List[data.instance] <- data;
	
	local removeLevel = (data.instance).slice(0, (data.instance).len()- 3);
	if(!(removeLevel in Skills.Merge))
		Skills.Merge[removeLevel] <- {}
		
		
	local lev = (data.instance).slice((data.instance).len()- 2, (data.instance).len())
	Skills.Merge[removeLevel][lev.tointeger()] <- data.instance
	
	Skills.Register(data.instance,data.id)
}

Skills.Get <- function(instance){
	if(instance in Skills.List)
		return Skills.List[instance]
		
	return null;
}

Skills.Register <- function(name,id){
	if(!(name in Skills.Types) && !(id in Skills.Types)){
		Skills.Types[name] <- id;
		Skills.Types[id] <- name;
	}
}

Skills.Type <- {}

Skills.Type.Id <- function(value){
	if(typeof(value) != "string")
		return;

	if(value in Skills.Types)
		return Skills.Types[value];
		
	return;
}

Skills.Type.Name <- function(value){
	if(typeof(value) != "integer")
		return;

	if(value in Skills.Types)
		return Skills.Types[value];
		
	return;
}