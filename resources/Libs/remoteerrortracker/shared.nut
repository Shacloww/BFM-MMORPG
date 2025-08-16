function collectstackinfos()
{
	local depth = 3
	local stackInfos = []

	while (true)
	{
		local stackInfo = getstackinfos(depth)
		if (stackInfo == null)
			break

		stackInfos.push({
			func = stackInfo.func,
			src =  stackInfo.src,
			line = stackInfo.line,
			locals = stackInfo.locals
		})

		++depth
	}

	return stackInfos
}

function collectstackinfos()
{
	local depth = 3
	local stackInfos = []

	while (true)
	{
		local stackInfo = getstackinfos(depth)
		if (stackInfo == null)
			break

		stackInfos.push({
			func = stackInfo.func,
			src =  stackInfo.src,
			line = stackInfo.line,
			locals = stackInfo.locals
		})

		++depth
	}

	return stackInfos
}

class ScriptErrorMessage extends BPacketMessage {
	</ type = BPacketString />
	error = ""

	</ type = BPacketArray(BPacketObject({ func = BPacketString, src = BPacketString, line = BPacketInt32, locals = BPacketTable(BPacketString, BPacketAny) })) />
	stackInfos = null
}