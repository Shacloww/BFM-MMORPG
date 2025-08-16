/*

	Developed by Retrok 

*/

//Klawisze nad g³ow¹...
local avilableKeysAfterFocus = {}
local Cell = cell(500)
local HeadList = {};
local FocusList = {};
local HeadTick = [time(),time(),WorldTimer.totalTime]; 
local CountPlayers = 0;

class Head {
	function Add(data){
		local _name = "name" in data ? data.name : "nickname";
		local _lvl = "lvl" in data ? "Lv. "+data.lvl+" " : "";
		local _showlvl = true;
		if(_lvl == "")
			_showlvl = false;

		if(_lvl == 0)
			_lvl = "";
			
		local _id = "id" in data ? data.id : -1;
		
		if(_id == heroId)
			return;
		
		local _model = "model" in data ? data.model : "";
		local _world = "world" in data ? data.world : "V11X.ZEN";
		local _logo = "logo" in data ? data.logo : "";
		local _keys = "keylist" in data ? data.keylist : [];
		local _suffix = "suffix" in data ? data.suffix : "P"; // P = Player/NPC, O = Objekt, H = item z ziemi.
		local _distance = "distance" in data ? data.distance : 100;
		local _level = "level" in data ? data.level : 1;
		local _position = "position" in data ? data.position : {x=0,y=0,z=0};
		local _color = "color" in data ? data.color : [255,255,255];
		local _index = _suffix+"_"+_id;
		if(!(_index in HeadList)){
			HeadList[_index] <- {
				model = _model,
				world = _world,
				id = _id,
				suffix = _suffix,
				distance = _distance,
				position = _position,
				level = _level,
				afk = false,
				focus = false,
				show = false,
				keylist = _keys,
				tickdelay = time(),
				native = true,
				rows = {
					//1 Linijka...
					["row1_0"] = {object = Draw(0,0,_name+" ("+_id+")"), color = [_color[0],_color[1],_color[2]]}, //Nick
					["row1_1"] = {object = (_showlvl == false) ? null : Draw(0,0,_lvl), color = [0,255,0]}, //Level
					["row1_2"] = {object = Texture(0,0,2*PPI(),2*PPI(),_logo)}, //Logo
					["row1_3"] = {object = Draw(0,0,""), color = [0,255,0]}, //Tag
					
					//2 Linijka
					["row2_0"] = {object = (_suffix == "H") ? null : MyBar(0, 0, 9 * PPI(), 1.5 * PPI(), "HP_LINE.TGA")},
					["row2_1"] = {object = (_suffix == "H" || _suffix == "O") ? null : Texture(0,0,1.5*PPI(),1.5*PPI(),"")},
					["row2_2"] = {object = (_suffix == "H" || _suffix == "O") ? null : Texture(0,0,1.5*PPI(),1.5*PPI(),"")},
				},
				popup = {},
			}
		}
		HeadList[_index].rows["row1_3"].object.setScale(0.6,0.5)
		Cell.addToCellByPos(_position.x, _position.z, _index, true);
		return _index;
	}
	
	function setColor(index,_color){
		if(typeof(index) != "string")
			index = "P_"+index;
		
		if(index in HeadList){
			HeadList[index].rows["row1_0"].color = _color;
		}
	}
	
	function addToPopup(index,text,colors = [255,255,255], times = 10){
		if(index in HeadList){
			HeadList[index].tickdelay = time() + times;
			HeadList[index].popup = {};
		
			local message1 = "";
			local message2 = "";
		
			if(text.len() < 50){
				message1 = text;
			}else if(text.len() < 120 ){
				message1 = text.slice(0, 50);
				message2 = text.slice(50);			
			}else if(text.len() > 120){
				message1 = text.slice(0, 50);
				message2 = text.slice(50,120);			
			}
			HeadList[index].popup[0] <- Draw(0,0,message1);
			HeadList[index].popup[0].color.set(colors[0],colors[1],colors[2]);
			if(message1 != ""){
				HeadList[index].popup[1] <- Draw(0,0,message2);
				HeadList[index].popup[1].color.set(colors[0],colors[1],colors[2]);
			}
		}
	}
	
	function clearPopup(index){
		if(index in HeadList){
			if(time() >= HeadList[index].tickdelay){	
				foreach(id,dat in HeadList[index].popup){
					HeadList[index].popup[id].visible = false;
					delete HeadList[index].popup[id];
				}			
			}
		}
	}
	
	function updateKeyList(index,value){
		if(index in HeadList){
			HeadList[index].keylist = value
			if(index in avilableKeysAfterFocus && value.len() == 0){
				avilableKeysAfterFocus[index].toggle(false)
				delete avilableKeysAfterFocus[index]
			}
		}
	}
	
	function getLogo(index){
		if(index in HeadList){
			return HeadList[index].rows["row1_2"].object.file
		}		
		return null
	}
	
	function getIcon(id,index){
		if(index in HeadList){
			if(id == 1 || id == 2)
				return HeadList[index].rows["row2_"+id].object.file
		}		
		return null
	}	

	function updateNative(index,value){
		if(index in HeadList){
			local newinstance = HeadList[index].model
			if(value != -1)
				newinstance = "PC_BFM";
				
			setPlayerInstance(HeadList[index].id, newinstance);
			if(value != -1){
				local child_params = AI.Data.Get(AI.GetIndex(HeadList[index].id));
				if(child_params != null){
					local pid = HeadList[index].id;
					if("weapon" in child_params && "meeleweapon" in child_params.weapon && getItemInstanceFromIndex(child_params.weapon.meeleweapon) != null) {equipItem(pid, child_params.weapon.meeleweapon);}
					if("weapon" in child_params && "armor" in child_params.weapon && getItemInstanceFromIndex(child_params.weapon.armor) != null) {equipItem(pid, child_params.weapon.armor);}
					if("weapon" in child_params && "rangedweapon" in child_params.weapon && getItemInstanceFromIndex(child_params.weapon.rangedweapon) != null) {equipItem(pid, child_params.weapon.rangedweapon);}
					if("weapon" in child_params && "helmet" in child_params.weapon && getItemInstanceFromIndex(child_params.weapon.helmet) != null) {equipItem(pid, child_params.weapon.helmet);}
					if("weapon" in child_params && "shield" in child_params.weapon && getItemInstanceFromIndex(child_params.weapon.shield) != null) {equipItem(pid, child_params.weapon.shield);}
					if("weapon" in child_params && "magic" in child_params.weapon && getItemInstanceFromIndex(child_params.weapon.magic) != null) {equipItem(pid, child_params.weapon.magic);}			
				}				
			}
		
			HeadList[index].native = value
		}
	}

	function getNative(index){
		if(typeof(index) != "string")
			index = "P_"+index;	
			
		if(index in HeadList)
			return HeadList[index].native
		
		return true;
	}
	
	function updateTag(index,value){
		if(index in HeadList)
			HeadList[index].rows["row1_3"].object.text = value
	}	
	
	function updateNickname(index,value){
		if(index in HeadList)
			HeadList[index].rows["row1_0"].object.text = value
	}
	
	function updateLevel(index,value){
		if(index in HeadList){
			HeadList[index].level = value;
			HeadList[index].rows["row1_1"].object.text = "Lv. "+value+" "
		}
	} 
	
	function updateHerb(index,value){
		if(index in HeadList){
			HeadList[index].rows["row1_2"].object.file = value;
		}
	} 	
	
	function updateIcon(id,index,value){
		if(index in HeadList){
			if(id == 1 || id == 2)
				HeadList[index].rows["row2_"+id].object.file = value;
		}
	} 		
	
	function updateHealthBar(index,hp,max_hp){
		if(index in HeadList){	
			HeadList[index].rows["row2_0"].object.updateBar(hp,max_hp)
		}
	}
	
	function updatePosition(index,pos){
		if(index in HeadList){
			local pp = HeadList[index];
			Cell.removeFromCell(Cell.getIndexByPos(pp.position.x, pp.position.z), index)
			pp.position.x = pos.x
			pp.position.y = pos.y
			pp.position.z = pos.z
			Cell.addToCellByPos(pos.x, pos.z, index, true);				
		}
	}
	
	function getHead(index){
		if(index in HeadList)
			return HeadList[index];
		
		return null;
	}
	
	
	function Remove(index){	
		if(index in HeadList)
			delete HeadList[index];
		
			
		if(index in FocusList)
			delete FocusList[index]
	}
	
	function onFocusCollect(){
		if(time() >= HeadTick[0]){
			local pos = getPlayerPosition(heroId);
			local list = FocusList;
			local newList = {};
			foreach(_id, name in Cell.getAdjacentCells(pos.x, pos.z, 1)){
				local mountid = _id
				if(_id in HeadList){
					local headid = (_id in HeadList && "id" in HeadList[_id]) ? HeadList[_id].id : -1
					if(headid != -1){
						if(HeadList[_id].suffix == "P" && getPlayerInstance(headid) == "PC_BFM")
							continue;
						
						if(mount.isCreatureRide(headid))
							continue;
					}
				
					if(_id in list){
						delete list[_id];
					}
						newList[_id] <- _id;
				}
			}
			
			local focus = "P_"+getFocusNpc()
			if(getFocusNpc() != -1 && !(focus in newList) && !mount.isCreatureRide(getFocusNpc()) && getPlayerInstance(getFocusNpc()) != "PC_BFM")
				newList[focus] <- focus;
			
			if(guiValidate.getOpen() == null){	
				foreach(_id, data in list){
					Head.hide(_id)
				}
				FocusList = newList;
			}else{
				foreach(_id, data in newList){
					Head.hide(_id)
				}
				FocusList = {};
			}
			
			//HeadTick[0] = time() + 1;
		}
	}
	
	function hide(id){
		if(!(id in HeadList))
			return;
			
		foreach(_id,_dat in HeadList[id].rows){
			if(_dat.object != null){
				if("type" in _dat.object){
					_dat.object.toggle(false);
				}else{
					_dat.object.visible = false;
				}
			}
		}
		foreach(_id,_dat in HeadList[id].popup){
				HeadList[id].popup[_id].visible = false;
		}
	}
	
	function showAvilableKeys(index,toggle){
		local hed = HeadList[index];
		if(toggle){
			if(guiValidate.getOpen() != null){
				if(index in avilableKeysAfterFocus)
					avilableKeysAfterFocus[index].toggle(false);
				return;
			}		
		
			if(hed.focus)
				return;
				
			if(!(index in avilableKeysAfterFocus) && hed.keylist.len() != 0){
				avilableKeysAfterFocus[index] <- MyButton2(0,0,6 * PPI(),2 * PPI(),0,"LONG_BUTTON.TGA","FONT_OLD_10_WHITE_HI.TGA","");
				if(hed.suffix == "H")
					avilableKeysAfterFocus[index].setColor(124, 214, 17);
			}
				
			foreach(_id,dat in hed.keylist){
				local www = " | ";
				if(_id == 0)
					www = "";
				
				avilableKeysAfterFocus[index].Update(avilableKeysAfterFocus[index].getText()+""+www+""+dat) 
				avilableKeysAfterFocus[index].setAlphaTxt(0);
			}
		
			hed.focus = true;
		}else{
			if(!(hed.focus))
				return;		 
		
			if(index in avilableKeysAfterFocus){
				avilableKeysAfterFocus[index].toggle(false);
				
				delete avilableKeysAfterFocus[index];
			}
			hed.focus = false;
		}
	}

	function getTargetPosition(suf,id){
		switch(suf){
			case "P": // Gracze
				if(isPlayerStreamed(id)){
					local pos = getPlayerPosition(id);
					return pos;
				}
			break;
			case "O": //Obiekty
				local vob = _Vob.Get(id)
				if(vob != false){
					return vob.object.getPosition();
				}					
			break;
			case "H": //Roœliny
				local herb = ItemGround.Get(id)
				if(herb != null){
					return herb.ig.getPosition();
				}				
			break;
		}
		return null;
	}
	
	function getTargetHealth(suf,id){
		switch(suf){
			case "P": // Gracze
				if(isPlayerStreamed(id)){
					return {hp = getPlayerHealth(id), maxhp = getPlayerMaxHealth(id)};
				}
			break;
			case "O": //Obiekty
				local ore = Ores.Get(id)
				if(ore != false){
					return {hp = ore.health, maxhp = configOres[ore.index].maxhealth};
				}
			break;
			case "H": //Roœliny
				
			break;
		}	
		return null;
	}

	function onRender(){
		if(!(Player.LogedIn))
			return;	
	
		this.onFocusCollect()
		
		if(time() >= HeadTick[1]){
			foreach(pid, data in PlayerSpawnList){
				local pos = getPlayerPosition(pid);
				Head.updatePosition("P_"+pid,pos)
			}
			HeadTick[1] = time() + 0;
		}
		if(WorldTimer.totalTime >= HeadTick[2]){
			foreach(_id,dat in FocusList){
				local pos = getPlayerPosition(heroId);
				local pos_X = -100000;
				local pos_Y = -100000;
				
				if(!(_id in HeadList))
					continue;
				
				local hed = HeadList[_id];
				
				if(hed.suffix == "P"){
					if(!(hed.id in PlayerSpawnList)){
						Head.updatePosition("P_"+hed.id,{x= -26765, y = 6322, z = 47082})
						//continue;
					}
				}				
				
				this.clearPopup(_id);

				local nick = hed.rows["row1_0"].object;
				local level = hed.rows["row1_1"].object;
				local logo = hed.rows["row1_2"].object;
				local tag = hed.rows["row1_3"].object;
				if(logo.file == "")
					logo = null;
					
				if(hed.id >= getMaxSlots())
					AI.Fiting.Match(hed.id)	
				
				local health = hed.rows["row2_0"].object;
				local icon1 = hed.rows["row2_1"].object;
				if(icon1 != null && icon1.file == "")
					icon1 = null;
				
				local icon2 = hed.rows["row2_2"].object;
				if(icon2 != null && icon2.file == "")
					icon2 = null;	

				if(tag.text != ""){
					if(Faction.checkWarStatus(tag.text)){
						if(icon1 == null)
							Head.updateIcon(1,_id,"FIGHT.TGA")						
					}else{
						if(icon1 != null)
							Head.updateIcon(1,_id,"")
					}
				}
				
				local targetPos = getTargetPosition(hed.suffix,hed.id)
				if(targetPos != null){	
				
					local posScreen = Camera.project(targetPos.x, targetPos.y + getHeightObject(hed.model) + 25 /* offset */,  targetPos.z)
					if(posScreen){
						pos_X = anx(posScreen.width);
						pos_Y = any(posScreen.height);
					}else{
					}
					
					local dist = getDistance2d(targetPos.x, targetPos.z, pos.x, pos.z);
					
					local visil = 0;
					if(avilableKeysAfterFocus.len() != 0){
						if(_id in avilableKeysAfterFocus){
							local data = avilableKeysAfterFocus[_id];
							avilableKeysAfterFocus[_id].updateMyButton2(pos_X-(data.draw.width/2) - (1 * PPI()),pos_Y - 6.5*PPI(),data.draw.width + (2 * PPI()),2 * PPI(),0,data.draw.text)
							avilableKeysAfterFocus[_id].toggle(true);
							avilableKeysAfterFocus[_id].setAlphaTxt(0);
							visil = 4*PPI();
						}
					}						
					
					local count = (hed.popup.len() == 1) ? 5 : 7.5;
					if(hed.popup.len() != 0){
						if(guiValidate.getOpen() == null){
							hed.popup[0].setPosition(pos_X - (hed.popup[0].width/2),(pos_Y - count*PPI()) - visil);
							//hed.popup[0].visible = true;
							if(hed.popup.len() >= 2){
								count = 5;
								hed.popup[1].setPosition(pos_X - (hed.popup[1].width/2),(pos_Y - count*PPI()) - visil);
								//hed.popup[1].visible = true;
							}
						}else{
							this.clearPopup(_id);
						}
					}					
					
					local position = Camera.getPosition()
					local angle = getVectorAngle(position.x, position.z, targetPos.x, targetPos.z);
					local direction = Vec3(sin(angle * PI / 180.0),targetPos.y,cos(angle * PI / 180.0))
					local report = GameWorld.traceRayNearestHit(Vec3(position.x, position.y-30, position.z), Vec3(direction.x*2000.0,direction.y,direction.z*2000.0), TRACERAY_STAT_POLY | TRACERAY_POLY_NORMAL | TRACERAY_STAT_PORTALS | TRACERAY_VOB_IGNORE_NO_CD_DYN | TRACERAY_POLY_2SIDED | TRACERAY_POLY_TEST_WATER)
					if(hed.suffix == "H")
						report = false;

					local angle2 = angle - getPlayerAngle(heroId);
					if(dist <= 400 && angle2 >= -50 && angle2 <= 50){
						if(hed.keylist.len() != 0){
							if((getFocusNpc() != -1 && getFocusNpc() == hed.id) || Ores.getOreFocus() == hed.id || ItemGround.getGreaterFocus() == hed.id || ItemGround.getCloserFocus() == hed.id){
								showAvilableKeys(_id,true)
							}else{
								showAvilableKeys(_id,false)
							}
						}
					}else{
						if(hed.keylist.len() != 0)
							showAvilableKeys(_id,false)
						if(health != null)
							health.barAlpha(50);
						if(tag != null)
							tag.color.a = 50
							
						nick.color.a = 50
						if(level != null)
							level.color.a = 50		
						if(icon1 != null)
							icon1.color.a = 50
						if(icon2 != null)
							icon2.color.a = 50									
					}
					if((getFocusNpc() != -1 && getFocusNpc() == hed.id) || Ores.getOreFocus() == hed.id || ItemGround.getGreaterFocus() == hed.id || ItemGround.getCloserFocus() == hed.id){

						
						if(health != null)
							health.barAlpha(255);
						if(tag != null)
							tag.color.a = 255						
						nick.color.a = 255
						if(level != null)
							level.color.a = 255
						if(icon1 != null)
							icon1.color.a = 255
						if(icon2 != null)
							icon2.color.a = 255								
						
					}else{
						if(nick.color.a != 50){
							if(hed.keylist.len() != 0)
								showAvilableKeys(_id,false)
							if(health != null)
								health.barAlpha(50);
							nick.color.a = 50							
							if(tag != null)
								tag.color.a = 50					
							if(level != null)
								level.color.a = 50
							if(icon1 != null)
								icon1.color.a = 50
							if(icon2 != null)
								icon2.color.a = 50
						}
					}
					
					if(dist >= 400)
						Head.clearPopup("P_"+hed.id);				
					
					local bonusdist = 0;
					local weapon = getPlayerWeaponMode(heroId);
					if(weapon == 5 || weapon == 6 || weapon == 7)
						bonusdist = 350;

					local isShow = false;
					
					foreach(_id,_dat in HeadList[_id].rows){
						if(_dat.object != null){
							if("type" in _dat.object){
								if(hed.suffix == "P" && !isPlayerStreamed(hed.id)){
									_dat.object.toggle(false);
									
									continue;
								}
							
								if(dist > hed.distance + bonusdist){ 
									_dat.object.toggle(false);
								}else{
									if(report){
										_dat.object.toggle(false);
									}else{
										_dat.object.toggle(true);
										isShow = true;
									}
								}
								
								if(getFocusNpc() == hed.id || Ores.getOreFocus() == hed.id){
									_dat.object.toggle(true);
									isShow = true;
								}
									
							}else{
								if(hed.suffix == "P" && !isPlayerStreamed(hed.id)){
									_dat.object.visible = false;
								
									continue;
								}							
							
								if(dist > hed.distance + bonusdist){ 
									_dat.object.visible = false;
								}else{
									if(report){
										_dat.object.visible = false;
									}else{
										_dat.object.visible = true;
										isShow = true;
									}
								}
								
								if(getFocusNpc() == hed.id || Ores.getOreFocus() == hed.id){
									_dat.object.visible = true;
									isShow = true;
								}
							}
							
							if("color" in _dat){
								_dat.object.color.r = _dat.color[0];
								_dat.object.color.g = _dat.color[1];
								_dat.object.color.b = _dat.color[2];
							
							}
						}
					}
					
					if(isShow && !hed.show){
						hed.show = true;
					}else if(!isShow && hed.show){
						hed.show = false
					}
					
					if(hed.show){
						if(level != null){
							level.setPosition(pos_X - (level.width) - (nick.width/2) + (level.width/2),pos_Y);
							if(level.text != ""){
								nick.setPosition(pos_X - (nick.width/2) + (level.width/2),pos_Y);
							}else{
								nick.setPosition(pos_X - (nick.width/2),pos_Y);
							}
						}else{
							nick.setPosition(pos_X - (nick.width/2),pos_Y);
						}
						
						if(logo != null){
							local nickpos = nick.getPosition()
						
							logo.setPosition(nickpos.x + nick.width + (0.4*PPI()),pos_Y - 0.5*PPI());
							tag.setPosition(nickpos.x + nick.width + (tag.width / 2) - (0.4*PPI()),pos_Y + 2*PPI());
						}
						
						if(health != null){
							health.barResize(dist / 500);	
							health.setBarPosition(pos_X - (health.getBqSize()[0]/2),pos_Y - 3*PPI())
						}
						
						if(icon1 != null || icon2 != null){
							local healthPos = health.getBqPosition()
							if(icon1 != null){
								local icon1Size = icon1.getSize();
								icon1.setPosition(healthPos[0] - icon1Size.width - (0.5*PPI()),pos_Y - 3*PPI());
							}
							if(icon2 != null){
								local icon2Size = icon2.getSize();
								icon2.setPosition((healthPos[0] + health.getBqSize()[0]) + (0.4*PPI()),pos_Y - 3*PPI());
							}
						}
						
						if(health != null){
							local hel = getTargetHealth(hed.suffix,hed.id);
							if(hel != null && hel.hp != 0 && hel.maxhp == 0)
								hel.maxhp = hel.hp;		
							if(hel != null && hel.maxhp != 0)
								this.updateHealthBar(_id,hel.hp,hel.maxhp);								
						}							
	
						foreach(_ids,_dats in HeadList[_id].popup)
							HeadList[_id].popup[_ids].visible = true;	
					}else{
						foreach(_ids,_dats in HeadList[_id].popup)
							HeadList[_id].popup[_ids].visible = false;					
					}
					//HeadTick[2] = WorldTimer.totalTime + this.frameCooldowner();
				}
			}
		}
	}
	
	function frameCooldowner(){
		local fps = getFpsRate();
		
		if(fps >= 0 && fps <= 50)
			return 15;
			
		if(fps > 50 && fps <= 100)
			return 10;

		if(fps > 100 && fps <= 150)
			return 5;
			
		if(fps > 150 && fps <= 200)
			return 2;
			
		return 1;
	}
	
	
	function onPlayerChangeNickname(pid,name){
		local index = "P_"+pid;
		if(index in HeadList){
			if(name.find("_uId_") != null && pid >= getMaxSlots())
				return;
			
			this.updateNickname(index,name+" ("+pid+")")
		}
	}
}
addEventHandler("onRender", Head.onRender.bindenv(Head));
addEventHandler("onPlayerChangeNickname", Head.onPlayerChangeNickname.bindenv(Head));
//addEventHandler("onFocusCollect", Head.onFocusCollect.bindenv(Head));


function getPlayerLevel(index){
	index = "P_"+index;
	if(index in HeadList){
		return HeadList[index].level;
	}
}