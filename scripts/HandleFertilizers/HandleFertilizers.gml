function HandleFertilizer(tile, location, ExtraTiles)
{
	var ticksToGrow = 25
	
    if (tile.TargetedTile == undefined)
    {
        var maxRange = 2;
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
                    if (IsInWorldNotVector(pos.x, pos.y))
                    {
                        var groundTile = World.GroundTiles[pos.x][pos.y];
                        var tileAbove = World.Tiles[pos.x][pos.y];

                        if (groundTile != noone && tileAbove == noone)
                        {
							var booean = (variable_struct_exists(variable_struct_get(Tiles, groundTile.type), "WhenGrown"))
                            if (booean)
                            {
                                array_push(ValidTiles, vec2(pos.x, pos.y));
                            }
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
        }
		return;
    }
    if (irandom(ticksToGrow) == 0)
    {	
		ReplaceTileAtPosition(tile.TargetedTile, CreateGroundTile(Tiles[$ World.GroundTiles[tile.TargetedTile.x][tile.TargetedTile.y].type].WhenGrown))
        World.Tiles[location[0]][location[1]].TargetedTile = undefined
		
    }
}
