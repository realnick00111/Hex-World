function PositionToArrayPosition(position) {
    var tileW = Drawing.TileSize.x;
    var tileH = Drawing.TileSize.y;
    var camX  = Drawing.ScreenPosition.x;
    var camY  = Drawing.ScreenPosition.y;

    var camTileX = floor(camX / tileW) - 1;
    var camTileY = floor(camY / tileH) - 1;
    var offX = camTileX - ExtraTiles.x;
    var offY = camTileY - ExtraTiles.y;

    var camW = camera_get_view_width(view_camera[0]);
    var camH = camera_get_view_height(view_camera[0]);
    var drawW = floor(camW / tileW) + ExtraTiles.x * 2;
    var drawH = floor(camH / tileH) + ExtraTiles.y * 2;

    var minDist = 100000000;
    var nearest = vec2(-1, -1);

    for (var j = 0; j < drawH; j++) {
        for (var parity = 0; parity < 2; parity++) {
            var startX = (parity + offX) % 2;
            for (var i = startX; i < drawW; i += 2) {
                var worldX = i + offX;
                var worldY = j + offY;
                if (!IsInWorldNotVector(worldX, worldY)) continue;

                var height = World.HeightMap[worldX][worldY];
                var screenX = (worldX * tileW) - camX + tileW / 2;
                var screenY = (worldY * tileH) - camY - height * Drawing.HeightAmplifier + tileH / 2 + (Drawing.Offset * (worldX % 2));

                var dist = point_distance(position.x, position.y, screenX, screenY);
                if (dist < minDist) {
                    minDist = dist;
                    nearest = vec2(worldX, worldY);
                }
            }
        }
    }

    return nearest;
}
