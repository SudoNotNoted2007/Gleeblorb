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
	$AudioStreamPlayer2D.stream = preload("res://assets/freesound/public-domain/456434__j0ck0__j0ck0_old_movie_explosion.mp3")
	$AudioStreamPlayer2D.play()
	$AudioStreamPlayer2D.pitch_scale = randf_range(0.7,1.3)
	rotation_degrees = randf_range(0.0,360.0)
func _on_animation_finished() -> void:
	await $AudioStreamPlayer2D.finished
	queue_free()
