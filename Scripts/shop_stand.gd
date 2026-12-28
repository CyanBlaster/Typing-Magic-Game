extends Node2D
@export var greeting : Label
@export var available_spells : Label

func _ready() -> void:
	greeting.hide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if(body.name.begins_with("Player")):
		greeting.show()
		available_spells.show()

func _on_area_2d_body_exited(body: Node2D) -> void:
	if(body.name.begins_with("Player")):
		greeting.hide()
		available_spells.hide()
