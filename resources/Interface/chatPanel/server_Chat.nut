local _sendMessageToPlayer  = sendMessageToPlayer 
function sendMessageToPlayer(pid,r,g,b,text,header = "L")
{
  _sendMessageToPlayer(pid,r,g,b,header+""+text);
}

local _sendPlayerMessageToAll  = sendPlayerMessageToAll 
function sendPlayerMessageToAll(spid,r,g,b,text,header = "L")
{
  _sendPlayerMessageToAll(spid,r,g,b,header+""+text);
}

local _sendPlayerMessageToPlayer  = sendPlayerMessageToPlayer 
function sendPlayerMessageToPlayer(spid,rpid,r,g,b,text,header = "L")
{
  _sendPlayerMessageToPlayer(spid,rpid,r,g,b,header+""+text);
}

local _sendMessageToAll  = sendMessageToAll 
function sendMessageToAll(r,g,b,text,header = "L")
{
  _sendMessageToAll(r,g,b,header+""+text);
}