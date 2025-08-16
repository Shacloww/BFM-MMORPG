class MyStripe extends MyVirtualButton {
	textureBackground2 = null;
	width2 = null;
	height2 = null;
	constructor(_x, _y, _width, _height, _width2, _height2, _bgtexture, _texture, _text = ""){
		textureBackground = Texture(_x, _y, _width, _height, _bgtexture);
		texture = Texture(_x+(_width/2 - _width2/2), _y+(_height/2 - _height2/2), _width2, _height2, _texture);

		if(_text != ""){
			local pos = texture.getPosition();
			textureBackground2 = Texture(_x, _y, (pos.x - _x) + (_width2/2), _height, _text);
		}
		textureBackground.top();
		texture.top();

		type = "myStripe";
		font = "";
		x = _x;
		y = _y;		
		width = _width;
		height = _height;
		width2 = _width2;
		height2 = _height2;
		offset = 0;
	}
	function setTextureBG(txt){
		textureBackground.file = txt;
	}
	function setPosition(_x, _y){
		textureBackground.setPosition(_x, _y);
		textureBackground2.setPosition(_x, _y);
		this.setSliderPosition(_x,_y)
	}
	function getPosition(){
		local pos = textureBackground.getPosition();
		return [pos.x, pos.y];
	}
	function getSize(){
		local size = textureBackground.getSize();
		return [size.width, size.height];
	}
	function setDefPosition(){
		local _x = x+(width/2 - width2/2)
		local _y = y+(height/2 - height2/2)
	
		texture.setPosition(_x, _y);
		if(textureBackground2 != null)
			textureBackground2.setSize((_x - textureBackground.getPosition().x) + (texture.getSize().width/2), textureBackground.getSize().height);	
	}
	function setSliderPosition(_x, _y){
		texture.setPosition(_x, _y);
		if(textureBackground2 != null)
			textureBackground2.setSize((_x - textureBackground.getPosition().x) + (texture.getSize().width/2), textureBackground.getSize().height);
	}
	function getSliderPosition(){
		local txt = texture.getPosition();
		return [txt.x, txt.y];
	}
	function toggle(val){
		if(textureBackground2 != null)
			textureBackground2.visible = val;
			
		textureBackground.visible = val;
		texture.visible = val;
		
		texture.top();
	}
}
