extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_process(false)
	set_physics_process(false)
	$spr.play("idle")

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is RigidBody2D && body.pulled == true:
		body.pulled = false
		body.modulate = Color.from_hsv(randf_range(0.0,1.0),randf_range(0.5,1.0),randf_range(0.7,1.0))
		$spr.play("wait")
		$Timer.one_shot = true
		$Timer.wait_time = 0.5
		$Timer.start()

func _on_timer_timeout() -> void:
	$spr.play("idle")
