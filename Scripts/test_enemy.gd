extends CharacterBody2D


const SPEED = 100.0
const JUMP_VELOCITY = -400.0
var timer = 1
var directionx = 1 
var directiony = -1
var Direct = 1

func vert_line():
	pass
func hori_line():
	pass
func _physics_process(delta: float) -> void:
	velocity.x = directionx * SPEED
	velocity.y = directiony * SPEED
	timer -= delta
	
	if(timer <= 0):
		timer = 1
		if(Direct == 4):
			Direct = 1
		else:
			Direct += 1
	if(Direct == 1):
		directionx = 1
		directiony = 1
	elif(Direct == 2):
		directionx = 1
		directiony = -1
	elif(Direct == 3):
		directionx = -1
		directiony = -1
	elif(Direct == 4):
		directionx = -1
		directiony = 1
	move_and_slide() 
func _on_area_2d_area_entered(area: Area2D) -> void:
	print(area) 
	if(area.name.begins_with("blade") && area.is_visible_in_tree()):
		queue_free() 
	if(area.name.begins_with("block") || area.name.begins_with("spikes")):
		print("block")
		directionx *= - 1
		directiony *= - 1
		timer = 0.5

func _on_enemy_body_entered(body: Node2D) -> void:
	if(body.name.begins_with("blade") && body.is_visible_in_tree()):
		queue_free()
	#if(body.name.begins_with("block")):
		#print("block")
		#directionx *= - 1
		#directiony *= - 1
		#timer = 0.5
