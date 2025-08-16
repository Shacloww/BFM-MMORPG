/*

	Developed by Retrok

*/
function calcMultipler(value,coile,getCalc){
	local sum = 0;
	local num = value/coile
	local num2 = coile*num;
	if(value > num2)
		num++;

	if(num > 1){
		for(local i = 1; i <= num; i++){
			local eww = (i-1 in getCalc) ? getCalc[i-1] : getCalc.len()-1;
			if(i == num){
				sum = sum + ((value - num2) * eww);
			}else{
				sum = sum + (coile * eww);
			}
		}
	}else{
		sum = sum + (value * getCalc[0]);
	}
	return sum;
}

function multiplierDmg(type, pid = null){
	switch(type){
		case "hp":
			local val = (pid != null) ? Player[pid].Statistics[7] : Player.Statistics[7];
			
			local sum = calcMultipler(val,25,[10,10,10,10,10,10,10,10,15,15,15,15])
				
			return sum + ((pid != null) ? Player[pid].Bonuses.vitality : Player.Bonuses.vitality);	
		break;
		case "mana":
			local val = (pid != null) ? Player[pid].Statistics[8] : Player.Statistics[8];
			
			local sum = calcMultipler(val,15,[5,5,5,5,5,5,5,5,5,5,5,5])
				
			return sum + ((pid != null) ? Player[pid].Bonuses.wisdom : Player.Bonuses.wisdom);	
		break;			
		case "strength":
			local val = (pid != null) ? Player[pid].Statistics[4] : Player.Statistics[4];
			
			local sum = calcMultipler(val,30,[1,1,1,1,1,1,1,1,1,1,1,1])
				
			return sum + ((pid != null) ? Player[pid].Bonuses.strength : Player.Bonuses.strength);	
		break;
		case "dexterity":
			local val = (pid != null) ? Player[pid].Statistics[5] : Player.Statistics[5];
			
			local sum = calcMultipler(val,30,[1,1,1,1,1,1,1,1,1,1,1])
									
			return sum + ((pid != null) ? Player[pid].Bonuses.dexterity : Player.Bonuses.dexterity);			
		break;
		case "inteligence":
			local val = (pid != null) ? Player[pid].Statistics[6] : Player.Statistics[6];
			
			local sum = calcMultipler(val,30,[1,1,1,1,1,1,1,1,1,1,1,1])
				
			return sum + ((pid != null) ? Player[pid].Bonuses.inteligence : Player.Bonuses.inteligence);			
		break;
	}
}

if(SERVER_SIDE){
	class DamageCalculation{
	
	
		function start(pid, kid){
			local dmg = 0;
			local prot = 0;		
				if(pid < getMaxSlots() && kid < getMaxSlots()){ // From player to player
				local weaponMode = getPlayerWeaponMode(pid);
				local instance = "";
				local text = ["","","","",""];
				(weaponMode == 7) ? instance = getItemInstanceFromIndex(Player[pid].Speel) : instance = getItemInstanceFromIndex(Player[pid].WeaponUseNow);
				
				local species = Item.ItemSpecies(instance);
				switch(species){
					case 1: // -- miecze, obuchy, topory. 
						local mp = multiplierDmg("strength",pid);
						dmg = Player[pid].Damage.edge + mp;
						
						text[0] += " Mnoznik sily: "+mp;
						text[0] += " sieczne: "+Player[pid].Damage.edge+" suma: "+dmg;
						
						prot = Player[kid].Protection.edge;
						
						text[0] += " >> o sieczne: "+Player[kid].Protection.edge;
					break;
					case 2: // --  ³uki, kusze, w³ócznie i szpady. 
						local mp = multiplierDmg("dexterity", pid);
						dmg = Player[pid].Damage.point + mp;
						
						prot = Player[kid].Protection.point;
						
						text[1] += " Mnoznik zrecznoœci: "+mp;
						text[1] += " k³ute: "+Player[pid].Damage.point;
						text[1] += " ochrona k³ute: "+prot;
					break;
					case 3: // --  runy oraz kostury
						local mp = multiplierDmg("inteligence", pid);
						dmg = Player[pid].Damage.fire + mp;	

						prot = Player[kid].Protection.fire;
						
						text[2] += " Mnoznik inteligencji: "+mp;
						text[2] += " ¿ywio³ów: "+Player[kid].Protection.fire;
						text[2] += " ochrona ¿ywio³ów: "+prot;
					break;
					case 4: // -- obuchy. 
						local mp = multiplierDmg("strength", pid);
						dmg = Player[pid].Damage.blunt + mp;
						
						text[0] += " Mnoznik sily: "+mp;
						text[0] += " obuchowe: "+Player[pid].Damage.blunt+" suma: "+dmg;
						
						prot = Player[kid].Protection.blunt;
						
						
						text[0] += " >> o obuchowe: "+Player[kid].Protection.blunt;
					break;			
				}
				//text[3] += "Suma ochrony "+dmg+" magiczne: "+Player[kid].Damage.magic;
				//text[3] += "Suma ochrony "+prot+" magiczne: "+Player[pid].Protection.magic;
				
				//dmg = dmg + Player[kid].Damage.magic;
				//prot = prot + Player[pid].Protection.magic;
				
				
				local bonusProt = ("HUMAN" in Player[pid].Bonuses.protectionMonsterBonus) ? Player[pid].Bonuses.protectionMonsterBonus["HUMAN"].value : 0;	
				bonusProt += ("ALL" in Player[pid].Bonuses.protectionMonsterBonus) ? Player[pid].Bonuses.protectionMonsterBonus["ALL"].value : 0;	
				local bonusDmg = ("HUMAN" in Player[kid].Bonuses.damageMonsterBonus) ? Player[kid].Bonuses.damageMonsterBonus["HUMAN"].value : 0;	
				bonusDmg += ("ALL" in Player[kid].Bonuses.damageMonsterBonus) ? Player[kid].Bonuses.damageMonsterBonus["ALL"].value : 0;	
				dmg += bonusDmg;
				prot += bonusProt;
				
				dmg -= prot;
				
				text[4] += "Dmg koñcowe: "+dmg.tointeger();
				
				foreach(id,data in text){
					if(data != "")
						Admin.debug(pid, 150, 113, 110, data, "I");
				}				
			}else if(pid < getMaxSlots() && kid >= getMaxSlots()){ // From player to npc
				local weaponMode = getPlayerWeaponMode(pid);
				local instance = "";
				
				(weaponMode == 7) ? instance = getItemInstanceFromIndex(Player[pid].Speel) : instance = getItemInstanceFromIndex(Player[pid].WeaponUseNow);
				
				
				if(!(kid in AI.List))
					return 0;
				
				local npc = AI.List[kid];
				local species = Item.ItemSpecies(instance);
				switch(species){
					case 1: // -- miecze, topory. 
						local mp = multiplierDmg("strength",pid);
						dmg = Player[pid].Damage.edge + mp;
						
						prot = npc.Protection.edge;
					break;
					case 2: // --  ³uki, kusze, w³ócznie i szpady. 
						local mp = multiplierDmg("dexterity",pid);
						dmg = Player[pid].Damage.point + mp;
						
						prot = npc.Protection.point;
					break;
					case 3: // --  runy oraz kostury
						local mp = multiplierDmg("inteligence",pid);
						dmg = Player[pid].Damage.fire + mp;	

						prot = npc.Protection.fire;
					break;
					case 4: // -- obuchy. 
						local mp = multiplierDmg("strength", pid);
						dmg = Player[pid].Damage.blunt + mp;
						
						prot = npc.Protection.blunt;
					break;
				}
				//dmg = dmg + Player[pid].Damage.magic;
				//prot = prot + npc.Protection.magic;
				
				local bonusDmg = (npc.Group in Player[pid].Bonuses.damageMonsterBonus) ? Player[pid].Bonuses.damageMonsterBonus[npc.Group].value : 0
				bonusDmg += ("ALL" in Player[pid].Bonuses.damageMonsterBonus) ? Player[pid].Bonuses.damageMonsterBonus["ALL"].value : 0;	
				dmg += bonusDmg;
				
				Admin.debug(pid,150, 113, 110,"Zada³eœ obra¿enia npc: "+dmg.tointeger()+". ochrona npc wynosi: "+prot,"I");
				
				dmg -= prot;
					
			}else if(pid >= getMaxSlots() && kid < getMaxSlots()){ // From npc to 
				local weaponMode = getPlayerWeaponMode(pid);
				
				if(!(AI.List[pid]))
					return 0;
				
				local npc = AI.List[pid];
					
				
				if(npc.Damage.meele_edge != "null"){
					dmg = npc.Damage.meele;	
					prot = Player[kid].Protection[npc.Damage.meele_edge]
				}
				
				if(weaponMode == 3 || weaponMode == 4){
					if(npc.Damage.meeleweapon_edge != "null"){
						dmg = npc.Damage.meeleweapon;
						prot = Player[kid].Protection[npc.Damage.meeleweapon_edge]
					}
				}
				
				if(weaponMode == 5 || weaponMode == 6){
					if(npc.Damage.rangedweapon_edge != "null"){
						dmg = npc.Damage.rangedweapon;
						prot = Player[kid].Protection[npc.Damage.rangedweapon_edge]
					}
				}
					
				if(weaponMode == 7){
					if(npc.Damage.magic_edge != "null"){
						dmg = npc.Damage.magic;
						prot = Player.Protection[npc.Damage.magic_edge]
					}
				}
				
				local bonusProt = (npc.Group in Player[kid].Bonuses.protectionMonsterBonus) ? Player[kid].Bonuses.protectionMonsterBonus[npc.Group].value : 0
				bonusProt += ("ALL" in Player[kid].Bonuses.protectionMonsterBonus) ? Player[kid].Bonuses.protectionMonsterBonus["ALL"].value : 0;	
				
				prot += bonusProt;
				
				dmg -= prot;
				
			}
			
			if(dmg <= 0)
				dmg = 1;		
			
			dmg = -dmg;
			dmg = dmg.tointeger();
			
			return dmg
		}
	}
}

if(CLIENT_SIDE){
	class DamageCalculation{
		function start(pid, kid = null){
			local dmg = 0;
			local prot = 0;		
		
			if(kid != null){
				local weaponMode = getPlayerWeaponMode(pid);
				local instance = "";
				
				(weaponMode == 7) ? instance = getItemInstanceFromIndex(Player.Speel) : instance = getItemInstanceFromIndex(Player.WeaponUseNow);
				
				local crea = Creatures.getCreature(kid);
				if(crea == null)
					return 0;
				
				local species = Item.ItemSpecies(instance);
				switch(species){
					case 1: // -- miecze, topory. 
						local mp = multiplierDmg("strength");
						dmg = Player.Damage.edge + mp;
						
						prot = crea.data.Protection.edge;
					break;
					case 2: // --  ³uki, kusze, w³ócznie i szpady. 
						local mp = multiplierDmg("dexterity");
						dmg = Player.Damage.point + mp;
						
						prot = crea.data.Protection.point;
					break;
					case 3: // --  runy oraz kostury
						local mp = multiplierDmg("inteligence");
						dmg = Player.Damage.fire + mp;	

						prot = crea.data.Protection.fire;
					break;
					case 4: // -- obuchy. 
						local mp = multiplierDmg("strength");
						dmg = Player.Damage.blunt + mp;
						
						prot = crea.data.Protection.blunt;
					break;
				}
				dmg = dmg + Player.Damage.magic;
				prot = prot + crea.data.Protection.magic;
				
				local bonusDmg = (crea.data.Group in Player.Bonuses.damageMonsterBonus) ? Player.Bonuses.damageMonsterBonus[crea.data.Group].value : 0
				bonusDmg += ("ALL" in Player.Bonuses.damageMonsterBonus) ? Player.Bonuses.damageMonsterBonus["ALL"].value : 0;	
				dmg = dmg + bonusDmg;
				
				//print("You damaged a creature: "+dmg.tointeger()+". Creature protection is: "+prot);
				
				dmg -= prot;
				dmg = dmg.tointeger();
				
				if(dmg <= 0)
					dmg = 1;	
			}else{
				local weaponMode = getPlayerWeaponMode(pid);
				
				local test = "";
				
				local crea = Creatures.getCreature(pid);
				if(crea == null)
					return 0;
					
				if(crea.data.Damage.meele_edge != "null"){
					prot = Player.Protection[crea.data.Damage.meele_edge]
					test = crea.data.Damage.meele_edge
				}
				
				dmg = crea.data.Damage.meele;
				if(weaponMode == 3 || weaponMode == 4){
					dmg = crea.data.Damage.meeleweapon;
					if(crea.data.Damage.meeleweapon_edge != "null"){
						prot = Player.Protection[crea.data.Damage.meeleweapon_edge]
						test = crea.data.Damage.meeleweapon_edge
					}
				}
				
				if(weaponMode == 5 || weaponMode == 6){
					dmg = crea.data.Damage.rangedweapon;
					if(crea.data.Damage.rangedweapon_edge != "null"){
						prot = Player.Protection[crea.data.Damage.rangedweapon_edge]
						test = crea.data.Damage.rangedweapon_edge
					}
				}
					
				if(weaponMode == 7){
					dmg = crea.data.Damage.magic;
					if(crea.data.Damage.magic_edge != "null"){
						test = crea.data.Damage.magic_edge
						prot = Player.Protection[crea.data.Damage.magic_edge]
					}
				}
				
				local bonusProt = (crea.data.Group in Player.Bonuses.protectionMonsterBonus) ? Player.Bonuses.protectionMonsterBonus[crea.data.Group].value : 0
				bonusProt += ("ALL" in Player.Bonuses.protectionMonsterBonus) ? Player.Bonuses.protectionMonsterBonus["ALL"].value : 0;	
				
				prot += bonusProt;
				
				dmg -= prot;
				dmg = dmg.tointeger();
				
				if(dmg <= 0)
					dmg = 1;		
			}
			
			return dmg;
		}
	}
}