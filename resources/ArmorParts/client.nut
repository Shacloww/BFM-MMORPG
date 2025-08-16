local WEAR_TORSO = 1
local WEAR_HEAD = 2
local ITEM_KAT_ARMOR = 16

addEventHandler("onEquip", function(item)
{



    if (item.mainflag != ITEM_KAT_ARMOR)
        return

    if (item.wear & WEAR_TORSO)
        return

    if (item.wear & WEAR_HEAD)
        return

    Console.debug("Equipped " + item.instance)

    local packet = Packet(PacketId.EQUIP_ARMOR_PART)

    packet.writeInt32(Daedalus.index(item.instance))

    packet.send(RELIABLE_ORDERED)
})

addEventHandler("onUnequip", function(item)
{
    if (item.mainflag != ITEM_KAT_ARMOR)
        return

    if (item.wear & WEAR_TORSO)
        return
    
    if (item.wear & WEAR_HEAD)
        return

    Console.debug("Unequipped " + item.instance)

    local packet = Packet(PacketId.UNEQUIP_ARMOR_PART)

    packet.writeInt32(Daedalus.index(item.instance))

    packet.send(RELIABLE_ORDERED)
})

local playerarmor = []

addEventHandler("onInit", function()
{
    for (local i = 0, end = getMaxSlots(); i < end; ++i)
        playerarmor.push({equippedArmorParts = []})
})

addEventHandler("onPacket", function(packet)
{	
	local packetId = packet.readId()
    switch (packetId)
    {
        case PacketId.SEND_PLAYER_ARMOR_PARTS:
        {
            print("PacketId.SEND_PLAYER_ARMOR_PARTS")

            local pid = packet.readUInt8()

            Console.debug("About player: " + getPlayerName(pid) + "(" + pid + ")")

            try while(true)
            {
                local itemId = packet.readInt32()
				local iteminstance = getItemInstanceFromIndex(itemId);
                playerarmor[pid].equippedArmorParts.push(itemId)

				Console.debug("hasItem initial: " + iteminstance + " " + hasItem(pid, iteminstance))
            } 
            catch(_) {}

            break
        }

        case PacketId.EQUIP_ARMOR_PART:
        {
            local pid = packet.readUInt8()
            local itemId = packet.readInt32()
			local iteminstance = getItemInstanceFromIndex(itemId);
			//Console.debug("Other player: " + getPlayerName(pid) + " equipped: " + iteminstance)

            playerarmor[pid].equippedArmorParts.push(itemId)

            if (isPlayerCreated(pid))
            {
				if(iteminstance == null)
					return;

                if (hasItem(pid, iteminstance) == 0)
                    giveItem(pid, iteminstance, 1)

                equipItem(pid, iteminstance)
				
				 Console.debug("hasItem equip: " + iteminstance + " " + hasItem(pid, iteminstance))
            }

            break
        }

        case PacketId.UNEQUIP_ARMOR_PART:
        {
            local pid = packet.readUInt8()
            local itemId = packet.readInt32()
			local iteminstance = getItemInstanceFromIndex(itemId);

            playerarmor[pid].equippedArmorParts.remove(playerarmor[pid].equippedArmorParts.find(itemId))

            if (isPlayerCreated(pid))
                unequipItem(pid, iteminstance)

			Console.debug("Other player: " + getPlayerName(pid) + " unequipped: " + iteminstance)
            break
        }
    }
})

addEventHandler("onPlayerSpawn", function(pid)
{
	if(pid in playerarmor){
		foreach (itemId in playerarmor[pid].equippedArmorParts)
		{
			local iteminstance = getItemInstanceFromIndex(itemId);

			if(iteminstance == null)
				continue;	
		
			if (hasItem(pid, iteminstance) == 0)
				giveItem(pid, iteminstance, 1)

			equipItem(pid, iteminstance)
		}
	}
});
