#region //clouds
if (!surface_exists(CloudSurface))
{
	CloudSurface = surface_create(3840, 2160)
}
surface_set_target(CloudSurface);

draw_clear_alpha(c_black,1);
shader_set(PerlinShader);
var s_t=shader_get_uniform(PerlinShader,"iTime");
var s_p=shader_get_uniform(PerlinShader,"iResolution");
var s_offset =shader_get_uniform(PerlinShader,"Offset");

var spa;
spa[0]=surface_get_width(CloudSurface);
spa[1]=surface_get_height(CloudSurface);
spa[2]=0;
shader_set_uniform_f(s_t,current_time/1000);
shader_set_uniform_f_array(s_p,spa);
shader_set_uniform_f_array(s_offset, [Drawing.ScreenPosition.x/10000, Drawing.ScreenPosition.y/10000])
draw_rectangle(0,0,spa[0],spa[1],0);
shader_reset();

surface_reset_target();

draw_surface_ext(CloudSurface, 0, 0, display_get_gui_width()/3840, display_get_gui_height()/2160, 0, c_white, .35)
#endregion 

#region //HUD Resources
draw_set_color(c_white)
var Items = HUDResources
var Length = array_length(Items)

var TextSize = 1.5
var ImageScale = .75
var Offset = vec2(display_get_gui_width()/2 - Length * 100 ,100)
draw_set_valign(fa_center)
draw_set_halign(fa_middle)
draw_set_font(fnItemText)

for (var i = 0 ; i < Length ; i += 1)
{
	var Item = variable_instance_get(Resources, Items[i])
	var DrawingPosition = vec2(Offset.x + i * 250, Offset.y)
	
	draw_sprite_ext(Item.Sprite, -1, DrawingPosition.x, DrawingPosition.y, ImageScale, ImageScale, 0, c_white, 1)
	DrawItemCount(DrawingPosition.x, DrawingPosition.y, round(Item.Count), TextSize)
}
#endregion

#region //Book Icon

draw_sprite_ext(sprBookIcon, -1, 150, 150, 1.5, 1.5, 0, c_white, 1)
draw_circle_color(225, 210, 40, c_gray, c_gray, false)
draw_circle_color(225, 210, 35, c_white, c_white, false)
draw_set_valign(fa_center)
draw_set_halign(fa_middle)
draw_set_font(fnItemText)
draw_set_color(c_gray)
draw_text_transformed(225, 215, "F", .83, .83, 0)

#endregion

#region //book
if (Menu == "Book") and !(CanInteractWithWorld)
{
	draw_set_font(fnItemText)
	draw_set_color(c_dkgray)
	
	draw_sprite_ext(Book, -1, 1920, 1080, 2, 2, 0, c_white, 1)
	draw_text(800, 1800, (BookPageNumber * 2) + 1)
	draw_text(3000, 1800, (BookPageNumber * 2) + 2)
	if (BookPageNumber == 0)
	{
		DrawOres(vec2(2050, 700), 2, 1)
		draw_set_font(fnItemText)
		draw_set_color(c_dkgray)
		draw_text_transformed(2500, 500, "Other Resources", 2, 2, 0)
		draw_text_transformed(1300, 500, "Tutorial Book", 2, 2, 0)
		draw_text_transformed(1300, 600, "This book in here to help", 1, 1, 0)
		draw_text_transformed(1300, 675, "you progress throughout the", 1, 1, 0)
		draw_text_transformed(1300, 750, "game", 1, 1, 0)
	}
	if (BookPageNumber == 1)
	{
		draw_text_transformed(1300, 500, "Deliveries", 2, 2, 0)
		if (World.IsControlTower)
		{
			DrawDeliveries(vec2(1050, 700)) 
			draw_text_transformed(1060, 600, "Send", 1, 1, 0)
			draw_text_transformed(1530, 600, "Receive", 1, 1, 0)
		}
		else
		{
			draw_text_transformed(1300, 600, "Place down a control tower", 1, 1, 0)
			draw_sprite(sprControlTower, -1, 1300, 900)
			draw_text_transformed(1300, 1100, "to unlock deliveries", 1, 1, 0)
		}
	}
}
#endregion

#region //Buildings
var Items = variable_instance_get_names(Buildings)
var Length = array_length(Items)

var TextSize = 1.5
var ImageScale = .75
var Offset = vec2(display_get_gui_width()/2 - Length * 75 ,display_get_gui_height()-100)

for (var i = 0 ; i < Length ; i ++)
{
	var Item = variable_struct_get(Buildings, Items[i])
	var DrawingPosition = vec2(Offset.x + i * 250, Offset.y)
	
	draw_sprite_ext(Item.Sprite, -1, DrawingPosition.x, DrawingPosition.y, ImageScale, ImageScale, 0, SelectedBuilding == Items[i] ? c_white : c_grey, 1)
}

#endregion

