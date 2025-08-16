local keylist = [KEY_1,KEY_2,KEY_3,KEY_4,KEY_5,KEY_6,KEY_7,KEY_8,KEY_9,KEY_0,KEY_ESCAPE,KEY_EQUALS,KEY_MINUS,KEY_BACK,KEY_TAB,KEY_Q,KEY_W,KEY_E,KEY_R,KEY_T,KEY_Y,KEY_U,KEY_I,KEY_O,KEY_P,KEY_A,KEY_S,KEY_D,KEY_F,KEY_G,KEY_H,KEY_J,KEY_K,KEY_L,KEY_Z,KEY_X,KEY_C,KEY_V,KEY_B,KEY_N,KEY_M,KEY_LBRACKET,KEY_RBRACKET,KEY_RETURN,KEY_LCONTROL,KEY_RCONTROL,KEY_SEMICOLON,KEY_APOSTROPHE,KEY_TILDE,KEY_LSHIFT,KEY_RSHIFT,KEY_BACKSLASH,KEY_SLASH,KEY_COMMA,KEY_PERIOD,KEY_LMENU,KEY_RMENU,KEY_SPACE,KEY_CAPITAL,KEY_F1,KEY_F2,KEY_F3,KEY_F4,KEY_F5,KEY_F6,KEY_F7,KEY_F8,KEY_F9,KEY_F10,KEY_F11,KEY_F12,KEY_NUMLOCK,KEY_NUMPAD1,KEY_NUMPAD2,KEY_NUMPAD3,KEY_NUMPAD4,KEY_NUMPAD5,KEY_NUMPAD6,KEY_NUMPAD7,KEY_NUMPAD8,KEY_NUMPAD9,KEY_NUMPAD0,KEY_ADD,KEY_SUBTRACT,KEY_DECIMAL,KEY_MULTIPLY,KEY_DIVIDE,KEY_NUMPADENTER,KEY_PAUSE,KEY_HOME,KEY_UP,KEY_DOWN,KEY_LEFT,KEY_RIGHT,KEY_PRIOR,KEY_NEXT,KEY_END,KEY_INSERT,KEY_DELETE,KEY_POWER,KEY_SLEEP,KEY_WAKE];
function disableAllControls(toggle){
	if(toggle){
		for(local i = 0; i < keylist.len(); i++)
			disableKey(keylist[i],false);

		Camera.modeChangeEnabled = true;
	}else{
		for(local i = 0; i < keylist.len(); i++)
			disableKey(keylist[i],true);
		Camera.modeChangeEnabled = false;
	}
}

local _getResolutionScale = 1;

function changeResolutionScale(){
	local res = getResolution();
	local val = (res.x).tostring();
	local lencut = 2;
	if(val.len() == 3)
		lencut = 1;
	val = val.slice(0, lencut)

	_getResolutionScale = val.tointeger() - 7;
}

function getResolutionScale(){
	return _getResolutionScale;
}

addEventHandler("onChangeResolution", function (){
	changeResolutionScale()
});

local invisibleDrawToCheckLetter = null;
local invisibleDrawToCheckLetter2 = null;
local invisibleDrawToCheckLetter3 = null;
addEventHandler("onInit", function (){
	changeResolutionScale()
	
	invisibleDrawToCheckLetter = Draw(0,0,"");
	local scale = invisibleDrawToCheckLetter.getScale();
	local calc = 0.60 - (0.04 * getResolutionScale());
	invisibleDrawToCheckLetter.setScale(0.88,0.8);
	
	invisibleDrawToCheckLetter2 = Draw(0,0,"");
	invisibleDrawToCheckLetter3 = Draw(0,0,"");
});

function getLetterWidth(letter){
	if(invisibleDrawToCheckLetter != null){
		invisibleDrawToCheckLetter.text = letter;
		return invisibleDrawToCheckLetter.width;
	}
	return 0;
}

function getLetterWidth2(letter){
	if(invisibleDrawToCheckLetter2 != null){
		invisibleDrawToCheckLetter2.text = letter;
		return invisibleDrawToCheckLetter2.width;
	}
	return 0;
}

function getLetterWidth3(letter){
	if(invisibleDrawToCheckLetter2 != null){
		invisibleDrawToCheckLetter2.text = letter;
		return invisibleDrawToCheckLetter2.width;
	}
	return 0;
}

function getlenFromWidth(text,width, type = 1){
	local lenlist = {};
	local widthCheck = 0;
	local letter = "";
	local lettwidth = null;
	for (local i = 0; i < text.len(); i++) {
		local myChar = text.slice(i, i+1);
		letter += myChar;
		
		if(type == 1){
			lettwidth = getLetterWidth(myChar);
		}else{
			lettwidth = getLetterWidth3(myChar);
		}
		
		widthCheck =  widthCheck + lettwidth;
		if(widthCheck >= width || text.len()-1 == i){
			lenlist[lenlist.len()] <- letter.len();
			widthCheck = 0;
			letter = "";
		}
	}
	return lenlist;
}

function getlenFromWidth2(text,width, type = 1){
	local widthCheck = 0;
	local letter = "";
	for (local i = 0; i < text.len(); i++) {
		local myChar = text.slice(i, i+1);
		letter += myChar;
		if(type == 1){
			widthCheck =  widthCheck + getLetterWidth3(myChar);
		}else{
			widthCheck =  widthCheck + getLetterWidth(myChar);
		}
		if(widthCheck >= width){
			return letter.len();
		}
	}
	return -1;
}

function getminLenFromWidth(text,width){
	local letter = "";
	local widthCheck = 0;
	for (local i=(text.len()); i>0; i--){
		local myChar = text.slice(i-1, i);
		letter += myChar;
		widthCheck =  widthCheck + getLetterWidth2(myChar);
		if(widthCheck >= width){
			return letter.len();
		}
	}
	return -1;
}