extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var rand = randi_range(0,Globals.txt_arr.size()-1)
	text = Globals.txt_arr[rand]
	set_process(false)
	set_physics_process(false)
	visible_characters = 0
	modulate = Color.from_hsv(randf_range(0.0,1.0),randf_range(0.1,0.7),randf_range(0.7,1.0))
	while(visible_characters < text.length()):
		await get_tree().create_timer(randf_range(0.03,0.05)).timeout
		visible_characters += 1
	var tw = create_tween()
	tw.tween_property(self,"modulate:a",0.0,1.5)
	await tw.finished
	queue_free()
