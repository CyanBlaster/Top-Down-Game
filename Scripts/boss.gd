extends CharacterBody2D
const SPEED = 150.0
const JUMP_VELOCITY = -400.0
var timer = 6
var directionx = 1 
var directiony = -1
var health = 15;

var gem = preload("res://Scenes/gem.tscn")

func vert_line():
	pass
func hori_line():
	pass

	
func _physics_process(delta: float) -> void:
	velocity.x = directionx * SPEED 
	timer -= delta
	if(timer <= 0):
		timer = 6
		directionx *= -1
	move_and_slide() 

	

func _on_enemy_body_entered(body: Node2D) -> void:
	if(body.name.begins_with("blade") && body.is_visible_in_tree()):
		health -= 1
		print(health)
		if(health <= 0):
			var instance = gem.instantiate()
			instance.position.x = position.x
			instance.position.y = position.y
			get_tree().current_scene.add_child(instance) 
			queue_free()

func _on_enemy_area_entered(area: Area2D) -> void:
	print(area) 
	if(area.name.begins_with("blade")):
		health -= 1
		print(health)
		if(health <= 0):
			var instance = gem.instantiate()
			instance.position.x = position.x
			instance.position.y = position.y
			get_tree().current_scene.add_child(instance) 
			queue_free() 
	if(area.name.begins_with("block") || area.name.begins_with("spikes")):
		print("block")
		directionx *= - 1
		directiony *= - 1
		timer = 0.5
