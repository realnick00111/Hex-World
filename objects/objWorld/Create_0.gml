Tiles = {}
Buildings = {}
ExtraTiles = vec2(3, 5)
InitTiles()
InitBuildings()
random_set_seed(date_get_second_of_year(date_current_datetime()))

display_set_gui_size(3840, 2160) //60 30
var worldsize = vec2(300, 300)

CanInteractWithWorld = true
Menu = "Book"
BookPageNumber = 0

World = 
{
	Size : vec2(worldsize.x,worldsize.y),
	GroundTiles : Create2dArray(worldsize.x, worldsize.y, noone),
	HeightMap : Create2dArray(worldsize.x, worldsize.y, 0),
	FirmnessMap : Create2dArray(worldsize.x, worldsize.y, 0),
	Tiles : Create2dArray(worldsize.x,worldsize.y, noone),
	Villages : array_create(0),
	ActiveTiles : [],
	Deliveries : [],
	IsControlTower : false
}
DeliveryCount = 1
AddNewDelivery()
Drawing = 
{
	TileSize : vec2(240, 262),
	Offset : 128,
	HeightAmplifier : 1000,
	ScreenPosition : vec2(0, 0),
	ShowHeight : false,
	ShowHealth : false,
	ShowTileNames : false,
	ShowStack : false,
	SelectedColor : make_color_rgb(255,150,150)
}

Resources = 
{ 
	Wood : {Count : 200, Sprite : spr_incidental_log},
	ProcessedWood : {Count : 0, Sprite : spr_incidental_timber},
	Stone : {Count : 200, Sprite : spr_incidental_ore_rock},
	Silver : {Count : 100, Sprite : spr_incidental_ore_silver},
	SilverBar : {Count : 0, Sprite : spr_incidental_bar_silver},
	Gold : {Count : 0, Sprite : spr_incidental_ore_gold},
	GoldBar : {Count : 0, Sprite : spr_incidental_bar_gold},
	Copper : {Count : 0, Sprite : spr_incidental_ore_bronze},
	CopperBar : {Count : 0, Sprite : spr_incidental_bar_bronze},
	Brick : {Count : 100, Sprite : spr_incidental_brick},
	Axes : {Count : 0, Sprite : spr_incidental_axe},
	Pickaxes : {Count : 0, Sprite : spr_incidental_hammer}
}

HUDResources = ["Wood", "Stone", "Brick", "Axes", "Pickaxes"]

Selecting = false
SelectionStartLocation = -1
SelectionMode = "Building"
SelectedBuilding = "VillageCenter"

Controls =
{
	FullScreen : vk_f11,
	UnFullScreen : vk_f10,
	
	Debug : 
	{
		EndGame : ord("Q"),
		Restart : vk_numpad0,
		ShowHeight : ord("G"),
		ShowHealth : ord("H"),
		ShowType : ord("J"),
		ShowTileNames : ord("K"),
		ShowStack : ord("L"),
		ShowFPS : vk_f9,
		MaxFPS : vk_f1
	},
	SaveGame : ord("O"),
	LoadGame : ord("P"),
	RemoveBuildings : vk_alt,
	OpenBook : ord("F"),
	CloseMenu : vk_escape,
	Zoom : vk_control,
	BookLeft : vk_left,
	BookRight : vk_right,
	SendDeliveries : vk_space
}
ZoomFactor = 1
MaxZoomFactor = 8
WorldSettings = 
{
	MinimumDistanceBetweenVillages : 5
}

CreateGround()

TimeBetweenTicks = 15
TimeTellNextTick = 0
//clouds
CloudSurface = noone
MousePanStart = vec2()
ScreenPanStartingLocation = vec2()
