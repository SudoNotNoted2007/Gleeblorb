extends Node2D
class_name Barm
static var barn_spawn_pos : Vector2
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	barn_spawn_pos = $Marker2D.global_position
	process_mode = Node.PROCESS_MODE_DISABLED
