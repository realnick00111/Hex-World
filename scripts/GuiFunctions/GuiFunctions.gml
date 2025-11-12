function PositionToGUIPositon (x, y)
{
	var GUISizeX = display_get_gui_width()
	var GUISizeY = display_get_gui_height()
	var ScreenPositionX = camera_get_view_x(view_camera[0])
	var ScreenPositionY = camera_get_view_y(view_camera[0])
	var Ratio = GUISizeX/camera_get_view_width(view_camera[0])
	return vec2((x - ScreenPositionX) * Ratio, (y - ScreenPositionY) * Ratio)
}