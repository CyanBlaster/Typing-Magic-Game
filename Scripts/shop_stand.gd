extends Node2D
@export var greeting : Label
@export var available_spells : Label
@export var thunder_button : Button
@export var powerup_button : Button
@export var ride_button : Button
@export var heal_button : Button

func _ready() -> void:
	greeting.hide()
	available_spells.hide()
	thunder_button.hide()
	powerup_button.hide()
	ride_button.hide()
	heal_button.hide()
	

func _process(_delta: float) -> void:
	if(global.boughtThunder):
		thunder_button.text = "Type 'thunder' to activate thunder spell!"
	if(global.boughtPower):
		powerup_button.text = "Type 'Limit-Break' to activate power spell!"
	if(global.boughtRide):
		ride_button.text = "Type 'ride' to activate ride spell!"
	if(global.boughtHeal):
		heal_button.text = "Type 'Magical-Heal' to activate heal spell!"

func _on_area_2d_body_entered(body: Node2D) -> void:
	if(body.name.begins_with("Player")):
		greeting.show()
		available_spells.show()
		thunder_button.show()
		powerup_button.show()
		ride_button.show()
		heal_button.show()

func _on_area_2d_body_exited(body: Node2D) -> void:
	if(body.name.begins_with("Player")):
		greeting.hide()
		available_spells.hide()
		thunder_button.hide()
		powerup_button.hide()
		ride_button.hide()
		heal_button.hide()


func _on_thunder_button_pressed() -> void:
	if(global.money >= 3):
		global.money -= 3
		global.boughtThunder = true


func _on_powerup_button_pressed() -> void:
	if(global.money >= 15):
		global.money -= 15
		global.boughtPower = true


func _on_ride_button_pressed() -> void:
	if(global.money >= 7):
		global.money -= 7
		global.boughtRide = true


func _on_heal_button_pressed() -> void:
	if(global.money >= 10):
		global.money -= 10
		global.boughtHeal = true
