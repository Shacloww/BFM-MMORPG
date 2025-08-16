/*

	Recio :D

	Dodać przycisk do panelu run
*/
local keyLogicalToBlock = [
	GAME_SCREEN_LOG,
	GAME_SCREEN_MAP,
	GAME_SCREEN_STATUS,
	GAME_END,
]

hotKeys <- {
	key_hud_slot1 = null,
	key_hud_slot2 = null,
	key_hud_slot3 = null,
	key_hud_slot4 = null,
	key_hud_slot5 = null,
	key_hud_slot6 = null,
	key_hud_slot7 = null,
	
	key_chat_1 = null,
	key_chat_2 = null,
	key_chat_3 = null,
	key_chat_4 = null,	
	key_chat_5 = null,	
	
	key_open_inventory = null,
	key_open_statistics = null,
	key_open_map = null,
	key_open_chat = null,
	key_open_character = null,
	key_open_tasklog = null,
	key_open_exitpanel = null,
	key_interact = null,
	key_invite_group = null,
	key_sprint = null,
	key_trade = null,
	key_rewind = null,
	key_faction = null,
};

hotKeys.setDefault <- function(){
	this.key_hud_slot1 = KEY_F1;
	this.key_hud_slot2 = KEY_F2;
	this.key_hud_slot3 = KEY_F3;
	this.key_hud_slot4 = KEY_F4;
	this.key_hud_slot5 = KEY_F5;
	this.key_hud_slot6 = KEY_F6;
	this.key_hud_slot7 = KEY_F7;
	
	this.key_chat_1 = KEY_1;
	this.key_chat_2 = KEY_2;
	this.key_chat_3 = KEY_3;
	this.key_chat_4 = KEY_4;
	this.key_chat_5 = KEY_5;
	
	this.key_open_inventory = KEY_TAB;
	this.key_open_statistics = KEY_B;
	this.key_open_map = KEY_M;
	this.key_open_chat = KEY_T;
	this.key_open_character = KEY_C;
	this.key_open_tasklog = KEY_N;	
	
	this.key_open_exitpanel = KEY_ESCAPE;
	
	this.key_interact = KEY_LCONTROL;
	
	this.key_sprint = KEY_Z;
	this.key_trade = KEY_H; // + Key interact
	this.key_invite_group = KEY_G; // + key interact
	
	this.key_faction = KEY_G;
	
	this.key_rewind = KEY_SPACE; // rewind
}

hotKeys.isExist <- function(key){
	foreach(data in this){
		if(data == key)
			return true
	}
	
	return false;
}

local function onHotkeyInit(){
	hotKeys.setDefault();

	foreach(id, data in keyLogicalToBlock){
		disableLogicalKey(data, true)
	}
}
addEventHandler("onInit", onHotkeyInit);