local lastCursorPosition = [8192/2,8192/2];

class cursorController {
	constructor(toggle,lastposition = false){
		disableAllControls(toggle);
		Camera.movementEnabled = toggle;
		setFreeze(!toggle);						
		setCursorVisible(!toggle);
		
		(lastposition) ? setCursorPosition(lastCursorPosition[0],lastCursorPosition[1]) : setCursorPosition(8192/2, 8192/2);

		if(!toggle)
			lastCursorPosition = [getCursorPosition().x,getCursorPosition().y]

	}
}

function setGui(value){
	if(!DeathManager.getPlayerWounded(heroId)){
		disableAllControls(!value);
		Camera.movementEnabled = !value;
		setCursorVisible(value);
		setCursorPosition(8192/2, 8192/2);
		setFreeze(value);
	}
}

function PPI(){
local res = getResolution(); 
local a = res.x; 
local b = res.y; 
local pix = 37.79527559055; 
local inc = 0.39; 
local dia = sqrt(a*a + b*b); 
local dia_to_sm = (dia/pix); 
local sm_to_inc = (dia_to_sm.tointeger() * inc); 
local ppi = dia/sm_to_inc;
return ppi = ppi.tointeger();
}


local keysSpecial = [
	"!",
	"@",
	"#",
	"$",
	"%",
	"^",
	"&",
	"*",
	"(",
	")",
	"-",
	"+",
	"=",
	"_",
]

function allowKeysSpecial(key){
	//if(key){
		if(keysSpecial.find(key) != null){
			return false;
		}
	//}
	return true;
}


local keys = [
    KEY_1,
    KEY_2,
    KEY_3,
    KEY_4,
    KEY_5,
    KEY_6,
    KEY_7,
    KEY_8,
    KEY_9,
    KEY_0,	
	
    KEY_Q,
    KEY_W,	
    KEY_E,	
    KEY_R,	
    KEY_T,	
    KEY_Y,	
    KEY_U,	
    KEY_I,	
    KEY_O,	
    KEY_P,	
    KEY_A,	
    KEY_S,	
    KEY_D,	
    KEY_F,	
    KEY_G,	
    KEY_H,	
    KEY_J,	
    KEY_K,	
    KEY_L,	
    KEY_Z,	
    KEY_X,
    KEY_C,
    KEY_V,
    KEY_B,
    KEY_N,
    KEY_M,
];

local keysnums = [
    KEY_1,
    KEY_2,
    KEY_3,
    KEY_4,
    KEY_5,
    KEY_6,
    KEY_7,
    KEY_8,
    KEY_9,
    KEY_0,	
]

function allowKeys(key){
	//if(key){
		if(keys.find(key) != null){
			return true;
		}
	//}
	return false;
}

function allowOnlyNum(key){
	//if(key){
		if(keysnums.find(key) != null){
			return true;
		}
	//}
	return false;
}


class MyVirtualButton {
	x = 0;
	y = 0;
	width = 0;
	height = 0;
	offset = 0;
	font = null;

	type = null;
	draw = null;
	texture = null;
	textureName = null;
	textureBackground = null;
	textureBackgroundName = null;
	data = null;

	constructor(){}
	
	function setColor(r, g, b){
		draw.color.set(r, g, b);
	}
	
	function setText(text){
		if(draw.font != font)
			draw.font = font

		draw.text = text;
	}
	
	function setTexture(txt){
		texture.file = txt;
	}
	
	function setPosition(x, y){
		if(draw != null)
			draw.setPosition(x, y);
		if(texture != null)
			texture.setPosition(x, y);
	}
	
	function getPosition(){
		local pos = (texture != null) ?  texture.getPosition() : draw.getPosition();
		return [pos.x, pos.y];
	}
	
	function getTexture(){
		return texture.file;
	}
	
	function getSize(){
		local size = (texture != null) ? texture.getSize() : {width = draw.width, height = draw.height};
		return [size.width, size.height];
	}
	
	function getColor(){
		local color = draw.color;
		return [color.r, color.g, color.b];
	}
	
	function toggle(val){
		if(texture != null)
			texture.visible = val;

		if(draw != null){
			draw.visible = val;
			draw.top();
		}
	}
	
	function toggleTxt(val){
		if(texture != null)
			texture.visible = val;	
	}
	
	function setAlpha(alp){
		if(texture != null)
			texture.color.a = alp;
		if(draw != null)
			draw.color.a = alp;
	}
	function setTxtColor(r,g,b){
		texture.color.set(r,g,b);
	}
	
	function getTxtColor(){
		local color = texture.color;
		return [color.r, color.g, color.b];	
	}
	function isClick(x, y){
		local size = (texture != null) ? texture.getSize() : {width = draw.width, height = draw.height};
		local pos = (texture != null) ?  texture.getPosition() : draw.getPosition();
		if(x > pos.x && x < pos.x + size.width && y > pos.y && y < pos.y + size.height){
			return true;
		}
		return false;
	}
	
	function isTextureVisible(){
		if(texture != null &&  texture.visible == true)
			return true
			
		return false;
	}

	function setScale(width,height){
		draw.setScale(width,height)
	}

	function getScale(){
		return draw.getScale();
	}
}
