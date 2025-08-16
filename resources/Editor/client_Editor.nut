local TextEditor = {};
local Actuallines = {}

class Editor {
	timerActive = null;
	lightLetters = "";
	isOpen = false;
	Begin = 0;
	ActualLenWrite = 0;
	active = false;
	path = ""
	Selected = {edit = -1, higlight = -1};
	txt = Texture(-(25*PPI()),-(25*PPI()),200*PPI(),200*PPI(),"BIG_BAR.TGA");
	btn = MyButton2(0 * PPI(),0 * PPI(),10 * PPI(),3 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Zamknij");
	input = MyInput(11 * PPI(),0 * PPI(),22 * PPI(),3 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA", "THIN_FRAME.TGA",0,40);
	find = MyButton2(33.5 * PPI(),0 * PPI(),10 * PPI(),3 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Szukaj");
	currInput = -1;
	
	constructor(){}	

	function addData(text,id){
		local len = TextEditor.len();
		TextEditor[id] <- {object = Draw(0,0,text), line = id, rltxt = text};
		
		if(isOpen){
			showEditorData();
		}
	}
	
	function updateLine(_text,id){
		foreach(_id,_data in Actuallines){
			if(_id == id){
				TextEditor[id].rltxt = _text;
				TextEditor[id].object.text = _text;
			}
		}
	}
	
	function findText(text){
		foreach(_id,_data in TextEditor){
			if(_data.rltxt != ""){
				if(_data.rltxt.find(text)){
					Begin = _id;
					showEditorData()
					return;
				}
			}
		}
	}
	
	function getCursorInTextPos(_string){
		local sto = _string;
		local letters = {};
		local string = "";
		textSetFont("FONT_OLD_10_WHITE_HI.TGA");
		for(local i = 0; i < sto.len(); i++){
			local slice = sto.slice(i, i+1);
			local width1 = textWidth(slice);
			string += slice;
			local width2 = textWidth(string);
			letters[i] <- {id = i, start = width2, end = width1};
		}
		return letters;
	}
	
	function showEditorData(){
		local count = 0;
		Actuallines = {};
		foreach(_id,data in TextEditor){
			if(_id >= Begin){
				if(count < 45){
					count++;
					data.object.setPosition(0.5*PPI(),(2.2*PPI() * count) + 5*PPI())
					data.object.visible = true;
					data.object.top();
					Actuallines[count] <- {id = _id, line = data.line};
				}else{
					data.object.visible = false;
				}
			}else{
				data.object.visible = false;
			}
		}
	}
	
	function show(toggle, _path = ""){
		isOpen = toggle;
		Begin = 0;
		ActualLenWrite = 0;
		Selected.edit = -1;
		Selected.higlight = -1;
		active = false;
		path = _path;
		if(toggle){
			txt.visible = true;
			showEditorData();
			btn.toggle(true);
			input.realtext = "";
			input.setActive(false);
			input.updText();
			currInput = -1;
			disableAllControls(false);
			Camera.movementEnabled = false;
			setCursorVisible(true);
			setCursorPosition(8192/2, 8192/2);
			//enableEvent_Render(true);
			setFreeze(true);
			guiValidate.setOpen("EDYTOR");
			editor.input.toggle(true);
			editor.find.toggle(true);
		}else{
			btn.toggle(false);
			txt.visible = false;
			foreach(data in TextEditor){
				data.object.visible = false
			}
			input.setActive(false);
			currInput = -1;
			Actuallines.clear()
			TextEditor.clear()
			disableAllControls(true);
			Camera.movementEnabled = true;
			setCursorVisible(false);
			//enableEvent_Render(false);
			setFreeze(false);
			guiValidate.setOpen(null);
			editor.input.toggle(false);
			editor.find.toggle(false);
		}
	}
	
	function getUp(count){
		for (local i=count; i>=0; i--){
			local stop = (TextEditor[i].rltxt).tostring();
			
			if(stop.find("instance =") != null){
				print("Up: "+stop);
				return i;
			}
			
			if(stop.find("Item.Add({") != null){
				return -1;
			}
		}
		return -1;
	}
	
	function getDown(count){
		for(local i = count; i < 500000; i++){
			if(i in TextEditor){
			local stop = (TextEditor[i].rltxt).tostring();
			if(stop.find("instance =") != null){
				print("Down: "+stop)
				return i;
			}
			
			if(stop.find("})") != null){
				return -1;
			}
			}else{
				return -1;
			}
		}
		return -1;
	}
	
	function findInstance(data = null){
		local co = (data == null) ? editor.Selected.edit : data;
		local up = getUp(co)
		local down = getDown(co)
		local text = "";
		if(up != -1)
			text = TextEditor[up].rltxt;
		if(down != -1)
			text = TextEditor[down].rltxt;

		if(text != ""){
			local cs = split(text, "\"");
			
			text = cs[1].tostring();;
		}

		return text;
	}
	
	function onMouseWheel(value){
		local val = value;
		if(value == 1)
			val = -1;
		if(value == -1)
			val = 1;
	
		editor.updateBegin(val)
	}
	
	function updateBegin(value){
		Begin += value;
		
		if(Begin < 0)
			Begin = 0;
			
		if(Begin > TextEditor.len())
			Begin = TextEditor.len()
			
		showEditorData();
	}
	
	function isClick(id,cursor){
		local text = TextEditor[id].object;
		local postext = text.getPosition();
		
		if (cursor.x >= postext.x && cursor.x <= postext.x + 100 *PPI() && cursor.y >= postext.y && cursor.y <= postext.y + 2*PPI()){
			return true;
		}	
		return false;
	}
	
	function onMouseDown(mouseBtn){
		if(mouseBtn == MOUSE_BUTTONLEFT){
			if(editor.isOpen){
				local cursor = getCursorPosition();
				editor.input.setActive(false);
				editor.currInput = -1;
				if(editor.input.isClick(cursor.x,cursor.y)){	
					editor.input.setActive(true);
					editor.currInput = 1;
				}
				
				if(editor.find.isClick(cursor.x,cursor.y)){
					if(editor.input.realtext != ""){
						editor.findText(editor.input.realtext);
					}
				}
				
				foreach(id,data in Actuallines){
					if(editor.isClick(data.id,cursor)){
						local draw = TextEditor[data.id].object
						
						if(editor.Selected.edit == data.id){
							editor.setActive(false)
							if(editor.Selected.edit != -1){
								TextEditor[editor.Selected.edit].object.color.set(255,255,255);
								editor.updLight(editor.Selected.edit)
							}
							editor.ActualLenWrite = 0;
							editor.Selected.edit = -1;
						}else{
							if(editor.Selected.edit != -1){
								TextEditor[editor.Selected.edit].object.color.set(255,255,255);
								editor.updLight(editor.Selected.edit)
							}
							editor.Selected.edit = data.id;
							draw.color.set(0,255,0);
							editor.ActualLenWrite = TextEditor[editor.Selected.edit].rltxt.len();
							editor.setActive(true)					
						}
					}
				}
				
				if(editor.Selected.edit != -1){
					local test = getCursorInTextPos(TextEditor[editor.Selected.edit].object.text)
					for(local i = 0; i < test.len(); i++){
						local cursor = getCursorPosition();
						local postext = TextEditor[editor.Selected.edit].object.getPosition();
						if (cursor.x >= test[i].start + 0.5*PPI() && cursor.y >= postext.y && cursor.y <= postext.y + 2*PPI()){
							if(cursor.x <= 0.5*PPI() + test[i].start  + test[i].end){
								local test = test[i].id;
									
								editor.ActualLenWrite = test;
							}else{
								editor.ActualLenWrite = TextEditor[editor.Selected.edit].rltxt.len();
							}
						}
					}
				}
				
				if(editor.btn.isClick(cursor.x,cursor.y)){
					editor.show(false);
					local packet = Packet(PacketId.HIDEEDITOR)
					packet.send(RELIABLE);
				}
			}
		}
	}
	
	function onRender(){
		if(editor.isOpen){
			foreach(id,data in Actuallines){
				local text = TextEditor[data.id].object;
				if(editor.isClick(data.id,getCursorPosition())){		
					if(editor.Selected.edit != data.id){
						editor.Selected.higlight = data.id;
						text.color.set(166, 196, 55);
					}					
				}else{
					if(editor.Selected.edit != data.id){
						text.color.set(255, 255, 255);
					}
				}
			}
		}
	}
	
	function updLight(toggle = true){
		if(toggle == true){
			if(editor.Selected.edit != -1){
				local text = TextEditor[editor.Selected.edit].rltxt;
				local string1 = text.slice(0, editor.ActualLenWrite)
				local string2 = "";
				if(editor.ActualLenWrite != -1 && editor.ActualLenWrite != 0 && editor.ActualLenWrite < text.len()){
					string2 = text.slice(editor.ActualLenWrite,text.len())
				}else{
					string2 = text.slice(text.len(),text.len())
				}
				(TextEditor[editor.Selected.edit].object).text = string1+""+lightLetters+""+string2;
			}
		}
		if(typeof(toggle) == "integer"){
			if(toggle in TextEditor){
				local text = TextEditor[toggle].rltxt;
				(TextEditor[toggle].object).text = text;
			}
		}
	}
	
	  function setActive(val){
		if(val){
			active = val;
			if(editor.timerActive == null){
				editor.timerActive = setTimer(function(){
					if(editor.active){
						editor.lightLetter();
					}else{
						editor.lightLetters = "";
						editor.updLight();
						killTimer(editor.timerActive);
						editor.timerActive = null;
					}
				}, 350, 0);	
			}
		}else{
			active = false;
		}
	  }	
	
	  function lightLetter(){
		if(lightLetters == ""){
			lightLetters = "|";
		}else{
			lightLetters = "";
		}
		editor.updLight();
	  }	
	  
	function getAcceptLineModify(line,remove = false){
		if(editor.Selected.edit != -1){
			local string = TextEditor[editor.Selected.edit].rltxt;
			if(path.find(".nut") != null){
				local checkEqual = string.find("=");
				local checkComma = string.find(",");
				if(checkEqual == null || checkComma == null)
					return false;
				if(remove == true)
					checkComma = checkComma - 1;		
				if(line > checkEqual && line <= checkComma){
					return true;
				}
			}else if(path.find(".xml") != null){
				local checkEqual = string.find(">");
				
				local checkComma = string.find("<")+1;
				string = string.slice(string.find("<")+1,string.len())
				checkComma = string.find("<")+checkComma;

				print(line +" "+ checkEqual);
				print(line +" "+ checkComma);
					
				if(checkEqual == null || checkComma == null)
					return false;
				if(remove == true)
					checkComma = checkComma - 1;		
				if(line > checkEqual && line <= checkComma){
					return true;
				}			
			}
		}
		return false;
	}
	
	function onKeyInput(key,character){
		if(editor.isOpen){
			if(editor.currInput != -1){
				if(key == KEY_BACK){
					editor.input.delLetter(1);
				}else{
					if(character.tochar() != null)
						editor.input.addLetter(character.tochar());
				}
				editor.input.updText();
				return;
			}			
			if(editor.Selected.edit != -1){			
				if(key == KEY_RETURN){
					local string = TextEditor[editor.Selected.edit].rltxt;
					if(editor.path != "" && editor.path.find(".nut") != null){
						local fi = editor.findInstance(editor.Selected.edit);
						local it = Item.Get(fi)
						if(it != null){
							local cs = split(string, "=");
						
							local packet = Packet(PacketId.UPDATEINSERVER);
							packet.writeInt32(TextEditor[editor.Selected.edit].line);
							packet.writeString(fi);
							packet.writeString(strip(cs[0]));
							packet.writeString(cs[1]);
							packet.send(RELIABLE);
						}
					}else if(editor.path != "" && editor.path.find(".xml") != null){
						local packet = Packet(PacketId.UPDATEXML);
						packet.send(RELIABLE);
					}
					
					if(editor.path != ""){
						local packet = Packet(PacketId.SENDRENAME)
						packet.writeString(string);
						packet.writeInt32(TextEditor[editor.Selected.edit].line)
						packet.send(RELIABLE);
					}
					return
				}

				if(key == KEY_LEFT){
					local test = editor.ActualLenWrite - 1;
					if(test <= 0)
						test = 0;
						
					editor.ActualLenWrite = test;
				}
				
				if(key == KEY_RIGHT){
					local test = editor.ActualLenWrite + 1;
					if(test > TextEditor[editor.Selected.edit].object.text.len())
						test = TextEditor[editor.Selected.edit].object.text.len();
						
					editor.ActualLenWrite = test;
				}
				
				if(key == KEY_BACK){
					if(editor.getAcceptLineModify(editor.ActualLenWrite - 1, true) == true){
						local string = TextEditor[editor.Selected.edit].rltxt;
						local string2 = string.slice(0, editor.ActualLenWrite-1);
						local add = editor.ActualLenWrite;
						local string3 = string.slice((add > string.len()) ? string.len() : add , string.len());
						if(string.len() == string2.len()){
							string2 = string.slice(0, string.len()-1)
							string3 = "";
						}
						
						editor.ActualLenWrite--;
						
						TextEditor[editor.Selected.edit].object.text = string2+""+string3;
						TextEditor[editor.Selected.edit].rltxt = string2+""+string3;
						
						if(editor.ActualLenWrite > TextEditor[editor.Selected.edit].rltxt.len())
							editor.ActualLenWrite = TextEditor[editor.Selected.edit].rltxt.len();
					}
				}else{
					if(character.tochar(key) != null && character.tochar(key) != "$" && character.tochar(key) != "!" && character.tochar(key) != "=" && character.tochar(key) != "," && character.tochar(key) != "<" && character.tochar(key) != ">"){
						if(editor.getAcceptLineModify(editor.ActualLenWrite) == true){
							local text = TextEditor[editor.Selected.edit].rltxt;
							local string1 = text.slice(0, editor.ActualLenWrite)
							local string2 = "";
							if(editor.ActualLenWrite != -1 && editor.ActualLenWrite != 0 && editor.ActualLenWrite < text.len()){
								string2 = text.slice(editor.ActualLenWrite,text.len())
							}else{
								string2 = text.slice(text.len(),text.len())
							}
							(TextEditor[editor.Selected.edit].object).text = string1+""+character.tochar(key)+""+string2;
							(TextEditor[editor.Selected.edit]).rltxt = string1+""+character.tochar(key)+""+string2;
							editor.ActualLenWrite++;
						}
					}
				}
			}		
		}
	}

	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.SENDTEXT:
				editor.addData(packet.readString(),packet.readInt32());
			break;
			case PacketId.OPENEDITOR:
				editor.show(true,packet.readString());
			break;
			case PacketId.CHANGELINEAFTERSAVE:
				editor.updateLine(packet.readString(),packet.readInt32());
			break;
			case PacketId.UPDATEALLCFG:
				local type = packet.readInt8();
				local inst = packet.readString();
				local index = split(packet.readString(),",");
				local dat = [];
				foreach(_id,_data in index){
					dat.append(index[_id]);
				}
				
				if(dat.len() == 0)
					return;
				
				local value = null
				if(type == 1){
					value = packet.readInt32();
				}else{
					value = packet.readString();
				}
			
				Item.Set(inst,value,dat);		
			break;
		}
	}
}

editor <- Editor();
addEventHandler("onRender", editor.onRender.bindenv(Editor));
addEventHandler("onMouseDown", editor.onMouseDown.bindenv(Editor));
addEventHandler("onMouseWheel", editor.onMouseWheel.bindenv(Editor));
addEventHandler("onKeyInput", editor.onKeyInput.bindenv(Editor));
addEventHandler("onPacket", editor.onPacket.bindenv(Editor));
