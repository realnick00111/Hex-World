function HandleQuarry(tile, location, ExtraTiles)
{
	
	if (tile.TargetedTile != undefined) and !((World.GroundTiles[tile.TargetedTile.x][tile.TargetedTile.y].type == "FlatStone") or (World.GroundTiles[tile.TargetedTile.x][tile.TargetedTile.y].type == "SmallStonePile"))
	{
		World.Tiles[location[0]][location[1]].TargetedTile = undefined
	}
				
	if (tile.TargetedTile = undefined)
	{
		var TargetedTile = vec2(irandom_range(-2, 2) + location[0], irandom_range(-2, 2) + location[1])
		
		if (IsInWorld(TargetedTile) and (World.GroundTiles[TargetedTile.x][TargetedTile.y] != noone)) and (World.Tiles[TargetedTile.x][TargetedTile.y] == noone)
		{
			var AcceptedTiles = ["SmallStonePile", "FlatStone"]
			for (var i = 0 ; i < array_length(AcceptedTiles) ; i++)
			{
				var GroundTile = World.GroundTiles[TargetedTile.x][TargetedTile.y].type
				if (AcceptedTiles[i] == GroundTile)
				{
					World.Tiles[location[0]][location[1]].TargetedTile = TargetedTile
					return
				}
			}
		} 
	} else
	{
		//var Position1 = ArrayPositionToDrawnLocation(location[0], location[1], ExtraTiles)
		//var Position2 = ArrayPositionToDrawnLocation(World.Tiles[location[0]][location[1]].TargetedTile.x, World.Tiles[location[0]][location[1]].TargetedTile.y, ExtraTiles)
		var TargetedTile = World.Tiles[location[0]][location[1]].TargetedTile
		if (irandom(100) == 0)
		{
			if (World.GroundTiles[TargetedTile.x][TargetedTile.y].type == "SmallStonePile")
			{
				World.GroundTiles[TargetedTile.x][TargetedTile.y] = CreateGroundTile("LargeStonePile")
			}
			if (World.GroundTiles[TargetedTile.x][TargetedTile.y].type == "FlatStone")
			{
				World.GroundTiles[TargetedTile.x][TargetedTile.y] = CreateGroundTile("SmallStonePile")
			}
			//World.Tiles[location[0]][location[1]].TargetedTile = undefined
		}	
		//
		//if (Position1 = undefined and Position2 = undefined) // if out of draw distance
		//{
		//	return
		//}
				
		//draw_set_color(c_green)
		//draw_line_width(Position1.x, Position1.y - 200, Position2.x, Position2.y, 16)
	}
	return
}