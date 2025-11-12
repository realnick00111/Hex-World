function InitTiles()
{
	Tiles.Grass = {
		Sprites : [spr_grass_1, spr_grass_2],
		StackSprite: spr_grass_stack,
		SpriteWhenBuildingOn : spr_grass_1,
		WhenGrown : "SmallTrees",
		health : -1
	}
	
	Tiles.SmallTrees = {
		Sprites : [spr_grass_3],
		StackSprite: spr_grass_stack,
		WhenMined : "Grass",
		WhenGrown : "LargeTrees",
		Drops : [{Type : "Wood", Count : [30, 50]}],
		health : 300
	}
	
	Tiles.LargeTrees = {
		Sprites : [spr_grass_4],
		StackSprite: spr_grass_stack,
		WhenMined : "Grass",
		Drops : [{Type : "Wood", Count : [40, 80]}],
		health : 900
	}
	
	Tiles.SmallStonePile = {
		Sprites : [spr_rock_2],
		StackSprite: spr_rock_stack,
		WhenMined : "FlatStone",
		Drops : [{Type : "Stone", Count : [25, 50]}],
		health : 600
	}
	
	Tiles.LargeStonePile = {
		Sprites : [spr_rock_3],
		StackSprite: spr_rock_stack,
		WhenMined : "FlatStone",
		Drops : [{Type : "Stone", Count : [45, 80]}, {Type : "Silver", Count : [0, 1]}],
		health : 1200
	}
	
	Tiles.FlatStone  = {
		Sprites : [spr_rock_1],
		StackSprite: spr_rock_stack,
		health : -1
	}
	
	Tiles.FlowingWater = {
		Sprites : [spr_water_2],
		StackSprite: spr_water_stack,
		health : -1
	}
	
	Tiles.Water = {
		Sprites : [spr_water_1],
		StackSprite: spr_water_stack,
		health : -1
	}
	
	Tiles.WavyWater = {
		Sprites : [spr_water_2, spr_water_3],
		StackSprite: spr_water_stack,
		health : -1
	}
	
	
	Tiles.StoneFill = {
		Sprites : [spr_rock_stack],
		StackSprite: spr_rock_stack,
		health : -1
	}
	
	Tiles.Snow= {
		Sprites : [spr_snow_1],
		StackSprite: spr_snow_stack,
		
		WhenGrown : "SnowOneTree",
		health : -1
	}
	
	Tiles.SnowOneTree= {
		CanBeBroken : true,
		Sprites : [spr_snow_2],
		StackSprite: spr_snow_stack,
		health : 200,
		WhenGrown : "SnowSmallTrees",
		WhenMined : "Snow",
		Drops : [{Type : "Wood", Count : [15, 30]}],
	}
	
	Tiles.SnowSmallTrees= {
		CanBeBroken : true,
		Sprites : [spr_snow_3],
		StackSprite: spr_snow_stack,
		health : 400,
		WhenGrown : "SnowLargeTrees",
		WhenMined : "Snow",
		Drops : [{Type : "Wood", Count : [30, 50]}],
	}
	
	Tiles.SnowLargeTrees = {
		CanBeBroken : true,
		Sprites : [spr_snow_4],
		StackSprite: spr_snow_stack,
		health : 1500,
		WhenMined : "Snow",
		Drops : [{Type : "Wood", Count : [50, 100]}],
	}
}

function InitBuildings()
{
	
	Buildings.Sawmill = {
		Sprite : sprSawmill,
		Requirements : [{Type : "Stone", Count : 500}, {Type : "Wood", Count : 500}, {Type : "SilverBar", Count : 5}],
		CanBePlacedOn : ["Grass", "FlatStone", "StoneFill", "Snow"],
		Active : true,
		NeedsToBeNearVillage : true,
		MinimumDistanceFromVillage : 3,
		TimePerItem : 20
	}
	
	Buildings.Foundery = {
		Sprite : sprFoundaryReal,
		Requirements : [{Type : "Stone", Count : 500}, {Type : "Wood", Count : 1200}, {Type : "SilverBar", Count : 0}],
		CanBePlacedOn : ["Grass", "FlatStone", "StoneFill", "Snow"],
		Active : true,
		NeedsToBeNearVillage : true,
		MinimumDistanceFromVillage : 3,
		TimePerItem : 300
	}
	
	Buildings.VillageCenter = {
		Sprite : sprArrowTower,
		Requirements : [{Type : "Brick", Count : 20}], //{Type : Stone, Count }
		CanBePlacedOn : ["Grass", "FlatStone", "StoneFill", "Snow"],
		Active : false,
		NeedsToBeNearVillage : false
	}
	
	
	Buildings.CopperHarvester = {
		Sprite : sprHarvesterTowerOmega,
		Requirements : [{Type : "Stone", Count : 500}, {Type : "ProcessedWood", Count : 1200}, {Type : "CopperBar", Count : 2}], //{Type : Stone, Count }
		CanBePlacedOn : ["Grass", "FlatStone", "StoneFill", "Snow"],
		Active : true,
		NeedsToBeNearVillage : true,
		MinimumDistanceFromVillage : 5
	}
	
	
	Buildings.Harvester = {
		Sprite : sprHarvesterTower,
		Requirements : [{Type : "Stone", Count : 50}, {Type : "Wood", Count : 50}], //{Type : Stone, Count }
		CanBePlacedOn : ["Grass", "FlatStone", "StoneFill", "Snow"],
		Active : true,
		NeedsToBeNearVillage : true,
		MinimumDistanceFromVillage : 4
	}
	
	Buildings.Fertilizer = {
		Sprite : sprFertilizerTower,
		Requirements : [{Type : "Stone", Count : 300}, {Type : "Wood", Count : 300}], //{Type : Stone, Count }
		CanBePlacedOn : ["Grass", "Snow"],
		Active : true,
		NeedsToBeNearVillage : true,
		MinimumDistanceFromVillage : 4
	}
	
	Buildings.Mine = {
		IsGroundTile : true,
		GroundTile : "FlatStone",
		Sprite : spr_rock_5,
		Requirements : [{Type : "SilverBar", Count : 3}, {Type : "Wood", Count : 1000}], //{Type : Stone, Count }
		CanBePlacedOn : ["FlatStone"],
		Active : true,
		NeedsToBeNearVillage : true,
		MinimumDistanceFromVillage : 3
	}
	
	Buildings.Quarry = {
		IsGroundTile : true,
		GroundTile : "FlatStone",
		Sprite : sprQuarry,
		Requirements : [{Type : "SilverBar", Count : 20}, {Type : "CopperBar", Count : 5}, {Type : "ProcessedWood", Count : 5000}], //{Type : Stone, Count }
		CanBePlacedOn : ["FlatStone"],
		Active : true,
		NeedsToBeNearVillage : true,
		MinimumDistanceFromVillage : 3
	}
	
	Buildings.StoneFill = {
		IsGroundTile : true,
		Height : .3,
		GroundTile : "Water",
		GroundTileHeight : .15,
		Sprite : spr_rock_stack,
		Requirements : [{Type : "SilverBar", Count : 1}, {Type : "ProcessedWood", Count : 250}, {Type : "Stone", Count : 500}], //{Type : Stone, Count }
		CanBePlacedOn : ["Water"],
		Active : false,
		NeedsToBeNearVillage : false,
		MinimumDistanceFromVillage : 3
	}
	
	Buildings.ControlTower = {
		IsGroundTile : true,
		Height : .3,
		GroundTile : "Water",
		GroundTileHeight : .15,
		Sprite : sprControlTower,
		Requirements : [{Type : "SilverBar", Count : 5}, {Type : "ProcessedWood", Count : 2000}, {Type : "Stone", Count : 1000}], //{Type : Stone, Count }
		CanBePlacedOn : ["StoneFill"],
		Active : true,
		NeedsToBeNearVillage : false,
		MinimumDistanceFromVillage : 3
	}
}

function CreateVillage (x, y)
{
	if (IsTooCloseToAVillage(vec2(x, y))) {return false}
	array_push(World.Villages, 
	{
		Position : vec2(x, y)
	})
	World.Tiles[x][y] = CreateTile("VillageCenter")
}

function CreateRiver (x, y)
{
	var WormLocation = vec2(10, 10)
	var River = []
	for (var i = 0 ; i < 19 ; i++)
	{
		var Direction = GetWormDirection(WormLocation, World.HeightMap[WormLocation.x][WormLocation.y])
		if (Direction = "none") {break}
		var RealDirection = DirectionToPositionDirection(Direction, WormLocation.x)
		var NewLocation = vec2Add(WormLocation, RealDirection)
		if (IsInWorld(NewLocation))
		{
			if (FindValue(River, NewLocation) = -1)
			{
				River[array_length(River)] = WormLocation
				WormLocation = NewLocation
			}
		} else
		{
			break
		}
	}
	
	for (var i = 0 ; i < array_length(River) ; i++)
	{
		World.GroundTiles[River[i].x][River[i].y] = CreateRiverTile()
	}
}