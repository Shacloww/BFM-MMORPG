class Log {
	function fileExists(path){
		try 
		{
			file(path, "r+");
			return true
		}
		catch(exception) 
		{
			return false
		}
	}	

	function Add(path, text,data = true){
		local myfile = file(path, "a+");
		if (Log.fileExists(path)){
			local datas = "";
			if(data){
				local data = date();
				datas = "["+data.day+"/"+data.month+" "+data.hour+":"+data.min+"] ";
			}
			myfile.write(datas+""+text + " \n");
			myfile.close();
		}
		else
		{
			print(myfile.errorMsg)	
		}
	}
	
	function Clear(path){
		local myfile = file(path, "w+");
		if(Log.fileExists(path)){	
			myfile.write("");
			myfile.close();	
		}
	}
}