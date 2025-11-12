function HandleCopperHarvester(tile, location)
{
	if (tile.TargetedTile != undefined) and (World.GroundTiles[tile.TargetedTile.x][tile.TargetedTile.y].health = -1)
	{
		World.Tiles[location[0]][location[1]].TargetedTile = undefined
	}
				
	if (tile.TargetedTile = undefined)
	{
		var AcceptedTiles = ["SmallTrees", "LargeTrees", "LargeStonePile", "SmallStonePile"]
		var Dist = 3
		var TargetedTile = [irandom_range(-Dist, Dist) + location[0], irandom_range(-Dist, Dist) + location[1]]
		if (IsInWorldNotVector(TargetedTile[0], TargetedTile[1]) and (World.GroundTiles[TargetedTile[0]][TargetedTile[1]] != noone))
		{
			var type = World.GroundTiles[TargetedTile[0]][TargetedTile[1]].type
			if (FindValue(AcceptedTiles, type) != -1)
			{
				World.Tiles[location[0]][location[1]].TargetedTile = vec2(TargetedTile[0], TargetedTile[1])
				return
			}
		}
	} else	
	{
		var Position1 = ArrayPositionToDrawnLocation(location[0], location[1])
		var Position2 = ArrayPositionToDrawnLocation(World.Tiles[location[0]][location[1]].TargetedTile.x, World.Tiles[location[0]][location[1]].TargetedTile.y)
		var TargetedTile = World.Tiles[location[0]][location[1]].TargetedTile
				
		World.GroundTiles[TargetedTile.x][TargetedTile.y].health -= 3
				
		if (World.GroundTiles[TargetedTile.x][TargetedTile.y].health <= 0)
		{
			BreakTile(TargetedTile)
			World.Tiles[location[0]][location[1]].TargetedTile = undefined
		}
				
		if (Position1 = undefined and Position2 = undefined) // if out of draw distance
		{
			return
		}
				
		draw_set_color(c_red)
		draw_line_width(Position1.x, Position1.y - 200, Position2.x, Position2.y, 16)
	}
	return
}