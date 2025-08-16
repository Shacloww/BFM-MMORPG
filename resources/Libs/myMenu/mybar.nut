class MyBar extends MyVirtualButton {
	defaultWidth = null;

	constructor(_x, _y, _width, _height, _texture, _textureFrame = "HP_FRAME.TGA", color = [255,255,255], scaleWidth = 0.88, scaleHeight = 0.8){
		textureBackground = Texture(_x, _y, _width, _height, _textureFrame);
		texture = Texture(_x, _y+0.25*PPI(), _width, _height-0.50*PPI(), _texture);	
		draw = Draw(0,0, "100/100");
		draw.setScale(scaleWidth,scaleHeight);
		draw.color.set(color[0],color[1],color[2]);
		local dw = (8192.0/getResolution().x)*(draw.widthPx);
		draw.setPosition(_x+((_width/2)-(dw/2)),_y)
		
		type = "myBar"
		font = "";
		x = _x;
		y = _y;		
		width = _width;
		defaultWidth = _width;
		height = _height;
		offset = 0;
	}
  
	function toggle(val){
		texture.visible = val;
		textureBackground.visible = val;
		textureBackground.top();
	}
	
	function toggleAdvenced(val){
		draw.visible = val;
		draw.top();
	}
	
	function updateBar(hp,maxhp,minus = false){
		if(hp > maxhp) hp = maxhp;		

		if(minus == false){
			if(hp < 0) hp = 0;
		}	
		
		draw.text = hp+"/"+maxhp;
		
		
		if(hp < 0) hp = 0;
				
		
		local dw = (8192.0/getResolution().x)*(draw.widthPx);

		draw.setPosition(x+((width/2)-(dw/2)), y); 		
	
		local mathematic = (fabs(hp) * 100.0) / fabs(maxhp);
		local mathem3 = mathematic * defaultWidth;
		local mathem4 = (mathem3 / 100).tointeger();
		
		local size = texture.getSize();
		texture.setSize(mathem4,size.height);	
	}
	
	function barResize(_width){
		defaultWidth = width - (_width*PPI());

		texture.setSize(defaultWidth,texture.getSize().height)
		textureBackground.setSize(defaultWidth,textureBackground.getSize().height)
	}
	
	function barAlpha(_alpha){
		texture.color.a = _alpha;
		textureBackground.color.a = _alpha;
	}
	
	function setBarPosition(_x,_y){
		textureBackground.setPosition(_x,_y);
		texture.setPosition(_x, _y+0.25*PPI());
	}
	
	function getBqSize(){
		local size = textureBackground.getSize();
		return [size.width,size.height];
	}
	
	function getBqPosition(){
		local pos = textureBackground.getPosition();
		return [pos.x,pos.y];
	}	
}
