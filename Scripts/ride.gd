extends CharacterBody2D

const SPEED = 1000.0
var timer = 1
func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	pass


func _physics_process(delta: float) -> void:
	timer -= delta
	if(timer <= 0):
		velocity.x = SPEED

	move_and_slide()
