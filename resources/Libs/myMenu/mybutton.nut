class MyButton extends MyVirtualButton{
	constructor(_x, _y, _offset, texture, _font, text){
		draw = Draw(x, y, text);
		draw.font = _font;
		draw.color.set(255,255,255);
		local _width = (8192.0/getResolution().x)*(draw.widthPx)+_offset*2;
		local _height = (8192.0/getResolution().y)*(draw.heightPx)+_offset*2;

		tex = Texture(_x-_offset, _y-_offset, _width, _height, texture);

		type = "myButton";
		font = _font;
		x = _x;
		y = _y;		
		width = 0;
		height = 0;
		offset = _offset;
	}
}
