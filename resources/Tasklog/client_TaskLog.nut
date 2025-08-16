/*

	Developed by: Retrok

*/
local TaskList = {};
local TaskListTwo = {};
local TaskListOne = {};
local TaskListSort = [];
local TaskListTwoSort = [];
local TaskListOneSort = [];

class TaskLog {
	isOpen = false;
	main = null;
	page = "main";
	pressedSlider = false;
	selectedTask = -1;
	begin = 0;
	lenLabel = 0;
	
	constructor(){
		GUI()
	}
	
	function GUI(){
		main = {
			[0] = MyStripe(79.5 * PPI(), 31.4 * PPI(), 1.7 * PPI(), 28 * PPI(), 1.39 * PPI(), 3 * PPI(), "SCROLL_FRAME.TGA", "MID_BUTTON_VERT.TGA"),
			[1] = MyButton2(79.5 * PPI(),29.2 * PPI(),1.7 * PPI(),1.7 * PPI(),0,"MINI_ARROW_TOP2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[2] = MyButton2(79.5 * PPI(),59.9 * PPI(),1.7 * PPI(),1.7 * PPI(),0,"MINI_ARROW_BOT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[3] = MyButton2(60.5 * PPI(),62 * PPI(),2 * PPI(),2 * PPI(),0,"MINI_ARROW_LEFT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
		}
	}
	
	function clear(){
		TaskList = {};
		TaskListOne = {};
		TaskListTwo = {};
		TaskListTwoSort = [];
		TaskListSort = [];
		TaskListOneSort = [];
	}
	
	function getTaskListTwo(){
		return TaskListTwo;
	}
	
	function Add(data){
		local uid = ("id" in data) ? data.id : -1;
		local dbUid = ("dbUid" in data) ? data.dbUid : -1;
		
		local id = (dbUid != -1) ? GetFreeId(("status" in data) ? data.status : null, "ONE") : GetFreeId(("status" in data) ? data.status : null, "TWO")
		
		local tittle = ("tittle" in data && "text" in data.tittle) ? data.tittle.text : "";
		local offsetTittle = ("tittle" in data && "offset" in data.tittle) ? data.tittle.offset : {}; // left, right, center
		local colorTittle = ("tittle" in data && "color" in data.tittle) ? data.tittle.color : [226, 226, 226];
		
		local description = ("description" in data && "text" in data.description) ? data.description.text : "";
		local offsetDescription = ("description" in data && "offset" in data.description) ? data.description.offset : {}; // left, right, center
		local colorDescription = ("description" in data && "color" in data.description) ? data.description.color : [226, 201, 180];
	
		local _description = [];
		foreach(ids, datas in getlenFromWidth(description,16*PPI())){
			local createText = Draw(0,0,description.slice(0, datas))
			local scale = createText.getScale();
			local calc = 0.60 - (0.04 * getResolutionScale());
			createText.setScale(0.88,0.8);
			createText.color.set(colorDescription[0], colorDescription[1], colorDescription[2])				
			_description.append(createText);
			description = description.slice(datas);
		}	
	
		local widthPin = ("pin" in data && "width" in data.pin) ? data.pin.width : 1;
		local heightPin = ("pin" in data && "height" in data.pin) ? data.pin.height : 1;
		local texturePin = ("pin" in data && "txt" in data.pin) ? data.pin.txt : "LITTLE_ROUND_FRAME2_ELITE.TGA";
		local offsetPin = ("pin" in data && "offset" in data.pin) ? data.pin.offset : {};	
		local colorPin = ("pin" in data && "color" in data.pin) ? data.pin.color : null;	
	
		local widthFotter = ("fotter" in data && "width" in data.fotter) ? data.fotter.width : 17;
		local heightFotter = ("fotter" in data && "height" in data.fotter) ? data.fotter.height : 0.3;
		local textureFotter = ("fotter" in data && "txt" in data.fotter) ? data.fotter.txt : "ENERGY_LINE.TGA";
		local offsetFotter = ("fotter" in data && "offset" in data.fotter) ? data.fotter.offset : {};		
	
		local _tittle = [];
		foreach(ids, datas in getlenFromWidth(tittle,16*PPI(),2)){
			local createText = Draw(0,0,tittle.slice(0, datas))
			createText.color.set(colorTittle[0],colorTittle[1],colorTittle[2])
			_tittle.append(createText);
			tittle = tittle.slice(datas);
		}
		
		local task = {
			id = id,
			uid = uid,
			tittleName = ("tittle" in data && "text" in data.tittle) ? data.tittle.text : "",
			tittle = {
				object = _tittle,
				offset = offsetTittle,
				color = colorTittle,
			},
			description = {
				object = _description, 
				offset = offsetDescription,
				color = colorDescription,
			},
			fotter = {
				object = Texture(0,0,widthFotter*PPI(),heightFotter*PPI(),textureFotter),
				offset = offsetFotter,
				color =  null,
			},
			pin = {
				object = Texture(0,0,widthPin*PPI(),heightPin*PPI(),texturePin),
				offset = offsetPin,
				color =  colorPin,
			},
			databaseUid = dbUid,
		};
		
		if(dbUid != -1){
			local db = dbUidInTaskLog(dbUid)
			if(db == true){
				TaskListOne[id] <- task;
				
				TaskListOneSort.append(id);
				TaskListOneSort.sort();					
			}else{
				TaskListOne[db].pin.object.file = texturePin
			}
			if(data.pin.len() == 0) delete TaskListOne[id].pin;		
			if(data.fotter.len() == 0) delete TaskListOne[id].fotter;		
			if(data.tittle.len() == 0) delete TaskListOne[id].tittle;	
			if(data.description.len() == 0) delete TaskListOne[id].description;						
		}else{
			TaskListTwo[id] <- task;
			
			TaskListTwoSort.append(id);
			TaskListTwoSort.sort();				
			
			if(data.pin.len() == 0) delete TaskListTwo[id].pin;		
			if(data.fotter.len() == 0) delete TaskListTwo[id].fotter;		
			if(data.tittle.len() == 0) delete TaskListTwo[id].tittle;	
			if(data.description.len() == 0) delete TaskListTwo[id].description;						
		}
		
		if(taskLog.page == "questLog"){
			if(taskLog.isOpen){
				taskLog.showTaskList();
			}
		}
	}
	
	function dbUidInTaskLog(isd){
		foreach(id,data in TaskListOne){
			if(data.databaseUid != -1 && data.databaseUid == isd)
				return id;
		}
		return true;
	}
	
	function GetFreeId(status,type = "ONE"){
		local i = -1;
		
		if(status == "FINISH")
			i = 1000;
			
		if(status == "FAILED")
			i = 2000;
		
		if(type == "ONE"){
			while (i in TaskListOne)
				++i;
		}else{
			while (i in TaskListTwo)
				++i;		
		}

		return i;
	}	
	
	function showPage(pag){
		begin = 0;
		lenLabel = 0;
		
		local rpos = main[0].getSliderPosition();
		main[0].setSliderPosition(rpos[0],31.75 * PPI());
				
		
		if(pag == "main"){
			main[3].toggle(false);
			
			TaskList = TaskListOne;
			TaskListSort = TaskListOneSort;
		}else{
			main[3].toggle(true);
			
			TaskList = TaskListTwo;
			TaskListSort = TaskListTwoSort;
		}
		taskLog.page = pag;
	}

	function Remove(id){
		if(id in TaskList)
			delete TaskList[id];
	}
	
	function start(val){
		begin = 0;
		isOpen = val
		for(local i = 0; i < main.len(); i++){
			main[i].toggle(val);
		}
		
		if(val){
			taskLog.showPage("main")
		}
			
		taskLog.showTaskList(val);
		
		if(val == false){
			if(selectedTask != -1)
				TaskList[selectedTask].fotter.object.color.set(255,255,255);
			
			selectedTask = -1;
			TaskListTwo = {};
			TaskListTwoSort = [];
		}
	}
	
	function showTaskList(val = true){
		local actual_id = -1;
		local countLabel = 0;
		
		foreach(_id, _idTask in TaskListSort){

			local task = TaskList[_idTask];
			
			if("tittle" in task || "pin" in task)
				actual_id++;
				
			//Pin
			if("pin" in task){
				local pinOffsetVertical = ("vertical" in task.pin.offset) ? task.pin.offset.vertical : 0;
				local pinOffsetHorizontal = ("horizontal" in task.pin.offset) ? task.pin.offset.horizontal : 0;	
				if(countLabel <= 17  && val == true){
					if(actual_id >= taskLog.begin){
						if(task.pin.color != null)
							task.pin.object.color.set(task.pin.color[0],task.pin.color[1],task.pin.color[2])					
					
						countLabel++;
						task.pin.object.visible = true;
						task.pin.object.setPosition((pinOffsetHorizontal+61.5)*PPI(),(pinOffsetVertical+((countLabel-1)*1.75)+30.4)*PPI());
					}else{
						task.pin.object.visible = false;
					}
				}else{
					task.pin.object.visible = false;
				}
			}
			//Temat
			if("tittle" in task){
				local tittleOffsetVertical = ("vertical" in task.tittle.offset) ? task.tittle.offset.vertical : 0;
				local tittleOffsetHorizontal = ("horizontal" in task.tittle.offset) ? task.tittle.offset.horizontal : 0;	
				actual_id--;
				
				local notittle = false;
				
				foreach(_id,_task in task.tittle.object){
					actual_id++
					if(countLabel <= 17 && val == true){
						if(actual_id >= taskLog.begin){
							countLabel++;
							_task.visible = true;
							notittle = true;
							_task.setPosition((tittleOffsetHorizontal+63)*PPI(),(tittleOffsetVertical+((countLabel-1)*1.75)+28.25)*PPI());
						}else{
							_task.visible = false;
						}
					}else{
						_task.visible = false;
					}
				}
				
				if(notittle == false){
					if("pin" in task)
						task.pin.object.visible = false
						
					//actual_id++;
				}
			}
			//Tekst
			if("description" in task){
				local descriptionOffsetVertical = ("vertical" in task.description.offset) ? task.description.offset.vertical : 0;
				local descriptionOffsetHorizontal = ("horizontal" in task.description.offset) ? task.description.offset.horizontal : 0;				
				foreach(_id,_task in task.description.object){
					actual_id++
					if(countLabel <= 17  && val == true){
						if(actual_id >= taskLog.begin){
							countLabel++;
							_task.visible = true;
							_task.setPosition((descriptionOffsetVertical+62)*PPI(),(descriptionOffsetHorizontal+((countLabel-1)*1.75)+28.25)*PPI());
						}else{
							_task.visible = false;
						}
					}else{
						_task.visible = false;
					}
				}
			}
			//Stopka
			if("fotter" in task){
				local fotterOffsetVertical = ("vertical" in task.fotter.offset) ? task.fotter.offset.vertical : 0;
				local fotterOffsetHorizontal = ("horizontal" in task.fotter.offset) ? task.fotter.offset.horizontal : 0;				
				actual_id++
				if(countLabel <= 17 && val == true){
						if(actual_id >= taskLog.begin){
						countLabel++;
				
						if(task.fotter.color != null)
							task.fotter.object.color.set(task.fotter.color[0],task.fotter.color[1],task.fotter.color[2])
			
						task.fotter.object.visible = true;	
						task.fotter.object.setPosition((fotterOffsetHorizontal + 62)*PPI(),(fotterOffsetVertical + ((countLabel-1)*1.75)+28.25)*PPI());
					}else{
						task.fotter.object.visible = false;
					}
				}else{
					task.fotter.object.visible = false;
				}
			}
		}	
		actual_id++;
		if(lenLabel != actual_id)
			lenLabel = actual_id;
	}
	
	function updateBeginTaskLog(){
		local rpos = main[0].getSliderPosition();
		local size = main[0].getSize();
		local pos = main[0].getPosition(); 

		local pt = ceil(((rpos[1]-pos[1])-1*PPI())/(size[1]/(lenLabel)));
		scrollTaskList(pt);		
	}
	
	function scrollTaskList(value){
		local len = lenLabel - 16;
		if(value == begin)
			return;
		
		if (len < 0) len = 0;
		
		begin = value;

		if(begin < 0){
			begin = 0;
		}else if(begin > len){
			begin = len;
		}
		
		taskLog.showTaskList();	
	}
	
	function onKeyDown(key){
		if(taskLog != null){
			if(taskLog.isOpen){
			
			}
		}
	}
	
	function onRender(){
		if(taskLog != null){
			if(taskLog.isOpen){
				local cursor = getCursorPosition();
				if(isMouseBtnPressed(MOUSE_BUTTONLEFT)){
					local size = taskLog.main[0].getSize();
					local pos = taskLog.main[0].getPosition();
					if (cursor.x >= pos[0] && cursor.x <= pos[0]+size[0] && cursor.y >= pos[1] + 1.25*PPI() && cursor.y <= pos[1]+size[1] - 2.4*PPI()){
						taskLog.pressedSlider = true;
						local rpos = taskLog.main[0].getSliderPosition();
						taskLog.main[0].setSliderPosition(rpos[0],cursor.y - 0.90*PPI());
					}
					if(taskLog.pressedSlider != false){
						if (cursor.y >= pos[1] + 1.25*PPI() && cursor.y <= pos[1]+size[1] - 2.4*PPI()){
							if(TaskList.len() != 0){
								local rpos = taskLog.main[0].getSliderPosition();
								taskLog.main[0].setSliderPosition(rpos[0],cursor.y - 0.90*PPI());
								taskLog.updateBeginTaskLog();
							}
						}
					}
				}else{
					taskLog.pressedSlider = false;
				}

				if(taskLog.main[1].isClick(cursor.x,cursor.y)){
					if(taskLog.main[1].getTexture() != "MINI_ARROW_TOP2.TGA"){
						taskLog.main[1].setTexture("MINI_ARROW_TOP2.TGA");
						Sounds.Play("CHANGE_TIK");
					}
				}else{
					taskLog.main[1].setTexture("MINI_ARROW_TOP2_T.TGA");
				}
				if(taskLog.main[2].isClick(cursor.x,cursor.y)){
					if(taskLog.main[2].getTexture() != "MINI_ARROW_BOT2.TGA"){
						taskLog.main[2].setTexture("MINI_ARROW_BOT2.TGA");
						Sounds.Play("CHANGE_TIK");
					}
				}else{
					taskLog.main[2].setTexture("MINI_ARROW_BOT2_T.TGA");
				}	
				if(taskLog.main[3].isClick(cursor.x,cursor.y)){
					if(taskLog.main[3].getTexture() != "MINI_ARROW_LEFT2.TGA"){
						taskLog.main[3].setTexture("MINI_ARROW_LEFT2.TGA");
						Sounds.Play("CHANGE_TIK");
					}
				}else{
					taskLog.main[3].setTexture("MINI_ARROW_LEFT2_T.TGA");
				}	

				local clickTaskLog = taskLog.isClickTaskLog(cursor);
				if(clickTaskLog != null){
					if(taskLog.selectedTask != -1 && taskLog.selectedTask != clickTaskLog){
						if(taskLog.selectedTask in TaskList)
							TaskList[taskLog.selectedTask].fotter.object.file = "XP_LINE.TGA";
					}
					if(taskLog.selectedTask != clickTaskLog){
						taskLog.selectedTask = clickTaskLog;
						if(taskLog.selectedTask in TaskList)
							TaskList[taskLog.selectedTask].fotter.object.file = "MANA_LINE.TGA";
					}
				}else{
					if(taskLog.selectedTask != -1){
						if(taskLog.selectedTask in TaskList)
							TaskList[taskLog.selectedTask].fotter.object.file = "XP_LINE.TGA";
					}
					taskLog.selectedTask = -1;
				}
			}
		}	
	}
	
	function isClickTaskLog(cursor){
		local bqPos = inventory.bgPaper.getPosition()
		local bqSize = inventory.bgPaper.getSize()	
		foreach(id, task in TaskList){
			if("pin" in task && "fotter" in task){
					local last = null;
					local first = null;
					if(task.fotter.object.visible == true){
							last = task.fotter.object.getPosition();
					}else{
						if("description" in task){
							foreach(_id,_task in task.description.object){
								if(_task.visible == false){
									if(last == null)
										last = _task.getPosition();
									continue;
								}
							}
						}
					}
					if(task.pin.object.visible == true){
						first = task.pin.object.getPosition();
					}else{
						if("description" in task){
							foreach(_id,_task in task.description.object){
								if(_task.visible == true){
									if(first == null)
										first = _task.getPosition();
									continue;
								}
							}
						}
				
					}
					if(first != null && last != null){
						//local last = task.fotter.object.getPosition();
						if(cursor.x > bqPos.x && cursor.x < bqPos.x + (bqSize.width - (5 * PPI())) && cursor.y > first.y && cursor.y < last.y + (1.9*PPI())){
							return id;
						}
					}
				
			}
		}
		return null;		
	}	
	
	function onMouseDown(mouseBtn){
		if(taskLog != null){
			if(taskLog.isOpen){
				if(mouseBtn == MOUSE_BUTTONLEFT){
					local cursor = getCursorPosition();	
					if(taskLog.main[1].isClick(cursor.x,cursor.y))
						onMouseWheel(0.5)
						
					if(taskLog.main[2].isClick(cursor.x,cursor.y))
						onMouseWheel(-0.5)
						
					if(taskLog.main[3].isClick(cursor.x,cursor.y)){
						if(taskLog.page != "main"){
							taskLog.showTaskList(false);
							taskLog.showPage("main")
							TaskListTwo = {};
							TaskListTwoSort = [];
							taskLog.showTaskList()
						}
					}
					
					local clickTaskLog = taskLog.isClickTaskLog(cursor);
					if(clickTaskLog != null){
						if(taskLog.page == "main"){
							local packet = Packet(PacketId.TASKLOG_LOADPAGE)
							packet.writeInt32(TaskList[clickTaskLog].databaseUid)
							packet.send(RELIABLE);
							taskLog.showTaskList(false);
							taskLog.showPage("questLog")
						}
					}
				}	
			}
		}	
	}
	
	function onMouseWheel(value){
		if(taskLog != null){
			if(taskLog.isOpen){
				if(value == 1)
					value = 0.5;
					
				if(value == -1)
					value = -0.5;
				
				if(taskLog.isOpen){
					local txtBGpos = inventory.bgTxt.getPosition();
					local txtBGsize = inventory.bgTxt.getSize();
					local cursor = getCursorPosition();
					if (cursor.x >= txtBGpos.x && cursor.x <= txtBGpos.x + txtBGsize.width && cursor.y >= txtBGpos.y && cursor.y <= txtBGpos.y + txtBGsize.height){
					
						local rpos = taskLog.main[0].getSliderPosition();
						local size = taskLog.main[0].getSize();
						local pos = taskLog.main[0].getPosition();
						local posY = rpos[1] -= (value * PPI());
						if(posY >= pos[1] + 0.2*PPI() && posY <= pos[1]+size[1] - 3.2*PPI()){
							taskLog.main[0].setSliderPosition(rpos[0],posY);
							taskLog.updateBeginTaskLog();
						}	
					}
				}			
			}
		}	
	}
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			//case PacketId.:
			//break;
		}
	}
}

taskLog <- TaskLog();
addEventHandler("onKeyDown", taskLog.onKeyDown.bindenv(TaskLog));
addEventHandler("onRender", taskLog.onRender.bindenv(TaskLog));
addEventHandler("onMouseDown", taskLog.onMouseDown.bindenv(TaskLog));
addEventHandler("onMouseWheel", taskLog.onMouseWheel.bindenv(TaskLog));
addEventHandler("onPacket", taskLog.onPacket.bindenv(TaskLog));