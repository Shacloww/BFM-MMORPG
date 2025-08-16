addEventHandler("onInit", function()
{
    Sentry.init({
        dsn = "https://f00e66a457875c7137a5f6b93119b283@o4507058067406848.ingest.us.sentry.io/4507058172067840",
        release = "battle-for-myrtana@2.3.12"
    })
})

local occured_errors = {}

addEventHandler("onScriptError", function(error, stackInfos)
{
    if (error in occured_errors)
        return

    local stacktrace = []
    local locals = {}

    foreach (level, stackInfo in stackInfos)
    {
        stacktrace.push({filename = stackInfo.src, funcname = stackInfo.func, lineno = stackInfo.line})

        foreach (localName, localValue in stackInfo.locals)
            locals[(level + 1) + ":" + localName] <- localValue != null ? localValue.tostring() : "null"
    }

    Sentry.captureEvent({
        message = error,
        level = SENTRY_LEVEL_ERROR,
        stacktrace = stacktrace
        contexts = {
            browser = {
                name = "g2o",
                version = "0.3.0"
            }

            locals = locals
        }
    })

    occured_errors[error] <- true
})