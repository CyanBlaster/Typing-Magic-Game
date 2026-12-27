extends CharacterBody2D

const SPEED = 1000.0
var timer = 3

@export var label: Label

func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	timer -= delta
	label.text = "Time Left: " + str(round(timer))
	if(timer <= 0):
		label.hide()
		velocity.x = SPEED

	move_and_slide()
