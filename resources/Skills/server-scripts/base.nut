/*

	Developed by Retrok

*/

class Skill{	
	function Execute(pid,index,targetlist = [], timevalue = null, nolearn = false){
		if(playerController.isPlayerConnected(pid)){
			if(index in Player[pid].Skill || nolearn){
				if(!nolearn){
					local merge = Player[pid].Skill[index] - 1
					merge = (Player[pid].Skill[index] < 10) ? "0"+merge : merge
					index = index+"_"+merge
				}
				local child_params = Skills.Get(index)
				if(child_params != null){		
					if(!(index in Player[pid].SkillDelay) || time() >= Player[pid].SkillDelay[index]){
						local typefx = ("typefx" in child_params) ? child_params.typefx : null;
						local typemds = ("typemds" in child_params) ? child_params.typemds : null;
						local typeanim = ("typeanim" in child_params) ? child_params.typeanim : null;
						local cd = ("cooldown" in child_params) ? child_params.cooldown : 1;
						local usagenpc = ("usagenpc" in child_params) ? child_params.usagenpc : false;
						local usageown = ("usageown" in child_params) ? child_params.usageown : false;
						
						local duration = ("time" in child_params) ? child_params.time : null;
						if(timevalue != null)
							duration = timevalue;
						
						local repeattime = ("repeattime" in child_params) ? child_params.repeattime : duration;	
						if(timevalue != null)
							repeattime = timevalue;
						
						local targets = ("range" in child_params) ? findNearbyPlayers(getPlayerPosition(pid), child_params.range, getPlayerWorld(pid)) : [];	
						
						foreach(_id, tid2 in targetlist){
							if(targets.find(tid2) == null)
								targets.append(tid2)
						}
							

						if(typefx != null){
							local packet = Packet(PacketId.SKILL_EXECUTE_FX);
							packet.writeInt16(pid);
							packet.writeUInt8(Skills.Type.Id(index));
							foreach(pids in findNearbyPlayers(getPlayerPosition(pid), 3500, getPlayerWorld(pid))){
								packet.send(pids,RELIABLE);
							}
						}
						
						if(typemds != null)
							applyPlayerOverlay(pid, Mds.id(typemds.tostring()))	
							
						if(typeanim != null)
							playAni(pid, typeanim.tostring())	


						this.StartLoopSkillBonus(pid,index,-1,duration,repeattime);
						Console.debug("Player with id: "+pid+" use skill: "+index+" targets count: "+targets.len())
						
						
						local actionfx = ("action" in child_params && "fx" in child_params.action) ? child_params.action.fx : null;
						local actionmds = ("action" in child_params && "mds" in child_params.action) ? child_params.action.mds : null;
						local actionanim = ("action" in child_params && "anim" in child_params.action) ? child_params.action.anim : null;
						local statistic = ("action" in child_params && "statistics" in child_params.action) ? child_params.action.statistics : [];
						
						foreach(tid in targets){
							if(!usagenpc && tid >= getMaxSlots())
								continue;
								
							if(!usageown && tid == pid)
								continue;
								
							if(tid < getMaxSlots() && !playerController.isPlayerConnected(tid))
								continue;
								
							if(tid >= getMaxSlots() && !(tid in AI.List))
								continue;
								
							if(DeathManager.checkSefty(tid,pid) == true)
								continue;
						
							if(actionfx != null){
								local packet = Packet(PacketId.SKILL_EXECUTE_FX);
								packet.writeInt16(tid);
								packet.writeUInt8(Skills.Type.Id(index));
								foreach(pids in findNearbyPlayers(getPlayerPosition(tid), 3500, getPlayerWorld(tid))){
									packet.send(pids,RELIABLE);
								}
							}							
						
							if(actionmds != null)
								applyPlayerOverlay(tid, Mds.id(actionmds.tostring()))	
								
							if(actionanim != null)
								playAni(tid, actionanim.tostring())
								
							if(actionfx != null || actionmds != null || actionanim != null)
								this.StartLoopSkillBonus(tid,index,-1,duration,repeattime);

							foreach(skillid, stat in statistic){
								local name = ("name" in stat) ? stat.name : null;
								local value = ("value" in stat) ? stat.value : 0;
								local mode = ("mode" in stat) ? stat.mode : 1;
								if(name != null){
									if(name == "hit"){
										
											//hitPlayer(pid,tid)
											if(mode == 2)
												value = abs(DamageCalculation.start(pid,tid)+0.0) * (value+0.0 / 100)		
											if(tid < getMaxSlots()){
												local hp = getPlayerHealth(tid) + value;
												setPlayerHealth(tid,(hp).tointeger());
											
												Statistics.updateHealth(tid,hp)
											}else{
												AI.Behaviour.onPlayerBite(tid,pid,value.tointeger(),true)
											}
										
									}else{
										if(tid < getMaxSlots()){					
											if(name == "increaseHealth"){
												if(mode == 2)
													value = (getPlayerMaxHealth(tid) * value / 100);

												Statistics.setStatistic(tid,2,value.tointeger(),true,false)
												
											}else if(name == "increaseMana"){
												if(mode == 2)
													value = (getPlayerMaxMana(tid) * value / 100);
												
												Statistics.setStatistic(tid,3,value.tointeger(),true,false)
											}
											
											this.StartLoopSkillBonus(tid,index,skillid,duration,repeattime);
										}
									}
									//Reszta bonusów	
									Admin.debug(pid,255,255,255,"Uruchamiam: "+name+" wartoœæ: "+value+" tryb: "+mode+" trwanie(s): "+duration+" czaspomiêdzy(s): "+repeattime)									
								}
							}
						}
						if(!(index in Player[pid].SkillDelay)){
							Player[pid].SkillDelay[index] <- time() + cd
						}else{
							Player[pid].SkillDelay[index] = time() + cd
						}
					}
				}
			}else{
				sendMessageToPlayer(pid, 255, 0, 0, "Musisz siê nauczyæ najpierw tego skilla lub osi¹gn¹c odpowiedni jego poziom!","L");
			}
		}
	}
	
	function StartLoopSkillBonus(pid,index,skillid,time,repeattime){
		if(time == null)
			time = 0;
			
		if(repeattime == null)
			repeattime = 0;
		
		local packet = Packet(PacketId.SKILL_STARTBONUSLOOP);
		packet.writeUInt8(Skills.Type.Id(index));
		packet.writeInt8(skillid);
		packet.writeInt32(time);
		packet.writeInt32(repeattime);
		packet.send(pid,RELIABLE);
	}
	
	function Load(pid){
		local result = MySQL.Get("SELECT * FROM characters WHERE id = '"+ Player[pid].Uid_character +"'");
		if(result){
			if(result["skills"] != ""){
				local data = JSON.parse_ansi(result["skills"])
				
				Player[pid].Skill = data;
			}
		}
	}
	
	function Learn(pid,itemId, skip = null){
		if(playerController.isPlayerConnected(pid)){
			local it = (itemId != -1) ? Item.Get(getItemInstanceFromIndex(itemId)) : null;
			if(it != null || skip != null){
				if(("type" in it && it.type == "SCRIPTURES" && "mode" in it && it.mode == "SKILLBOOK") || skip != null){
					if(Inventory.getPlayerItemId(pid,itemId) >= 1 || skip != null){
						if(skip != null)
							itemId = skip;
							
						if(skip == null && !("learnindex" in it)){
							return;
						}
						if("learnindex" in it)
							itemId = it.learnindex
					
						if(itemId in Player[pid].Skill){
							if(Player[pid].Skill[itemId] >= Skills.Merge[itemId].len()){
								sendMessageToPlayer(pid, 255, 0, 0, "Osi¹gn¹³eœ maxymalny poziom tej umiejêtnoœci!","I");
								return
							}
						
							Player[pid].Skill[itemId] += 1
						}else{
							Player[pid].Skill[itemId] <- 1;
						}
						
						local newobj = JSON.dump_ansi(Player[pid].Skill, 2)
						MySQL.Set("UPDATE characters SET skills = '"+newobj+"' WHERE id = '"+Player[pid].Uid_character+"'");						
						
						Inventory.removePlayerItem(pid,itemId,1)
						
						Admin.debug(pid,0,255,0,"O³ jeaaa, twój poziom skilla zosta³ zwiêkszony twardzielu!");
					}
				}
			}
		}	
	}
	
	function stopAllSkillEffects(pid,skillId){
		if(playerController.isPlayerConnected(pid)){
			local child_params = Skills.Get(Skills.Type.Name(skillId))
			if(child_params != null){
				local typemds = ("typemds" in child_params) ? child_params.typemds : null;
				local typeanim = ("typeanim" in child_params) ? child_params.typeanim : null;			
				local actionmds = ("action" in child_params && "mds" in child_params.action) ? child_params.action.mds : null;
				local actionanim = ("action" in child_params && "anim" in child_params.action) ? child_params.action.anim : null;
				
				if(actionmds != null)
					removePlayerOverlay(pid, Mds.id(actionmds.tostring()))	
					
				if(typemds != null)
					removePlayerOverlay(pid, Mds.id(typemds.tostring()))	
					
				if(actionanim != null)
					stopAni(pid, actionanim.tostring())	

				if(typeanim != null)
					stopAni(pid, typeanim.tostring())						
			}
		}
	}

	function onPacket(pid,packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.SKILL_STOPEFFECT:
				this.stopAllSkillEffects(pid,packet.readInt32());
			break;
		}
	}	

}
addEventHandler("onPacket", Skill.onPacket.bindenv(Skill));