class MyText extends MyVirtualButton {
	constructor(_x, _y, _width, _offset, _font, _text, color = [255, 255, 255], scaleWidth = 1, scaleHeight = 1){
		draw = Draw(0,0, _text);

		local dw = (8192.0/getResolution().x)*(draw.widthPx);
		
		local __x = (_width != null) ? _x+((_width/2)-(dw/2)) : _x;
		
		draw.setPosition(__x _y);
		
		draw.font = _font;
		draw.setScale(scaleWidth,scaleHeight);
		draw.color.set(color[0],color[1],color[2]);		

		type = "myText";
		font = _font;
		x = _x;
		y = _y;		
		width = _width;
		height = 0;
		offset = _offset;
	}
  
	function Update(text){
		if(draw.font != font)
			draw.font = font
  
		draw.text = text;
  
		local dw = (8192.0/getResolution().x)*(draw.widthPx);
		
		local __x = (width != null) ? x+((width/2)-(dw/2)) : x;
		
		draw.setPosition(__x, y); 
	}
  
	function getDrawPosition(){
		local pos = draw.getPosition();
		return [pos.x, pos.y];
	}
  
	function setDrawPosition(x,y){
		draw.setPosition(x, y);
	}
  
	function setDrawColor(r,g,b){
		draw.color.set(r,g,b);
	}
}
