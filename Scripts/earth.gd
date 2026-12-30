extends CharacterBody2D

var velo = 0
var durability = 3
var timer = 30
@export var audio : AudioStreamPlayer

func _ready() -> void:
	position.y -= 100

func _process(delta: float) -> void:
	timer -= delta
	if(timer <= 0):
		queue_free()

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	velocity.x = velo * global.Direction
	move_and_slide()
	

func _on_area_2d_area_entered(area: Area2D) -> void:
	if(!area.name.begins_with("Ground")):
		velo = 1000
	if(area.name.begins_with("enemy")):
		durability -= 1
		audio.play()
		if(durability <= 0):
			queue_free()
	

func _on_area_2d_area_exited(area: Area2D) -> void:
	if(!area.name.begins_with("Ground")):
		velo = 0


func _on_crusher_area_entered(area: Area2D) -> void:
	if(area.name.begins_with("enemy")):
		durability -= 1
		audio.play()
		if(durability <= 0):
			queue_free()
