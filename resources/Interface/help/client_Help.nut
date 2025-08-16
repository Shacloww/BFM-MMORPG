/*

	Developed by: Retrok

*/
local textHelp = "[#00d62b]Skróty klawiszowe i komendy:\nB - panel statystyk postaci\nC - wyposa¿enie postaci\nTAB - ekwipunek\nN - dziennik zadañ\nM - mapa œwiata\nZ (trzymaæ) - sprint\nT - chat\nCTRL - interakcja z NPC\nCTRL+H - Handel\n/stuck - odblokowanie postaci\n\n[#fff700]Ekwipunek:\nLPM - u¿ycie/na³o¿enie\nPPM - wyrzucenie\nDodawanie HOTKEYA - Trzymanie CTRL + przesuniêcie przedmiotu na pasek szybkiego wyboru\nSystem wzmocnieñ - Trzymanie CTRL + po³¹czenie kamienia z wybranym przedmiotem\nDodanie przedmiotu na chat - Trzymanie CTRL + przesuniêcie przedmiotu na chat\nChowanie do magazynu - Trzymanie CTRL + przesuniêcie do magazynu\nWyci¹ganie z magazynu - LPM na przedmiot\n\n[#ffbb00]Grupa:\nCTRL+G - Dodanie do grupy\nlub /grupa zapros id\nlub /grupa zapros nazwagracza\n/grupa opusc - wyjœcie z grupy\n\n[#001aff]Statystyki:\nSi³a - zwiêkszenie obra¿eñ mieczy, toporów i obuchów\nZrêcznoœæ - zwiêkszenie obra¿eñ szpad, w³óczni i ³uków\nInteligencja - zwiêkszenie obra¿eñ kosturów i run\nWitalnoœæ - zwiêkszenie iloœci punktów ¿ycia\nM¹droœæ - Zwiêkszenie iloœci punktów many\nRegeneracja HP - regeneracja punktów ¿ycia /5s\nRegenracja MP - regenracja punktów many /5s\nKondycja - zwiêkszenie d³ugoœci sprintu\nPercepcja - szansa na³o¿enia specjalnego\n";

class HelpPanel {
	isOpen = false;
	
	constructor(){}

	function start(val){
		isOpen = val;
		generalPanel.start(val)
		if(val){
			generalPanel.setHeader("Pomoc");
			generalPanel.fillData(textHelp);
		}
	}
}

helpPanel <- HelpPanel();