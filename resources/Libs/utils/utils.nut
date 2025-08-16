/*
	Developed by Retrok 
*/
class Utils {
	function randomNumber(min,max){
		local random = floor(rand() % (max - min + 1)) + min;
		/*
		if(random <= min)
			random = min;
			
		if(random >= max)
			random = max
		*/
			
		return random
	}
	
	function randomFloatNumber(max){
		local roll = sqrt(rand()) % max
	
		return format("%.2f", roll);	
	}
	
	function randomNumberExcept(min,max,obj = []){
		local rand = randomNumber(min,max)
		
		if(obj.find(rand) != null){
			for(local i = 0; i < 1000000000; ++i){
				local rands = randomNumber(min,max)
				if(obj.find(rands) == null){
					return rands
				}
			}
		}
		return rand;
	}
	
	function timeSecond(val,text = false){
		local seconds = val;
		if(typeof(val) != "integer")
			seconds = seconds.tointeger();
		
		local date = date(seconds);
		local hh = date.hour;
		local mm = date.min+1;
		local ss = date.sec+1;
		local dd = date.day+1;
		local mo = date.month+1;

		if (hh < 10) {hh = "0"+hh;}
		if (mm < 10) {mm = "0"+mm;}
		if (ss < 10) {ss = "0"+ss;}
		if (dd < 10) {dd = "0"+dd;}
		if (mo < 10) {mo = "0"+mo;}		
		
		if(text){
			return hh+":"+mm+":"+ss+" / "+dd+"."+(mo+1)+"."+date.year;
		}
		
		return {hour = hh, min = mm, sec = ss,day = dd, month = mo, year = date.year}
	}

	function randomChars(length) {
	   local result	= "";
	   local characters	= "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
	   local charactersLength = characters.len();
	   for(local i = 0; i < length; ++i){
		  local randomik = randomNumber(0, charactersLength-1)
		  result += characters.slice(randomik,randomik+1);
	   }
	   return result;
	}

	function timeNow(val = 0){
		return time() + val;
	}
	
	function angleCalc(angle){
		if(angle < 0)
			angle = 360 - abs(angle);	
		if(angle > 360)
			angle = angle - 360;
		
		return angle;
	}
	
	function checkLastLetter(text,letter){
		local isIn = (text != "" && "len" in text) ? text.slice(text.len()-1, text.len()) : "";
		if(isIn != ""){
			if(isIn == letter)
				return text.slice(0, text.len()-1);
		}
		return text;
	}
}

local comunicateList = {};
class Console {
	function Write(data){
		local _info = "info" in data ? data.info : false;
		local _text = "text" in data ? data.text : "";
		local _script = "script" in data ? data.script : "";
		
		if(SERVER_SIDE){
			local _save = "save" in data ? data.save : false;
			local _pathlog = "location" in data ? data.location : "Logs/log_Engine.txt";
			
			if(_save == true)
				Log.Add(_pathlog, _text, false);
		}
		
		if(!(_script in comunicateList)){
			comunicateList[_script] <- [];
		}
		
		(_info == true) ? comunicateList[_script].append(_text) : print(_text);
		
		return _text;
	}
	
	function getComunicates(){
		return comunicateList;
	}
	
	function debug(text){
		if(debugMode)
			print(text);
	
	}
	
	function showLoadComunicates(){
		foreach(id,script in comunicateList){
			print("\n»»-----------------►\n Script: "+id+"\n");
			foreach(text in script){
				print(text);
			}
			print("\n»»-----------------►\n");
		}
		Console.comClear();
	}
	
	function comClear(){
		comunicateList = {};
	}
}

function getItemInstanceFromIndex(id){
	local index = id;
	if(typeof(id) == "string"){
		index = Daedalus.index(id)
	}

	if(typeof(index) != "integer")
		return null
		
	local instance = Daedalus.symbol(index)

	if(index == -1){
		print("Index from parameter: "+id+" converted to: "+index+" does not exist in data.xml!");
		return null
	}
	
	if(instance == null){
		print("Index from parameter: "+id+" converted to: "+index+" does not exist in addon!");
		return null
	}
	if(instance.name == -1)
		print(instance.name)

	return instance.name;
}