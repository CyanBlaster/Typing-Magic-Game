extends Node2D

func _ready() -> void:
	pass # Replace with function body.



func _on_area_2d_area_entered(area: Area2D) -> void:
	if(area.name.begins_with("Player")):
		if(global.level == 1):
			get_tree().change_scene_to_file("res://Scenes/Levels/main_scene.tscn")
		



func _on_area_2d_body_entered(body: Node2D) -> void:
	if (body.name.begins_with("Player")):
		if(global.level == 1):
			get_tree().change_scene_to_file("res://Scenes/Levels/main_scene.tscn")
