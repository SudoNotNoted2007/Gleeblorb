extends FileDialog
class_name FilePicker
static var picking = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Globals.connect("call_file_pick",_pick)
	access = FileDialog.ACCESS_FILESYSTEM
	set_process(false)
	set_physics_process(false)
	
# id = 0 == images | id = 1 == .txt
func _pick(id : int = 0) -> void:
	print("PICKING A FILE")
	use_native_dialog = true
	filters_enabled = true
	file_mode = FileDialog.FILE_MODE_OPEN_FILES
	match id:
		0:
			filters = ["*.png"]
		1:
			filters = ["*.txt"]
		2:
			filters = ["*.mp3","*.wav"]
			file_mode = FileDialog.FILE_MODE_OPEN_FILE
		#	file
	
	popup_centered()
	picking = true


func _on_file_selected(path: String) -> void:
	picking = false
	if path.contains(".mp3") || path.contains(".wav"):
	#	print(current_file)
		#var s = 
		
		if path.contains(".mp3"):
			Screamo.sfx = AudioStreamMP3.load_from_file(path)
		else:
			Screamo.sfx = AudioStreamWAV.load_from_file(path)
	if path.contains(".png"):
		var t = load("res://test_phys_obj.tscn").instantiate()
		
		get_parent().add_child(t)
		t.global_position = Barm.barn_spawn_pos + Vector2(randf_range(-30.0,30.0),0.0)
		var img : = Image.load_from_file(path)
		img.resize(256,256,Image.INTERPOLATE_NEAREST)
		t.a.texture = ImageTexture.create_from_image(img)
		#var check : = Image.new()
		#var check_err = check.load(path)
		# prevent crash if it actually isnt an image, but it should always be an image, right??
		#if check_err == OK:
		#	if check.get_width() < 128 || check.get_height() < 128:
		#		print("image is a bit small.... scaling!!!!!")
		#		#t.scale *= 4
		#		t.a.scale *= 4
		
		
		Globals.emit_signal("pass_file",path)


func _on_close_requested() -> void:
	print("CANCELLED PICK")
	picking = false


func _on_canceled() -> void:
	print("CANCELLED PICK")
	picking = false


func _on_files_selected(paths: PackedStringArray) -> void:
	picking = false
	for path in paths:
		
		if path.contains(".png"):
			var t = load("res://test_phys_obj.tscn").instantiate()
			
			get_parent().add_child(t)
			t.global_position = Barm.barn_spawn_pos + Vector2(randf_range(-30.0,30.0),0.0)
			var img : = Image.load_from_file(path)
			img.resize(256,256,Image.INTERPOLATE_NEAREST)
			t.a.texture = ImageTexture.create_from_image(img)
		else:
			continue
