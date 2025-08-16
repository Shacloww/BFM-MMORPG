/*

	Developed by Retrok
	
*/
local TranslateList = {};

class Translate {

	function Add(data){
		local lang = ("languague" in data) ? data.languague : defaultLang;

		TranslateList[lang+"_"+data.index] <- data;
	}
	
	function Get(index,name){
		if(index in TranslateList && name in TranslateList[index])
			return TranslateList[index][name];
	
		return null;
	}
	
	function GetAll(index){
		if(index in TranslateList)
			return TranslateList[index];
	
		return null;
	}

}


if(SERVER_SIDE){
	function translateSet(pid,lang){
		playerController.changeLang(pid,lang)
		
		local packet = Packet(PacketId.LANG_CHANGE)
		packet.writeString(lang)
		packet.send(pid,RELIABLE);	

		callEvent("onChangeLanguague",pid,lang);
	}
	
	function getLanguague(pid){
		return (pid in Player) ? Player[pid].Languague : defaultLang;
	}

	addEventHandler("onPacket", function(pid,packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.LANG_CHANGE:
				local lang = packet.readString()
				playerController.changeLang(pid,lang)
				callEvent("onChangeLanguague",pid,lang);
			break;	
		}
	});
}

if(CLIENT_SIDE){
	function translateSet(lang){
		playerController.changeLang(lang)
		
		local packet = Packet(PacketId.LANG_CHANGE)
		packet.writeString(lang)
		packet.send(RELIABLE);
		
		callEvent("onChangeLanguague",lang);
		
		LocalStorage.setItem("languague", lang);
	}
	
	function getLanguague(){
		return ("Player" in getroottable()) ? Player.Lang : defaultLang;
	}	
	
	addEventHandler("onPacket", function(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.LANG_CHANGE:
				local lang = packet.readString()
				playerController.changeLang(lang)
				callEvent("onChangeLanguague",lang);	
			break;	
		}
	});
	
	addEventHandler("onInit", function(){
		if(LocalStorage.getItem("languague") != null){
			local lang = LocalStorage.getItem("languague");
			translateSet(lang);
		}	
	});
}