function CreateGroundTile(type, IsTile = false)
{
	if (!IsTile)
	{
		var tile = variable_struct_get(Tiles, type)
		return {sprite : tile.Sprites[irandom(array_length(tile.Sprites)-1)], type : type, DrawColor : c_white, health : tile.health, StackSprite: tile.StackSprite, Stack : 0}
	}
	else
	{
		var building = variable_struct_get(Buildings, type)
		return {sprite : building.Sprite, river : river, type : type, health : -1, DrawColor : c_white}
	}
}

function CreateTile (type)
{
	var building = variable_struct_get(Buildings, type)
	if (variable_struct_exists(building, "IsGroundTile")) and (building.IsGroundTile)
	{
		return {sprite : noone, type : type, TargetedTile : undefined, health : -1, DrawColor : c_white, timer : 0}
	} 
	else
	{
		return {sprite : building.Sprite, type : type, TargetedTile : undefined, health : -1, DrawColor : c_white, timer : 0}
	}
}

function BreakTile (Position)
{
	var Type = World.GroundTiles[Position.x][Position.y].type				
	var Tile = variable_struct_get(Tiles, Type)
	for (var i = 0 ; i < array_length(Tile.Drops) ; i++)
	{
		var Drop = Tile.Drops[i]
		var Resource = variable_struct_get(Resources, Drop.Type)
		if (is_array(Drop.Count))
		{
			Resource.Count += irandom_range(Drop.Count[0], Drop.Count[1])
		} else
		{
			Resource.Count += Drop.Count
		}
		variable_struct_set(Resources, Drop.Type, Resource)
	}
	ReplaceTileAtPosition(Position, CreateGroundTile(Tile.WhenMined))
}

function ReplaceTileAtPosition(Position, newTile) {
	if (World.GroundTiles[Position.x][Position.y] == noone) {
		World.GroundTiles[Position.x][Position.y] = newTile
	} else {
		newTile.Stack = World.GroundTiles[Position.x][Position.y].Stack
		World.GroundTiles[Position.x][Position.y] = newTile
	}
}
