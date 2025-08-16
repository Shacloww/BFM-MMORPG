/*
	Dev by Retrok
*/
local _Objects = {};

class Objects {
	function onInit(){
		local result = MySQL.GetAll("SELECT * FROM objects");
		if(result){
			foreach(i, val in result){
				local pos = split(result[i]["position"], ",");
				local rot = split(result[i]["rotation"], ",");
				
				this.Add({
					visual = result[i]["visual"],
					cdstatic = (result[i]["static"] == "1") ? true : false,
					cddynamic = (result[i]["dynamic"] == "1") ? true : false,
					uid = result[i]["id"].tointeger(),
					position = {x = pos[0].tointeger(), y = pos[1].tointeger() , z = pos[2].tointeger()},
					rotation = {x = rot[0].tointeger(), y = rot[1].tointeger() , z = rot[2].tointeger()},
					world = result[i]["world"],
					virtualworld = result[i]["virtualworld"].tointeger(),
					type = result[i]["type"].tointeger(),
					state = result[i]["state"].tointeger()
				});
			}
		}	
	}
	
	function Add(data){
		local visual = ("visual" in data) ? data.visual : "";
		local cdstatic = ("cdstatic" in data) ? data.cdstatic : false;
		local cddynamic = ("cddynamic" in data) ? data.cddynamic : false;
		local uid = ("uid" in data) ? data.uid : -1;
		local position = ("position" in data) ? data.position : {x = 0, y = 0, z = 0};
		local rotation = ("rotation" in data) ? data.rotation : {x = 0, y = 0, z = 0};
		local world = ("world" in data) ? data.world : "V11X.ZEN";
		local virtualworld = ("virtualworld" in data) ? data.virtualworld : 0;
		local type = ("type" in data) ? data.type : 1;
		local state = ("state" in data) ? data.state : 0;
		local _id = Vob.Add({
			Visual = visual,
			Static = cdstatic,
			Dynamic = cddynamic,
			Uid = uid,
			Position = position,
			Rotation = rotation,
			World = world,
			WorldBuilder = true,
			Type = type,
			State = state,
			VirtualWorld = virtualworld,
		});
		if(!(uid.tointeger() in _Objects))
			_Objects[uid.tointeger()] <- _id;
	}
	
	function Remove(idobj){
		if(idobj in _Objects){
			MySQL.Set("DELETE FROM objects WHERE id = '"+idobj+"'")
			Vob.Remove(_Objects[idobj]);
			delete _Objects[idobj];
		}
	}
	
	function onPlayerCommand(pid, cmd, params){
		switch (cmd){
			case "removeobj": {Cmd_RemoveObj(pid, params); break;}
			case "childobj": {Cmd_ChildObj(pid, params); break;}
		}	
	}
	
	function Cmd_RemoveObj(pid,params){
		if(playerController.isPlayerConnected(pid)){
			if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
				local args = sscanf("d", params);
				if(args){
					local id = args[0];
					local result = MySQL.Get("SELECT * FROM objects WHERE id = '"+id+"'");
					if(result){	
						this.Remove(id);
						sendMessageToPlayer(pid, 50, 255, 0, "WorldBuilder: Usuniêto obiekt: "+id);
					}
				}else{
					sendMessageToPlayer(pid, 255, 0, 0, "WorldBuilder: /removeobj <ID obiektu>");
				}
			}
		}
	}
	
	function Cmd_ChildObj(pid,params){
		if(playerController.isPlayerConnected(pid)){
			if( Player[pid].Rank == "H@" || Player[pid].Rank == "Admin" || Player[pid].Rank == "Moderator" ){
				local args = sscanf("dd", params);
				if(args){
					local id = args[0];
					local childid = args[1];
					local result = MySQL.Get("SELECT * FROM objects WHERE id = '"+id+"'");
					if(result){	
						MySQL.Set("UPDATE objects SET child = '"+childid+"' WHERE id = '"+id+"'")
						sendMessageToPlayer(pid, 255, 255, 0, "WorldBuilder: Zmieniono id powi¹zanego obiektu "+id+" na: "+childid);
						Vob.SetState(id,childid)
					}
				}else{
					sendMessageToPlayer(pid, 255, 0, 0, "WorldBuilder: /childobj <ID obiektu> <ID innego obiektu>");
				}
			}
		}
	}	
}
addEventHandler("onInit", Objects.onInit.bindenv(Objects));
addEventHandler("onPlayerCommand", Objects.onPlayerCommand.bindenv(Objects));