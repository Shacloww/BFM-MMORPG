/*

	Developed by Retrok

*/

class _Tutorial{
	isOpen = false;
	main = null;
	timer = null;
	selectType = "";
	
	constructor(){
		GUI();
	}
	
	function GUI(){
		main = [
			MyInput(1.5 * PPI(),43 * PPI(),26 * PPI(),13.5 * PPI(),1*PPI(),"FONT_OLD_10_WHITE_HI.TGA", "BASIC_BAR2_ELITE.TGA",20.25 * PPI(),256,[226, 201, 180],0.88,0.8),	
			MyButton2(27.25 * PPI(),41 * PPI(),2 * PPI(),2.5 * PPI(),0,"MENU_GREEN_CIRCLE.TGA","FONT_OLD_10_WHITE_HI.TGA",""),	
			MyButton2(0.25 * PPI(),46.75 * PPI(),2.3 * PPI(),6 * PPI(),0,"QUESTION_MARK.TGA","FONT_OLD_10_WHITE_HI.TGA",""),	
		]
	}

	function start(val,text = ""){

		isOpen = val;
		
		if(timer != null){
			killTimer(timer);
			Tutorial.main[0].clearInput();
		}
		if(val){
			Tutorial.selectType = text;
		
			if(LocalStorage.getItem("option_Tutorial") != false && LocalStorage.getItem("tutorial_"+text) != true){	
				Tutorial.main[0].setResponsive(true)
				
				local selectedLanguague = getLanguague()+"_TUTORIALPANEL";
				
				Tutorial.main[0].addLetter(Translate.Get(selectedLanguague,text));
				//Tutorial.main[0].updText();
			
				Tutorial.timer = setTimer(function(){
					Tutorial.start(false)
				}, 10000, 1);			
			}else{
				Tutorial.start(false)
				return;
			}
		}else{
			Tutorial.selectType = "";
		
			Tutorial.main[0].clearInput();
			Tutorial.main[0].updText();
		}
		
		for(local i = 0; i < main.len(); i++){
			if("type" in main[i]){
				main[i].toggle(val);
			}else{
				main[i].visible = val;
			}
		}
	}
	
	function onMouseDown(mouseBtn){
		if(Tutorial != null){
			if(Tutorial.isOpen){
				local cursor = getCursorPosition();
				if(mouseBtn == MOUSE_BUTTONLEFT){
					if(Tutorial.main[1].isClick(cursor.x,cursor.y)){
						LocalStorage.setItem("tutorial_"+Tutorial.selectType, true)
						print(LocalStorage.getItem("tutorial_"+Tutorial.selectType)+"")
						Tutorial.start(false)
					}
				}
			}
		}
	}
}

Tutorial <- _Tutorial();
addEventHandler("onMouseDown", Tutorial.onMouseDown.bindenv(_Tutorial));