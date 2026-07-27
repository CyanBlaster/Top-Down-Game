extends CharacterBody2D
const SPEED = 100.0
const JUMP_VELOCITY = -400.0
var timer = 1
var directionx = 1 
var directiony = -1
var Direct = 1
var key = preload("res://Scenes/red_key.tscn")
var health = 5
var recover = 0
func _physics_process(delta: float) -> void:
	velocity.x = directionx * SPEED
	velocity.y = directiony * SPEED
	timer -= delta
	if(recover > 0):
		recover -= delta
	if(timer <= 0):
		timer = 2
		if(Direct == 6):
			Direct = 1
		else:
			Direct += 1
	if(Direct == 1):
		directionx = 1
		directiony = 1
	elif(Direct == 3):
		directionx = 1
		directiony = -1
	elif(Direct == 4):
		directionx = -1
		directiony = -1
	elif(Direct == 6):
		directionx = -1
		directiony = 1
	elif(Direct == 2):
		directionx = 1
		directiony = 0
	elif(Direct == 5):
		directionx = -1
		directiony = 0
	move_and_slide() 
func _on_area_2d_area_entered(area: Area2D) -> void:
	print(area) 
	if(area.name.begins_with("blade") && area.is_visible_in_tree()):
		health -= 1
		if(health <= 0):
			var instance = key.instantiate()
			instance.position.x = position.x
			instance.position.y = position.y
			get_tree().current_scene.add_child(instance) 
			queue_free()
		recover = 0.5
	if(area.name.begins_with("block") || area.name.begins_with("spikes")):
		print("block")
		directionx *= - 1
		directiony *= - 1
		timer = 0.5
func _on_enemy_body_entered(body: Node2D) -> void:
	if(body.name.begins_with("blade")):
		health -= 1
		if(health <= 0):
			var instance = key.instantiate()
			instance.position.x = position.x
			instance.position.y = position.y
			add_child(instance)
			get_tree().current_scene.add_child(instance) 
		recover = 0.5



func _on_area_2d_body_entered(_body: Node2D) -> void:
	pass # Replace with function body.
