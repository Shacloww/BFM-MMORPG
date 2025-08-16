addEventHandler("onInit", function (){
	//		MySQL.Set("INSERT INTO quests (c_index,c_uid,start_date,step_date,step_status,additional) VALUES ('NPC_KOWAL','1','"+time()+"','"+time()+"','','')");	
});

addEventHandler("onExit", function (){
	playerController.SaveAllPlayers();
});

addEventHandler("onPacket", function (pid, packet){
	local packetId = packet.readId()
	switch(packetId){
		case PacketId.SAVEPOSFB:
			local pos = {x = packet.readFloat(),y = packet.readFloat(), z = packet.readFloat()}
			local ct = Console.Write({script = "Area manager", info = true, location = "Logs/checkpoint.txt", save = true,
				text = "Add(500,{x = "+pos.x+", y = "+pos.y+", z = "+pos.z+"})"
			});	
			sendMessageToPlayer(pid,0,255,0,"Dodano:"+ct);
		break;
	}
});

	function cmd_Test1(pid, params){
		local args = sscanf("s", params);
		if(args){
			Inventory.mergeNewItem(pid,args[0])
		}else{
			print("Error: Invalid command, enter command: /show <instance>")
		}
		
	}
addEventHandler("onPlayerCommand", function (pid, cmd, params){	
		switch (cmd){
			case "show": {cmd_Test1(pid, params); break;}
		}
});