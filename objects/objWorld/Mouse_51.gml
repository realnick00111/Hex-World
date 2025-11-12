if !(CanInteractWithWorld) {exit}
Drawing.ScreenPosition = vec2Add(vec2Invert(vec2Subtract(vec2(mouse_x, mouse_y), MousePanStart)), ScreenPanStartingLocation)