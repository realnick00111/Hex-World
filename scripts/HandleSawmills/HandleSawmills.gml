function HandleSawmill(tile, location, ExtraTiles)
{
	if (Resources.Wood.Count != 0)
	{
		World.Tiles[location[0]][location[1]].timer++
		var Building = variable_struct_get(Buildings, "Sawmill")
		if (World.Tiles[location[0]][location[1]].timer == Building.TimePerItem)
		{
			Resources.Wood.Count--
			Resources.ProcessedWood.Count++
			World.Tiles[location[0]][location[1]].timer = 0
		}
	}
	else
	{
		World.Tiles[location[0]][location[1]].timer = 0
	}
	return
}