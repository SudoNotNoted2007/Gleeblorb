extends Node
signal pass_file(file)
signal call_file_pick(id)
signal call_to_barm
signal kill_animals
var loader_ref = null
var txt_arr : Array = [
	"aourhg...",
	"gorp!",
	"sneefle?!",
	"blimbambino.",
	"heh.",
	"qwap!",
	"jasanfrancisco...",
	"whatcha lookin at?"
]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_physics_process(false)
	set_process(false)
