function addPlacesToTeleport3d(){	
	//
	//
	AreaManager.Add(501,{x = -82579, y = 7071.65, z = 107019},{
		offset = {
			min = 150, //Ile y - min
			max = 150 //Ile y + max
		},
		
		teleport = {
			teleportarea = "Lab_1",
			repeats = 0, //Natychmiast TP! = 0
			onenter = "", //Wiadomosæ po zakoñczeniu tp xD
		}
	},"3D");
	AreaManager.Add(501,{x = -82800, y = 7071.66, z = 107056});
	AreaManager.Add(501,{x = -82847, y = 7071.66, z = 106899});	
	AreaManager.Add(501,{x = -82644, y = 7071.66, z = 106792});	
	//
	//
	AreaManager.Add(502,{x = -72657.3, y = 15059.7, z = 59435.1},{
		offset = {
			min = 150, //Ile y - min
			max = 150 //Ile y + max
		},
		
		teleport = {
			teleportarea = "Lab_2",
			repeats = 0, //Natychmiast TP! = 0
			onenter = "", //Wiadomosæ po zakoñczeniu tp xD
		}	
	},"3D") 
	AreaManager.Add(502,{x = -72431.1, y = 15059, z = 59358.5}) 
	AreaManager.Add(502,{x = -72411.1, y = 15057.8, z = 59058.7}) 
	AreaManager.Add(502,{x = -72770.7, y = 15053.2, z = 59180.4}) 	
	//
	//
	
	AreaManager.Add(503,{x = -147808, y = 9166.98, z = 115403},{
		offset = {
			min = 150, //Ile y - min
			max = 150 //Ile y + max
		},
		
		teleport = {
			teleportarea = "Lab_3",
			repeats = 0, //Natychmiast TP! = 0
			onenter = "", //Wiadomosæ po zakoñczeniu tp xD
		}
	},"3D"); 
	AreaManager.Add(503,{x = -147872, y = 9164.59, z = 115122}) 
	AreaManager.Add(503,{x = -148226, y = 8954.77, z = 115100}) 
	AreaManager.Add(503,{x = -148265, y = 8946.42, z = 115478}) 	
}