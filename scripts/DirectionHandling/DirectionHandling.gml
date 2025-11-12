function DirectionToPositionDirection (Direction, XPosition)
{
	if (XPosition % 2 = 0)
	{
		switch Direction
		{
			case 0 : { return vec2(1, -1) ; break }
			case 1 : { return vec2(0, -1) ; break }
			case 2 : { return vec2(-1, -1) ; break }
			case 3 : { return vec2(-1, 0) ; break }
			case 4 : { return vec2(0, 1) ; break }
			case 5 : { return vec2(1, 0) ; break }
		}
	}
	else
	{
		switch Direction
		{
			case 0 : { return vec2(1, 0) ; break }
			case 1 : { return vec2(0, -1) ; break }
			case 2 : { return vec2(-1, 0) ; break }
			case 3 : { return vec2(-1, 1) ; break }
			case 4 : { return vec2(0, 1) ; break }
			case 5 : { return vec2(1, 1) ; break }
		}
	}
}

function PositionToDirection (Position, XPosition)
{
	var FirstPositions = [vec2(1, -1), vec2(0, -1), vec2(-1, -1), vec2(-1, 0), vec2(0, 1), vec2(1, 0)]
	var SecondPositions = [vec2(1, 0), vec2(0, -1), vec2(-1, 0), vec2(-1, 1), vec2(0, 1), vec2(1, 1)]
	for (var i = 0 ; i < 6 ; i++)
	{
		if (XPosition % 2 = 0)
		{
			var TempPosition = FirstPositions[i]
			if (vec2Equal(Position, TempPosition)) {return i}
		}
		else
		{
			var TempPosition = SecondPositions[i]
			if (vec2Equal(Position, TempPosition)) {return i}
		}
	}
	
	return 0
}

function DirectionToAbbreviation (Direction)
{
	switch Direction
	{
		case 0 : { return "tr"; break }
		case 1 : { return "t" ; break }
		case 2 : { return "tl" ; break }
		case 3 : { return "bl" ; break }
		case 4 : { return "b" ; break }
		case 5 : { return "br" ; break }
	}
}

function SortAbbreviations (array)
{
	var Abbreviations = ["t", "tr", "tl", "bl", "b", "br"]
	var arrays = [[], [], [], [], [], []]
	for (var i = 0 ; i < 6 ; i++)
	{
		while (FindValue(array, Abbreviations[i]) != -1)
		{
			var Location = FindValue(array, Abbreviations[i])
			array_push(arrays[i], array[Location])
			array_delete(array[i], Location, 1)
		}
	}
	var FinalArray = []
	for (var i = 0 ; i < 6 ; i++)
	{
		for (var j = 0 ; j < array_length(arrays[i]) ; j++)
		{
			array_push(FinalArray, arrays[i][j])
		}
	}
	return FinalArray
}

function HexDistance(a, b)
{
    var x1 = a.x;
    var y1 = a.y - floor(a.x/2);
    var x2 = b.x;
    var y2 = b.y - floor(b.x/2);

    var dx = x1 - x2;
    var dy = y1 - y2;
    return max(abs(dx), abs(dy), abs(dx + dy));
}
