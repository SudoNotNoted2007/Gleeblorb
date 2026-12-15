extends CharacterBody2D
class_name Glee

@onready var a: Sprite2D = $ship

const SPEED = 600.0
const JUMP_VELOCITY = -600.0
static var pos : Vector2 = Vector2.ZERO
var jumps : int = 0
const MAX_JUMPS := 2



#SPACESHIP IS FAST AND BLOWS UP AND OGHGHH!!! ITS SO CRAY CRAY!!

#CONTROLLER LETS HIM PRESS BUTTONS ON HIS GLEEPPAD!! KONAMI CODE HERE
enum States{IDLE,SPACESHIP,STUN,CONTROLLER}
var s = States.IDLE
func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("shift") && s == States.IDLE && is_on_floor():
		velocity.y = JUMP_VELOCITY*3
		jumps = 1
		s = States.SPACESHIP
	
func _physics_process(delta: float) -> void:
	pos = global_position
	if Input.is_action_just_pressed("ui_accept"):
		print("???")
		if jumps < MAX_JUMPS:
			jumps += 1
			s = States.IDLE
			#if velocity.y > 0.0:
				#print("second")
			velocity.y += JUMP_VELOCITY
			#else:
			#	print("default")
			#	velocity.y = JUMP_VELOCITY
			
	if s == States.IDLE:
		# Add the gravity.
		if not is_on_floor():
			velocity += get_gravity() * delta
		else:
			if velocity.y >= 0.0:
				jumps = 0
		var dir = Input.get_axis("left","right")
		velocity.x = lerp(velocity.x,SPEED*dir,1-exp(-2.5*delta))
	if s == States.SPACESHIP:
		var dir = Input.get_vector("left","right","up","down")
		velocity = lerp(velocity,(SPEED*1.5)*dir,1-exp(-3.5*delta))
	
	move_and_slide()
