/*

	Developed by Retrok

*/

class questionMarks{

	function Check(tid,mode){
		if(mode == "OBJECT" || mode == "NPC"){
			local rename = this.ModeSuffix(mode) + tid
			
			if(Head.getLogo(rename) == ""){
				local obj = (mode == "NPC") ? null : Vob.Get(tid);	
				local uid = (mode == "NPC") ? AI.GetUid(tid) : obj.uid;
				local instance = (mode == "NPC") ? AI.GetIndex(tid) : obj.uid;	
			
				local quests = Quest.Get(mode, uid)
				quests = (quests == null) ? Quest.Get(mode, instance) : quests;	

				if(quests != null){
					local packet = Packet(PacketId.QUESTIONMARKS_CHECK)
					packet.writeInt32(tid)
					packet.writeString(mode)
					packet.send(RELIABLE);
				}
			}
		}
	}

	function ModeSuffix(mode){
		local suffix = "";
		if(mode == "NPC"){
			suffix = "P_";
		}else if(mode == "OBJECT"){
			suffix = "O_";
		}else if(mode == "HERBS"){
			suffix = "H_";
		}
			
		return suffix;
	}

	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.QUESTIONMARKS_ADD:
				local type = packet.readUInt8();
				local mode = packet.readString();
				local tid = packet.readInt32() 
			
				local rename = this.ModeSuffix(mode) + tid
				
				local mark = (type == 2) ? "QUESTION2.TGA" : "QUESTION1.TGA" ; 
			
				Head.updateHerb(rename,mark)
			break;
			case PacketId.QUESTIONMARKS_REMOVE:
				local tid = packet.readInt32() 		
				local mode = packet.readString();
				local rename = this.ModeSuffix(mode) + tid
				Head.updateHerb(rename,"")
				
				this.Check(tid,mode);
			break;
		}
	}
}

addEventHandler("onPacket", questionMarks.onPacket.bindenv(questionMarks));