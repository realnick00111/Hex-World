function CanPlaceBuilding (Building, x, y)
{
	
	if (!IsInWorld(vec2(x, y))) {return false} 
	var building = variable_struct_get(Buildings, Building)
	var CanBePlacedOnTile = FindValue(building.CanBePlacedOn, World.GroundTiles[x][y].type) != -1
	var IsBuildingOnTile = World.Tiles[x][y] != noone
	if (!CanBePlacedOnTile or IsBuildingOnTile) {return false}
	for (var i = 0 ; i < array_length(building.Requirements) ; i++)
	{
		var Requirement = building.Requirements[i]
		var Resource = variable_struct_get(Resources, Requirement.Type)
		if (Resource.Count < Requirement.Count) {return false}
	}
	
	if (building.NeedsToBeNearVillage)
	{
		if (!IsDistanceFromVillage(building.MinimumDistanceFromVillage, building.MinimumDistanceFromVillage, x, y))
		{
			return false
		}
	}
	
	switch Building
	{
		case "VillageCenter" :
		{
			if (IsTooCloseToAVillage(vec2(x, y))) {World.GroundTiles[x][y].DrawColor = c_red; return false}
		break }
		case "ControlTower" :
		{
			if (World.IsControlTower) {return false}
		}
	}
	return true
	
}

function PlaceBuilding (Building, x, y)
{

	if (!CanPlaceBuilding(Building, x, y)) {return}
	var building = variable_struct_get(Buildings, Building)
	for (var i = 0 ; i < array_length(building.Requirements) ; i++)
	{
		var Requirement = building.Requirements[i]
		var Resource = variable_struct_get(Resources, Requirement.Type)
		if (Resource.Count >= Requirement.Count) 
		{
			Resource.Count -= Requirement.Count
			variable_struct_set(Resources, Requirement.Type, Resource)
		}
	}
	
	if (building.Active) {array_push(World.ActiveTiles, [x, y])}
	
	var tile = variable_struct_get(Tiles, World.GroundTiles[x][y].type)
	
	if (variable_struct_exists(tile, "SpriteWhenBuildingOn")) 
	{
		World.GroundTiles[x][y].sprite = tile.SpriteWhenBuildingOn
	}

	switch Building
	{
		case "VillageCenter" :
		{
			CreateVillage(x, y)
		break }
		case "StoneFill" :
		{
			World.GroundTiles[x][y] = CreateGroundTile(Building, false, false, true)
			World.HeightMap[x][y] = building.Height
		break }
		case "ControlTower" :
		{
			
			if (!World.IsControlTower)
			{
				World.GroundTiles[x][y] = CreateGroundTile(Building, false, false, true)
				World.HeightMap[x][y] = building.Height
				World.Tiles[x][y] = CreateTile(Building)
				World.IsControlTower = true
			}
		break }
		
		default : 
		{
			if (variable_struct_exists(building, "IsGroundTile")) and (building.IsGroundTile)
			{
				World.GroundTiles[x][y] = CreateGroundTile(Building, false, false, true)
				if (variable_struct_exists(building, "Height"))
				{
					World.HeightMap[x][y] = building.Height
				}
			}
			World.Tiles[x][y] = CreateTile(Building)
		}
	}
	
}

function HandleActiveTiles (ExtraTiles)
{
	for (var i = 0 ; i < array_length(World.ActiveTiles) ; i++)
	{
		var location = World.ActiveTiles[i]
		var tile = World.Tiles[location[0]][location[1]]
		if (tile = noone)
		{
			array_delete(World.ActiveTiles, i, 1)
			continue
		}
		script_execute(asset_get_index("Handle" + tile.type), tile, location, ExtraTiles)
	}
}