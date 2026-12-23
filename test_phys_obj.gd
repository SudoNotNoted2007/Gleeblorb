extends RigidBody2D
var pulled := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_process(false)
	
func _physics_process(delta: float) -> void:
	if pulled == true:
		
		global_position = lerp(global_position,Glee.pos+Vector2(0.0,200.0),1-exp(-10.5*delta))
		#look_at(Glee.pos)
		rotation += .1
		gravity_scale = 0.0
	else:
		gravity_scale = 2.0
		#linear_velocity = lerp(linear_velocity,((Glee.pos+Vector2(0.0,300.0))-global_position).normalized()*600.0,1-exp(-7.5*delta))
