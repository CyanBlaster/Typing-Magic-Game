extends CharacterBody2D

const SPEED = 800.0
const JUMP_VELOCITY = -550.0
var fireball = preload("res://Scenes/Spells/fireball.tscn")
var ice = preload("res://Scenes/Spells/ice.tscn")
var thunder = preload("res://Scenes/Spells/thunder.tscn")
var bigThunder = preload("res://Scenes/Spells/thunder2.tscn")
var earth = preload("res://Scenes/Spells/earth.tscn")
var bigEarth = preload("res://Scenes/Spells/earth2.tscn")
var ride = preload("res://Scenes/Spells/ride.tscn")
var health = 10
var powerup = false
var powerupTimer = 0
@export var label : Label
@export var moneyTracker : Label
@export var line : LineEdit
@export var powerupLine : Label
@export var saiyan : AudioStreamPlayer
@export var throw_fireball : AudioStreamPlayer
@export var thunderbolt : AudioStreamPlayer
@export var icey : AudioStreamPlayer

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
			throw_fireball.play()
			if(powerup):
				line.text = ""
				await get_tree().create_timer(0.2).timeout
				Fireball = fireball.instantiate()
				Fireball.position.x = global.PosX
				Fireball.position.y = global.PosY
				get_tree().current_scene.add_child(Fireball)
				throw_fireball.play()
				await get_tree().create_timer(0.2).timeout
				Fireball = fireball.instantiate()
				Fireball.position.x = global.PosX
				Fireball.position.y = global.PosY
				get_tree().current_scene.add_child(Fireball)
				throw_fireball.play()
		elif(line.text == "ice"):
			print("I cast Ice Spell!")
			var Ice = ice.instantiate()
			get_tree().current_scene.add_child(Ice)
			icey.play()
		elif(line.text == "thunder" && global.boughtThunder):
			print("I cast THUNDER SPELL!")
			if(powerup):
				var Thunder = bigThunder.instantiate()
				Thunder.position.x = global.PosX
				Thunder.position.y = global.PosY
				get_tree().current_scene.add_child(Thunder)
			else:
				var Thunder = thunder.instantiate()
				Thunder.position.x = global.PosX
				Thunder.position.y = global.PosY
				get_tree().current_scene.add_child(Thunder)
			thunderbolt.play()
		elif(line.text == "earth"):
			print("I cast Earth Spell!")
			var Earth
			if(powerup):
				Earth = bigEarth.instantiate()
			else:
				Earth = earth.instantiate()
			Earth.position.x = global.PosX + 100
			Earth.position.y = global.PosY
			get_tree().current_scene.add_child(Earth)
		elif(line.text == "ride" && global.boughtRide):
			print("I cast Ride Spell!")
			var Ride = ride.instantiate()
			Ride.position.x = global.PosX + 100
			Ride.position.y = global.PosY
			get_tree().current_scene.add_child(Ride)
		elif(line.text == "Magical-Heal" && global.boughtHeal):
			print("I cast Heal Spell!")
			health += 1
		elif(line.text == "Limit-Break" && global.boughtPower):
			print("I cast Power Spell!")
			saiyan.play()
			powerupTimer = 15
			powerup = true
		line.text = ""

func _process(delta: float) -> void:
	label.text = "Health: " + str(health)
	moneyTracker.text = "Money: " + str(global.money)
	powerupLine.text = "Powerup Timer: " + str(round(powerupTimer))
	spellCheck()
	if(powerup):
		powerupLine.show()
		powerupTimer -= delta
		if powerupTimer <= 0:
			powerup = false
			powerupLine.hide()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if(body.name.begins_with("enemy") or body.name.begins_with("big")):
		health -= 1
