/*

	Developed by Retrok
	
*/
class Food {

	function onInit(){
		Loop.Add({
			delay = 2, // sekunda
			function_name = "Food.checkBonuses",
			args = "", //	"\"Siema eniu\""
		});		
	}

	function changePercentToValFromStat(name,value){
		local sum = 0;
		if(name = "regenerationHealth")
			sum = ((Player.Statistics[12]+0.0) * value/100);
			
		if(name = "regenerationMana")
			sum = ((Player.Statistics[13]+0.0) * value/100);
			
		if(name = "bonusHealth")
			sum = ((Player.Statistics[15]+0.0) * value/100);
			
		if(name = "bonusMana")
			sum = ((Player.Statistics[16]+0.0) * value/100);
			
		if(name = "bonusStrength")
			sum = ((Player.Statistics[4]+0.0) * value/100);
			
		if(name = "bonusDexterity")
			sum = ((Player.Statistics[5]+0.0) * value/100);
			
		if(name = "bonusInteligence")
			sum = ((Player.Statistics[6]+0.0) * value/100);
			
		if(name = "bonusVitality")
			sum = ((Player.Statistics[7]+0.0) * value/100);
			
		if(name = "bonusWisdom")
			sum = ((Player.Statistics[8]+0.0) * value/100);
			
		if(name = "bonusMeele"){
			local summeele = Player.Statistics[9] + Player.Statistics[10];
			sum = ((summeele+0.0) * value/100);
		}
		
		if(name = "bonusRanged")
			sum = ((Player.Statistics[11]+0.0) * value/100);
			
		if(name = "bonusPerception")
			sum = ((Player.Statistics[14]+0.0) * value/100);
			
		if(name = "bonusEndurance")
			sum = ((Player.Statistics[18]+0.0) * value/100);			
			
		return sum;
	}

	function startLoopFood(instance){
		local it = Item.Get(getItemInstanceFromIndex(instance))
		if(it != null){
			foreach(id, data in it){
				if(id == "increaseHealth" || id == "increaseMana" || id == "regenerationHealth" || id == "regenerationMana" || id == "sideEffects" || id == "reductionFallingDamage" || id == "protectionMonsterBonus" || id == "damageMonsterBonus" || id.find("bonus") != null){ 
					local _mode = "mode" in data ? data.mode : 0;
					local _value = "value" in data ? data.value : 0;
					
					if(_mode == 2)
						_value = changePercentToValFromStat(id,_value);
					
					local _time = "time" in data ? data.time : -1;
					local _repeattime = "repeattime" in data ? data.repeattime : _time;
					local _type = "I";
					
					if(!(id in Player.foodBonuses)){
						Player.foodBonuses[id] <- {idit = instance, statid = id, mode = _mode, value = _value, time = _time, repeattime = _repeattime, type = _type, tick = Utils.timeNow(), counter = _repeattime, sum = 0};
					}else{
						Player.foodBonuses[id] = {idit = instance, statid = id, mode = _mode, value = _value, time = _time, repeattime = _repeattime, type = _type, tick = Utils.timeNow(), counter = _repeattime, sum = 0};
					}
					
					foodBonusStartOrStop(_type,instance,id,true);
				}
			}
		}
	}

	function checkBonuses(){
		foreach(id, data in Player.foodBonuses){
			if(data.repeattime > 0) {
				local _time = data.tick + (data.time / data.repeattime)
			
				if(Utils.timeNow() >= _time){
					data.counter--;
					data.tick = Utils.timeNow();
					if(data.type != "EFF")
						hearthbeat_Bonuses(data,id);
					if(data.counter <= 0){
						if(data.type != "EFF"){
							foodBonusStartOrStop(data.type,data.idit,id,false); 
						}else{
							local packet = Packet(PacketId.SKILL_STOPEFFECT);
							packet.writeInt32(data.idit);
							packet.send(RELIABLE)
						}
						if(id in Player.foodBonuses)
							delete Player.foodBonuses[id]
					}
				}
			}
		}
	}
	
	function hearthbeat_Bonuses(data,id){
		if(id == "increaseHealth"){
			local sumbonhp = Player.Statistics[15]
			
			local _value = (data.mode == 2) ? (sumbonhp * _value / 100) : data.value;
			
			saveHpOrMana(_value,2);
			
			if(Player.Statistics[2] + _value >= sumbonhp){
				foodBonusStartOrStop(data.type,data.idit,id,false); 
				if(id in Player.foodBonuses)
					delete Player.foodBonuses[id]			
			}
		}
		
		if(id == "increaseMana"){
			local sumbonmana = Player.Statistics[16]
			
			local _value = (data.mode == 2) ? (sumbonmana * _value / 100) : data.value;
				
			saveHpOrMana(_value,3);
			
			if(Player.Statistics[3] + _value >= sumbonmana){
				foodBonusStartOrStop(data.type,data.idit,id,false); 
				if(id in Player.foodBonuses)
					delete Player.foodBonuses[id]			
			}			
		}
	}
	
	function foodBonusStartOrStop(type,item,id,toggle){
		local packet = Packet(PacketId.FOOD_BONUSTARTORSTOP);
		packet.writeString(type);
		packet.writeInt32(item);
		packet.writeString(id);
		packet.writeBool(toggle);
		packet.send(RELIABLE);
	}
	
	function saveHpOrMana(value,id){
		local packet = Packet(PacketId.FOOD_SAVEHPORMANA);
		packet.writeInt32(value);
		packet.writeInt8(id);
		packet.send(RELIABLE);
	}

	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.LOOP_FOOD:
				this.startLoopFood(packet.readInt32());
			break;
		}
	}
	
	function onPlayerUseItem(id, itemId, from, to){
		local it = Item.Get(getItemInstanceFromIndex(itemId))
		if(it != null){
			if(it.type == "FOOD" || it.type == "POTION")
				cancelEvent();
		}
	}
}
addEventHandler("onInit", Food.onInit.bindenv(Food));
addEventHandler("onPacket", Food.onPacket.bindenv(Food));
addEventHandler("onPlayerUseItem", Food.onPlayerUseItem.bindenv(Food));