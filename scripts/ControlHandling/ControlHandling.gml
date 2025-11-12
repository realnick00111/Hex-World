function ControlCheck(input)
{
	if (input != noone)
	{
		if (is_array(input))
		{
			var IsInput = false
			for (var i = 0; i < array_length(input); i++)
			{
				if (keyboard_check(input[i]))
				{
					IsInput = true
				}
			}
			return IsInput
		}
		return keyboard_check(input)
	}
	return false
}

function ControlPressed(input)
{
	if (input != noone)
	{
		if (is_array(input))
		{
			var IsInput = false
			for (var i = 0; i < array_length(input); i++)
			{
				if (keyboard_check_pressed(input[i]))
				{
					IsInput = true
				}
			}
			return IsInput
		}
		return keyboard_check_pressed(input)
	}
	return false
}

