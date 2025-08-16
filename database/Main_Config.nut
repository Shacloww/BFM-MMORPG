Config <- {};
statIdTable <- {};

if(SERVER_SIDE){
	Config.Database <- {
		host = "146.59.13.108",
		port = "3306",
		user = "root",
		password = "rw5b-veb1",
		charset = "cp1250",
		database = "database_bfm",
	}
	
	Config.Base <- {
		blockJoin = false,
		whitelist = false,
	};
	
	Config.AllowList <- {};
	
	Config.StartItems <- [
		{instance = "ITMW_MIECZ1H01_00", amount = 1},
		
		
	];
	
	Config.setPlayerDatabase_allow <- [
		"mobkills",
		"playerkills",
		"bosskills",
		"timeonline",
		"reputation",
	]
	
	function addToWhiteList(serial){
		if(!serial in Config.AllowList)
			Config.AllowList[serial] <- true;
	}
	
	Config.ChatDelay <- {
		LOCAL = 1, // Lokalny 5 sekund
		GLOBAL = 3, // Globalny 60  sekund
		GROUP = 1,
		FACTION = 1,
		PRIVATE = 1,
	}
}
//niezgrupowane configi.... 

//------
//Shared
//------


//----------------------------------------------------------------------------------------------------------------------------
// KOLORY DOSTÊPNOŒCI LVLU
//----------------------------------------------------------------------------------------------------------------------------

Config.Fit_1 <- [255,255,255] // Kolor podstawowy (gracz ma dobry przedzia³ lvl od 4 do -4 bia³y kolor
Config.Fit_2 <- [190,93,232] // Kolor interakcji (jeœli npc posiada interakcje)
Config.Fit_3 <- [255,0,0]  // Npc ma lvl z ró¿nic¹ powy¿ej +10 kolor ciemno czerwony
Config.Fit_4 <- [247, 134, 134] // Npc ma lvl z ró¿nic¹ powyzej + 5/9 kolor jasno czerwony
Config.Fit_5 <- [62, 5, 250] // Gracz ma lvl z ró¿nic¹ ponizej -10 kolor ciemno ebieski 
Config.Fit_6 <- [5, 156, 250] // Gracz ma lvl z ró¿nic¹ ponizej -5/9  kolor jasno niebieski

Config.Fit_Reduction_3 <- 95; // 10+
Config.Fit_Reduction_4 <- 30;
Config.Fit_Reduction_5 <- 95; // 10-
Config.Fit_Reduction_6 <- 50;

//----------------------------------------------------------------------------------------------------------------------------
//----------------------------------------------------------------------------------------------------------------------------

Config.StartWorld <- "V11X.ZEN"; // Tu trzeba wpisaæ ten sam œwiat z config.xml który znajduje siê w g³ownym folderze serwera!


Config.StatisticsLimit <- {
	["level"] = [0,130,"level"],
	["health"] = [null,16777215,"punkty zdrowia"],
	["mana"] = [null,16777215,"punkty many"],
	["strength"] = [null,null,"si³a"],
	["dexterity"] = [null,null,"zrêcznoœæ"],
	["intellect"] = [null,null,"inteligencja"],
	["wisdom"] = [null,null,"m¹droœæ"],
	["onehand"] = [null,null,"w³adanie broni¹ jednorêczn¹"],
	["twohand"] = [null,null,"w³adanie broni¹ dwurêczn¹"],
	["ranged"] = [null,null,"w³adanie broni¹ dystansow¹"],
	["regHealth"] = [null,null,"regeneracja punktów zdrowia"],
	["regMana"] = [null,null,"regeneracja punktów many"],
	["perception"] = [null,null,"percepcja"],
	["maxhealth"] = [null,null,"max punkty zdrowia"],
	["maxmana"] = [null,null,"max punkty many"],
	["learnpoints"] = [null,null,"punkty nauki"],
	["endurance"] = [null,null,"kondycja"],
	["reputation"] = [-2000,0,"karma"],
}

Config.Groups <- {
	["ANIMAL"] = {pl = "Zwierzêta", eng = "Animals"},
	["REPTILE"] = {pl = "Gady", eng = "Reptiles"},
	["BEAST"] = {pl = "Bestie", eng = "Beasts"},
	["DEMON"] = {pl = "Demony", eng = "Demons"},
	["UNDEAD"] = {pl = "Nieumarli", eng = "Undeads"},
	["CONSTRUCT"] = {pl = "Konstrukty", eng = "Constructs"},
	["HUMANOID"] = {pl = "Humanoidy", eng = "Humanoids"},
	["PEOPLE"] = {pl = "Ludzie", eng = "People"},
	["INSECT"] = {pl = "Insekty", eng = "Insects"},
	["LEGEND"] = {pl = "Legendarne", eng = "Legends"},
	["OTHER"] = {pl = "Pozosta³e", eng = "The remaining"},
	["ALL"] = {pl = "Wszystkie", eng = "All"},
}

local ConfigBookmarksName = {
	[1] = {pl = "Wszystkie", eng = "All"},
	[2] = {pl = "Wyposa¿enie", eng = "Equipment"},
	[3] = {pl = "Gotowanie, Alchemia", eng = "Cooking, Alchemy"},
	[4] = {pl = "Pozosta³e", eng = "The remaining"},
	[5] = {pl = "Pisma", eng = "Scriptures"},
	[6] = {pl = "Moje aukcje", eng = "My auctions"},
	[7] = {pl = "Kupione (Do odebrania)", eng = "Bought (To pick up)"},
}

Config.getBookmarkName <- function(header){
	if(header in ConfigBookmarksName)
		return ConfigBookmarksName[header]
			
	return null;
}

local ConfigBookmarks = {
	[1] = {
		["ALL"] = true,
	},
	[2] = {
		["WEAPON"] = true,
		["ARMOR"] = true,
		["JEWELRY"] = true,
		["ENHANCER"] = "CRYSTAL",
		["SPEEL"] = true,
	},
	
	[3] = {
		["POTION"] = true,
		["FOOD"] = true,
	},
	
	[4] = {
		["ARROW"] = true,
		["BELT"] = true,
		["TOOLS"] = true,
		["MATERIAL"] = true,
	},
	
	[5] = {
		["MISSION"] = true,
		["SCRIPTURES"] = true,
	},
}

Config.getBookmarks <- function(header,val){
	if(header in ConfigBookmarks && val in ConfigBookmarks[header])
		return ConfigBookmarks[header][val]
			
	return null;
}

function addStatTable(id,name){
	statIdTable[id] <- name;
	statIdTable[name] <- id;
}

function getStatNameOrId(val){
	if(val in statIdTable)
		return statIdTable[val]
		
	return null;
}

addStatTable(1,"level")
addStatTable(2,"health")
addStatTable(3,"mana")
addStatTable(4,"strength")
addStatTable(5,"dexterity")
addStatTable(6,"intellect")
addStatTable(7,"vitality")
addStatTable(8,"wisdom")
addStatTable(9,"onehand")
addStatTable(10,"twohand")
addStatTable(11,"ranged")
addStatTable(12,"regHealth")
addStatTable(13,"regMana")
addStatTable(14,"perception")
addStatTable(15,"maxhealth")
addStatTable(16,"maxmana")
addStatTable(17,"learnpoints")
addStatTable(18,"endurance")
addStatTable(19,"reputation")