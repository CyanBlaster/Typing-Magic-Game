extends Node2D

var timer = 10
func _ready() -> void:
	position.x = global.PosX + 250
	position.y = global.PosY - 200
	print(position.x , " ", position.y)

func _process(delta: float) -> void:
	timer -= delta
	if(timer <= 0):
		queue_free()
