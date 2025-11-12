function HandleFoundery(tile, location, ExtraTiles)
{
	
	if (Resources.Silver.Count != 0) or (Resources.Copper.Count != 0) or (Resources.Gold.Count != 0)
	{
		World.Tiles[location[0]][location[1]].timer++
		var Building = variable_struct_get(Buildings, "Foundery")
		if (World.Tiles[location[0]][location[1]].timer == Building.TimePerItem)
		{
			World.Tiles[location[0]][location[1]].timer = 0
			if (Resources.Silver.Count != 0)
			{
				Resources.Silver.Count--
				Resources.SilverBar.Count++
				return
			}
			if (Resources.Copper.Count != 0)
			{
				Resources.Copper.Count--
				Resources.CopperBar.Count++
				return
			}
			if (Resources.Gold.Count != 0)
			{
				Resources.Gold.Count--
				Resources.GoldBar.Count++
				return
			}
			
		}
	}
	else
	{
		World.Tiles[location[0]][location[1]].timer = 0
	}
	return
}