/*
 
  Developed by: Retrok

*/
local LoopTimer = null;
local LoopFunctions = {};

class Loop {
	function onInit(){
		this.Start(true);
	}
	
	function OnLoop(){
		foreach(id,data in LoopFunctions){
			LoopFunctions[id].countdelay++;
			if(data.countdelay >= data.delay){
				foreach(_id,_data in data.functionList){
					local func = _data.function_name+"("+_data.args+")";
					local compiledScript = compilestring(func);
					compiledScript();				
				}
				LoopFunctions[id].countdelay = 0;
			}
		}
	}
	
	function Add(data){
		if("delay" in data && "function_name" in data){
			local _args = "args" in data ? data.args : "";
			if(!(data.delay in LoopFunctions)){
				LoopFunctions[data.delay] <- {
					countdelay = 0, 
					delay = data.delay,
					functionList = [],
				}
			}
			LoopFunctions[data.delay].functionList.append({function_name = data.function_name, args = _args});
		}
	}
	
	function Start(toggle){
		if(toggle){
			if(LoopTimer == null)
				LoopTimer = setTimer(Loop.OnLoop, 500, 0);
		}else{
			if(LoopTimer != null){
				killTimer(LoopTimer);
				LoopTimer = null;
			}
		}
	}
}
addEventHandler("onInit", Loop.onInit.bindenv(Loop));
