extends Node2D
class_name Screamo

static var sfx := load("res://assets/freesound/public-domain/456434__j0ck0__j0ck0_old_movie_explosion.mp3")
@onready var a := $AnimatedSprite2D
var screaming := false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	set_physics_process(false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if screaming:
		if $sfx.playing == false:
			$sfx.stream = sfx
			$sfx.play()
			a.play("scream")
			
	else:
		#print(type_string(24))
		a.play("default")
	for body in $Area2D.get_overlapping_bodies():
		#print(body)
		if body.name == "gleeblorb":
			if body.gleepad_string == "up" && body.s == body.States.CONTROLLER && FilePicker.picking == false:
				Globals.emit_signal("call_file_pick",2)
				body._SPACESHIP_YAY()
			if body.gleepad_string == "B":
				screaming = !screaming
				body.gleepad_string = ""
			if body.gleepad_string == "down":
				#IM SORRY ANIMALS!!!!!!!!!!!!!
				Globals.emit_signal("kill_animals")
			


func _on_sfx_finished() -> void:
	screaming = false


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is RigidBody2D && body.pulled == true:
		body.pulled = false
		body.stream = sfx
		screaming = true
