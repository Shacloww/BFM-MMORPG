const rad2Deg = 57.2958
const deg2Rad = 0.0174533

function validArgument(obj, ...)
{
	local test = false
	local objType = type(obj)

	foreach (arg in vargv)
	{
		switch (type(arg))
		{
			case "class":
				test = (obj instanceof arg)
				break
				
			default:
				test = (objType == arg)
				break
		}
		
		if (test)
			return true
	}
	
	return false
}

function min(a, b)
{
	if (a < b)
		return a
		
	return b
}

function max(a, b)
{
	if (a > b)
		return a
		
	return b
}

function round(number, dec_pos = 0)
{
  local to_int = pow(10, dec_pos)
  return floor(number * to_int + 0.5) / to_int
}

function sign(number)
{
	if (number < 0)
		return -1
		
	return 1
}

function clamp(value, min, max)
{
	if (value < min)
		return min
	
	if (value > max)
		return max
		
	return value
}

base64 <- {
    // The standard base64 encoding characters
    "charset": "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/=",

    // 'encode()' takes a string or blob as input and returns the input 
    // encoded as a base64 string
    "encode": function(input) {
        local output = "";
        // Copy the input as it may be changed by the code below
        local data = input.tostring();
        // Add one or two padding bytes
        while (data.len() % 3 != 0) data += "\x00";
        // Perform the encode
        for (local i = 0 ; i < data.len() ; i += 3) {
            // Combine three input bytes into a single value
            local bitfield = (data[i] << 16) | (data[i + 1] << 8) | data[i + 2];
            local padFlag = false;
            for (local j = 0 ; j < 4 ; j++) {
                // Select a group of bits
                local shift = 6 * (3 - j);
                local group = (bitfield & (0x3F << shift)) >> shift;
                // Display the base64 padding indicators as required
                if (group == 0 && padFlag) {
                    output += "==".slice(0, 4 - j);
                    break;
                }
                // Display the current character
                output += charset[group].tochar();
                padFlag = false;
                // Check for what may be the last bits of the source
                if (j == 1 && (group & 0x0F) == 0) padFlag = true;
                if (j == 2 && (group & 0x03) == 0) padFlag = true;
            }
        }
        return output;
    },

    // 'decode()' takes a base64 string and returns the decoded string. If the source
    // was a blob, you will need to use the blob method .writestring() to add this
    // function's output to a new blob
    "decode": function(input) {
        local output = "";
        // Determine if we need to handle any bit padding from the encode
        local padBytes = 0;
        if (input[input.len() - 1] == 61) padBytes = 1;
        if (input[input.len() - 2] == 61) padBytes = 2;
        for (local i = 0 ; i < input.len() ; i += 4) {
            local bitfield = (charset.find(input[i].tochar())) << 18
            bitfield = bitfield | ((charset.find(input[i + 1].tochar())) << 12)
            bitfield = bitfield | ((charset.find(input[i + 2].tochar())) << 6)
            bitfield = bitfield |  (charset.find(input[i + 3].tochar()));
            for (local j = 0 ; j < 3 ; j++) {
                if ((i == input.len() - 4) && (2 - j == padBytes - 1)) break;
                local shift = 8 * (2 - j);
                local byte = (bitfield & (255 << shift)) >> shift;
                output += byte.tochar();
            }
        }
        return output;
    }
}
