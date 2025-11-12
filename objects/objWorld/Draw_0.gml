
draw_set_color(c_white)

DrawGroundTiles(ExtraTiles)

DrawTiles(ExtraTiles)

HandleActiveTiles(ExtraTiles)

// <0) (0>
//  (___)
if (TimeTellNextTick <= 0)
{
    for (var i = 0; i < 1; i++)
    {
        // Create a random vector position inside the world bounds
        var randomPos = vec2(
            irandom_range(0, World.Size.x - 1),
            irandom_range(0, World.Size.y - 1)
        );

        // Shortcut references
        var groundTile = World.GroundTiles[randomPos.x][randomPos.y];
        var tile       = World.Tiles[randomPos.x][randomPos.y];

        // Only proceed if there’s a ground tile and no placed tile
        if (groundTile != noone && tile == noone)
        {
            if (groundTile.type == "SmallTrees")
                ReplaceTileAtPosition(randomPos, CreateGroundTile("LargeTrees"));
            else if (groundTile.type == "Grass")
                ReplaceTileAtPosition(randomPos, CreateGroundTile("SmallTrees"));
        }
    }

    TimeTellNextTick = TimeBetweenTicks;
}

TimeTellNextTick--;