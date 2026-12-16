extends AnimatedSprite2D

var anim = randi_range(1,2)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	anim = randi_range(1,2)
	set_physics_process(false)
	set_process(false)
	play(str(anim))
	print(animation)
	scale = Vector2(randf_range(2.0,4.5),randf_range(2.0,4.5))
	if animation == "2":
		scale = scale + Vector2(2.0,2.0)

func _on_animation_finished() -> void:
	queue_free()
