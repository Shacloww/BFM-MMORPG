/*

	Developed by Retrok
	
*/
local interactTimer = null;

class Objects_Interact{
	constructor(){}

	function onMobInterStartInteraction(pid,obj,type){
		if(pid == heroId){
			local vob = _Vob.Get(getVobIdFromPtr(obj))
			if(vob){
				local packet = Packet(PacketId.INTER_OBJECT_START)
				packet.writeInt32(vob.uid)
				packet.writeInt32(type)
				packet.send(RELIABLE);
				
				if(interactTimer != null){
					killTimer(interactTimer);
					interactTimer = null;
				}
				
				interactTimer = setTimer(function(vobid){
					dialogPanel.open(vobid,"OBJECT", true)
				}, 1000, 1, vob.id);				
			}
		}
	}
	
	function onMobInterStopInteraction(pid,obj,type){
		if(pid == heroId){
			local vob = _Vob.Get(getVobIdFromPtr(obj))
			if(vob){
				local packet = Packet(PacketId.INTER_OBJECT_STOP)
				packet.writeInt32(vob.uid)
				packet.writeInt32(type)
				packet.send(RELIABLE);
			}
		}
	}	
	
	function onMobInterStateChange(pid,obj,type,from,to){
		if(pid == heroId){
			local vob = _Vob.Get(getVobIdFromPtr(obj))
			if(vob){
				local packet = Packet(PacketId.INTER_OBJECT_STATECHANGE)
				packet.writeInt32(vob.uid)
				packet.writeInt32(type)
				packet.writeInt8(from)
				packet.writeInt8(to)
				packet.send(RELIABLE);
			}
		}
	}
}

Objects.Interaction <- Objects_Interact();
addEventHandler("onMobInterStartInteraction", Objects.Interaction.onMobInterStartInteraction.bindenv(Objects_Interact));
addEventHandler("onMobInterStopInteraction", Objects.Interaction.onMobInterStopInteraction.bindenv(Objects_Interact));
addEventHandler("onMobInterStateChange", Objects.Interaction.onMobInterStateChange.bindenv(Objects_Interact));