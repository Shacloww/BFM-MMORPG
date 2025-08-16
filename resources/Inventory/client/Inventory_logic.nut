/*

	Developed by Retrok

*/
local invPartToNumber = {
	["HELMET"] = {id = 1, txt = "INV_HELM_BACKGROUND.TGA"},
	["BODY"] = {id = 2 txt = "INV_CHEST_BACKGROUND.TGA"},
	["GLOVES"] = {id = 3 txt = "INV_GLOVES_BACKGROUND.TGA"},
	["SHOES"] = {id = 4 txt = "INV_BOOTS_BACKGROUND.TGA"},
	["COSTUME"] = {id = 5 txt = "INV_BACK_BACKGROUND.TGA"},
	["AMULET"] = {id = 6 txt = "INV_NECK_BACKGROUND.TGA"},
	["RING_1"] = {id = 7 txt = "INV_RING_BACKGROUND.TGA"},
	["RING_2"] = {id = 8 txt = "INV_RING_BACKGROUND.TGA"},
	["STRIP"] = {id = 9 txt = "INV_PAS_BACKGROUND.TGA"},
	["ARROW"] = {id = 10 txt = "INV_ARROWS_BACKGROUND.TGA"},
	["BELT"] = {id = 10 txt = "INV_ARROWS_BACKGROUND.TGA"},
	["MEELE"] = {id = 11 txt = "INV_MELEE_BACKGROUND.TGA"},
	["RANGED"] = {id = 12 txt = "INV_RANGE_BACKGROUND.TGA"},
	["SHIELD"] = {id = 13 txt = "INV_SHIELD_BACKGROUND.TGA"},
	//Runy
	["RUNE_1"] = {id = 1 txt = "RUNE_BACKGROUND_ROUND.TGA"},
	["RUNE_2"] = {id = 2 txt = "RUNE_BACKGROUND_ROUND.TGA"},
	["RUNE_3"] = {id = 3 txt = "RUNE_BACKGROUND_ROUND.TGA"},
	["RUNE_4"] = {id = 4 txt = "RUNE_BACKGROUND_ROUND.TGA"},
}

local invPartName = {
	["HELMET"] = "He³m",
	["BODY"] = "Klatka",
	["GLOVES"] = "Rêkawice",
	["SHOES"] = "Buty",
	["COSTUME"] = "Kostium",
	["AMULET"] = "Amulet",
	["RING"] = "Pierœcieñ",
	["STRIP"] = "Pas",
	["ARROWS"] = "Strza³a",
	["BELTS"] = "Be³t",
	["1H"] = "Broñ jednorêczna",
	["2H"] = "Broñ dwurêczna",
	["BOW"] = "£uk",
	["CBOW"] = "Kusza",
	["SHIELD"] = "Tarcza, Lewa Rêka",
	["MATERIAL"] = "Materia³",
	["CONSTRUCTION"] = "Budowlane",
	["TOOLS"] = "Narzêdzie",
	["SPEEL"] = "Czar",
	["POTION"] = "Mikstura",
	["FOOD"] = "Gotowanie, Alchemia",
	["CRYSTAL"] = "Kryszta³",
	["BOOK"] = "Ksiêga",
	["LETTER"] = "List",
	["JOURNAL"] = "Dziennik",
	["SEALEDLETTER"] = "Zapieczêtowany list",
	["SHEET"] = "Kartka papieru",
	["SKILLBOOK"] = "Ksiêga umiejêtnoœci",
}

local colorAttainability = {
	["LOWQUALITY"] = ["Kiepskiej jakoœci",245, 132, 132],
	["COMMON"] = ["Normalny",255,255,255],
	["HIGHQUALITY"] = ["Wysokiej jakoœci",108, 164, 204],
	["RARE"] = ["Rzadki",44, 201, 162],
	["EPIC"] = ["Epicki",99, 39, 184],
	["UNIQUE"] = ["Unikalny",143, 11, 55],
	["LEGENDARY"] = ["Legendarny",219, 102, 48],
	["MYSTIC"] = ["Mistyczny",171, 9, 173],
}

local ItemList = {};
local ItemsId = {};
local ItemsSort = [];
EquipedList <- {};
local Description = {
	[1] = {},
	[2] = {},
	[3] = {},
	[4] = {},
	[5] = {},
};
local CrystalSlots = {};
local Cumulative = {};

class Inventory {
	optionRender = true;
	isOpen = false;
	invGui = null;
	invGuiTxt = null;
	invStatistics = null;
	invRunes = null;
	invMissions = null;
	invEq = null;
	bgTxt = null;
	bgPaper = null;
	bgRune = null;
	descTxt = null;
	invStatisticsText = null;
	pressedEq = false;
	selectDescId = -1;
	otherDescription = false;
	selectDescOption = null;
	invOption = 14; //Opcje od 14 do 18... (14-13=1)
	begin = 0;
	selectedItem = -1;
	descWidth = 0;
	invDrop = null;
	currDropInput = -1;
	dropPanel = false;
	InvMoveIcon = -1;
	moveIcon = null;
	delayCountMoveIcon = 0;
	iconPressed = false;
	delayInteractItem = time();
	isOpenCumulative = false;
	inventoryLimitBtn = null;
	selectedHeader = 1;
	cooldown = 0;
	
	constructor(){
		cooldown = getTickCount();
		GUI();
	}
	
	function GUI(){
		guiValidate.registerMenu("INVENTORY",this)
	
		delayInteractItem = time()
	
		moveIcon = MyItem(0,0, 2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", "", "", "INV_BACKGROUND_SLOT.TGA",1.5*PPI())
	
		bgTxt = Texture(60 * PPI(),25 * PPI(),22 * PPI(),40 * PPI(),"BIG_BAR.TGA")
		bgPaper = Texture(61 * PPI(),28 * PPI(),18.5 * PPI(),35.5 * PPI(),"PAPER_02.TGA")
		bgRune = Texture(59 * PPI(),31.5 * PPI(),23 * PPI(),28 * PPI(),"BGRUNES.TGA")
		descTxt = Texture(0,0,0,0,"INFO_WINDOW.TGA")
	
		inventoryLimitBtn = MyButton2(75 * PPI(),62.5 * PPI(),6.5 * PPI(),2 * PPI(), 0, "INVENTORY_FRAME_LITTLE_LONG_R.TGA","FONT_OLD_10_WHITE_HI.TGA","0/50",[226, 201, 180]),
	
		invGuiTxt = {
			[0] = Texture(60 * PPI(),25 * PPI(),22 * PPI(),40 * PPI(),"INVENTORY_BAR.TGA"),
			[1] = Texture(60 * PPI(),65.1 * PPI(),22 * PPI(),8 * PPI(),"LIL_BAR.TGA"),
		}
	
		invGui = {
			[0] = MyButton2(62 * PPI(),22 * PPI(),18 * PPI(),6 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_10_WHITE_HI.TGA","Retrok"),
			//Slot left
			[1] = MyButton2(60.9 * PPI(),(29+(6.5*0)) * PPI(),3.5 * PPI(),6 * PPI(),0,"INV_HELM_BACKGROUND.TGA","FONT_OLD_10_WHITE_HI.TGA","1"), //He³m
			[2] = MyButton2(60.9 * PPI(),(29+(6.5*1)) * PPI(),3.5 * PPI(),6 * PPI(),0,"INV_CHEST_BACKGROUND.TGA","FONT_OLD_10_WHITE_HI.TGA","1"), //Klata
			[3] = MyButton2(60.9 * PPI(),(29+(6.5*2)) * PPI(),3.5 * PPI(),6 * PPI(),0,"INV_GLOVES_BACKGROUND.TGA","FONT_OLD_10_WHITE_HI.TGA","1"), //Rêkawice
			[4] = MyButton2(60.9 * PPI(),(29+(6.5*3)) * PPI(),3.5 * PPI(),6 * PPI(),0,"INV_BOOTS_BACKGROUND.TGA","FONT_OLD_10_WHITE_HI.TGA","1"), //Buty
			[5] = MyButton2(60.9 * PPI(),(29+(6.5*4)) * PPI(),3.5 * PPI(),6 * PPI(),0,"INV_BACK_BACKGROUND.TGA","FONT_OLD_10_WHITE_HI.TGA","1"), //Kostium
			//Slot right
			[6] = MyButton2(77.7 * PPI(),(29+(6.5*0)) * PPI(),3.5 * PPI(),6 * PPI(),0,"INV_NECK_BACKGROUND.TGA","FONT_OLD_10_WHITE_HI.TGA","1"), //Naszyjnik
			[7] = MyButton2(77.7 * PPI(),(29+(6.5*1)) * PPI(),3.5 * PPI(),6 * PPI(),0,"INV_RING_BACKGROUND.TGA","FONT_OLD_10_WHITE_HI.TGA","1"), //Pierœcieñ 1
			[8] = MyButton2(77.7 * PPI(),(29+(6.5*2)) * PPI(),3.5 * PPI(),6 * PPI(),0,"INV_RING_BACKGROUND.TGA","FONT_OLD_10_WHITE_HI.TGA","1"), //Pierœcieñ 2
			[9] = MyButton2(77.7 * PPI(),(29+(6.5*3)) * PPI(),3.5 * PPI(),6 * PPI(),0,"INV_PAS_BACKGROUND.TGA","FONT_OLD_10_WHITE_HI.TGA","1"),//Pas
			[10] = MyButton2(77.7 * PPI(),(29+(6.5*4)) * PPI(),3.5 * PPI(),6 * PPI(),0,"INV_ARROWS_BACKGROUND.TGA","FONT_OLD_10_WHITE_HI.TGA","1"),//Strza³y
			//Down xD pszemek ty kurwo
			[11] = MyButton2(64.4 * PPI(),66.1 * PPI(),4 * PPI(),6 * PPI(),0,"INV_MELEE_BACKGROUND.TGA","FONT_OLD_10_WHITE_HI.TGA","1"),//Broñ bia³a
			[12] = MyButton2(68.9 * PPI(),66.1 * PPI(),4 * PPI(),6 * PPI(),0,"INV_RANGE_BACKGROUND.TGA","FONT_OLD_10_WHITE_HI.TGA","1"),//Broñ dystansowa
			[13] = MyButton2(73.4 * PPI(),66.1 * PPI(),4 * PPI(),6 * PPI(),0,"INV_SHIELD_BACKGROUND.TGA","FONT_OLD_10_WHITE_HI.TGA","1"),//Tarcza
			//Options
			[14] = MyButton2(57 * PPI(),(33+(5.5*0)) * PPI(),3 * PPI(),5 * PPI(),0,"OPTION_INV_CHAR.TGA","FONT_OLD_10_WHITE_HI.TGA","1"), //Postaæ
			[15] = MyButton2(57 * PPI(),(33+(5.5*1)) * PPI(),3 * PPI(),5 * PPI(),0,"OPTION_INV_EQ.TGA","FONT_OLD_10_WHITE_HI.TGA","1"), //Itemy
			[16] = MyButton2(57 * PPI(),(33+(5.5*2)) * PPI(),3 * PPI(),5 * PPI(),0,"OPTION_INV_SKILLS.TGA","FONT_OLD_10_WHITE_HI.TGA","1"), //Skille
			[17] = MyButton2(57 * PPI(),(33+(5.5*3)) * PPI(),3 * PPI(),5 * PPI(),0,"OPTION_INV_RUNES.TGA","FONT_OLD_10_WHITE_HI.TGA","1"), //Runy i zwoje
			[18] = MyButton2(57 * PPI(),(33+(5.5*4)) * PPI(),3 * PPI(),5 * PPI(),0,"OPTION_INV_QUEST.TGA","FONT_OLD_10_WHITE_HI.TGA","1"), //Misje
		}
		
		invEq = {
			[0] = MyButton2(62 * PPI(),22 * PPI(),18 * PPI(),6 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_10_WHITE_HI.TGA","Ekwipunek"),
			[1] = MyStripe(79.5 * PPI(), 31.4 * PPI(), 1.7 * PPI(), 28 * PPI(), 1.39 * PPI(), 3 * PPI(), "SCROLL_FRAME.TGA", "MID_BUTTON_VERT.TGA"),
			[2] = MyButton2(79.5 * PPI(),29.2 * PPI(),1.7 * PPI(),1.7 * PPI(),0,"MINI_ARROW_TOP2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[3] = MyButton2(79.5 * PPI(),59.9 * PPI(),1.7 * PPI(),1.7 * PPI(),0,"MINI_ARROW_BOT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			
			[4] = MyButton2(61 * PPI(),67.1 * PPI(),3.8 * PPI(),4 * PPI(),0,"MINI_HEAD1.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[5] = MyButton2((61+(4*1)) * PPI(),67.1 * PPI(),3.8 * PPI(),4 * PPI(),0,"MINI_HEAD5-T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[6] = MyButton2((61+(4*2)) * PPI(),67.1 * PPI(),3.8 * PPI(),4 * PPI(),0,"MINI_HEAD3-T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[7] = MyButton2((61+(4*3)) * PPI(),67.1 * PPI(),3.8 * PPI(),4 * PPI(),0,"MINI_HEAD4-T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[8] = MyButton2((61+(4*4)) * PPI(),67.1 * PPI(),3.8 * PPI(),4 * PPI(),0,"MINI_HEAD2-T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
		}
		
		invStatistics = {//16
			[0] = MyButton2(62 * PPI(),22 * PPI(),18 * PPI(),6 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_10_WHITE_HI.TGA","Statystyki"),
			
			[1] = MyButton2(60.35 * PPI(),29 * PPI(),10.5 * PPI(),4 * PPI(),0,"INVENTORY_BUTTON2.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//Level
			[2] = MyButton2(60.55 * PPI(),29.25 * PPI(),2.5 * PPI(),3.5 * PPI(),0,"LEVEL_ICON.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//Level
			
			[31] = MyButton2(71 * PPI(),(29+(4.5*0)) * PPI(),10.5 * PPI(),4 * PPI(),0,"INVENTORY_BUTTON2.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//punkty nauki
			[32] = MyButton2(71.2 * PPI(),(29.25+(4.5*0)) * PPI(),2.5 * PPI(),3.5 * PPI(),0,"LP_ICON.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//punkty nauki			
			
			[3] = MyButton2(71 * PPI(),(29+(4.5*1)) * PPI(),10.5 * PPI(),4 * PPI(),0,"INVENTORY_BUTTON2.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//Hp
			[4] = MyButton2(71.2 * PPI(),(29.25+(4.5*1)) * PPI(),2.5 * PPI(),3.5 * PPI(),0,"HP_ICON.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//Hp
			
			[5] = MyButton2(60.35 * PPI(),(29+(4.5*1)) * PPI(),10.5 * PPI(),4 * PPI(),0,"INVENTORY_BUTTON2.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//Mana
			[6] = MyButton2(60.55 * PPI(),(29.25+(4.5*1)) * PPI(),2.5 * PPI(),3.5 * PPI(),0,"MANA_ICON.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//Mana
			[7] = MyButton2(71 * PPI(),(29+(4.5*2)) * PPI(),10.5 * PPI(),4 * PPI(),0,"INVENTORY_BUTTON2.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//Str
			[8] = MyButton2(71.2 * PPI(),(29.25+(4.5*2)) * PPI(),2.5 * PPI(),3.5 * PPI(),0,"STR_ICON.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//Str
			
			[9] = MyButton2(60.35 * PPI(),(29+(4.5*2)) * PPI(),10.5 * PPI(),4 * PPI(),0,"INVENTORY_BUTTON2.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//dex
			[10] = MyButton2(60.55 * PPI(),(29.25+(4.5*2)) * PPI(),2.5 * PPI(),3.5 * PPI(),0,"DEX_ICON.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//dex
			[11] = MyButton2(71 * PPI(),(29+(4.5*3)) * PPI(),10.5 * PPI(),4 * PPI(),0,"INVENTORY_BUTTON2.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//int
			[12] = MyButton2(71.2 * PPI(),(29.25+(4.5*3)) * PPI(),2.5 * PPI(),3.5 * PPI(),0,"INT_ICON.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//int
			
			[13] = MyButton2(60.35 * PPI(),(29+(4.5*3)) * PPI(),10.5 * PPI(),4 * PPI(),0,"INVENTORY_BUTTON2.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//Wit
			[14] = MyButton2(60.55 * PPI(),(29.25+(4.5*3)) * PPI(),2.5 * PPI(),3.5 * PPI(),0,"WIT_ICON.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//Wit
			[15] = MyButton2(71 * PPI(),(29+(4.5*4)) * PPI(),10.5 * PPI(),4 * PPI(),0,"INVENTORY_BUTTON2.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//M¹droœæ
			[16] = MyButton2(71.2 * PPI(),(29.25+(4.5*4)) * PPI(),2.5 * PPI(),3.5 * PPI(),0,"MAD_ICON.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//M¹droœæ
			
			[17] = MyButton2(60.35 * PPI(),(29+(4.5*4)) * PPI(),10.5 * PPI(),4 * PPI(),0,"INVENTORY_BUTTON2.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//1h
			[18] = MyButton2(60.55 * PPI(),(29.25+(4.5*4)) * PPI(),2.5 * PPI(),3.5 * PPI(),0,"1H_ICON.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//1h
			[19] = MyButton2(71 * PPI(),(29+(4.5*5)) * PPI(),10.5 * PPI(),4 * PPI(),0,"INVENTORY_BUTTON2.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//2h
			[20] = MyButton2(71.2 * PPI(),(29.25+(4.5*5)) * PPI(),2.5 * PPI(),3.5 * PPI(),0,"2H_ICON.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//2h
			
			[21] = MyButton2(60.35 * PPI(),(29+(4.5*5)) * PPI(),10.5 * PPI(),4 * PPI(),0,"INVENTORY_BUTTON2.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//bow cbow
			[22] = MyButton2(60.55 * PPI(),(29.25+(4.5*5)) * PPI(),2.5 * PPI(),3.5 * PPI(),0,"BOWCBOW_ICON.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//bow cbow
			[23] = MyButton2(71 * PPI(),(29+(4.5*6)) * PPI(),10.5 * PPI(),4 * PPI(),0,"INVENTORY_BUTTON2.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//reg hp
			[24] = MyButton2(71.2 * PPI(),(29.25+(4.5*6)) * PPI(),2.5 * PPI(),3.5 * PPI(),0,"REGENHP_ICON.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//reg hp
			
			[25] = MyButton2(60.35 * PPI(),(29+(4.5*6)) * PPI(),10.5 * PPI(),4 * PPI(),0,"INVENTORY_BUTTON2.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//reg mana
			[26] = MyButton2(60.55 * PPI(),(29.25+(4.5*6)) * PPI(),2.5 * PPI(),3.5 * PPI(),0,"REGENMP_ICON.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//reg mana
			[27] = MyButton2(71 * PPI(),(29+(4.5*7)) * PPI(),10.5 * PPI(),4 * PPI(),0,"INVENTORY_BUTTON2.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//percepcja
			[28] = MyButton2(71.2 * PPI(),(29.25+(4.5*7)) * PPI(),2.5 * PPI(),3.5 * PPI(),0,"PER_ICON.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//percepcja
			
			[29] = MyButton2(60.35 * PPI(),(29+(4.5*7)) * PPI(),10.5 * PPI(),4 * PPI(),0,"INVENTORY_BUTTON2.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//kondycja
			[30] = MyButton2(60.55 * PPI(),(29.25+(4.5*7)) * PPI(),2.5 * PPI(),3.5 * PPI(),0,"ENDURANCE_ICON.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//kondycja
			
			[33] = MyButton2(65.35 * PPI(),(29+(4.5*8)) * PPI(),10.5 * PPI(),4 * PPI(),0,"INVENTORY_BUTTON2.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//karma
			[34] = MyButton2(65.55 * PPI(),(29.25+(4.5*8)) * PPI(),2.5 * PPI(),3.5 * PPI(),0,"REPUTATION_ICON.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//karma			
		}
		
		invStatisticsText = {
			[0] = MyText(63 * PPI(), (29.75+(4.45*0)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Level"),	
			[29] = MyText(74 * PPI(), (29.75+(4.45*0)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Punkty nauki"),
			
			[1] = MyText(74 * PPI(), (29.75+(4.45*1)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Zdrowie"),		
			[2] = MyText(63 * PPI(), (29.75+(4.45*1)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Mana"),		
			[3] = MyText(74 * PPI(), (29.75+(4.45*2)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Si³a"),		
			[4] = MyText(63 * PPI(), (29.75+(4.45*2)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Zrêcznoœæ"),		
			[5] = MyText(74 * PPI(), (29.75+(4.45*3)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Inteligencja"),		
			[6] = MyText(63 * PPI(), (29.75+(4.45*3)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Witalnoœæ"),		
			[7] = MyText(74 * PPI(), (29.75+(4.45*4)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","M¹droœæ"),		
			[8] = MyText(63 * PPI(), (29.75+(4.45*4)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Jednorêczna"),		
			[9] = MyText(74 * PPI(), (29.75+(4.45*5)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Dwurêczna"),		
			[10] = MyText(63 * PPI(), (29.75+(4.45*5)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","£uki i kusze"),		
			[11] = MyText(74 * PPI(), (29.75+(4.45*6)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Reg zdrowia"),		
			[12] = MyText(63 * PPI(), (29.75+(4.45*6)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Reg many"),		
			[13] = MyText(74 * PPI(), (29.75+(4.45*7)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Percepcja"),
			
			[28] = MyText(63 * PPI(), (29.75+(4.45*7)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Kondycja"),			
			[33] = MyText(68 * PPI(), (29.75+(4.45*8)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","Karma"),			
			
			[14] = MyText(63 * PPI(), (30.9+(4.55*0)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","1"),
			[15] = MyText(74 * PPI(), (30.9+(4.55*1)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","100"),
			[16] = MyText(63 * PPI(), (30.9+(4.55*1)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","1"),
			[17] = MyText(74 * PPI(), (30.9+(4.55*2)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","100"),
			[18] = MyText(63 * PPI(), (30.9+(4.55*2)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","1"),
			[19] = MyText(74 * PPI(), (30.9+(4.55*3)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","100"),
			[20] = MyText(63 * PPI(), (30.9+(4.55*3)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","1"),
			[21] = MyText(74 * PPI(), (30.9+(4.55*4)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","100"),
			[22] = MyText(63 * PPI(), (30.9+(4.5*4)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","1%"),
			[23] = MyText(74 * PPI(), (30.9+(4.5*5)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","1%"),
			[24] = MyText(63 * PPI(), (30.9+(4.5*5)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","1%"),
			[25] = MyText(74 * PPI(), (30.9+(4.5*6)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","10"),
			[26] = MyText(63 * PPI(), (30.9+(4.5*6)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","10"),
			[27] = MyText(74 * PPI(), (30.9+(4.5*7)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","10%"),
			[30] = MyText(74 * PPI(), (30.9+(4.55*0)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","0"),//Pn
			[31] = MyText(63 * PPI(), (30.9+(4.55*7)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","0"),//Kondycja
			[32] = MyText(68 * PPI(), (30.9+(4.55*8)) * PPI(),8 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA","0"),//Kondycja
		}
		
		invRunes = {
			[0] = MyButton2(62 * PPI(),22 * PPI(),18 * PPI(),6 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_10_WHITE_HI.TGA","Runy i zwoje"),
			[1] = MyButton2(64.5 * PPI(),38 * PPI(),4 * PPI(),4 * PPI(),0,"RUNE_BACKGROUND_ROUND.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[2] = MyButton2(64.8 * PPI(),49.5 * PPI(),4 * PPI(),4 * PPI(),0,"RUNE_BACKGROUND_ROUND.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[3] = MyButton2(72.8 * PPI(),38 * PPI(),4 * PPI(),4 * PPI(),0,"RUNE_BACKGROUND_ROUND.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[4] = MyButton2(72.8 * PPI(),49.5 * PPI(),4 * PPI(),4 * PPI(),0,"RUNE_BACKGROUND_ROUND.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
		}
		
		invMissions = {
			[0] = MyButton2(62 * PPI(),22 * PPI(),18 * PPI(),6 * PPI(),0,"NAME_FRAME_MID_READY.TGA","FONT_OLD_10_WHITE_HI.TGA","Dziennik zadañ"),
		}
		
		invDrop = {
			[0] = Texture(30 * PPI(),28 * PPI(),26 * PPI(),20 * PPI(),"BIG_BAR.TGA"),
			[1] = MyButton2(34 * PPI(),40 * PPI(),18 * PPI(),5 * PPI(),0,"LONG_BUTTON_OFF.TGA","FONT_OLD_10_WHITE_HI.TGA","Akceptuj"),
			[2] = MyButton2(30.5 * PPI(),45.25 * PPI(),2 * PPI(),2.5 * PPI(),0,"MINI_ARROW_LEFT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
			[3] = MyInput(32 * PPI(),34 * PPI(),22 * PPI(),3 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA", "THIN_FRAME.TGA",0,25),
			[4] = MyText(32 * PPI(),31 * PPI(),22 * PPI(),0,"FONT_OLD_10_WHITE_HI.TGA",""),
		}
	}
	
	function getItemInventory(id){
		if(id in ItemList){
			return ItemList[id];
		}
		return false;
	}
	
	function addItemToInventory(data){
		local _instance = "Instance" in data ? data.Instance : Daedalus.index("ITMI_GOLD");
		if(_instance == -1)
			return;
		
		local syncid = GetFreeId(getItemInstanceFromIndex(_instance));
		local _uid = "Id" in data ? data.Id : -1;
		local _amount = "Amount" in data ? data.Amount : 1;
		local _use = "Use" in data ? data.Use : 0;
		/*
		foreach(idparam in Item.getParameters()){
			if(!((idparam).tolower() in data.Parameters))
				data.Parameters[(idparam).tolower()] <- null; 
		}
		*/
		if(_uid in ItemsId){
			local it = ItemList[ItemsId[_uid]];
			if(it.uid == _uid){
				if("crystals" in data.Parameters){
					if(!("crystals" in ItemList[ItemsId[_uid]].parameters))
						ItemList[ItemsId[_uid]].parameters.crystals <- {};
					
					if(ItemList[ItemsId[_uid]].parameters.crystals != data.Parameters.crystals){
						ItemList[ItemsId[_uid]].parameters.crystals = data.Parameters.crystals;
						if(inventory.invOption == 15){
							inventory.hideDescription()
						}
					}
				}
				
				hud.updateAmountItem(_uid,_amount);
				
				if(_amount <= 0){
					(it.item).toggle(false);
					(it.item).bgtoggle(false);	
					
					//Jeœli jest za³o¿ony item
					foreach(_id , data in EquipedList){
						if(ItemsId[_uid] == data.id){
							ItemList[data.id].isUse = 0;
							unequipItem(heroId,getItemInstanceFromIndex(data.inst));
							local _result = data.inst;
							
							local num = invPartToNumber[_id];
							if(_id != "RUNE_1" && _id != "RUNE_2" && _id != "RUNE_3" && _id != "RUNE_4"){
								if(inventory.invGui[num.id].type == "myItem"){
									local size = inventory.invGui[num.id].getBgSize();
									local pos = inventory.invGui[num.id].getBgPosition();	
									inventory.invGui[num.id] = MyButton2(pos[0],pos[1],size[0],size[1],0,num.txt,"FONT_OLD_10_WHITE_HI.TGA","1");							
								}
								
								if(_id == "RANGED"){
									local num = invPartToNumber["ARROW"];
									if(inventory.invGui[num.id].type == "myItem"){
										local size = inventory.invGui[num.id].getBgSize();
										local pos = inventory.invGui[num.id].getBgPosition();	
										inventory.invGui[num.id] = MyButton2(pos[0],pos[1],size[0],size[1],0,num.txt,"FONT_OLD_10_WHITE_HI.TGA","1");
									}
								}
								
								if(inventory.invOption == 14)
									inventory.invGui[num.id].toggleTxt(true);
							}else{
								if(inventory.invRunes[num.id].type == "myItem"){
									local size = inventory.invRunes[num.id].getBgSize();
									local pos = inventory.invRunes[num.id].getBgPosition();	
									inventory.invRunes[num.id] = MyButton2(pos[0],pos[1],size[0],size[1],0,num.txt,"FONT_OLD_10_WHITE_HI.TGA","1");							
								}
								
								if(inventory.invOption == 17)
									inventory.invRunes[num.id].toggleTxt(true);
							}
							
							delete EquipedList[_id];
						}
					}
					
					delete ItemList[ItemsId[_uid]]
					removeFromSort(ItemsId[_uid]);
					delete ItemsId[_uid];
					if(inventory.invOption == 15 && inventory.isOpen)
						updateInventory();
					return;
				}else{
					it.amount = _amount;
					(it.item).setCountText(_amount.tostring());
					
					if(getItemInstanceFromIndex(_instance) == "ITMI_GOLD") //dodaæ event bo to lypa
						globalPanel.updateGold();					
					
					if(inventory.invOption == 15){
						if((it.item).getitstatus() == false)
							(it.item).ittoggle(true);
					}				
					
					return;
				}
			}
		}
		///
		local iteminstance = getItemInstanceFromIndex(_instance)
		local _level = "";
		local it = Item.Get(getItemInstanceFromIndex(_instance));
		if(it != null){
			_level = "level" in it ? "+"+it.level : "";
			if(!optionRender){
				iteminstance = "texture" in it ? it.texture : _instance;
			}
		}
		///		
		
		local _item = MyItem(0,0, 2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", _amount.tostring(), _level, iteminstance, "INV_BACKGROUND_SLOT.TGA",2*PPI(), {color2 = [255,0,0]});
		
		if(!(_uid in ItemsId)){
			ItemList[syncid] <- {
				syncid = syncid,
				item = _item,
				uid = _uid,
				instance = _instance,
				amount = _amount,
				isUse = _use,
				//Parameters
				parameters = data.Parameters
			}
			ItemsSort.append(syncid);
			ItemsSort.sort();
			ItemsId[_uid] <- syncid;
		}

		if(_use == 1){
			interactItem(_instance,syncid,_uid)
		}
		
		if(inventory.invOption == 15 && inventory.isOpen)
			updateInventory();
	}
	
	function updateInstance(uid,_instance){
		if(uid in ItemsId){
			if(ItemsId[uid] in ItemList)
				ItemList[ItemsId[uid]].instance = _instance;
		}
	}
	
	function getGoldCount(){
		foreach(id, data in ItemList){
			if(getItemInstanceFromIndex(data.instance) == "ITMI_GOLD")
				return data.amount;
		}
		
		return 0;
	}
	
	function getItemCount(instance){
		foreach(id, data in ItemList){
			if(getItemInstanceFromIndex(data.instance) == instance)
				return data.amount;
		}
		
		return 0;	
	}
	
	function removeFromSort(id){
		foreach(_id, v in ItemsSort){
			if(id == v)
				ItemsSort.remove(_id);
		}
	}
	
	function changeRenderOrIcon(toggle){
		foreach(id, data in ItemList){
			local iteminstance = getItemInstanceFromIndex(data.instance);
			local _level = "";
			if(!toggle){
				local it = Item.Get(iteminstance);
				if(it != null){
					_level = "level" in it ? "+"+it.level : "";
					iteminstance = "texture" in it ? it.texture : getItemInstanceFromIndex(data.instance);
				}
			}
			
			local _item = MyItem(0,0, 2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", data.amount.tostring(), _level, iteminstance, "INV_BACKGROUND_SLOT.TGA",2*PPI());
			_item.itcolor(255,0,0);		

			data.item = _item;
		}
	}
	
	function removeItemFromInventory(uid){
		if(uid in ItemsId){
			if(ItemsId[uid] in ItemList)
				delete ItemList[ItemsId[uid]];
				
			removeFromSort(ItemsId[uid]);
				
			delete ItemsId[uid];
		}
	}
	
	function selectHeader(id){
		if(selectedHeader != id){
			local rpos = invEq[1].getSliderPosition();
			invEq[1].setSliderPosition(rpos[0],31.75 * PPI());
			
			begin = 0;
		}
		selectedHeader = id;
		updateInventory();
	}
	
	function GetFreeId(instance){
		local i = -1;
		local it = Item.Get(instance);
		if(it != null){
			if(it.type == "ARMOR")
				i = 1;
				
			if(it.type == "JEWELRY")
				i = 250;
				
			if(it.type == "WEAPON")
				i = 500;
				
			if(it.type == "SPEEL")
				i = 750;
				
			if(it.type == "ENHANCER")
				i = 1000;
		}
		
		if(i == -1)
			i = 1250;

		while (i in ItemList)
			++i;

		return i;
	}
	
	function getIt(id){
		if(id in ItemsId)
			return ItemList[ItemsId[id]];
			
		return null;
	}
	
	function updateFillingInventory(){
		local bon = Player.Bonuses.invSlot + 50;
	
		inventory.inventoryLimitBtn.Update(ItemList.len()+"/"+bon)
	}

	function showItemsInventory(){
		local firstLabel = 1;
		local nextLabel = 1;
		local count = 0;
		foreach(id, dat in ItemsSort){
			local data = ItemList[dat];
			if(id >= begin){
				local it = Item.Get(getItemInstanceFromIndex(data.instance));
				if(it != null){
					local typ = ("missionItem" in it) ? "MISSION" : it.type;
					if(selectedHeader == 1 || (selectedHeader >= 2 && Config.getBookmarks(selectedHeader,typ) != null)){
						if(firstLabel >= 1 || firstLabel <= 5){
							if(firstLabel == 5){
								firstLabel = 1;
								nextLabel++;
							}
							local pos_x = (58.5+(4.25*firstLabel))*PPI();
							local pos_y = (24.8+(5.25*nextLabel))*PPI();
								
							(data.item).changeInvItem(pos_x,pos_y);
								
							firstLabel++
						}

						if(count <= 23){
							(data.item).toggle(true);
							(data.item).bgtoggle(true);
						}else{
							(data.item).toggle(false);
							(data.item).bgtoggle(false);
							(data.item).changeInvItem(-25*PPI(),-25*PPI());
						}
					}else{
						if(dat != selectedItem)
							(data.item).setBgColor(255,255,255);

						(data.item).changeInvItem(-25*PPI(),-25*PPI());
						(data.item).toggle(false);
						(data.item).bgtoggle(false);						
					}
				}else{
					if(dat != selectedItem)
						(data.item).setBgColor(255,255,255);

					(data.item).changeInvItem(-25*PPI(),-25*PPI());
					(data.item).toggle(false);
					(data.item).bgtoggle(false);			
				}
			}else{
				if(dat != selectedItem)
					(data.item).setBgColor(255,255,255);

				(data.item).changeInvItem(-25*PPI(),-25*PPI());
				(data.item).toggle(false);
				(data.item).bgtoggle(false);
			}		
			count++;
		}
	}
	
	function updateInventory(){
		inventory.updateFillingInventory();
		local firstLabel = 1;
		local nextLabel = 1;	
		local count = 0;
		foreach(id, dat in ItemsSort){
			local data = ItemList[dat];
			if(id >= begin){
				local it = Item.Get(getItemInstanceFromIndex(data.instance));
				if(it != null){
					local typ = ("missionItem" in it) ? "MISSION" : it.type; 
					if(selectedHeader == 1 || (selectedHeader >= 2 && Config.getBookmarks(selectedHeader,typ) != null)){		
						if(count <= 23){
							if(firstLabel >= 1 || firstLabel <= 5){
								if(firstLabel == 5){
									firstLabel = 1;
									nextLabel++;
								}
								local pos_x = (58.5+(4.25*firstLabel))*PPI();
								local pos_y = (24.8+(5.25*nextLabel))*PPI();
										
								(data.item).changeInvItem(pos_x,pos_y);
										
								firstLabel++
							}
							(data.item).toggle(true);
							(data.item).bgtoggle(true);
							count++;
						}else{
							(data.item).toggle(false);
							(data.item).bgtoggle(false);			
						}
					}else{
						if(dat != selectedItem)
							(data.item).setBgColor(255,255,255);
						
						(data.item).changeInvItem(-25*PPI(),-25*PPI());
						(data.item).toggle(false);
						(data.item).bgtoggle(false);						
					}
				}else{
					if(dat != selectedItem)
						(data.item).setBgColor(255,255,255);
					
					(data.item).changeInvItem(-25*PPI(),-25*PPI());
					(data.item).toggle(false);
					(data.item).bgtoggle(false);					
				}
			}else{
				if(dat != selectedItem)
					(data.item).setBgColor(255,255,255);
				
				(data.item).changeInvItem(-25*PPI(),-25*PPI());
				(data.item).toggle(false);
				(data.item).bgtoggle(false);		
			}
		}
	}
	
	function scrollInventoryList(value){
		value = value*4
		
		if(begin == value)
			return;

		local len = (ItemList.len())-24;

		if (len < 0){ 
			begin = 0;
			updateInventory();
			return;
		}

		
		
		if(value < 0){
			begin = 0;
			return;
		}
		
		if(len - value <= -4){
			begin = begin;
			return;
		}else{
			begin = value;
		}
		
		
		len = (ItemList.len())-24;
		if(len - begin <= -4){
			begin = begin - 4;
			return;
		}	
		
		updateInventory();
	}
	
	function updateBeginInventory(){
		local rpos = invEq[1].getSliderPosition();
		local size = invEq[1].getSize();
		local pos = invEq[1].getPosition(); 
	  
		local pt = ceil(((rpos[1]-pos[1])-2*PPI())/(size[1]/(ItemList.len()/4)));
		scrollInventoryList(pt);
	}
	
	function showRunesCharacter(){
		foreach(ids,data in EquipedList){
			local it = Item.Get(getItemInstanceFromIndex(data.inst));
			if(it != null){
				if(it.type == "SPEEL"){
					local im = ids;
					local num = invPartToNumber[im];
					
					local size = null;
					local pos = null;
					if(invRunes[num.id].type != "myItem"){
						size = invRunes[num.id].getSize();
						pos = invRunes[num.id].getPosition();
					}else if(invRunes[num.id].type == "myItem"){
						size = invRunes[num.id].getBgSize();
						pos = invRunes[num.id].getBgPosition();				
					}
					
					local iteminstance = getItemInstanceFromIndex(data.inst);
					if(!optionRender){
						iteminstance = "texture" in it ? it.texture : getItemInstanceFromIndex(data.inst);
					}
					
					local amount = ItemList[data.id].amount;
					
					invRunes[num.id] = MyItem(pos[0],pos[1], size[0],size[1], 0,0, "FONT_OLD_10_WHITE_HI.TGA", "", amount.tostring(), "", iteminstance, "RUNE_EMPTY_BG.TGA");
					invRunes[num.id].addMyItemData(data.id)
					invRunes[num.id].toggle(true);
					invRunes[num.id].bgtoggle(true);
				}
			}
		}
	}
	
	function showItemsCharacter(){
		foreach(ids,data in EquipedList){
			local it = Item.Get(getItemInstanceFromIndex(data.inst));
			if(it != null){
				if(it.type != "TOOLS" && it.type != "SPEEL"){
					local im = it.mode
					local isArrow = "";
					if(it.mode == "RING"){
						im = ids;
					}
						
					if(it.mode == "1H" || it.mode == "2H")
						im = "MEELE";
						
					if(it.mode == "BOW" || it.mode == "CBOW")
						im = "RANGED";
						
					if(it.mode == "BOW")
						isArrow = "ARROW"
						
					if(it.mode == "CBOW")
						isArrow = "BELT"
				
					local num = invPartToNumber[im];
					
					local size = null;
					local pos = null;
					if(invGui[num.id].type != "myItem"){
						size = invGui[num.id].getSize();
						pos = invGui[num.id].getPosition();
					}else if(invGui[num.id].type == "myItem"){
						size = invGui[num.id].getBgSize();
						pos = invGui[num.id].getBgPosition();				
					}
					
					local iteminstance = getItemInstanceFromIndex(data.inst);
					if(!optionRender){
						iteminstance = "texture" in it ? it.texture : getItemInstanceFromIndex(data.inst);
					}
					
					local level = ("level" in it) ? "+"+it.level : "";
					
					invGui[num.id] = MyItem(pos[0] + (0.5*PPI()),pos[1], size[0] - (1*PPI()),size[1] - (0.5*PPI()), 0.5*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", level, iteminstance, "INV_BACKGROUND_SLOT.TGA");
					invGui[num.id].addMyItemData(data.id)
					invGui[num.id].toggle(true);
					invGui[num.id].bgtoggle(true);
					
					if(im == "RANGED"){
						foreach(value in ItemList){
							local its = Item.Get(getItemInstanceFromIndex(value.instance));
							if(its != null){
								if(its.type == "ARROW" || its.type == "BELT"){
									if(it.mode == "BOW" && its.type == "ARROW"){
										num = invPartToNumber["ARROW"];
									}
									if(it.mode == "CBOW" && its.type == "BELT"){
										num = invPartToNumber["BELT"];
									}
									if(its.type == isArrow){
										if(invGui[num.id].type != "myItem"){
											size = invGui[num.id].getSize();
											pos = invGui[num.id].getPosition();
										}else if(invGui[num.id].type == "myItem"){
											size = invGui[num.id].getBgSize();
											pos = invGui[num.id].getBgPosition();				
										}
										
										local iteminstance = getItemInstanceFromIndex(value.instance);
										if(!optionRender){
											iteminstance = "texture" in its ? its.texture : getItemInstanceFromIndex(value.instance);
										}
										
										invGui[num.id] = MyItem(pos[0] + (0.5*PPI()),pos[1], size[0] - (1*PPI()),size[1] - (0.5*PPI()), 0.5*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", value.amount.tostring(), iteminstance, "INV_BACKGROUND_SLOT.TGA");
										invGui[num.id].addMyItemData(ItemsId[value.uid])
										invGui[num.id].toggle(true);
										invGui[num.id].bgtoggle(true);
									}
								}
							}
						}
					}
				}
			}
		}
	}
	
	function clearDropPanel(){
		invDrop[3].realtext = "";
		invDrop[3].setActive(false);
		invDrop[3].updText();
		currDropInput = -1;
		return true;
	}
	
	function startDrop(toggle){
		if(toggle){
			dropPanel = true;
			currDropInput = -1;
			for(local i = 0; i < invDrop.len(); i++){
				if(i == 0){
					invDrop[i].visible = true;
				}else{
					invDrop[i].toggle(true);
				}			
			}
			invDrop[1].setColor(226, 201, 180);
			invDrop[4].setColor(167, 143, 121);
			invDrop[3].setActive(false);

			if(selectedItem != -1){
				invDrop[3].addLetter("1");
				local _item = ItemList[selectedItem];
				local it = Item.Get(getItemInstanceFromIndex(_item.instance));
				invDrop[4].Update((Player.Lang == "PL") ? it.name.pl : it.name.eng);
			}else{
				invDrop[3].realtext = "";
			}
			invDrop[3].updText();
			invDrop[3].topinputtext();
			Sounds.Play("OPEN_TIK");
		}else{
			dropPanel = false;
			selectedItem = -1;
			for(local i = 0; i < invDrop.len(); i++){
				if(i == 0){
					invDrop[i].visible = false;
				}else{
					invDrop[i].toggle(false);
				}
			}
			currDropInput = -1;
			invDrop[4].Update("");
			clearDropPanel();
		}
	}
	
	function start(toggle,option = 1){
		if(toggle){
			isOpen = true;
			invGuiTxt[0].visible = true;
			selectOption(option);

			setGui(true);
			
			pressedEq = false;
			setPlayerWeaponMode(heroId, 0)
			hideDescription();		
			updateFillingInventory();
			guiValidate.setOpen("INVENTORY");
		}else{
			if(guiValidate.getAccess("DIALOG","INV_CLOSE")){
				setGui(false);
				Sounds.Play("CLOSE_TIK");
				
				guiValidate.setOpen(null);
			}
			if(guiValidate.getAccess("DIALOG","INV_STOPPANEL")){
				isOpen = false;
				invGuiTxt[0].visible = false;
				clearAllOptions()
			}
		}
	}
	
	function selectOption(option){	 
		if(guiValidate.getAccess("DIALOG","INV_CLOSE")){
		
			option = 13+option;
			
			for(local i = 14; i < 19; i++)
				invGui[i].setTxtColor(150,150,150);
				
			invGui[option].setTxtColor(255,255,255);
			
			invOption = option;
			
			showOption(option-13);	
			Sounds.Play("OPEN_TIK");
			hideDescription();
			
		}
	}
	
	
	function playerStatisticsPanelUpdate(){
		foreach(id,data in Player.Statistics){
			local text = statistics.addBonusToPanel(id);
			if(id != -1 && id != 15 && id != 16){
				local percent = ""
				local dat = data;
				if(id == 14 || id == 9 || id == 10 || id == 11)
					percent = " %";

				if(id == 2) {
					local sumbonhp = Player.Statistics[15]					
					dat = dat+" / "+sumbonhp;
				}
					
				if(id == 3){
					local sumbonmana = Player.Statistics[16]
					dat = dat+" / "+sumbonmana;
				}
				local _id = id+13;
				
				if(id == 14 && Player.Statistics[14] + statistics.getFromIdBonus(id).value > 100){
					dat = "100";
					text = "";
					percent = "";
				}
				
				if(_id in invStatisticsText)
					invStatisticsText[_id].Update(dat+""+text+""+percent);
			}
		}		
	}
	
	function showOption(option){
		switch(option){
			case 1:		
				for(local i = 0; i < invGuiTxt.len(); i++)
					invGuiTxt[i].visible = true;
				
				for(local i = 0; i < invGui.len(); i++){
					if(i == 0){
						invGui[i].setColor(226, 201, 180);
						invGui[i].toggle(true);
					}else{
						invGui[i].toggleTxt(true);
					}
				}
				showItemsCharacter();
				invGui[0].Update(getPlayerName(heroId));
				characterLogic.start(true);
			break;
			case 2:
				for(local i = 14; i < 19; i++)
					invGui[i].toggleTxt(true);
			
				bgTxt.visible = true;
				invGuiTxt[1].visible = true;
				for(local i = 0; i < invEq.len(); i++){
					invEq[i].toggle(true);
					if(i == 0)
						invEq[i].setColor(226, 201, 180);
				}
				
				local rpos = invEq[1].getSliderPosition();
				invEq[1].setSliderPosition(rpos[0],31.75 * PPI());				
				begin = 0;
				showItemsInventory();
				
				inventoryLimitBtn.toggle(true);
			break;
			case 3:
				for(local i = 14; i < 19; i++)
					invGui[i].toggleTxt(true);			
			
				bgTxt.visible = true;
				bgPaper.visible = false;

				bgTxt.setSize(22 * PPI(),45 * PPI())
				
				playerStatisticsPanelUpdate();			
				
				for(local i = 0; i < invStatistics.len(); i++){
					invStatistics[i].toggle(true);
				}
				invStatistics[0].setColor(226, 201, 180);
				
				for(local i = 0; i < invStatisticsText.len(); i++){
					invStatisticsText[i].toggle(true);
					invStatisticsText[i].setScale(0.88,0.8)
					if(i >= 14 && i != 28 && i != 29 && i != 33)
						invStatisticsText[i].setColor(226, 201, 180);
				}
			break;
			case 4:
				for(local i = 14; i < 19; i++)
					invGui[i].toggleTxt(true);			
			
				bgTxt.visible = true;
				bgRune.visible = true;
				for(local i = 0; i < invRunes.len(); i++){
					if(i == 0){
						invRunes[i].setColor(226, 201, 180);
						invRunes[i].toggle(true);
					}else{
						invRunes[i].toggleTxt(true);					
					}
				}
				showRunesCharacter();
			break;
			case 5:
				for(local i = 14; i < 19; i++)
					invGui[i].toggleTxt(true);			
			
				bgTxt.visible = true;
				bgPaper.visible = true;
				invMissions[0].toggle(true);	
				invMissions[0].setColor(226, 201, 180);	
				taskLog.start(true)
			break;		
		}
	}
	
	function clearAllOptions(){
		startDrop(false);
		
		inventoryLimitBtn.toggle(false);
		actionPanel.start(false);
	
		for(local i = 0; i < invGuiTxt.len(); i++)
			invGuiTxt[i].visible = false;	
	
		for(local i = 0; i < invGui.len(); i++){
			if(i == 0){
				invGui[i].toggle(false);
			}else{
				invGui[i].toggleTxt(false);
			}
			if(invGui[i].type == "myItem"){
				invGui[i].bgtoggle(false);
			}
		}
		characterLogic.start(false);
		
		bgTxt.setSize(22 * PPI(),40 * PPI())
		
		iconPressed = false;
		connectItem();
		descTxt.visible = false
		hideDescription();
		pressedEq = false;
		foreach(id, data in ItemList){
			(data.item).toggle(false);
			(data.item).bgtoggle(false);
		}		
		
		bgTxt.visible = false;
		bgPaper.visible = false;
		bgRune.visible = false;
		
		for(local i = 0; i < invEq.len(); i++){
			invEq[i].toggle(false);
		}
		for(local i = 0; i < invStatistics.len(); i++){
			invStatistics[i].toggle(false);
		}
		for(local i = 0; i < invStatisticsText.len(); i++){
			invStatisticsText[i].toggle(false);
		}
		for(local i = 0; i < invRunes.len(); i++){
			if(i == 0){
				invRunes[i].toggle(false);
			}else{
				invRunes[i].toggleTxt(false);
			}
			if(invRunes[i].type == "myItem"){
				invRunes[i].bgtoggle(false);
			}
		}
		invMissions[0].toggle(false);	
		taskLog.start(false)
		return true;
	}

	function onKeyInput(key,character){
		if(key == hotKeys.key_open_inventory){	
				if(isPlayerDead(heroId))
					return;
				if(!Player.LogedIn)
					return;

				if(guiValidate.getOpen() == null || guiValidate.getOpen() == "INVENTORY"){
					inventory.isOpen ? inventory.start(false) : inventory.start(true, 2);
				}

		}
		if(key == hotKeys.key_open_statistics){
			if(!Player.LogedIn)
				return;
				if(!chatInputIsOpen())
					cancelEvent();
				
				if(!chatInputIsOpen()){
					if(guiValidate.getOpen() == null || guiValidate.getOpen() == "INVENTORY"){
						inventory.isOpen ? inventory.start(false) : inventory.start(true,3);
					}
				}
		}
		
		if(key == hotKeys.key_open_character){
			if(!Player.LogedIn)
				return;
				if(!chatInputIsOpen())
					cancelEvent();
				
				if(!chatInputIsOpen()){
					if(guiValidate.getOpen() == null || guiValidate.getOpen() == "INVENTORY"){
						inventory.isOpen ? inventory.start(false) : inventory.start(true,1);
					}
				}
		}		
		
		if(key == hotKeys.key_open_tasklog){
			if(!Player.LogedIn)
				return;
				if(!chatInputIsOpen())
					cancelEvent();
				
				if(!chatInputIsOpen()){
					if(guiValidate.getOpen() == null || guiValidate.getOpen() == "INVENTORY"){
						inventory.isOpen ? inventory.start(false) : inventory.start(true,5);
					}
				}
		}

		if(inventory.dropPanel){
			if(inventory.currDropInput != -1){
				if(allowOnlyNum(key) && allowKeysSpecial(character.tochar())){
					inventory.invDrop[3].addLetter(character.tochar(key));
				}
				if(key == KEY_BACK){
					inventory.invDrop[3].delLetter(1);
				}
				inventory.invDrop[3].updText();
			}		
		}
	}
	
	function onOpenInventory()
		cancelEvent();
		
	function addToDescription(mode,text,_r = 226,_g = 201,_b = 180){	
		local le = Description[mode].len()
		Description[mode][le] <- {object = Draw(0, 0,text), color = {r = _r,g = _g,b = _b}};
		if(Description[mode][le].object.width >= descWidth)
			descWidth = Description[mode][le].object.width;
	}
	
	function addToDescriptionCrystal(id){
		//print("Add crystal "+id);
		local le = CrystalSlots.len()
		local _cry = null;
		if(id != -1){
			local it = Item.Get(getItemInstanceFromIndex(id));
			if(it != null){
				local iteminstance = getItemInstanceFromIndex(id);
				if(!optionRender){
					iteminstance = "texture" in it ? it.texture : getItemInstanceFromIndex(id);
				}
				_cry = MyItem(0,0, 2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", "", "", iteminstance, "INV_BACKGROUND_SLOT.TGA",1.5*PPI());
			}else{
				_cry = MyButton2(0,0, 2*PPI(),2.5*PPI(),1*PPI(),"INV_BACKGROUND_SLOT.TGA","FONT_OLD_10_WHITE_HI.TGA","1");
			}
		}else{
			_cry = MyButton2(0,0, 2*PPI(),2.5*PPI(),1*PPI(),"INV_BACKGROUND_SLOT.TGA","FONT_OLD_10_WHITE_HI.TGA","1");
		}
		CrystalSlots[le] <- {object = _cry}
	}
	
	function updateDescription(){
		if(actionPanel.isOpen || Description[1].len() == 0)
			return;
			
		local cursor = getCursorPosition();
		
		local off1 = (2*Description[1].len())*PPI();
		local off2 = 0;
		local off3 = 0;
		if(CrystalSlots.len() != 0)
			off2 = (6*CrystalSlots.len())*PPI();
			
		off1 = off1 + off2;
		off3 = off1;
		foreach(id, dat in Description){
			if(id != 1){
				off3 += (2*Description[id].len())*PPI();
			}
		}
		
		local off4 = 0;
		
		if(cursor.x-((descWidth)+1*PPI()) <= 0) cursor.x = ((descWidth)+1*PPI());
		if(cursor.x-(descWidth)+1*PPI()+(descWidth)+1.25*PPI() >= 8192) cursor.x = 8192-((descWidth)+1*PPI()).tointeger();
		if(cursor.y-(off1+(1*PPI())) <= 0) cursor.y = off1+(1*PPI());
		if(cursor.y-(off1+(1*PPI()))+off3+(1.25*PPI()) >= 8192) cursor.y = 8192-(off1+(1*PPI()));
		
		local firstpos = null;
		local _id = 0;
		foreach(_draw in Description[1]){
			_draw.object.setPosition(cursor.x - (descWidth/2) - (_draw.object.width/2) - (0.3*PPI()),(cursor.y + ((2*_id)*PPI())) - off1);
			if(firstpos == null)
				firstpos = _draw.object.getPosition().y - (1.25*PPI());			
			_draw.object.color.set(_draw.color.r, _draw.color.g, _draw.color.b);
			_id++;
		}
		
		local off5 = 0;
		foreach(id, _crystal in CrystalSlots){
			local size = null;
			if(_crystal.object.type != "myItem"){
				size = _crystal.object.getSize();
			}else if(_crystal.object.type == "myItem"){
				size = _crystal.object.getBgSize();			
			}		
			off1 = off1 - ((3.5*PPI())*id)
			if(_crystal.object.type == "myItem"){
				local countprevadd = 5.25;
				if(_crystal.object.getInst() != false){
					local it = Item.Get(_crystal.object.getInst())
					if(it != null){
						if("invisible" in it && it.invisible == true){
							countprevadd = 0.10;
							off3 -= (5.25*(id+1))*PPI();
							off1 += ((3.5*PPI())*id)
							off5 += (5.25*(id+1))*PPI();
						}
					}
				}
			
				(_crystal.object).changeInvItem(cursor.x - (descWidth/2) - (size[0]/2) + (0.7*PPI()),(cursor.y + ((2*_id)*PPI())) - (off1 + off5));
				local _prev = id+2;
				foreach(_draw in Description[_prev]){
					_draw.object.setPosition(cursor.x - (descWidth/2) - (_draw.object.width/2) - (0.3*PPI()),(cursor.y + ((2*_id)*PPI())) - off1 + (countprevadd*PPI()));
						
					_draw.object.color.set(_draw.color.r, _draw.color.g, _draw.color.b);
					_id++;
				}
			}else{
				if(size != null)
					(_crystal.object).setPosition(cursor.x - (descWidth/2)- (size[0]/2)  - (0.3*PPI()),(cursor.y + (0.5*PPI()) + ((2*_id)*PPI())) - (off1 + off5), true)
			}
			_id++;
		}
		if(firstpos == null)
			firstpos = cursor.y-(off4+off1+(1*PPI()))
		
		
		descTxt.setPosition(cursor.x-((descWidth)+1*PPI()),firstpos);
		descTxt.setSize((descWidth)+1.25*PPI(),off3+(2*PPI()))		
	}
		
	function checkHideDesc(){
		local cursor = getCursorPosition();
		if(selectDescId != -1){
			local item = selectDescId;
			local option = selectDescOption;
			if(option != null){
				if(item[option](cursor.x, cursor.y) == true){
					if(isCursorVisible())
						return true;			
				}
			}else{
				if("isBgClick" in item && item.isBgClick(cursor.x, cursor.y) == true){
					if(isCursorVisible())
						return true;
				}
			}
		}
		return false;
	}
		
	function hideDescription(){
		descTxt.visible = false;
		foreach(mod in Description){
			foreach(value in mod)
				value.object.visible = false;
		}
		foreach(crystal in CrystalSlots){
			crystal.object.toggle(false);
			if(crystal.object.type == "myItem")
				crystal.object.bgtoggle(false);
		}
		
		foreach(i, value in Description)
			Description[i] = {}; //Clear desc

		CrystalSlots = {};
		selectDescOption = null;
		selectDescId = -1;
		otherDescription = false;
		descWidth = 0;
	}
		
	function showDescMode(id,args){
	
		local mode = ("mode" in args)? args.mode : 1;
		local owner = ("owner" in args)? args.owner : "";
		local crystal = ("crystal" in args)? args.crystal : null;
		local attab = ("attainability" in args)? args.attainability : null;
	
		local percent = "";
		local _item = null
		local instanceid = (id in ItemList) ? ItemList[id].instance : id
		local it = (instanceid != -1) ? Item.Get(getItemInstanceFromIndex(instanceid)) : null;
		
		if(mode == 1 && id in ItemList)
			_item = ItemList[id];

		if(it != null){
			it = it.deepcopy();
			
			if((attab != null) || (_item != null && "attainability" in _item.parameters) || "basicattainability" in it){
				local attain = (_item != null && "attainability" in _item.parameters && _item.parameters["attainability"] != "") ? colorAttainability[_item.parameters["attainability"]] : null
				
				if(attab != null)
					attain = (attab in colorAttainability) ? colorAttainability[attab] : null;
				
				if(attain == null)
					attain = ("basicattainability" in it) ? colorAttainability[it.basicattainability] : null;
					
				if(attain != null){
					addToDescription(mode,attain[0], attain[1], attain[2], attain[3]);
					addToDescription(mode,"", 255, 255, 255);
				}
			}
			
			if("name" in it && ("pl" in it.name && "eng" in it.name)){
				if(!("invisible" in it) || it.invisible == false)
					addToDescription(mode,(Player.Lang == "PL") ? it.name.pl : it.name.eng, 184, 184, 184);
			}
			if("equiplevel" in it)
				addToDescription(mode,"Wymagany poziom: "+it.equiplevel);
			
			if("manacost" in it && mode == 1)
				addToDescription(mode,"Zu¿ycie many: "+it.manacost, 171, 171, 7);			
			
			if("level" in it){
				if(it.level != 0)
					addToDescription(mode,"Poziom ulepszenia: "+it.level);
			}
		}
		
		if(mode == 1){
			if("parameters" in _item && "owner" in _item.parameters){
				owner = _item.parameters.owner;
			}
			if(owner != null && owner != ""){
				local wp = split(owner, ",");
				local typeownertext = wp[0].tointeger();
				if(typeownertext == 1) // wydobyty
					typeownertext = "Wydobyty przez:";
				if(typeownertext == 2) // wytworzony
					typeownertext = "Wytworzony przez:";
				if(typeownertext == 3) // wytworzony
					typeownertext = "Stworzony przez:";
			
				addToDescription(mode,typeownertext+" "+wp[1]);
			}
		}
		
		if(it != null && crystal != null){
			if(typeof(crystal) == "table" || crystal in ItemList){
				if(typeof(crystal) == "integer"){
					crystal = ("parameters" in ItemList[crystal] &&  "crystals" in ItemList[crystal].parameters) ? ItemList[crystal].parameters.crystals : [];
				}else{
					crystal = crystal;

				}	

					if(it.instance in crystal){

						foreach(cryId, cryData in crystal[it.instance]){
							it[cryData[0]].value = cryData[1];
				
							if("name" in it[cryData[0]].name){
								it[it[cryData[0]].name] = clone it[cryData[0]];
							}else{
								it[it[cryData[0]].name] <- clone it[cryData[0]];
							}
						}
					}
				
			}
		}
			
		if(it != null){
			if(mode == 1){
				if("strength" in it && it.strength != 0)
					addToDescription(mode,"Wymagana si³a: "+it.strength, 7, 171, 7);
					
				if("dexterity" in it && it.dexterity != 0)
					addToDescription(mode,"Wymagana zrêcznoœæ: "+it.dexterity, 7, 171, 7);
				
				if("inteligence" in it && it.inteligence != 0)
					addToDescription(mode,"Wymagana inteligencja: "+it.inteligence, 7, 171, 7);
					
				if("vitality" in it && it.vitality != 0)
					addToDescription(mode,"Wymagana witalnoœæ: "+it.vitality, 7, 171, 7);	

				if("wisdom" in it && it.wisdom != 0)
					addToDescription(mode,"Wymagana m¹droœæ: "+it.wisdom, 7, 171, 7);	

				if("onehmeele" in it && it.onehmeele != 0)
					addToDescription(mode,"Wymagane w³adanie broni¹ jednorêczna: "+it.onehmeele, 7, 171, 7);

				if("twohmeele" in it && it.twohmeele != 0)
					addToDescription(mode,"Wymagane w³adanie broni¹ dwurêczna: "+it.twohmeele, 7, 171, 7);	

				if("rangedmeele" in it && it.rangedmeele != 0)
					addToDescription(mode,"Wymagane w³adanie broni¹ dystansow¹: "+it.rangedmeele, 7, 171, 7);			

				if("perception" in it && it.perception != 0)
					addToDescription(mode,"Wymagana percepcja: "+it.perception, 7, 171, 7);						
			}							
			
			if("protection" in it){
				if("edge" in it.protection &&  it.protection.edge != 0)
					addToDescription(mode,"Ochrona sieczne: "+it.protection.edge);
				
				if("blunt" in it.protection && it.protection.blunt != 0)
					addToDescription(mode,"Ochrona obuchowe: "+it.protection.blunt);
					
				if("point" in it.protection && it.protection.point != 0)
					addToDescription(mode,"Ochrona k³ute: "+it.protection.point);
				
				if("fire" in it.protection && it.protection.fire != 0)
					addToDescription(mode,"Ochrona od ¿ywio³ów: "+it.protection.fire);
				
				if("magic" in it.protection && it.protection.magic != 0)
					addToDescription(mode,"Ochrona magiczne: "+it.protection.magic);
				
			}
			
			if("damage" in it){
				if("edge" in it.damage && it.damage.edge != 0)
					addToDescription(mode,"Obra¿enia sieczne: "+it.damage.edge);
					
				if("blunt" in it.damage && it.damage.blunt != 0)
					addToDescription(mode,"Obra¿enia obuchowe: "+it.damage.blunt);
					
				if("point" in it.damage && it.damage.point != 0)
					addToDescription(mode,"Obra¿enia k³ute: "+it.damage.point);
				
				if("fire" in it.damage && it.damage.fire != 0)
					addToDescription(mode,"Obra¿enia od ¿ywio³ów: "+it.damage.fire);
				
				if("magic" in it.damage && it.damage.magic != 0)
					addToDescription(mode,"Obra¿enia magiczne: "+it.damage.magic);
			}
			
			if("effect" in it && "value" in it.effect && "type" in it.effect && it.effect.value != 0){
				local effname = Item.getItemEffect(it.effect.type);
				if(effname != null){
					effname = (Player.Lang == "PL") ? effname.name.pl : effname.name.eng
					local timeeffect = ("time" in it.effect && it.effect.time != 0) ? " / "+it.effect.time+"s" : "";
					
					local chance = Player.Statistics[14] + statistics.getFromIdBonus(14).value;
					
					addToDescription(mode,"Efekt "+effname+": "+chance+"%"+timeeffect, 255,100,255);
				}
			}
			
			
			if(mode == 1){
				local _name = "";
				if("type" in it && it.type in invPartName)
					_name = invPartName[it.type];
					
				if("mode" in it && it.mode in invPartName)
					_name = invPartName[it.mode];
				
					
				addToDescription(mode,_name, 255, 100, 100);
			}
			
			if("bonusEndurance" in it && "value" in it.bonusEndurance && it.bonusEndurance.value != 0){
				percent = (it.bonusEndurance.mode == 2) ? "%" : "";
					
				addToDescription(mode,"Bonus do kondycji: "+it.bonusEndurance.value+""+percent);
			}				
			
			if("price" in it && mode == 1)
				addToDescription(mode,"Wartoœæ: "+it.price);
						
			
			if("bonusMeele" in it && "value" in it.bonusMeele && it.bonusMeele.value != 0){	
				local _text = ("time" in it.bonusMeele && it.bonusMeele.time != 0) ? ", czas: "+it.bonusMeele.time+" sec." : ".";	
					
				percent = (it.bonusMeele.mode == 2) ? "%" : "";	
					
				addToDescription(mode,"Bonus do broni bia³ych: "+it.bonusMeele.value+""+percent+""+_text);
			}

			if("bonusRanged" in it && "value" in it.bonusRanged && it.bonusRanged.value != 0){
				local _text = ("time" in it.bonusRanged && it.bonusRanged.time != 0) ? ", czas: "+it.bonusRanged.time+" sec." : ".";
				
				percent = (it.bonusRanged.mode == 2) ? "%" : "";
				
				addToDescription(mode,"Bonus do broni bia³ych: "+it.bonusRanged.value+""+percent+""+_text);
			}
			
		
			if("bonusStrength" in it && "value" in it.bonusStrength && it.bonusStrength.value != 0){	
				percent = (it.bonusStrength.mode == 2) ? "%" : "";
					
				addToDescription(mode,"Bonus do si³y: "+it.bonusStrength.value+""+percent);
			}
		
			if("bonusDexterity" in it && "value" in it.bonusDexterity && it.bonusDexterity.value != 0){
				percent = (it.bonusDexterity.mode == 2) ? "%" : "";
					
				addToDescription(mode,"Bonus do zrêcznoœci: "+it.bonusDexterity.value+""+percent);
			}

		
			if("bonusInteligence" in it && "value" in it.bonusInteligence && it.bonusInteligence.value != 0){
				percent = (it.bonusInteligence.mode == 2) ? "%" : "";
					
				addToDescription(mode,"Bonus do inteligencji: "+it.bonusInteligence.value+""+percent);
			}
		
			if("bonusPerception" in it && "value" in it.bonusPerception && it.bonusPerception.value != 0){
				percent = (it.bonusPerception.mode == 2) ? "%" : "";
					
				addToDescription(mode,"Bonus do percepcji: "+it.bonusPerception.value+""+percent);
			}
		
		
			if("damageMonsterBonus" in it && "value" in it.damageMonsterBonus && "type" in it.damageMonsterBonus  && it.damageMonsterBonus.value != 0){
				percent = (it.damageMonsterBonus.mode == 2) ? "%" : "";
				
				local tex = (it.damageMonsterBonus.type in Config.Groups) ? Config.Groups[it.damageMonsterBonus.type] : null;
				if(tex != null){
					local creature = (Player.Lang == "PL") ? tex.pl : tex.eng
					addToDescription(mode,"Bonus do obra¿eñ : "+creature+" "+it.damageMonsterBonus.value+""+percent);
				}
			}
		
			if("protectionMonsterBonus" in it && "value" in it.protectionMonsterBonus && "type" in it.protectionMonsterBonus && it.protectionMonsterBonus.value != 0){
				percent = (it.protectionMonsterBonus.mode == 2) ? "%" : "";
				
				local tex = (it.protectionMonsterBonus.type in Config.Groups) ? Config.Groups[it.protectionMonsterBonus.type] : null;
				if(tex != null){
					local creature = (Player.Lang == "PL") ? tex.pl : tex.eng
					addToDescription(mode,"Bonus do obrony przed : "+creature+", "+it.protectionMonsterBonus.value+""+percent);
				}
			}	
		
			if("bonusVitality" in it && "value" in it.bonusVitality && it.bonusVitality.value != 0){
				percent = (it.bonusVitality.mode == 2) ? "%" : "";
					
				addToDescription(mode,"Bonus do witalnoœci: "+it.bonusVitality.value+""+percent);
			}

		
			if("bonusWisdom" in it && "value" in it.bonusWisdom && it.bonusWisdom.value != 0){
				percent = (it.bonusWisdom.mode == 2) ? "%" : "";
					
				addToDescription(mode,"Bonus do m¹droœci: "+it.bonusWisdom.value+""+percent);
			}		
		
			if("bonusHealth" in it && "value" in it.bonusHealth && it.bonusHealth.value != 0){
				percent = (it.bonusHealth.mode == 2) ? "%" : "";
					
				addToDescription(mode,"Bonus do zdrowia: "+it.bonusHealth.value+""+percent);
			}
		
		
			if("bonusMana" in it && "value" in it.bonusMana && it.bonusMana.value != 0){
				percent = (it.bonusMana.mode == 2) ? "%" : "";
					
				addToDescription(mode,"Bonus do many: "+it.bonusMana.value+""+percent);
			}
			
			if("increaseHealth" in it && "value" in it.increaseHealth && it.increaseHealth.value != 0){
				percent = (it.increaseHealth.mode == 2) ? "%" : "";
					
				addToDescription(mode,"Regeneracja zdrowia: "+it.increaseHealth.value+""+percent);
			}			
			
			if("increaseMana" in it && "value" in it.increaseMana && it.increaseMana.value != 0){
				percent = (it.increaseMana.mode == 2) ? "%" : "";
					
				addToDescription(mode,"Regeneracja many: "+it.increaseMana.value+""+percent);
			}			
			
			if("regeneration" in it){
				percent = ("mode" in it.regeneration && it.regeneration.mode == 2) ? "%" : "";
					
				if("health" in it.regeneration && it.regeneration.health != 0)
					addToDescription(mode,"Regeneracja zdrowia: "+it.regeneration.health+""+percent);
					
				if("mana" in it.regeneration && it.regeneration.mana != 0)
					addToDescription(mode,"Regeneracja many: "+it.regeneration.mana+""+percent);				
			}
			
			if("regenerationHealth" in it && "value" in it.regenerationHealth && it.regenerationHealth.value != 0){
				percent = (it.regenerationHealth.mode == 2) ? "%" : "";
					
				addToDescription(mode,"Bonus do regeneracji zdrowia: "+it.regenerationHealth.value+""+percent);
			}
			
			if("regenerationMana" in it && "value" in it.regenerationMana && it.regenerationMana.value != 0){
				percent = (it.regenerationMana.mode == 2) ? "%" : "";
					
				addToDescription(mode,"Bonus do regeneracji many: "+it.regenerationMana.value+""+percent);
			}
			if("bonusInvSlot" in it)
				addToDescription(mode,"Bonus slotów w ekwipunku: "+it.bonusInvSlot)
		
			if("reductionFallingDamage" in it && "value" in it.reductionFallingDamage && it.reductionFallingDamage.value != 0){	
				local _text = ("time" in it.reductionFallingDamage && it.reductionFallingDamage.time != 0) ? ", czas: "+it.reductionFallingDamage.time+" sec." : ".";

				percent = (it.reductionFallingDamage.mode == 2) ? "%" : "";
					
				addToDescription(mode,"Redukcja obra¿eñ od upadku: "+it.reductionFallingDamage.value+""+percent+""+_text);
			}
			
			if(mode == 1 && "description" in it && ("pl" in it.description && "eng" in it.description)){
				local desc = (Player.Lang == "PL") ? it.description.pl : it.description.eng;
				addToDescription(mode,"Opis: "+desc);
			}
		}
	}		
		
	function showDescriptionOther(dat,desc, option = null){
		if(selectDescId == dat)
			return;
			
		if(actionPanel.isOpen || Description[1].len() != 0){
			hideDescription();	
			return;
		}
		
		Sounds.Play("CHANGE_TIK");		
		selectDescId = dat	
		selectDescOption = option	
		otherDescription = true;
			
		foreach(id,data in desc){
			addToDescription(1,data.text,data.color[0],data.color[1],data.color[2]);
		}
	
		updateDescription();
		
		if(Description[1].len() != 0)
			descTxt.visible = true;
		
		foreach(mod in Description){
			foreach(value in mod)
				value.object.visible = true;
		}
		
		foreach(crystal in CrystalSlots){
			if(crystal.object.type == "myItem"){
				crystal.object.toggle(true);
				crystal.object.bgtoggle(true);
			}else{
				crystal.object.toggleTxt(true);
			}
		}
	}
		
	function showDescription(dat,id,_own = "", _cry = {}, noeq = false, attb = null){
		if(selectDescId == dat)
			return;
			
		if(actionPanel.isOpen || Description[1].len() != 0){
			hideDescription();
			return
		}

		Sounds.Play("CHANGE_TIK");
		local _item = {};
		selectDescId = dat
		if(noeq == false)
		_item = ItemList[id];
		
		if(!("parameters" in _item))
			_item.parameters <- {};
		
		local itname = ("instance" in _item) ? _item.instance : id;
		_own = ("owner" in _item.parameters) ? _item.parameters.owner : _own;
		
		local it = Item.Get((typeof(itname) != "string") ? getItemInstanceFromIndex(itname) : itname);
		if(it != null){	
			//Normaldesc

			showDescMode(id,{
				mode = 1,
				owner = _own,
				attainability = attb,
			});

			if("crystalslots" in it){
				if(it.crystalslots != 0){
				
					local crys = ("crystals" in _item.parameters) ? _item.parameters.crystals : {};
					if(_cry.len() != 0)
						crys = _cry;
						
					local mod = 2;
					for(local i = 0; i < it.crystalslots; i++){
						local idc = -1;
						local countCryst = 0;
						local dataCrystalPrev = null;
						foreach(idCrystal , dataCrystal in crys){
							if(i == countCryst){
								idc = Daedalus.index(idCrystal);
								dataCrystalPrev = crys
							}
							countCryst++;
						}
						
						showDescMode(idc,{
							mode = mod, 
							crystal = (noeq == false) ? id : dataCrystalPrev,
						})
						
						addToDescriptionCrystal(idc);
						mod++;
					}
				}
			}
		}
		
		updateDescription();
		
		if(Description[1].len() != 0)
			descTxt.visible = true;
		
		foreach(mod in Description){
			foreach(value in mod)
				value.object.visible = true;
		}
		
		foreach(crystal in CrystalSlots){
			if(crystal.object.type == "myItem"){
				if(crystal.object.getInst() != false){
					local it = Item.Get(crystal.object.getInst())
					if(it != null){
						if("invisible" in it && it.invisible == true){
							continue;
						}
					}
				}
			
				crystal.object.toggle(true);
				crystal.object.bgtoggle(true);
			}else{
				crystal.object.toggleTxt(true);
			}
		}
	}
	
	function updateMovIcon(){
		local cursor = getCursorPosition();
		moveIcon.changeInvItem(cursor.x-(2.5*PPI()),cursor.y-(4*PPI()));
	}
	
	function connectItem(){
		local bqPos = hud.backgroundSlots.getPosition();
		local bqSize = hud.backgroundSlots.getSize();
		local cursor = getCursorPosition();
		
		if(iconPressed != false && InvMoveIcon != -1 && inventory.moveIcon.getBgVisible())
			callEvent("onDropElement",cursor, inventory.moveIcon.getMyItemData(), inventory.moveIcon.getItCount());

		delayCountMoveIcon = 0;
		InvMoveIcon = -1;
		moveIcon.toggle(false);
		moveIcon.bgtoggle(false);
		moveIcon.changeInvItem(0,0);
		iconPressed = false;
	}
	
	function onDropElement(cursor,element,count){
		if(inventory.isOpen){
			local txtBGpos = inventory.bgTxt.getPosition();
			local txtBGsize = inventory.bgTxt.getSize();
			if (cursor.x >= txtBGpos.x && cursor.x <= txtBGpos.x + txtBGsize.width && cursor.y >= txtBGpos.y && cursor.y <= txtBGpos.y + txtBGsize.height){
				if(guiValidate.getAccess("INVENTORY","ADD_CRYSTAL")){
					local droppedId = null;
					if(inventory.invOption == 15){ // 15 - 13 = 2
						foreach(id, data in ItemList){
							if(data.item.isTextureVisible()){
								local pos = (data.item).getBgPosition();
								local size = (data.item).getBgSize();
								if (cursor.x >= pos[0] && cursor.x <= pos[0]+size[0] && cursor.y >= pos[1] && cursor.y <= pos[1]+size[1]){	
									droppedId = data.uid
									continue;
								}
							}
						}
					}
					if(droppedId != null && droppedId != element){
						local packet = Packet(PacketId.INV_ADDCRYSTAL)
						packet.writeInt32(element)
						packet.writeInt32(droppedId)
						packet.send(RELIABLE);
					}
				}
			}
		}
	}
		
    function onRender(){
		if(inventory != null){
			if(inventory.isOpen){
				local cursor = getCursorPosition();
				
				for(local i = 1; i < inventory.invGui.len(); i++){
					if(i >= 14 && i <= 18){
						local color = inventory.invGui[i].getTxtColor();
						if(inventory.invGui[i].isClick(cursor.x,cursor.y)){
							if(color[0] != 255 && color[1] != 255 && color[2] != 255){
								Sounds.Play("CHANGE_TIK");
							}
							inventory.invGui[i].setTxtColor(255,255,255);
						}else{
							if(i != inventory.invOption)
								inventory.invGui[i].setTxtColor(150,150,150);
						}
					}
				}
				
				if(inventory.dropPanel){
					if(inventory.invDrop[1].isClick(cursor.x,cursor.y)){ //Akceptuj
						if(inventory.invDrop[1].getTexture() != "LONG_BUTTON_ON.TGA"){
							inventory.invDrop[1].setTexture("LONG_BUTTON_ON.TGA");
							Sounds.Play("CHANGE_TIK");
						}	
					}else{
						inventory.invDrop[1].setTexture("LONG_BUTTON_OFF.TGA");
					}
					if(inventory.invDrop[2].isClick(cursor.x,cursor.y)){ //Wróæ
						if(inventory.invDrop[2].getTexture() != "MINI_ARROW_LEFT2.TGA"){
							inventory.invDrop[2].setTexture("MINI_ARROW_LEFT2.TGA");
							Sounds.Play("CHANGE_TIK");
						}					
					}else{
						inventory.invDrop[2].setTexture("MINI_ARROW_LEFT2_T.TGA");
					}
				}
				
				if(inventory.invOption == 15){ // 15 - 13 = 2
					foreach(id, data in ItemList){
						if(data.item.isTextureVisible()){
							local color = data.item.getBgColor();
							local pos = (data.item).getBgPosition();
							local size = (data.item).getBgSize();
							if (cursor.x >= pos[0] && cursor.x <= pos[0]+size[0] && cursor.y >= pos[1] && cursor.y <= pos[1]+size[1]){
								if(data.item.getbgtexture() != "FRAME_RED_EMPTY.TGA"){
									data.item.bgtexture("FRAME_RED_EMPTY.TGA");
								}
								inventory.showDescription(data.item, id);
								inventory.updateDescription();
							}else{
								if(data.item.getbgtexture() == "FRAME_RED_EMPTY.TGA"){
									data.item.bgtexture("INV_BACKGROUND_SLOT.TGA");
								}								
							}
							
							if(data.isUse == 1){
								if(data.item.getbgtexture() != "FRAME_GREEN_EMPTY.TGA"){
									data.item.bgtexture("FRAME_GREEN_EMPTY.TGA");
								}
							}else{
								if(data.item.getbgtexture() == "FRAME_GREEN_EMPTY.TGA"){
									data.item.bgtexture("INV_BACKGROUND_SLOT.TGA");
								}								
							}						
						}
						
					}			
					
					for(local i = 4; i < inventory.invEq.len(); i++){
						local textura = inventory.invEq[i].getTexture();
						if(inventory.invEq[i].isClick(cursor.x,cursor.y)){
							if(textura.find("-T") != null)
								inventory.invEq[i].setTexture(textura.slice(0, textura.len() - 6)+".TGA");
						}else{
							if((inventory.selectedHeader+3) != i){
								if(textura.find("-T") == null){
									inventory.invEq[i].setTexture(textura.slice(0, textura.len() - 4)+"-T.TGA");
								}
							}
						}
					}
					
					if(isMouseBtnPressed(MOUSE_BUTTONLEFT)){
						if(actionPanel.isOpen == false){
							local size = inventory.invEq[1].getSize();
							local pos = inventory.invEq[1].getPosition();
							if (cursor.x >= pos[0] && cursor.x <= pos[0]+size[0] && cursor.y >= pos[1] + 1.25*PPI() && cursor.y <= pos[1]+size[1] - 2.4*PPI()){
								inventory.pressedEq = true;
								local rpos = inventory.invEq[1].getSliderPosition();
								inventory.invEq[1].setSliderPosition(rpos[0],cursor.y - 0.90*PPI());
							}
							if(inventory.pressedEq != false){
								if (cursor.y >= pos[1] + 1.25*PPI() && cursor.y <= pos[1]+size[1] - 2.4*PPI()){
									if(ItemList.len() != 0){
										local rpos = inventory.invEq[1].getSliderPosition();
										inventory.invEq[1].setSliderPosition(rpos[0],cursor.y - 0.90*PPI());
										inventory.updateBeginInventory();
									}
								}
							}
						}
					}else{
						inventory.pressedEq = false;
					}					
					
				}else if(inventory.invOption == 14){
					for(local i = 1; i < 14; i++){
						if(inventory.invGui[i].type == "myItem"){
							if(inventory.invGui[i].getBgVisible()){
								local color = inventory.invGui[i].getBgColor();
								local pos = inventory.invGui[i].getBgPosition();
								local size = inventory.invGui[i].getBgSize();
								if (cursor.x >= pos[0] && cursor.x <= pos[0]+size[0] && cursor.y >= pos[1] && cursor.y <= pos[1]+size[1]){
									if(inventory.invGui[i].getbgtexture() != "FRAME_RED_EMPTY.TGA"){
										inventory.invGui[i].bgtexture("FRAME_RED_EMPTY.TGA");
									}
									if(inventory.invGui[i].getMyItemData() != null){
										inventory.showDescription(inventory.invGui[i],inventory.invGui[i].getMyItemData());
										inventory.updateDescription();
									}
								}else{
									if(inventory.invGui[i].getbgtexture() == "FRAME_RED_EMPTY.TGA"){
										inventory.invGui[i].bgtexture("INV_BACKGROUND_SLOT.TGA");
								}								
							}							
							}
						}						
					}
				}else if(inventory.invOption == 17){
					for(local i = 1; i < 5; i++){
						if(inventory.invRunes[i].type == "myItem"){
							if(inventory.invRunes[i].getBgVisible()){
								local color = inventory.invRunes[i].getBgColor();
								local pos = inventory.invRunes[i].getBgPosition();
								local size = inventory.invRunes[i].getBgSize();
								if (cursor.x >= pos[0] && cursor.x <= pos[0]+size[0] && cursor.y >= pos[1] && cursor.y <= pos[1]+size[1]){
									if(color[0] != 250 && color[1] != 250 && color[2] != 100){
										inventory.invRunes[i].setBgColor(255,100,255);
									}
									if(inventory.invRunes[i].getMyItemData() != null){
										inventory.showDescription(inventory.invRunes[i],inventory.invRunes[i].getMyItemData());
										inventory.updateDescription();
									}
								}else{
									if(color[0] == 255 && color[1] == 100 && color[2] == 255){
										inventory.invRunes[i].setBgColor(255,255,255);
								}								
							}							
							}
						}
					}
				}
			}
		}
		if(inventory.checkHideDesc() == false)
			inventory.hideDescription();

		if(inventory.iconPressed != false){
			inventory.updateMovIcon();
		}			
	}
	
	function createMoveIcon(id,uid,instance, count = 1){
		if(typeof(count) != "string")
			count = count.tostring();
	
		inventory.InvMoveIcon = uid;
		local it = ItemList[ItemsId[uid]];
		if(it != null){
			local iteminstance = getItemInstanceFromIndex(instance);
			if(!optionRender){
				iteminstance = "texture" in it ? it.texture : getItemInstanceFromIndex(instance);
			}
			//print(iteminstance);
			inventory.moveIcon = MyItem(0,0, 2*PPI(),2*PPI(), 1*PPI(),0, "FONT_OLD_10_WHITE_HI.TGA", "", count, "", iteminstance, "INV_BACKGROUND_SLOT.TGA",1.5*PPI(),[255,0,0]);
			inventory.moveIcon.itcolor(255,0,0)
			
			inventory.moveIcon.addMyItemData(uid);
			inventory.moveIcon.toggle(true);
			inventory.moveIcon.bgtoggle(true);
			//print("Test");
			inventory.iconPressed = true;
		}	
	}	
	
	function checkRequiredStatistics(instance){
		local bon = 0;
		local access = true;
		local it = Item.Get(getItemInstanceFromIndex(instance));
		if(it != null){
			bon = ("bonusStrength" in Player.foodBonuses) ? Player.foodBonuses["bonusStrength"].value : 0;
			bon = bon + Player.Bonuses.strength;
			if("strength" in it && it.strength != 0 && (Player.Statistics[4] + bon) < it.strength)
				access = false;
				
			bon = ("bonusDexterity" in Player.foodBonuses) ? Player.foodBonuses["bonusDexterity"].value : 0;
			bon = bon + Player.Bonuses.dexterity;
			if("dexterity" in it && it.dexterity != 0 && (Player.Statistics[5] + bon) < it.dexterity)
				access = false;
				
			bon = ("bonusInteligence" in Player.foodBonuses) ? Player.foodBonuses["bonusInteligence"].value : 0;
			bon = bon + Player.Bonuses.inteligence;
			if("inteligence" in it && it.inteligence != 0 && (Player.Statistics[6] + bon) < it.inteligence)
				access = false;
				
			bon = ("bonusVitality" in Player.foodBonuses) ? Player.foodBonuses["bonusVitality"].value : 0;
			bon = bon + Player.Bonuses.vitality;
			if("vitality" in it && it.vitality != 0 && (Player.Statistics[7] + bon) < it.vitality)
				access = false;
				
			bon = ("bonusWisdom" in Player.foodBonuses) ? Player.foodBonuses["bonusWisdom"].value : 0;
			bon = bon + Player.Bonuses.wisdom;
			if("wisdom" in it && it.wisdom != 0 && (Player.Statistics[8] + bon) < it.wisdom)
				access = false;	

			bon = ("bonusMeele" in Player.foodBonuses) ? Player.foodBonuses["bonusMeele"].value : 0;
			bon = bon + Player.Bonuses.bonusMeele.value;
			if("onehmeele" in it && it.onehmeele != 0 && (Player.Statistics[9] + bon) < it.onehmeele)
				access = false;		

			bon = ("bonusMeele" in Player.foodBonuses) ? Player.foodBonuses["bonusMeele"].value : 0;
			bon = bon + Player.Bonuses.bonusMeele.value;
			if("twohmeele" in it && it.twohmeele != 0 && (Player.Statistics[10] + bon) < it.twohmeele)
				access = false;		

			bon = ("bonusRanged" in Player.foodBonuses) ? Player.foodBonuses["bonusRanged"].value : 0;
			bon = bon + Player.Bonuses.bonusRanged.value;
			if("rangedmeele" in it && it.rangedmeele != 0 && (Player.Statistics[11] + bon) < it.rangedmeele)
				access = false;		

			bon = ("bonusPerception" in Player.foodBonuses) ? Player.foodBonuses["bonusPerception"].value : 0;
			bon = bon + Player.Bonuses.perception;
			if("perception" in it && it.perception != 0 && (Player.Statistics[14] + bon) < it.perception)
				access = false;		
				

			if("equiplevel" in it && it.equiplevel != 0 && Player.Statistics[1] < it.equiplevel)
				access = false
		}
		return access;
	}
	
	function interactItem(instance,id,uid){
		if(DeathManager.getPlayerWounded(heroId))
			return;
			
		
		//if(getPlayerAni(heroId).find("S_RUN") != null){
			if(getPlayerAni(heroId).find("RUNL") != null)
				return;
		//}
		
		
		if(instance == -1)
			return;
	
		local it = Item.Get(getItemInstanceFromIndex(instance));
		if(it == null)
			return;
			
		if(!guiValidate.getAccess("INVENTORY","INTERACT_ITEM")){
			return;
		}
			
		if(it.type == "ARMOR" || it.type == "WEAPON" || it.type == "JEWELRY" || it.type == "SPEEL"){ //POCHODNIE ITP ITD DODAÆ
			local im = it.mode;
		
			if(it.mode == "1H" || it.mode == "2H"){
				im = "MEELE";
				
				if(hud.useTool != -1){
					unequipItem(heroId,getItemInstanceFromIndex(hud.useTool))
					hud.useTool = -1;
					hud.clearSelectedSlot();
				}
			}
				
			if(it.mode == "BOW" || it.mode == "CBOW")
				im = "RANGED";
				
			local ringvals = -1;
			if(it.mode == "RING"){
				if("RING_1" in EquipedList && EquipedList["RING_1"].id == id){
					im = "RING_1";
					ringvals = 1;
				}else if("RING_2" in EquipedList && EquipedList["RING_2"].id == id){
					im = "RING_2";
					ringvals = 2;
				}else{
					if("RING_2" in EquipedList){
						im = "RING_2";
						ringvals = 2;					
					}
				}
			}
			
			if(it.type == "SPEEL"){
				if("RUNE_1" in EquipedList && EquipedList["RUNE_1"].id == id){
					im = "RUNE_1";
				}
				if("RUNE_2" in EquipedList && EquipedList["RUNE_2"].id == id){
					im = "RUNE_2";
				}
				if("RUNE_3" in EquipedList && EquipedList["RUNE_3"].id == id){
					im = "RUNE_3";
				}
				if("RUNE_4" in EquipedList && EquipedList["RUNE_4"].id == id){
					im = "RUNE_4";
				}	
			}
				
			if(im in EquipedList){
				ItemList[EquipedList[im].id].isUse = 0;
				unequipItem(heroId,getItemInstanceFromIndex(EquipedList[im].inst));
				
				local _result = EquipedList[im].inst;
				if(it.type != "SPEEL"){
				
					//Czyszczenie
					local num = invPartToNumber[im];

					if(inventory.invGui[num.id].type == "myItem"){
						local size = inventory.invGui[num.id].getBgSize();
						local pos = inventory.invGui[num.id].getBgPosition();	
						inventory.invGui[num.id] = MyButton2(pos[0],pos[1],size[0],size[1],0,num.txt,"FONT_OLD_10_WHITE_HI.TGA","1");
					}
					
					if(im == "RANGED"){
						local num = invPartToNumber["ARROW"];
						if(inventory.invGui[num.id].type == "myItem"){
							local size = inventory.invGui[num.id].getBgSize();
							local pos = inventory.invGui[num.id].getBgPosition();	
							inventory.invGui[num.id] = MyButton2(pos[0],pos[1],size[0],size[1],0,num.txt,"FONT_OLD_10_WHITE_HI.TGA","1");
						}
					}

					if(inventory.isOpen && inventory.invOption == 14 && inventory.invGui[num.id].type != "myItem")
						inventory.invGui[num.id].toggleTxt(true);
					
				}else{
					local num = invPartToNumber[im];

					if(inventory.invRunes[num.id].type == "myItem"){
						local size = inventory.invRunes[num.id].getBgSize();
						local pos = inventory.invRunes[num.id].getBgPosition();	
						inventory.invRunes[num.id] = MyButton2(pos[0],pos[1],size[0],size[1],0,num.txt,"FONT_OLD_10_WHITE_HI.TGA","1");
					}
				}
				
				sendEquipItem(EquipedList[im].uid,0,ringvals)
				
				delete EquipedList[im];
				DamageSystem.calcSum();
				if(instance == _result)
					return;
			}
			
			if(checkRequiredStatistics(instance) == false){
				if(inventory.isOpen)
					Sounds.Play("CANT_EQUIPITEM");
					return;
			}
			
			equipItem(heroId, it.instance);
			ItemList[id].isUse = 1;
	
			local ringval = -1;
			if(it.mode == "RING"){
				if(!("RING_1" in EquipedList)){
					im = "RING_1";
					ringval = 1;
				}else if(!("RING_2" in EquipedList)){
					im = "RING_2";
					ringval = 2;
				}
			}
			
			sendEquipItem(uid,1,ringval)

			if(it.type == "SPEEL"){
				if(!("RUNE_1" in EquipedList)){
					im = "RUNE_1";
				}else if(!("RUNE_2" in EquipedList)){
					im = "RUNE_2";	
				}else if(!("RUNE_3" in EquipedList)){
					im = "RUNE_3";	
				}else if(!("RUNE_4" in EquipedList)){
					im = "RUNE_4";
				}
			}
			
			if("SHIELD" in EquipedList){
				local possiSH = "possibilityShield" in it ? it.possibilityShield : false;
				if(!possiSH && it.type != "WEAPON")
					possiSH = true
				
				if(it.mode == "2H" || possiSH == false){
					local shield = EquipedList["SHIELD"];
					interactItem(shield.inst,shield.id,shield.uid)
				}
			}

			if(im == "SHIELD" && "MEELE" in EquipedList){
				local dwaha = Item.Get(getItemInstanceFromIndex(EquipedList["MEELE"].inst));
				if(dwaha != null){
					local possiSH = "possibilityShield" in dwaha ? dwaha.possibilityShield : false;
				if(!possiSH && it.type != "WEAPON")
					possiSH = true					
					
					if(dwaha.mode == "2H" || possiSH == false){
						dwaha = EquipedList["MEELE"];
						interactItem(dwaha.inst,dwaha.id,dwaha.uid)
					}
				}
			}

			EquipedList[im] <- {inst = instance, id = id, uid = uid};
			
			DamageSystem.calcSum();
		}else if(it.type == "FOOD" || it.type == "POTION"){
			useItem(heroId,getItemInstanceFromIndex(instance));
			sendEquipItem(uid,2,-1)
		}else if(it.type == "CONSTRUCTION"){
			furnishing.Start(getItemInstanceFromIndex(instance))
			
		}
		
		if(isOpen == true && invOption == 14){
			showItemsCharacter(); //Refresh!!
		}
	}
	
	function sendEquipItem(id,val,ring){
		local packet = Packet(PacketId.INV_EQUIPITEM);
		packet.writeInt32(id);
		packet.writeInt8(val);
		packet.writeInt8(ring);
		packet.send(RELIABLE);
	}	
	
	function isClickAction(x,y){
		if(x >= actionPanel.getPositionBackground().x && x <= actionPanel.getPositionBackground().x + actionPanel.getSizeBackground().width && y >= actionPanel.getPositionBackground().y && y <= actionPanel.getPositionBackground().y + actionPanel.getSizeBackground().height){
			return true
		}
		return false;
	}
	
	function onMouseDown(mouseBtn){
		if(inventory != null){
			if(inventory.isOpen){
				local cursor = getCursorPosition();
				if(mouseBtn == MOUSE_BUTTONLEFT){
					for(local i = 1; i < inventory.invGui.len(); i++){
						if(inventory.invGui[i].isClick(cursor.x,cursor.y)){
							if(i >= 14 && i <= 18){
								if(guiValidate.getAccess("DIALOG","INV_STOPPANEL")){
									if(inventory.clearAllOptions())
										inventory.selectOption(i-13);
								}
							}		
						}
					}				
					if(inventory.invOption == 15){ // 15 - 13 = 2
						if(actionPanel.isOpen == false){
							if(inventory.invEq[2].isClick(cursor.x,cursor.y))
								onMouseWheel(0.5)
								
							if(inventory.invEq[3].isClick(cursor.x,cursor.y))
								onMouseWheel(-0.5)
								
							for(local i = 4; i < inventory.invEq.len(); i++){
								if(inventory.invEq[i].isClick(cursor.x,cursor.y)){
									inventory.selectHeader(i - 3);
								}
							}
						}
					}
				}

				if(mouseBtn == MOUSE_BUTTONRIGHT || mouseBtn == MOUSE_BUTTONLEFT){
					if(inventory.invOption == 15){
						foreach(id, data in ItemList){
							if("isBgClick" in data.item && (data.item).isBgClick(cursor.x,cursor.y)){					
								if(!isPlayerInWater(heroId)){
									if(inventory.InvMoveIcon == -1 && inventory.iconPressed == false){
										if(actionPanel.getData() == null || ("uid" in actionPanel.getData() && actionPanel.getData().uid != data.uid)){
											if(getTickCount() >= actionPanel.getUseCooldown())
												actionPanel.start(true,"INVENTORY_EQUIP",cursor,{instance = data.instance, uid = data.uid, id = id, use = data.isUse});
											
										}
									}
								}
							}
						}
					}
				}
			}
		}
	}
	
	function onEquipItem(data){
		if(inventory != null){
			if(inventory.isOpen && !globalPanel.isOpen){	
				inventory.interactItem(data.instance,data.id,data.uid);
			}
		}
	}
	
	function onDropItem(data){
		if(inventory != null){
			if(inventory.isOpen && !globalPanel.isOpen){	
				if(data.id in ItemList && actionPanel.getInput() != ""){
					local it = ItemList[data.id];
					local packet = Packet(PacketId.INV_DROPITEM);
					packet.writeInt32(data.uid);
					packet.writeInt32((actionPanel.getInput()).tointeger());
					packet.send(RELIABLE);
				}
			}
		}	
	}
	
	function onMoveItem(data){
		if(inventory != null){
			if(inventory.isOpen)
				inventory.createMoveIcon(data.id,data.uid,data.instance,actionPanel.getInput());
			
		}
	}
	
	function onMouseWheel(value){
		if(value == 1)
			value = 0.5;
			
		if(value == -1)
			value = -0.5;
		
		if(inventory.isOpen && inventory.invOption == 15){
			local txtBGpos = inventory.bgTxt.getPosition();
			local txtBGsize = inventory.bgTxt.getSize();
			local cursor = getCursorPosition();
			if (cursor.x >= txtBGpos.x && cursor.x <= txtBGpos.x + txtBGsize.width && cursor.y >= txtBGpos.y && cursor.y <= txtBGpos.y + txtBGsize.height){
			
				local rpos = inventory.invEq[1].getSliderPosition();
				local size = inventory.invEq[1].getSize();
				local pos = inventory.invEq[1].getPosition();
				local posY = rpos[1] -= (value * PPI());
				if(posY >= pos[1] + 0.2*PPI() && posY <= pos[1]+size[1] - 3.2*PPI()){
					inventory.invEq[1].setSliderPosition(rpos[0],posY);
					inventory.updateBeginInventory();
				}
				
			}
		}	
	}
	
	function onPacket(packet){
	  local packetId = packet.readId()
		switch(packetId){
			case PacketId.INV_ADDITEM:
				local id = packet.readInt32();
				local instance = packet.readInt32();
				local amount = packet.readInt32();
				local use = packet.readInt8();
				local parameters = packet.readString();
				if(parameters != ""){
					parameters = JSONParser.parse(parameters);
				}else{
					parameters = {};
				}
				inventory.addItemToInventory({Id = id,Instance = instance,Amount = amount,Use = use, Parameters = parameters});	
			break;
			case PacketId.INV_CLEARITEM:
				Cumulative.clear();
				CrystalSlots.clear();
				ItemList.clear();
				ItemsId.clear();
				ItemsSort.clear();
				foreach(sid, mode in EquipedList){
					unequipItem(heroId,getItemInstanceFromIndex(mode.inst));
					
					foreach(num in invPartToNumber){
						if(inventory.invGui[num.id].type == "myItem"){
							local size = inventory.invGui[num.id].getBgSize();
							local pos = inventory.invGui[num.id].getBgPosition();	
							inventory.invGui[num.id] = MyButton2(pos[0],pos[1],size[0],size[1],0,num.txt,"FONT_OLD_10_WHITE_HI.TGA","1");
						}					
					}
					delete EquipedList[sid];
				}
				clearInventory();
				playerStructure.clearPlayerDamageData();
			break;
			case PacketId.INV_PREPARESPELL:
				local id = packet.readInt32();
				Player.Speel = id;
			break;
			case PacketId.INV_HIDE:
				inventory.start(false)
			break;
			case PacketId.INV_UPDATEITEMINSTANCE:
				local id = packet.readInt32();
				local instance = packet.readInt32();			
				inventory.updateInstance(id,instance)
			break;
		}
	}
	
	function onPlayerDead(pid){
		if(pid == heroId){
			if(inventory.isOpen){
				inventory.start(false);
			}
		}
	}
	
	function onPlayerSpellCast(pid, item){ //Remove after speel
		if(pid == heroId){
			print("Sppelcast "+item.instance)
			
			local id = Daedalus.index(item.instance)
		
			local speel = Item.Get(item.instance);
			local cost = ("manacost" in speel) ? speel.manacost : 0;
			if(cost > Player.Statistics[3]){
				playAni(pid,"T_CASTFAIL");
				unreadySpell(pid)			
				cancelEvent();
				return;
			}
			if(speel.mode != "RUNE"){
				local packet = Packet(PacketId.INV_SHOOT);
				packet.writeInt32(id);
				packet.send(RELIABLE);
			}
			local packet = Packet(PacketId.INV_UPDATEMANA);
			packet.writeInt32(id);
			packet.send(RELIABLE);
		}
	}
	
	function onPlayerShoot(pid, munition){
		if("RANGED" in EquipedList){
			local item = EquipedList["RANGED"];
			local arrow = Item.Get(getItemInstanceFromIndex(item.inst));
			if("munition" in arrow){
				local packet = Packet(PacketId.INV_SHOOT);
				packet.writeInt32(Daedalus.index(arrow.munition));
				packet.send(RELIABLE);
			}
		}
	}
	
	function onCommand(cmd, param){
		switch (cmd)
		{
			case "optionrender":
				(inventory.optionRender == true) ? inventory.optionRender = false : inventory.optionRender = true;
				Chat.print(252, 186, 3, "Zmieniono opcje renderowania "+inventory.optionRender);
				inventory.changeRenderOrIcon(inventory.optionRender);
			break
		}	
	}
	
	function Import(data){
		local _table = "table" in data ? data.table : null;
		local _index = "index" in data ? data.index : -1;
		
		if(_table == null)
			return;
	
		switch(_table){
			case "ItemList":
				if(_index == -1){
					return ItemList;
				}else{
					return ItemList[_index];
				}
			break;
			case "ItemsId":
				if(_index == -1){
					return ItemsId;
				}else{
					return ItemsId[_index];
				}
			break;
			case "ItemsSort":
				if(_index == -1){
					return ItemsSort;
				}else{
					return ItemsSort[_index];
				}
			break;
			case "Description":
				if(_index == -1){
					return Description;
				}else{
					return Description[_index];
				}
			break;
			case "CrystalSlots":
				if(_index == -1){
					return CrystalSlots;
				}else{
					return CrystalSlots[_index];
				}
			break;
			case "Cumulative":
				if(_index == -1){
					return Cumulative;
				}else{
					return Cumulative[_index];
				}
			break;
			case "invPartToNumber":
				if(_index == -1){
					return invPartToNumber;
				}else{
					return invPartToNumber[_index];
				}
			break;
		}
	}

	function onEquip(item){
		//Console.debug("zalozyles: "+item.instance);
	}
}



inventory <- Inventory();
addEventHandler("onKeyInput", inventory.onKeyInput.bindenv(Inventory));
addEventHandler("onOpenInventory", inventory.onOpenInventory.bindenv(Inventory));
addEventHandler("onRender", inventory.onRender.bindenv(Inventory));
addEventHandler("onMouseDown", inventory.onMouseDown.bindenv(Inventory));
addEventHandler("onMouseWheel", inventory.onMouseWheel.bindenv(Inventory));
addEventHandler("onPacket", inventory.onPacket.bindenv(Inventory));
addEventHandler("onPlayerDead", inventory.onPlayerDead.bindenv(Inventory));
addEventHandler("onPlayerSpellCast", inventory.onPlayerSpellCast.bindenv(Inventory));
addEventHandler("onPlayerShoot", inventory.onPlayerShoot.bindenv(Inventory));
addEventHandler("onCommand", inventory.onCommand.bindenv(Inventory));
addEventHandler("onDropElement", inventory.onDropElement.bindenv(Inventory));
addEventHandler("onEquipItem", inventory.onEquipItem.bindenv(Inventory));
addEventHandler("onDropItem", inventory.onDropItem.bindenv(Inventory));
addEventHandler("onMoveItem", inventory.onMoveItem.bindenv(Inventory));
addEventHandler("onEquip", inventory.onEquip.bindenv(Inventory));
