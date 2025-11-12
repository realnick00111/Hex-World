if !(CanInteractWithWorld) {exit}
if (ControlCheck(Controls.RemoveBuildings))
{
	var MousePosition = vec2(mouse_x, mouse_y)
	var MousePositionInArray = PositionToArrayPosition(MousePosition)
	if (World.Tiles[MousePositionInArray.x][MousePositionInArray.y] != noone)
	{
		var BuildingType = World.Tiles[MousePositionInArray.x][MousePositionInArray.y].type
		if (BuildingType != "VillageCenter") 
		{
			var Building = variable_struct_get(Buildings, BuildingType)
			
			for (var i = 0 ; i < array_length(Building.Requirements) ; i++)
			{
				var Requirement = Building.Requirements[i]
				var Resource = variable_struct_get(Resources, Requirement.Type)
				Resource.Count += Requirement.Count * .75
				variable_struct_set(Resources, Requirement.Type, Resource)
			}
			if (variable_struct_exists(Building, "IsGroundTile")) and (Building.IsGroundTile) 
			{
				World.GroundTiles[MousePositionInArray.x][MousePositionInArray.y] = CreateGroundTile(Building.GroundTile)
				if (variable_struct_exists(Building, "GroundTileHeight")) {World.HeightMap[MousePositionInArray.x][MousePositionInArray.y] = Building.GroundTileHeight}
			}
			
			World.Tiles[MousePositionInArray.x][MousePositionInArray.y] = noone
		}
		if (BuildingType == "ControlTower") {World.IsControlTower = false}
	}
}
else
{
	if SelectionMode == "Building"
	{
		var MousePosition = vec2(mouse_x, mouse_y)
		var MousePositionInArray = PositionToArrayPosition(MousePosition)
		if (CanPlaceBuilding(SelectedBuilding, MousePositionInArray.x, MousePositionInArray.y))
		{
			
			PlaceBuilding(SelectedBuilding, MousePositionInArray.x, MousePositionInArray.y)
		}
	}
	if SelectionMode == "Selecting"
	{
		var MousePosition = PositionToArrayPosition(vec2(mouse_x, mouse_y))
		var Direction = vec2(sign(MousePosition.x - SelectionStartLocation.x), sign(MousePosition.y - SelectionStartLocation.y))
		var MousePosition = vec2Add(MousePosition, Direction)
		if (IsInWorld(MousePosition))
		{
			Selecting = false
			var Distance = vec2(abs(SelectionStartLocation.x - MousePosition.x), abs(SelectionStartLocation.y - MousePosition.y))

			for (var i = 0 ; i < Distance.x ; i++)
			{
				for (var j = 0 ; j < Distance.y ; j++)
				{
					if (World.GroundTiles[i * Direction.x + SelectionStartLocation.x][j * Direction.y + SelectionStartLocation.y] != noone)
					{
						var tile = CreateGroundTile(World.GroundTiles[i * Direction.x + SelectionStartLocation.x][j * Direction.y + SelectionStartLocation.y].type)
						tile.DrawColor = Drawing.SelectedColor
						tile.sprite = World.GroundTiles[i * Direction.x + SelectionStartLocation.x][j * Direction.y + SelectionStartLocation.y].sprite
						World.GroundTiles[i * Direction.x + SelectionStartLocation.x][j * Direction.y + SelectionStartLocation.y] = tile
					}
				}
			}
		}
	}
}