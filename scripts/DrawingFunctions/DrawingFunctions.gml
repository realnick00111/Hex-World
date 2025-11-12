function DrawGroundTiles() {
    var cameraWidth  = camera_get_view_width(view_camera[0]);
    var cameraHeight = camera_get_view_height(view_camera[0]);
    var cameraSize   = vec2(cameraWidth, cameraHeight);

    var tileWidth  = Drawing.TileSize.x;
    var tileHeight = Drawing.TileSize.y;

    var cameraTilePos = vec2(
        floor(Drawing.ScreenPosition.x / tileWidth) - 1,
        floor(Drawing.ScreenPosition.y / tileHeight) - 1
    );

    var drawOffset = vec2(
        cameraTilePos.x - ExtraTiles.x,
        cameraTilePos.y - ExtraTiles.y
    );

    var drawSize = vec2(
        floor(cameraSize.x / tileWidth)  + ExtraTiles.x * 2,
        floor((cameraSize.y + Drawing.HeightAmplifier) / tileHeight) + ExtraTiles.y * 2
    );

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_font(fnDefault);

    for (var j = 0; j < drawSize.y; j++) {
	    for (var parity = 0; parity < 2; parity++) {
	        var startX = (parity + drawOffset.x) % 2;

	        for (var i = startX; i < drawSize.x; i += 2) {
	            var worldX = i + drawOffset.x;
	            var worldY = j + drawOffset.y;

	            if (worldX < 0 || worldY < 0 || worldX >= World.Size.x || worldY >= World.Size.y)
                    continue;

	            var tile = World.GroundTiles[worldX][worldY];
	            if (tile == noone) continue;

	            var height = World.HeightMap[worldX][worldY];

	            // Calculate tile’s screen position relative to camera
	            var screenX = (worldX * tileWidth)  - Drawing.ScreenPosition.x;
	            var screenY = (worldY * tileHeight) - Drawing.ScreenPosition.y - height * Drawing.HeightAmplifier;

	            screenX += tileWidth / 2;
	            screenY += tileHeight / 2 + (Drawing.Offset * (worldX % 2));

	            if (variable_struct_exists(tile, "StackSprite")) {					
	                DrawTileStack(screenX, screenY, tile.StackSprite, tile.DrawColor, tile.Stack);
	            }

	            draw_sprite_ext(tile.sprite, -1, screenX, screenY, 1, 1, 0, tile.DrawColor, 1);
	            DrawDebugOnTiles(screenX, screenY, string(height), string(tile.health), string(tile.type), string(tile.Stack));
	        }
	    }
	}
}

function DrawTileStack(screenX, screenY, sprite, drawColor, stack) {
	for (var i = stack; i > 0; i--) {
		draw_sprite_ext(sprite, -1, screenX, screenY + i * 50, 1, 1, 0, drawColor, 1);
	}
}

function DrawDebugOnTiles(screenX, screenY, height, health, type, stack) {
	if (Drawing.ShowHeight)
        draw_text_transformed(screenX, screenY, height, 5, 5, 0);
	if (Drawing.ShowStack)
        draw_text_transformed(screenX, screenY, stack, 5, 5, 0);
    if (Drawing.ShowHealth)
        draw_text_transformed(screenX, screenY, health, 5, 5, 0);
    if (Drawing.ShowType)
        draw_text_transformed(screenX, screenY, type, 5, 5, 0);
}

function DrawTiles() {
    var tileW = Drawing.TileSize.x;
    var tileH = Drawing.TileSize.y;
    var camW  = camera_get_view_width(view_camera[0]);
    var camH  = camera_get_view_height(view_camera[0]);

    var camTileX = floor(Drawing.ScreenPosition.x / tileW) - 1;
    var camTileY = floor(Drawing.ScreenPosition.y / tileH) - 1;

    var offX = camTileX - ExtraTiles.x;
    var offY = camTileY - ExtraTiles.y;
    var drawW = floor(camW / tileW) + ExtraTiles.x * 2;
    var drawH = floor(camH / tileH) + ExtraTiles.y * 2;

    for (var j = 0; j < drawH; j++) {
        for (var parity = 0; parity < 2; parity++) {
            var startX = (parity + offX) % 2;
            for (var i = startX; i < drawW; i += 2) {

                var worldX = i + offX;
                var worldY = j + offY;
                if (!IsInWorldNotVector(worldX, worldY)) continue;

                var tile = World.Tiles[worldX][worldY];
                if (tile == noone) continue;

                var height = World.HeightMap[worldX][worldY];
                var screenX = (worldX * tileW) - Drawing.ScreenPosition.x + tileW / 2;
                var screenY = (worldY * tileH) - Drawing.ScreenPosition.y 
                              - height * Drawing.HeightAmplifier 
                              + tileH / 2 + (Drawing.Offset * (worldX % 2));

                // Culling: skip tiles outside screen bounds
                if (screenX < -tileW || screenY < -tileH ||
                    screenX > camW + tileW || screenY > camH + tileH)
                    continue;

                if (tile.sprite != noone) {
                    draw_sprite(tile.sprite, -1, screenX, screenY);
                }

                if (Drawing.ShowTileNames) {
                    draw_text_transformed(screenX, screenY, tile.type, 5, 5, 0);
                }
            }
        }
    }
}


function ArrayPositionToDrawnLocation (X, Y)
{
	var CameraDimensions = vec2(camera_get_view_width(view_camera[0]), camera_get_view_height(view_camera[0]))

	var CameraPositionInTiles = vec2(floor(Drawing.ScreenPosition.x/Drawing.TileSize.x) - 1, floor(Drawing.ScreenPosition.y/Drawing.TileSize.y) - 1)
	var DrawingOffset = vec2(CameraPositionInTiles.x - ExtraTiles.x, CameraPositionInTiles.y - ExtraTiles.y)
	var DrawingSize = vec2(floor(CameraDimensions.x/Drawing.TileSize.x) + ExtraTiles.x * 2, floor(CameraDimensions.y/Drawing.TileSize.y) + ExtraTiles.y * 2)
	var DrawingPosition = vec2(Drawing.TileSize.x + (X - DrawingOffset.x) * Drawing.TileSize.x - (ExtraTiles.x * Drawing.TileSize.x), Drawing.TileSize.y + (Y - DrawingOffset.y) * Drawing.TileSize.y - World.HeightMap[X][Y] * Drawing.HeightAmplifier - (ExtraTiles.y * Drawing.TileSize.y))
	return vec2(DrawingPosition.x - Drawing.ScreenPosition.x % Drawing.TileSize.x, DrawingPosition.y + Drawing.Offset * (X % 2) - Drawing.ScreenPosition.y % Drawing.TileSize.y)
}

function DrawOres(Offset, TextSize, ImageScale)
{
	var Items = variable_struct_get_names(Resources)
	var Length = array_length(Items)
	draw_set_valign(fa_center)
	draw_set_halign(fa_middle)
	draw_set_font(fnItemText)

	draw_set_color(c_white)

	for (var i = 0 ; i < Length; i ++)
	{
		for (var j = 0 ; j < array_length( HUDResources ); j++)
		{
			if (HUDResources[j] == Items[i]) {continue}
		}
		
		var Item = variable_instance_get(Resources, Items[i])
		var DrawingPosition = vec2(Offset.x + (i % 4) * 300, Offset.y + floor(i / 4) * 225)
	
		draw_sprite_ext(Item.Sprite, -1, DrawingPosition.x, DrawingPosition.y, ImageScale, ImageScale, 0, c_white, 1)
		DrawItemCount(DrawingPosition.x, DrawingPosition.y, round(Item.Count), TextSize)
	}
}

function DrawItemCount (x, y, Count, TextSize)
{
	if (Count < 1000)
		draw_text_transformed(x, y, string(round(Count)), TextSize, TextSize, 0)
	if (Count >= 1000) and (Count < 10000)
		draw_text_transformed(x, y, string(round(Count/100)/10) + "K", TextSize, TextSize, 0)
	if (Count >= 10000) and (Count < 1000000)
		draw_text_transformed(x, y, string(round(Count/1000)) + "K", TextSize, TextSize, 0)
	if (Count >= 1000000) and (Count < 10000000)
		draw_text_transformed(x, y, string(round(Count/100000)/10) + "M", TextSize, TextSize, 0)
	if (Count >= 10000000)
		draw_text_transformed(x, y, string(round(Count/1000000)) + "M", TextSize, TextSize, 0)
}
