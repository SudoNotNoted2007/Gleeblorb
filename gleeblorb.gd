extends CharacterBody2D
class_name Glee

@onready var ship: Sprite2D = $ship
@onready var a: AnimatedSprite2D = $Sprite2D
const SPEED = 600.0
const JUMP_VELOCITY = -600.0
static var pos : Vector2 = Vector2.ZERO
var jumps : int = 0
const MAX_JUMPS := 2
var add_speed := 0.0
var last_dir : int = 1
var gleepad_string : String = ""


#SPACESHIP IS FAST AND BLOWS UP AND OGHGHH!!! ITS SO CRAY CRAY!!

#CONTROLLER LETS HIM PRESS BUTTONS ON HIS GLEEPPAD!! KONAMI CODE HERE
enum States{IDLE,SPACESHIP,STUN,CONTROLLER}
var s = States.IDLE

var b_tween
func _bounce() -> void:
	if b_tween:
		b_tween.kill()
	b_tween = create_tween()
	b_tween.tween_property(a,"scale",Vector2(3.5,2.5),0.1).set_trans(Tween.TRANS_CUBIC)
	b_tween.tween_property(a,"scale",Vector2(2.5,3.5),0.1).set_trans(Tween.TRANS_CUBIC)
	b_tween.set_loops()

func _anim_scale(rand: bool = false, scalar: Vector2 = Vector2(4.5,2.5)) -> void:
	if b_tween:
		b_tween.kill()
	b_tween = create_tween()
	a.scale = scalar
	if rand == true:
		a.scale = Vector2(randf_range(2.5,4.6),randf_range(1.5,4.6))
	b_tween.tween_property(a,"scale",Vector2(3.0,3.0),0.4).set_trans(Tween.TRANS_BACK)

func _chklastdir() -> void:
	if Input.is_action_pressed("left") && !Input.is_action_pressed("right"):
		last_dir = -1
	if Input.is_action_pressed("right") && !Input.is_action_pressed("left"):
		last_dir = 1


func _SPACESHIP_YAY() -> void:
	a.rotation_degrees = 360
	$ship/spr/beam.monitoring = false
	$ship/spr.visible = false
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
	_bounce()
	add_speed = 0.0
	velocity.y = JUMP_VELOCITY*3
	jumps = 1
	s = States.SPACESHIP
	return


func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("debug_key"):
		print("ohh yooo hooo")
		Globals.emit_signal("call_file_pick")
	
	
	
	
	if Input.is_action_just_pressed("e"):
		if s == States.IDLE && is_on_floor():
		
			s = States.CONTROLLER
			#s = States.IDLE
			#s = States.CONTROLLER
			return
		if s == States.SPACESHIP:
			print("hi bro?")
			await get_tree().create_timer(0.1).timeout
			$ship/spr.visible = !$ship/spr.visible
			$ship/spr/beam.monitoring = $ship/spr.visible
	if Input.is_action_just_pressed("shift") && s == States.IDLE:
		_SPACESHIP_YAY()
	
func _physics_process(delta: float) -> void:
	pos = global_position
	if s == States.CONTROLLER:
		velocity = lerp(velocity,Vector2.ZERO,1-exp(-5.5*delta))
		var dir = Input.get_vector("left","right","up","down")
		#
		# Im so sorry for this DISGRACEFUL wall
		#
		if $sfx.playing == false:
			if Input.is_action_just_pressed("e"):
				_anim_scale(true)
				gleepad_string = "A"
				$sfx.stream = load("res://assets/freesound/public-domain/A.mp3")
				$sfx.pitch_scale = randf_range(0.8,1.4)
				$sfx.play()
				
			if Input.is_action_just_pressed("shift"):
				_anim_scale(true)
				gleepad_string = "B"
				$sfx.stream = load("res://assets/freesound/public-domain/B.mp3")
				$sfx.pitch_scale = randf_range(0.8,1.4)
				$sfx.play()
			if dir.x < -0.3 && $sfx.stream != load("res://assets/freesound/public-domain/left.mp3"):
				_anim_scale(true)
				gleepad_string = "left"
				$sfx.stream = load("res://assets/freesound/public-domain/left.mp3")
				$sfx.pitch_scale = randf_range(0.8,1.4)
				$sfx.play()
			if dir.x > 0.3 && $sfx.stream != load("res://assets/freesound/public-domain/right.mp3"):
				_anim_scale(true)
				gleepad_string = "right"
				$sfx.stream = load("res://assets/freesound/public-domain/right.mp3")
				$sfx.pitch_scale = randf_range(0.8,1.4)
				$sfx.play()
			if dir.y > 0.3 && $sfx.stream != load("res://assets/freesound/public-domain/down.mp3"):
				_anim_scale(true)
				gleepad_string = "down"
				$sfx.stream = load("res://assets/freesound/public-domain/down.mp3")
				$sfx.pitch_scale = randf_range(0.8,1.4)
				$sfx.play()
			if dir.y < -0.3 && $sfx.stream != load("res://assets/freesound/public-domain/up.mp3"):
				_anim_scale(true)
				gleepad_string = "up"
				$sfx.stream = load("res://assets/freesound/public-domain/up.mp3")
				$sfx.pitch_scale = randf_range(0.8,1.4)
				$sfx.play()
		if dir == Vector2.ZERO && $sfx.playing == false && $sfx.stream != load("res://assets/freesound/public-domain/A.mp3") && $sfx.stream != load("res://assets/freesound/public-domain/B.mp3"):
			gleepad_string = ""
			$sfx.stream = null
			
	if Input.is_action_just_pressed("ui_accept"):
		$ship/spr/beam.monitoring = false
		$ship/spr/beam.hide()
		if b_tween:
			b_tween.kill()
			a.scale = Vector2(3.0,3.0)
		
		print("???")
		if jumps < MAX_JUMPS:
			Cam.shake = 0.0
			_anim_scale()
			Cam.zoom_offset = Vector2.ZERO
			Cam.subtract = Cam.zoom_offset
			$ship.hide()
			jumps += 1
			s = States.IDLE
			#if velocity.y > 0.0:
				#print("second")
			velocity.y = JUMP_VELOCITY
			#else:
			#	print("default")
			#	velocity.y = JUMP_VELOCITY
	if s == States.STUN:
		if not is_on_floor():
			velocity += (get_gravity()*1.5) * delta
		##print(last_dir)
		a.rotation += 0.2*last_dir
		if is_on_floor():
			Cam.shake = 0.0
			s = States.IDLE
	if s == States.IDLE:
		
		gleepad_string = ""
		motion_mode = CharacterBody2D.MOTION_MODE_GROUNDED
		_chklastdir()
		# Add the gravity.
		var dir = Input.get_axis("left","right")
		if abs(dir) > 0.0:
			a.play("walk")
		else:
			a.play("idle")
		a.rotation = lerp_angle(a.rotation,0.0,1-exp(-4.5*delta))
		if not is_on_floor():
			a.skew = lerp(a.skew,0.6*dir,1-exp(-1.5*delta))
			#a.rotation_degrees = lerp(a.rotation_degrees,45.0*last_dir,1-exp(-2.5*delta))
			velocity += get_gravity() * delta
		else:
			a.skew = lerp(a.skew,0.4*dir,1-exp(-2.5*delta))
			
			if velocity.y >= 0.0:
				jumps = 0
		
		velocity.x = lerp(velocity.x,SPEED*dir,1-exp(-2.5*delta))
		
		
	else:
		a.skew = lerp(a.skew,0.0,1-exp(-2.5*delta))
	
	if s == States.SPACESHIP:
		if is_on_wall():
			add_speed = 0.0
			var coll = move_and_collide(velocity*delta)
			if coll:
				velocity = velocity.bounce(coll.get_normal())
			
		if is_on_wall() && (abs(velocity.x) + abs(velocity.y)) > 1900.0:
			
			Cam.shake *= 1.2
			Globals.loader_ref._load("res://explode.tscn",true)
			if b_tween:
				b_tween.kill()
				a.scale = Vector2(3.0,3.0)
			var coll = move_and_collide(velocity*delta)
			if coll:
				velocity = velocity.bounce(coll.get_normal())/1.2
			velocity.x += randf_range(-SPEED,SPEED)
			velocity.x *= randf_range(0.8,1.3)
			s = States.STUN
			ship.hide()
			print(get_wall_normal())
			motion_mode = CharacterBody2D.MOTION_MODE_GROUNDED
			Cam.subtract = Vector2.ZERO
			Cam.zoom_offset = Vector2.ZERO
			return
		
		
		
		Cam.subtract = velocity/3.5
		ship.show()
		var dir = Input.get_vector("left","right","up","down")
		Cam.shake = add_speed/12
		if dir:
			
			ship.scale = Vector2(randf_range(2.8,3.4),randf_range(2.8,3.4))
			Cam.zoom_offset = lerp(Cam.zoom_offset,Vector2(.4,.4),1-exp(-1.5*delta))
			add_speed += 10.5
			
			add_speed = clampf(add_speed,0.0,2500.0)
		else:
			ship.scale = Vector2(3.0,3.0)
			Cam.zoom_offset = Vector2.ZERO
			add_speed = lerp(add_speed,0.0,1-exp(-5.5*delta))
		a.rotation_degrees = lerp(a.rotation_degrees,(velocity.x/48)+(velocity.y/48)*dir.x,1-exp(-8.5*delta))
		ship.rotation = a.rotation
		
		velocity = lerp(velocity,((SPEED+add_speed)*1.5)*dir,1-exp(-3.5*delta))
		
	
	move_and_slide()


func _on_beam_body_entered(body: Node2D) -> void:
	if body is RigidBody2D && $ship/spr.visible == true:
		body.pulled = true
		


func _on_beam_body_exited(body: Node2D) -> void:
	if body is RigidBody2D:
		body.linear_velocity = (body.global_position-global_position)*SPEED/128
		body.pulled = false
