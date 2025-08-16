/*

	Developed by: Retrok

*/
local DEF_WARN = 6;


function getWeaponModeName(wm){
    switch (wm) {
		case WEAPONMODE_FIST: return "FIST"
		case WEAPONMODE_1HS: return "1H"
		case WEAPONMODE_2HS: return "2H"
		case WEAPONMODE_BOW: return "BOW"
		case WEAPONMODE_CBOW: return "CBOW"
		case WEAPONMODE_MAG: return "MAG"
    }
    return "FIST"
}

enum TypeAI {
	HUMAN,
	ANIMAL,
	TREES,
	FISH,
}

enum Sensitive {
	PEACEFUL,
	NEUTRAL,
	AGRESSIVE,
	PEACEFUL_WITH_GODMODE,
	NEUTRAL_WITH_GODMODE,
	AGRESSIVE_WITH_GODMODE,
	UNRELATED,
}

enum TypeDialog {
	dlgwarn,
	dlgroutine,
	dlganim,
	dlgfocus,
	dlgobjectinteract,
	dlgforce,
}


AI <- {
	List = {},
	UidList = {},
	Attached = {},
	Behaviour = {},
	DefaultWarn = DEF_WARN,
	Preferences = {},
	PreferencesId = {},
	Interacts = {},
	Routines = {},
	Summoned = {},
	
	RecoveryTimeRepeat = 3,
	RecoveryTimeCooldown = 0,
	RecoveryHealthPercent = 25,
	
	Main = null,
	Npc = null,
	Structure = null,
	Summon = null,
	Walk = null,
	Return = null,
	Behaviour = null,
	
	GetIndex = function (npcid) {
		local index = getPlayerName(npcid);
		local finds = index.find("_uId_")
		local redy = (finds != null) ? finds : index.len();
		local conv = index.slice(0, redy);
		
		try {conv = conv.tointeger()}catch (err) {}	
		if(typeof(conv) == "integer"){
			local npc = AI.Data.Get(conv)
			if(npc != null){
				return npc.index;
			}
		}	
		
		return conv;
	},
	
	GetUid = function (npcid) {
		local index = getPlayerName(npcid);
		local finds = index.find("_uId_")
		if(finds != null){
		local conv = index.slice(finds+5, index.len());
		return conv;
		}
		return -1;
	},
};