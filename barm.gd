extends Node2D
class_name Barm
static var barn_spawn_pos : Vector2
var screaming = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	OS.request_permission("ACCESS_FILESYSTEM")
	barn_spawn_pos = $Marker2D.global_position
	#set_process()
	set_physics_process(false)
func _process(delta: float) -> void:
	for body in $Area2D.get_overlapping_bodies():
		#print(body)
		if body.name == "gleeblorb":
			if body.gleepad_string == "up" && body.s == body.States.CONTROLLER && FilePicker.picking == false:
				Globals.emit_signal("call_file_pick")
				body._SPACESHIP_YAY()
			if body.gleepad_string == "B":
				Globals.emit_signal("call_to_barm")
				body.gleepad_string = ""
			if body.gleepad_string == "down":
				#IM SORRY ANIMALS!!!!!!!!!!!!!
				Globals.emit_signal("kill_animals")
			
