/////////////////////////////////////////
///	Defines
/////////////////////////////////////////
changeResolutionScale(); //Update scale res special for chat... resources/libs/controls/controls.nut <here>
local tick = getTickCount();
local clickMouse = time();
local clickMousePressed = false;
local textSpace = "";
const CHAT_VISIBLE = false;
local CHAT_LINE_SIZE = 0;

/////////////////////////////////////////
///	Line types
/////////////////////////////////////////

class ChatLine
{
	constructor(r, g, b, text, datas = null){
		_line = Draw(0, 0, text);
		
		local scale = _line.getScale();
		local calc = 0.60 - (0.04 * getResolutionScale());
		_line.setScale(0.88,0.8);		
		
		_line.color.set(r, g, b);
		_invisibleData = datas
	}

	function show(){
		_line.visible = true;
		_line.top();
		setRead(true);
	}
	
	function isBgClick(pos_x,pos_y){
		local pos = _line.getPosition()
		local size = Chat.guiBq.getSize().width -(1.5*PPI());
		local pos2 = Chat.guiBq.getPosition();
		if (pos_x >= pos2.x && pos_x <= pos2.x+size && pos_y >= pos.y && pos_y <= pos.y+(_line.height-10)){
			return true;
		}
		return false;	
	}
	
	function getPos(){
		return _line.getPosition();
	}
	
	function getText(){
		return _line.text;
	}

	function getVisible(){
		return _line.visible;
	}	
	
	function setAlpha(val){
		_line.color.a = val;
	}

	function hide(){
		_line.visible = false;
	}

	function update(x, y){
		_line.setPositionPx(x, y);
	}

	function offset(){
		return _line.heightPx;
	}
	
	function offsetNoPx(){
		return _line.height;
	}
	
	function setData(val){
		_invisibleData = val;
	}
	
	function getData(){
		return _invisibleData;
	}
	
	function getType()
		return "line";
		
	function getRead(){
		return _isRead;
	}
	
	function setRead(val){
		_isRead = val
	}

	_line = null;
	_invisibleData = null;
	_isRead = false;
}

//---------------------------------------

class ChatPlayerLine extends ChatLine{
	constructor(pid, r, g, b, text, datas = null){
		base.constructor(r, g, b, text, datas);
		
		local color = getPlayerColor(pid);
		_nickname = Draw(3*PPI(),60*PPI(),getPlayerName(pid)+": ");
		
		local scale = _nickname.getScale();
		local calc = 0.60 - (0.04 * getResolutionScale());
		//scale.width-calc,scale.height-0.2
		_nickname.setScale(0.88,0.8);
		
		_nickname.color.set(color.r, color.g, color.b);
	}

	function show(){
		base.show();
		_nickname.visible = true;
		_nickname.top();
		
		setRead(true)
	}

	
	function getVisible(){
		return _nickname.visible;
	}

	function getPos(){
		return _nickname.getPosition();
	}
	
	function setAlpha(val){
		_nickname.color.a = val;
	}

	function hide(){
		base.hide();
		_nickname.visible = false;
	}

	function update(x, y){
		base.update(_nickname.widthPx + x, y);
		_nickname.setPositionPx(x, y);
	}

	function offset(){
		return _nickname.heightPx;
	}
	
	function offsetNoPx(){
		return _nickname.height;
	}
	
	function getType()
		return "nickname";
		
	function getRead(){
		return _isRead;
	}
	
	function setRead(val){
		_isRead = val
	}

	_nickname = null;
	_isRead = false;
}

/////////////////////////////////////////
///	Chat
/////////////////////////////////////////

Chat <- {
	x = nax(3*PPI()),
	y = nay(59.5*PPI()),
	visible = CHAT_VISIBLE,
	isOpen = false,
	chatInvisible = false,
	chatMaxLines = 59.5*PPI(),
	chatMaxLinesFull = false,
	chatMaxInput = false,
	headerSlected = "L",
	headerSlectedId = 4,
	_location = 0,
	_lines = {
		["L"] = queue(), //Local
		["G"] = queue(), //Global
		["P"] = queue(), //Factions
		["F"] = queue(),
		["I"] = queue() //Informations
	},
	originalText = "",
	actualLenWrite = 0,
	guiBq = Texture(2.5 * PPI(),59 * PPI(),24 * PPI(),23 * PPI(),"DLG_CONVERSATION.TGA"),
	guiBgBasicInfo = {
		txt = Texture(21.5 * PPI(),81.80 * PPI(),5 * PPI(),1.8* PPI(),"LONG_BUTTON_OFF.TGA"),
		data = Draw(23 * PPI(),82 * PPI(),"10:00 / 10:00"),
		location = Draw(23 * PPI(),82 * PPI(),""),
	},
	guiElements = [
		Texture(3 * PPI(),79.5 * PPI(),21 * PPI(),2 * PPI(),"DLG_CONVERSATION.TGA"),
		Texture(3 * PPI(),79.5 * PPI(),21 * PPI(),2 * PPI(),"DIALOGE_FRAME.TGA"),
		Draw(3.5 * PPI(),79.9 * PPI(),""),
		MyButton2(24.25*PPI(),79.5 * PPI(),2 * PPI(),2 * PPI(),0,"MINI_SKIP_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),//Send
		//Options
		MyButton2(0.1*PPI(),(59+(3.1*0)) * PPI(),2.4 * PPI(),3 * PPI(),0,"MINI_SPEAK.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
		MyButton2(0.1*PPI(),(59+(3.3*1)) * PPI(),2.4 * PPI(),3 * PPI(),0,"MINI_SHOP_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
		MyButton2(0.1*PPI(),(59+(3.3*2)) * PPI(),2.4 * PPI(),3 * PPI(),0,"MINI_HERO_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
		MyButton2(0.1*PPI(),(59+(3.3*3)) * PPI(),2.4 * PPI(),3 * PPI(),0,"MINI_GUILD_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
		MyButton2(0.1*PPI(),(59+(3.3*4)) * PPI(),2.4 * PPI(),3 * PPI(),0,"MINI_HELP_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
		MyButton2(0.1*PPI(),(59+(3.3*5)) * PPI(),2.4 * PPI(),3 * PPI(),0,"MINI_ARROW_OP2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
		MyButton2(0.1*PPI(),(59+(3.3*6)) * PPI(),2.4 * PPI(),3 * PPI(),0,"MINI_ARROW_BOT2_T.TGA","FONT_OLD_10_WHITE_HI.TGA",""),
	],
}

Chat.guiBgBasicInfo.txt.color.set(0,0,0);
local scaleChatBasicInfo = Chat.guiBgBasicInfo.data.getScale();
local calcChatBasicInfo = 0.60 - (0.04 * getResolutionScale());
Chat.guiBgBasicInfo.data.setScale(0.88,0.8);
Chat.guiBgBasicInfo.location.setScale(0.88,0.8);
Chat.guiElements[2].setScale(0.88,0.8);

function Chat::updateBasicInfo(){
	local time = getTime();

	local dataA = "";
	local _name = "";
	local space = "";
	
	if(hud.getAreaText() != ""){
		dataA = AreaManager.getAreaData(hud.getAreaText());
		_name = (Player.Lang == "PL") ? dataA.name.pl : dataA.name.eng
		
		if(_name != "")
			space = " / ";
	}
	
	local dat = date();
	
	time.hour = ((time.hour <= 9) ? "0" : "") + time.hour;
	time.min = ((time.min <= 9) ? "0" : "") + time.min;
	
	dat.hour = ((dat.hour <= 9) ? "0" : "") + dat.hour;
	dat.min = ((dat.min <= 9) ? "0" : "") + dat.min;

	Chat.guiBgBasicInfo.data.text = space + "" + time.hour+":"+time.min+" / "+dat.hour+":"+dat.min;
	Chat.guiBgBasicInfo.location.text = _name;
	
	Chat.guiBgBasicInfo.data.setPosition((25.5 * PPI()) - Chat.guiBgBasicInfo.data.width, 82 * PPI())
	Chat.guiBgBasicInfo.location.setPosition((25.5 * PPI()) - Chat.guiBgBasicInfo.data.width - Chat.guiBgBasicInfo.location.width, 82 * PPI())
	
	if(space != "")
		Chat.guiBgBasicInfo.location.color.set(dataA.color[0],dataA.color[1],dataA.color[2]);
	
	local txtPos = Chat.guiBgBasicInfo.txt.getPosition();
	local txtSize = Chat.guiBgBasicInfo.txt.getSize();
	Chat.guiBgBasicInfo.txt.setPosition((24.5 * PPI()) - Chat.guiBgBasicInfo.data.width - Chat.guiBgBasicInfo.location.width, txtPos.y)
	Chat.guiBgBasicInfo.txt.setSize((2 * PPI()) + Chat.guiBgBasicInfo.data.width + Chat.guiBgBasicInfo.location.width, txtSize.height)
}

function Chat::updateInputMessage(_text){
	if(!Chat.isOpen)
		_text = "";

	if(_text.len() > originalText.len())
		Chat.actualLenWrite += _text.len();
	
	local slices = false;
	originalText = _text
	if(_text.len() != Chat.actualLenWrite && Chat.actualLenWrite != 0){
		if(Chat.actualLenWrite > _text.len())
			Chat.actualLenWrite = _text.len();
			
		if(Chat.actualLenWrite < 0)
			Chat.actualLenWrite = 0;
	
		local string1 = _text.slice(0, Chat.actualLenWrite)
		local string2 = _text.slice(Chat.actualLenWrite,_text.len())
		
		guiElements[2].text = string1+""+textSpace+""+string2;
		slices = true;
	}else{
		guiElements[2].text = _text+""+textSpace;
	}
	
	local minWidth = getlenFromWidth2(_text,guiElements[1].getSize().width +(1.5*PPI()))
	local act = Chat.actualLenWrite;
	if(minWidth != -1){
		if(minWidth >= Chat.actualLenWrite)
			act = minWidth;
	}
	local string3 = _text.slice(0, act)
	local minLen = getminLenFromWidth(string3,guiElements[1].getSize().width +(1.5*PPI()))
	if(minLen != -1){
		local www = act - minLen;
		if(www <= 0)
			www = 0;
		if(slices == false){
			guiElements[2].text = _text.slice(www, act)+""+textSpace;
		}else{
			local texcik = _text.slice(www, act);
			local string1 = texcik.slice(0, (Chat.actualLenWrite >= minWidth) ? minWidth : Chat.actualLenWrite)
			local string2 = texcik.slice((Chat.actualLenWrite >= minWidth) ? minWidth : Chat.actualLenWrite,texcik.len())
			guiElements[2].text = string1+""+textSpace+""+string2;
		}
	}
}

//---------------------------------------
function Chat::addMessageWithHyperLink(r,g,b,message,event,header = "L"){
	local params = [null];
	if("params" in event){
		foreach(paramId, paramData in event.params){
			params.append(paramData);
			//print("Dodano parametr: "+paramData);
		}
	}
	
	local eventName = ("name" in event) ? event.name : null;
	if(eventName == null)
		return;

	local formatparam = "."+JSONEncoder.encode(params);
	local encoded = base64.encode(eventName+""+formatparam);

	local translateClickText = (Player.Lang == "PL") ? "KLIKNIJ" : "CLICK";
	local hyperlink = "[("+translateClickText+"."+encoded+")] ";

	if(header == "ALL"){
		foreach(id,line in _lines){
			Chat.printText(r, g, b,hyperlink+message,id)
		}
	}else{
		Chat.printText(r, g, b,hyperlink+message,header)
	}
}

function Chat::addItemToChat(instance,crystals,owner,att = ""){
	if(!chatInputIsOpen())
		return;
		
	local it = Item.Get(getItemInstanceFromIndex(instance));
	if(it != null){
		local nameit = (Player.Lang == "PL") ? it.name.pl : it.name.eng;
		
		local param = {
			owner = owner,
			crystals = crystals,
			attainability = att,
		}

		local formatparam = "."+JSONEncoder.encode(param);


		local encoded = base64.encode(instance+""+formatparam);
		local formattext = chatInputGetText() + "[("+nameit+"."+encoded+")] ";
		chatInputSetText(formattext)
		updateInputMessage(chatInputGetText());
	}
}

function Chat::removeItemFromChat(len1,len2){
	local string = originalText;
	local string1 = string.slice(0, len1)
	local string2 = string.slice(len2+1, string.len())
	chatInputSetText(string1+""+string2)
	updateInputMessage(string1+""+string2);
}

function Chat::acceptLineModify(line){
	local string = chatInputGetText();
	local checkEqual = string.find("[");
	local checkComma = string.find("]");
	
	if(checkEqual == null || checkComma == null)
		return;	
	if(line > checkEqual && line <= checkComma){
		removeItemFromChat(checkEqual,checkComma)
	}
	return;
}


function Chat::formatHyperLinkData(line){
	local string = line.getText();
	local checkEqual = string.find("[");
	local checkComma = string.find("]");

	if(checkEqual == null || checkComma == null)
		return null;


	local dataaaa = (line.getData() != null) ? base64.decode(line.getData()) : "";
	string = split(dataaaa, ".");

	local formatData = JSONParser.parse(string[1]);
	if(typeof(formatData) == "array"){
		formatData = {params = formatData}
	}
	formatData.name <- string[0]

	return {object = formatData};
}

function Chat::hyperlinkIsClick(line,x,y){
	local pos = line.getPos();
	local size = guiBq.getSize().width -(1.5*PPI());
	local pos2 = guiBq.getPosition();
	if (x >= pos2.x && x <= pos2.x+size && y >= pos.y && y <= pos.y+(line.offsetNoPx()-10)){
		return true;
	}
	return false;
}

//--------------------------------------- Hyperlink manager

//---------------------------------------

function Chat::toggle(val){
	if(!(Chat.chatInvisible)){
		(val == false) ? hide() : show();
	}else{
		hide();
	}
}

function Chat::setVisible(val){
	if(!(val)){
		Chat.chatInvisible = true;
		return "Poka¿";
	}else{
		Chat.chatInvisible = false;
		return "Ukryj";
	
	}
}

//---------------------------------------

function Chat::show(){
	if(!(Chat.chatInvisible)){
		visible = true;

		toggleGui(true)
	}
}

function Chat::hide(){
	visible = false;

	toggleGui(false)
}

function Chat::getLines(){
	return _maxLines;
}

//---------------------------------------

function Chat::toggleGui(val){
	if(guiValidate.getAccess("CHAT","TOGGLE")){
		if(val){
			Chat.isOpen = true;
			Chat.guiBq.visible = true;
			
			foreach(data in Chat.guiBgBasicInfo)
				data.visible = true;
				
			foreach(id,dat in Chat.guiElements){
				if("type" in dat){
					dat.toggle(true);
					dat.setColor(255, 0, 0);
					dat.setScale(0.88,0.8)
				}else{
					dat.visible = true;
				}
			}
			
			foreachVisibleLine(function(line)
			{
				line.show();
			})
		}else{
			Chat.isOpen = false;
			chatInputSetText("");
			Chat.updateInputMessage("");
			Chat.guiBq.visible = false;
			foreach(data in Chat.guiBgBasicInfo)
				data.visible = false;
				
			foreach(id,dat in Chat.guiElements){
				if("type" in dat){
					dat.toggle(false);
				}else{
					dat.visible = false;
				}
			}
			foreach (line in _lines[headerSlected])
				line.hide();
		}
	}else{
		if(chatInputIsOpen())
			Chat.closeChatInput(false);
	}
}

function Chat::getReadCount(header){
	local count = 0;
	foreach (line in _lines[header]){
		if(line.getRead() == false){
			count++;
		}
	}
	
	return count;
}

//---------------------------------------

function Chat::printPlayer(pid, r, g, b, msg, type = "L"){
	local sliceMsg = sliceprintText(msg,pid)
	foreach(id,dat in sliceMsg){
		if(id != "DATA"){
			if(id == 0){
				_printLine(ChatPlayerLine(pid, r, g, b, dat, sliceMsg["DATA"]),type);
			}else{
				_printLine(ChatLine(r, g, b, dat, sliceMsg["DATA"]),type);
			}
		}
	}
}

//---------------------------------------

function Chat::printText(r, g, b, msg,type = "L"){
	local sliceMsg = sliceprintText(msg)
	foreach(id,dat in sliceMsg){
		if(id != "DATA"){
			_printLine(ChatLine(r, g, b, dat, sliceMsg["DATA"]),type);
		}
	}
}

//---------------------------------------

function Chat::firstVisibleLine()
{
	local mLines = 30;
	if(chatMaxLinesFull == true)
		mLines = CHAT_LINE_SIZE;

	local idx = _lines[headerSlected].len() - mLines + _location

	if (idx < 0)
		idx = 0

	return idx
}

//---------------------------------------

function Chat::lastVisibleLine()
{
	if (!_lines[headerSlected].len())
		return -1

	return _lines[headerSlected].len() - 1 + _location
}

//---------------------------------------

function Chat::foreachVisibleLine(callback)
{
	for (local i = firstVisibleLine(), end = lastVisibleLine(); i <= end; ++i)
		callback(_lines[headerSlected][i])
}

//---------------------------------------

function Chat::setLocation(newLocation)
{
	local mLines = 30;
	if(chatMaxLinesFull == true)
		mLines = CHAT_LINE_SIZE;

	if (_location == newLocation)
		return

	if (_lines[headerSlected].len() < mLines)
		return

	if ((_lines[headerSlected].len() - mLines + newLocation < 0) || (newLocation > 0))
		return

	foreachVisibleLine(function(line)
	{
		line.hide();
	})

	_location = newLocation
	_calcPosition()
}

//---------------------------------------
function Chat::location()
{
	return _location
}


function Chat::_printLine(line,head)
{
	_calcMaxLength(line)
	
	local pos_y = 0;
	if(_lines[head].len() != 0)
		pos_y = _lines[head].back().getPos().y;

	_lines[head].push(line);
	if (pos_y > 74*PPI() && pos_y != 0)
	{
		_lines[head][firstVisibleLine() - 1].hide();

		if(_lines[head].len() > 50)
			_lines[head].pop();
	}
	
	_calcPosition();
	updateHeaderReadCount(head,getReadCount(head));
}

function Chat::updateHeaderReadCount(head,count){
	//local counter = 0;
	local numhead = null;
	switch(head){
		case "L":
			numhead = 4;
		break;
		case "G":
			numhead = 5;
		break;
		case "P":
			numhead = 6;
		break;
		case "F":
			numhead = 7;
		break;		
		case "I":
			numhead = 8;
		break;
	}
	
	if(numhead != null){
		if(typeof(count) != "string" && count == 0)
			count = "";
			
		if(typeof(count) != "string" && count >= 10)
			count = "+9";
			
		if(typeof(count) != "string")	
			count = count.tostring();
	
	
		//print("Poszlo "+count);
		guiElements[numhead].Update(count)
		//print("vis "+guiElements[numhead].draw.visible);
	}
}
//
function Chat::_calcMaxLength(line)
{
	if(Chat.chatMaxLinesFull == false){
		if(Chat.chatMaxLines > 74*PPI()){
			Chat.chatMaxLines = _lines.len();
			CHAT_LINE_SIZE++;
			Chat.chatMaxLinesFull = true;
			return;
		}	
		Chat.chatMaxLines += line.offsetNoPx();
		CHAT_LINE_SIZE++;
	}
}

//---------------------------------------

function Chat::_calcPosition(){
	local offset = 0;
	foreachVisibleLine(function(line)
	{
		if (visible && !line.getVisible())
			line.show();

		line.update(x, y + offset);
		offset += line.offset();
	})

	chatInputSetPosition(-500, -500);
}

function Chat::closeChatInput(ty = true){
	chatInputClose();
	
	if(guiValidate.getOpen() == null){
		disableAllControls(true);
		setFreeze(false);
		disableAllControls(true);
		Camera.movementEnabled = true;
		setCursorVisible(false);
	}
	clickMousePressed = false;	
	textSpace = "";
	chatInputSetText("");
	Chat.updateInputMessage("");
	Chat.setLocation(0);
	if(ty){
		Chat.toggleGui(false);
	}else{
		Chat.setAlfa(190);
	}
	Chat.actualLenWrite = 0;
}

/////////////////////////////////////////

local function prevLine(){
	local test = Chat.actualLenWrite - 1;
	if(test <= 0)
		test = 0;
				
	Chat.actualLenWrite = test;
}

local function nexLine(){
	local test = Chat.actualLenWrite + 1;
	if(test > Chat.originalText.len())
		test = Chat.originalText.len();
				
	Chat.actualLenWrite = test;		
}

function Chat::setAlfa(value){
	foreach (line in _lines[headerSlected]){
		line.setAlpha(value);
	}
	local addalf = (value != 255) ? 50 : 0;
	
	Chat.guiBq.color.a = value - addalf;
	
	foreach(data in Chat.guiBgBasicInfo)
		data.color.a = value - 20 - addalf;
	
	foreach(id,dat in Chat.guiElements){
		if("type" in dat){
			dat.setAlpha(value);
		}else{
			dat.color.a = value;
		}
	}
}

function Chat::showHeader(option,number){
	foreach (line in _lines[headerSlected])
		line.hide();
		
	if(headerSlectedId != number){
		local textura = Chat.guiElements[headerSlectedId].getTexture();
		if(textura.find("_T.TGA") == null)
			Chat.guiElements[headerSlectedId].setTexture(textura.slice(0, textura.len() - 4)+"_T.TGA");
		
		local textura2 = Chat.guiElements[number].getTexture();
		if(textura2.find("_T.TGA") != null)
			Chat.guiElements[number].setTexture(textura2.slice(0, textura2.len() - 6)+".TGA");
	}	
	headerSlected = option;
	headerSlectedId = number;
	Chat.setLocation(0);
	Chat._calcPosition() 
	updateHeaderReadCount(option,getReadCount(option));
}

//---------------------------------------

function Chat::runCommand(eventname,params){
	eventFromHyperLink[eventname].acall(params)
}

function chatPressKeyT(){
	if (Chat.visible && !Faction.headers["FACTIONLIST"].search.isActive()){
		if(Player.LogedIn){
			if(guiValidate.getAccess("CHAT","CANCELOPEN")){
				if(guiValidate.getOpen() == null){
					disableAllControls(false);
					setFreeze(true);						
					Camera.movementEnabled = false;
					setCursorVisible(true);
					setCursorPosition(8192/2, 8192/2);
				}					
				Chat.toggleGui(true);
				chatInputOpen();
				Chat.setAlfa(255);
			}
		}
	}
}

//
local function onKeyDownHandler(key){
	if (chatInputIsOpen()){
		local rider = mount.getRider(heroId)
		if(rider == null)
			playGesticulation(heroId);

		switch (key){
			case KEY_RETURN:
				chatInputSend();
				Chat.closeChatInput(false);
			break;

			case KEY_ESCAPE:
				Chat.closeChatInput(false);
			break;
				
			case KEY_LEFT:
				prevLine();
			break;
				
			case KEY_RIGHT:
				nexLine()	
			break;
			
			case KEY_LBRACKET:
				cancelEvent();
			break;
			
			case KEY_RBRACKET:
				cancelEvent();
			break;
		}
	}else{
		switch (key){
			case hotKeys.key_open_chat:
				chatPressKeyT();
			break;
			
			case hotKeys.key_chat_1: 
				if(isKeyPressed(hotKeys.key_interact)){
					cancelEvent();
					Chat.showHeader("L",4);
				}
			break;
			
			case hotKeys.key_chat_2: 
				if(isKeyPressed(hotKeys.key_interact)){
					cancelEvent();
					Chat.showHeader("G",5);
				}
			break;	
			
			case hotKeys.key_chat_3: 
				if(isKeyPressed(hotKeys.key_interact)){
					cancelEvent();
					Chat.showHeader("P",6);
				}
			break;
			
			case hotKeys.key_chat_4: 
				if(isKeyPressed(hotKeys.key_interact)){
					cancelEvent();
					Chat.showHeader("F",7);
				}
			break;			

			case hotKeys.key_chat_5: 
				if(isKeyPressed(hotKeys.key_interact)){
					cancelEvent();
					Chat.showHeader("I",8);
				}
			break;			
		}
	}
}
addEventHandler("onKeyDown", onKeyDownHandler);

local function onKeyInputHandler(key,character){
	if (chatInputIsOpen()){
		if(key != KEY_RIGHT && key != KEY_LEFT && key != hotKeys.key_open_inventory && key != KEY_RETURN && key != MOUSE_BUTTONLEFT)
			Chat.acceptLineModify(Chat.actualLenWrite)
			
		Chat.updateInputMessage(chatInputGetText());
		
		switch(key){
			case KEY_BACK:
				prevLine();
			break;		
		}
	}
}

addEventHandler("onKeyInput", onKeyInputHandler);

//---------------------------------------
function sliceprintText(message, pid = -1){
	local checkEqual = message.find("[");
	local checkComma = message.find("]");
	local invData = null;
	if(checkEqual != null || checkComma != null){
		local text = message.slice(checkEqual+2, checkComma-1);
		local sinvData = split(text, ".")
		invData = sinvData[1];	
		local string1 = message.slice(0, checkEqual)
		local string2 = message.slice(checkComma+1, message.len())	
		message = string1+" [("+sinvData[0]+")] "+string2;
	}
	local messages = {};
	local length = 0;
	if(pid != -1){
		message = getPlayerName(pid)+": "+message;
		length = (getPlayerName(pid)+": ").len();
	}
	//Dzielenie za pomoca szerokoœci
	local test = getlenFromWidth(message,Chat.guiBq.getSize().width -(1.5*PPI()))
	foreach(id,data in test){
		if(id == 0){
			messages[id] <- message.slice(length, data)
		}else{
			messages[id] <- message.slice(0, data)
		}
		message = message.slice(data);
	}
	
	
	messages["DATA"] <- invData;
	
	return messages;
}


local function messageHandler(pid, r, g, b, message)
{
	if(Player.LogedIn == false)
		return;

	if(message == "")
		return;

	local header = message.slice(0, 1);
	message = message.slice(1, message.len());

	if (pid != -1)
		Chat.printPlayer(pid, r, g, b, message, header);
	else
		Chat.printText(r, g, b, message, header);
		
	Head.addToPopup("P_"+pid,message)
}

addEventHandler("onPlayerMessage", messageHandler);

//---------------------------------------

function startplayHandler()
{
	chatInputSetPosition(-500, -500);
	Chat.toggle(true);
}
addEventHandler("onStartPlay", startplayHandler);

local cooldownUpdateBasicInfo = getTickCount();

local function renderHandler()
{
	
	if(getTickCount() >= cooldownUpdateBasicInfo){
		Chat.updateBasicInfo()
		
		cooldownUpdateBasicInfo = getTickCount() + 60
	}

	if(Chat.isOpen){
		if(chatInputIsOpen()){
			if(guiValidate.getOpen() != null && guiValidate.getOpen() != "INVENTORY" && guiValidate.getOpen() != "FACTION" && !Faction.headers["FACTIONLIST"].search.isActive()){
				Chat.closeChatInput(true)
				return;
			}
			
			Chat.updateInputMessage(chatInputGetText());
			
			local cursor = getCursorPosition();
			foreach(id,dat in Chat.guiElements){
				if("type" in dat){
					local textura = dat.getTexture();
					if(dat.isClick(cursor.x,cursor.y)){
						if(textura.find("_T.TGA") != null){
							dat.setTexture(textura.slice(0, textura.len() - 6)+".TGA");
							Sounds.Play("CHANGE_TIK");
						}
					}else{
						if(textura.find("_T.TGA") == null){
							if(Chat.headerSlectedId != id){
								dat.setTexture(textura.slice(0, textura.len() - 4)+"_T.TGA");
							}
						}					
					}
				}
			}	

			Chat.foreachVisibleLine(function(line)
			{
				if(Chat.hyperlinkIsClick(line,cursor.x,cursor.y)){
					local data = Chat.formatHyperLinkData(line)
					if(data != null){
						if("owner" in data.object && "crystals" in data.object && "attainability" in data.object){
							inventory.showDescription(line,data.object.name.tointeger(),data.object.owner,data.object.crystals,true, (data.object.crystals != "") ? data.object.attainability : null);
							inventory.updateDescription();
						}else if("params" in data.object){
							if(isMouseBtnPressed(MOUSE_BUTTONLEFT)){
								if(!(clickMousePressed)){
									if(time() >= clickMouse){
										Chat.runCommand(data.object.name,data.object.params)
										clickMouse = time() + 1;
									}
									clickMousePressed = true;
								}
							}else{
								if(clickMousePressed)
									clickMousePressed = false;
							}
						}
					}
				}else{
					//print("NO");
				}
			})			
		}else{
			if(Chat.guiBq.color.a == 255)
				Chat.setAlfa(190)
		}
		if(getTickCount() >= tick){
			if(textSpace == ""){
				textSpace = "|";
			}else{
				textSpace = "";
			}
		
			tick = getTickCount() + 200;
		}
	}else{
		if(guiValidate.getOpen() == null && !(Chat.chatInvisible)){
			if(Player.LogedIn){
				Chat.toggleGui(true);
			}
		}
	}
}

addEventHandler("onRender", renderHandler);


local function clickHandler(mouseBtn){
	if(Chat.isOpen){
		if(chatInputIsOpen()){
			local cursor = getCursorPosition();
			foreach(id,dat in Chat.guiElements){
				if("type" in dat){
					if(dat.isClick(cursor.x,cursor.y)){
						if(Chat.guiElements[id] == Chat.guiElements[3]){ // Send
							chatInputSend();
							Chat.closeChatInput(false);
						}else if(Chat.guiElements[id] == Chat.guiElements[4]){ // Local
							Chat.showHeader("L",4);
						}else if(Chat.guiElements[id] == Chat.guiElements[5]){ // Global
							Chat.showHeader("G",5);
						}else if(Chat.guiElements[id] == Chat.guiElements[6]){ // Group
							Chat.showHeader("P",6);	
						}else if(Chat.guiElements[id] == Chat.guiElements[7]){ // Factions
							Chat.showHeader("F",7);
						}else if(Chat.guiElements[id] == Chat.guiElements[8]){ // Informations
							Chat.showHeader("I",8);
						}else if(Chat.guiElements[id] == Chat.guiElements[9]){ // Pageup
							Chat.setLocation(Chat.location() - 1)
						}else if(Chat.guiElements[id] == Chat.guiElements[10]){ // Pagedown
							Chat.setLocation(Chat.location() + 1)
						}
					}
				}
			}		
		}
	}
}
addEventHandler("onMouseDown", clickHandler);

local function dropHandler(cursor,element, count){
	if(Chat.isOpen){
		if(guiValidate.getAccess("CHAT","ADD_ITEM")){
			local chatbgPos = Chat.guiBq.getPosition();
			local chatbgSize = Chat.guiBq.getSize();
			if(cursor.x > chatbgPos.x && cursor.x < chatbgPos.x + chatbgSize.width && cursor.y > chatbgPos.y && cursor.y < chatbgPos.y + chatbgSize.height){
				local ItemList = inventory.Import({table = "ItemList"});
				local ItemsId = inventory.Import({table = "ItemsId"});
			
				local _cry = ("crystals" in ItemList[ItemsId[element]].parameters) ? ItemList[ItemsId[element]].parameters.crystals : {};
				local _own = ("owner" in ItemList[ItemsId[element]].parameters) ? ItemList[ItemsId[element]].parameters.owner : "";
				local _att = ("attainability" in ItemList[ItemsId[element]].parameters) ? ItemList[ItemsId[element]].parameters.attainability : "";
					
				Chat.addItemToChat(ItemList[ItemsId[element]].instance, _cry, _own, _att);
			}
		}
	}
}
addEventHandler("onDropElement", dropHandler);

local function onMouseWheelHandler(value){
	if(Chat.isOpen){
		local chatbgPos = Chat.guiBq.getPosition();
		local chatbgSize = Chat.guiBq.getSize();
		local cursor = getCursorPosition();
		if(cursor.x > chatbgPos.x && cursor.x < chatbgPos.x + chatbgSize.width && cursor.y > chatbgPos.y && cursor.y < chatbgPos.y + chatbgSize.height){
		
			if(value == 1)
				Chat.setLocation(Chat.location() - 1)
				
			if(value == -1)
				Chat.setLocation(Chat.location() + 1)
		}
	}		
}	
addEventHandler("onMouseWheel", onMouseWheelHandler);