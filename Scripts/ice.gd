extends Node2D

var timer = 10

@export var Static : CollisionShape2D
@export var Audio : AudioStreamPlayer

var destroyed = false

func _ready() -> void:
	position.x = global.PosX + 250
	position.y = global.PosY - 200
	print(position.x , " ", position.y)

func _process(delta: float) -> void:
	timer -= delta
	if(timer <= 0):
		queue_free()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if(body.name.begins_with("fireball") && !destroyed):
		destroyed = true
		hide()
		Static.disabled = true
		Audio.play()
		await Audio.finished
		queue_free()

func _on_area_2d_area_entered(area: Area2D) -> void:
	if(area.name.begins_with("fireball") && !destroyed):
		destroyed = true
		hide()
		Static.disabled = true
		Audio.play()
		await Audio.finished
		queue_free()
