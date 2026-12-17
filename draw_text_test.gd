extends TextureRect

var drawing = false
var brush_size : int = 20
var previous_pos : Vector2i
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Copied from Godot docs
	
	# (i need something to learn from)
	
	texture = DrawableTexture2D.new()
	# Be careful; if the dimensions of the node are not equal to the size set here,
	# our draw call later will seem to happen at the wrong spot.
	texture.setup(500, 500, DrawableTexture2D.DRAWABLE_FORMAT_RGBA8,Color(1,1,1,1),false)
#func _input(event: InputEvent) -> void:
#	


func _on_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		previous_pos = Vector2i(event.position)
		drawing = not drawing
	if event is InputEventMouseMotion && drawing:
		var curr = Vector2i(event.position)
		
		for pos in Geometry2D.bresenham_line(previous_pos,curr):
			var rect = Rect2i(pos.x - brush_size / 2, pos.y - brush_size / 2, brush_size, brush_size)
			texture.blit_rect(rect,preload("res://square.png"))
			previous_pos = Vector2i(event.position)
