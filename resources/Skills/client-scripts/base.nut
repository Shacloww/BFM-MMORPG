/*

	Developed by Retrok

*/

class Skill{
	constructor(){}
	
	function ExecuteFx(pid,skillId){
		local child_params = Skills.Get(Skills.Type.Name(skillId))
		if(child_params != null){
			local mode = ("mode" in child_params) ? child_params.mode : 1;
			if(mode != null){
				switch(mode){
					case 1:
						if("typefx" in child_params)
							addEffect(pid, child_params.typefx)
					break;
					case 2:
						//if("instance" in child_params)
							//attackPlayerWithEffect(int attackerId, int victimId, int damageType, int damage, bool isProjectile, int level, string effect)
					break;
				}
			}
		}
	}
	
	function StartBonusLoop(skillId,statId, time, repeattime){
		local child_params = Skills.Get(Skills.Type.Name(skillId))
		if(child_params != null){
			local statistic = ("action" in child_params && "statistic" in child_params.action) ? child_params.action.statistic : [];
			if(statId in statistic || statId == -1){
				statistic = (statId != -1) ? statistic[statId] : {name = Skills.Type.Name(skillId)+"_EFF", value = 1, mode = 1};
				local name = ("name" in statistic) ? statistic.name : null;
				local value = ("value" in statistic) ? statistic.value : 0;
				local mode = ("mode" in statistic) ? statistic.mode : 1;

				if(name  != null){
					local type = "S";
					if(statId == -1)
						type = "EFF";
					
					if(mode == 2)
						value = changePercentToValFromStat(name,value);				
				
					if(!(name in Player.foodBonuses)){
						Player.foodBonuses[name] <- {idit = skillId, statid = statId, mode = mode, value = value, time = time, repeattime = repeattime, tick = Utils.timeNow(), counter = repeattime, sum = 0, type = type};
					}else{
						Player.foodBonuses[name] = {idit = skillId, statid = statId, mode = mode, value = value, time = time, repeattime = repeattime, tick = Utils.timeNow(), counter = repeattime, sum = 0, type = type};
					}				
					
					if(statId != -1)
						Food.foodBonusStartOrStop(type,skillId,statId,true);
				}
			}
		}
	}
	
	function onPacket(packet){
		local packetId = packet.readId();
		switch(packetId){
			case PacketId.SKILL_EXECUTE_FX:
				Skills.Main.ExecuteFx(packet.readInt16(),packet.readUInt8());
			break;	
			case PacketId.SKILL_STARTBONUSLOOP:
				Skills.Main.StartBonusLoop(packet.readUInt8(),packet.readInt8(), packet.readInt32(), packet.readInt32());
			break;
		}	
	}
}

Skills.Main <- Skill();
addEventHandler("onPacket", Skills.Main.onPacket.bindenv(Skill));