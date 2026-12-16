extends Camera2D
class_name Cam
static var zoom_offset : Vector2 = Vector2.ZERO
static var subtract : Vector2 = Vector2.ZERO

var def_zoom : Vector2 = Vector2(0.7,0.7)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	zoom = def_zoom


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	global_position = lerp(global_position,Glee.pos+subtract,1-exp(-5.5*delta))
	zoom = lerp(zoom,(def_zoom-zoom_offset),1-exp(-2.5*delta))
