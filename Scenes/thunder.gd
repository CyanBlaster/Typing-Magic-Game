extends CharacterBody2D

@export var animation : AnimationPlayer
const SPEED = 500.0
var times = 5

func _ready() -> void:
	animation.play("strike")

func _physics_process(_delta: float) -> void:
	velocity.x = SPEED
	move_and_slide()

func _process(_delta: float) -> void:
	if(!animation.is_playing()):
		times -= 1
		if(times <= 0):
			queue_free()
		else:
			animation.play("strike")
