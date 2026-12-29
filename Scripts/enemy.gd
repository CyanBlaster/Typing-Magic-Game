extends CharacterBody2D


const SPEED = 2500.0
var health = 2

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	var direction := global_position.direction_to(Vector2(global.PosX, global.PosY))
	
	velocity.x = direction.x * delta * SPEED
	
	move_and_slide()


func _on_area_2d_area_entered(area: Area2D) -> void:
	if(area.name.begins_with("fireball") or area.name.begins_with("thunder2")):
		health -= 2
		if(health <= 0):
			global.money += 1
			queue_free()
	elif(area.name.begins_with("fireball") or area.name.begins_with("thunder") or area.name.begins_with("crusher")):
		health -= 1
		if(health <= 0):
			global.money += 1
			queue_free()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if(body.name.begins_with("fireball") or body.name.begins_with("thunder2") or body.name.begins_with("crusher")):
		health -= 2
		if(health <= 0):
			global.money += 1
			queue_free()
	elif(body.name.begins_with("thunder")):
		health -= 1
		if(health <= 0):
			global.money += 1
			queue_free()
