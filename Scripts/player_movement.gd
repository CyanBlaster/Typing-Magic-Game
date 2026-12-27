extends CharacterBody2D

const SPEED = 800.0
const JUMP_VELOCITY = -550.0
var fireball = preload("res://Scenes/fireball.tscn")
var ice = preload("res://Scenes/ice.tscn")
var thunder = preload("res://Scenes/thunder.tscn")
var earth = preload("res://Scenes/earth.tscn")
var ride = preload("res://Scenes/ride.tscn")
var health = 10
var powerup = false
var powerupTimer = 0
@export var label : Label
@export var line : LineEdit
@export var powerupLine : Label


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	global.PosX = position.x
	global.PosY = position.y
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("left", "right")
	global.Direction = direction
	if direction:
		velocity.x = direction * SPEED
		global.Direct = direction
	else: 
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()
	
func spellCheck() -> void:
	if(Input.is_action_just_pressed("spell")):
		if(line.text == "fire"):
			print("I cast Fire Spell!")
			var Fireball = fireball.instantiate()
			Fireball.position.x = global.PosX
			Fireball.position.y = global.PosY
			get_tree().current_scene.add_child(Fireball)
			if(powerup):
				await get_tree().create_timer(0.1).timeout
				Fireball = fireball.instantiate()
				Fireball.position.x = global.PosX
				Fireball.position.y = global.PosY
				get_tree().current_scene.add_child(Fireball)
		elif(line.text == "ice"):
			print("I cast Ice Spell!")
			var Ice = ice.instantiate()
			get_tree().current_scene.add_child(Ice)
		elif(line.text == "thunder"):
			print("I cast THUNDER SPELL!")
			var Thunder = thunder.instantiate()
			Thunder.position.x = global.PosX
			Thunder.position.y = global.PosY
			get_tree().current_scene.add_child(Thunder)
		elif(line.text == "earth"):
			print("I cast Earth Spell!")
			var Earth = earth.instantiate()
			Earth.position.x = global.PosX + 100
			Earth.position.y = global.PosY
			get_tree().current_scene.add_child(Earth)
		elif(line.text == "ride"):
			print("I cast Ride Spell!")
			var Ride = ride.instantiate()
			Ride.position.x = global.PosX + 100
			Ride.position.y = global.PosY
			get_tree().current_scene.add_child(Ride)
		elif(line.text == "Limit-Break"):
			print("I cast Power Spell!")
			powerupTimer = 15
			powerup = true
		line.text = ""

func _process(_delta: float) -> void:
	label.text = "Health:" + str(health)
	powerupLine.text = "Powerup Timer:" + str(round(powerupTimer))
	spellCheck()
	if(powerup):
		powerupLine.show()
		powerupTimer -= _delta
		if powerupTimer <= 0:
			powerup = false
			powerupLine.hide()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if(body.name.begins_with("enemy")):
		health -= 1
