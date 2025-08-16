local funcdata = {};
local register = {};

class GUIValidate{
	nowIsOpen = null;

	constructor(){}


	function setOpen(data)
		nowIsOpen = data;
		
	function getOpen(){
		return nowIsOpen;
	}
	
	function registerMenu(data,call){
		if(data in register){
			return;
		}
		
		register[data] <- call;
	}
	
	function getMenu(data = null){
		if(data == null)
			return register;
			
		if(data in register)	
			return register[data];
	
	}
	
	function addAccess(data,mode,toggle){
		if(!(data in funcdata))
			funcdata[data] <- {};
	
		local countOp = 1;
	
		if(mode in funcdata[data])
			countOp = funcdata[data][mode].countOpen + 1;
		
		funcdata[data][mode] <- {open = toggle, countOpen = countOp};	
	}
	
	function hideAll(allow = "NULL"){
		foreach(id, data in register){
			if(id != "CHAT" && id != "HUD" && id != allow){
				if("toggle" in data)
					data.toggle(false);
					
				if("start" in data)
					data.start(false);
			}
		}	
	}
	
	function clearAccess(data,mode){
		if(mode == "ALL"){
			if(data in funcdata){
				funcdata[data] = {};
			}
			return
		}else{
			if(data in funcdata){
				if(mode in funcdata[data]){
					local coun = funcdata[data][mode].countOpen - 1;
				
					if(coun <= 0){
						delete funcdata[data][mode];	
					}else{
						funcdata[data][mode].countOpen = coun;
					}
				}
			}
		}
	}
	
	function getAccess(data,mode){
		if(data in funcdata){
			if(mode in funcdata[data]){
				return funcdata[data][mode].open;
			}
		}
		return true
	}
}

guiValidate <- GUIValidate();