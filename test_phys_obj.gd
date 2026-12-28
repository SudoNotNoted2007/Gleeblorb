extends RigidBody2D
class_name PhysicsObject
var pulled := false
@onready var a : =  $Sprite2D
@export var weight := 2.0
@export var bounce := 0.5
var stream = ""
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_process(false)
	Globals.connect("call_to_barm",_call)
	Globals.connect("kill_animals",_im_sorry_poor_fella)
	gravity_scale = weight
	physics_material_override.bounce = bounce
	

func _im_sorry_poor_fella() -> void:
	queue_free()
var tw
var tw2
func _speak() -> void:
	if tw:
		tw.kill()
	if tw2:
		tw2.kill()
	tw = create_tween()
	tw2 = create_tween()
	$Sprite2D.scale = Vector2(0.5,1.5)
	
	tw2.tween_property($Sprite2D,"scale",Vector2(1.0,1.0),0.4).set_trans(Tween.TRANS_BACK)
	tw.tween_property(self,"rotation",0.0,0.4).set_trans(Tween.TRANS_BACK)
func _call() -> void:
	print("yessir!")
	set_collision_mask_value(2,false)
	sleeping = false
	pulled = false
	global_position = Barm.barn_spawn_pos
	set_collision_mask_value(2,true)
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


func _on_timer_timeout() -> void:
	if stream is Object:
		var t = preload("res://text.tscn").instantiate()
		get_parent().add_child(t)
		t.global_position = Vector2(global_position.x,global_position.y/2)
		$AudioStreamPlayer2D.stream = stream
		$AudioStreamPlayer2D.pitch_scale = randf_range(0.75,1.3)
		$AudioStreamPlayer2D.play()
		_speak()
	$Timer.wait_time = randf_range(1.5,6.5)
