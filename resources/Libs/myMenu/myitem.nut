class MyItem extends MyVirtualButton {
	textureCount = null;
	textureLevel = null;
	offset2 = null
	offset3 = null
	isEmpty = false;
	typeItem = 1;

	constructor(_x, _y, _width, _height, _offset, _offset2, _font, text, text2, text3, _texture1,_texture2, _offset3 = 0,additional = {}){
		local _drawColor = ("color1" in additional) ? additional.color1 : [255,255,255];
		local _drawScale = ("scale1" in additional) ? additional.scale1 : {width = 1, height = 1};
		draw = Draw(0,0,text);
		draw.font = _font;
		draw.color.set(_drawColor[0],_drawColor[1],_drawColor[2]);
		draw.setScale(_drawScale.width,_drawScale.height);
		
		local _itcountColor = ("color2" in additional) ? additional.color2 : [255, 145, 0];
		local _itcountScale = ("scale2" in additional) ? additional.scale2 : {width = 1, height = 1};
		textureCount = Draw(0,0,text2);
		textureCount.font = _font;
		textureCount.color.set(_itcountColor[0],_itcountColor[1],_itcountColor[2]);
		textureCount.setScale(_itcountScale.width,_itcountScale.height);

		local _itlevelColor = ("color3" in additional) ? additional.color3 : [255, 145, 0];
		local _itlevelScale = ("scale3" in additional) ? additional.scale3 : {width = 1, height = 1};
		textureLevel = Draw(0,0,text3);
		textureLevel.font = _font;
		textureLevel.color.set(_itlevelColor[0],_itlevelColor[1],_itlevelColor[2]);
		textureLevel.setScale(_itlevelScale.width,_itlevelScale.height);

		local dw1 = (8192.0/getResolution().x)*(draw.widthPx);
		local dw2 = (8192.0/getResolution().x)*(textureCount.widthPx);
		local dw3 = (8192.0/getResolution().x)*(textureLevel.widthPx);
		local dh = (8192.0/getResolution().y)*(textureCount.heightPx);

		draw.setPosition(_x+((_width/2)-(dw1/2)), (_y+_height)+(draw.heightPx)+(0.5*PPI()));
		textureCount.setPosition(_x+(((_width-_offset3+(0.2*PPI()))/2)-(dw2/2)), _y+((_height)-(dh/2))+(_offset3/2));
		textureLevel.setPosition(_x+((_width)-(dw3) - _offset3/2)-0.25*PPI(), _y+(0.25*PPI()));
		
		textureBackground = Texture((_x-_offset)-_offset2, _y, _width+(_offset*2)+(_offset2*2), _height+_offset+_offset3, _texture2);
		
		
		local tf = (text2 == "" || text2 == "1") ? 0.2*PPI() : 0;
		
		if(_texture1 != "" && ("find" in _texture1 && _texture1.find(".") != null)){
			texture = Texture(_x-(_offset3/2), _y+tf, _width+(_offset3), _height+(_offset3), _texture1);
			typeItem = 1;
		}else{
			texture = ItemRender(_x-(_offset3/2), _y+tf, _width+(_offset3), _height+(_offset3), _texture1);
			typeItem = 2;
		}
	
		if(_texture1 == "EMPTY_SLOT")
			isEmpty = true;
		
		textureName = _texture1;
		textureBackgroundName = _texture2;
		type = "myItem";
		font = _font;
		x = _x;
		y = _y;		
		width = _width;
		height = _height;
		offset = _offset;
		offset2 = _offset2;
		offset3 = _offset3;
	}
  
	function addMyItemData(_data){
		data = _data;
	}

	function getMyItemData(){
		return data;
	}
  
	function changeInvItem(_x,_y){
		local size = texture.getSize();

		local dw2 = (8192.0/getResolution().x)*(textureCount.widthPx);
		local dh = (8192.0/getResolution().y)*(textureCount.heightPx); 
		local dw1 = (8192.0/getResolution().x)*(draw.widthPx);
		local dw3 = (8192.0/getResolution().x)*(textureLevel.widthPx);

		textureCount.setPosition(_x+(((size.width-offset3+(0.2*PPI()))/2)-(dw2/2)), _y+((size.height)-(dh/2)));
		textureLevel.setPosition(_x+((size.width)-(dw3) - offset3/2)-0.25*PPI(), _y+(0.25*PPI()));
		draw.setPosition(_x+((size.width/2)-(dw1/2)), (_y+size.height)+(draw.heightPx)+(0.5*PPI()));
		textureBackground.setPosition((_x-offset)-offset2, _y);


		local tf = (textureCount.text == "" || textureCount.text == "1") ? 0.2*PPI() : 0.2*PPI();

		texture.setPosition(_x-(offset3/2), _y+tf);

		x = _x-(offset3/2);
		y = _y+tf;
	}
  
	function updateMyItemText(_x,_y,text){
		if(draw.font != font)
			draw.font = font
		
		local size = texture.getSize();
		draw.text = text;
		
		local dw = (8192.0/getResolution().x)*(draw.widthPx);
		draw.setPosition(_x+((size.width/2)-(dw/2)), (_y+(size.height))+(draw.heightPx)+(0.5*PPI()));
	}
  
	function toggleItem(val,all = false){
		this.bgtoggle(val,all)
	}

	function bgtoggle(val,all = false){
		if(all == true)
			this.toggle(val)
			
		if(isEmpty == true){
			texture.visible = false;
		}else{
			if(val)
				texture.visible = true;
		}

		if(textureBackground != null){
			textureBackground.visible = val;
			if(texture.visible)	
				texture.top();
		}
		if(textureCount != null){
			if(textureCount.text != "1"){
				textureCount.visible = val;
				textureCount.top();
			}else{
				textureCount.visible = false;
			}
		}
		if(textureLevel != null){
			if(textureLevel.text != ""){
				textureLevel.visible = val;
				textureLevel.top();		
				textureLevel.top();		
			}else{
				textureLevel.visible = false;
			}
		}
	}
  
   function ittoggle(val){
		if(textureCount != null){
			if(textureCount.text != "1"){
				textureCount.visible = val;
			textureCount.top();
			}
		}
		if(textureLevel != null){
			if(textureLevel.text != ""){
				textureLevel.visible = val;
				textureLevel.top();
			}
		}
	}
  
	function getInst(){
		if(textureName == null) 
			return false;
	 
		return textureName;
	}

	function getitstatus(){
		if(!(textureBackground.visible))
			return true;

		return textureCount.visible;
	}

	function getItCount(){
		return textureCount.text;
	}

	function bgtexture(val){
		textureBackground.file = val;
	}
  
	function setItem(_data){
		if(typeItem == 1)
			texture.file = _data;  
		if(typeItem == 2)
			texture.instance = _data;

		textureName = _data;

		if(_data == "EMPTY_SLOT"){
			isEmpty = true;
		}else{
			isEmpty = false;
		}
	}
  
	function getbgtexture(){
		return textureBackground.file;
	}

	function itcolor(r,g,b){
		textureCount.color.set(r, g, b);
	}
  
	function setCountText(text){
		local _x = x + (offset3/2);
		local _y = y - (0.2*PPI());
	
		local size = texture.getSize();
		textureCount.text = text;
		local dw = (8192.0/getResolution().x)*(textureCount.widthPx);
		local dh = (8192.0/getResolution().y)*(textureCount.heightPx);

		textureCount.setPosition(_x+(((size.width-offset3+(0.2*PPI()))/2)-(dw/2)), _y+((size.height)-(dh/2)));
		if(text == "1")
			textureCount.visible = false;
	}
  
	function ittext(val){
		textureCount.text = val;
	}

	function leveltext(val){
		textureLevel.text = val;
	}

	function getBgPosition(){
		local pos = textureBackground.getPosition();
		return [pos.x, pos.y];
	}

	function getBgSize(){
		local size = textureBackground.getSize();
		return [size.width, size.height];
	}

	function getBgColor(){
		local color = textureBackground.color;
		return [color.r, color.g, color.b];	
	}

	function setBgColor(r,g,b){
		textureBackground.color.set(r,g,b);
	}

	function getItemText(){
		return draw.text;
	}

	function getBgVisible(){
		return textureBackground.visible;
	}

	function isBgClick(_x, _y){
		local size = textureBackground.getSize();
		local pos = textureBackground.getPosition();
		if(textureBackground.visible){
			if(_x > pos.x && _x < pos.x + size.width && _y > pos.y && _y < pos.y + size.height){
				return true;
			}
		}
		return false;
	}
}
