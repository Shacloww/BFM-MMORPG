local assignable_types = {
    "null": true,
    "bool": true,
    "integer": true,
    "float": true,
    "string": true,
    "function": true,
}

local array = getdefaultdelegate("array")

array.copy <- function()
{
    return clone this
}

array.deepcopy <- function()
{
    local result = []

    foreach (idx, value in this)
    {
        local type = ::type(value)

        if (type in assignable_types)
            result.push(value)
        else
            result.push(value.deepcopy())
    }

    return result
}

local table = getdefaultdelegate("table")

table.copy <- function()
{
    return clone this
}

table.deepcopy <- function()
{
    local result = {}

    foreach (idx, value in this)
    {
        local type = ::type(value)

        if (type in assignable_types)
            result[idx] <- value
        else
            result[idx] <- value.deepcopy()
    }

    return result
}

local instance = getdefaultdelegate("instance")

instance.copy <- function()
{
    return clone this
}

instance.deepcopy <- function()
{
    local cls = this.getclass()
    local result = cls.instance()

    foreach (idx, value in cls)
    {
        value = this[idx]
        
        local type = ::type(value)
        if (type == "function")
            continue

        if (type in assignable_types)
            result[idx] = value
        else
            result[idx] = value.deepcopy()
    }

    return result
}