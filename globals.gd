extends Node

var loader_ref = null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_physics_process(false)
	set_process(false)
