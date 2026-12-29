extends Node2D
@export var Static : CollisionShape2D
@export var Audio : AudioStreamPlayer

func _on_area_2d_area_entered(area: Area2D) -> void:
	if(area.name.begins_with("fireball")):
		hide()
		Static.disabled = true
		Audio.play()
		await Audio.finished
		queue_free()
