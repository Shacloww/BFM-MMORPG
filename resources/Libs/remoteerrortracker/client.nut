addEvent("onScriptError")

local occured_errors = {}

local _errorhandler = geterrorhandler()
local function errorHandler(error)
{
	_errorhandler(error, 2)

	if (error in occured_errors)
		return

	local stackInfos = collectstackinfos()
	if (!callEvent("onScriptError", error, stackInfos))
		ScriptErrorMessage(error, stackInfos).serialize().send(RELIABLE)

	occured_errors[error] <- true
}

seterrorhandler(errorHandler)