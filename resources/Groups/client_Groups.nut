/*
 
  Developed by: Retrok
  
  // Color is saved in string format!!
*/
local GroupList = {};

class Groups {
	
	isVisible = false;
	isVisibleOptions = false;
	isVisibleDivision = false;
	selectedId = -1;
	main = null;
	tick = -1;
	keyInterval = 0;
	
	constructor(){
		keyInterval = time();
		
		GUI();
	}
	
	function GUI(){
		tick = getTickCount();
		main = {
			[0] = MyButton2(13*PPI(),14.9*PPI(),2 * PPI(), 2 * PPI(),0,"MINI_EXIT_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""), //Options Permissions..
			
			[1] = MyButton2(0,0,0,0,0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_10_WHITE_HI.TGA","Podzia³"),
			[2] = MyButton2(0,0,0,0,0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Turowy"),
			[3] = MyButton2(0,0,0,0,0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Losowy"),
			[4] = MyButton2(0,0,0,0,0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Leader"),
		} 		
	} 
	
	function List(id = null){
		if(id == null){
			return GroupList
		}else{
			if(id in GroupList)
				return GroupList[id]
		}
		return null
	}
	
	function start(toggle){
		isVisible = toggle;
		isVisibleOptions = false;
		selectedId = -1;
		
		Refresh();

		if(!toggle)
			openDivision(false)
		
		foreach(pid, object in GroupList){
			object.data.health.toggle(toggle);
			object.data.name.visible = toggle;
			object.data.rank.visible = toggle;
			object.data.level.visible = toggle;
			object.data.distance.visible = toggle;
		}
	}
	
	function openDivision(toggle){
		if(GroupList.len() == 0)
			toggle = false
	
		if(isVisibleDivision != toggle){
			isVisibleDivision = toggle
		}else{
			return;
		}
		foreach(id, data in main){
			if(id != 0){
				
				data.toggle(toggle)
				data.setColor(226, 201, 180)
			}
		}		
	}
	
	function CreateLabel(){
		local label = { 
			health = MyBar(0*PPI(), 0*PPI(), 12.75*PPI(), 1.75 * PPI(), "VENOM_LINE.TGA"),
			name = Draw(0,0,"Nickname"),
			rank = Draw(0,0,""),
			level = Draw(0,0,"Lv. 1"),
			distance = Draw(0,0,"(100m)"),
		}
		
		return label;
	}
	
	function startOptions(val){
		isVisibleOptions = val;
		foreach(id, data in main){
			if(id == 0){
				data.toggle(val)
				data.setColor(226, 201, 180)
			}
		}
			
	}
	
	function isClick(data,x,y){
		local pos = data.name.getPosition();

		local calcWidth = 10.5*PPI();
		local plusWidth = data.name.width + data.level.width + data.distance.width +(0.3*PPI());
		if(plusWidth > 10.5*PPI())
			calcWidth = plusWidth;
		if(groups.selectedId != -1)
			calcWidth = (10.5+8)*PPI();			
			
		
		local size = {height = 3.5*PPI(), width = calcWidth}
		if(x > pos.x && x < pos.x + size.width && y > pos.y && y < pos.y + size.height){
		  return true;
		}
		return false;		
	}
	
	function Add(data){
		local _PlayerId = ("PlayerId" in data) ? data.PlayerId : -1;
		
		if(_PlayerId == heroId)
			return
			
		local _Rank = ("isOwner" in data) ? data.isOwner : null;
		if(_Rank != null){
			_Rank = (_Rank == 1) ? "#" : "";
		}
		
		local _Level = ("Level" in data) ? data.Level : 1;
		local _Color = ("Color" in data) ? split(data.Color, ",") : ["255","255","255"];
		if(_Color.len() != 3)
			return;
		if(_PlayerId in GroupList)
			return;
			
		local memberlabel = clone CreateLabel();	

		foreach(_id, _data in memberlabel){
			if(!("type" in _data)){
				_data.setScale(0.88,0.8);
			
			} 
		}	
	
		memberlabel.level.color.set(0,255,0)
		memberlabel.distance.color.set(71, 143, 237)
		memberlabel.rank.color.set(0,255,0)		
		memberlabel.name.color.set(_Color[0].tointeger(), _Color[1].tointeger(), _Color[2].tointeger());
		
		GroupList[_PlayerId] <- {data = memberlabel, pid = _PlayerId, rank = _Rank, level = _Level, color = {r = _Color[0], g = _Color[1], b = _Color[2]}, slide = false};
		
		local posGP = getPlayerPosition(_PlayerId);
		insertPlayerToMap(_PlayerId,posGP.x,posGP.z)
		
		
		Refresh();
	}
	
	function insertPlayerToMap(pid,x,z,worlds = null){
		if(map.isExist(pid) == false){
			map.Add(pid,x,z);
			map.Insert(pid,{
				Text = [
					getPlayerName(pid.tointeger())
				],
				Blip = MyButton2(0,0,1 * PPI(), 1 * PPI(),0,"PLUS.TGA","FONT_OLD_10_WHITE_HI.TGA","1"),
				Color = [86, 235, 73],
				World = (worlds == null) ? Config.StartWorld : worlds,
			});	
		}
	}

	function Remove(pid){
		if(!(pid in GroupList)){
			return;
		}
		
		if(GroupList[pid].rank == "#"){
			foreach(id,data in GroupList){
				delete GroupList[id];
			}
		}else{
			delete GroupList[pid];
		}
		map.Remove(pid);
		Refresh();
	}
	
	function Update(pid,type,value){
		if(!(pid in GroupList)){
			return;
		}	
		if(!(type in GroupList[pid]))
			return;
			
		if(type == "color")
			value = split(value, ",");
			
		GroupList[pid][type] = value;
		
		Refresh()
	}
	
	function UpdateHealth(pid,hp,max_hp){
		if(pid in GroupList)
			GroupList[pid].data.health.updateBar(hp,max_hp)
	}
	
	function UpdateDistance(pid, value){
		if(value == null)
			value = "3500+"
	
		if(pid in GroupList)
			GroupList[pid].data.distance.text = "("+value+")";
	}
	
	function Refresh(){
			//gui
		foreach(pid, _data in GroupList){
			if(!("type" in _data)){
				if(getPlayerName(pid) != _data.data.name.text)
					_data.data.name.text = getPlayerName(pid);
				if(_data.rank != _data.data.rank.text)
					_data.data.rank.text = _data.rank		
				if(("Lv. "+_data.level) != _data.data.level.text)
					_data.data.level.text = "Lv. "+_data.level;					
			}
		}
		
		if(isVisible){
			foreach(pid, object in GroupList){
				if(object.data.name.visible == false){
					object.data.health.toggle(true);
					object.data.name.visible = true;
					object.data.rank.visible = true;
					object.data.level.visible = true;
					object.data.distance.visible = true;
				}
			}
		}
		
		main[1].updateMyButton2(0 * PPI(),(13+(4.5*GroupList.len())) * PPI(),13 * PPI(),2.2 * PPI(),0,"Podzia³")
		main[2].updateMyButton2(1.4 * PPI(),(15.2+(4.5*GroupList.len())) * PPI(),5 * PPI(),2 * PPI(),0,"Turowy")
		main[3].updateMyButton2(6.6 * PPI(),(15.2+(4.5*GroupList.len())) * PPI(),5 * PPI(),2 * PPI(),0,"Losowy"),
		main[4].updateMyButton2(3.7 * PPI(),(17.4+(4.5*GroupList.len())) * PPI(),5 * PPI(),2 * PPI(),0,"Leader")
			
		local count = 0;
		foreach(pid, object in GroupList){
			local widthcount = 4.5 * count; 
		
			object.data.health.setBarPosition(0,(widthcount+15)*PPI())
			object.data.name.setPosition(object.data.level.width+(0.3*PPI()),(widthcount+13.1)*PPI())
			object.data.level.setPosition(0.1*PPI(),(widthcount+13.1)*PPI())
			object.data.distance.setPosition(object.data.level.width+(0.5*PPI())+object.data.name.width+object.data.rank.width,(widthcount+12.7)*PPI())
			object.data.rank.setPosition(object.data.level.width+(0.4*PPI())+object.data.name.width,(widthcount+12.7)*PPI())
			
			count++
		}
	}
	
	function onMouseDown(mouseBtn){
		if(mouseBtn == MOUSE_BUTTONLEFT){
			if(groups != null){
				if(groups.isVisible){
					local cursor = getCursorPosition();
					if(groups.isVisibleOptions){
						foreach(pid, _data in GroupList){
							if(groups.isClick(_data.data,cursor.x,cursor.y)){
								if(groups.main[0].isClick(cursor.x,cursor.y)){ // Remove 
									local packet = Packet(PacketId.GROUP_REMOVE)
									packet.writeInt16(pid);
									packet.send(RELIABLE);
								}
							}
						}
					}
					
					if(groups.isVisibleDivision){
						foreach(id, data in groups.main){
							if(id != 0 && id != 1 && groups.isVisibleDivision){
								if(data.isClick(cursor.x,cursor.y)){
									if(groups.main[id] == groups.main[2]){// Turowy
										groups.setLoot(1)
									}else if(groups.main[id] == groups.main[3]){ // Losowy
										groups.setLoot(2)
									}else if(groups.main[id] == groups.main[4]){ // Leader
										groups.setLoot(3)
									}
								}
							}
						}
					}
				}
			}
		}
	}
	
	function checkDistance(){
		foreach(pid, _data in GroupList){
			local pos1 = getPlayerPosition(heroId);
			local pos2 = getPlayerPosition(pid);
			local distance = (getDistance2d(pos1.x, pos1.z, pos2.x, pos2.z)).tointeger();
			
			if(!isPlayerStreamed(pid))
				distance = null;
			
			UpdateDistance(pid, distance)
		}
	}
	
	function setLoot(id){
		local packet = Packet(PacketId.GROUP_SETLOOT)
		packet.writeInt8(id);
		packet.send(RELIABLE);
	}
	
    function onRender(){
		if(groups != null){
			if(groups.isVisible){
				local cursor = getCursorPosition();
				
				if(getTickCount() >= groups.tick){
					groups.tick = getTickCount() + 150;
					groups.checkDistance();
				}
				
				local _isClick = false;
				foreach(pid, _data in GroupList){
					if(groups.isClick(_data.data,cursor.x,cursor.y)){
						if(!(groups.isVisibleOptions)){
							groups.startOptions(true)
							
							local pos = _data.data.health.getPosition();
							
							groups.main[0].updateMyButton2(13*PPI(),pos[1] - (0.3*PPI()),2 * PPI(), 2 * PPI(),0,"")
							groups.main[0].toggle(true);
							
						}
						groups.selectedId = pid;
						_isClick = true;
					}
					
					if(groups.isVisibleOptions){
						if(groups.main[0].isClick(cursor.x,cursor.y)){
							if(groups.main[0].getTexture() != "MINI_EXIT.TGA"){
								groups.main[0].setTexture("MINI_EXIT.TGA");
								Sounds.Play("CHANGE_TIK");
							}	
						}else{
							groups.main[0].setTexture("MINI_EXIT_T.TGA");
						}				
					}
				}
				if(_isClick == false)
					groups.startOptions(false)
					
				foreach(id, data in groups.main){
					if(id != 0 && id != 1 && groups.isVisibleDivision){
						if(data.isClick(cursor.x,cursor.y)){
							if(data.getTexture() != "LONG_BUTTON_ON.TGA"){
								data.setTexture("LONG_BUTTON_ON.TGA");
								Sounds.Play("CHANGE_TIK");
							}							
						}else{
							data.setTexture("LONG_BUTTON_OFF.TGA");
						}
					}
				}
				
				if(isCursorVisible()){
					if(groups.isVisibleDivision == false)
						groups.openDivision(true);
				}
			}
			if(!isCursorVisible()){
				if(groups.isVisibleDivision)
					groups.openDivision(false);
			}
		}
	}
	
	
	
	function Destroy(){
		foreach(id,data in GroupList){
			if(id != heroId)
				map.Remove(id)
		}
	
		GroupList = {};
		groups.Refresh();
		groups.openDivision(false);
	}
	
	function onStartPlay(){
	
		groups.start(true);
		/*
		groups.Add({
			PlayerId = 0,
			Rank = "#",
			Color = "255,0,0",
			Level = getPlayerLevel(0),
		});
		*/
	}
	
	function onKeyDown(key){
		if(time() >= groups.keyInterval){ 
			if(isKeyPressed(hotKeys.key_interact) == true && key == hotKeys.key_invite_group){
				if(getFocusNpc() != -1){
					local packet = Packet(PacketId.GROUP_INVITE)
					packet.writeInt16(getFocusNpc());
					packet.send(RELIABLE);
					groups.keyInterval = time() + 2;
				}
			}
		}
	}
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.GROUP_ADD:
				groups.Add({PlayerId = packet.readInt16(), isOwner = packet.readInt8(), Level = packet.readInt16(), Color = packet.readString()});
			break;	
			case PacketId.GROUP_REMOVE:
				groups.Remove(packet.readInt16());
			break;
			case PacketId.GROUP_UPDATE:
				groups.Update(packet.readInt16(),packet.readString(),packet.readString());
			break;				
			case PacketId.GROUP_REFRESH:
				groups.Refresh();
			break;
			case PacketId.GROUP_DESTROY:
				groups.Destroy();
			break;
			case PacketId.SEND_HL_TO_GROUP:
				local ownergroup = packet.readInt16();
			
				Chat.addMessageWithHyperLink(255, 54, 54,"Otrzyma³eœ zaproszenie do grupy od: "+getPlayerName(ownergroup)+" kliknij w poni¿sz¹ wiadomoœæ aby zaakceptowaæ lub wpisz /grupa dolacz",{
					name = "groupjoin",
					params = [heroId],
				},"ALL")			
			break;
		}
	}
	
	function onFocusCollect(focuslist){
		if(GroupList.len() != 0){
			foreach(pid, _data in GroupList){
				local foka = focuslist.find(pid);
				if(foka != null){
					focuslist.remove(foka);
					
					//print("Remove from focus: "+pid);
				}
			}
		}
	}	
}

groups <- Groups();
addEventHandler("onStartPlay", groups.onStartPlay.bindenv(Groups));
addEventHandler("onMouseDown", groups.onMouseDown.bindenv(Groups));
addEventHandler("onRender", groups.onRender.bindenv(Groups));
addEventHandler("onPacket", groups.onPacket.bindenv(Groups));
addEventHandler("onKeyDown", groups.onKeyDown.bindenv(Groups));
addEventHandler("onFocusCollect", groups.onFocusCollect.bindenv(Groups));

eventFromHyperLink["groupjoin"] <- function(pid){
	local packet = Packet(PacketId.GROUP_JOIN)
	packet.send(RELIABLE);
}