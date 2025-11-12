function CreateGround ()
{
	var MaxRand = 10000000
	var offset = vec2(irandom_range(0, MaxRand), irandom_range(0, MaxRand))
		
	for (var i = 0 ; i < World.Size.x ; i++)
	{
		for (var j = 0 ; j < World.Size.y ; j++)
		{
			World.HeightMap[i][j] = ceil(clamp(perlin_noise(i/20 + offset.x, j/20 + offset.y) + .5, 0, 1)*Drawing.HeightAmplifier/49)*49/Drawing.HeightAmplifier
			World.FirmnessMap[i][j] = clamp(perlin_noise(i/40 + offset.x, j/40 + offset.y) + .4, 0, 1)
		}	
	}
	for (var i = 0 ; i < World.Size.x ; i++)
	{
		for (var j = 0 ; j < World.Size.y ; j++)
		{
				
			if (World.HeightMap[i][j] >= .6 || World.HeightMap[i][j] >= random(0.15) + 0.6)
			{
					
				if (irandom(6) >= 1)
				{	
					if (irandom(3) <= 1)
					{
						World.GroundTiles[i][j] = CreateGroundTile("SnowOneTree")
					} else
					{
						if (irandom(3) <= 1) {
							World.GroundTiles[i][j] = CreateGroundTile("SnowLargeTrees")
						} else {
							World.GroundTiles[i][j] = CreateGroundTile("SnowSmallTrees")
						}

					}
				} else
				{
							
					World.GroundTiles[i][j] = CreateGroundTile("Snow")
				}
			} 
			else if (World.HeightMap[i][j] <= random(0.1) + 0.2)
			{
				if (World.HeightMap[i][j] <= random(0.075) + 0.025) {
					World.GroundTiles[i][j] = CreateGroundTile("WavyWater")
				} else {
					World.GroundTiles[i][j] = CreateGroundTile("Water")
				}
					
				World.HeightMap[i][j] = .20
			} else
			{	
				if (World.FirmnessMap[i][j] <= .7 || World.FirmnessMap[i][j] <= random(0.26) + 0.5)
				{
					if (irandom(3) <= 2)
					{	
						if (irandom(3) <= 2)
						{	
							World.GroundTiles[i][j] = CreateGroundTile("LargeTrees")
						} else
						{
							World.GroundTiles[i][j] = CreateGroundTile("SmallTrees")
						}
					} else
					{
						World.GroundTiles[i][j] = CreateGroundTile("Grass")
					}
				} else
				{
					if (irandom(2) = 0)
					{
						World.GroundTiles[i][j] = CreateGroundTile("FlatStone")
					}
					else
					{
						if (irandom(4) = 0)
						{
							World.GroundTiles[i][j] = CreateGroundTile("LargeStonePile")
						}
						else
						{
							World.GroundTiles[i][j] = CreateGroundTile("SmallStonePile")
						}
					}
				}
			}
				
		}
	}
	for (var i = 0 ; i < World.Size.x ; i++)
	{
		for (var j = 0 ; j < World.Size.y ; j++)
		{
			maxPixelDistance = 0
			for (var k = 3; k < 6 ; k++) {
				var dir = DirectionToPositionDirection(k, i)
				if (!IsInWorldNotVector(i+dir.x, j+dir.y)) {continue;}
				var height = World.HeightMap[i+dir.x][j+dir.y]
				var dist = (World.HeightMap[i][j]*Drawing.HeightAmplifier - (height * Drawing.HeightAmplifier))
				if (maxPixelDistance < dist) {
					maxPixelDistance = dist
				}
			}
			
			World.GroundTiles[i][j].Stack = floor(maxPixelDistance/50);
		}
	}
}