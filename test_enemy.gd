extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var timer = 1
var direction = 1

func _physics_process(delta: float) -> void:
	velocity.x = direction * SPEED
	timer -= delta
	if(timer <= 0):
		direction *= -1
		print(velocity.x)
		timer = 1
	move_and_slide()

func _on_area_2d_area_entered(area: Area2D) -> void:
	if(area.name == "blade" && area.is_visible_in_tree()):
		queue_free()
