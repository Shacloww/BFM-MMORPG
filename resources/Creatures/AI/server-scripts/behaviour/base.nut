/*

	Developed by Retrok

*/
local PING_LIMIT = 150;

class AI_BehaviourBase {
	constructor(){}
	
	function onPlayerBite(pid,kid,_dmg, mode = false){
		if (kid < getMaxSlots() && pid >= getMaxSlots()) {
			if(pid in AI.List){
				local Npc = AI.List[pid];
				if(Npc.SensitiveType != Sensitive.UNRELATED && Npc.SensitiveType != Sensitive.PEACEFUL_WITH_GODMODE && Npc.SensitiveType != Sensitive.NEUTRAL_WITH_GODMODE && Npc.SensitiveType != Sensitive.AGRESSIVE_WITH_GODMODE){
					local accept = true;
					local preferences = AI.Data.Get(Npc.Instance);
					if(preferences != null){
						local typesync = ("typesync" in preferences) ? preferences.typesync : true;
						if(!typesync && Npc.Native != kid){
							eventValue(0);
							cancelEvent();
							return
						}
					
						if("requiredHitItem" in preferences){
							local actualUseItem = getItemInstanceFromIndex(_dmg.item_id)

							local cancelDmg = true;
							foreach(rhi_Id, rhi_Instance in preferences.requiredHitItem){
								if(actualUseItem != null && actualUseItem != ""){
									if(actualUseItem == rhi_Instance.instance)
										cancelDmg = false;
								}
							}
							if(cancelDmg != false){
								eventValue(0);	
								cancelEvent();
								return;							
							}else{
								local it = Item.Get(actualUseItem)
								if(it != null){
									if("dmg" in it){
										_dmg = it.dmg;
										eventValue(-it.dmg);
										accept = false
									}	
								}
							
							}
						}		
					}					
					if(accept){
						if(mode == false)
							_dmg = DamageCalculation.start(kid,pid);
							
						eventValue(_dmg);
						_dmg = abs(_dmg);
					}
					if(!(isPlayerDead(pid))){					
						this.Blow(kid, pid,_dmg, mode);
						local packet = Packet(PacketId.SEND_DMG);
						packet.writeInt32(pid)
						packet.writeInt32(_dmg.tointeger());
						packet.send(kid,RELIABLE);	
					}
					if(mode == false){
						if(Player[kid].Bonuses.effect.type != null && Player[kid].Bonuses.effect.value != 0 && Player[kid].Bonuses.effect.time != 0){
							local change_action = Utils.randomNumber(0,100);
							if(Player[kid].Statistics[14] > change_action){		
								Skill.Execute(kid, Player[kid].Bonuses.effect.value,[pid],Player[kid].Bonuses.effect.time, true);
							}
						}						
					}						
				}else{
					eventValue(0);
				}
			}
		}else if(pid < getMaxSlots() && kid >= getMaxSlots()){
			if(kid in AI.List){
				if(mode == false)	
					_dmg = DamageCalculation.start(kid,pid);
				
				local newhp = getPlayerHealth(pid) + _dmg;
				if(newhp <= 20){
					eventValue(0);
					//cancelEvent();
					setPlayerHealth(pid,19);
					Statistics.updateHealth(pid,19)
					
					if(Player[pid].Statistics[19] <= -300){
						experienceController.Remove(pid,5,true)	
					}else{
						experienceController.Remove(pid,1,true)					
					}
					switch(AI.List[kid].TypeAI){
						case TypeAI.HUMAN:
							if (getPlayerWeaponMode(kid) != WEAPONMODE_NONE)
								removeWeapon(kid)						
						break;
						
						case TypeAI.ANIMAL:
							AI.List[kid].Eat = 20;
							playAni(kid, "S_EAT");
						break;
						
						case TypeAI.FISH:
						
						break;
						
						case TypeAI.TREES:
						
						break;				
					}
					this.Stop(kid,false)
					
					return;
				}				
				
				eventValue(_dmg);				
			}
		}
		
	}
	
	function onPlayerRespawn(npcid){
		if(isNpc(npcid)){
			if(npcid in AI.List){
				local Npc = AI.List[npcid];
				
				Npc.Spawned = false;
				
				unspawnPlayer(npcid);
			}
		}
	}
	
	function onPlayerDead(pid,kid){
		if(isNpc(pid)){
			if(pid in AI.List){

			}
		}
	}
	
	function Start(type,npcid){	
		local preferences = AI.Data.Get(AI.GetIndex(npcid));
		if(preferences != null && npcid in AI.List){
			local Npc = AI.List[npcid];
			
			local maxdistance = Npc.Distance.max + Npc.Distance.bonus;
			
			AI.Npc.Recovery(npcid);
			
			if(AI.Npc.GetDistanceFromSpawn(Npc.SpawnPoint,npcid) > Npc.Distance.exceeding && Npc.Rider == -1){
				Npc.WeaponMode = 0
				setPlayerWeaponMode(npcid,0);
				setPlayerPosition(npcid,Npc.SpawnPoint.x,Npc.SpawnPoint.y, Npc.SpawnPoint.z)
				setPlayerAngle(npcid,Npc.SpawnPoint.angle);
				
				if(Npc.Focus != -1 && AI.Npc.GetDistance(Npc.Focus,npcid) > maxdistance)
					this.Stop(npcid);
				
				return;
			}			
			
			if(Npc.Focus != -1){
				local focusid = Npc.Focus;
				
				if(!isPlayerDead(npcid) && playerController.isPlayerConnected(focusid) && getPlayerPing(focusid) < PING_LIMIT && isPlayerSpawned(focusid) && !isPlayerDead(focusid) && !DeathManager.getPlayerWounded(focusid)){
					local distance = AI.Npc.GetDistance(focusid,npcid);
					if(distance <= maxdistance){
						local calculateddistance = Npc.Distance.min + (Npc.Distance.max / 4)					
						
						AI.Npc.Turn(npcid, focusid);
						
						if(distance < Npc.Distance.min){
							if(Npc.Move){
								this.HitCombo(npcid);
								return;
							}
						}
						
						if(Npc.Move)
							this.Run(npcid);	

							
						
						if(distance < maxdistance / 2 && !Npc.Move)
							Npc.DurationWarn = time();
						
						
						if(Npc.Distance.bonus != 0 && distance <= Npc.Distance.max) Npc.Distance.bonus = 0;
						
						if(Npc.DurationWarn != -1){
							this.Warn(npcid)	
						}else{
						
						}
						
						if(Npc.WeaponMode != 0 && Npc.Move){
							if(distance >= calculateddistance){
								if(Npc.WeaponMode == 1)
									this.WeaponSelection(npcid);
							}else if(distance <= calculateddistance){
								if(Npc.WeaponMode == 2 || Npc.WeaponMode == 3)
									this.WeaponSelection(npcid);
								
							}
							
							if(Npc.WeaponMode == 2 || Npc.WeaponMode == 3){
								this.HitDistance(npcid);
							}							
						}	
						
					}else{
						this.Stop(npcid);
					}
				}else{
					if(!isPlayerDead(npcid))
						this.Stop(npcid);
				}
			
			}else if(Npc.Focus == -1){
				AI.Routine.Start(npcid);		
				if(Npc.SensitiveType == Sensitive.AGRESSIVE || Npc.SensitiveType == Sensitive.AGRESSIVE_WITH_GODMODE){
					if(Npc.TypeAI == TypeAI.ANIMAL){
						if(Npc.Eat > 0){
							Npc.Eat = Npc.Eat - 1;
							
							playAni(npcid,"S_EAT");
							
							if(Npc.Eat == 0)
								playAni(npcid,"S_FISTRUN");
						}
					}
					foreach(pid in getStreamedPlayersByPlayer(npcid)){
						if(!isPlayerDead(npcid) && !DeathManager.getPlayerWounded(pid) && !isPlayerDead(pid)){
							local distance = AI.Npc.GetDistance(pid, npcid);
							if(distance <= Npc.Distance.max){
								Npc.Focus = pid;
								
								local warncount = ("durationwarn" in preferences) ? preferences.durationwarn : AI.DefaultWarn
								Npc.DurationWarn = time() + warncount;
								
								this.TakeFocus(npcid,Npc.Focus)
								return;
							}
						}
					}
				}
			}
		}
	}
	
	function Respawn(npcid){
		if(isNpc(npcid)){
			if(npcid in AI.List){
				local Npc = AI.List[npcid];
				local child_params = AI.Data.Get(Npc.Instance);
				if(child_params && !Npc.Spawned){
					Npc.DamageList = {};
					Npc.Health = Npc.MaxHealth;
					Npc.Mana = Npc.MaxMana;
					Npc.Focus = -1;
				
					local _native = ("typesync" in child_params) ? child_params.typesync : true
					local npcinstance = (_native) ? child_params.instance : "PC_BFM";
					
					setPlayerInstance(npcid,npcinstance);
					setPlayerStrength(npcid,200);
					setPlayerDexterity(npcid,200);		
					setPlayerMagicLevel(npcid,6);		

					setPlayerMaxMana(npcid,Npc.MaxMana);
					setPlayerMaxHealth(npcid,Npc.MaxHealth);		
					
					setPlayerHealth(npcid,Npc.Health);
					setPlayerMana(npcid,Npc.Mana);
					setPlayerWorld(npcid, Npc.World)
					setPlayerPosition(npcid, Npc.SpawnPoint.x, Npc.SpawnPoint.y, Npc.SpawnPoint.z)
					setPlayerAngle(npcid, Npc.SpawnPoint.angle)
					
					if(Npc.Visual.bodyModel != null)
						setPlayerVisual(npcid, Npc.Visual.bodyModel, Npc.Visual.bodyTxt, Npc.Visual.headModel, Npc.Visual.headTxt)
				
					if("weapon" in child_params && "meeleweapon" in child_params.weapon && getItemInstanceFromIndex(child_params.weapon.meeleweapon) != null) {equipItem(npcid, child_params.weapon.meeleweapon);}
					if("weapon" in child_params && "armor" in child_params.weapon && getItemInstanceFromIndex(child_params.weapon.armor) != null) {equipItem(npcid, child_params.weapon.armor);}
					if("weapon" in child_params && "rangedweapon" in child_params.weapon && getItemInstanceFromIndex(child_params.weapon.rangedweapon) != null) {equipItem(npcid, child_params.weapon.rangedweapon);}
					if("weapon" in child_params && "helmet" in child_params.weapon && getItemInstanceFromIndex(child_params.weapon.helmet) != null) {equipItem(npcid, child_params.weapon.helmet);}
					if("weapon" in child_params && "shield" in child_params.weapon && getItemInstanceFromIndex(child_params.weapon.shield) != null) {equipItem(npcid, child_params.weapon.shield);}
					if("weapon" in child_params && "magic" in child_params.weapon && getItemInstanceFromIndex(child_params.weapon.magic) != null) {equipItem(npcid, child_params.weapon.magic);}
							
					giveItem(npcid, "ITMI_ARROW", 1000000000000)		
					giveItem(npcid, "ITMI_BOLT", 1000000000000)	
					setPlayerSkillWeapon(npcid, WEAPON_1H, Npc.WeaponSkill.onehand);
					setPlayerSkillWeapon(npcid, WEAPON_2H, Npc.WeaponSkill.twohand);
					setPlayerSkillWeapon(npcid, WEAPON_BOW, Npc.WeaponSkill.cbow);
					setPlayerSkillWeapon(npcid, WEAPON_CBOW, Npc.WeaponSkill.bow);	
					
					MySQL.Set(format("UPDATE creatures SET health = '%d', mana = '%d', respawntime = '', recoveryhealth = '' WHERE id = '%d'", Npc.MaxHealth, Npc.MaxMana, Npc.Uid));
					
					Npc.Spawned = true;
					
					local repeatTime = ("treatment" in child_params && "repeattime" in child_params.treatment) ? child_params.treatment.repeattime : AI.RecoveryTimeRepeat;	
					
					Npc.RecoveryHealth = (Npc.TreatmentConstantly == false) ? 0 : time() + repeatTime;
					
					spawnPlayer(npcid)
				}
			}
		}	
	}
	
	function Attack(npcid){
		if(npcid in AI.List){
			local Npc = AI.List[npcid];

			local focusid = Npc.Focus;
			if(focusid == -1) return;
			local preferences = AI.Data.Get(AI.GetIndex(npcid));
			
			local delay = 1500
			
			if(getTickCount() >= Npc.CooldownAttack){
				local weaponmode = getPlayerWeaponMode(npcid);
				if(this.GetParade(npcid, getWeaponModeName(weaponmode)) == false || getTickCount() >= Npc.CooldownParade){
					switch(Npc.TypeAI){
						case TypeAI.HUMAN:
							delay = 900;
							if(weaponmode >= WEAPONMODE_1HS && weaponmode <= WEAPONMODE_2HS){
								 npcAttackMelee(npcid, focusid, (rand() % 3).tointeger(),1, true)
							}else if(weaponmode >= WEAPONMODE_BOW && weaponmode <= WEAPONMODE_CBOW){
								npcAttackRanged(npcid, focusid, true)
							}else if(weaponmode == WEAPONMODE_MAG){
								npcSpellCast(npcid, focusid, true)
							}
							
						break;
						
						case TypeAI.ANIMAL:			
							npcAttackMelee(npcid, focusid, 1, 0, true)
						break;
						
						case TypeAI.FISH:
						
						break;
						
						case TypeAI.TREES:
						
						break;				
					}
					
					local attackdelay = ("attackdelay" in preferences) ? preferences.attackdelay : delay;
					Npc.CooldownAttack = getTickCount() + attackdelay
					Npc.Attack = true;
				}
			}
		}
	}
	
	function Blow(pid,kid,dmg,mode = false){
		if(kid in AI.List){
			local Npc = AI.List[kid]
			
			local newhp = Npc.Health;
			newhp -= abs(dmg);
			
			Npc.Health = (newhp < 0) ? 0 : newhp			
			
			if(Npc.Move && newhp > 0){
				this.ParadeMove(kid,getWeaponModeName(getPlayerWeaponMode(kid)), Npc.ParadeAction)
			}
				
			MySQL.Set("UPDATE creatures SET health = '"+newhp+"' WHERE id = '"+Npc.Uid+"'");			
			
			if(!isPlayerDead(kid)){
				if(pid != -1){
					if(!(Player[pid].Uid_character in Npc.DamageList)){
						Npc.DamageList[Player[pid].Uid_character] <- {damage = dmg, name = getPlayerName(pid), uid = Player[pid].Uid_character};
					}else{
						Npc.DamageList[Player[pid].Uid_character].damage += dmg
					}
				}
			}			
			
			if(mode == true){
			if(getPlayerHealth(kid) != Npc.Health)
				setPlayerHealth(kid, Npc.Health);			
			}
			
			if(getPlayerHealth(kid) > 0){

					if(Npc.Focus == -1){
						local agr = (Npc.SensitiveType == Sensitive.AGRESSIVE || Npc.SensitiveType == Sensitive.AGRESSIVE_WITH_GODMODE) ? true : false
						
						this.RunFocus(kid,pid,agr)	
					}else if((pid != Npc.Focus && rand() % 5 == 0)){
						this.RunFocus(kid,pid,false)
					}
			}
			
			if(Npc.Health <= 0){
				AI.Npc.Drop(pid,kid);
				this.Stop(kid,true)
				Npc.RecoveryHealth = 0;
				MySQL.Set(format("UPDATE creatures SET respawntime = '%d', recoveryhealth = '' WHERE id = '%d'", time(), Npc.Uid));				
			}
		}
	}
	
	function SetFocus(index,tid,now = false){
		foreach(pid in AI.Attached){
			if(pid in AI.List){
				local Npc = AI.List[pid];
				if(typeof(index) == "string"){
					if(pid in Player[tid].UnsynchronizedNpcList){
						if(Npc.Instance == index){
							this.RunFocus(pid,tid,now)
						}
					}
				}else{
					if(Npc.Uid == index)
						this.RunFocus(pid,tid,now)
				}
			}
		}
	}	
	
	function RunFocus(pid,tid, now = false){
		if(pid in AI.List){
			local Npc = AI.List[pid];
			if(Npc.SensitiveType != Sensitive.UNRELATED && Npc.SensitiveType != Sensitive.PEACEFUL && Npc.SensitiveType != Sensitive.PEACEFUL_WITH_GODMODE){
				if(now == true){
					Npc.Distance.bonus = 10000;
					Npc.DurationWarn = time();
					Npc.Move = true;
				}
				
				AI.Npc.Attached(tid, pid)

				if(Npc.TypeAI == TypeAI.HUMAN)
					AI.Routine.Warn(pid);
			
				Npc.Focus = tid;
				this.TakeFocus(pid,tid)
				if(Npc.DurationWarn == -1){	
					Npc.DurationWarn = time();			
				}
			}			
		}	
	}
	

	
	function Run(npcid){
		if(npcid in AI.List){
			local Npc = AI.List[npcid];
			local preferences = AI.Data.Get(AI.GetIndex(npcid));
			local wm_name = getWeaponModeName(getPlayerWeaponMode(npcid))
			
			if(getPlayerAni(npcid) != "S_" + wm_name + "RUNL"){
				if(getTickCount() >= Npc.CooldownAttack){
					switch(Npc.TypeAI){
						case TypeAI.HUMAN:
							if(this.GetParade(npcid,wm_name) == false || getTickCount() >= Npc.CooldownParade){
								playAni(npcid, "S_" + wm_name + "RUNL")
							}else{
								return;
							}
						break;
						
						case TypeAI.ANIMAL:
							if(this.GetParade(npcid,wm_name) == false || getTickCount() >= Npc.CooldownParade){
								playAni(npcid, "S_FISTRUNL");
							}else{
								return;
							}
						break;
						
						case TypeAI.FISH:
						
						break;
						
						case TypeAI.TREES:
						
						break;				
					}
					if(Npc.Attack == true)
						Npc.Attack = false;	

					if(Npc.TreatmentConstantly == false && Npc.RecoveryHealth != 0)
						Npc.RecoveryHealth = 0;					
						
					Npc.Move = true;
				}
			}
		}
	}
	
	function Stop(npcid,dead = false){
		if(npcid in AI.List){
			local Npc = AI.List[npcid];
			if(Npc.Health != Npc.MaxHealth){
				if(Npc.TreatmentConstantly == false){
					if(!dead){
						Npc.RecoveryHealth = time();
					}else{
						Npc.RecoveryHealth = 0;
					}
				
					MySQL.Set("UPDATE creatures SET recoveryhealth = '"+Npc.RecoveryHealth+"' WHERE id = '"+Npc.Uid+"'");
				}
			}			
			
			if(!dead){
				if(Npc.TypeAI == TypeAI.ANIMAL)
					playAni(npcid, "S_FISTRUN");
				if(Npc.TypeAI == TypeAI.HUMAN){
					playAni(npcid, "S_RUN");
				}
			}else{
				local action = rand() % 1;
				if(action == 0){
					playAni(npcid, "T_DEAD")
				}else if(action == 1){
					playAni(npcid, "T_DEADB")
				}
				Npc.DurationWarn =  -1;
				Npc.RecoveryHealth = 0;
			}
			
			if(getPlayerWeaponMode(npcid) != WEAPONMODE_NONE){
				removeWeapon(npcid);
				Npc.WeaponMode = 0;
			}			
			
			Npc.Focus = -1;
			Npc.CooldownAttack = getTickCount();	
			Npc.Attack = false;
			Npc.Move = false;
			Npc.DurationWarn =  -1;
			Npc.CooldownParade = getTickCount();
			Npc.Distance.bonus = 0;
			Npc.Spawned = false;
		}
	}
	
	function Warn(npcid){
		if(npcid in AI.List){
			local Npc = AI.List[npcid];
		
			if(Npc.DurationWarn != -1 && time() >= Npc.DurationWarn){
				Npc.DurationWarn =  -1;
				this.Run(npcid);
			}else{
				switch(Npc.TypeAI){
					case TypeAI.HUMAN:
						AI.Routine.Warn(npcid);
					break;
					
					case TypeAI.ANIMAL:
						playAni(npcid, "T_WARN");
					break;
					
					case TypeAI.FISH:
					
					break;
					
					case TypeAI.TREES:
					
					break;				
				}
			}
		}
	}	
	
    function ParadeMove(npcid, wm_name, ca = 100) {
		if(npcid in AI.List){
			local Npc = AI.List[npcid];
			if(this.GetParade(npcid,wm_name) == false){
				
				local change_action = Utils.randomNumber(0,100);
				if (ca > change_action) {
					local action = rand() % 5;
					if(Npc.TypeAI != TypeAI.HUMAN && action < 4)
						action += 3;
					
					switch (action) {
						case 0: playAni(npcid, "T_"+wm_name+"PARADE_0");  break
						case 1: playAni(npcid, "T_"+wm_name+"PARADE_0_A2");  break
						case 2: playAni(npcid, "T_"+wm_name+"PARADE_0_A3");  break
						case 3: playAni(npcid, "T_"+wm_name+"PARADEJUMPB");  break
						case 4: playAni(npcid, "T_"+wm_name+"RUNSTRAFER"); break
						case 5: playAni(npcid, "T_"+wm_name+"RUNSTRAFEL"); break
					}
				}
				Npc.CooldownParade = getTickCount() + 25;
			}
		}
    }
	
	function GetParade(npcid,wm_name){
		if(getPlayerAni(npcid) != "T_"+wm_name+"PARADEJUMPB" && getPlayerAni(npcid) != "T_"+wm_name+"RUNSTRAFER" && getPlayerAni(npcid) != "T_"+wm_name+"RUNSTRAFEL")
			return false;
			
		return true;
	}
	
    function WeaponSelection(npcid) {
		if(npcid in AI.List){
			local Npc = AI.List[npcid];
			
			local child_params = AI.Data.Get(Npc.Instance);
			if(child_params != null){
				local equipment = ("weapon" in child_params) ? child_params.weapon : null;
				if(equipment != null && equipment.len() != 0){
					local distance = AI.Npc.GetDistance(npcid,Npc.Focus);
					local calculateddistance = Npc.Distance.min + (Npc.Distance.max / 4)
					if("meeleweapon" in equipment){ // Broñ bia³a
						if(!("rangedweapon" in equipment) || !("magic" in equipment))
							calculateddistance = Npc.Distance.max;
						if(Npc.WeaponMode != 1){
							if(distance <= calculateddistance){
								this.ensureWeapon(npcid)
								Npc.WeaponMode = 1;
								this.DrawNpcWeapon(npcid,equipment.meeleweapon, 1)
								return;
							}
						}
					}
					if("rangedweapon" in equipment){ // Broñ dystansowa
						local random = 0
						if("magic" in equipment)
							random = rand() % 1
						
						if(random == 0){
							if(Npc.WeaponMode != 2){
								if(distance >= calculateddistance){
									this.ensureWeapon(npcid)
									Npc.WeaponMode = 2;	
									this.DrawNpcWeapon(npcid,equipment.rangedweapon, 2)
									return;
								}
							}
						}
					}
					
					if("magic" in equipment){ // Broñ dystansowa
						if(Npc.WeaponMode != 3){
							if(distance >= calculateddistance){
								this.ensureWeapon(npcid)
								Npc.WeaponMode = 3;	
								this.DrawNpcWeapon(npcid,equipment.magic, 3)
								return;
							}
						}
					}					
				}
			}

		}
    }	
	
	function ensureWeapon(npcid){
		local wp = getPlayerWeaponMode(npcid);
		if(wp != WEAPONMODE_NONE)
			removeWeapon(npcid);		
		if(wp == WEAPONMODE_MAG)
			unreadySpell(npcid);	
	}
	
	function DrawNpcWeapon(npcid,weapon,type = 1){
		local item = Item.Get(weapon)
		if(item != null){
			local mode = ("mode" in item) ? item.mode : null;
			if(mode != null){
				local weaponmode = null;
				if(type == 1){
					switch(mode){
						case "1H":
							weaponmode = WEAPONMODE_1HS;
						break;
						case "2H":
							weaponmode = WEAPONMODE_2HS;
						break;
					}
				}else if(type == 2){
					switch(mode){
						case "BOW":
							weaponmode = WEAPONMODE_BOW;
						break;
						case "CBOW":
							weaponmode = WEAPONMODE_CBOW;
						break;
					}				
				}else if(type == 3){
					//if(weaponmode != null){
						readySpell(npcid, 0, 0)
						return
					//}
				}
				
				if(weaponmode != null)
					drawWeapon(npcid, weaponmode)
			}
		}	
	}
	
	function HitDistance(npcid){
		this.Attack(npcid)
	}
	
    function HitCombo(npcid) {
		local wm_name = getPlayerWeaponMode(npcid);
        if (wm_name <= WEAPONMODE_2HS) {
            local change_action = Utils.randomNumber(0,100);
			
            if (10 > change_action) {
                this.ParadeMove(npcid,getWeaponModeName(wm_name))
            } else {
                this.Attack(npcid)
            }
        } else {
            this.Attack(npcid)
        }
    }		
	
	function TakeFocus(npcid, focusid){

		WeaponSelection(npcid)

	}
	
	function onSpawnNpc(npcid){
		if(npcid in AI.List){
			playAni(npcid,"S_RUN");
			local Npc = AI.List[npcid];	
			if(Npc.Native != -1){
				stopAni(Npc.Native,"T_PRACTICEMAGIC");
				if(Player[Npc.Native].SummonMount != null){
					Mount.ride(true,Npc.Native,Player[Npc.Native].SummonMount, Npc.MdsRide);
					print(Npc.MdsRide);
					Player[Npc.Native].SummonMount = null;
				}
			}
		}
	}
}

AI.Behaviour = AI_BehaviourBase();
addEventHandler("onPlayerBite", AI.Behaviour.onPlayerBite.bindenv(AI.Behaviour));
addEventHandler("onPlayerRespawn", AI.Behaviour.onPlayerRespawn.bindenv(AI.Behaviour));
addEventHandler("onPlayerDead", AI.Behaviour.onPlayerDead.bindenv(AI.Behaviour));