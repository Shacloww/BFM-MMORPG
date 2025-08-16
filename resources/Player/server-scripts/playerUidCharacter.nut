/*
	Developed by Retrok
*/
local PlayerUid = {};

class playerUidCharacter {

	function add(pid,uid){
		if(!(uid in PlayerUid))
			PlayerUid[uid] <- pid;
	}
	
	function remove(uid){
		if(uid in PlayerUid)
			delete PlayerUid[uid];
	}
}

function getCharacterIdFromUid(uid){
	if(uid in PlayerUid)
		return PlayerUid[uid]
		
	return null;
}