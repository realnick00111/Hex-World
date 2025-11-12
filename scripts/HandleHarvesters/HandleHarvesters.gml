function HandleHarvester(tile, location)
{
    if ((tile.TargetedTile != undefined) && (World.GroundTiles[tile.TargetedTile.x][tile.TargetedTile.y].health == -1))
    {
        World.Tiles[location[0]][location[1]].TargetedTile = undefined;
    }

    if (tile.TargetedTile == undefined)
	{
	    var AcceptedTiles = [
	        "SmallTrees", "LargeTrees",
	        "LargeStonePile", "SmallStonePile",
	        "SnowOneTree", "SnowSmallTrees", "SnowLargeTrees"
	    ];

	    var maxRange = 3; 
	    var ValidTiles = [];

	    for (var r = 1; r <= maxRange; r++)
	    {
	        var pos = vec2(location[0], location[1]);
	        for (var step = 0; step < r; step++)
	        {
	            var offset = DirectionToPositionDirection(4, pos.x);
	            pos.x += offset.x;
	            pos.y += offset.y;
	        }

	        var dir = 0;
	        for (var side = 0; side < 6; side++)
	        {
	            for (var step = 0; step < r; step++)
	            {
	                if (IsInWorldNotVector(pos.x, pos.y) && (World.GroundTiles[pos.x][pos.y] != noone))
	                {
	                    var type = World.GroundTiles[pos.x][pos.y].type;
	                    if (FindValue(AcceptedTiles, type) != -1)
	                    {
	                        array_push(ValidTiles, vec2(pos.x, pos.y));
	                    }
	                }

	                var offset = DirectionToPositionDirection(dir, pos.x);
	                pos.x += offset.x;
	                pos.y += offset.y;
	            }
	            dir = (dir + 1) % 6;
	        }
	    }

	    if (array_length(ValidTiles) > 0)
	    {
	        var index = irandom(array_length(ValidTiles) - 1);
	        World.Tiles[location[0]][location[1]].TargetedTile = ValidTiles[index];
	        return;
	    }
	}

    else
    {
        var Position1 = ArrayPositionToDrawnLocation(location[0], location[1]);
        var Position2 = ArrayPositionToDrawnLocation(World.Tiles[location[0]][location[1]].TargetedTile.x, World.Tiles[location[0]][location[1]].TargetedTile.y);
        var TargetedTile = World.Tiles[location[0]][location[1]].TargetedTile;

        World.GroundTiles[TargetedTile.x][TargetedTile.y].health-= 1000;

        if (World.GroundTiles[TargetedTile.x][TargetedTile.y].health <= 0)
        {
            BreakTile(TargetedTile);
            World.Tiles[location[0]][location[1]].TargetedTile = undefined;
        }

        if ((Position1 == undefined) || (Position2 == undefined))
        {
            return;
        }

        draw_set_color(c_red);
        draw_line_width(Position1.x, Position1.y - 200, Position2.x, Position2.y, 16);
    }

    return;
}
