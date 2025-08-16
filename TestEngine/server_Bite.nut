//

class Bite{
	function onPlayerBite(pid,kid,data){
		print(pid+" "+kid)
	}
}

addEventHandler("onPlayerBite", Bite.onPlayerBite.bindenv(this));