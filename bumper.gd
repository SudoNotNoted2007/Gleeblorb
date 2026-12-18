extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_process(false)
	set_physics_process(false)
	


func _on_body_entered(body: Node2D) -> void:
	if body.name == "gleeblorb":
		#body.add_speed /= 2
		body.velocity = (body.global_position-global_position).normalized()*(body.SPEED+body.add_speed)*2
