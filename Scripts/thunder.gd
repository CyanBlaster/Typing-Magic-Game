extends CharacterBody2D

@export var animation : AnimationPlayer
@export var sprite : Sprite2D

const SPEED = 1000.0
var times = 5
var direction = global.Direct

func _ready() -> void:
	animation.play("strike")
	if(direction < 0):
		sprite.flip_h = true
	

func _physics_process(_delta: float) -> void:
	velocity.x = SPEED * direction
	move_and_slide()

func _process(_delta: float) -> void:
	if(!animation.is_playing()):
		times -= 1
		if(times <= 0):
			queue_free()
		else:
			animation.play("strike")
