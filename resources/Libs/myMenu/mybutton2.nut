class MyButton2 extends MyVirtualButton {
	constructor(_x, _y, _width, _height, _offset, _texture, _font, text, color = [255,255,255],scaleWidth = 1,scaleHeight = 1){
		draw = Draw(0,0,text);
		draw.font = _font;
		
		draw.setScale(scaleWidth,scaleHeight);
		draw.color.set(color[0],color[1],color[2]);		

		local dw = (8192.0/getResolution().x)*(draw.widthPx);
		local dh = (8192.0/getResolution().y)*(draw.heightPx);

		draw.setPosition(_x+((_width/2)-(dw/2)), _y+((_height/2)-(dh/2)));
		texture = Texture(_x-_offset, _y-_offset, _width+_offset*2, _height+_offset*2, _texture);

		type = "myButton";
		font = _font;
		x = _x;
		y = _y;		
		width = _width;
		height = _height;
		offset = _offset;
	}

	function hideDraw()
		draw.visible = false;

	function setPosition(_x,_y,val = false){
		if(val == true){
			if(texture != null)
				texture.setPosition(_x, _y);	
			
			return
		}
		this.updateMyButton2(_x,_y,null,null,null,null)
	}

	function updateMyButton(_x,_y,_width,_height,_offset,text){
		if(draw.font != font)
			draw.font = font
		
		if(text != null) draw.text = text;
		if(_width == null) _width = width;
		if(_height == null) _height = height;
		if(_offset == null) _offset = offset;			
		
		local dw = (8192.0/getResolution().x)*(draw.widthPx);
		local dh = (8192.0/getResolution().y)*(draw.heightPx);
		
		draw.setPosition(_x+((_width/2)-(dw/2)), _y+((_height/2)-(dh/2)));
		
		x = _x;
		y = _y;		
		width = _width;
		height = _height;
		offset = _offset;		
	}
	function updateMyButton2(_x,_y,_width,_height,_offset,text){
		if(draw.font != font)
			draw.font = font

		if(text != null) draw.text = text;
		if(_width == null) _width = width;
		if(_height == null) _height = height;
		if(_offset == null) _offset = offset;	
		
		local dw = (8192.0/getResolution().x)*(draw.widthPx);
		local dh = (8192.0/getResolution().y)*(draw.heightPx);		
		
		draw.setPosition(_x+((_width/2)-(dw/2)), _y+((_height/2)-(dh/2))); 

		texture = Texture(_x-_offset, _y-_offset, _width+_offset*2, _height+_offset*2, texture.file);

		x = _x;
		y = _y;		
		width = _width;
		height = _height;
		offset = _offset;	
	}
	
	function setAlphaTxt(alp){
		if(texture != null)
			texture.color.a = alp;
	}

	function Update(text){
		local isTextureVisible = texture.visible;
		if(draw.font != font)
			draw.font = font
		  
		draw.text = text;

		local dw = (8192.0/getResolution().x)*(draw.widthPx);
		local dh = (8192.0/getResolution().y)*(draw.heightPx);	

		draw.setPosition(x+((width/2)-(dw/2)), y+((height/2)-(dh/2))); 

		texture = Texture(x-offset, y-offset, width+offset*2, height+offset*2, texture.file);

		if(isTextureVisible){
			texture.visible = true;
			draw.top();
		}
	}  

	function getText(){
		return draw.text;
	}
	function topbutton2(){
		texture.top();
		draw.top();
	}
}
