/*

	Developed by Retrok
	
*/
local Blips = {};
// Nigdy index nie może wynosić 1! nawet jeśli ustawisz 1 nie doda go, spytasz dlaczego? index 1 odpowiada za blip twojej postaci!!!
class Map {
	isOpen = false;
	Tex = Texture(0, 0, 8192, 8192, "Finito2.TGA");
	Background = Texture(0, 0, 15 * PPI(), 15 * PPI(), "BASIC_BAR.TGA")
	Data = null;
	idblip = -1;
	addblip = null;
	move = -1;
	tickInterval = time();
	
	constructor(){
		tickInterval = time();
	
		guiValidate.registerMenu("MAP",this)
	
		addblip = [
			{object = MyButton2(70*PPI(),2*PPI(),1.5 * PPI(), 1.5 * PPI(),0,"MINUS.TGA","FONT_OLD_20_WHITE_HI.TGA","1") ,r = 255, g = 0, b = 0, x = 70*PPI(), y = 2*PPI()},
			{object = MyButton2(72*PPI(),2*PPI(),1.5 * PPI(), 1.5 * PPI(),0,"MINUS.TGA","FONT_OLD_20_WHITE_HI.TGA","1") ,r = 0, g = 255, b = 0, x = 72*PPI(), y = 2*PPI()},
			{object = MyButton2(74*PPI(),2*PPI(),1.5 * PPI(), 1.5 * PPI(),0,"MINUS.TGA","FONT_OLD_20_WHITE_HI.TGA","1") ,r = 255, g = 0, b = 255, x = 74*PPI(), y = 2*PPI()}
			{object = MyButton2(70*PPI(),4.5*PPI(),1.5 * PPI(), 1.5 * PPI(),0,"MINUS.TGA","FONT_OLD_20_WHITE_HI.TGA","1") ,r = 255, g = 255, b = 0, x = 70*PPI(), y = 4.5*PPI()},
			{object = MyButton2(72*PPI(),4.5*PPI(),1.5 * PPI(), 1.5 * PPI(),0,"MINUS.TGA","FONT_OLD_20_WHITE_HI.TGA","1") ,r = 0, g = 255, b = 255, x = 72*PPI(), y = 4.5*PPI()},
			{object = MyButton2(74*PPI(),4.5*PPI(),1.5 * PPI(), 1.5 * PPI(),0,"MINUS.TGA","FONT_OLD_20_WHITE_HI.TGA","1") ,r = 255, g = 255, b = 255, x = 74*PPI(), y = 4.5*PPI()}
		]
	}
	
	function onInit(){
		setLevelCoords("V11X.ZEN", -181213, 176905, 29058, -33365.3);
	}
	
	
	function onStartPlay(){
		map.Add(heroId,0,0); // Hero !
		map.Insert(heroId,{ //Insertowanie danych do blipa!
			Text = [
				"Ty"
			],
			Blip = MyButton2(0,0,1.5 * PPI(), 1.5 * PPI(),0,"PLUS.TGA","FONT_OLD_10_WHITE_HI.TGA","1"),
			Color = [0, 255, 0],
			World = Config.StartWorld,
		});		
		
		local bList = Blip.GetAll();
		foreach(id, value in bList){
			local b1 = convert3dto2d(value.position.x,value.position.z);
			map.Add(value.index,b1.x,b1.z);
			
			local _color = ("color" in value.icon) ? value.icon.color : null;
			local _world = ("world" in value.icon) ? value.icon.world : Config.StartWorld;
			
			map.Insert(value.index,{ //Insertowanie danych do blipa!
				Text = value.text.pl,
				Blip = MyButton2(b1.x-(value.icon.offset*PPI()), b1.z,value.icon.width * PPI(), value.icon.height * PPI(),0,value.icon.txt,"FONT_OLD_10_WHITE_HI.TGA","1"),
				Color = _color,
				World = _world
			});			
		}
	}
	
	function isExist(idb){
		if(idb in Blips)
			return true;
			
		return false;
	}
	
	function GetPositionAllPlayersFromGroup(){
		if(time() >= map.tickInterval){
			local packet = Packet(PacketId.MAP_GETALLGROUPPOSITONPLAYERS);
			packet.send(RELIABLE);		
			map.tickInterval = time() + 3
		}
	}
	
	function start(toggle){
		if(toggle){
			if(getWorld() != "V11X.ZEN")
				return;
		
			isOpen = true;
			Tex.visible = true;
			Sounds.Play("OPEN_MAP");
			hud.toggle(false);
			updatePlayer(heroId);
			showBlip(true);
			Camera.movementEnabled = false;
			setCursorVisible(true);
			setCursorPosition(8192/2, 8192/2);
			//enableEvent_Render(true);
			setFreeze(true);
			Background.visible = false;
			idblip = -1;
			move = -1;
			//Background.color.a = 85;
			foreach(btn in addblip){
				btn.object.setTxtColor(btn.r,btn.g,btn.b);
				btn.object.toggleTxt(true);
			}
			guiValidate.setOpen("MAP");
			map.GetPositionAllPlayersFromGroup()
		}else{
			isOpen = false;
			Tex.visible = false;
			hud.toggle(true);
			showBlip(false);
			disableAllControls(true);
			Camera.movementEnabled = true;
			setCursorVisible(false);
			//enableEvent_Render(false);
			setFreeze(false);
			Background.visible = false;
			
			if(idblip != -1){
				foreach(_id , _value in Blips[map.idblip].data.object)
					_value.visible = false;	
			}
		
			idblip = -1;
			
			foreach(btn in addblip){
				btn.object.toggle(false);
			}
			
			if(move != -1)
				map.addblip[map.move].object.setPosition(map.begin.x,map.begin.y);
				
			move = -1;
			guiValidate.setOpen(null);
		}
	}
	
	function showBlip(toggle){
		if(toggle){
			foreach(value in Blips){
				if(getWorld() == value.data.world)
					value.data.blip.toggleTxt(true);
			}
		}else{
			foreach(value in Blips){
				value.data.blip.toggle(false);			
			}		
		}
	}
	
	function Add(id,_x,_z, _uid = -1){
		if(id in Blips)
			return;
			
		Blips[id] <- {x = _x,z = _z, data = {}, uid = _uid};
	}
	
	function Insert(id, table){
		if(!(id in Blips))
			return;
			
		if(!("Text" in table) || !("Blip" in table) || !("Color" in table))
			return;	

			
		local _data = {};
		foreach(id, tex in table.Text){
			_data[id] <- Draw(0, 0,tex);
			
		}
		
		if(table.Color != null)
			table.Blip.setTxtColor(table.Color[0], table.Color[1], table.Color[2]);
		
		if(_data.len() == 0)
			return;
			
		Blips[id].data <- {blip = table.Blip, object = _data, txt = {x = 0, z = 0, width = 0, height = 0}, world = table.World};
		
		Update(id);
	}
	
	function Update(id){
		if(!(id in Blips))
			return;
			
		if(Blips[id].data.len() == 0)
			return;
			
		local pos = Blips[id];
		
		local offset = 0.15*PPI();
		
		foreach(_id, _draw in Blips[id].data.object){
			_draw.setPosition(offset + (Blips[id].x - (_draw.width/2)), Blips[id].z + ((2+_id)*PPI()));
			_draw.color.set(226, 201, 180);
			
			if(_draw.width >= Blips[id].data.txt.width)
				Blips[id].data.txt.width = _draw.width;
		}
		Blips[id].data.txt.z = Blips[id].z + 0.5*PPI();
		Blips[id].data.txt.x = offset + (Blips[id].x - Blips[id].data.txt.width);
		Blips[id].data.txt.width = Blips[id].data.txt.width * 2;
		
		if(Blips[id].data.object.len() != 0)
			Blips[id].data.txt.height = ((2+Blips[id].data.object.len())*PPI()) + 1*PPI(); //Offset 
		
		if(map.isOpen){
			Blips[id].data.blip.toggleTxt(true);
		}
	}
	
	function Remove(id){
		if(!(id in Blips))
			return;
			
		delete Blips[id];
			
	}
	
	function updatePlayer(pid,position = null){
		local playerPosition = (position == null) ? getPlayerPosition(pid) : position;
	
		local cPos = convert3dto2d(playerPosition.x,playerPosition.z)
		if(cPos == null)
			return;
		local size = Blips[pid].data.blip.getSize()
		Blips[pid].data.blip.setPosition(cPos.x-(size[0]/2), cPos.z-(size[1]/2))
		Blips[pid].x = cPos.x-(0.15*PPI());
		Blips[pid].z = cPos.z-(0.5*PPI());
		Blips[pid].data.txt = {x = 0, z = 0, width = 0, height = 0};
		Update(pid);
	}
	
	function convert3dto2d(_x,_z){
		local data = map.Data;
		if(data == null)
			return null;
	
		_x -= data.x;
		_z -= data.y;

		_x = (_x / data.maxX.tofloat()) * 8192;
		_z = (_z / data.maxY.tofloat()) * 8192;
		
		return {x = _x, z = _z};
	}
	
	function setLevelCoords(_world, _x, _y, _width, _height){
		map.Data = {
			world = _world,
			x = _x,
			y = _y,
			width = _width,
			height = _height,
			maxX = _width - _x,
			maxY = _height - _y
		}
	}
	
	
	
	function onRender(){
		if(map != null){
			if(map.isOpen){
				local cursor = getCursorPosition();
				foreach(id , value in Blips){
					if(value.data.blip.isClick(cursor.x,cursor.y) && value.data.blip.texture != null && value.data.blip.texture.visible){ // Show
						if(map.idblip != id){
							if(map.idblip == -1){
								map.idblip = id;
								map.Background.setSize(value.data.txt.width,value.data.txt.height)
								map.Background.setPosition(value.data.txt.x,value.data.txt.z)
								map.Background.visible = true;
								foreach(_id , _value in value.data.object)
									_value.visible = true;
									
								value.data.blip.topbutton2();
							}
						}
					}
				}
				
				if(map.idblip != -1){
					if(Blips[map.idblip].data.blip.isClick(cursor.x,cursor.y) == false){ //Hide
						map.Background.visible = false;
						foreach(_id , _value in Blips[map.idblip].data.object)
							_value.visible = false;					
					
						map.idblip = -1;
					}
				}
				
				foreach(id , btn in map.addblip){ //Blipy do dodawania!!
					if(btn.object.isClick(cursor.x,cursor.y)){
						if(isMouseBtnPressed(MOUSE_BUTTONLEFT)){
							map.move = id;
						}
					}
				}
				
				if(!isMouseBtnPressed(MOUSE_BUTTONLEFT)){
					if(map.move != -1){
						//Add!
						if(map.Background.visible == false){
							local color = map.addblip[map.move].object.getTxtColor();
							
							local packet = Packet(PacketId.MAP_ADDBLIP);
							packet.writeFloat(cursor.x);
							packet.writeFloat(cursor.y);
							packet.writeInt16(color[0]);
							packet.writeInt16(color[1]);
							packet.writeInt16(color[2]);
							packet.send(RELIABLE);
						}
						//Add!
						map.addblip[map.move].object.setPosition(map.addblip[map.move].x,map.addblip[map.move].y,true)
						map.move = -1;
					}
				}else{
					if(map.move != -1){
						map.addblip[map.move].object.setPosition(cursor.x,cursor.y,true);
					}
				}
			}
		}	
	}
	
	function onMouseDown(mouseBtn){
		if(mouseBtn == MOUSE_BUTTONLEFT){
			if(map != null){
				local cursor = getCursorPosition();
				foreach(id, value in Blips){
					if(value.uid != -1){
						if(value.data.blip.isClick(cursor.x,cursor.y) && value.data.blip.texture != null && value.data.blip.texture.visible){
							local packet = Packet(PacketId.MAP_REMOVEBLIP);
							packet.writeInt32(value.uid)
							packet.send(RELIABLE);
							
							map.showBlip(false);
							if(map.idblip != -1){
								map.Background.visible = false;
								foreach(_id , _value in Blips[map.idblip].data.object)
									_value.visible = false;					
							
								map.idblip = -1;
							}
							delete Blips[id];
							map.showBlip(true);
						}
					}
				}
			}
		}
	}
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.MAP_SHOWBLIP:
				local x = packet.readFloat();
				local z = packet.readFloat();
				local color = [packet.readInt16(),packet.readInt16(),packet.readInt16()];
				local uid = packet.readInt32();
				local worldid = packet.readInt8();
			
				map.Add(uid+512,x+0.5*PPI(),z,uid); // Id, x , z;;
				map.Insert(uid+512,{ //Insertowanie danych do blipa!
					Text = [
						"Znacznik"
					],
					Blip = MyButton2(x, z,1.5 * PPI(), 1.5 * PPI(),0,"MINUS.TGA","FONT_OLD_10_WHITE_HI.TGA","1"),
					Color = color,
					World = WorldManager.get(worldid).world,
				});
				if(Player.LogedIn)
					map.showBlip(true);
			break;
			
			case PacketId.MAP_UPDATEPLAYERINMAP:
				local playerId = packet.readInt16();
				local positon = {x = packet.readFloat(), y = 0, z = packet.readFloat()};
				
				map.updatePlayer(playerId,positon)
			break;
		}
	}
}

map <- Map();
addEventHandler("onInit", map.onInit.bindenv(Map));
addEventHandler("onStartPlay", map.onStartPlay.bindenv(Map));
addEventHandler("onRender", map.onRender.bindenv(Map));
addEventHandler("onPacket", map.onPacket.bindenv(Map));
addEventHandler("onMouseDown", map.onMouseDown.bindenv(Map));

addEventHandler("onKeyDown", function(key){
	if(map != null){
        if(key == hotKeys.key_open_map){
			if(Player.LogedIn){
				if(chatInputIsOpen())
					return;
					
				if(guiValidate.getOpen() == null || guiValidate.getOpen() == "MAP"){
					(map.isOpen) ? map.start(false) : map.start(true);
				}
			}
        }
    }
});