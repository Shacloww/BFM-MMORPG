local player = []

addEventHandler("onInit", function()
{
    for (local i = 0, end = getMaxSlots(); i < end; ++i)
        player.push({equippedArmorParts = []})
})

addEventHandler("onPlayerJoin", function(pid)
{
    for (local i = 0, end = getMaxSlots(); i < end; ++i)
    {
        if (pid == i || !isPlayerConnected(i))
            continue

        local packet = Packet(PacketId.SEND_PLAYER_ARMOR_PARTS)

        packet.writeUInt8(i)

       // print("initial packet to: " + getPlayerName(pid) + " (" + pid + ") about player: " + getPlayerName(i) + "(" + i + ")")

        foreach (itemId in player[i].equippedArmorParts)
        {
            packet.writeInt32(itemId)
            //print("Armor part: " + getItemInstanceFromIndex(itemId))
        }

        packet.send(pid, RELIABLE)
    }
})

addEventHandler("onPlayerDisconnect", function(pid, reason)
{
    player[pid].equippedArmorParts.clear()
})

addEventHandler("onPacket", function(pid, packet)
{
	local packetId = packet.readId()
    switch (packetId)
    {
        case PacketId.EQUIP_ARMOR_PART:
        {
           // print("equip packet from " + getPlayerName(pid) + "(" + pid + ")")

            local itemId = packet.readInt32()
            player[pid].equippedArmorParts.push(itemId)

            //print("about item: " + itemId)

            local packet = Packet(PacketId.EQUIP_ARMOR_PART)

            packet.writeUInt8(pid)
            packet.writeInt32(itemId)
        
            for (local i = 0, end = getMaxSlots(); i < end; ++i)
            {
                if (i != pid && isPlayerConnected(i))
                    packet.send(i, RELIABLE_ORDERED)
            }
            break
        }

        case PacketId.UNEQUIP_ARMOR_PART:
        {
           // print("unequip packet from " + getPlayerName(pid) + "(" + pid + ")")

            local itemId = packet.readInt32()

            //print("about item: " + itemId)

            local result = player[pid].equippedArmorParts.find(itemId)
            //print("unequip result: " + result + " search for: " + itemId)
            player[pid].equippedArmorParts.remove(result)

            local packet = Packet(PacketId.UNEQUIP_ARMOR_PART)
            packet.writeUInt8(pid)
            packet.writeInt32(itemId)
        
            for (local i = 0, end = getMaxSlots(); i < end; ++i)
            {
                if (i != pid && isPlayerConnected(i))
                    packet.send(i, RELIABLE_ORDERED)
            }
            break
        }
    }
})
