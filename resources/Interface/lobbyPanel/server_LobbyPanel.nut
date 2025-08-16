
local statisticsFillNames = [ //Id, tablename, text
	[0,"level","Level :"],
	[1,"health","Zdrowie :"],
	[2,"mana","Mana :"],
	[3,"strength","Si³a :"],
	[4,"dexterity","Zrêcznoœæ :"],
	[5,"intellect","Inteligencja :"],
	[6,"timeonline","Czas online :"],
	[7,"mobkills","Liczba zabitych potworów :"],
	[8,"playerkills","Liczba zabitych graczy :"],
	[9,"bosskills","Liczba zabitych bossów :"],
	[10,"reputation","Punkty karmy :"],
]

class LobbyPanel
{
	function startPlayLobby(pid,slot){
		if(Player[pid].LobbyIn && !playerController.isPlayerConnected(pid)){
			local result = MySQL.Get("SELECT * FROM characters WHERE auth_id = '"+ Player[pid].Uid +"' AND slot = '"+slot+"'");
			if(result){
				local penalty = MySQL.Get("SELECT * FROM penaltylist WHERE identifi = '"+ result["id"] +"' AND penaltytype = 'BAN'");
				if(penalty){
					sendMessageToLobbyPanel(pid,"Ta postaæ jest zablokowana!");
					return;
				}			
			
				Map.ShowAll(pid);			
				local position = split(result["position"], ",");
				
				Player[pid].LobbyIn = false;
				Player[pid].LogedIn = true;
				
				Player[pid].Uid_character = result["id"];
				Player[pid].Reputation = result["reputation"].tointeger();
				
				playerUidCharacter.add(pid,Player[pid].Uid_character.tointeger());
				
				Statistics.showAllStatistics(pid);
				experienceController.Load(pid);
				if(result["world"] != getPlayerWorld(pid)){
					WorldManager.changePlayerWorld(pid,result["world"]);
				}
				
				addStartMission(pid);
				
				setPlayerPosition(pid,position[0].tointeger(),position[1].tointeger(),position[2].tointeger());setPlayerAngle(pid,position[3].tointeger());

				local packet = Packet(PacketId.LOBBY_STARTLOADING)
				packet.send(pid,RELIABLE);
				
				sendMessageToLobbyPanel(pid,"Trwa ³adowanie...",false);
				
				setPlayerName(pid, result["name"]);			
				
				callEvent("onPlayerStartPlay",pid);
				
				Player[pid].TimeInServer = time();
				
				//Creatures.Load(pid);
				Inventory.loadItems(pid);
				Quest_logic.loadQuestTasks(pid);
				Ores.SyncOre({pid = pid});
				local rank = MySQL.Get("SELECT * FROM ranks WHERE serial = '" + getPlayerSerial(pid) + "'");
				if(rank){
					Player[pid].Rank = rank["rank"];
					local color = split(rank["color"], ",");
					Player[pid].RankColor = [color[0].tointeger(),color[1].tointeger(),color[2].tointeger()];
				}
				Faction.Load(pid);
				Faction.LoadAll(pid);
				
				Skill.Load(pid);
				
				playerController.loadHerbs(pid);
				Ground.loadItemGrounds(pid)

				playerController.checkPlayerPenaltyMute(pid,"g","MUTE")
				playerController.checkPlayerPenaltyMute(pid,"k","MUTE")

				local localsrun = setTimer(LobbyPanel.successPlayLoading, 200, 1, pid);
			}else{
				sendMessageToLobbyPanel(pid,"Nie posiadasz postaci na tym slocie!");				
			}
		}
	}
	
	function addStartMission(pid){
		local result = MySQL.Get("SELECT * FROM quests WHERE c_uid = '"+ Player[pid].Uid_character +"' AND _index = 'OKLEP_OD_BANDYTOW'");
		if(!(result)){		
			//Creatures.addUnsynchronized(pid,"NPC_BRADIR",-129809,-128.447,159124,340.894)
			//Creatures.addUnsynchronized(pid,"NPC_MERTOK",-129993,-111.962,159106,7.62744)
		}
	}
	
	function successPlayLoading(pid){
		spawnPlayer(pid);
		local packet = Packet(PacketId.LOBBYPANEL_STARTED)
		packet.send(pid,RELIABLE);		
		Hud.loadSlots(pid);
		Statistics.updateStatisticWithBonuses(pid);
	}

	function makeCharacterLobby(pid,name,bodyModel,bodyTxt,headModel,headTxt,slot){
		if(Player[pid].LobbyIn && !playerController.isPlayerConnected(pid)){
			local result = MySQL.Get("SELECT * FROM characters WHERE auth_id = '"+ Player[pid].Uid +"' AND slot = '"+slot+"'");
			if(!(result)){
				result = MySQL.Get("SELECT * FROM characters WHERE name = '"+ name +"'");
				if(!(result)){
					MySQL.Set("INSERT INTO characters (slot, name, auth_id, visual, skills) VALUES ('"+ slot +"', '"+ name +"', '"+ Player[pid].Uid +"', '"+ bodyModel +","+ bodyTxt +","+ headModel +","+ headTxt +"','{}')");
					result = MySQL.Get("SELECT * FROM characters WHERE name = '"+ name +"'");
					
					if(!result){
						sendMessageToLobbyPanel(pid,"B³¹d, prawdopodobnie wpisa³eœ polskie znaki.");
						return
					}					
					
					local packet = Packet(PacketId.LOBBY_SHOWCHARACTER)
					packet.writeInt8(slot)
					packet.writeString(name);
					packet.send(pid,RELIABLE);
					//sendMessageToLobbyPanel(pid,"Postaæ stworzona pomyœlnie!",false);
					
					Inventory.makeTable(result["id"].tointeger());
					
					foreach(i, val in Config.StartItems){
						Inventory.addItem(pid,{Instance = Daedalus.index((val.instance).toupper()),Amount = val.amount, Parameters = {}},result["id"].tointeger())
					}
					
					foreach(i, val in statisticsFillNames){
						local packet = Packet(PacketId.LOBBY_STATISTICS_FILL)
						packet.writeInt8(val[0])
						
						local data = result[val[1]]
						
						if(val[1] == "timeonline"){
							local hours = data.tointeger() / 3600;
							local minutes = data.tointeger() / 60;
							data = hours+" h"+" "+minutes+" m";
						}
						packet.writeString(val[2]+" "+data);
						packet.send(pid,RELIABLE);		
					}
					
				}else{
					sendMessageToLobbyPanel(pid,"Ta nazwa jest ju¿ zajêta!");			
				}
			}else{
				sendMessageToLobbyPanel(pid,"Posiadasz ju¿ konto na tym slocie");
			}
		}
	}

	function selectModeLobby(pid,slot){
		if(Player[pid].LobbyIn){
			local result = MySQL.Get("SELECT * FROM characters WHERE auth_id = '"+ Player[pid].Uid +"' AND slot = '"+slot+"'");
			if(result){		
			
				local vis = split(result["visual"], ",");
				setPlayerVisual(pid, vis[0].tostring(), vis[1].tointeger(), vis[2].tostring(), vis[3].tointeger());
		
				local packet = Packet(PacketId.LOBBY_SHOWCHARACTER)
				packet.writeInt8(slot)
				packet.writeString(result["name"]);
				packet.send(pid,RELIABLE);
				
				local items = MySQL.GetAll("SELECT * FROM items_"+result["id"]+" WHERE eqiped = '1'");
				if(items){
					foreach(i, val in items){
						if(Daedalus.index(items[i]["instance"]) == -1)
							continue;
					
						giveItem(pid,items[i]["instance"],1);
						local packet = Packet(PacketId.LOBBY_EQUIPITEM)
						packet.writeInt32(Daedalus.index(items[i]["instance"]));
						packet.send(pid,RELIABLE);
					}
				}

				foreach(i, val in statisticsFillNames){
					local packet = Packet(PacketId.LOBBY_STATISTICS_FILL)
					packet.writeInt8(val[0])
					
					local data = result[val[1]]
					
					if(val[1] == "timeonline"){
						local secondToTime = Utils.timeSecond(data.tointeger())
						
						data = secondToTime.hour+"h: "+secondToTime.min+"m: "+secondToTime.sec+"s";											
					}					
					
					packet.writeString(val[2]+" "+data);
					packet.send(pid,RELIABLE);		
				}
			}else{
				local packet = Packet(PacketId.LOBBY_SHOWCREATECHARACTER)
				packet.writeInt8(slot)
				packet.send(pid,RELIABLE);
			}
		}
	}
	
	function lobbyLogout(pid){
		if(Player[pid].LobbyIn){
			playerUidCharacter.remove(Player[pid].Uid_character);
		
			local packet = Packet(PacketId.LOBBY_LOGOUT_ACCEPT)
			packet.send(pid,RELIABLE);		
			
			playerController.logoutPlayer(pid);
			playerStructure.clearPlayer(pid);
			Player[pid].Id = pid;
		}
	}

	function sendMessageToLobbyPanel(pid,text,type = true){
		local packet = Packet(PacketId.LOBBYPANEL_ERROR)
		packet.writeString(text);
		packet.writeBool(type)
		packet.send(pid,RELIABLE);	
	}
}

addEventHandler("onPacket", function(pid, packet){
  local packetId = packet.readId()
	switch(packetId){
		case PacketId.LOBBY_SELECTMODE:
			LobbyPanel.selectModeLobby(pid,packet.readInt8());
		break;
		case PacketId.LOBBYPANEL_MAKECHARACTER:
			LobbyPanel.makeCharacterLobby(pid,packet.readString(),packet.readString(),packet.readInt16(),packet.readString(),packet.readInt16(),packet.readInt8())
		break;
		case PacketId.LOBBY_STARTPLAY:
			LobbyPanel.startPlayLobby(pid,packet.readInt8());
		break;
		case PacketId.LOBBY_LOGOUT:
			LobbyPanel.lobbyLogout(pid);
		break;
	}
});