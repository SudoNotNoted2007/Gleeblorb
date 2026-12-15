extends CharacterBody2D
class_name Glee

const SPEED = 600.0
const JUMP_VELOCITY = -400.0
static var pos : Vector2 = Vector2.ZERO
var jumps : int = 0
const MAX_JUMPS := 2
#SPACESHIP IS FAST AND BLOWS UP AND OGHGHH!!! ITS SO CRAY CRAY!!
enum States{IDLE,SPACESHIP,STUN}
var s = States.IDLE
func _physics_process(delta: float) -> void:
	pos = global_position
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	var dir = Input.get_axis("left","right")
	velocity.x = lerp(velocity.x,SPEED*dir,1-exp(-2.5*delta))
	
	move_and_slide()
