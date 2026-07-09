extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var timer = 1
var direction = 1

func _physics_process(delta: float) -> void:
	#velocity.x = direction * SPEED
	timer -= delta
	if(timer <= 0):
		direction *= -1
		timer = 1
	move_and_slide()
	
func _on_area_2d_area_entered(area: Area2D) -> void:
	print(area) 
	if(area.name.begins_with("blade") && area.is_visible_in_tree()):
		queue_free() 

func _on_enemy_body_entered(body: Node2D) -> void:
	print(body) 
	if(body.name.begins_with("blade") && body.is_visible_in_tree()):
		queue_free() 
