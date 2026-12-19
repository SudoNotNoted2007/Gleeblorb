extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#if DisplayServer.is_touchscreen_available() == false:
	#	queue_free()
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	%j.global_position = %jump.global_position
	%s.global_position = %ship.global_position
	%e.global_position = %pad.global_position
