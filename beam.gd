extends AnimatedSprite2D

#@onready var ship: Sprite2D = $"../ship"

# Called when the node enters the scene tree for the first time.
var a_tw
func _animate() -> void:
	if a_tw:
		a_tw.kill()
	a_tw = create_tween()
	a_tw.tween_property(self,"scale",Vector2(0.5,1.3),0.2).set_trans(Tween.TRANS_CUBIC)
	a_tw.tween_property(self,"scale",Vector2(1.5,0.9),0.2).set_trans(Tween.TRANS_CUBIC)
	a_tw.set_loops()
func _ready() -> void:
	_animate()

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _physics_process(delta: float) -> void:
	#global_position = lerp(global_position,get_parent().get_parent().global_position+Vector2(0.0,256.0+get_parent().get_parent().a.global_),1-exp(-4.5*delta))
	#global_rotation = lerp(global_rotation,get_parent().get_parent().a.global_rotation,1-exp(-8.5*delta))
