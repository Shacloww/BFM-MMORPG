/*

	Developed by Retrok

*/

local cooldown = getTickCount();
local AI_Routine_Cells = cell(400)

class AI_Routine {
	constructor(){}
	
	function CreateStructure(npcid){
		this.DestroyStructure(npcid)
		
		if(!(npcid in AI.Routines)){
			AI.Routines[npcid] <- {
				id = npcid,
				dlgRoutineCooldown = time(),
				inCell = false,
				dlgAnimCooldown = time(),
			};
		}
	}

	function DestroyStructure(npcid){
		if(npcid in AI.Routines)
			delete AI.Routines[npcid];
	}	
	
	function Warn(npcid){
		if(npcid in AI.List){
			local npc = AI.List[npcid];
			local interact = AI.Interact.Get(npc.Uid, npc.Instance);
			if(interact != null){
				if(npcid in AI.Routines){
					if("Dialog" in interact.dlgwarn){
						local delay = ("dlgroutine" in interact && "delay" in interact.dlgroutine) ? interact.dlgroutine.delay : 60;
						local dialogId = Utils.randomNumber(0, interact.dlgwarn.Dialog.len() - 1);	
						AI.Npc.Message(npcid, interact.identifier, dialogId, TypeDialog.dlgwarn)		
						AI.Routines[npcid].dlgRoutineCooldown += delay;
					}
				}
			}
		}
	}
	
	function Start(npcid){
		if(npcid in AI.List){
			local npc = AI.List[npcid];
			local interact = AI.Interact.Get(npc.Uid, npc.Instance);
			if(interact != null){
				if(npcid in AI.Routines){
					if(getPlayerWeaponMode(npcid) == WEAPONMODE_NONE){
						if("dlganim" in interact && "Animations" in interact.dlganim && interact.dlganim.Animations.len() != 0 && time() >= AI.Routines[npcid].dlgAnimCooldown){
							local delay = ("delay" in interact.dlganim) ? interact.dlganim.delay : 60;
							local dialogId = Utils.randomNumber(0,interact.dlganim.Animations.len() - 1);
							
							AI.Npc.Message(npcid, interact.identifier, dialogId, TypeDialog.dlganim)	
							
							AI.Routines[npcid].dlgAnimCooldown = time() + delay;
						}				
						if("dlgroutine" in interact && time() >= AI.Routines[npcid].dlgRoutineCooldown){
							if("Dialog" in interact.dlgroutine){
								local delay = ("delay" in interact.dlgroutine) ? interact.dlgroutine.delay : 60;
								local dialogId = Utils.randomNumber(0, interact.dlgroutine.Dialog.len() - 1);	
								
								local posNpc = getPlayerPosition(npcid);
								local nearcount = AI_Routine_Cells.getAdjacentCells(posNpc.x, posNpc.z, 1)
								if(nearcount.len() < 1){
									AI_Routine_Cells.addToCellByPos(posNpc.x, posNpc.z, npcid, true);
									AI.Routines[npcid].inCell = true;
	
									delay = 25;
									
									AI.Npc.Message(npcid, interact.identifier, dialogId, TypeDialog.dlgroutine)	
								}else{
									if(AI.Routines[npcid].inCell == true){
										AI_Routine_Cells.removeFromCell(AI_Routine_Cells.getIndexByPos(posNpc.x, posNpc.z), npcid)
										AI.Routines[npcid].inCell = false;
										delay = ceil(1 * (interact.dlgroutine.Dialog[dialogId][0]).len());
									}else{
										delay = 0;
									}
								}
								AI.Routines[npcid].dlgRoutineCooldown = time() + delay;
								AI.Routines[npcid].dlgAnimCooldown = time() + 10;
							}
						}

						
						if("dlgfocus" in interact){
							AI.Npc.Message(npcid, interact.identifier, 0, TypeDialog.dlgfocus);
						}	
						
						if("ineractWithObject" in interact){ 
							AI.Npc.Message(npcid, interact.identifier, 0, TypeDialog.dlgobjectinteract);
						}

						if("dlgforce" in interact && "questIndex" in interact.dlgforce){
							local distance = ("distance" in interact.dlgforce) ? interact.dlgforce.distance : 500;
							foreach(pid in getStreamedPlayersByPlayer(npcid)){
								local posPlr = getPlayerPosition(pid)
								local posNpc = getPlayerPosition(npcid)
								if(getDistance3d(posPlr.x, posPlr.y, posPlr.z, posNpc.x, posNpc.y, posNpc.z) <= distance){
									DialogPanel.ForceQuest(pid, interact.identifier, npcid);
								}
							}
						}
					}
				}
			}
		}
	}
	
}

AI.Routine <- AI_Routine();

