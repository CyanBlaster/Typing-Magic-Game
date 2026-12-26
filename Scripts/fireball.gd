extends CharacterBody2D


const SPEED = 1000.0
@export var animation : AnimationPlayer


func _physics_process(_delta: float) -> void:
	print(position.x, " ", position.y)
	velocity.x = SPEED

	move_and_slide()
	
func _process(delta: float) -> void:
	if(!animation.is_playing()):
		animation.play("fireball")
