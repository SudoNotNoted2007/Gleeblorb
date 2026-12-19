extends TextureRect

var drawing = false
var brush_size : int = 2
var previous_pos : Vector2i
var skips : int = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Copied from Godot docs
	
	# (i need something to learn from)
	
	texture = DrawableTexture2D.new()
	# Be careful; if the dimensions of the node are not equal to the size set here,
	# our draw call later will seem to happen at the wrong spot.
	texture.setup(128, 128, DrawableTexture2D.DRAWABLE_FORMAT_RGBA8,Color(1,1,1,0.5),false)
	
#func _input(event: InputEvent) -> void:
#	


func _on_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		previous_pos = Vector2i((event.position*offset_transform_scale))
		drawing = not drawing
	if event is InputEventMouseMotion && drawing:
		if skips == 2:
			skips = 0
			return
		if skips < 2:
			
			var curr = Vector2i((event.position*offset_transform_scale))
			
			for pos in Geometry2D.bresenham_line(previous_pos,curr):
				var rect = Rect2i(pos.x - (brush_size) / 2, pos.y - (brush_size) / 2, brush_size, brush_size)
				texture.blit_rect(rect,preload("res://square.png"))
				previous_pos = Vector2i((event.position*offset_transform_scale))
			skips += 1
		
