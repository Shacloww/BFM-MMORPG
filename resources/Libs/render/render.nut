/*
 
  Developed by: Retrok
 
*/
addEvent("onRenderWoG");

WogRender <- {
    start = function()
    {
		callEvent("onRenderWoG");
    }
}
setTimer(WogRender.start.bindenv(WogRender), 50, 0);