extends Node2D
## The ExperimentalLoader is designed to load asynchronous threaded requests, basically its just background used.
class_name XPLoader


static var loaded_crap_arr: Array = []

func _ready() -> void:
	Globals.loader_ref = get_node(self.get_path())

func load_(path : String, load_at_glee : bool = false) -> void:
	var o = load(path).instantiate()
	get_parent().add_child(o)
	if load_at_glee == true:
		o.global_position = global_position


	
	
