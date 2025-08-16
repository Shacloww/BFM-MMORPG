/*

	Developed by Retrok
	
*/
FACTION_MAX_ALLIES <- 3
FACTION_MAX_ENEMIES <- 3

FactionPermissions <- {}
function addFactionPermission(name) FactionPermissions[name] <- FactionPermissions.len();

FactionRelation <- {}
function addFactionRelation(id,name, text){if(id in FactionRelation && name in FactionRelation)return;FactionRelation[id] <- {id = id, name = name, pl = text.pl, eng = text.eng};FactionRelation[name] <- {id = id, name = name, pl = text.pl, eng = text.eng};}

local FactionHeaderObj = {}
function addFactionHeader(id,name){if(id in FactionHeaderObj && name in FactionHeaderObj)return;FactionHeaderObj[id] <- name;FactionHeaderObj[name] <- id;}
//Rejestracja zak³adek
addFactionHeader(0,"MAIN");
addFactionHeader(1,"MEMBERLIST");
addFactionHeader(2,"ALLIESLIST");
addFactionHeader(3,"ENEMIESLIST");
addFactionHeader(4,"RANKING");
addFactionHeader(5,"SETTINGS");
addFactionHeader(6,"NOTICE");
addFactionHeader(7,"ACADEMY");
addFactionHeader(8,"SKILLS");
addFactionHeader(9,"CASTLE");
addFactionHeader(10,"FACTIONLIST");
addFactionHeader(11,"CHAT");

//Rejestracja uprawnieñ
//W³asciciel frakcji
addFactionPermission("OWNER");
//Zak³adka strona g³ówna
addFactionPermission("EDIT_MAINPAGE");
//Zak³adka cz³onków
addFactionPermission("ADD_MEMBER");
addFactionPermission("REMOVE_MEMBER");
addFactionPermission("CHANGERANK_MEMBER");
addFactionPermission("PRIVATEMESSAGE_MEMBER");
addFactionPermission("ADDTOGROUP_MEMBER");
//Zak³adka wrogów
addFactionPermission("ADD_ENEMY");
addFactionPermission("REMOVE_ENEMY");
addFactionPermission("CHANGERELATION_ENEMY");
//Zak³adka sojuszów
addFactionPermission("ADD_ALLIES");
addFactionPermission("REMOVE_ALLIES");
addFactionPermission("CHANGERELATION_ALLIES");
//Zak³adka ustawienia
addFactionPermission("CHANGE_NAME");
addFactionPermission("CHANGE_TAG");
addFactionPermission("CHANGE_DESCRIPTION");
addFactionPermission("CHANGE_COLOR");
addFactionPermission("CHANGE_HERB");
addFactionPermission("CREATE_RANK");
addFactionPermission("EDIT_RANK");
addFactionPermission("REMOVE_RANK");

addFactionRelation(0,"NEUTRAL",{ // Relacje neutralne
	pl = "Neutralne",
	eng = "Neutral"
});

addFactionRelation(1,"WAR",{ // Relacje wojna
	pl = "Wojna",
	eng = "War"
});

addFactionRelation(2,"SOJUSZ",{ // Relacje neutralne
	pl = "Sojusz",
	eng = "Sojusz"
});


enum FactionHeader{
	MAIN,
	MEMBER_LIST,
	ALLIES_LIST,
	ENEMIES_LIST,
	RANKING,
	SETTINGS,
	NOTICE,
	ACADEMY,
	SKILLS,
	CASTLE,
	FACTIONLIST,
	CHAT,
}

function getFactionHeaderNameFromId(id){
	local _header = ""
	if(id in FactionHeaderObj)
		_header = FactionHeaderObj[id]
		
	return _header
}

function getFactionHeaderIdFromName(name){
	local _header = -1
	if(name in FactionHeaderObj)
		_header = FactionHeaderObj[name]
	return _header	
}