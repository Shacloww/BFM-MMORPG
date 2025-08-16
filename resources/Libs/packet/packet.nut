function Packet::readId()
    return readUInt8()

function Packet::writeId(id)
    writeUInt8(id)
	
function Packet::readArray(){
	local count = readInt8();
}

function Packet::writeArray(){

}

local __Packet = Packet

Packet = class extends __Packet
{
    constructor(id = null)
    {
        base.constructor()

        if (type(id) != "integer")
            return

        writeId(id)
    }
}
