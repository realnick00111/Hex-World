function FindTileLocation(tile, GroundTile = false)
{
    var tiles = GroundTile ? World.GroundTiles : World.Tiles;

    for (var i = 0; i < World.Size.x; i++)
    {
        for (var j = 0; j < World.Size.y; j++)
        {
            var t = tiles[i][j];
            if (t != noone && t.type == tile)
            {
                // Convert hex grid coordinates (i,j) into world position
                var tileWidth  = Drawing.TileSize.x;
                var tileHeight = Drawing.TileSize.y * 0.75; // 3/4 height overlap for hexes

                // Apply row offset for odd-r hex layout
                var offsetX = (j mod 2) * (tileWidth * 0.5);
                var worldX = i * tileWidth + offsetX;
                var worldY = j * tileHeight;

                return vec2(worldX, worldY);
            }
        }
    }

    return -1;
}
