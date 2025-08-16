/*

	Developed by: Retrok

*/

class AI_Npc {
	constructor(){}

	function Run(nid/* npcid */){
		if(getStreamedPlayersByPlayer(nid).len() == 0){ if(nid in AI.Attached){ delete AI.Attached[nid]; return; } }
	
		local type_AI = (AI.Data.Get(AI.GetIndex(nid)) != null) ? AI.Data.Get(AI.GetIndex(nid)).type : null; 		
		if(!(nid in AI.List) || type_AI == null)
			return;

		AI.Behaviour.Start(this.GetTypeAI(type_AI),nid);
	}

	function Create(obj){
		local index = ("Index" in obj) ? obj.Index : null
		local id = ("Id" in obj) ? obj.Id : -1

		local child_params = AI.Data.Get(index);
		if(child_params != null){
			local reload = (!("Reload" in obj)) ? false : obj.Reload;
			
			local data = (!reload) ? clone AI.Structure() : null;
		
			if(data == null)
				data = (id in AI.List && id != -1) ? AI.List[id] : data;
			
			if(data == null){
				if(!(id in AI.List)) Console.debug("Npc id: "+id+" does not exist in AI.List");
				if(id == -1) Console.debug("Parameter Id in object does not exist");
				return;
			}else{
				if(!("DatabaseUid" in obj))
					obj.DatabaseUid <- null;
					
				if(obj.DatabaseUid == null){
					Console.debug("Npc: "+index+" does not have database id");
					return;
				}
				local npc = (!reload) ? createNpc(index+"_uId_0", child_params.instance) : AI.List[id].object;
				if (npc == -1) { Console.debug((reload) ? "Cannot reload npc id: "+id : "Cannot create npc <databaseid> "+obj.DatabaseUid+" in (createNpc)"); return; }
				
				data.Instance = (index != null) ? index : "PC_HERO";
				data.Uid = (obj.DatabaseUid == "random") ? npc + getLastMobId() : obj.DatabaseUid;	
				
				data.Id = npc;
				data.Guild = ("guild" in child_params) ? child_params.guild : null;
				data.Group = ("group" in child_params) ? child_params.group : "ANIMAL";
				data.ParadeAction = ("paradeaction" in child_params) ? child_params.paradeaction : 30;
				
				data.SensitiveType = GetTypeSensitive(index);
				
				if(data.SensitiveType == Sensitive.UNRELATED)
					Console.debug("Npc: "+index+" is ungrouped sensitive (aggressive, immortal, peaceful)");
				
				
				data.TypeAI = ("type" in child_params) ? this.GetTypeAI(child_params.type) : null;
				
				data.TreatmentConstantly = ("treatmentconstantly" in child_params) ? child_params.treatmentconstantly : false;

				if("Position" in obj)
					data.SpawnPoint = obj.Position;
					
				if("World" in obj)
					data.World = obj.World;
					
				if("MdsRide" in obj)
					data.MdsRide = obj.MdsRide;					
	
				if("mindistance" in child_params) data.Distance.min = child_params.mindistance;			
				if("maxdistance" in child_params) data.Distance.max = child_params.maxdistance;				
				if("exceedingdistance" in child_params) data.Distance.exceeding = child_params.exceedingdistance; 	
				
				if("respawn" in child_params) data.RespawnTime = child_params.respawn;				
				
				data.MaxMana = ("mana" in child_params) ? child_params.mana : data.MaxMana
				setPlayerMaxMana(npc,data.MaxMana);				
				
				data.MaxHealth = ("health" in child_params) ? child_params.health : data.MaxHealth
				setPlayerMaxHealth(npc,data.MaxHealth);				
				
				data.Health = ("Health" in obj) ? obj.Health : child_params.health;
				setPlayerHealth(npc,data.Health);
				
				if(data.Health > data.MaxHealth)
					MySQL.Set("UPDATE creatures SET health = '"+data.MaxHealth+"' WHERE id = '"+data.Uid+"'");
					
				if(data.Mana > data.MaxMana)
					MySQL.Set("UPDATE creatures SET mana = '"+data.MaxMana+"' WHERE id = '"+data.Uid+"'");					
				
				data.Mana = ("Mana" in obj) ? obj.Mana : child_params.mana; // Punkty zdrowia stworzenia
				setPlayerMana(npc,data.Mana)
				
				setPlayerStrength(npc,200);
				setPlayerDexterity(npc,200);
				setPlayerMagicLevel(npc,6);		
				if("weaponskill" in child_params){
					data.WeaponSkill = {
						onehand = ("onehand" in child_params.weaponskill) ? child_params.weaponskill.onehand : 10, 
						twohand = ("twohand" in child_params.weaponskill) ? child_params.weaponskill.twohand : 10, 
						cbow = ("cbow" in child_params.weaponskill) ? child_params.weaponskill.cbow : 10, 
						bow = ("bow" in child_params.weaponskill) ? child_params.weaponskill.bow : 10, 
					};
				}				
				
				

				setPlayerName(npc,child_params.uid+"_uId_"+data.Uid);
				setPlayerWorld(npc, data.World)
				setPlayerPosition(npc, data.SpawnPoint.x, data.SpawnPoint.y, data.SpawnPoint.z)
				setPlayerAngle(npc, data.SpawnPoint.angle)
				
				if("visual" in child_params && "bodymodel" in child_params.visual && "bodytexture" in child_params.visual && "headmodel" in child_params.visual && "headtexture" in child_params.visual)
					data.Visual = {bodyModel = child_params.visual.bodymodel, bodyTxt = child_params.visual.bodytexture, headModel = child_params.visual.headmodel, headTxt = child_params.visual.headtexture};
		
				if("Visual" in obj && obj.Visual != null)
					data.Visual = obj.Visual;
				
				if(data.Visual.bodyModel != null)
					setPlayerVisual(npc, data.Visual.bodyModel, data.Visual.bodyTxt, data.Visual.headModel, data.Visual.headTxt)
					
				if("damage" in child_params){
					data.Damage = {
						meele_edge = ("meele" in child_params.damage && "edgetype" in  child_params.damage.meele && "value" in child_params.damage.meele) ? child_params.damage.meele.edgetype : "null",
						meeleweapon_edge = ("meeleweapon" in child_params.damage && "edgetype" in  child_params.damage.meeleweapon && "value" in  child_params.damage.meeleweapon) ? child_params.damage.meeleweapon.edgetype : "null",
						rangedweapon_edge = ("rangedweapon" in child_params.damage && "edgetype" in  child_params.damage.rangedweapon && "value" in  child_params.damage.rangedweapon) ? child_params.damage.rangedweapon.edgetype : "null",
						magic_edge = ("magic" in child_params.damage && "edgetype" in  child_params.damage.magic && "value" in  child_params.damage.magic) ? child_params.damage.magic.edgetype : "null",
					
						meele = ("meele" in child_params.damage && "edgetype" in  child_params.damage.meele && "value" in  child_params.damage.meele) ? child_params.damage.meele.value : 0,
						meeleweapon = ("meeleweapon" in child_params.damage && "edgetype" in  child_params.damage.meeleweapon && "value" in  child_params.damage.meeleweapon) ? child_params.damage.meeleweapon.value : 0,
						rangedweapon = ("rangedweapon" in child_params.damage && "edgetype" in  child_params.damage.rangedweapon && "value" in  child_params.damage.rangedweapon) ? child_params.damage.rangedweapon.value : 0,
						magic = ("magic" in child_params.damage && "edgetype" in  child_params.damage.magic && "value" in  child_params.damage.magic) ? child_params.damage.magic.value : 0,
					};
				}

				if("protection" in child_params){
					data.Protection = {
						edge = ("edge" in child_params.protection) ? child_params.protection.edge : 0, 
						blunt = ("blunt" in child_params.protection) ? child_params.protection.blunt : 0, 
						point = ("point" in child_params.protection) ? child_params.protection.point : 0, 
						fire = ("fire" in child_params.protection) ? child_params.protection.fire : 0, 
						magic = ("magic" in child_params.protection) ? child_params.protection.magic : 0, 
					};
				}
				
				if("weapon" in child_params && "meeleweapon" in child_params.weapon && getItemInstanceFromIndex(child_params.weapon.meeleweapon) != null) {equipItem(npc, child_params.weapon.meeleweapon);}
				if("weapon" in child_params && "armor" in child_params.weapon && getItemInstanceFromIndex(child_params.weapon.armor) != null) {equipItem(npc, child_params.weapon.armor);}
				if("weapon" in child_params && "rangedweapon" in child_params.weapon && getItemInstanceFromIndex(child_params.weapon.rangedweapon) != null) {equipItem(npc, child_params.weapon.rangedweapon);}
				if("weapon" in child_params && "helmet" in child_params.weapon && getItemInstanceFromIndex(child_params.weapon.helmet) != null) {equipItem(npc, child_params.weapon.helmet);}
				if("weapon" in child_params && "shield" in child_params.weapon && getItemInstanceFromIndex(child_params.weapon.shield) != null) {equipItem(npc, child_params.weapon.shield);}
				if("weapon" in child_params && "magic" in child_params.weapon && getItemInstanceFromIndex(child_params.weapon.magic) != null) {equipItem(npc, child_params.weapon.magic);}
				
						
				giveItem(npc, "ITMI_ARROW", 1000000000000)		
				giveItem(npc, "ITMI_BOLT", 1000000000000)
				setPlayerSkillWeapon(npc, WEAPON_1H, data.WeaponSkill.onehand);
				setPlayerSkillWeapon(npc, WEAPON_2H, data.WeaponSkill.twohand);
				setPlayerSkillWeapon(npc, WEAPON_BOW, data.WeaponSkill.cbow);
				setPlayerSkillWeapon(npc, WEAPON_CBOW, data.WeaponSkill.bow);	
				data.DamageList = {};
						
				if(npc in AI.List){ AI.List[npc] = data
				}else{ AI.List[npc] <- data }

				if(data.Uid in AI.UidList){ AI.UidList[data.Uid] = data.Id
				}else{AI.UidList[data.Uid] <- data.Id}						
				
				if(AI.Interact.Get(data.Uid, data.Instance) != null)
					AI.Routine.CreateStructure(npc)
					
				data.RecoveryHealth = ("RecoveryHealth" in obj && obj.RecoveryHealth != null) ? obj.RecoveryHealth : 0;

				if("Native" in obj){ data.Native = obj.Native;
					if(data.Native != -1)
						setNpcHostPlayer(npc, data.Native)
				}
	
				if("RespawnTime" in obj && obj.RespawnTime != null && time() - obj.RespawnTime.tointeger() < data.RespawnTime){
					if(data.Spawned){
						unspawnPlayer(npc);
						data.Spawned = false;					
					}
				}else{		
					if(!data.Spawned){
						if(data.Health <= 0){
							MySQL.Set(format("UPDATE creatures SET health = '%d', mana = '%d', respawntime = '', recoveryhealth = '' WHERE id = '%d'", data.MaxHealth, data.MaxMana, data.Uid));
							data.Health = data.MaxHealth
							data.Mana = data.MaxMana
							setPlayerHealth(npc,data.MaxHealth);
							setPlayerMana(npc,data.MaxMana);
						}
						
						spawnPlayer(npc);
						
						data.Spawned = true;
					}
				}
				return npc;
			}	
		}
	}
	
	function CreateUnsynchronized(pid,index,x,y,z,angle,world){
		local child_params = AI.Data.Get(index)
		
		if(child_params == null)
			return;
			
		local health = ("health" in child_params) ? child_params.health : 10;	
		local mana = ("mana" in child_params) ? child_params.mana : 0;	
	
		local id = AI.Npc.Create({
			Index = index,
			DatabaseUid = "random", 
			Health = health,
			Mana = mana,
			RespawnTime = null,
			RecoveryHealth = null,
			Position = {x = x, y = y, z = z, angle = angle},
			World = world,
			Native = pid,
		});	
		
		if(id in AI.List){
			Player[pid].UnsynchronizedNpcList[id] <- id;

			local packet = Packet(PacketId.NPC_SENDNATIVE)
			packet.writeInt32(id)
			packet.send(pid,RELIABLE);
		}
		
	}
	
	function Respawn(){
		local result = MySQL.GetAll("SELECT * FROM creatures WHERE respawntime != ''");
		if(result){
			foreach(records in result){
				local child_params = AI.Data.Get(records["name"]);
				if(child_params != null){
					local respawntime = ("respawn" in child_params) ? child_params.respawn : 100
					if(time() - records["respawntime"].tointeger()  >= respawntime && records["id"] in AI.UidList){
						AI.Behaviour.Respawn(AI.UidList[records["id"]])
					}
				}
			}
		}
	}
	
	function Save(){
		foreach(Npc in AI.List){
			MySQL.Set("UPDATE creatures SET health = '"+Npc.Health+"', recoveryhealth = "+(Npc.RecoveryHealth != 0) ? "'"+Npc.RecoveryHealth+"'" : "''"+" WHERE id = '"+Npc.Uid+"'");
		}	
	}
	
	function Recovery(npcid){
		if(npcid in AI.List){
			local Npc = AI.List[npcid];
			local child_params = AI.Data.Get(Npc.Instance);	
			if(child_params != null && !isPlayerDead(npcid)){
				local constantly = ("treatmentconstantly" in child_params) ? child_params.treatmentconstantly : false;
				if(Npc.RecoveryHealth != 0 || (Npc.RecoveryHealth == 0 && constantly == true)){
					if(time() >= Npc.RecoveryHealth){
						local regeneration = ("treatment" in child_params && "value" in child_params.treatment) ? child_params.treatment.value : AI.RecoveryHealthPercent;
						if("treatment" in child_params && "mode" in child_params.treatment && child_params.treatment.mode == 2){
							regeneration = (Npc.MaxHealth * regeneration / 100);
						}
						
						local health = Npc.Health + regeneration;
						if(health > Npc.MaxHealth)
							health = Npc.MaxHealth;
							
						if(getPlayerHealth(npcid) != Npc.MaxHealth){
							Npc.Health = health;
							setPlayerHealth(npcid,	health);
						}
						
						local repeatTime = ("treatment" in child_params && "repeattime" in child_params.treatment) ? child_params.treatment.repeattime : AI.RecoveryTimeRepeat;	
						
						if(!constantly){
							Npc.RecoveryHealth = time() - repeatTime
						}else{
							Npc.RecoveryHealth = time() + repeatTime
						}

						if(getPlayerHealth(npcid) == Npc.MaxHealth && constantly == false){
							Npc.RecoveryHealth = 0;		
							MySQL.Set("UPDATE creatures SET recoveryhealth = '' WHERE id = '"+Npc.Uid+"'");
						}
					}
				}
			}
		}
	}
	
	function Drop(pid,npcid){
		local npc = AI.List[npcid];
		
		local child_params = AI.Data.Get(npc.Instance);
	
		if(playerController.isPlayerConnected(pid)){
			Quest_logic.callEvent(pid,QuestAction.SET,"updateCondition",{
				action = "killed",
				index = npc.Instance,
				value = 1,
			});
		}
		
		local match = AI_Fiting.Match(pid,npcid)
		
		local exp = ("experience" in child_params) ? child_params.experience : null
		if(exp != null){
			if(match != null){
				exp -= (exp * match / 100)
			}
		
			Groups.divideExperiencePlayers(pid,exp);
		}
		
		local selectTable = null
		local tableAmount = 0;
		foreach(id, player in npc.DamageList){
			if(player.damage > tableAmount){
				selectTable = npc.DamageList[id];
				tableAmount = player.damage;
			}
		}
		
		if(selectTable == null)
			selectTable = {damage = 0, name = getPlayerName(pid), uid = Player[pid].Uid_character}
			
		local lootgroup = Groups.getLootGroup(pid)
		if(lootgroup != -1){
			selectTable = {damage = 0, name = getPlayerName(lootgroup), uid = Player[lootgroup].Uid_character}		
		}
		
		local ascending = ("isBoss" in child_params && child_params.isBoss == true) ? "bosskills" : "mobkills";
		playerController.setPlayerDatabase(pid,ascending,1)
		
		if(AI_Fiting.Match(pid,npcid,true) == false)
			Statistics.setStatistic(pid,19,1,true)
	
		if("drop" in child_params){
			foreach (node in child_params.drop){
				local chance = Utils.randomFloatNumber(100);
				local random = "";
				
				local nodechance = node.chance
				//if(match != null && !("requiredHitItem" in child_params))
					//nodechance -= (nodechance+0.0 * (match+0.0) / 100)
				
				if((nodechance+0.0).tofloat() > (chance).tofloat()){
					random = Utils.randomNumber(node.min,node.max);
					
					//print(random)
					if(random > 0){
						local pos = getPlayerPosition(npcid);

						playerLoot.Add(pid,{instance = node.instance,value = random, position = {x = pos.x, y = pos.y, z = pos.z}, world = getPlayerWorld(npcid),  takeowner = selectTable.uid, nameowner = selectTable.name})
					}
					random = " ile? " + random
				}
				Admin.debug(pid,150, 113, 110 ,"Wylosowana szansa na drop: "+chance+" || "+ random,"I")
			}
		}
	}	
	
	function Message(npcid, index, dialogId,dialogtype){
		local packet = Packet(PacketId.NPCMESSAGE)
		packet.writeInt32(npcid);
		packet.writeString(index);
		packet.writeInt8(dialogId);
		packet.writeUInt8(dialogtype);
		packet.sendToAll(RELIABLE);
	}	
	
	function Destroy(nid){
		if(nid in AI.List){
			local nativeId = AI.List[nid].Native
			if(nativeId != -1){
				if(nativeId in Player && AI.List[nid].Id in Player[nativeId].UnsynchronizedNpcList)
					delete Player[nativeId].UnsynchronizedNpcList[AI.List[nid].Id]
			}
		
			destroyNpc(nid)
			AI.Routine.DestroyStructure(nid);
			delete AI.UidList[AI.List[nid].Uid];
			delete AI.List[nid];
		}
	}
	
	function GetTypeAI(type){
		switch(type){
			case "HUMAN": return TypeAI.HUMAN; break;
			case "ANIMAL": return TypeAI.ANIMAL; break;
			case "TREES": return TypeAI.TREES; break;
			case "FISH": return TypeAI.FISH; break;
		}
	}
	
	function GetTypeSensitive(index){
		local child_params = AI.Data.Get(index);
		if(child_params != null){
			local agressive = ("agressive" in child_params) ? child_params.agressive : false;
			local godmode = ("godmode" in child_params) ? child_params.godmode : false;
			local statics = ("statics" in child_params) ? child_params.statics : false;
			
			if(!agressive && statics)
				return (!godmode) ? Sensitive.PEACEFUL : Sensitive.PEACEFUL_WITH_GODMODE;
				
			if(!agressive && !statics)
				return (!godmode) ? Sensitive.NEUTRAL : Sensitive.NEUTRAL_WITH_GODMODE;			
			
			if(agressive && !statics)
				return (!godmode) ? Sensitive.AGRESSIVE : Sensitive.AGRESSIVE_WITH_GODMODE;

		}
		return Sensitive.UNRELATED;
	}

	function GetDistance(pid, tid) {

		local pid_pos = getPlayerPosition(pid)
		local tid_pos = getPlayerPosition(tid)

		return getDistance3d(pid_pos.x, pid_pos.y, pid_pos.z, tid_pos.x, tid_pos.y, tid_pos.z)
	}

	function GetAngle(pid, tid) {

		local pid_pos = getPlayerPosition(pid)
		local tid_pos = getPlayerPosition(tid)

		return getVectorAngle(pid_pos.x, pid_pos.z, tid_pos.x, tid_pos.z)
	}
	
	function GetDistanceFromSpawn(spawn_pos,pid){
		local pid_pos = getPlayerPosition(pid)
		
		return getDistance3d(spawn_pos.x, spawn_pos.y, spawn_pos.z, pid_pos.x, pid_pos.y, pid_pos.z)
	}

	function Turn(pid, tid) {
		local pid_pos = getPlayerPosition(pid)
		local tid_pos = getPlayerPosition(tid)

		setPlayerAngle(pid, getVectorAngle(pid_pos.x, pid_pos.z, tid_pos.x, tid_pos.z))
	}	
	
	function Attached(pid, tid){
		if(!(tid in AI.Attached)){
			AI.Attached[tid] <- tid;

			if(tid in AI.List){
				AI.Behaviour.onSpawnNpc(tid)
				
				local Npc = AI.List[tid];
				if(Npc.RecoveryHealth != 0){
	
				
					local recoverycount = Npc.RecoveryHealth / AI.RecoveryTimeRepeat%Npc.RecoveryHealth
					
					local recoverycalculate = Npc.MaxHealth * AI.RecoveryHealthPercent/100;
					
					if(recoverycount == 0)
						return;
					
					local health = Npc.Health + (recoverycalculate * recoverycount)
					
					if(health > Npc.MaxHealth)
						health = Npc.MaxHealth;
						
					
					Npc.Health = health;
					setPlayerHealth(tid, health);
					
					if(health == Npc.MaxHealth){
						Npc.RecoveryHealth = 0;		
						MySQL.Set("UPDATE creatures SET recoveryhealth = '' WHERE id = '"+Npc.Uid+"'");
					}					
				}
				callEvent("onAttachedNpc",pid,tid)
				
			}
		}
	}
	
	function Deattached(pid,tid){
		if(getStreamedPlayersByPlayer(tid).len() == 0){
			if(tid in AI.Attached){
				delete AI.Attached[tid]

				callEvent("onDeattachedNpc",pid,tid)
			}
		}
	}
	
	function onPacket(pid,packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.NPC_ATTACHED:
				this.Attached(pid,packet.readInt16());
			break;
			case PacketId.NPC_DEATTACHED:
				this.Deattached(pid,packet.readInt16());
			break;			
		}
	}
}

AI.Npc = AI_Npc();
addEventHandler("onPacket", AI.Npc.onPacket.bindenv(AI.Npc));