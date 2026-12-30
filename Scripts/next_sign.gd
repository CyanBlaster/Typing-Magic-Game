extends Node2D

func _ready() -> void:
	pass






func _on_area_2d_body_entered(body: Node2D) -> void:
	if (body.name.begins_with("Player")):
		if(global.level == 1):
			get_tree().change_scene_to_file("res://Scenes/Levels/main_scene.tscn")
		elif(global.level == 2):
			get_tree().change_scene_to_file("res://Scenes/Levels/main_scene_2.tscn")
		elif(global.level == 3):
			get_tree().change_scene_to_file("res://Scenes/Levels/main_scene_3.tscn")
		global.level += 1
