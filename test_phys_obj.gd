extends RigidBody2D
class_name PhysicsObject
var pulled := false
@onready var a : =  $Sprite2D
@export var weight := 2.0
@export var bounce := 0.5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_process(false)
	Globals.connect("call_to_barm",_call)
	Globals.connect("kill_animals",_im_sorry_poor_fella)
	gravity_scale = weight
	physics_material_override.bounce = bounce
	

func _im_sorry_poor_fella() -> void:
	queue_free()


func _call() -> void:
	print("yessir!")
	sleeping = false
	global_position = Barm.barn_spawn_pos + Vector2(randf_range(-250.0,30.0),0.0)
func _physics_process(delta: float) -> void:
	if pulled == true:
		set_collision_mask_value(2,false)
		global_position = lerp(global_position,Glee.pos+Vector2(randf_range(-50.0,50.0),150.0),1-exp(-10.5*delta))
		#look_at(Glee.pos)
		rotation += .1
		gravity_scale = 0.0
	else:
		set_collision_mask_value(2,true)
		gravity_scale = 2.0
		#linear_velocity = lerp(linear_velocity,((Glee.pos+Vector2(0.0,300.0))-global_position).normalized()*600.0,1-exp(-7.5*delta))
