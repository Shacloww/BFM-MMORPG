/*
	Developed by: Retrok
*/
class WorldBuilder {
	function onPlayerCommand(pid, cmd, params){
		switch (cmd){
			case "wb": {this.run(pid); break;}	
			case "test": {this.addVob(pid,0,0,0,0,0,0,1,1,"TPL_LIGHTER_V2.3DS",1); break;}	
		}
	}

	function getLastObjectId(){
		local objects = MySQL.Get("SELECT id FROM objects ORDER BY id DESC LIMIT 1");
		if(objects){
			return objects["id"];
		}else{
			return 1;
		}
	}	

	function run(pid){
		if(playerController.isPlayerConnected(pid)){
			if(Player[pid].Rank == "H@" || Player[pid].Rank == "Admin"){
				local packet = Packet(PacketId.WORLDBUILDER_RUN);
				packet.send(pid,RELIABLE);
			}else{
				sendMessageToPlayer(pid, 255, 0, 0, "WorldBuilder: Nie posiadasz uprawnieñ","I");
			}
		}
	}
	
	function addVob(pid,x,y,z,rx,ry,rz,cdstatic,cddynamic,visual,type,op = false){
		local _cdstatic = (cdstatic == true) ? 1 : 0;
		local _cddynamic = (cddynamic == true) ? 1 : 0;
	
		local query = MySQL.Set("INSERT INTO objects (visual,position,rotation,static,dynamic,world,virtualworld,type) VALUES ('"+visual+"','" + x + "," + y + "," + z + "','" + rx + "," + ry + "," + rz + "','"+_cdstatic+"','"+_cddynamic+"','"+getPlayerWorld(pid)+"','"+getPlayerVirtualWorld(pid)+"','"+type+"')")
		if(query != false && typeof(query) == "integer"){	
			Objects.Add({
				visual = visual,
				cdstatic = cdstatic,
				cddynamic = cddynamic,
				uid = query,
				position = {x = x, y = y , z = z},
				rotation = {x = rx, y = ry , z = rz},
				world = getPlayerWorld(pid),
				type = type,
				virtualworld = getPlayerVirtualWorld(pid),
			});
			if(op == false)
				sendMessageToPlayer(pid, 255, 250, 200, "WorldBuilder: Doda³eœ obiekt: "+visual+", ID przedmiotu: "+query);
		}
	}	
	
	function removeLastVob(pid){
		local lastobj = getLastObjectId();
		Objects.Remove(lastobj)
		sendMessageToPlayer(pid, 50, 255, 0, "WorldBuilder: Usuniêto obiekt "+lastobj);
	}

	function onPacket(pid,packet){
		local packetId = packet.readId();
		switch(packetId){
		
			case PacketId.WORLDBUILDER_ADDVOB:
				this.addVob(pid,packet.readFloat(),packet.readFloat(),packet.readFloat(),packet.readFloat(),packet.readFloat(),packet.readFloat(),packet.readBool(),packet.readBool(),packet.readString(),packet.readUInt8());
			break;			
			case PacketId.WORLDBUILDER_REMOVELASTVOB:
				this.removeLastVob(pid);
			break;
			
		}	
	}
}

addEventHandler("onPacket", WorldBuilder.onPacket.bindenv(WorldBuilder));
addEventHandler("onPlayerCommand", WorldBuilder.onPlayerCommand.bindenv(WorldBuilder));