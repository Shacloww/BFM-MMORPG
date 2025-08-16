addEvent("onScriptError")
addEvent("onPlayerScriptError")

local regex_find_ansi_part = regexp("\x1b\\[\\d+.*?m")
local function logMessage(textColorized) {
	local begin = 0
	local text = ""

	foreach (i,v in regex_find_ansi_part.captureall(textColorized))
	{
		text += textColorized.slice(begin, v.begin)
		begin = v.end
	}

	text += textColorized.slice(begin, textColorized.len())

	print(textColorized)
	serverLog(text)
}

local ANSI_RESET = "\x1b[0m"
local ANSI_BRIGHT_RED = "\x1b[0;91m"
local ANSI_BRIGHT_YELLOW = "\x1b[0;93m"
local ANSI_CYAN = "\x1b[0;36m"

local regex_type_addres = regexp("\\(([a-z]*) : (0x[0-9A-F]*)\\)")
local function printClientError(pid, error, stackInfos) {
	local origin = stackInfos[0]
	logMessage(ANSI_BRIGHT_YELLOW + "[squirrel]" + ANSI_BRIGHT_RED + " Runtime error: " + origin.src + ":" + origin.line + ": " + error + ANSI_RESET)

	logMessage(ANSI_CYAN + "-== player ==-" + ANSI_RESET)
	logMessage("+  id: " + pid)
	logMessage("+  name: \"" + getPlayerName(pid) + "\"")

	logMessage(ANSI_CYAN + "-== callstack ==-" + ANSI_RESET)
	local root = stackInfos.pop()

	foreach (idx, stackFrame in stackInfos)
		logMessage(ANSI_BRIGHT_YELLOW + (idx + 1) + ANSI_RESET + ": " + stackFrame.src + ":" + stackFrame.line + " in function: " + "\"" + stackFrame.func + "\"")
	logMessage(ANSI_BRIGHT_YELLOW + (stackInfos.len() + 1) + ANSI_RESET + ": " + root.src + ":" + root.line + " in \"" + root.func + "\"")

	stackInfos.push(root)

	logMessage(ANSI_CYAN + "-== locals ==-" + ANSI_RESET)
	foreach (idx, stackFrame in stackInfos)
	{
		foreach (localName, localValue in stackFrame.locals)
		{
			local type = typeof localValue

			if (type == "null")
			{
				logMessage(ANSI_BRIGHT_YELLOW + (idx + 1) + ANSI_RESET + ": " + type + ": " + localName)
				continue
			}

			if (type == "string" && regex_type_addres.match(localValue))
			{
				local groups = regex_type_addres.capture(localValue)

				type = localValue.slice(groups[1].begin, groups[1].end)
				localValue = localValue.slice(groups[2].begin, groups[2].end)
			}

			logMessage(ANSI_BRIGHT_YELLOW + (idx + 1) + ANSI_RESET + ": " + type + ": " + localName + "(" + localValue + ")")
		}
	}
}

ScriptErrorMessage.bind(function(pid, data) {
	local error = data.error
	local stackInfos = data.stackInfos

	if (!callEvent("onPlayerScriptError", pid, error, stackInfos))
		printClientError(pid, error, stackInfos)
})

local _errorhandler = geterrorhandler()
local function errorHandler(error)
{
	_errorhandler(error, 2)

	local stackInfos = collectstackinfos()
	callEvent("onScriptError", error, stackInfos)
}

seterrorhandler(errorHandler)