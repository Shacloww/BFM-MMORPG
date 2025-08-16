if(SERVER_SIDE){
	function getLanguague(pid){
		return (pid in Player) ? Player[pid].Languague : defaultLang;
	}
}

if(CLIENT_SIDE){

	function getLanguague(){
		return ("Lang" in Player) ? Player.Lang : defaultLang;
	}	
}