class MyInput extends MyVirtualButton {
  active = false;
  realtext = "";
  faketext = "";
  isPassword = false;
  maxCharsReached = false;
  hashLetter = "#";
  maxLenght = 1000;
  timerActive = null;
  lightLetters = "|";
  tickLightLetters = "";
  responsive = false;
  drawPlaceholder = "";

	constructor(_x, _y, _width, _height, _offset, _font, _texture, input, max, color = [226, 201, 180], scaleWidth = 1, scaleHeight = 1){
		draw = Draw(0,0, "");
		draw.font = _font;
		draw.setScale(scaleWidth,scaleHeight);
		draw.color.set(color[0],color[1],color[2]);
	
		local dh = (8192.0/getResolution().y)*(draw.heightPx);
		draw.setPosition(input, _y+(_height/2 - dh/2));
		texture = Texture(_x-_offset, _y-_offset, _width+_offset*2, _height+_offset*2, _texture);
		maxLenght = max;
		
		type = "myInput";
		font = _font;
		x = _x;
		y = draw.getPosition().y;		
		width = _width;
		height = _height;
		offset = _offset;
	}
	
    function updateSliceText(){
        local lineWidth = 0;
		local lineCount = 1;

        local newtext = ""
		local widloc = (width+offset*2) - (3*PPI())
		for (local i = 0; i < realtext.len(); i++) {
			local letter = realtext[i].tochar();
			local letterwidth = getLetterWidth(letter)
			//print(letter+" EE "+letterwidth);
            lineWidth = lineWidth + letterwidth;
			

            if (lineWidth.tointeger() - widloc.tointeger() >= -42)
            {
				//print("Line height: "+lineWidth+" "+widloc);
				lineWidth = letterwidth;
                newtext = newtext + "\n";
				++lineCount
            }
            newtext = newtext + letter

        }
		return {lines = lineCount, text = newtext};
    }	
  
	function topinputtext(){
		texture.top();
	}

	function setTxtColor(r,g,b){
		texture.color.set(r,g,b);
	}

	function setPass(flag){
		isPassword = flag;
	}
	function setHashLetter(letter){
		hashLetter = letter;
	}
	
	function setLightLetter(text){
		lightLetters = text;
	}
	
	function setText(witch, text){
		switch(witch){
			case 0:
				realtext = text;
			break;
			case 1:
				faketext = text;	
			break;
			case 2:
				realtext = text;
				faketext = text;		
			break;
		}
	}
	
	function setPlaceholder(val){
		drawPlaceholder = val;
		
		updText();
	}
	
	function checkPlaceholder(type){
		if(type == 1){
			if(!isPlaceholderEmpty() && realtext.len() == 0){
				if(!active){
					return drawPlaceholder;
				}	
			}
			return realtext;
		}else if(type == 2){
			if(!isPlaceholderEmpty() && faketext.len() == 0){
				if(!active){
					return drawPlaceholder;
				}
			}
			return faketext;
		}
	}
	
	function isPlaceholderEmpty(){
		if(drawPlaceholder.len() >= 1)
			return false;
	
		return true;
	}
	
	function setActive(val){
		if(val){
			if(timerActive == null){
				timerActive = setTimer(function(button){
					if(button.active){
						button.lightLetter();
					}else{
						button.tickLightLetters = "";
						button.updText();
						killTimer(button.timerActive);
						button.timerActive = null;
					}
				}, 350, 0, this);	
			}
		}

		active = val;
	}
  
	function lightLetter(){
		if(tickLightLetters == ""){
			tickLightLetters = lightLetters;
		}else{
			tickLightLetters = "";
		}
		updText()
	}

	function addLetter(letter){
		if(letter != ""){
			if(realtext.len() <= maxLenght ){
				realtext += letter;

				if(letter.len() >= 2){
					for(local i = 0; i < letter.len(); i++){
						faketext += hashLetter;
					}
				}else{
					faketext += hashLetter;
				}
			}
		}
		updText()
	}

	function clearInput(){
		faketext = "";
		realtext = "";
	}

	function setLength(val){
		maxLenght = val;
	}
	
	function delLetter(count){
		if(realtext.len() > 0){
			realtext = realtext.slice(0, realtext.len() - count);
			faketext = faketext.slice(0, faketext.len() - count);
		}
		updText()
	}
	
	function updText(){
		local _realtext = checkPlaceholder(1);
		local _faketext = checkPlaceholder(2);
		local posy = y;
			if(responsive){
				local result = updateSliceText();
				_realtext = result.text
				_faketext = result.text
				if(result.lines > 1)
					posy = y - ((0.7*result.lines)*PPI())
			}

			if(isPassword == true){
				draw.text = checkPlaceholder(2) + tickLightLetters;
			}else{
				draw.text = _realtext + tickLightLetters;
			}
			local dw = (8192.0/getResolution().x)*(draw.widthPx);
			draw.setPosition(x+((width/2)-(dw/2)), posy);
	}
	
	function setResponsive(toggle){
		responsive = toggle;
	}
	
	function isActive(){
		return active;
	}
	
	function isPassword(){
		return isPassword;
	}
}
