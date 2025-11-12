function vec2(x = 0, y = 0)
{
	return {
		x : x,
		y : y
	}
}

function vec2Add(pos1, pos2)
{
	return vec2(pos1.x + pos2.x, pos1.y + pos2.y)
}

function vec2Subtract(pos1, pos2)
{
	
	return vec2(pos1.x - pos2.x, pos1.y - pos2.y)
	
}

function vec2Equal (pos1, pos2)
{
	return pos1.x == pos2.x and pos1.y == pos2.y
}

function vec2Unsigned (pos1)
{
	pos1.x = abs(pos1.x)
	pos1.y = abs(pos1.y)
	return pos1
}

function vec2Invert(pos)
{
	return vec2(-pos.x, -pos.y)
}