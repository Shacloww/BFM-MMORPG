/*
  
  Developed by: Retrok
 
*/

class DeathManager {

	function checkWounded(hp,pid){
        if(hp < 20) {
            if(getPlayerWounded(pid) == false) {
                setPlayerWounded(pid,true);
            }
        }
	}
	
	function setPlayerWounded(pid,toggle){
		if(toggle){
			if(!(getPlayerWounded(pid)))
				onPlayerWoundedHealth();
				
			callEvent("onPlayerWounded", pid);		
		}else{
			callEvent("onPlayerArises", pid);
		}
		Player.Wounded = toggle;
	}
	
	function getPlayerWounded(pid){
		return Player.Wounded;
	}
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			//case PacketId.CHECKWOUNDED_DEATHMANAGER:
			//	this.updateWounded(packet.readBool());
			//break;
		}
	}
	
	function onPlayerChangeHealth(pid,oldHP,newHP){
		if(pid == heroId && Player.LogedIn){	
			this.keepAlive(pid,newHP)
			
			if(newHP < 20){
				this.checkWounded(newHP,pid)
			}			
		}
	}
	
	function keepAlive(pid, hp = null){
		if(hp == null)
			hp = getPlayerHealth(pid);
	
		if(hp < 20){
			 if(getPlayerWounded(pid)){
				onPlayerWoundedHealth();
			 }			
		
			setPlayerHealth(pid,19);	
		}	
	}
	
	function onSink(){
		local newhp = getPlayerHealth(heroId);
		if(newhp < 20){ 
			//setPlayerHealth(heroId,19);
			this.keepAlive(heroId, newhp)
			cancelEvent();
			return;
		}		
	}
	
	function sendWounded(toggle){
		local packet = Packet(PacketId.DEATHMANAGER_UPDATEWOUNDED);
		packet.writeBool(toggle)
		packet.send(RELIABLE);		
	}

	function onPlayerDead(pid) {
		if(pid == heroId){
			//this.keepAlive(kid, newhp);
			cancelEvent();
		}
	}	
	
	function onDamage(data){
		local newhp = getPlayerHealth(heroId) - data.damage
		if(newhp < 20){
			//setPlayerHealth(heroId,19);
			this.keepAlive(heroId, newhp)
			cancelEvent();
			return;
		}
	}
	
	function onAnim(id){
		if(Player.Wounded)
			cancelEvent();
	}
	
	function onPlayerHit(pid,kid,data){

		callEvent("onPlayerBite", pid,kid,data);
	}
	
	function clearAnim(pid){
		stopAni(pid,"S_WOUNDEDB")
	}
	
	function onPlayerWounded(pid){
		setPlayerWeaponMode(pid,0);
		setFreeze(true);
		disableAllControls(false);
		playAni(pid,"S_WOUNDEDB")
		
		//Sync wounded
		this.sendWounded(true);		
	}
	
	function onPlayerArises(pid){
		//Sync wounded
		setFreeze(false);
		disableAllControls(true);
		this.sendWounded(false);		
	}
	
	function onPlayerWoundedHealth(){
		local packet = Packet(PacketId.DEATHMANAGER_UPDATEHP)
		packet.send(RELIABLE)
	}
}

//addEventHandler("onPacket", DeathManager.onPacket.bindenv(DeathManager));
addEventHandler("onPlayerDead", DeathManager.onPlayerDead.bindenv(DeathManager));
addEventHandler("onPlayerChangeHealth", DeathManager.onPlayerChangeHealth.bindenv(DeathManager));
addEventHandler("onAnim", DeathManager.onAnim.bindenv(DeathManager));
addEventHandler("onSink", DeathManager.onSink.bindenv(DeathManager));
addEventHandler("onPlayerWounded", DeathManager.onPlayerWounded.bindenv(DeathManager));
addEventHandler("onPlayerArises", DeathManager.onPlayerArises.bindenv(DeathManager));
addEventHandler("onDamage", DeathManager.onDamage.bindenv(DeathManager));
addEventHandler("onPlayerHit", DeathManager.onPlayerHit.bindenv(DeathManager));
