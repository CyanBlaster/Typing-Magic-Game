extends Node2D
@export var Static : StaticBody2D
@export var ICE : Area2D
@export var Audio : AudioStreamPlayer
func _on_area_2d_area_entered(area: Area2D) -> void:
	if(area.name.begins_with("fireball")):
		position = Vector2(-10000, -10000)
		hide()
		Audio.play()
		await Audio.finished
		queue_free()
