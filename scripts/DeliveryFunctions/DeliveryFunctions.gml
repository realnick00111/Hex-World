function AddNewDelivery ()
{
	if (DeliveryCount > 4)
	{
		var Reward = [{Type : "Copper", Count : 20 * DeliveryCount}, {Type : "Gold", Count : 20 * DeliveryCount}, {Type : "Brick", Count : 60 * DeliveryCount}]
		var Cost = [{Type : "Stone", Count : 250 * power(10, (.10 * DeliveryCount) + 1)}, {Type : "ProcessedWood", Count : 500 * power(10, (.15 * DeliveryCount) + 1)}]
		array_push(World.Deliveries, {Type : "SpaceShip", Cost : Cost, Reward : Reward})
	} else
	{
		var Reward = [{Type : "Copper", Count : 20 * DeliveryCount}, {Type : "Gold", Count : 20 * DeliveryCount}, {Type : "Brick", Count : 60 * DeliveryCount}]
		var Cost = [{Type : "Stone", Count : 250 * power(10, (.10 * DeliveryCount) + 1)}, {Type : "Wood", Count : 1000 * power(10, (.15 * DeliveryCount) + 1)}]
		array_push(World.Deliveries, {Type : "SpaceShip", Cost : Cost, Reward : Reward})
	}
	DeliveryCount++
}


function DrawDeliveries (Offset)
{
	var TextSize = 1.5
	var ImageScale = .75
	var Cost = World.Deliveries[0].Cost
	for (var j = 0 ; j < array_length(Cost) ; j ++)
	{
		var DrawingPosition = vec2(Offset.x , Offset.y + 175 * j)
		var Item = variable_instance_get(Resources, Cost[j].Type)
		draw_set_color(Item.Count >= Cost[j].Count ? c_green : c_red)
		draw_sprite_ext(Item.Sprite, -1, DrawingPosition.x, DrawingPosition.y, ImageScale, ImageScale, 0, c_white, 1)
		draw_text_transformed(DrawingPosition.x, DrawingPosition.y, round(Cost[j].Count), TextSize, TextSize, 0)
	}

	var DrawingPosition = vec2(Offset.x + 250 , Offset.y + (array_length(Cost) - 1) * 125)
	draw_sprite_ext(sprSpaceshipLeft, -1, DrawingPosition.x, DrawingPosition.y, -1, 1, 0, c_white, 1)

	var Reward = World.Deliveries[0].Reward
	draw_set_color(c_white)

	for (var j = 0 ; j < array_length(Reward) ; j ++)
	{
		var DrawingPosition = vec2(Offset.x + 500, Offset.y + 175 * j)
		var Item = variable_instance_get(Resources, Reward[j].Type)
		draw_sprite_ext(Item.Sprite, -1, DrawingPosition.x, DrawingPosition.y, ImageScale, ImageScale, 0, c_white, 1)
		draw_text_transformed(DrawingPosition.x, DrawingPosition.y, round(Reward[j].Count), TextSize, TextSize, 0)
	}
}

function DoesHaveResourcesForDeliveries ()
{
	var Cost = World.Deliveries[0].Cost
	for (var j = 0 ; j < array_length(Cost) ; j ++)
	{
		var Item = variable_instance_get(Resources, Cost[j].Type)
		if (Item.Count < Cost[j].Count)
		{
			return false
		}
	}
	return true
}

function CompleteDeliveries ()
{
	var Cost = World.Deliveries[0].Cost
	for (var j = 0 ; j < array_length(Cost) ; j ++)
	{
		var Item = variable_instance_get(Resources, Cost[j].Type)
		Item.Count -= Cost[j].Count
	}
	var Rewards = World.Deliveries[0].Reward
	for (var i = 0 ; i < array_length(Rewards) ; i++)
	{
		var Item = variable_instance_get(Resources, Rewards[i].Type)
		Item.Count += Rewards[i].Count
	}
	World.Deliveries = []
	AddNewDelivery()
}