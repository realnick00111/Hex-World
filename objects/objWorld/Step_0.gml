
if (ControlCheck(Controls.Debug.Restart)) {room_restart() ; show_debug_message("room restarted")}
if (ControlCheck(Controls.UnFullScreen)) {window_set_fullscreen(false) ; show_debug_message("full screen disabled")}
if (ControlCheck(Controls.FullScreen)) {window_set_fullscreen(true) ; show_debug_message("full screen enabled")}
if (CanInteractWithWorld) 
{
	Drawing.ShowHeight = ControlCheck(Controls.Debug.ShowHeight)
	Drawing.ShowHealth = ControlCheck(Controls.Debug.ShowHealth)
	Drawing.ShowTileNames = ControlCheck(Controls.Debug.ShowTileNames)
	Drawing.ShowType = ControlCheck(Controls.Debug.ShowType)
	Drawing.ShowStack = ControlCheck(Controls.Debug.ShowStack)
	if (Drawing.ShowStack) {
		show_debug_message(Drawing.ShowStack)
	}
	if (SelectionMode == "Building") 
	{
		var AllBuildings = variable_struct_get_names(Buildings)
		for (var i = 0 ; i < array_length(AllBuildings) ; i++)
		{
			if (ControlCheck(ord(string(i))))
			{
				SelectedBuilding = AllBuildings[i]
			}
		}
	}
	if (ControlPressed(Controls.SaveGame)) 
	{
		var Game = json_stringify({World : World, Resources : Resources})
		var Buffer = buffer_create(string_byte_length(Game) + 100, buffer_grow, 1)
		buffer_write(Buffer, buffer_string, Game)
		buffer_save(Buffer, "Game1.save")
	}
	if (ControlPressed(Controls.LoadGame)) 
	{
		var Buffer = buffer_load("Game1.save")
		if (buffer_exists(Buffer))
		{
			var Game = json_parse(buffer_read(Buffer, buffer_string))
			World = Game.World
			Resources = Game.Resources	
		}
	}
	if (ControlCheck(Controls.Zoom))
	{
		if (mouse_wheel_down())
		{
			ZoomFactor = ZoomFactor + .1 <= MaxZoomFactor ? ZoomFactor + .1 : MaxZoomFactor
		}
		if (mouse_wheel_up())
		{
			ZoomFactor = ZoomFactor - .1 >= .1 ? ZoomFactor - .1 : .1
		}
		camera_set_view_size(view_camera[0], 7680 * ZoomFactor, 4320 * ZoomFactor)
	}
	
}
else
{
	CanInteractWithWorld = ControlPressed(Controls.CloseMenu)
	if (ControlPressed(Controls.BookRight) and Menu == "Book") 
	{
		BookPageNumber = clamp(++BookPageNumber, 0, 1)
	}
	if (ControlPressed(Controls.BookLeft) and Menu == "Book") 
	{
		BookPageNumber = clamp(--BookPageNumber, 0, 1)
	}
	if (Menu == "Book" and BookPageNumber == 1)
	{
		if (ControlPressed(Controls.SendDeliveries))
		{
			if (DoesHaveResourcesForDeliveries())
			{
				CompleteDeliveries()
			}
		}
	}
}

if (ControlPressed(Controls.OpenBook))
{
	CanInteractWithWorld = !CanInteractWithWorld
	Menu = "Book"
}
if (ControlCheck(Controls.Debug.EndGame)) {game_end() ; show_debug_message("game ended")}

if (ControlPressed(Controls.Debug.ShowFPS))
{
	show_debug_message("created")
	instance_create_layer(0, 0, "Instances", objFpsMeasure)
}

if (!ControlCheck(Controls.Debug.ShowFPS) && instance_exists(objFpsMeasure)) {
	show_debug_message("destoryed")
	instance_destroy(instance_find(objFpsMeasure, 0))
}

if (ControlCheck(Controls.Debug.MaxFPS)) {
	game_set_speed(1000, gamespeed_fps)	
} else {
	game_set_speed(60, gamespeed_fps)	
}