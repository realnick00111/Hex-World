if !(CanInteractWithWorld) {exit}
if SelectionMode == "Selecting"
{
	var MousePosition = PositionToArrayPosition(vec2(mouse_x, mouse_y))
	if (IsInWorld(MousePosition))
	{
		SelectionStartLocation = MousePosition
		Selecting = true
	}
}
