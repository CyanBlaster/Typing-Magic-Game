extends CharacterBody2D

const SPEED = 1000.0
@export var animation : AnimationPlayer
@export var sprite : Sprite2D
var timer = 0.01
var timerStart = false
var direction = global.Direct

func _ready() -> void:
	if(direction < 0):
		sprite.flip_h = true

func _physics_process(_delta: float) -> void:
	velocity.x = SPEED * direction

	move_and_slide()
	
func _process(delta: float) -> void:
	if(!animation.is_playing()):
		animation.play("fireball")
	if(timerStart):
		timer -= delta
		if(timer <= 0):
			queue_free()

func _on_fireball_body_entered(body: Node2D) -> void:
	if(body.name.begins_with("enemy") or body.name.begins_with("ice")):
		print(body.name)
		timerStart = true
