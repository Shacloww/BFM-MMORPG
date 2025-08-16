configOres <- {};
tierList <- {};

class OresConfig{
	function Add(data){
		if(data.index in configOres){
			delete configOres[data.index];
		}
		
		if(!(data.tier in tierList)){
			tierList[data.tier] <- [];
		}
		tierList[data.tier].append({name = data.index, model = data.model});
		
		local changeRI = {};
		if("requiredItems" in data){
			foreach(_id,_data in data.requiredItems){
				if(!(_data in changeRI))
					changeRI[_data] <- _data;
			}
		}
		data.requiredItems = changeRI;
		
		configOres[data.index] <- data;
	}
	
	function Get(index){
		if(index in configOres)
			return configOres[index];
	
		return null;
	}
	
	function matchTier(tier){
		if(tier in tierList){
			return tierList[tier];
		}
		return null;
	}
}