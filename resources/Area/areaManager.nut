/*

	Developed by Retrok

*/
local AreaList = [];
local AreaData = {};

class AreaManager {
	function onInit(){
		addAreas();
	}

	function CheckFromPosition(x,y,z,inv = false,ktype = "2D"){
		foreach(j, k in AreaList){
			if((ktype == "2D" && k.type == "2D" && CheckPoint(k.id, x, z))){
				if(k.id in AreaData){
					if(inv == true){
						if("onlyMusic" in AreaData[k.id])
							return k.id;
					}else{
						if(!("onlyMusic" in AreaData[k.id]))
							return k.id;
					}
				}
			}else if(ktype == "3D" && k.type == "3D" && CheckPoint3d(k.id, x, y, z)){
				return k.id
			}
		}
		return false;
	}
	
	function getAreaData(id){
		if(id in AreaData)
			return AreaData[id];
			
		return null;
	}
	
	function Add(id, position, data = {}, type = "2D"){
		local x = "x" in position ? position.x : 0;
		local y = "y" in position ? position.y : 0;
		local z = "z" in position ? position.z : 0;
	
		if(id){
			if(!(id in AreaData)){
				AreaList.append({id = id, polyX = [x], polyY = [y], polyZ = [z],type = type});
				AreaData[id] <- data;
				
				if(CLIENT_SIDE){
					if("music" in data){
						Sounds.Add(id+"_AREAMUSIC",data.music.file,data.music.loop);
						Sounds.Volume(id+"_AREAMUSIC",data.music.volume);
					}
				}
			}else{
				AddPoint(id, x, y, z);
			}
			return true;		
		}else{
			print("Error: Missing argument on function: addArea");
		}
		return false;
	}

	function Remove(id){
		if(id){
			foreach(i, k in AreaList){
				if(k.id == id){
					AreaList.remove(i);
					delete AreaData[i];
				}
			}
			return false;
		}else{
			print("Error: Missing argument on function: removeArea");
		}
		return false;
	}
	
	function AddPoint(id, x, y, z){
		if(id){
			foreach(i, k in AreaList){
				if(k.id == id){
					k.polyX.append(x);
					
					y = (y == null) ? -1 : y;
					
					k.polyY.append(y);
					
					k.polyZ.append(z);
					return true;
				}
			}
			return false;
		}else{
			print("Error: Missing argument on function: addAreaPoint "+id+" "+x+" "+y+" "+z);
		}
		return false;
	}
	
	function CheckPoint3d(id, x, y, z) {
		if (!(id && x && y && z)) {
			return false;
		}

		foreach (v in AreaList) {
			if (v.id == id) {
				local oddNodes = false;
				local j = v.polyX.len() - 1;
				local i;

				if (v.id in AreaData) {
					local offsetData = AreaData[v.id];
					local minY = ("offset" in offsetData &&  "min" in offsetData.offset) ? (v.polyY[0] - offsetData.offset.min) : null;
					local maxY = ("offset" in offsetData && "max" in offsetData.offset) ? (v.polyY[0] + offsetData.offset.max) : null;
					if (minY != null && maxY != null
						&& y > maxY || y < minY)
						return false


					for(local i = 0; i < v.polyX.len(); ++i){
						if((v.polyZ[i] < z && v.polyZ[j] >= z || v.polyZ[j] < z && v.polyZ[i] >= z) && (v.polyX[i] <= x || v.polyX[j] <= x)){
							if(v.polyX[i] + (z - v.polyZ[i]) / (v.polyZ[j] - v.polyZ[i]) * (v.polyX[j] - v.polyX[i]) < x){
								oddNodes = !oddNodes;
							}
						}
						j = i;
					}

					return oddNodes;
				}
			}
		}

		return false;
	}
	
	
	function CheckPoint(id, x, y){
		if(id && x && y){
			foreach(v, k in AreaList){
				if(k.id == id){
					local i;
					local j = k.polyX.len() - 1;
					local oddNodes = false;
					for(local i = 0; i < k.polyX.len(); ++i){
						if((k.polyZ[i] < y && k.polyZ[j] >= y || k.polyZ[j] < y && k.polyZ[i] >= y) && (k.polyX[i] <= x || k.polyX[j] <= x)){
							if(k.polyX[i] + (y - k.polyZ[i]) / (k.polyZ[j] - k.polyZ[i]) * (k.polyX[j] - k.polyX[i]) < x){
								oddNodes = !oddNodes;
							}
						}
						j = i;
					}
					return oddNodes;
				}
			}
			return false;
		}
		return false;
	}
}
addEventHandler("onInit", AreaManager.onInit.bindenv(AreaManager));

